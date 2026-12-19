// A head behind a wall shows through it (owner, 2026-12-19; APP-UX-088): the
// man in the grey hat on the Park's path (hard-011, row 4 column 3), in front
// of the café's closed door on the line below him, stands behind the door and
// is seen through it, chin, neck and shoulders included; nowhere is he wholly
// hidden, and nowhere is the door missing over him.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

const Size _box = Size(560, 560);
final GlobalKey _boundary = GlobalKey();

Future<(int, ByteData)> _shot(
  WidgetTester tester,
  CaseDef c,
  int? leaveOut, {
  required bool depth,
}) async {
  headsInDepth = depth;
  final s = CaseSession(c);
  for (var p = 0; p < c.people.length; p++) {
    if (p != leaveOut) s.place(p, c.solution![p]);
  }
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
                onTapCell: (_) {},
                // Steady: no critter or weather moves between the shots.
                steady: true,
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

  testWidgets("APP-UX-088 the man in front of the Park café's door (hard-011, "
      'row 4 column 3) stands behind it and shows through it, chin and '
      'shoulders included', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    expect(wallCover, WallCover.through);
    final c = parseCase(
      casePacks.values
          .expand((p) => p)
          .firstWhere((t) => t.contains('case hard-011\n')),
    );
    final at = c.grids.first.cellAt[3][2];
    final man = c.solution!.indexOf(at);
    expect(man, greaterThanOrEqualTo(0), reason: 'someone on row 4 column 3');
    final g = GridGeometry(c.grids.first, _box);
    final empty = await _shot(tester, c, man, depth: true);
    final top = await _shot(tester, c, null, depth: false);
    final behind = await _shot(tester, c, null, depth: true);
    final square = g.rectOf(3, 2).inflate(4);
    final head = <(int, int)>[];
    var minY = 1 << 30;
    var maxY = -1;
    for (var y = square.top.floor(); y < square.bottom.ceil(); y++) {
      for (var x = square.left.floor(); x < square.right.ceil(); x++) {
        if (_at(top, x, y) == _at(empty, x, y)) continue;
        head.add((x, y));
        if (y < minY) minY = y;
        if (y > maxY) maxY = y;
      }
    }
    expect(head, isNotEmpty);
    final chin = minY + (maxY - minY + 1) * (1 - headCoverMost);
    var covered = 0;
    var coveredLow = 0;
    for (final (x, y) in head) {
      // Nowhere wholly hidden: he shows through the door everywhere.
      expect(_at(behind, x, y), isNot(_at(empty, x, y)), reason: '($x, $y)');
      if (_at(behind, x, y) == _at(top, x, y)) continue;
      covered++;
      if (y >= chin) coveredLow++;
    }
    // The door is over him: he is behind it, not in front of it.
    expect(covered, greaterThan(0));
    // Chin, neck and shoulders behind the door too, seen through it.
    expect(coveredLow, greaterThan(0));
  });

  testWidgets('APP-UX-088 the quarter of before hid his chin wholly (the '
      'fault this rule fixes)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    wallCover = WallCover.quarter;
    final c = parseCase(
      casePacks.values
          .expand((p) => p)
          .firstWhere((t) => t.contains('case hard-011\n')),
    );
    final at = c.grids.first.cellAt[3][2];
    final man = c.solution!.indexOf(at);
    final g = GridGeometry(c.grids.first, _box);
    final empty = await _shot(tester, c, man, depth: true);
    final top = await _shot(tester, c, null, depth: false);
    final quarter = await _shot(tester, c, null, depth: true);
    final square = g.rectOf(3, 2).inflate(4);
    var gone = 0;
    for (var y = square.top.floor(); y < square.bottom.ceil(); y++) {
      for (var x = square.left.floor(); x < square.right.ceil(); x++) {
        if (_at(top, x, y) == _at(empty, x, y)) continue;
        if (_at(quarter, x, y) == _at(empty, x, y)) gone++;
      }
    }
    expect(gone, greaterThan(0));
  });
}
