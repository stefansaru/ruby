// The magnifying glass: its handle points away from the nearest edge or
// corner, the whole glass stays inside the board, and a solved board
// keeps it over the find (owner, 2026-12-03, problem 46; APP-GAM-016).
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/border_paint.dart';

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
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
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

  test('APP-GAM-016 R48: the handle turns away from a square where someone '
      'stands, mirrored across, then down, then both; as before when every '
      'way is taken or off the grid', () {
    bool none(int r, int k) => false;
    expect(glassWayClear(2, 2, 5, 5, none), (1, 1));
    // Someone south-east of the middle: south-west.
    expect(glassWayClear(2, 2, 5, 5, (r, k) => (r, k) == (3, 3)), (-1, 1));
    // South-east and south-west: north-east.
    expect(glassWayClear(2, 2, 5, 5, (r, k) => r == 3 && (k == 3 || k == 1)), (
      1,
      -1,
    ));
    // In a corner only the way in is on the grid: it stays, taken or not.
    expect(glassWayClear(0, 0, 5, 5, (r, k) => (r, k) == (1, 1)), (1, 1));
    // Every way taken: as glassWay.
    expect(glassWayClear(2, 2, 5, 5, (r, k) => true), (1, 1));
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
    // Bottom row, column 2 of 5: the handle away from the edge would point
    // north-east, over Dan on column 3, row 4; turned away from him to the
    // north-west (R48, 2026-12-09). Smaller, to stay inside the board with
    // the lens centred (2026-12-04).
    final fit = glassFit(g, x.row, x.col);
    expect(fit, lessThan(1));
    expect(scale.$2[0], closeTo(-fit, 1e-9));
    expect(scale.$2[1], closeTo(-fit, 1e-9));
    // No ring round any piece: with every head drawn, no circle at all
    // but the discs of the light (APP-UX-037, since 2026-12-10), which are
    // filled with a gradient, never a stroke.
    expect(
      calls.where(
        (x) => x.$1 == #drawCircle && (x.$2[2] as Paint).shader == null,
      ),
      isEmpty,
    );
    // Under the tabs (tutorial audit A3).
    expect(calls.indexWhere((x) => x.$1 == #drawPath), greaterThan(at));
  });

  test('APP-GAM-016 the glass pulses against the find: smaller while the '
      'find is larger, on one clock, both at rest at the ends of a pulse', () {
    expect(findSwell(0), 1);
    expect(glassBreath(0), 1);
    expect(findSwell(1), closeTo(1, 1e-12));
    expect(glassBreath(1), closeTo(1, 1e-12));
    expect(findSwell(0.5), closeTo(1 + findPulse, 1e-12));
    expect(glassBreath(0.5), closeTo(1 - glassPulse, 1e-12));
    for (var i = 1; i <= 20; i++) {
      final a = (i - 1) / 20;
      final b = i / 20;
      final grows = findSwell(b) > findSwell(a);
      expect(glassBreath(b) < glassBreath(a), grows, reason: '$a to $b');
    }
  });

  testWidgets('APP-GAM-016 every find of every mode fits inside the clear '
      'lens by its visible drawing, at the top of its pulse with the glass '
      'at the bottom of its own, in the middle and in a corner (owner, '
      '2026-12-04, problem 75: the feather toy)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    const grid = GridDef('Home', 5, 5, <List<int>>[]);
    final g = GridGeometry(grid, const Size(360, 360));
    var shrunk = 0;
    var kept = 0;
    for (final key in _findDrawings()) {
      final image = art.drawing(key)!;
      final box = art.figureBox(image);
      expect(box, isNotNull, reason: key);
      for (final (int r, int k) in <(int, int)>[(2, 2), (4, 4), (0, 2)]) {
        final fit = glassFit(g, r, k);
        final radius = findUnderLens(
          cell: g.cell,
          share: headShare,
          reach: findReach(box, thing: true),
          fit: fit,
        );
        // The visible box of the drawing, centred on the lens by
        // [findShift], at the top of the pulse.
        final top = radius * (1 + findPulse);
        final side = 2 * top * thingShare;
        final half = Size(box!.width * side / 2, box.height * side / 2);
        final corner = math.sqrt(
          half.width * half.width + half.height * half.height,
        );
        final lens = g.cell * UiArt.glassClear * fit * (1 - glassPulse);
        expect(corner, lessThanOrEqualTo(lens + 1e-9), reason: '$key $r $k');
        // Never larger than magnified.
        expect(
          radius,
          lessThanOrEqualTo(g.cell * headShare / 2 * findMagnified + 1e-9),
        );
        if (r == 2 && k == 2) {
          radius < g.cell * headShare / 2 * findMagnified - 1e-9
              ? shrunk++
              : kept++;
        }
        // The shift puts the middle of the visible box on the lens.
        final drawn = Rect.fromCenter(
          center: findShift(box, top),
          width: side,
          height: side,
        );
        final visible = Rect.fromLTRB(
          drawn.left + box.left * side,
          drawn.top + box.top * side,
          drawn.left + box.right * side,
          drawn.top + box.bottom * side,
        );
        expect(visible.center.dx, closeTo(0, 1e-9), reason: key);
        expect(visible.center.dy, closeTo(0, 1e-9), reason: key);
      }
    }
    // The feather toy is one that had to be made smaller.
    expect(
      findUnderLens(
        cell: g.cell,
        share: headShare,
        reach: findReach(
          art.figureBox(art.drawing('things/feather_toy')!),
          thing: true,
        ),
        fit: 1,
      ),
      lessThan(g.cell * headShare / 2 * findMagnified),
    );
    expect(shrunk + kept, greaterThan(20), reason: 'every find looked at');
    expect(shrunk, greaterThan(0));
  });

  testWidgets('APP-GAM-016 on the solved board, at the top of the pulse, '
      'the glass is drawn smaller by glassPulse; with reduced motion '
      '(steady) at its size', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final magnifier = Art.loaded.value!.ui_(UiArt.magnifier);
    final c = board(<String>[
      'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
    ]);
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    expect(s.solved, isTrue);
    final x = c.cells[c.solution![c.silent]];
    final g = GridGeometry(c.grids.first, const Size(360, 360));
    final fit = glassFit(g, x.row, x.col);
    for (final steady in <bool>[false, true]) {
      await tester.pumpWidget(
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
                  target: c.silent,
                  targetPulse: const AlwaysStoppedAnimation<double>(0.5),
                  steady: steady,
                ),
              ),
            ),
          ),
        ),
      );
      // The scale just before the drawing of the glass.
      final calls = _calls(tester);
      final at = calls.indexWhere(
        (x) => x.$1 == #drawImageRect && identical(x.$2.first, magnifier),
      );
      expect(at, greaterThan(0));
      final scale = calls.sublist(0, at).lastWhere((x) => x.$1 == #scale);
      final want = steady ? fit : fit * (1 - glassPulse);
      expect(
        (scale.$2[0] as double).abs(),
        closeTo(want, 1e-9),
        reason: 'steady $steady',
      );
    }
  });
}

/// The drawings of the finds: the things and the Christmas lost ones.
List<String> _findDrawings() {
  final out = <String>[];
  for (final dir in <String>['things', 'christmas']) {
    for (final f in Directory('assets/art/$dir').listSync()) {
      final file = f.uri.pathSegments.last;
      if (!file.endsWith('.png')) continue;
      final key = '$dir/${file.substring(0, file.length - 4)}';
      if (Art.isFindDrawing(key)) out.add(key);
    }
  }
  return out;
}
