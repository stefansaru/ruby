// A head behind a wall with a window shows through the pane, under the glass
// (owner, 2026-12-18, easy-068: "the person ... is behind the window but the
// window shows the floor, where it should show part of her chin and neck";
// docs/Borders.md 12.3, 12.4): the wall's solid parts still take out its
// lowest quarter, the pane does not.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A Deck over a Cabin (or [lip]: a Cabin over a Hold), Anna in the middle
/// of the grid on her area's last row, the window [opening] before her.
String ship({required String opening, bool lip = false}) =>
    '''
case test-window-head
setting ship
area A Deck
area B Cabin
${lip ? 'area C Hold' : ''}
grid Ship 3 3
${lip ? 'A.. A.. A..' : 'A.. A.. B..'}
${lip ? 'B.. B.. A..' : 'A.. A.. B..'}
${lip ? 'C.. C.. A..' : 'B.. B.. B..'}
$opening
person A Anna f
person B Bea f
silent V Val m
clue A is in ${lip ? 'B' : 'A'}
clue B is in ${lip ? 'A' : 'B'}
solution ${lip ? 'A=1:2:2 B=1:3:3 V=1:1:1' : 'A=1:2:2 B=1:1:3 V=1:3:1'}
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

/// Anna's head pixels in her lowest quarter: (in the pane's columns
/// [paneCols] or not) how many the board in depth shows and hides, and how
/// many it shows in the pane under the glass's tint.
Future<(int, int, int, int, int)> _count(
  WidgetTester tester,
  String text, {
  required (double, double) Function(Rect square, double p) paneCols,
}) async {
  final c = parseCase(text);
  final g = GridGeometry(c.grids.first, _box);
  final empty = await _shot(tester, c, placed: false, depth: true);
  final top = await _shot(tester, c, placed: true, depth: false);
  final depth = await _shot(tester, c, placed: true, depth: true);
  final square = g.rectOf(1, 1);
  final p = square.width / 64;
  final area = square.inflate(4);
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
  final (a, b) = paneCols(square, p);
  var paneShown = 0, paneHidden = 0, wallShown = 0, wallHidden = 0;
  var tinted = 0;
  for (final (x, y) in head) {
    if (y < cap) continue;
    final hidden = _at(depth, x, y) == _at(empty, x, y);
    if (x >= a + 2 * p && x < b - 2 * p) {
      // The window's sill, solid: since 2026-12-18 the wall stands wholly
      // above its line, the foot of Anna's square (APP-UX-078), and its
      // sill in her lowest quarter covers her as the wall does.
      if (y >= square.bottom - (sillArt + 1) * p) continue;
      hidden ? paneHidden++ : paneShown++;
      if (!hidden && _at(depth, x, y) != _at(top, x, y)) tinted++;
    } else if (x < a - 2 * p || x >= b + 2 * p) {
      hidden ? wallHidden++ : wallShown++;
    }
  }
  return (paneShown, paneHidden, wallShown, wallHidden, tinted);
}

/// The pane's columns show the head (a pixel or two of its frame's edge
/// hidden), whole above the wall's top and tinted by the glass in the
/// opening; the wall beside it still takes out its chin.
void _expectThrough((int, int, int, int, int) n) {
  final (shown, hidden, _, wallHidden, tinted) = n;
  expect(shown, greaterThan(100));
  expect(hidden, lessThan(shown ~/ 20 + 1));
  expect(tinted, greaterThan(100));
  expect(wallHidden, greaterThan(0));
}

void main() {
  tearDown(() => headsInDepth = true);

  testWidgets(
    'APP-UX-064 APP-UX-043 a head behind a top wall shows through its window, '
    'the wall beside it still covers its chin',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final n = await _count(
        tester,
        ship(opening: 'open Ship 3 2 N window'),
        paneCols: (square, p) =>
            (square.left + windowFrom * p, square.left + windowTo * p),
      );
      _expectThrough(n);
    },
  );

  testWidgets(
    "APP-UX-064 APP-UX-043 a head behind its room's front wall shows through "
    'its window, under the glass',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final n = await _count(
        tester,
        ship(opening: 'open Ship 2 2 S window', lip: true),
        paneCols: (square, p) =>
            (square.left + windowFrom * p, square.left + windowTo * p),
      );
      _expectThrough(n);
    },
  );
}
