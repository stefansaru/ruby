// Exploratory campaign of 2026-12-08, agent F (edge cases): plays the
// edge cases on the real screens in the game's fonts and art and writes a
// picture of every step, and a log of every text and every layout error,
// to output/explore_campaign/F/shots. Only when RUBY_EXPLORE is set:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/f_edge_play_test.dart
//
// The games: the biggest Very hard case of each mode on six landscape
// screens; two-grid, liar and "everyone" cases hinted until solved in
// portrait; every piece placed wrong once; undo after Start again; X
// strokes across areas; the language, heads and numbers changed mid-case;
// random cases made in each mode.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/hint_bar.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

const String root =
    'C:/Users/stefa/github/ruby/output/explore_campaign/F/shots';
final GlobalKey _boundary = GlobalKey();
const double _top = 24;

const List<Size> landscapes = <Size>[
  Size(915, 412),
  Size(780, 360),
  Size(882, 344),
  Size(841, 673),
  Size(1040, 480),
  Size(1280, 800),
];
const Size portrait = Size(412, 915);

void screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  const pad = FakeViewPadding(top: _top * 3);
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

/// One exploration: pictures and a log in [dir].
class Run {
  Run(this.tester, this.dir);
  final WidgetTester tester;
  final String dir;
  final StringBuffer log = StringBuffer();
  int n = 0;
  int errors = 0;

  void note(String s) => log.writeln('  NOTE $s');

  /// Takes any layout error the last frames raised, into the log.
  void errorsNow(String where) {
    for (var i = 0; i < 20; i++) {
      final e = tester.takeException();
      if (e == null) break;
      errors++;
      final first = '$e'.split('\n').take(3).join(' | ');
      log.writeln('  ERROR at $where: $first');
    }
  }

  Future<void> save(String step, {bool texts = true}) async {
    n++;
    final name = '${n.toString().padLeft(2, '0')}_$step';
    errorsNow(name);
    log.writeln('\n## $name');
    if (texts) {
      final seen = <String>{};
      for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
        final t = w.text.toPlainText().trim();
        if (t.isNotEmpty && seen.add(t)) log.writeln('  | $t');
      }
    }
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  void close() {
    File('$dir/log.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(log.toString());
  }
}

Future<void> openCase(
  WidgetTester tester,
  List<String> pack,
  int index,
  Mode mode,
) async {
  Progress.setMode(mode);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        debugShowCheckedModeBanner: false,
        theme: themeFor(lookFor(mode, Art.loaded.value)),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CaseScreen(pack: pack, index: index),
                  ),
                ),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('go'));
  await tester.pumpAndSettle();
}

CaseGrid gridOf(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

Future<void> select(WidgetTester tester, CaseDef c, int p) async {
  if (gridOf(tester).session.selected == p) return;
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
  await tester.pump();
}

Future<void> place(WidgetTester tester, CaseDef c, int p, int cell) async {
  await select(tester, c, p);
  await tapSquare(tester, c, cell);
  await tester.pumpAndSettle();
}

final Finder _next = find.byKey(const ValueKey<String>('hint-next'));
final Finder _close = find.byKey(const ValueKey<String>('hint-close'));

/// Asks for a hint, steps through it with a picture of each step (up to
/// [shots]), logs it, closes it. Returns the walk's person and square.
Future<(int, int, bool)?> hintThrough(
  Run run,
  CaseDef c,
  String tag, {
  int shots = 3,
}) async {
  final tester = run.tester;
  await tester.tap(find.byTooltip(words.hintButton));
  await tester.pumpAndSettle();
  if (find.byType(HintBar).evaluate().isEmpty) {
    run.note('no hint bar after the hint button ($tag)');
    return null;
  }
  await run.save('${tag}_hint_1', texts: shots > 0);
  for (var i = 0; i < 40 && _next.evaluate().isNotEmpty; i++) {
    await tester.tap(_next);
    await tester.pumpAndSettle();
    if (i + 2 <= shots) await run.save('${tag}_hint_${i + 2}');
  }
  final bar = tester.widget<HintBar>(find.byType(HintBar));
  final walk = bar.walk;
  run.log.writeln(
    '\n  HINT ${walk.wrong ? 'WRONG ' : ''}about '
    '${c.people[walk.person].name} -> ${c.cellLabel(walk.cell)} '
    '(${walk.steps.length} steps)',
  );
  for (final s in walk.steps) {
    run.log.writeln('   - ${s.text}  [left ${s.left.length}]');
  }
  if (walk.closing.isNotEmpty) run.log.writeln('   = ${walk.closing}');
  if (!walk.wrong) {
    final left = walk.steps.last.left;
    if (left.length != 1 || left.first != c.solution![walk.person]) {
      run.note('HINT does not lead to the answer');
    }
  }
  if (shots > 0) await run.save('${tag}_hint_last');
  await tester.tap(_close);
  await tester.pumpAndSettle();
  return (walk.person, walk.cell, walk.wrong);
}

/// Hints until solved: each hint's person put where it says.
Future<void> hintUntilSolved(Run run, CaseDef c, {int shotsEach = 1}) async {
  final tester = run.tester;
  for (var k = 0; k < c.people.length + 4; k++) {
    if (gridOf(tester).session.solved) break;
    final h = await hintThrough(
      run,
      c,
      'h${k + 1}',
      shots: k < 3 ? 3 : shotsEach,
    );
    if (h == null) break;
    final (p, cell, wrong) = h;
    if (wrong) {
      await place(tester, c, p, c.solution![p]);
    } else {
      await place(tester, c, p, cell);
    }
  }
  await run.save('solved');
  if (!gridOf(tester).session.solved) run.note('NOT SOLVED after the hints');
}

/// The cases of [tier] in [mode] for which [ok] holds, by index.
List<(int, CaseDef)> casesWhere(
  Mode mode,
  bool Function(CaseDef) ok, {
  String? tier,
}) {
  final out = <(int, CaseDef)>[];
  for (final MapEntry(key: t, value: pack) in packsFor(mode).entries) {
    if (tier != null && t != tier) continue;
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (ok(c)) out.add((i, c));
    }
  }
  return out;
}

String tierOf(Mode mode, CaseDef c) {
  for (final MapEntry(key: t, value: pack) in packsFor(mode).entries) {
    if (pack.any((String s) => readHeader(s).id == c.id)) return t;
  }
  return 'huge';
}

/// The Very hard case of [mode] with the most squares, ties to the
/// longest area name in the language in use.
(int, CaseDef) biggest(Mode mode) {
  final all = casesWhere(mode, (_) => true, tier: 'huge');
  int size(CaseDef c) => c.cells.length;
  int longName(CaseDef c) => c.areas
      .map(
        (AreaDef a) =>
            words.name(NameKind.area, a.name, place: c.setting).length,
      )
      .fold(0, (int a, int b) => a > b ? a : b);
  all.sort((a, b) {
    final s = size(b.$2).compareTo(size(a.$2));
    return s != 0 ? s : longName(b.$2).compareTo(longName(a.$2));
  });
  return all.first;
}

Future<void> prepare(WidgetTester tester, Language language) async {
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  addTearDown(tester.view.reset);
  Progress.init(MemoryStore());
  speak(language);
  Progress.language.value = language;
}

void main() {
  tearDown(() {
    dropTestWordings();
    ReadyCases.reset();
  });
  final on = Platform.environment['RUBY_EXPLORE'] != null;
  final only = Platform.environment['RUBY_F_ONLY'];
  bool wanted(String name) => on && (only == null || name.contains(only));

  // 1. Landscape: the biggest Very hard case of each mode on every
  // landscape screen, a different language each time; the main page and
  // the list too.
  const langs = <Language>[
    Language.de,
    Language.ro,
    Language.pl,
    Language.fr,
    Language.ptPt,
    Language.it,
    Language.es,
    Language.ptBr,
    Language.enUs,
  ];
  for (final mode in Mode.values) {
    for (final (i, size) in landscapes.indexed) {
      final language = langs[(i + mode.index * 2) % langs.length];
      final tag =
          'L_${mode.name}_${size.width.round()}x${size.height.round()}_${language.code}';
      testWidgets('F $tag', (tester) async {
        if (!wanted(tag)) return;
        await prepare(tester, language);
        screen(tester, size);
        final run = Run(tester, '$root/$tag');
        // The main page and the list.
        Progress.setMode(mode);
        await tester.pumpWidget(
          RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
        );
        await tester.pumpAndSettle();
        await run.save('home');
        await openDoor(tester, mode);
        final tab = find.text(tierLabel(Tier.huge));
        await tester.ensureVisible(tab);
        await tester.pumpAndSettle();
        await tester.tap(tab, warnIfMissed: false);
        await tester.pumpAndSettle();
        await run.save('list_very_hard');
        final (index, c) = biggest(mode);
        run.log.writeln(
          '# $tag case ${c.id} ${c.grids.map((g) => '${g.rows}x${g.cols}').join('+')}',
        );
        await openCase(tester, packsFor(mode)['huge']!, index, mode);
        await run.save('case_open');
        // The tabs of the areas: their names, as drawn.
        // Select the first person; a wrong placement and its card line.
        final p = c.people.indexWhere((Person x) => !x.isSilent);
        final wrong = c.cells
            .map((Cell x) => x.index)
            .firstWhere(
              (int x) =>
                  x != c.solution![p] &&
                  c.canOccupy(x) &&
                  c.cells[x].row != c.cells[c.solution![p]].row,
            );
        await place(tester, c, p, wrong);
        await run.save('wrong_piece');
        final mis = find.byKey(ValueKey<String>('misplaced-${c.people[p].id}'));
        if (mis.evaluate().isNotEmpty) {
          await tester.ensureVisible(mis);
          await tester.pumpAndSettle();
          await run.save('wrong_line');
        } else {
          run.note('no wrong-square line');
        }
        await hintThrough(run, c, 'wrong', shots: 2);
        await tester.tap(find.byKey(const ValueKey<String>('undo')));
        await tester.pumpAndSettle();
        await hintThrough(run, c, 'first', shots: 4);
        // Scroll the cards to the end.
        final scrolls = find.byType(Scrollable);
        if (scrolls.evaluate().isNotEmpty) {
          final s = tester.state<ScrollableState>(scrolls.last);
          s.position.jumpTo(s.position.maxScrollExtent);
          await tester.pumpAndSettle();
          await run.save('cards_end');
          s.position.jumpTo(0);
          await tester.pumpAndSettle();
        }
        // Solved.
        final session = gridOf(tester).session;
        for (var q = 0; q < c.people.length - 1; q++) {
          session.place(q, c.solution![q]);
        }
        await place(tester, c, c.people.length - 1, c.solution!.last);
        await run.save('solved');
        if (!session.solved) run.note('NOT SOLVED');
        run.close();
      });
    }
  }

  // 2. Portrait and landscape: two-grid, liar and "everyone" cases, hinted
  // until solved, one per mode, in three languages each.
  final kinds = <String, bool Function(CaseDef)>{
    'twogrid': (c) => c.grids.length > 1,
    'liar': (c) => c.liar,
    'everyone': (c) => c.clues.any((Clue x) => x.subject == null),
  };
  final kindLangs = <String, List<Language>>{
    'twogrid': [Language.fr, Language.pl, Language.enGb],
    'liar': [Language.it, Language.ro, Language.de],
    'everyone': [Language.es, Language.ptBr, Language.enUs],
  };
  for (final MapEntry(key: kind, value: ok) in kinds.entries) {
    for (final mode in Mode.values) {
      final language = kindLangs[kind]![mode.index];
      final tag = 'K_${kind}_${mode.name}_${language.code}';
      testWidgets('F $tag', (tester) async {
        if (!wanted(tag)) return;
        await prepare(tester, language);
        screen(tester, portrait);
        final run = Run(tester, '$root/$tag');
        // The hardest such case: the last level that has one.
        final all = casesWhere(mode, ok);
        if (all.isEmpty) {
          run.note('no $kind case in ${mode.name}');
          run.close();
          return;
        }
        final (index, c) = all.last;
        final tier = tierOf(mode, c);
        run.log.writeln(
          '# $tag case ${c.id} ($tier) '
          '${c.grids.map((g) => '${g.rows}x${g.cols}').join('+')} liar=${c.liar}',
        );
        for (final clue in c.clues) {
          run.log.writeln(
            '  ${clue.holds(c, c.solution!) ? 'T' : 'F'} '
            '${clue.subject == null ? '(all)' : c.people[clue.subject!].name}: '
            '${describeClue(c, clue, mode)}',
          );
        }
        await openCase(tester, packsFor(mode)[tier]!, index, mode);
        await run.save('case_open');
        await hintUntilSolved(run, c);
        // The same solved board on its side.
        screen(tester, landscapes[0]);
        await tester.pumpAndSettle();
        await run.save('solved_landscape');
        screen(tester, landscapes[2]);
        await tester.pumpAndSettle();
        await run.save('solved_folded');
        run.close();
      });
    }
  }

  // 3. Every piece placed wrong once, portrait: the card lines, checked
  // against the reasons (the machine scan checks their truth).
  for (final (mode, language) in <(Mode, Language)>[
    (Mode.detective, Language.ro),
    (Mode.cat, Language.de),
    (Mode.christmas, Language.ptPt),
  ]) {
    final tag = 'W_${mode.name}_${language.code}';
    testWidgets('F $tag', (tester) async {
      if (!wanted(tag)) return;
      await prepare(tester, language);
      screen(tester, portrait);
      final run = Run(tester, '$root/$tag');
      final (index, c) = biggest(mode);
      run.log.writeln('# $tag case ${c.id}');
      await openCase(tester, packsFor(mode)['huge']!, index, mode);
      // Half placed right first, so that clashes can be told.
      final n = c.people.length;
      final session = gridOf(tester).session;
      for (var q = 0; q < n ~/ 2; q++) {
        session.place(q, c.solution![q]);
      }
      await tester.pumpAndSettle();
      for (var p = n ~/ 2; p < n; p++) {
        if (c.people[p].isSilent) continue;
        final taken = session.pos.toSet();
        final wrong = c.cells
            .map((Cell x) => x.index)
            .where(
              (int x) =>
                  x != c.solution![p] && c.canOccupy(x) && !taken.contains(x),
            )
            .toList();
        final at = wrong[(p * 7) % wrong.length];
        await place(tester, c, p, at);
        final line = noticeWrongSquare(c, session.pos, p, mode);
        run.log.writeln('  ${c.people[p].name} on ${c.cellLabel(at)}: "$line"');
        final mis = find.byKey(ValueKey<String>('misplaced-${c.people[p].id}'));
        if (mis.evaluate().isNotEmpty) {
          await tester.ensureVisible(mis);
          await tester.pumpAndSettle();
          await run.save('wrong_${c.people[p].name}');
        } else {
          run.note('no wrong line on the card of ${c.people[p].name}');
          await run.save('wrong_${c.people[p].name}_noline');
        }
        await tester.tap(find.byKey(const ValueKey<String>('undo')));
        await tester.pumpAndSettle();
      }
      run.close();
    });
  }

  // 4. Interactions, one game each, portrait.
  testWidgets('F I_undo_after_start_again', (tester) async {
    if (!wanted('I_undo')) return;
    await prepare(tester, Language.fr);
    screen(tester, portrait);
    final run = Run(tester, '$root/I_undo_after_start_again_fr');
    final (index, c) = biggest(Mode.cat);
    await openCase(tester, packsFor(Mode.cat)['huge']!, index, Mode.cat);
    for (var p = 0; p < 4; p++) {
      await place(tester, c, p, c.solution![p]);
    }
    await setXMode(tester, on: true);
    final free = c.cells
        .map((Cell x) => x.index)
        .where(
          (int x) => c.canOccupy(x) && gridOf(tester).session.personAt(x) < 0,
        )
        .take(3)
        .toList();
    for (final x in free) {
      await tapSquare(tester, c, x);
      await tester.pumpAndSettle();
    }
    await setXMode(tester, on: false);
    final before = List<int>.of(gridOf(tester).session.pos);
    await run.save('four_placed_three_crosses');
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    await run.save('start_again');
    if (!gridOf(tester).session.empty) run.note('start again left pieces');
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    await run.save('undo');
    final after = gridOf(tester).session.pos;
    if (after.join(',') != before.join(',')) {
      run.note(
        'UNDO after start again did not bring the board back: '
        '$before vs $after',
      );
    }
    // Undo again: takes back the last cross, then a piece.
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    await run.save('undo_2');
    // Start again twice in a row, then one undo.
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    await run.save('restart_twice_undo');
    if (gridOf(tester).session.empty) {
      run.note('two Start agains then one undo: the board stays empty');
    }
    run.close();
  });

  testWidgets('F I_x_drag_across_areas', (tester) async {
    if (!wanted('I_x_drag')) return;
    await prepare(tester, Language.pl);
    screen(tester, portrait);
    final run = Run(tester, '$root/I_x_drag_across_areas_pl');
    final (index, c) = biggest(Mode.detective);
    await openCase(
      tester,
      packsFor(Mode.detective)['huge']!,
      index,
      Mode.detective,
    );
    await place(tester, c, 0, c.solution![0]);
    await setXMode(tester, on: true);
    // A stroke along the whole of row 3 and down column 5: across areas,
    // over objects, over a placed person.
    final g = c.grids[0];
    final row = <int>[
      for (var k = 0; k < g.cols; k++)
        if (g.cellAt[2][k] >= 0) g.cellAt[2][k],
    ];
    final col = <int>[
      for (var r = 0; r < g.rows; r++)
        if (g.cellAt[r][4] >= 0) g.cellAt[r][4],
    ];
    await dragCrosses(tester, c, row.first, row.skip(1).toList());
    await run.save('row_stroke');
    await dragCrosses(tester, c, col.first, col.skip(1).toList());
    await run.save('column_stroke');
    // A diagonal stroke through the corner squares.
    final diag = <int>[
      for (var i = 0; i < g.rows && i < g.cols; i++)
        if (g.cellAt[i][i] >= 0) g.cellAt[i][i],
    ];
    await dragCrosses(tester, c, diag.first, diag.skip(1).toList());
    await run.save('diagonal_stroke');
    final s = gridOf(tester).session;
    run.log.writeln('  crosses: ${s.notes.length}');
    // Begun on a cross: erases.
    await dragCrosses(tester, c, row.first, row.skip(1).toList());
    await run.save('row_erased');
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    await run.save('undo_erase');
    await setXMode(tester, on: false);
    run.close();
  });

  testWidgets('F I_language_heads_numbers_mid_case', (tester) async {
    if (!wanted('I_language')) return;
    await prepare(tester, Language.enGb);
    screen(tester, portrait);
    final run = Run(tester, '$root/I_language_heads_numbers_mid_case');
    Progress.setMode(Mode.christmas);
    await tester.pumpWidget(
      RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
    );
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.christmas);
    final tab = find.text(tierLabel(Tier.huge));
    await tester.ensureVisible(tab);
    await tester.pumpAndSettle();
    await tester.tap(tab, warnIfMissed: false);
    await tester.pumpAndSettle();
    final row = find.byKey(
      ValueKey<String>(parseCase(packsFor(Mode.christmas)['huge']!.first).id),
    );
    await tester.tap(row);
    await tester.pumpAndSettle();
    final c = parseCase(packsFor(Mode.christmas)['huge']!.first);
    await place(tester, c, 0, c.solution![0]);
    await place(
      tester,
      c,
      1,
      c.cells
          .firstWhere(
            (Cell x) =>
                c.canOccupy(x.index) &&
                x.index != c.solution![1] &&
                x.index != c.solution![0] &&
                c.cells[c.solution![0]].row != x.row &&
                c.cells[c.solution![0]].col != x.col,
          )
          .index,
    );
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    await run.save('en_hint_open');
    for (final language in <Language>[
      Language.de,
      Language.ro,
      Language.enUs,
    ]) {
      await tester.tap(find.byType(AppMenu));
      await tester.pumpAndSettle();
      await tester.tap(find.text(words.languageLabel).last);
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(ValueKey<String>('language-${language.code}')),
      );
      await tester.pumpAndSettle();
      await run.save('now_${language.code}');
    }
    // Heads to letters, numbers off and on, with the hint still open or not.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await run.save('menu');
    await tester.tap(find.text(words.lettersLabel).last);
    await tester.pumpAndSettle();
    await run.save('letters');
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(words.gridNumbersLabel).last);
    await tester.pumpAndSettle();
    await run.save('letters_no_numbers');
    // A tap on a square still lands where it is drawn, numbers off.
    await place(tester, c, 2, c.solution![2]);
    await run.save('placed_numbers_off');
    if (gridOf(tester).session.pos[2] != c.solution![2]) {
      run.note('a tap with numbers off missed its square');
    }
    Progress.setHeads(value: true);
    Progress.setGridNumbers(value: true);
    await tester.pumpAndSettle();
    await run.save('heads_numbers_back');
    run.close();
  });

  // 5. Random cases: "Generate a random case" and "Generate another" in
  // each mode, made by the real generator on this thread.
  for (final (mode, language, tier) in <(Mode, Language, Tier)>[
    (Mode.detective, Language.es, Tier.hard),
    (Mode.cat, Language.it, Tier.normal),
    (Mode.christmas, Language.pl, Tier.easy),
  ]) {
    final tag = 'R_${mode.name}_${tier.name}_${language.code}';
    testWidgets('F $tag', (tester) async {
      if (!wanted(tag)) return;
      await prepare(tester, language);
      screen(tester, portrait);
      final run = Run(tester, '$root/$tag');
      var seed = 101;
      ReadyCases.maker = (Tier t, {required Mode mode}) async =>
          RandomCases.make(t, seed++, mode: mode);
      ReadyCases.wanted = () => <(Tier, Mode)>[];
      Progress.setMode(mode);
      await tester.pumpWidget(
        RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
      );
      await tester.pumpAndSettle();
      await openDoor(tester, mode);
      final tab = find.text(tierLabel(tier));
      await tester.ensureVisible(tab);
      await tester.pumpAndSettle();
      await tester.tap(tab, warnIfMissed: false);
      await tester.pumpAndSettle();
      final button = find.byKey(ValueKey<String>('random-${tier.name}'));
      await tester.scrollUntilVisible(
        button,
        3000,
        scrollable: find
            .descendant(
              of: find.byType(ListView).hitTestable().first,
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pumpAndSettle();
      await run.save('list_random_button');
      await tester.tap(button);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
      await run.save('random_case');
      if (find.byType(CaseGrid).evaluate().isEmpty) {
        run.note('no case after Generate a random case');
        run.close();
        return;
      }
      final c = gridOf(tester).session.c;
      run.log.writeln('# random ${c.id} "${c.title}"');
      for (final clue in c.clues) {
        run.log.writeln('  ${describeClue(c, clue, mode)}');
      }
      await hintThrough(run, c, 'random', shots: 2);
      final session = gridOf(tester).session;
      for (var q = 0; q < c.people.length - 1; q++) {
        session.place(q, c.solution![q]);
      }
      await place(tester, c, c.people.length - 1, c.solution!.last);
      await run.save('random_solved');
      final another = find.byKey(const ValueKey<String>('solved-another'));
      if (another.evaluate().isEmpty) {
        run.note('no "Generate another" on a solved random case');
      } else {
        await tester.tapAt(tester.getCenter(another));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();
        await run.save('another');
        final d = gridOf(tester).session.c;
        run.log.writeln('# another ${d.id} "${d.title}"');
        if (d.id == c.id) run.note('"Generate another" gave the same case');
      }
      // Back to the list: how the random case shows there.
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      await run.save('back_to_list');
      run.close();
    }, timeout: const Timeout(Duration(minutes: 20)));
  }

  // 6. Area names the machine scan found cut (portrait, the board as wide
  // as the phone): one picture each.
  for (final (mode, tier, id, language) in <(Mode, String, String, Language)>[
    (Mode.christmas, 'easy', 'christmas-easy-074', Language.ptBr),
    (Mode.cat, 'normal', 'cat-normal-059', Language.ptPt),
    (Mode.christmas, 'normal', 'christmas-normal-033', Language.it),
    (Mode.christmas, 'huge', 'christmas-huge-079', Language.pl),
    (Mode.christmas, 'normal', 'christmas-normal-078', Language.ro),
  ]) {
    final tag = 'T_${id}_${language.code}';
    testWidgets('F $tag', (tester) async {
      if (!wanted(tag)) return;
      await prepare(tester, language);
      screen(tester, portrait);
      final run = Run(tester, '$root/$tag');
      final pack = packsFor(mode)[tier]!;
      final index = pack.indexWhere((String s) => readHeader(s).id == id);
      await openCase(tester, pack, index, mode);
      await run.save('case_open');
      run.close();
    });
  }
}
