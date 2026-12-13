// The tabs that carry the names of the areas, and the row numbers between
// two grids (owner, 2026-12-02; APP-UX-008, APP-UX-010).
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../engine/fixtures.dart';

/// Every call the grid's painter makes, with its arguments; a paragraph
/// (disposed once painted) is kept as the left of where it was drawn.
List<(Symbol, List<dynamic>)> _calls(WidgetTester tester, Finder grid) {
  final calls = <(Symbol, List<dynamic>)>[];
  expect(
    find.descendant(of: grid, matching: find.byType(CustomPaint)),
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((
        method,
        method == #drawParagraph ? <dynamic>[(args[1] as Offset).dx] : args,
      ));
      return true;
    }),
  );
  return calls;
}

Future<void> _pump(
  WidgetTester tester,
  CaseDef c, {
  Size size = const Size(360, 360),
  List<Side?> joined = const <Side?>[null],
}) async {
  final s = CaseSession(c);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            for (var g = 0; g < joined.length; g++)
              SizedBox.fromSize(
                size: size,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: CaseGrid(
                    key: ValueKey<String>('grid-$g'),
                    session: s,
                    gridIndex: g,
                    onTapCell: (_) {},
                    joined: joined[g],
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

void main() {
  test('APP-UX-008 the names on the tabs are never smaller than the '
      'numbers round the grid, and one Tiny pixel to an art pixel when that '
      'is more (APP-UX-019)', () {
    // Twelve by twelve on a phone 360 points wide: the least size.
    const big = GridDef('Home', 12, 12, <List<int>>[]);
    final small = GridGeometry(big, const Size(360, 360));
    expect(tabFontOf(small), GridGeometry.leastNumber);
    expect(tabFontOf(small), small.numberSize);
    expect(tabFontOf(small), greaterThan(small.cell * tinyShare));
    // Numbers off: the least the numbers would be.
    final bare = GridGeometry(big, const Size(360, 360), numbers: false);
    expect(tabFontOf(bare), GridGeometry.leastNumber);
    // Four by four on a tablet: the pixel's size is more.
    const four = GridDef('Home', 4, 4, <List<int>>[]);
    final large = GridGeometry(four, const Size(800, 800), numbers: false);
    expect(tabFontOf(large), closeTo(large.cell * tinyShare, 1e-9));
  });

  testWidgets('APP-UX-008 the tabs are drawn over the people and over the '
      'doors and windows (since 2026-12-10); a tab over an object lets it '
      'show through', (tester) async {
    // Anna, Ben and Cora on their squares; the board has a door and a
    // window.
    final c = board(<String>[
      'clue A is in K',
      'clue B is in G',
      'solution A=1:1:1 B=1:2:4 C=1:4:5 D=1:3:2 E=1:5:3',
    ]);
    final s = CaseSession(c);
    for (var p = 0; p < 3; p++) {
      s.place(p, c.solution![p]);
    }
    await _pumpPlaced(tester, c, s);
    final calls = _calls(tester, find.byKey(const ValueKey<String>('grid-0')));
    final tabs = <Color>[
      for (final (method, args) in calls)
        if (method == #drawPath) (args[1] as Paint).color,
    ];
    final firstTab = calls.indexWhere((x) => x.$1 == #drawPath);
    // Without the art: a person is a disc, a door or a window a line. The
    // tabs come after every person (tutorial audit A3, owner, 2026-12-03:
    // a piece never covers a name).
    final lastDisc = calls.lastIndexWhere((x) => x.$1 == #drawCircle);
    expect(lastDisc, greaterThan(0));
    expect(firstTab, greaterThan(lastDisc));
    // The window on the outer wall (row 1) and the door: their lines come
    // before the tabs (owner, 2026-12-10, on cat-expert-082: the windows
    // hid "Laundry" and "Stairwell"; "The area label should appear on top
    // of the windows". From 2026-12-02 until then they came after).
    final lines = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawLine &&
            (calls[i].$2[2] as Paint).strokeCap == StrokeCap.round &&
            <int>[
              0xFF7CC4EE,
              0xFFB7791F,
            ].contains((calls[i].$2[2] as Paint).color.toARGB32()))
          i,
    ];
    expect(lines, hasLength(2));
    expect(lines.last, lessThan(firstTab));
    // Every tab is see-through, over an object (the Garden's reaches its
    // tree) or over a bare floor (the Hall's) alike (owner, 2026-12-02:
    // "all the area tags shown on the grid should be semi-transparent").
    expect(tabs, hasLength(c.areas.length));
    for (final tab in tabs) {
      expect(tab.a, closeTo(tabSeeThrough, 0.01));
      expect(
        tab.withValues(alpha: 1).toARGB32(),
        boardInk.withValues(alpha: 1).toARGB32(),
      );
    }
  });

  testWidgets('APP-UX-008 a grid for a printed page can ask for solid tabs, '
      'apart from its faces', (tester) async {
    final c = board(<String>[
      'clue A is in K',
      'clue B is in G',
      'solution A=1:1:1 B=1:2:4 C=1:4:5 D=1:3:2 E=1:5:3',
    ]);
    List<Color> tabs({required bool solid, bool paper = false}) => <Color>[
      for (final (method, args) in _calls(
        tester,
        find.byKey(ValueKey<String>('grid-$solid-$paper')),
      ))
        if (method == #drawPath) (args[1] as Paint).color,
    ];
    for (final (bool solid, bool paper) in <(bool, bool)>[
      (true, false),
      (false, true),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          home: SizedBox(
            width: 360,
            height: 360,
            child: Align(
              alignment: Alignment.topLeft,
              child: CaseGrid(
                key: ValueKey<String>('grid-$solid-$paper'),
                session: CaseSession(c),
                gridIndex: 0,
                onTapCell: (_) {},
                solidTabs: solid,
                onPaper: paper,
              ),
            ),
          ),
        ),
      );
      final colours = tabs(solid: solid, paper: paper);
      expect(colours, isNotEmpty);
      for (final tab in colours) {
        // Printed tabs only when asked: a page drawn with the screen's
        // faces (not onPaper) can have them, and onPaper alone does not.
        // Half opaque in print since 2026-12-10 (owner, TODO 312; solid
        // ink until then).
        expect(
          tab.a,
          solid ? closeTo(tabPrinted, 0.01) : closeTo(tabSeeThrough, 0.01),
        );
      }
    }
  });

  test('APP-UX-008 a see-through tab keeps its name readable: white '
      'edged all round in the ink of the walls, on every floor', () {
    // White on the ink of the walls: far more than 7 to 1, so every
    // stroke has a dark side whatever shows through the tab.
    double contrast(Color a, Color b) {
      final x = a.computeLuminance();
      final y = b.computeLuminance();
      return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
    }

    expect(contrast(Colors.white, boardInk), greaterThan(7));
    // The edge goes round the letter: eight ways, none further than a
    // pixel (it is an edge, not a shadow that moves the name).
    final ways = <Offset>{for (final s in tabNameEdge) s.offset};
    expect(ways, hasLength(8));
    for (final s in tabNameEdge) {
      expect(s.color.toARGB32(), boardInk.toARGB32());
      expect(s.offset.distance, inInclusiveRange(0.5, 1.0));
      expect(s.blurRadius, 0);
    }
    expect(ways.map((Offset o) => o.dx.sign).toSet(), <double>{-1, 0, 1});
    expect(ways.map((Offset o) => o.dy.sign).toSet(), <double>{-1, 0, 1});
    // On the lightest and the darkest floor of the placeholder colours the
    // tab lies over, white stays apart from what shows through by 1.5 to 1
    // at the least, and the edge does the rest.
    for (var a = 0; a < 8; a++) {
      final floor = areaColor(a);
      final under = Color.alphaBlend(
        boardInk.withValues(alpha: tabSeeThrough),
        floor,
      );
      expect(contrast(Colors.white, under), greaterThan(1.5), reason: '$a');
      expect(
        contrast(boardInk, under),
        lessThan(contrast(Colors.white, boardInk)),
      );
    }
  });

  testWidgets('APP-UX-010 a window on the outer wall stays out of the margin '
      'of the numbers', (tester) async {
    final c = board(<String>[
      'clue A is in K',
      'clue B is in G',
      'solution A=1:1:1 B=1:2:4 C=1:4:5 D=1:3:2 E=1:5:3',
    ]);
    await _pump(tester, c);
    final calls = _calls(tester, find.byKey(const ValueKey<String>('grid-0')));
    final g = GridGeometry(c.grids.first, const Size(360, 360));
    // The window (the opening on the north wall of row 1) is drawn inside
    // a clip that ends at the outer edge of the wall.
    final clips = <Rect>[
      for (final (method, args) in calls)
        if (method == #clipRect) args[0] as Rect,
    ];
    final half = g.cell * 0.09 / 2;
    expect(
      clips,
      contains(
        Rect.fromLTWH(
          g.margin - half,
          g.margin - half,
          g.grid.cols * g.cell + 2 * half,
          g.grid.rows * g.cell + 2 * half,
        ),
      ),
    );
  });

  testWidgets('APP-UX-010 between two grids the row numbers are drawn once, '
      'in the middle of the gap', (tester) async {
    final c = parseCase(_twoGrids);
    List<double> lefts(int g) => <double>[
      for (final (method, args) in _calls(
        tester,
        find.byKey(ValueKey<String>('grid-$g')),
      ))
        if (method == #drawParagraph) args[0] as double,
    ];
    // Apart, as on one grid: row numbers on the left of both (none on the
    // right since 2026-12-13).
    await _pump(
      tester,
      c,
      size: const Size(180, 180),
      joined: <Side?>[null, null],
    );
    final apart = <List<double>>[lefts(0), lefts(1)];
    await _pump(
      tester,
      c,
      size: const Size(180, 180),
      joined: const <Side?>[Side.east, Side.west],
    );
    final joined = <List<double>>[lefts(0), lefts(1)];
    final rows = c.grids[1].rows;
    // The right grid draws no row number on its left.
    expect(joined[1].length, apart[1].length - rows);
    final g = GridGeometry(c.grids[1], const Size(180, 180));
    // (A tab's name is drawn at its own origin, 0.)
    expect(joined[1].where((x) => x > 0 && x < g.margin), isEmpty);
    // The left grid draws them too: on the edge of its box, which is the
    // middle of the gap when the boxes meet (the right grid's left numbers).
    expect(joined[0].length, apart[0].length + rows);
    final width = g.size.width;
    final edge = joined[0].where((x) => x > width - g.margin / 2).length;
    expect(edge, rows);
    expect(apart[0].where((x) => x > width - g.margin / 2), isEmpty);
  });
}

/// Pumps the grid of [c] again for [s], which has people placed.
Future<void> _pumpPlaced(WidgetTester tester, CaseDef c, CaseSession s) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 360,
          height: 360,
          child: Align(
            alignment: Alignment.topLeft,
            child: CaseGrid(
              key: const ValueKey<String>('grid-0'),
              session: s,
              gridIndex: 0,
              onTapCell: (_) {},
            ),
          ),
        ),
      ),
    ),
  );
}

/// Two grids of three by three.
const String _twoGrids = '''
case test-two
title Two Grids
setting home
area K Kitchen
area G Garden
area H Shed
grid Cabin 3 3
K.. K.. K..
K.. K.. K..
K.. K.. K..
grid Yard 3 3
G.. G.. H..
G.. G.. H..
G.. G.. H..
person A Ali m
person B Bea f
person C Cal m
person D Dee f
person E Eli m
victim V Val f
solution A=1:1:1 B=1:2:2 C=1:3:3 D=2:1:3 E=2:2:1 V=2:3:2
''';
