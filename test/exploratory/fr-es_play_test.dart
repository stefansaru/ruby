// ignore_for_file: file_names
// Exploratory play in French and Spanish (owner, 2026-12-07: "i would like
// for some agents to do exploratory testing ... test ... every language"):
// the Very hard case of each mode with the most kinds of statement, played
// through the real screens at phone size in the game's fonts and art, a
// picture at every step, and the words of the case written out as text
// beside the English for a reader. Runs only when RUBY_EXPLORE is set, so
// the suite stays fast:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/fr-es_play_test.dart
//
// writes output/exploratory/<lang>/<mode>_<nn>_<step>.png and
// output/exploratory/<lang>/<mode>_text.txt.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

const List<Language> _languages = <Language>[Language.fr, Language.es];

/// The Very hard case of [mode] with the most distinct statement kinds
/// (`kindOf` over its clues and extras); ties to the lowest id.
(int, CaseDef) chosenCase(Mode mode) {
  final pack = packsFor(mode)[Tier.huge.name]!;
  var best = -1;
  var bestKinds = -1;
  CaseDef? bestCase;
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    final kinds = <String>{
      for (final clue in <Clue>[...c.clues, ...c.extras]) kindOf(clue),
    }.length;
    if (kinds > bestKinds ||
        (kinds == bestKinds && c.id.compareTo(bestCase!.id) < 0)) {
      best = i;
      bestKinds = kinds;
      bestCase = c;
    }
  }
  return (best, bestCase!);
}

String _plain(String s) => stripLinks(s).replaceAll('**', '');

/// The words of [c] in the wording in use, as text.
List<String> _textOf(CaseDef c, Mode mode) {
  final out = <String>[];
  final sol = c.solution!;
  out.add('title: ${words.caseTitle(c.id, c.title)}');
  out.add('list line: ${words.packLine(c.setting, '', c.people.length, mode)}');
  out.add('areas: ${[for (final a in c.areas) words.name(NameKind.area, a.name)].join(' | ')}');
  out.add('objects: ${{for (final k in c.kinds) words.name(NameKind.object, k.name)}.join(' | ')}');
  for (final r in words.rules(c, mode)) {
    out.add('RULE: ${_plain(r)}');
  }
  for (var a = 0; a < c.areas.length; a++) {
    for (final l in barredHereLines(c, a, mode)) {
      out.add('BARRED HERE (${c.areas[a].name}): ${_plain(l)}');
    }
  }
  for (final clue in <Clue>[...c.clues, ...c.extras]) {
    if (clue.subject != null) continue;
    out.add(
      'GENERAL${clue.holds(c, sol) ? '' : ' [FALSE on solution]'}'
      ' <${kindOf(clue)}>: ${describeClue(c, clue, mode)}',
    );
  }
  final s = CaseSession(c);
  for (var p = 0; p < c.people.length; p++) {
    out.add('');
    out.add('CARD ${pieceTitle(c, p, mode)} @${words.square(c, sol[p])}');
    if (c.people[p].isSilent) {
      out.add('  silent: ${_plain(words.silentLine(c, mode))}');
    }
    for (final clue in s.statementsOf(p, shown: 99)) {
      final isExtra = c.extras.contains(clue);
      final ok = clue.holds(c, sol);
      out.add(
        '  ${isExtra ? 'EXTRA' : 'STMT'}${ok ? '' : ' [FALSE on solution]'}'
        ' <${kindOf(clue)}>: ${describeClue(c, clue, mode)}',
      );
    }
  }
  out.add('');
  out.add('SOLVED: ${describeSolved(c, sol, mode)}');
  // A wrong square of every reason the cases give.
  out.add('');
  final seen = <WrongReason>{};
  for (var p = 0; p < c.people.length; p++) {
    for (final x in c.cells) {
      if (!c.canOccupy(x.index) || x.index == sol[p]) continue;
      final pos = List<int>.filled(c.people.length, -1);
      // Two placed right, then p on x.
      var placed = 0;
      for (var q = 0; q < c.people.length && placed < 2; q++) {
        if (q == p || c.clash(sol[q], x.index) || sol[q] == x.index) continue;
        pos[q] = sol[q];
        placed++;
      }
      pos[p] = x.index;
      try {
        c.checkPlacement(pos, partial: true);
      } on Object {
        continue;
      }
      final why = wrongWhyOf(c, pos, p);
      if (why == null || seen.contains(why.reason)) continue;
      seen.add(why.reason);
      out.add('WRONG (${why.reason.name}, ${pieceTitle(c, p, mode)} '
          '@${words.square(c, x.index)}): ${noticeWrongSquare(c, pos, p, mode)}');
    }
  }
  // Hints from an empty board to the end.
  out.add('');
  final h = CaseSession(c);
  var n = 0;
  while (n < 40) {
    final hint = h.hint();
    if (hint == null) break;
    final walk = hintWalk(c, h.pos, hint, mode: mode);
    out.add('HINT ${++n} (${pieceTitle(c, hint.person, mode)}):');
    for (var i = 0; i < walk.steps.length; i++) {
      out.add('  ${words.hintStepOf(i + 1, walk.steps.length)} '
          '${_plain(walk.steps[i].marked)}');
    }
    if (walk.closing.isNotEmpty) out.add('  closing: ${_plain(walk.closing)}');
    if (hint.wrong) {
      h.remove(hint.person);
    } else {
      h.place(hint.person, hint.cell);
    }
  }
  return out;
}

void main() {
  tearDown(dropTestWordings);
  final on = Platform.environment['RUBY_EXPLORE'] != null;
  const root = 'output/exploratory';

  test('the chosen cases and their words, when RUBY_EXPLORE is set', () {
    if (!on) return;
    final ids = StringBuffer();
    for (final mode in Mode.values) {
      final (i, c) = chosenCase(mode);
      ids.writeln('${mode.name}: ${c.id} (index $i in Very hard)');
      // The same choice counting the clues only, without the extras.
      String? onlyClues;
      var most = -1;
      for (final t in packsFor(mode)[Tier.huge.name]!) {
        final d = parseCase(t);
        final k = <String>{for (final clue in d.clues) kindOf(clue)}.length;
        if (k > most || (k == most && d.id.compareTo(onlyClues!) < 0)) {
          most = k;
          onlyClues = d.id;
        }
      }
      ids.writeln('  counting clues only, without extras: $onlyClues');
      for (final language in <Language>[Language.enGb, ..._languages]) {
        speak(language);
        final lines = _textOf(c, mode);
        File('$root/${language.code}/${mode.name}_text.txt')
          ..createSync(recursive: true)
          ..writeAsStringSync('${lines.join('\n')}\n');
        dropTestWordings();
      }
    }
    File('$root/fr-es_ids.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(ids.toString());
  });

  for (final language in _languages) {
    for (final mode in Mode.values) {
      for (final wide in <bool>[false, true]) {
        testWidgets('play ${mode.name} in ${language.code}'
            '${wide ? ' at 411' : ''}, when RUBY_EXPLORE is set',
            (WidgetTester tester) async {
          if (!on) return;
          await _play(tester, language, mode, wide: wide);
        });
      }
    }
  }
}

Future<void> _play(
  WidgetTester tester,
  Language language,
  Mode mode, {
  required bool wide,
}) async {
  final dir = 'output/exploratory/${language.code}';
  final (index, c) = chosenCase(mode);
  final sol = c.solution!;
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  if (wide) {
    tester.view.physicalSize = const Size(411, 914) * 2.625;
    tester.view.devicePixelRatio = 2.625;
  } else {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
  }
  addTearDown(tester.view.reset);
  PackageInfo.setMockInitialValues(
    appName: 'ruby',
    packageName: 'solutions.jini.ruby',
    version: '0.0.0',
    buildNumber: '0',
    buildSignature: '',
  );
  Progress.init(MemoryStore());
  speak(language);
  Progress.language.value = language;

  var n = 0;
  final prefix = wide ? '${mode.name}_w' : mode.name;
  Future<void> save(String step) async {
    n++;
    final safe = step.replaceAll(RegExp('[^A-Za-z0-9_]'), 'x');
    final name = '${prefix}_${n.toString().padLeft(2, '0')}_$safe.png';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1.5);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  Future<void> settle() async {
    // Frames until nothing more is scheduled, or four seconds of them: a
    // solved board and the idle magnifying glass move on for ever.
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (!tester.binding.hasScheduledFrame) break;
    }
  }

  Future<void> pop() async {
    tester.state<NavigatorState>(find.byType(Navigator).last).pop();
    await settle();
  }

  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: themeFor(),
        locale: Locale(language.languageCode, language.countryCode),
        supportedLocales: <Locale>[
          for (final l in Language.values) Locale(l.languageCode, l.countryCode),
        ],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: const HomeScreen(),
      ),
    ),
  );
  await settle();
  await save('home');

  // Through the door, to the Very hard tab, to the case.
  await openDoor(tester, mode);
  await settle();
  await save('list');
  final tab = find.text(tierLabel(Tier.huge)).last;
  await tester.ensureVisible(tab);
  await settle();
  await tester.tap(tab);
  await settle();
  await save('tab_tapped');
  await settle();
  final firstRow = find.byKey(
    ValueKey<String>(readHeader(packsFor(mode)[Tier.huge.name]!.first).id),
  );
  final row = find.byKey(ValueKey<String>(c.id));
  final list = tester.widget<Scrollable>(
    find.ancestor(of: firstRow, matching: find.byType(Scrollable)).first,
  );
  await tester.scrollUntilVisible(
    row,
    200,
    scrollable: find.byWidget(list),
  );
  await settle();
  await save('list_huge');
  await tester.tap(row);
  await settle();
  await save('case');

  final cards = find.byKey(ValueKey<String>('person-${c.people.last.id}'));
  // Every card, from the top: scroll the list of cards down a card at a time.
  for (var p = 0; p < c.people.length; p += 3) {
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await settle();
    await save('cards_from_${c.people[p].id}');
  }
  await tester.ensureVisible(cards);
  await settle();
  await save('cards_end');

  // The extras: a lightbulb on any card that has more.
  final more = find.byTooltip(words.moreButton);
  if (more.evaluate().isNotEmpty) {
    final at = more.first;
    await tester.ensureVisible(at);
    await settle();
    await tester.tap(at);
    await settle();
    await save('extra_opened');
    while (find.byTooltip(words.moreButton).evaluate().isNotEmpty) {
      final next = find.byTooltip(words.moreButton).first;
      await tester.ensureVisible(next);
      await settle();
      await tester.tap(next);
      await settle();
    }
    await save('extras_all');
  }

  // The shaded words: every distinct link of the statements and rule lines,
  // opened through its own recognizer, a picture of the first few of each.
  final taps = <String, TapGestureRecognizer>{};
  for (final rich in tester.widgetList<RichText>(find.byType(RichText))) {
    rich.text.visitChildren((InlineSpan span) {
      if (span is TextSpan && span.recognizer is TapGestureRecognizer) {
        final word = span.text!.trim();
        taps.putIfAbsent(word, () => span.recognizer! as TapGestureRecognizer);
      }
      return true;
    });
  }
  var opened = 0;
  for (final MapEntry(key: word, value: tap) in taps.entries) {
    if (opened >= 8) break;
    tap.onTap!();
    await settle();
    await save('word_${opened}_${word.replaceAll(RegExp('[^A-Za-z0-9]'), '')}');
    opened++;
    await pop();
  }

  // A wrong piece and a right one.
  Future<void> placeAt(int p, int cell) async {
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await settle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pump();
    await tapSquare(tester, c, cell);
    await settle();
  }

  final right = c.people.length - 1;
  await placeAt(right, sol[right]);
  await save('one_right');
  // Wrong: the first square that gives a wrong-square reason.
  final pos = List<int>.filled(c.people.length, -1)..[right] = sol[right];
  for (final x in c.cells) {
    if (!c.canOccupy(x.index) || x.index == sol[0] || x.index == sol[right]) {
      continue;
    }
    final t = List<int>.of(pos)..[0] = x.index;
    final why = wrongWhyOf(c, t, 0);
    if (why == null) continue;
    await placeAt(0, x.index);
    break;
  }
  await save('one_wrong_grid');
  await tester.ensureVisible(
    find.byKey(ValueKey<String>('person-${c.people[0].id}')),
  );
  await settle();
  await save('one_wrong_card');

  // X mode: two crosses.
  await setXMode(tester, on: true);
  final free = <int>[
    for (final x in c.cells)
      if (c.canOccupy(x.index) && !sol.contains(x.index)) x.index,
  ];
  await tapSquare(tester, c, free[0]);
  await settle();
  await tapSquare(tester, c, free[free.length ~/ 2]);
  await settle();
  await save('x_mode');
  await setXMode(tester, on: false);
  await tester.tap(find.byKey(const ValueKey<String>('undo')));
  await settle();
  await save('undo');
  await tester.tap(find.byTooltip(words.restartButton));
  await settle();
  await save('restart');

  // A whole hint, from the empty board, step by step.
  await tester.tap(find.byTooltip(words.hintButton));
  await settle();
  await save('hint_1');
  var steps = 1;
  while (find.byKey(const ValueKey<String>('hint-next')).evaluate().isNotEmpty &&
      steps < 12) {
    final next = find.byKey(const ValueKey<String>('hint-next'));
    final b = tester.widget<Widget>(next);
    if (b is ButtonStyleButton && b.onPressed == null) break;
    await tester.tap(next, warnIfMissed: false);
    await settle();
    steps++;
    await save('hint_$steps');
    if (steps > 30) break;
  }
  if (find.byKey(const ValueKey<String>('hint-close')).evaluate().isNotEmpty) {
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await settle();
  }

  // A wrong piece, then the hint about it.
  for (final x in c.cells) {
    if (!c.canOccupy(x.index) || x.index == sol[1]) continue;
    final t = List<int>.filled(c.people.length, -1)..[1] = x.index;
    if (wrongWhyOf(c, t, 1) == null) continue;
    await placeAt(1, x.index);
    break;
  }
  await tester.tap(find.byTooltip(words.hintButton));
  await settle();
  await save('hint_wrong');
  if (find.byKey(const ValueKey<String>('hint-close')).evaluate().isNotEmpty) {
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await settle();
  }
  await tester.tap(find.byTooltip(words.restartButton));
  await settle();

  // Solved with the solution.
  for (var p = 0; p < c.people.length; p++) {
    await placeAt(p, sol[p]);
  }
  await tester.pump(const Duration(seconds: 3));
  await settle();
  await save('solved');
  final scrollables = find.byType(Scrollable);
  if (scrollables.evaluate().isNotEmpty) {
    await tester.drag(scrollables.last, const Offset(0, -600));
    await settle();
    await save('solved_scrolled');
  }

  // The menu and what it opens.
  Future<void> menu(String? item, String step) async {
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    if (item == null) {
      await save(step);
      await tester.tapAt(const Offset(5, 5));
      await settle();
      return;
    }
    await tester.tap(find.text(item).last);
    await settle();
    await save(step);
  }

  await menu(null, 'menu');
  await menu(words.languageLabel, 'menu_language');
  await pop();
  await menu(words.rulesMenuLabel(mode), 'menu_rules');
  await pop();
  await menu(words.glossaryLabel, 'menu_glossary');
  await tester.drag(find.byType(Scrollable).last, const Offset(0, -900));
  await settle();
  await save('menu_glossary_scrolled');
  await pop();
  await menu(words.licensesLabel, 'menu_licences');
  await pop();
  await menu(words.aboutLabel, 'menu_about');
  await pop();
  expect(index, greaterThanOrEqualTo(0));
}
