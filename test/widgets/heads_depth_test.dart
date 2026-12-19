// The heads in depth order, capped at a quarter (owner, 2026-12-13, the
// mockups of output/scratch/more87, "capped"; docs/Borders.md 12): a head on
// a room's last row is behind the room's bottom wall, which covers its chin,
// but never more than the lowest quarter of the head; above that the head is
// as it was when every head was drawn on top.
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

/// The Hall over the Living Room over the Garden: Bea on the Living Room's
/// last row, by its bottom wall (the lip over the Garden).
const String _house = '''
case test-heads-depth
setting home
area A Garden
area B Hall
area E Living Room
grid Home 4 4
B.. B.. B.. B..
E.. E.. E.. E..
E.. E.. E.. E..
A.. A.. A.. A..
person A Adam m
person B Bea f
silent V Viola f
clue A is in B
clue B is in E
solution A=1:1:1 V=1:2:4 B=1:3:2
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
  if (placed) s.place(1, c.solution![1]);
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

void main() {
  tearDown(() {
    headsInDepth = true;
    wallCover = WallCover.through;
  });

  testWidgets('APP-UX-061 APP-UX-063 APP-UX-043 a head behind a front wall is covered, at most its '
      'lowest quarter; above that it is whole', (tester) async {
    // The quarter of 2026-12-13 to 2026-12-19, kept as WallCover.quarter
    // (the board draws WallCover.through since, APP-UX-088).
    wallCover = WallCover.quarter;
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_house);
    final g = GridGeometry(c.grids.first, _box);
    final empty = await _shot(tester, c, placed: false, depth: true);
    final top = await _shot(tester, c, placed: true, depth: false);
    final depth = await _shot(tester, c, placed: true, depth: true);
    // Bea's square, and a little round it (the head is 90% of it).
    final square = g.rectOf(2, 1).inflate(4);
    // The head: every pixel where the board with her on top differs from
    // the board without her.
    var minY = 1 << 30;
    var maxY = -1;
    final head = <(int, int)>[];
    for (var y = square.top.floor(); y < square.bottom.ceil(); y++) {
      for (var x = square.left.floor(); x < square.right.ceil(); x++) {
        if (_at(top, x, y) == _at(empty, x, y)) continue;
        head.add((x, y));
        if (y < minY) minY = y;
        if (y > maxY) maxY = y;
      }
    }
    expect(head, isNotEmpty);
    final height = maxY - minY + 1;
    final cap = minY + height * (1 - headCoverMost);
    var hidden = 0;
    for (final (x, y) in head) {
      if (_at(depth, x, y) == _at(top, x, y)) continue;
      hidden++;
      // Never above the lowest quarter (a pixel of slack for the edge).
      expect(y, greaterThanOrEqualTo(cap.floor() - 1), reason: '($x, $y)');
    }
    // The wall does cover her chin.
    expect(hidden, greaterThan(0));
    // And no more than a quarter of what shows of her is hidden.
    expect(hidden / head.length, lessThanOrEqualTo(headCoverMost));
  });

  test(
    'APP-UX-063 APP-UX-043 the band a head may lose is its lowest quarter',
    () {
      final band = headCoverBand(const Rect.fromLTWH(10, 20, 40, 80));
      expect(band, const Rect.fromLTRB(10, 80, 50, 100));
    },
  );
}
