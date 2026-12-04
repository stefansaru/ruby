// The magnifying glass: its handle points away from the nearest edge or
// corner, the whole glass stays inside the board, and a solved board
// keeps it over the find (owner, 2026-12-03, problem 46; APP-GAM-016).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../engine/fixtures.dart';

/// Every call the grid's painter makes, with its arguments.
List<(Symbol, List<dynamic>)> _calls(WidgetTester tester) {
  final calls = <(Symbol, List<dynamic>)>[];
  expect(
    find.descendant(
      of: find.byKey(const ValueKey<String>('grid')),
      matching: find.byType(CustomPaint),
    ),
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((method, args));
      return true;
    }),
  );
  return calls;
}

Future<void> _pump(WidgetTester tester, CaseSession s) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: SizedBox(
        width: 360,
        height: 360,
        child: Align(
          alignment: Alignment.topLeft,
          child: CaseGrid(
            key: const ValueKey<String>('grid'),
            session: s,
            gridIndex: 0,
            onTapCell: (_) {},
          ),
        ),
      ),
    ),
  ),
);

void main() {
  test('APP-GAM-016 the handle points away from the nearest edge or corner: '
      'every corner, every edge and the middle', () {
    // A grid of five: the middle is row 3, column 3 (index 2).
    const n = 5;
    final cases = <String, ((int, int), (int, int))>{
      'top left': ((0, 0), (1, 1)),
      'top right': ((0, 4), (-1, 1)),
      'bottom left': ((4, 0), (1, -1)),
      // The owner's example: find bottom-right, handle north-west.
      'bottom right': ((4, 4), (-1, -1)),
      'top edge': ((0, 2), (1, 1)),
      'bottom edge': ((4, 2), (1, -1)),
      'left edge': ((2, 0), (1, 1)),
      'right edge': ((2, 4), (-1, 1)),
      // The middle: south-east, the way the drawing lies.
      'middle': ((2, 2), (1, 1)),
      'near the top right': ((1, 3), (-1, 1)),
      'near the bottom left': ((3, 1), (1, -1)),
    };
    cases.forEach((String name, ((int, int), (int, int)) v) {
      final ((row, col), way) = v;
      expect(glassWay(row, col, n, n), way, reason: name);
    });
    // On a grid of an even size there is no middle: each half points in.
    expect(glassWay(1, 1, 4, 4), (1, 1));
    expect(glassWay(2, 2, 4, 4), (-1, -1));
    expect(glassWay(0, 5, 12, 6), (-1, 1));
  });

  test('APP-GAM-016 the lens is centred on its square and the whole glass '
      'is inside the board on every square of every grid from four to '
      'twelve, with and without numbers; smaller at the edge, never '
      'smaller than it must be', () {
    for (var rows = 4; rows <= 12; rows++) {
      for (var cols = 4; cols <= 12; cols++) {
        for (final numbers in <bool>[true, false]) {
          final grid = GridDef('Home', rows, cols, const <List<int>>[]);
          final g = GridGeometry(grid, const Size(360, 360), numbers: numbers);
          final half = g.cell * 0.09 / 2;
          final board = Rect.fromLTWH(
            g.margin,
            g.margin,
            cols * g.cell,
            rows * g.cell,
          ).inflate(half + 1e-6);
          for (var r = 0; r < rows; r++) {
            for (var k = 0; k < cols; k++) {
              final centre = glassCentre(g, r, k);
              final fit = glassFit(g, r, k);
              final ring = Rect.fromCircle(
                center: centre,
                radius: g.cell * UiArt.glassRing * fit,
              );
              final (dx, dy) = glassWay(r, k, rows, cols);
              final handle =
                  centre +
                  Offset(dx.toDouble(), dy.toDouble()) *
                      (g.cell * UiArt.glassHandle * fit);
              final where = '$rows x $cols at $r, $k';
              expect(board.contains(ring.topLeft), isTrue, reason: where);
              expect(board.contains(ring.bottomRight), isTrue, reason: where);
              expect(board.contains(handle), isTrue, reason: where);
              // Centred on the find (owner, 2026-12-04: "please center the
              // magnifying glass").
              expect(centre, g.rectOf(r, k).center, reason: where);
              // Full size away from the edge; at the edge just small
              // enough: the ring touches the board's outer edge.
              final edge = r == 0 || k == 0 || r == rows - 1 || k == cols - 1;
              if (!edge) {
                expect(fit, 1, reason: where);
              } else {
                expect(fit, lessThan(1), reason: where);
                expect(fit, greaterThan(0.8), reason: where);
              }
              if (edge) {
                final touches =
                    (ring.left - board.left).abs() < 1e-3 ||
                    (ring.right - board.right).abs() < 1e-3 ||
                    (ring.top - board.top).abs() < 1e-3 ||
                    (ring.bottom - board.bottom).abs() < 1e-3;
                expect(touches, isTrue, reason: where);
              }
            }
          }
        }
      }
    }
  });

  testWidgets('APP-GAM-016 APP-GAM-015 a solved board draws the glass over '
      'the find, handle inward, and no ring round any piece; a board not '
      'solved has no glass', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final magnifier = Art.loaded.value!.ui_(UiArt.magnifier);
    expect(magnifier, isNotNull);
    // Eva, the silent piece, on the bottom row in column 2.
    final c = board(<String>[
      'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
    ]);
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length - 1; p++) {
      s.place(p, c.solution![p]);
    }
    await _pump(tester, s);
    expect(
      _calls(tester).where(
        (x) => x.$1 == #drawImageRect && identical(x.$2.first, magnifier),
      ),
      isEmpty,
    );
    // The find on a wrong square: still no glass.
    final wrong = c.cells
        .firstWhere(
          (Cell x) =>
              c.canOccupy(x.index) &&
              !c.solution!.contains(x.index) &&
              x.row == 4,
        )
        .index;
    s.place(c.silent, wrong);
    await _pump(tester, s);
    expect(
      _calls(tester).where(
        (x) => x.$1 == #drawImageRect && identical(x.$2.first, magnifier),
      ),
      isEmpty,
    );
    // Solved.
    s.place(c.silent, c.solution![c.silent]);
    expect(s.solved, isTrue);
    await _pump(tester, s);
    final calls = _calls(tester);
    final at = calls.indexWhere(
      (x) => x.$1 == #drawImageRect && identical(x.$2.first, magnifier),
    );
    expect(at, greaterThan(0));
    // Drawn where [glassCentre] says, turned by [glassWay]: the last
    // translate and scale before it.
    final translate = calls.sublist(0, at).lastWhere((x) => x.$1 == #translate);
    final scale = calls.sublist(0, at).lastWhere((x) => x.$1 == #scale);
    final x = c.cells[c.solution![c.silent]];
    final g = GridGeometry(c.grids.first, const Size(360, 360));
    final centre = glassCentre(g, x.row, x.col);
    expect(translate.$2[0], closeTo(centre.dx, 1e-6));
    expect(translate.$2[1], closeTo(centre.dy, 1e-6));
    // Bottom row, column 2 of 5: handle to the north-east; smaller, to
    // stay inside the board with the lens centred (2026-12-04).
    final fit = glassFit(g, x.row, x.col);
    expect(fit, lessThan(1));
    expect(scale.$2[0], closeTo(fit, 1e-9));
    expect(scale.$2[1], closeTo(-fit, 1e-9));
    // No ring round any piece: with every head drawn, no circle at all.
    expect(calls.where((x) => x.$1 == #drawCircle), isEmpty);
    // Under the tabs (tutorial audit A3).
    expect(calls.indexWhere((x) => x.$1 == #drawPath), greaterThan(at));
  });
}
