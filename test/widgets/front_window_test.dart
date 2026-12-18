// A window in a front wall (a room's lip) or a wall down the board is a hole
// in the wall: it shows what the board drew under it, the objects and the
// critters of the room behind (docs/Borders.md 12.4; owner, 2026-12-14,
// R26-1; the tests the z-order audit of 2026-12-15 found missing, owner
// 2026-12-16: "now, before bravo"). The critters are drawn in the same pass
// as the objects of their row, before that row's front wall (zorder_test),
// so what the hole shows of an object it shows of a critter.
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

/// A Living Room over a Garden, its lip between them on line 3, a Bedroom
/// beside it; [sofa] a sofa on its last row against the lip, [window] a
/// window in the lip over it ([down]: a shelf in the Living Room against
/// the wall down the board to the Bedroom, the window in that wall).
String room({required bool sofa, required bool window, bool down = false}) {
  final things = !sofa
      ? 'E.. E..'
      : down
      ? 'E.. Es1'
      : 'Ed1 Ed1';
  final opening = !window
      ? ''
      : down
      ? 'open Home 3 4 E window'
      : 'open Home 3 3 S window';
  return '''
case test-front-window
setting home_cat
area A Garden
area E Living Room
area B Bedroom
kind d sit two-seat sofa
kind s block shelf
grid Home 4 6
E.. E.. E.. E.. B.. B..
E.. E.. E.. E.. B.. B..
E.. E.. $things B.. B..
A.. A.. A.. A.. A.. A..
$opening
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:4:1 B=1:1:5 V=1:2:6
''';
}

const Size _box = Size(360, 360);
final GlobalKey _boundary = GlobalKey();

Future<(int, ByteData)> _shot(WidgetTester tester, CaseDef c) async {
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

/// How many pixels of [band] differ between [a] and [b].
int _differ((int, ByteData) a, (int, ByteData) b, Rect band) {
  var n = 0;
  for (var y = band.top.ceil(); y < band.bottom.floor(); y++) {
    for (var x = band.left.ceil(); x < band.right.floor(); x++) {
      final i = (y * a.$1 + x) * 4;
      if (a.$2.getUint32(i) != b.$2.getUint32(i)) n++;
    }
  }
  return n;
}

void main() {
  setUp(() => drawnBorders = true);

  testWidgets('APP-UX-064 APP-UX-043 a window in a front wall shows the object behind '
      'it; the same wall without the window hides it', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final g = GridGeometry(
      parseCase(room(sofa: true, window: true)).grids.first,
      _box,
    );
    final p = g.cell / borderArt;
    final r = g.rectOf(2, 2);
    // The pane: the window's span across the square, from above the line
    // to the sill.
    final pane = Rect.fromLTRB(
      r.left + (windowFrom + 2) * p,
      r.bottom - (lipAboveArt - 1) * p,
      r.left + (windowTo - 2) * p,
      r.bottom + p,
    );
    Future<(int, ByteData)> shot({required bool sofa, required bool window}) =>
        _shot(tester, parseCase(room(sofa: sofa, window: window)));
    final seen = _differ(
      await shot(sofa: true, window: true),
      await shot(sofa: false, window: true),
      pane,
    );
    final hidden = _differ(
      await shot(sofa: true, window: false),
      await shot(sofa: false, window: false),
      pane,
    );
    expect(seen, greaterThan(20), reason: 'the sofa through the pane');
    expect(
      hidden,
      lessThan(seen ~/ 4),
      reason: 'the whole wall hides what stands behind it',
    );
  });

  testWidgets('APP-UX-064 APP-UX-043 a window in a wall down the board is a hole: its '
      'pane takes the colour of what lies behind it, the whole wall does not', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final g = GridGeometry(
      parseCase(room(sofa: false, window: true, down: true)).grids.first,
      _box,
    );
    final p = g.cell / borderArt;
    final r = g.rectOf(2, 3);
    // The wall down the board on the line between the Living Room and the
    // Bedroom, inside the room (`_side`): its window's span down the
    // square, and the room's floor beside it.
    Rect band(double from, double to) => Rect.fromLTRB(
      r.right + from * p,
      r.top + (windowFrom + 3) * p,
      r.right + to * p,
      r.top + (windowTo - 3) * p,
    );
    final pane = band(-4, -2);
    final floor = band(-16, -12);
    Future<(int, ByteData)> shot({required bool window}) =>
        _shot(tester, parseCase(room(sofa: false, window: window, down: true)));
    final open = await shot(window: true);
    final whole = await shot(window: false);
    final seen = _distance(open, pane, floor);
    final hidden = _distance(whole, pane, floor);
    expect(
      seen,
      lessThan(hidden / 2),
      reason: 'the pane is the floor behind it (seen $seen, wall $hidden)',
    );
  });
}

/// How far apart the mean colours of [a] and [b] in [px] are (the sum of
/// the three channels' differences, 0 to 765).
double _distance((int, ByteData) px, Rect a, Rect b) {
  List<double> mean(Rect band) {
    final sum = <double>[0, 0, 0];
    var n = 0;
    for (var y = band.top.ceil(); y < band.bottom.floor(); y++) {
      for (var x = band.left.ceil(); x < band.right.floor(); x++) {
        final c = px.$2.getUint32((y * px.$1 + x) * 4);
        sum[0] += c >> 24 & 0xFF;
        sum[1] += c >> 16 & 0xFF;
        sum[2] += c >> 8 & 0xFF;
        n++;
      }
    }
    return <double>[for (final v in sum) v / n];
  }

  final (x, y) = (mean(a), mean(b));
  return (x[0] - y[0]).abs() + (x[1] - y[1]).abs() + (x[2] - y[2]).abs();
}
