// Pictures of the board of the round of 2026-12-03 (afternoon), written
// only when RUBY_SHOTS names a folder (into its grid_1203/): the glass on a
// solved board with the find in each corner and the middle (problem 46),
// right and wrong pieces on objects with no outline (problem 47), the
// player's crosses beside the game's (problem 50), the order of the board
// on a Christmas case with reeds (problem 51), and the tabs over the find
// and over a hint's outlines at the end of lessons 1 and 14 (audit A3).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the board, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 1080);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    var shot = 0;
    Future<void> save(
      String name,
      CaseSession s, {
      Mode mode = Mode.detective,
      bool heads = true,
      GridMarks? marks,
    }) async {
      Progress.setMode(mode);
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey<int>(shot++),
          theme: themeFor(),
          home: Scaffold(
            body: Center(
              child: RepaintBoundary(
                key: _boundary,
                child: ColoredBox(
                  color: const Color(0xFFF3E9D2),
                  child: SizedBox(
                    width: 360,
                    height: 360,
                    child: Center(
                      child: CaseGrid(
                        session: s,
                        gridIndex: 0,
                        onTapCell: (_) {},
                        mode: mode,
                        heads: heads,
                        marks: marks,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/grid_1203/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    CaseSession solved(CaseDef c) {
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      return s;
    }

    final all = <String>[for (final pack in casePacks.values) ...pack]
        .map(parseCase)
        .where((CaseDef c) => c.grids.length == 1)
        .toList();

    // 46: the find in each corner and in the middle.
    bool at(CaseDef c, bool Function(int r, int k, int n, int m) where) {
      final x = c.cells[c.solution![c.silent]];
      return where(x.row, x.col, c.grids.first.rows, c.grids.first.cols);
    }

    final spots = <String, bool Function(int, int, int, int)>{
      'top_left': (r, k, n, m) => r == 0 && k == 0,
      'top_right': (r, k, n, m) => r == 0 && k == m - 1,
      'bottom_left': (r, k, n, m) => r == n - 1 && k == 0,
      'bottom_right': (r, k, n, m) => r == n - 1 && k == m - 1,
      'middle': (r, k, n, m) => n.isOdd && r == n ~/ 2 && k == m ~/ 2,
      'bottom_edge': (r, k, n, m) => r == n - 1 && k > 0 && k < m - 1,
    };
    for (final MapEntry(key: name, value: where) in spots.entries) {
      final c = all.firstWhere((CaseDef c) => at(c, where));
      await save('46_solved_find_$name', solved(c));
      if (name == 'bottom_right') {
        await save('46_solved_find_${name}_letters', solved(c), heads: false);
      }
    }

    // 47: right and wrong pieces, on objects and on floors.
    final onObjects = all.firstWhere(
      (CaseDef c) =>
          c.grids.first.rows <= 6 &&
          c.solution!.where((int x) => c.cells[x].kind >= 0).length >= 2,
    );
    CaseSession mixed(CaseDef c) {
      final s = CaseSession(c);
      final free = <int>[
        for (final x in c.cells)
          if (c.canOccupy(x.index) && !c.solution!.contains(x.index)) x.index,
      ];
      final wrongObject = free.firstWhere(
        (int x) => c.cells[x].kind >= 0,
        orElse: () => free.first,
      );
      for (var p = 0; p < c.people.length - 1; p++) {
        s.place(p, c.solution![p]);
      }
      // The last suspect lifted and put on an object of nobody's.
      final last = c.people.length - 2;
      s
        ..remove(last)
        ..place(last, wrongObject);
      return s;
    }

    await save('47_right_and_wrong_on_objects', mixed(onObjects));
    await save(
      '47_right_and_wrong_on_objects_letters',
      mixed(onObjects),
      heads: false,
    );
    await save('47_right_and_wrong_cats', mixed(onObjects), mode: Mode.cat);

    // 50: the player's crosses beside the game's.
    {
      final c = onObjects;
      final s = CaseSession(c)
        ..place(0, c.solution![0])
        ..place(1, c.solution![1]);
      final crossed = s.crossedOut;
      var notes = 0;
      for (final x in c.cells) {
        if (notes < 4 &&
            c.canOccupy(x.index) &&
            !crossed.contains(x.index) &&
            s.personAt(x.index) < 0 &&
            s.toggleNote(x.index)) {
          notes++;
        }
      }
      await save('50_player_crosses_beside_game_crosses', s);
    }

    // 51: a Christmas case of five by five with reeds, on snow and ice.
    {
      final christmas = christmasPackCases.map(parseCase).toList();
      final c = christmas.firstWhere(
        (CaseDef c) =>
            c.grids.length == 1 &&
            c.grids.first.rows <= 6 &&
            c.kinds.any((ObjectKind k) => k.name == 'reeds'),
      );
      await save(
        '51_order_christmas_reeds',
        CaseSession(c),
        mode: Mode.christmas,
      );
      final s = CaseSession(c);
      for (var p = 0; p < 3; p++) {
        s.place(p, c.solution![p]);
      }
      await save('51_order_christmas_reeds_placed', s, mode: Mode.christmas);
    }

    // A3: the end of lessons 1 and 14, the find solved under the glass, in
    // every telling; and a hint's lit areas and rows under the tabs.
    for (final number in <int>[1, 14]) {
      for (final mode in Mode.values) {
        final list = lessonsFor(mode);
        final lesson = lessons[number - 1];
        if (!list.contains(lesson)) continue;
        final c = lessonCase(lesson, mode);
        await save(
          'A3_lesson_${number}_end_${mode.name}',
          solved(c),
          mode: mode,
        );
      }
      final c = lessonCase(lessons[number - 1], Mode.detective);
      await save(
        'A3_lesson_${number}_lit_outlines',
        CaseSession(c)..place(0, c.solution![0]),
        marks: GridMarks(
          letter: 'B',
          areas: <int>{for (var a = 0; a < c.areas.length; a++) a},
          lines: const <(int, bool, int)>[(0, true, 0)],
          left: <int>{c.solution![1]},
        ),
      );
    }
    Progress.setMode(Mode.detective);
  });
}
