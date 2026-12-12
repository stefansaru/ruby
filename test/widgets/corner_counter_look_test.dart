// One look for the kitchen corner counter in every turn (the second gameplay
// audit, 2026-12-13): on a cats' Roofs case the Bakery held two of them, one
// with brown cabinets (ne, nw) and one with navy ones (se, sw, the PixelLab
// edits of the first audit's B-04), side by side on the object's card too.
// The se and sw drawings of the first look are recoloured to the ne one's
// browns and grey top; no turn's cabinets may be navy again.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

/// The share of the visible pixels of [path] that are dark and bluer than
/// red: navy cabinets.
Future<double> _navyShare(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final data = (await image.toByteData())!.buffer.asUint8List();
  var seen = 0, navy = 0;
  for (var i = 0; i < data.length; i += 4) {
    if (data[i + 3] == 0) continue;
    seen++;
    final (r, g, b) = (data[i], data[i + 1], data[i + 2]);
    final light = 0.299 * r + 0.587 * g + 0.114 * b;
    if (b - r >= 12 && light < 100) navy++;
  }
  return navy / seen;
}

void main() {
  for (final turn in <String>['ne', 'nw', 'se', 'sw']) {
    for (final suffix in <String>['', '_blank']) {
      final name = 'kitchen_corner_counter_${turn}1$suffix';
      test('$name has no navy cabinets', () async {
        // The ne drawing's sink and its shadows: under 5%; the navy
        // cabinets were over 45%.
        expect(await _navyShare('assets/art/wide/$name.png'), lessThan(0.05));
      });
    }
  }
}
