// Exploratory play on tablets (campaign of 2026-12-08, agent D): twenty
// games over the three modes, every level and eight languages, at 800 x 1280,
// 1280 x 800 and 1024 x 1366, played from the main page through a door as a
// player would. A picture at every step and the words of the screen are
// written to RUBY_EXPLORE_OUT (default output/explore_campaign/D). Runs only
// when RUBY_EXPLORE is set, so the suite stays fast:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/tablet_play_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

const Size portrait = Size(800, 1280);
const Size landscape = Size(1280, 800);
const Size big = Size(1024, 1366);

class Game {
  const Game(
    this.n,
    this.language,
    this.mode,
    this.tier,
    this.size,
    this.index, {
    this.extras = false,
  });
  final int n;
  final Language language;
  final Mode mode;
  final Tier tier;
  final Size size;
  final int index;

  /// Whether this game also walks the lessons, the glossary and the menu.
  final bool extras;
}

const List<Game> games = <Game>[
  Game(
    1,
    Language.enGb,
    Mode.detective,
    Tier.tutorial,
    portrait,
    0,
    extras: true,
  ),
  Game(2, Language.ro, Mode.cat, Tier.easy, portrait, 3),
  Game(3, Language.de, Mode.christmas, Tier.normal, portrait, 5),
  Game(4, Language.fr, Mode.detective, Tier.hard, landscape, 7, extras: true),
  Game(5, Language.it, Mode.cat, Tier.expert, landscape, 2),
  Game(6, Language.pl, Mode.christmas, Tier.huge, landscape, 1),
  Game(7, Language.es, Mode.detective, Tier.huge, big, 4, extras: true),
  Game(8, Language.ptBr, Mode.cat, Tier.normal, big, 6),
  Game(9, Language.enGb, Mode.christmas, Tier.expert, big, 8),
  Game(10, Language.ro, Mode.detective, Tier.normal, landscape, 10),
  Game(11, Language.de, Mode.cat, Tier.hard, big, 11, extras: true),
  Game(12, Language.fr, Mode.christmas, Tier.tutorial, big, 12),
  Game(13, Language.it, Mode.detective, Tier.easy, portrait, 13),
  Game(14, Language.pl, Mode.cat, Tier.tutorial, landscape, 14, extras: true),
  Game(15, Language.es, Mode.christmas, Tier.easy, landscape, 15),
  Game(16, Language.ptBr, Mode.detective, Tier.expert, portrait, 16),
  Game(17, Language.enGb, Mode.cat, Tier.huge, portrait, 17),
  Game(18, Language.ro, Mode.christmas, Tier.hard, portrait, 18),
  Game(19, Language.de, Mode.detective, Tier.huge, landscape, 19),
  Game(20, Language.fr, Mode.cat, Tier.expert, portrait, 20),
];

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];
  final only = Platform.environment['RUBY_GAME'];
  for (final g in games) {
    testWidgets('explore tablet game ${g.n}, when RUBY_EXPLORE is set', (
      WidgetTester tester,
    ) async {
      if (explore == null) return;
      if (only != null && !only.split(',').contains('${g.n}')) return;
      await _play(tester, g);
    });
  }
}

String _sizeName(Size s) => '${s.width.toInt()}x${s.height.toInt()}';

Future<void> _play(WidgetTester tester, Game g) async {
  final language = g.language;
  final mode = g.mode;
  final pack = packsFor(mode)[g.tier.name]!;
  final text = pack[g.index];
  final c = parseCase(text);
  final out =
      Platform.environment['RUBY_EXPLORE_OUT'] ?? 'output/explore_campaign/D';
  final name =
      'g${g.n.toString().padLeft(2, '0')}_${language.code}_'
      '${mode.name}_${g.tier.name}_${_sizeName(g.size)}';
  final dir = '$out/shots/$name';
  final log = StringBuffer()
    ..writeln(
      '# game ${g.n}: ${c.id} ${language.code} ${mode.name} '
      '${g.tier.name} ${_sizeName(g.size)} grids=${c.grids.length} '
      'liar=${c.liar} people=${c.people.length}',
    );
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
  tester.view.physicalSize = g.size * 2;
  tester.view.devicePixelRatio = 2;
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
    final file = '${n.toString().padLeft(3, '0')}_$step';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$file.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    dump(file);
  }

  Future<void> settle() async {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
  }

  NavigatorState nav() =>
      tester.state<NavigatorState>(find.byType(Navigator).first);

  await tester.pumpWidget(
    RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
  );
  await settle();
  await save('home');
  if (g.extras) {
    final home = find.byKey(const ValueKey<String>('home-scroll'));
    final st = tester.state<ScrollableState>(
      find.descendant(of: home, matching: find.byType(Scrollable)).first,
    );
    if (st.position.maxScrollExtent > 0) {
      st.position.jumpTo(st.position.maxScrollExtent);
      await settle();
      await save('home_bottom');
      st.position.jumpTo(0);
      await settle();
    }
    log.writeln('## home scroll extent ${st.position.maxScrollExtent}');
  }
  await openDoor(tester, mode);
  await settle();
  await save('list');

  // The lessons, when this game walks them.
  if (g.extras) {
    final tutTab = find.descendant(
      of: find.byType(TabBar),
      matching: find.text(words.lessonsLabel),
    );
    if (tutTab.evaluate().isNotEmpty) {
      await tester.tap(tutTab.first);
      await settle();
      await save('lessons');
      final lessonRows = find.descendant(
        of: find.byType(TabBarView),
        matching: find.byType(ListTile),
      );
      if (lessonRows.evaluate().isNotEmpty) {
        await tester.tap(
          lessonRows.at(2 < lessonRows.evaluate().length ? 2 : 0),
        );
        await settle();
        await save('lesson_open');
        for (var k = 0; k < 4; k++) {
          final next = find.byKey(const ValueKey<String>('walkthrough-next'));
          if (next.evaluate().isEmpty) break;
          await tester.tap(next.first);
          await settle();
          await save('lesson_step_$k');
        }
        await nav().maybePop();
        await settle();
        // A lesson under way asks first.
        final yes = find.byKey(const ValueKey<String>('lesson-leave-yes'));
        if (yes.evaluate().isNotEmpty) {
          await save('lesson_leave_ask');
          await tester.tap(yes);
          await settle();
        }
        final home = find.byKey(const ValueKey<String>('home-scroll'));
        if (home.evaluate().isNotEmpty) {
          log.writeln('## leaving the lesson went to the main page');
          await openDoor(tester, mode);
          await settle();
        }
      }
    }
  }

  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(tierLabel(g.tier)),
  );
  await tester.ensureVisible(tab.first);
  await settle();
  await tester.tap(tab.first);
  await settle();
  await save('list_tier');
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
  await tester.tap(row);
  await settle();
  await save('case');

  CaseSession session() => tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;

  log.writeln('## statements, English | ${language.code}');
  final en = wordings[Language.enGb]!;
  final here = wordings[language]!;
  for (final clue in <Clue>[...c.clues, ...c.extras]) {
    final who = clue.subject == null ? '-' : c.people[clue.subject!].name;
    log
      ..writeln('- [$who] ${kindOf(clue)}')
      ..writeln('  EN: ${en.clue(c, clue, mode)}')
      ..writeln('  ${language.code}: ${here.clue(c, clue, mode)}');
  }

  // The title, from a tap on the bar.
  final top = find.byKey(const ValueKey<String>('case-bar-top'));
  if (top.evaluate().isNotEmpty) {
    await tester.tap(top.first, warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 300));
    await save('title');
    await settle();
  }

  // Layout numbers: where the grid and the cards are, and how much room.
  final gridRect = tester.getRect(find.byKey(const ValueKey<String>('grid-0')));
  final cards = find.byType(PersonCard);
  final cardRects = <Rect>[
    for (final e in cards.evaluate())
      (e.renderObject! as RenderBox).localToGlobal(Offset.zero) &
          (e.renderObject! as RenderBox).size,
  ];
  log.writeln(
    '## layout: grid $gridRect; cards ${cardRects.length}; '
    'first ${cardRects.isEmpty ? '-' : cardRects.first}; '
    'last ${cardRects.isEmpty ? '-' : cardRects.last}',
  );

  // A tap on an area's name.
  final (geometry, box) = gridOnScreen(tester, c, 0);
  final tabs = areaTabs(c, geometry, tinyFace);
  final barredTab = tabs
      .where((AreaTab t) => barredHereLines(c, t.area, mode).isNotEmpty)
      .toList();
  if (barredTab.isNotEmpty) {
    await tester.tapAt(box.topLeft + barredTab.first.box.center);
    await settle();
    await save('area_tag');
  }
  log.writeln(
    '## area tabs ${tabs.length}, barred ${barredTab.length}; '
    'tab sizes ${tabs.map((AreaTab t) => '${t.box.width.toStringAsFixed(0)}x'
        '${t.box.height.toStringAsFixed(0)}').join(' ')}',
  );

  // A long press on an object's square: the object's card.
  final objCell = List<int>.generate(
    c.cells.length,
    (int i) => i,
  ).firstWhere((int x) => objectLinkAt(c, x) != null, orElse: () => -1);
  if (objCell >= 0) {
    await tester.longPressAt(squareCentre(tester, c, objCell));
    await settle();
    await save('object_card');
    await nav().maybePop();
    await settle();
  }

  // A shaded word of a statement.
  final taps = <String, TapGestureRecognizer>{};
  for (final w in tester.widgetList<RichText>(
    find.descendant(
      of: find.byType(PersonCard),
      matching: find.byType(RichText),
    ),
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
  for (final entry in taps.entries.take(2)) {
    entry.value.onTap!();
    await settle();
    await save('term_${t++}');
    await nav().maybePop();
    await settle();
  }

  // Pieces: one wrong, one right, one in its row.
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
    (int x) =>
        free(x) && x != sol[a] && c.cells[x].area != c.cells[sol[a]].area,
  );
  await place(a, wrong);
  log.writeln(
    '## placed ${c.people[a].name} wrongly on '
    '${c.cells[wrong].row},${c.cells[wrong].col}; '
    'misplaced=${session().misplaced(a)}',
  );
  await save('wrong_piece');
  await tester.tap(find.byTooltip(words.hintButton));
  await settle();
  await save('hint_wrong');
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

  // X mode: a tap and a drag of crosses.
  await setXMode(tester, on: true);
  await save('x_mode_on');
  final empty = <int>[
    for (var x = 0; x < c.cells.length; x++)
      if (free(x) && c.cells[x].kind < 0) x,
  ];
  await tapSquare(tester, c, empty[empty.length ~/ 2]);
  await settle();
  final lastRow = c.cells[empty.last].row;
  final strip = <int>[
    for (final x in empty)
      if (c.cells[x].row == lastRow &&
          c.cells[x].grid == c.cells[empty.last].grid)
        x,
  ];
  if (strip.length >= 2) {
    await dragCrosses(tester, c, strip.first, strip.sublist(1));
  }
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
  final askRestart = find.byType(AlertDialog);
  if (askRestart.evaluate().isNotEmpty) {
    log.writeln('## restart asked');
  }
  await tester.tap(find.byTooltip(words.undoButton));
  await settle();
  await save('restart_undone');
  await tester.tap(find.byTooltip(words.restartButton));
  await settle();

  // A whole hint from the empty board: first and last step.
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
    if (step == 1 ||
        find.byKey(const ValueKey<String>('hint-next')).evaluate().isEmpty) {
      await save('hint_$step');
    }
    step++;
  }
  if (close.evaluate().isNotEmpty) {
    await tester.tap(close);
    await settle();
  }

  // Extra statements: every lightbulb of the cards.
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
  if (opened > 0) await save('extras');

  // Solved: all but the last by the session, the last by taps.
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
  log.writeln(
    '## solved=${s.solved}; finder ${c.people[s.answer].name}; '
    'not ticked: $unticked',
  );
  await tester.pump(const Duration(seconds: 3));
  await settle();
  await save('solved');
  // The statements under the solved card, if the page scrolls.
  final caseScroll = find.descendant(
    of: find.byType(CaseScreen),
    matching: find.byType(Scrollable),
  );
  if (caseScroll.evaluate().isNotEmpty) {
    final st = tester.state<ScrollableState>(caseScroll.last);
    if (st.position.maxScrollExtent > 0) {
      st.position.jumpTo(st.position.maxScrollExtent);
      await settle();
      await save('solved_bottom');
      st.position.jumpTo(0);
      await settle();
    }
  }

  // The menu.
  Future<void> menu(String value, String step, {String? closeKey}) async {
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    final item = find.byWidgetPredicate(
      (Widget w) =>
          w is PopupMenuEntry<String> &&
          ((w is PopupMenuItem<String> && w.value == value) ||
              (w is CheckedPopupMenuItem<String> && w.value == value)),
    );
    if (item.evaluate().isEmpty) {
      log.writeln('## menu item $value missing');
      await tester.tapAt(const Offset(5, 5));
      await settle();
      return;
    }
    await tester.tap(item.first);
    await settle();
    await save(step);
    if (closeKey != null &&
        find.byKey(ValueKey<String>(closeKey)).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(ValueKey<String>(closeKey)));
    } else {
      await nav().maybePop();
    }
    await settle();
  }

  await tester.tap(find.byType(AppMenu).last);
  await settle();
  await save('menu');
  await tester.tapAt(const Offset(5, 5));
  await settle();
  await menu('rules-${mode.name}', 'menu_rules', closeKey: 'rules-close');
  if (g.extras) {
    await menu('language', 'menu_languages');
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    final gl = find.byWidgetPredicate(
      (Widget w) => w is PopupMenuItem<String> && w.value == 'glossary',
    );
    await tester.tap(gl);
    await settle();
    await save('glossary');
    final gs = tester.state<ScrollableState>(find.byType(Scrollable).last);
    if (gs.position.maxScrollExtent > 0) {
      gs.position.jumpTo(gs.position.maxScrollExtent / 2);
      await settle();
      await save('glossary_mid');
    }
    await nav().maybePop();
    await settle();
    await menu('about', 'menu_about', closeKey: 'about-close');
  }

  // Next case, from the solved card.
  final nextBtn = find.byKey(const ValueKey<String>('solved-next'));
  if (nextBtn.evaluate().isNotEmpty) {
    await tester.ensureVisible(nextBtn);
    await settle();
    await tester.tap(nextBtn);
    await settle();
    await save('next_case');
  } else {
    log.writeln('## no Next case button');
  }
  expect(tester.takeException(), isNull);
  File('$dir/words.md')
    ..createSync(recursive: true)
    ..writeAsStringSync(log.toString());
}
