// Exploratory play in Italian and Polish (owner, 2026-12-07: "test ... in
// the highest difficulty which contain the most UI strings, and every
// language"; one Very hard case per mode). Each case is opened through the
// real navigation (main page, the mode's door, the Very hard tab, the
// case), played as a player would (shaded words, wrong and right pieces, X
// mode, undo, start again, a whole hint, extra statements, the solution),
// and the three-dots menu is walked. A picture is saved at every step to
// output/exploratory/<lang>/<mode>_<nn>_<step>.png, with every text on
// screen in <mode>_transcript.txt, for a person to read.
//
// Written only when RUBY_EXPLORE is set, so the suite stays fast:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/it-pl_play_test.dart
// The file name is the coordinator's (one file per pair of languages).
// ignore_for_file: file_names

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The Very hard case of [mode] with the most distinct statement kinds
/// (`kindOf` over its clues), ties to the lowest id.
String pickCase(Mode mode) {
  final pack = packsFor(mode)[Tier.huge.name]!;
  String? best;
  var most = -1;
  for (final text in pack) {
    final c = parseCase(text);
    final n = <String>{for (final k in c.clues) kindOf(k)}.length;
    if (n > most || (n == most && c.id.compareTo(parseCase(best!).id) < 0)) {
      most = n;
      best = text;
    }
  }
  return best!;
}

const Map<Mode, String> _modeFile = <Mode, String>{
  Mode.detective: 'detective',
  Mode.cat: 'cats',
  Mode.christmas: 'christmas',
};

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];

  for (final language in <Language>[Language.it, Language.pl]) {
    for (final mode in <Mode>[Mode.detective, Mode.cat, Mode.christmas]) {
      for (final wide in <bool>[false, true]) {
        testWidgets('exploratory play, ${language.code} ${mode.name} '
            '${wide ? '411x914' : '360x780'}, when RUBY_EXPLORE is set', (
          WidgetTester tester,
        ) async {
          if (explore == null) return;
          await _play(tester, language, mode, wide: wide);
        }, timeout: const Timeout(Duration(minutes: 10)));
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
  final name = '${_modeFile[mode]}${wide ? '_wide' : ''}';
  final transcript = StringBuffer();
  var n = 0;
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  final logical = wide ? const Size(411, 914) : const Size(360, 780);
  tester.view.physicalSize = logical * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  Progress.init(MemoryStore());
  speak(language);
  Progress.language.value = language;
  HomeScreen.landingSeed = 1;
  PackageInfo.setMockInitialValues(
    appName: 'ruby',
    packageName: 'solutions.jini.ruby',
    version: '0.1.0',
    buildNumber: '1',
    buildSignature: '',
  );

  final text = pickCase(mode);
  final c = parseCase(text);
  final sol = c.solution!;

  String texts() {
    final out = <String>[];
    for (final e in find
        .descendant(of: find.byKey(_boundary), matching: find.byType(RichText))
        .evaluate()) {
      final t = (e.widget as RichText).text.toPlainText().trim();
      // Icons are one private-use character.
      if (t.isEmpty || (t.length == 1 && t.codeUnitAt(0) > 0xE000)) continue;
      out.add(t);
    }
    return out.join('\n');
  }

  Future<void> save(String step, {bool dump = true}) async {
    n++;
    final file = '${name}_${n.toString().padLeft(2, '0')}_$step';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1.5);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$file.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    transcript.writeln('=== $file');
    if (dump) transcript.writeln(texts());
    final e = tester.takeException();
    if (e != null) transcript.writeln('!!! EXCEPTION: $e');
  }

  Future<void> pop() async {
    tester.state<NavigatorState>(find.byType(Navigator).last).pop();
    await tester.pumpAndSettle();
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
  await tester.pumpAndSettle();
  await save('home');

  // Through the door, to the Very hard tab, to the case. The page
  // scrolls since 2026-12-08: the door is brought into view first.
  await tester.ensureVisible(find.byKey(ValueKey<String>('door-${mode.name}')));
  await tester.pump();
  await tester.tap(find.byKey(ValueKey<String>('door-${mode.name}')));
  await tester.pumpAndSettle();
  await save('list');
  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(tierLabel(Tier.huge)),
  );
  await tester.ensureVisible(tab.first);
  await tester.pumpAndSettle();
  await tester.tap(tab.first);
  await tester.pumpAndSettle();
  final row = find.byKey(ValueKey<String>(c.id));
  await tester.scrollUntilVisible(
    row,
    300,
    scrollable: find
        .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
        .first,
  );
  await tester.pumpAndSettle();
  await save('list_huge');
  await tester.tap(row);
  await tester.pumpAndSettle();
  await save('case');

  // The statements: the whole list, a screen at a time.
  final listScroll = find
      .ancestor(
        of: find.byKey(ValueKey<String>('person-${c.people.first.id}')),
        matching: find.byType(Scrollable),
      )
      .first;
  Future<void> scrollList(double to) async {
    tester.state<ScrollableState>(listScroll).position.jumpTo(to);
    await tester.pumpAndSettle();
  }

  final position = tester.state<ScrollableState>(listScroll).position;
  final page = position.viewportDimension * 0.85;
  var at = 0.0;
  var pageNo = 0;
  while (at < position.maxScrollExtent) {
    at = (at + page).clamp(0, position.maxScrollExtent);
    await scrollList(at);
    await save('statements_${++pageNo}', dump: false);
  }
  await scrollList(0);

  // Wide: the case, a hint and the solution are enough.
  if (!wide) {
    // Shaded words: a glossary term, an object, an area, of the
    // statements and the rule lines.
    final seen = <String>{};
    final rules = find.byType(RuleLine).evaluate().toList();
    final statements = find.byType(StatementLine).evaluate().toList();
    final lines = <(Finder, List<ClueSpan>)>[
      for (final (i, e) in rules.indexed)
        (find.byType(RuleLine).at(i), spansOf((e.widget as RuleLine).text)),
      for (final (i, e) in statements.indexed)
        if ((e.widget as StatementLine).spans != null)
          (
            find.byType(StatementLine).at(i),
            (e.widget as StatementLine).spans!,
          ),
    ];
    for (final (line, spans) in lines) {
      for (final s in spans) {
        final id = s.term;
        if (id == null) continue;
        final kind = id.startsWith('obj:')
            ? 'object'
            : id.startsWith('area:') || id.startsWith('water:')
            ? id.split(':').first
            : 'term-$id';
        if (!seen.add(kind) || seen.length > 9) continue;
        await tester.ensureVisible(line);
        await tester.pumpAndSettle();
        final word = find.textRange.ofSubstring(
          s.text.trim(),
          descendentOf: line,
        );
        if (word.evaluate().isEmpty) {
          transcript.writeln('!!! no text range for "${s.text}" ($id)');
          continue;
        }
        await tester.tapOnText(word.first);
        await tester.pumpAndSettle();
        await save('tap_${kind.replaceAll(':', '_')}');
        await pop();
      }
    }
    await scrollList(0);

    // A piece on a wrong square, then one on its own.
    final speakers = <int>[
      for (var p = 0; p < c.people.length; p++)
        if (!c.people[p].isSilent) p,
    ];
    final a = speakers.first;
    final b = speakers[1];
    final wrong = <int>[
      for (final x in c.cells)
        if (c.canStand(a, x.index) && x.index != sol[a]) x.index,
    ].first;
    Future<void> placeAt(int p, int cell) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, cell);
      await tester.pumpAndSettle();
    }

    await placeAt(a, wrong);
    await save('wrong_piece');
    await tester.ensureVisible(
      find.byKey(ValueKey<String>('misplaced-${c.people[a].id}')),
    );
    await tester.pumpAndSettle();
    await save('wrong_square_line');
    await placeAt(b, sol[b]);
    await save('right_piece');

    // A hint with a piece on a wrong square.
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    await save('hint_wrong');
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();

    // X mode: two crosses of the player's.
    await setXMode(tester, on: true);
    final free = <int>[
      for (final x in c.cells)
        if (c.canOccupy(x.index) && x.index != wrong && x.index != sol[b])
          x.index,
    ];
    await tapSquare(tester, c, free.last);
    await tapSquare(tester, c, free[free.length - 2]);
    await tester.pumpAndSettle();
    await save('x_mode');
    await setXMode(tester, on: false);

    // Undo, then start again.
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    await save('undo');
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    await save('restart');

    // A whole hint, from the empty board.
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    await save('hint_1');
    for (var i = 2; i <= 30; i++) {
      final next = find.byKey(const ValueKey<String>('hint-next'));
      if (next.evaluate().isEmpty) break;
      final button = tester.widget(next);
      final enabled = switch (button) {
        ButtonStyleButton(:final onPressed) => onPressed != null,
        IconButton(:final onPressed) => onPressed != null,
        _ => true,
      };
      if (!enabled) break;
      final before = texts();
      await tester.tap(next);
      await tester.pumpAndSettle();
      if (texts() == before) break;
      await save('hint_$i');
    }
    // The hint followed: its person on the square it led to.
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();

    // Extra statements, where offered.
    final more = find.byTooltip(words.moreButton);
    if (more.evaluate().isNotEmpty) {
      await tester.ensureVisible(more.first);
      await tester.pumpAndSettle();
      await tester.tap(more.first);
      await tester.pumpAndSettle();
      await save('extra');
    } else {
      transcript.writeln('(no extra statements offered)');
    }
    await scrollList(0);
  }

  if (wide) {
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    await save('hint_1');
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();
  }

  // Solved with the solution.
  for (var p = 0; p < c.people.length; p++) {
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pumpAndSettle();
    await tapSquare(tester, c, sol[p]);
    await tester.pumpAndSettle();
  }
  await scrollList(0);
  await save('solved');
  transcript.writeln('--- solved line (engine): ${describeSolvedOf(c, mode)}');

  if (!wide) {
    // The menu, from the case.
    Future<void> menu(String entry, String step) async {
      await tester.tap(find.byType(AppMenu).last);
      await tester.pumpAndSettle();
      if (step == 'menu') {
        await save('menu');
        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();
        return;
      }
      await tester.tap(find.text(entry).last);
      await tester.pumpAndSettle();
      await save(step);
    }

    await menu('', 'menu');
    await menu(words.languageLabel, 'menu_language');
    await pop();
    await menu(words.glossaryLabel, 'menu_glossary');
    final gl = find.byType(Scrollable).last;
    final gp = tester.state<ScrollableState>(gl).position;
    var g = 0.0;
    var gn = 0;
    while (g < gp.maxScrollExtent && gn < 8) {
      g = (g + gp.viewportDimension * 0.85).clamp(0, gp.maxScrollExtent);
      gp.jumpTo(g);
      await tester.pumpAndSettle();
      await save('menu_glossary_${++gn}');
    }
    await pop();
    await menu(words.licensesLabel, 'menu_licences');
    await pop();
    await menu(words.aboutLabel, 'menu_about');
    await pop();
  }

  File('$dir/${name}_transcript.txt')
    ..createSync(recursive: true)
    ..writeAsStringSync('case ${c.id}\n$transcript');
  // Idle timers of the case screen: let them run out.
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 10));
}

/// The solved line as the engine says it, without marks.
String describeSolvedOf(CaseDef c, Mode mode) =>
    stripLinks(markedSolved(c, c.solution!, mode));
