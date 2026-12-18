// The walls across the board are drawn with the objects (owner,
// 2026-12-12, input/7.jpeg, "7: draw couch on top of wall", refining
// "walls should be drawn on top of the objects behind them"): the wall at
// the top of a room is behind its objects, and a sofa there rises over it;
// only the low lip at a room's bottom, in front of its objects, covers
// them (docs/ArtStyle.md 9).
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';

/// The case of input/7.jpeg (Cats book 1, case 8): a green two-seat sofa
/// (a sleigh since the sofa was redrawn low, r9 of 2026-12-13) at the top of
/// the Living Room (row 4, columns 3 and 4), a round rug in
/// the Hall above its right square, so that it may not rise there.
/// [sofa] false: the same board without the sofa.
String _case({bool sofa = true}) =>
    '''
case test-wall-order
setting home_cat
area A Garden
area B Hall
area C Garage
area D Bathroom
area E Living Room
kind h block hedge
kind r sit round rug
kind a sit car
kind z block bathtub
${sofa ? 'kind d sit sleigh\n' : ''}grid Home 6 6
Dz3 D.. C.. C.. C.. C..
Dz3 D.. C.. Ca2 Ca2 C..
B.. B.. B.. Br. B.. B..
E.. E.. ${sofa ? 'Ed4 Ed4' : 'E.. E..'} E.. E..
E.. E.. E.. Er. E.. E..
A.. A.. A.. A.. Ah1 Ah1
open Home 2 2 S door
open Home 2 6 S door
open Home 4 5 N door closed
open Home 5 1 S door closed
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Viola f
clue A is beside a
clue B is in B
clue B is col 1
clue C is on a
clue C is col 4
clue D is in A
clue E is beside r
solution A=1:1:5 B=1:3:1 C=1:2:4 D=1:6:2 E=1:5:3 V=1:4:6
''';

const Size _box = Size(360, 360);
final GlobalKey _boundary = GlobalKey();

Future<void> _pump(WidgetTester tester, CaseDef c) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: _boundary,
          child: SizedBox.fromSize(
            size: _box,
            child: CaseGrid(
              key: const ValueKey<String>('grid'),
              session: CaseSession(c),
              gridIndex: 0,
              mode: Mode.cat,
              onTapCell: (_) {},
            ),
          ),
        ),
      ),
    ),
  ),
);

Future<(int, ByteData)> _pixels(WidgetTester tester) async {
  late (int, ByteData) out;
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage();
    out = (image.width, (await image.toByteData())!);
  });
  return out;
}

int _at((int, ByteData) px, Offset p) =>
    px.$2.getUint32((p.dy.floor() * px.$1 + p.dx.floor()) * 4);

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

void main() {
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
  test('APP-UX-038 a wall across lies on the line under its row or over it; one down '
      'the board on none', () {
    expect(wallLineOf(3, Side.north), 3);
    expect(wallLineOf(3, Side.south), 4);
    expect(wallLineOf(3, Side.east), isNull);
    expect(wallLineOf(3, Side.west), isNull);
  });

  testWidgets(
    'APP-UX-038 the sofa at the top of the Living Room is drawn over the wall '
    "at its back and rises whole into the square above, the rug's too "
    '(owner, 2026-12-13 morning)',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final withSofa = parseCase(_case());
      final g = GridGeometry(withSofa.grids.first, _box);
      await _pump(tester, withSofa);
      await tester.pump();
      final a = await _pixels(tester);
      await _pump(tester, parseCase(_case(sofa: false)));
      await tester.pump();
      final b = await _pixels(tester);
      // Inside the wall between the Hall and the Living Room, just above the
      // line: over the sofa's two squares the sofa shows (its right one under
      // the rug's square too); in the sixth column, with nothing under it,
      // the wall is the same either way.
      final up = g.cell * boardWallShare / 4;
      for (final col in <int>[2, 3]) {
        final p = Offset(g.rectOf(3, col).center.dx, g.rectOf(3, col).top - up);
        expect(_at(a, p), isNot(_at(b, p)), reason: 'column ${col + 1}');
      }
      final wall = Offset(
        g.rectOf(3, 5).center.dx - 4,
        g.rectOf(3, 5).top - up,
      );
      expect(_at(a, wall), _at(b, wall));
      // Into the rug's square beyond the wall: drawn whole, as it is (owner,
      // 2026-12-13 morning: "draw them as they are"; until then cut at the
      // wall's far edge).
      final rug = Offset(
        g.rectOf(2, 3).center.dx,
        g.rectOf(3, 3).top - g.cell * boardWallShare * 1.5,
      );
      expect(_at(a, rug), isNot(_at(b, rug)));
    },
  );

  testWidgets(
    'APP-UX-038 a tall thing at the top of its room is drawn whole, over the '
    'wall at its back and into the area above, a standing object beyond it '
    "or not (owner, 2026-12-13 morning; the audits' A-09 and A-03 cut it)",
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      // A cat tree (rising 41 of 64) at the top of the Bar under the empty
      // Lobby; a wardrobe (rising 5 since the low redraw of 2026-12-13, r9)
      // at the top of the Hall under the Kitchen's worktop, as on Easy 1.
      // (The piano rose 39 until r9.)
      String board({required bool things}) =>
          '''
case test-wall-rise
setting home_cat
area A Lobby
area B Bar
area C Kitchen
area D Hall
kind p sit cat tree
kind w block wardrobe
kind k block kitchen worktop
grid Home 4 5
A.. A.. A.. ${things ? 'Ck1 Ck1' : 'C.. C..'}
${things ? 'Bp2 Bp2' : 'B.. B..'} B.. ${things ? 'Dw3 Dw3' : 'D.. D..'}
B.. B.. B.. D.. D..
B.. B.. B.. D.. D..
person A Adam m
person B Bea f
person C Carl m
silent V Viola f
clue A is in A
clue B is in B
clue C is in D
solution A=1:1:3 B=1:3:2 C=1:4:4 V=1:2:1
''';
      final c = parseCase(board(things: true));
      final g = GridGeometry(c.grids.first, _box);
      await _pump(tester, c);
      await tester.pump();
      final a = await _pixels(tester);
      await _pump(tester, parseCase(board(things: false)));
      await tester.pump();
      final b = await _pixels(tester);
      final wall = g.cell * boardWallShare;
      // The cat tree: drawn over the wall at its back and on into the Lobby,
      // somewhere across its middle half (its posts leave gaps).
      final tree = g.rectOf(1, 0).expandToInclude(g.rectOf(1, 1));
      for (final up in <double>[wall / 4, wall * 1.5, g.cell * 0.3]) {
        final shows = <bool>[
          for (var f = 0.25; f <= 0.75; f += 0.02)
            _at(a, Offset(tree.left + tree.width * f, tree.top - up)) !=
                _at(b, Offset(tree.left + tree.width * f, tree.top - up)),
        ];
        expect(shows, contains(true), reason: 'the cat tree $up above');
      }
      // The wardrobe under the worktop: over the wall between them too.
      final wardrobe = g.rectOf(1, 3).expandToInclude(g.rectOf(1, 4));
      final p = Offset(wardrobe.center.dx, wardrobe.top - wall / 4);
      expect(_at(a, p), isNot(_at(b, p)), reason: 'the Kitchen/Hall wall');
    },
  );

  testWidgets(
    'APP-UX-038 a long thing at the top of its room rises over the wall on '
    'every square, a standing object beyond one of them or not (owner, '
    '2026-12-13 morning; the second gameplay audit kept it under the wall)',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      // A piano at the top of the Bar, a plant in the Lobby beyond its right
      // square only (Cats Easy 2: the long table under the Yard's trough).
      String board({required bool piano}) =>
          '''
case test-wall-clear-row
setting home_cat
area A Lobby
area B Bar
area C Kitchen
${piano ? 'kind p sit piano\n' : ''}kind g block plant
grid Home 4 4
A.. Ag1 A.. A..
${piano ? 'Bp2 Bp2' : 'B.. B..'} B.. B..
B.. B.. B.. B..
C.. C.. C.. C..
person A Adam m
person B Bea f
person C Carl m
silent V Viola f
clue A is in A
clue B is in B
clue C is in C
solution A=1:1:1 B=1:3:3 C=1:4:2 V=1:2:4
''';
      final c = parseCase(board(piano: true));
      final g = GridGeometry(c.grids.first, _box);
      await _pump(tester, c);
      await tester.pump();
      final a = await _pixels(tester);
      await _pump(tester, parseCase(board(piano: false)));
      await tester.pump();
      final b = await _pixels(tester);
      final wall = g.cell * boardWallShare;
      // The piano covers the wall at its back over both its squares.
      for (final col in <int>[0, 1]) {
        final p = Offset(g.rectOf(1, col).center.dx, g.rectOf(1, col).top);
        final q = p.translate(0, -wall / 4);
        expect(_at(a, q), isNot(_at(b, q)), reason: 'column ${col + 1}');
      }
    },
  );

  testWidgets(
    'APP-UX-052 APP-UX-038 each wall across is drawn after the objects of the rows above '
    'it and before those of the rows below it',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final c = parseCase(_case());
      final g = GridGeometry(c.grids.first, _box);
      await _pump(tester, c);
      final calls = _calls(tester);
      final width = g.cell * boardWallShare;
      // The walls across, by the y of their line.
      int lineAt(double y) {
        for (var i = 0; i < calls.length; i++) {
          final (m, args) = calls[i];
          if (m != #drawLine) continue;
          final (p, q, paint) = (
            args[0] as Offset,
            args[1] as Offset,
            args[2] as Paint,
          );
          if ((paint.strokeWidth - width).abs() < 1e-6 &&
              (p.dy - y).abs() < 0.5 &&
              (q.dy - y).abs() < 0.5) {
            return i;
          }
        }
        fail('no wall at $y');
      }

      // The object drawn on (row, col) to (row, col2).
      int objectAt(int row, int col, int col2) {
        final want = g
            .rectOf(row, col)
            .expandToInclude(g.rectOf(row, col2))
            .center
            .dx;
        // An object is drawn about its middle, the canvas moved there first
        // (`paintLayout`).
        var at = Offset.zero;
        for (var i = 0; i < calls.length; i++) {
          final (m, args) = calls[i];
          if (m == #translate) {
            at = Offset(args[0] as double, args[1] as double);
          }
          if (m != #drawImageRect) continue;
          final dst = (args[2] as Rect).shift(at);
          if ((dst.center.dx - want).abs() < g.cell * 0.2 &&
              dst.bottom > g.rectOf(row, col).center.dy &&
              dst.bottom <= g.rectOf(row, col).bottom + g.cell * 0.2 &&
              dst.width > g.cell * (col2 - col + 0.5)) {
            return i;
          }
        }
        fail('nothing drawn on $row:$col');
      }

      final hallLiving = lineAt(g.rectOf(3, 0).top);
      final rug = objectAt(2, 3, 3);
      final sofa = objectAt(3, 2, 3);
      final hedge = objectAt(5, 4, 5);
      final bottom = lineAt(g.rectOf(5, 0).bottom);
      // The wall at the top of the Living Room: over the rug of the Hall
      // (the Hall's bottom lip), under the sofa (behind it).
      expect(hallLiving, greaterThan(rug));
      expect(hallLiving, lessThan(sofa));
      // The grid's bottom edge: in front of the hedge on the last row.
      expect(bottom, greaterThan(hedge));
    },
  );
}
