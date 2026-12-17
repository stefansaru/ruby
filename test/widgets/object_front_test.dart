// An object in front of a head is drawn whole over it (owner, 2026-12-18,
// output/scratch/more108/q2_bottom_book-detective-07-61.png: the street lamp
// of row 5 "trimmed at the top" behind the man of row 4; "Object in front
// wins"; APP-UX-062, docs/Borders.md 12.3). From 2026-12-14 until then it
// covered only the head's lowest quarter. On paper a head is whole
// (APP-UX-067).
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

const Size _box = Size(480, 480);
final GlobalKey _boundary = GlobalKey();

CaseDef _pack(String id) => parseCase(
  <String>[for (final p in casePacks.values) ...p]
      .firstWhere((String t) => t.startsWith('case $id\n')),
);

/// The board with every person placed but [without], drawn.
Future<(int, ByteData)> _shot(
  WidgetTester tester,
  CaseDef c, {
  int without = -1,
  bool depth = true,
  bool paper = false,
}) async {
  headsInDepth = depth;
  final s = CaseSession(c);
  for (var p = 0; p < c.people.length; p++) {
    if (p != without) s.place(p, c.solution![p]);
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
                mode: Mode.detective,
                onPaper: paper,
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

/// Person [p]'s head pixels (where the board with it on top differs from
/// the board without it), sorted: (whole, hidden above its lowest quarter,
/// hidden in it, neither whole nor hidden).
Future<(int, int, int, int)> _head(
  WidgetTester tester,
  CaseDef c,
  int p, {
  bool paper = false,
}) async {
  final g = GridGeometry(c.grids.first, _box);
  final empty = await _shot(tester, c, without: p, paper: paper);
  final top = await _shot(tester, c, depth: false, paper: paper);
  final depth = await _shot(tester, c, paper: paper);
  final x = c.cells[c.solution![p]];
  final square = g.rectOf(x.row, x.col).inflate(4);
  final head = <(int, int)>[];
  var minY = 1 << 30;
  var maxY = -1;
  for (var y = square.top.floor(); y < square.bottom.ceil(); y++) {
    for (var i = square.left.floor(); i < square.right.ceil(); i++) {
      if (_at(top, i, y) == _at(empty, i, y)) continue;
      head.add((i, y));
      if (y < minY) minY = y;
      if (y > maxY) maxY = y;
    }
  }
  expect(head, isNotEmpty);
  final cap = minY + (maxY - minY + 1) * (1 - headCoverMost);
  var whole = 0, above = 0, below = 0, mixed = 0;
  for (final (i, y) in head) {
    final d = _at(depth, i, y);
    if (d == _at(top, i, y)) {
      whole++;
    } else if (d == _at(empty, i, y)) {
      y < cap ? above++ : below++;
    } else {
      mixed++;
    }
  }
  return (whole, above, below, mixed);
}

void main() {
  tearDown(() => headsInDepth = true);

  testWidgets('APP-UX-062 an object in front of a head is drawn whole over '
      'it: the street lamp over the man, the clock over Dan in the '
      'Waiting Room (book-detective-07-61)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = _pack('book-detective-07-61');
    // Carl on row 4 col 3, the street lamp on row 5 col 3; Dan in the
    // Waiting Room on row 5 col 1, the clock on row 6 col 1.
    for (final (p, row, col) in <(int, int, int)>[(2, 3, 2), (3, 4, 0)]) {
      final x = c.cells[c.solution![p]];
      expect((x.row, x.col), (row, col));
      final (whole, above, below, mixed) = await _head(tester, c, p);
      // The lamp's lantern reaches Carl's collar, the clock rises past
      // Dan's lowest quarter: covered there too (until 2026-12-18 the head
      // was over it, the lamp "trimmed at the top").
      expect(above + below, greaterThan(100), reason: c.people[p].name);
      if (p == 3) expect(above, greaterThan(50), reason: 'the clock');
      expect(whole, greaterThan(above + below), reason: c.people[p].name);
      // Each pixel is the head's or the object's; only the object's edge on
      // a fraction of a pixel (one row of the clock's top) is blended.
      expect(mixed, lessThan(whole ~/ 100), reason: c.people[p].name);
    }
  });

  testWidgets('APP-UX-067 APP-UX-076 a head on paper (a book picture) is '
      'whole over the object in front of it', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = _pack('book-detective-07-61');
    final (whole, above, below, mixed) = await _head(tester, c, 2, paper: true);
    expect(whole, greaterThan(100));
    expect(above + below + mixed, 0);
  });
}
