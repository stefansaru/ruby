// The order the board is drawn in (owner, 2026-12-03, problem 51; tutorial
// audit A3; APP-UX-008), the player's crosses drawn as the game's (problem
// 50; APP-GAM-017) and every head 90% of its square (problem 47;
// APP-GAM-015), read from the calls of the grid's painter with the art.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/floor_paint.dart';

import '../engine/fixtures.dart';

const Size _box = Size(360, 360);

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
      body: SizedBox.fromSize(
        size: _box,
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

/// The calls that draw one of [images].
List<int> _drawing(List<(Symbol, List<dynamic>)> calls, Set<ui.Image> images) =>
    <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawImageRect &&
            images.any((ui.Image m) => identical(m, calls[i].$2.first)))
          i,
    ];

/// The lines drawn in [colour] [width] wide.
List<int> _lines(
  List<(Symbol, List<dynamic>)> calls,
  Color colour,
  double width,
) => <int>[
  for (var i = 0; i < calls.length; i++)
    if (calls[i].$1 == #drawLine &&
        (calls[i].$2[2] as Paint).color.toARGB32() == colour.toARGB32() &&
        ((calls[i].$2[2] as Paint).strokeWidth - width).abs() < 1e-6)
      i,
];

void main() {
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
  testWidgets('APP-UX-008 APP-UX-060 the board is drawn in order: floor tiles, thin '
      'dark grey grid lines, walls, objects, doors and windows, people, '
      'crosses, tabs (the tabs over the openings since 2026-12-10, the '
      'crosses over the people since 2026-12-11, the openings under the '
      'people since 2026-12-12)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final c = board(<String>[
      'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
    ]);
    final s = CaseSession(c);
    // Anna on her stool and Ben in the Garden: their rows and columns are
    // crossed.
    s
      ..place(0, c.solution![0])
      ..place(1, c.solution![1]);
    await _pump(tester, s);
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box);

    // The floors: a drawing a square, or one picture of the floors painted
    // by code (owner, 2026-12-11).
    final floors = _drawing(calls, <ui.Image>{
      for (final a in c.areas) art.floor(a.name, c.setting)!,
      if (PaintedFloors.of(c, 0).image case final ui.Image painted) painted,
    });
    final grid = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawRect &&
            (calls[i].$2[1] as Paint).style == PaintingStyle.stroke &&
            (calls[i].$2[1] as Paint).color.toARGB32() ==
                gridLineColor.toARGB32())
          i,
    ];
    final walls = _lines(calls, boardInk, g.cell * 0.09);
    // The walls down the board, under every object; each wall across is
    // drawn with the objects since 2026-12-12 (owner, "7: draw couch on top
    // of wall"; test/widgets/wall_order_test.dart).
    final wallsDown = <int>[
      for (final i in walls)
        if ((calls[i].$2[0] as Offset).dx == (calls[i].$2[1] as Offset).dx) i,
    ];
    final objects = _drawing(calls, <ui.Image>{
      for (final k in c.kinds)
        for (var v = 0; v < 4; v++)
          if (art.object(k.name, v) case final ui.Image image) image,
    });
    final crosses = _lines(calls, boardInk, g.cell * 0.05);
    final people = _drawing(calls, <ui.Image>{
      for (var p = 0; p < 2; p++)
        pieceOf(
          art,
          c.people[p],
          Mode.detective,
          findOf(c),
          heads: true,
        ).image!,
    });
    final tabs = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawPath) i,
    ];
    final openings = _drawing(calls, <ui.Image>{
      art.object('door')!,
      art.object('window')!,
    });
    // One grid line round every square, as many floors at the least.
    expect(grid, hasLength(c.cells.length));
    for (final (String name, List<int> group) in <(String, List<int>)>[
      ('floors', floors),
      ('walls', walls),
      ('objects', objects),
      ('crosses', crosses),
      ('people', people),
      ('tabs', tabs),
      ('openings', openings),
    ]) {
      expect(group, isNotEmpty, reason: name);
    }
    // Each over the one before; the tabs last, over the doors and windows
    // too (owner, 2026-12-10: "The area label should appear on top of the
    // windows"; the openings lay over the tabs until then).
    final order = <(String, List<int>)>[
      ('floors', floors),
      ('grid lines', grid),
      ('walls down the board', wallsDown),
      ('objects', objects),
      // Doors and windows before every head since the emulator audit of
      // 2026-12-12 (an open door's leaf over Ginger's head, a window over
      // Ben's chin); over the people from 2026-12-02 until then.
      ('openings', openings),
      // The people before the crosses since 2026-12-11: the weather falls
      // between them, over the heads and under the player's marks
      // (docs/ArtStyle.md 11); a cross is on an empty square, so nothing
      // else changes (crosses before people from 2026-12-03 until then).
      ('people', people),
      ('crosses', crosses),
      ('tabs', tabs),
    ];
    for (var i = 1; i < order.length; i++) {
      expect(
        order[i].$2.first,
        greaterThan(order[i - 1].$2.last),
        reason: '${order[i].$1} over ${order[i - 1].$1}',
      );
    }
    // The grid lines: thin and dark grey.
    final line = calls[grid.first].$2[1] as Paint;
    expect(line.strokeWidth, closeTo(gridLineWidth(g.cell), 1e-6));
    expect(line.strokeWidth, lessThan(g.cell * 0.03));
    expect(gridLineColor.computeLuminance(), lessThan(0.1));
    expect(gridLineColor.r, gridLineColor.g);
    expect(gridLineColor.g, gridLineColor.b);
    expect(gridLineWidth(10), 1);
  });

  testWidgets('APP-GAM-017 a cross of the player is drawn the very same '
      'way as a cross of the game', (tester) async {
    final c = board(<String>[
      'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
    ]);
    final s = CaseSession(c)..place(1, c.solution![1]);
    final game = s.crossedOut;
    expect(game, isNotEmpty);
    // The player's cross on a square the game has not crossed.
    final mine = c.cells
        .firstWhere(
          (Cell x) =>
              c.canOccupy(x.index) &&
              !game.contains(x.index) &&
              s.personAt(x.index) < 0,
        )
        .index;
    expect(s.toggleNote(mine), isTrue);
    await _pump(tester, s);
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box);
    // Every line of a cross: in the board's ink or its pale edge, under a
    // wall's width.
    final ink = <(Offset, Offset, Paint)>[
      for (final (method, args) in calls)
        if (method == #drawLine &&
            (args[2] as Paint).color.toARGB32() == boardInk.toARGB32() &&
            (args[2] as Paint).strokeWidth < g.cell * 0.09 - 1e-6)
          (args[0] as Offset, args[1] as Offset, args[2] as Paint),
    ];
    // Two strokes per crossed square, the player's among them.
    expect(ink, hasLength(2 * (game.length + 1)));
    final widths = ink.map((x) => x.$3.strokeWidth).toSet();
    final lengths = ink.map((x) => (x.$2 - x.$1).distance.toStringAsFixed(6));
    expect(widths, hasLength(1));
    expect(lengths.toSet(), hasLength(1));
    final x = c.cells[mine];
    final square = g.rectOf(x.row, x.col);
    expect(
      ink.where((l) => square.contains(l.$1) && square.contains(l.$2)),
      hasLength(2),
    );
  });

  testWidgets('APP-GAM-015 APP-UX-014 APP-UX-073 every head is 90% of its square, on a '
      'bare floor and on an object', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final c = board(<String>[
      'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
    ]);
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    await _pump(tester, s);
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box);
    var onObject = 0;
    for (var p = 0; p < c.people.length - 1; p++) {
      final image = pieceOf(
        art,
        c.people[p],
        Mode.detective,
        findOf(c),
        heads: true,
      ).image!;
      final at = _drawing(calls, <ui.Image>{image});
      expect(at, isNotEmpty, reason: c.people[p].name);
      final into = calls[at.first].$2[2] as Rect;
      expect(into.width, closeTo(g.cell * headShare, 1e-6));
      expect(into.height, closeTo(g.cell * headShare, 1e-6));
      if (c.cells[c.solution![p]].kind >= 0) onObject++;
    }
    // Anna and Cora stand on stools.
    expect(onObject, 2);
  });
}
