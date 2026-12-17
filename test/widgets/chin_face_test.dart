// A head just above a room's top wall against the outdoors shows its chin
// faintly through the see-through face, and a head on the board's bottom row
// is whole: no wall along the board's bottom edge (owner, 2026-12-18, on the
// mockups of output/scratch/more108: "B, faint chin", "B, no bottom wall";
// docs/Borders.md 12.4, 13).
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A Deck over a Cabin, Anna on the Deck just above the Cabin's top wall;
/// or ([bottom]) Anna in the Cabin on the board's bottom row.
String ship({required bool bottom}) =>
    '''
case test-chin-face
setting ship
area A Deck
area B Cabin
grid Ship 3 3
A.. A.. A..
A.. A.. A..
B.. B.. B..
person A Anna f
person B Bea f
silent V Val m
clue A is in ${bottom ? 'B' : 'A'}
clue B is in ${bottom ? 'A' : 'B'}
solution ${bottom ? 'A=1:3:2 B=1:1:3 V=1:2:1' : 'A=1:2:2 B=1:3:3 V=1:1:1'}
''';

const Size _box = Size(360, 360);
final GlobalKey _boundary = GlobalKey();

Future<(int, ByteData)> _shot(
  WidgetTester tester,
  CaseDef c, {
  required bool placed,
  required bool depth,
}) async {
  headsInDepth = depth;
  final s = CaseSession(c);
  if (placed) s.place(0, c.solution![0]);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: _boundary,
            child: SizedBox.fromSize(
              size: _box,
              child: CaseGrid(
                key: UniqueKey(),
                session: s,
                gridIndex: 0,
                mode: Mode.detective,
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  late (int, ByteData) out;
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage();
    out = (image.width, (await image.toByteData())!);
  });
  return out;
}

int _at((int, ByteData) px, int x, int y) =>
    px.$2.getUint32((y * px.$1 + x) * 4);

/// Anna's head pixels in her lowest quarter, in depth: how many show as on
/// top (whole), how many faintly (neither whole nor gone), how many are gone.
Future<(int, int, int)> _count(WidgetTester tester, String text) async {
  final c = parseCase(text);
  final g = GridGeometry(c.grids.first, _box);
  final empty = await _shot(tester, c, placed: false, depth: true);
  final top = await _shot(tester, c, placed: true, depth: false);
  final depth = await _shot(tester, c, placed: true, depth: true);
  final cell = c.grids.first.cellAt;
  final (row, col) = (c.cells[c.solution![0]].row, c.cells[c.solution![0]].col);
  expect(cell[row][col], c.solution![0]);
  final area = g.rectOf(row, col).inflate(4);
  final head = <(int, int)>[];
  var minY = 1 << 30;
  var maxY = -1;
  for (var y = area.top.floor(); y < area.bottom.ceil(); y++) {
    for (var x = area.left.floor(); x < area.right.ceil(); x++) {
      if (_at(top, x, y) == _at(empty, x, y)) continue;
      head.add((x, y));
      if (y < minY) minY = y;
      if (y > maxY) maxY = y;
    }
  }
  final cap = minY + (maxY - minY + 1) * 0.75;
  var whole = 0, faint = 0, gone = 0;
  for (final (x, y) in head) {
    if (y < cap) continue;
    final d = _at(depth, x, y);
    if (d == _at(top, x, y)) {
      whole++;
    } else if (d == _at(empty, x, y)) {
      gone++;
    } else {
      faint++;
    }
  }
  return (whole, faint, gone);
}

void main() {
  tearDown(() => headsInDepth = true);

  testWidgets("APP-UX-066 APP-UX-043 a head above a room's see-through top wall shows "
      'its chin faintly through the face', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final (_, faint, gone) = await _count(tester, ship(bottom: false));
    // Until 2026-12-18 the floor behind took the chin out whole: no faint
    // pixel, all gone below the wall's top.
    expect(faint, greaterThan(100));
    expect(faint, greaterThan(gone));
  });

  testWidgets("APP-UX-056 APP-UX-043 no wall along the board's bottom edge: a head on "
      'the bottom row is whole', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final (whole, faint, gone) = await _count(tester, ship(bottom: true));
    expect(whole, greaterThan(100));
    // Nothing in front of her: only her drawn edge differs, by a pixel's
    // column (six pixels on 2026-12-18), for it is grown by a dilate filter
    // (`_edge`, piece.dart) that works in the layer she is drawn in when a
    // wall of her line exists at all (the Cabin's outer walls). The bottom
    // wall took the whole strip until then.
    expect(faint + gone, lessThan(whole ~/ 100));
  });
}
