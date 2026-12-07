// Exploratory play in Romanian and German (owner, 2026-12-07: "test ... in
// the highest difficulty ... and every language"): for each mode the Very
// hard case with the most kinds of statement (kindOf, over its statements
// and its extras; ties to the lowest id), opened from the main page through
// the mode's door, played as a player would, at 360 x 780 and 411 x 914.
// A picture at every step and the words of the screen are written to
// output/exploratory/<lang>/. Runs only when RUBY_EXPLORE is set, so the
// suite stays fast:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/ro-de_play_test.dart
//
// The file name is the coordinator's (one file per pair of languages).
// ignore_for_file: file_names
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The case of [mode] to play: the Very hard one with the most kinds of
/// statement, statements and extras counted; ties to the lowest id.
String pickCase(Mode mode) {
  String? best;
  String? bestId;
  var most = -1;
  for (final t in packsFor(mode)['huge']!) {
    final c = parseCase(t);
    final kinds = {for (final x in <Clue>[...c.clues, ...c.extras]) kindOf(x)};
    if (kinds.length > most ||
        (kinds.length == most && c.id.compareTo(bestId!) < 0)) {
      most = kinds.length;
      best = t;
      bestId = c.id;
    }
  }
  return best!;
}

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];

  for (final language in <Language>[Language.ro, Language.de]) {
    for (final mode in <Mode>[Mode.detective, Mode.cat, Mode.christmas]) {
      for (final wide in <bool>[false, true]) {
        testWidgets('explore ${language.code} ${mode.name} '
            '${wide ? '411' : '360'}, when RUBY_EXPLORE is set', (
          WidgetTester tester,
        ) async {
          if (explore == null) return;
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
  final text = pickCase(mode);
  final c = parseCase(text);
  final dir = 'output/exploratory/${language.code}';
  final short = <Mode, String>{
    Mode.detective: 'detective',
    Mode.cat: 'cats',
    Mode.christmas: 'christmas',
  }[mode]!;
  final prefix = wide ? '${short}_411' : short;
  final log = StringBuffer()
    ..writeln('# ${c.id} ${language.code} ${mode.name} '
        '${wide ? '411x914' : '360x780'}');
  final seen = <String>{};
  var n = 0;

  PackageInfo.setMockInitialValues(
    appName: 'ruby',
    packageName: 'solutions.jini.ruby',
    version: '0.1.0',
    buildNumber: '1',
    buildSignature: '',
  );
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  final size = wide ? const Size(411, 914) : const Size(360, 780);
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  Progress.init(MemoryStore());
  speak(language);
  Progress.language.value = language;

  void dump(String step) {
    final lines = <String>[];
    for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
      final s = w.text.toPlainText().trim();
      if (s.isEmpty || seen.contains(s)) continue;
      seen.add(s);
      lines.add(s.replaceAll('\n', ' / '));
    }
    log.writeln('## $step');
    for (final l in lines) {
      log.writeln('- $l');
    }
  }

  Future<void> save(String step) async {
    n++;
    final name = '${prefix}_${n.toString().padLeft(3, '0')}_$step';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: wide ? 1.2 : 1.5);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    dump(name);
  }

  Future<void> settle() async {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
  }

  // The app as a phone opens it.
  await tester.pumpWidget(
    RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
  );
  await settle();
  await save('home');
  await openDoor(tester, mode);
  await settle();
  await save('list');
  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(tierLabel(Tier.huge)),
  );
  await tester.ensureVisible(tab.first);
  await settle();
  await tester.tap(tab.first);
  await settle();
  await save('list_very_hard');
  final row = find.byKey(ValueKey<String>(c.id));
  final listScroll = find
      .descendant(
        of: find.byType(TabBarView),
        matching: find.byWidgetPredicate(
          (Widget w) =>
              w is Scrollable && w.axisDirection == AxisDirection.down,
        ),
      )
      .first;
  await tester.scrollUntilVisible(row, 200, scrollable: listScroll);
  await settle();
  await save('list_row');
  await tester.tap(row);
  await settle();
  await save('case');

  CaseSession session() => tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;

  // The words in English beside the language's, for reading.
  final en = wordings[Language.enGb]!;
  final here = wordings[language]!;
  log.writeln('## statements, English | ${language.code}');
  for (final clue in <Clue>[...c.clues, ...c.extras]) {
    final who = clue.subject == null ? '-' : c.people[clue.subject!].name;
    log
      ..writeln('- [$who] ${kindOf(clue)}')
      ..writeln('  EN: ${en.clue(c, clue, mode)}')
      ..writeln('  ${language.code}: ${here.clue(c, clue, mode)}');
  }
  useTestWording(en);
  final rulesEn = describeRules(c, mode);
  useTestWording(here);
  final rulesHere = describeRules(c, mode);
  for (var i = 0; i < rulesHere.length; i++) {
    log
      ..writeln('- rule')
      ..writeln('  EN: ${i < rulesEn.length ? rulesEn[i] : '?'}')
      ..writeln('  ${language.code}: ${rulesHere[i]}');
  }

  // The title, from a tap on the bar.
  final top = find.byKey(const ValueKey<String>('case-bar-top'));
  if (top.evaluate().isNotEmpty) {
    await tester.tap(top.first, warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 300));
    await save('title');
    await settle();
  }

  Finder list() => find
      .ancestor(of: find.byType(PersonCard).first, matching: find.byType(Scrollable))
      .first;

  Future<void> scrollShots(String step) async {
    final state = tester.state<ScrollableState>(list());
    final view = state.position.viewportDimension;
    var at = 0.0;
    var k = 0;
    while (true) {
      state.position.jumpTo(at.clamp(0, state.position.maxScrollExtent));
      await settle();
      await save('${step}_${k++}');
      if (at >= state.position.maxScrollExtent || k > 14) break;
      at += view * 0.85;
    }
    state.position.jumpTo(0);
    await settle();
  }

  if (!wide) await scrollShots('statements');

  // Every shaded word: the cards of words, objects and areas.
  if (!wide) {
    final taps = <String, TapGestureRecognizer>{};
    for (final w in tester.widgetList<RichText>(
      find.descendant(of: list(), matching: find.byType(RichText)),
    )) {
      w.text.visitChildren((InlineSpan span) {
        if (span is TextSpan &&
            span.recognizer is TapGestureRecognizer &&
            span.text != null) {
          taps.putIfAbsent(
            span.text!.trim(),
            () => span.recognizer! as TapGestureRecognizer,
          );
        }
        return true;
      });
    }
    log.writeln('## shaded words: ${taps.keys.join(' | ')}');
    var t = 0;
    for (final entry in taps.entries) {
      entry.value.onTap!();
      await settle();
      await save('term_${t++}');
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      await nav.maybePop();
      await settle();
    }
  }

  // Pieces: one on a wrong square, one right, one in its row.
  final sol = c.solution!;
  bool free(int x) =>
      (c.cells[x].kind < 0 || c.kinds[c.cells[x].kind].canOccupy) &&
      !c.isClosed(x) &&
      !session().pos.contains(x);
  Future<void> place(int p, int cell) async {
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await settle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await settle();
    await tapSquare(tester, c, cell);
    await settle();
  }

  final speakers = <int>[
    for (var p = 0; p < c.people.length; p++)
      if (p != c.silent) p,
  ];
  final a = speakers[0];
  final b = speakers[1];
  final d = speakers[2];
  final wrong = List<int>.generate(c.cells.length, (int i) => i).firstWhere(
    (int x) => free(x) && x != sol[a] && c.cells[x].area != c.cells[sol[a]].area,
  );
  await place(a, wrong);
  log.writeln('## placed ${c.people[a].name} wrongly on ${c.cells[wrong].row},'
      '${c.cells[wrong].col}; misplaced=${session().misplaced(a)}');
  await save('wrong_piece');
  final card = find.byKey(ValueKey<String>('person-${c.people[a].id}'));
  await tester.ensureVisible(card);
  await settle();
  await save('wrong_piece_card');
  // Its hint: the wrong placement first.
  await tester.tap(find.byTooltip(words.hintButton));
  await settle();
  await save('hint_wrong');
  final toLast = find.byKey(const ValueKey<String>('hint-last'));
  if (toLast.evaluate().isNotEmpty) {
    await tester.ensureVisible(toLast);
    await tester.tap(toLast);
    await settle();
    await save('hint_wrong_last');
  }
  final close = find.byKey(const ValueKey<String>('hint-close'));
  if (close.evaluate().isNotEmpty) {
    await tester.tap(close);
    await settle();
  }
  await place(b, sol[b]);
  await save('right_piece');
  final clash = List<int>.generate(c.cells.length, (int i) => i).firstWhere(
    (int x) => free(x) && c.cells[x].row == c.cells[sol[b]].row && x != sol[d],
    orElse: () => -1,
  );
  if (clash >= 0) {
    await place(d, clash);
    await save('clash_piece');
  }
  if (!wide) await scrollShots('marks');

  // X mode: two crosses of the player's.
  await setXMode(tester, on: true);
  await save('x_mode_on');
  final empty = <int>[
    for (var x = 0; x < c.cells.length; x++)
      if (free(x) && c.cells[x].kind < 0) x,
  ];
  await tapSquare(tester, c, empty[empty.length ~/ 2]);
  await settle();
  await tapSquare(tester, c, empty.last);
  await settle();
  await save('x_crosses');
  await setXMode(tester, on: false);
  await settle();

  // Undo, start again, undo the start again.
  await tester.tap(find.byTooltip(words.undoButton));
  await settle();
  await save('undo');
  await tester.tap(find.byTooltip(words.restartButton));
  await settle();
  await save('restart');
  await tester.tap(find.byTooltip(words.undoButton));
  await settle();
  await save('restart_undone');
  await tester.tap(find.byTooltip(words.restartButton));
  await settle();

  // A whole hint, step by step, from the empty board.
  final s0 = session();
  final h = s0.hint()!;
  final walk = hintWalk(c, s0.pos, h);
  log.writeln('## hint: ${c.people[walk.person].name} -> cell ${walk.cell} '
      '(solution ${sol[walk.person]}), ${walk.steps.length} steps, '
      'last left ${walk.steps.last.left}');
  await tester.tap(find.byTooltip(words.hintButton));
  await settle();
  await save('hint_0');
  var step = 1;
  while (true) {
    final next = find.byKey(const ValueKey<String>('hint-next'));
    if (next.evaluate().isEmpty || step > 25) break;
    await tester.ensureVisible(next);
    await tester.tap(next);
    await settle();
    if (!wide || find.byKey(const ValueKey<String>('hint-next')).evaluate().isEmpty) {
      await save('hint_$step');
    }
    step++;
  }
  if (close.evaluate().isNotEmpty) {
    await tester.tap(close);
    await settle();
  }
  await place(walk.person, sol[walk.person]);
  await save('hint_followed');

  // Extra statements, every one offered.
  var opened = 0;
  while (opened < 40) {
    final more = find.byTooltip(words.moreButton);
    if (more.evaluate().isEmpty) break;
    await tester.ensureVisible(more.first);
    await settle();
    await tester.tap(more.first);
    await settle();
    opened++;
  }
  log.writeln('## extras opened: $opened');
  if (opened > 0) {
    await save('extras');
    if (!wide) await scrollShots('extras');
  }

  // Solved: everybody but the last by the session, the last by taps.
  final s = session();
  final last = speakers.last;
  for (var p = 0; p < c.people.length; p++) {
    if (p != last) s.place(p, sol[p]);
  }
  await place(last, sol[last]);
  await settle();
  final unticked = <String>[
    for (final clue in <Clue>[...c.clues, ...c.extras])
      if (s.markOf(clue) != ClueMark.met) here.clue(c, clue, mode),
  ];
  log.writeln('## solved=${s.solved}; finder ${c.people[s.answer].name}; '
      'not ticked: $unticked');
  await tester.pump(const Duration(seconds: 3));
  await settle();
  await save('solved');
  if (!wide) await scrollShots('solved_statements');

  // The menu and what it opens.
  Future<void> menu(String value, String step, {String? closeKey}) async {
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    final item = find.byWidgetPredicate(
      (Widget w) => w is PopupMenuEntry<String> &&
          ((w is PopupMenuItem<String> && w.value == value) ||
              (w is CheckedPopupMenuItem<String> && w.value == value)),
    );
    await tester.tap(item.first);
    await settle();
    await save(step);
    if (closeKey != null &&
        find.byKey(ValueKey<String>(closeKey)).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(ValueKey<String>(closeKey)));
    } else {
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      await nav.maybePop();
    }
    await settle();
  }

  await tester.tap(find.byType(AppMenu).last);
  await settle();
  await save('menu');
  await tester.tapAt(const Offset(5, 5));
  await settle();
  await menu('language', 'menu_languages');
  await menu('rules-${mode.name}', 'menu_rules', closeKey: 'rules-close');
  if (!wide) {
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    await tester.tap(find.byWidgetPredicate(
      (Widget w) => w is PopupMenuItem<String> && w.value == 'glossary',
    ));
    await settle();
    await save('glossary');
    final g = tester.state<ScrollableState>(find.byType(Scrollable).last);
    var at = 0.0;
    var k = 0;
    while (at < g.position.maxScrollExtent && k < 12) {
      at += g.position.viewportDimension * 0.85;
      g.position.jumpTo(at.clamp(0, g.position.maxScrollExtent));
      await settle();
      await save('glossary_${k++}');
    }
    await tester.state<NavigatorState>(find.byType(Navigator).first).maybePop();
    await settle();
    await menu('licenses', 'menu_licences');
  }
  await menu('about', 'menu_about', closeKey: 'about-close');
  expect(tester.takeException(), isNull);
  File('$dir/${prefix}_words.md')
    ..createSync(recursive: true)
    ..writeAsStringSync(log.toString());
}
