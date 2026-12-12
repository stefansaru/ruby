// A counter where staff stand looks the same whether or not someone
// stands behind it (owner, 2026-12-12 22:18, input/behind_2.png: "When
// placing the character behind the counter ... the image of the counter
// object seems to change in brightness"). The counter's front is drawn
// again over the chin of the head behind it (GEN-099); since that night it
// takes the room's shade with it, as the rest of the counter did.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart' show behindFront;
import 'package:ruby/widgets/case_grid.dart';

/// Tutorial case 83 without its windows, so that the Cafe lies in its full
/// shade: a till counter on row 1, columns 1 and 2, Bea behind it.
const String _case = '''
case test-behind-shade
setting park
area A Cafe
area B Rose Garden
area C Playground
kind k behind till counter
kind y block flower bush
kind g sit seesaw
grid Park 4 4
Ak1 Ak1 B.. By.
A.. A.. By. B..
Cg2 A.. B.. B..
Cg2 C.. C.. B..
open Park 3 2 E door
person A Adam m
person B Bea f
person C Carl m
silent V Vanda f
clue A is beside g
clue B is on k
clue C is col 3
solution A=1:4:2 B=1:1:1 C=1:3:3 V=1:2:4
''';

const Size _box = Size(360, 360);
final GlobalKey _boundary = GlobalKey();

Future<void> _pump(WidgetTester tester, CaseSession s) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: _boundary,
          child: SizedBox.fromSize(
            size: _box,
            child: CaseGrid(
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

void main() {
  testWidgets('GEN-099 a till counter in a shaded room is drawn alike on the '
      'square of the person behind it and without her', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_case);
    final g = GridGeometry(c.grids.first, _box);
    final cell = c.cells.firstWhere((Cell x) => x.row == 0 && x.col == 0);

    await _pump(tester, CaseSession(c));
    await tester.pump();
    final empty = await _pixels(tester);

    final s = CaseSession(c);
    expect(s.place(c.people.indexWhere((p) => p.id == 'B'), cell.index), true);
    await _pump(tester, s);
    await tester.pump(const Duration(seconds: 3));
    final taken = await _pixels(tester);

    // The counter's front, below where it is drawn again over the head,
    // across the square: every pixel as it was without her.
    final square = g.rectOf(0, 0);
    var counted = 0;
    for (final dy in <double>[0.86, 0.9, 0.94]) {
      for (var dx = 0.08; dx < 0.95; dx += 0.06) {
        final p = Offset(
          square.left + square.width * dx,
          square.top + square.height * dy,
        );
        expect(p.dy, greaterThan(square.top + g.cell * behindFront));
        // Alike to the rounding of a layer: each channel within 3 of 255.
        // Unshaded, the front of the Cafe was some 40 brighter.
        final a = _at(taken, p);
        final b = _at(empty, p);
        for (var shift = 8; shift < 32; shift += 8) {
          expect(
            ((a >> shift & 0xFF) - (b >> shift & 0xFF)).abs(),
            lessThanOrEqualTo(3),
            reason:
                'at $dx, $dy of the square: '
                '${a.toRadixString(16)} against ${b.toRadixString(16)}',
          );
        }
        counted++;
      }
    }
    expect(counted, greaterThan(30));
  });
}
