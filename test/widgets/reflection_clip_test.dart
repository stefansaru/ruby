// A float's reflection lies on the water only (owner, 2026-12-13,
// input/reflection_grass.png, a campsite lake: "Floating object reflection
// should not appear on the grass, or non water area underneath"): a float
// on the water square just above a land square reflects down into the
// water square and never onto the land below.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/board_objects.dart';

void main() {
  testWidgets('APP-UX-038 a reflection is clipped to the water squares: '
      'nothing of it on the land square under a float', (tester) async {
    const cell = 64.0;
    // Column 0: a water square (row 0) over a land square (row 1).
    final water = Path()..addRect(const Rect.fromLTWH(0, 0, cell, cell));
    // The float: a red block standing with its foot 6 art pixels up its
    // square, its reflection reaching 16 art pixels down, past the square.
    const p = cell / 32;
    const foot = cell - 6 * p;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    paintReflection(
      canvas,
      foot: foot,
      band: const Rect.fromLTRB(0, foot, cell, foot + 16 * p),
      floor: water,
      p: p,
      reach: 16,
      wave: 0.3,
      draw: (Canvas c) => c.drawRect(
        const Rect.fromLTRB(8, foot - 30, cell - 8, foot),
        Paint()..color = const Color(0xFFFF0000),
      ),
    );
    final picture = recorder.endRecording();
    late ByteData bytes;
    await tester.runAsync(() async {
      final image = await picture.toImage(cell.toInt(), 2 * cell.toInt());
      bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    });
    int alphaAt(int x, int y) => bytes.getUint8((y * cell.toInt() + x) * 4 + 3);
    var onWater = 0;
    var onLand = 0;
    for (var y = 0; y < 2 * cell; y++) {
      for (var x = 0; x < cell; x++) {
        if (alphaAt(x, y) == 0) continue;
        if (y < cell) {
          onWater++;
        } else {
          onLand++;
        }
      }
    }
    expect(onWater, greaterThan(0), reason: 'the reflection is drawn');
    expect(onLand, 0, reason: 'nothing of it on the land square below');
  });
}
