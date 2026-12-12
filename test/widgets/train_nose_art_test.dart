// The engine's nose heading east has the outline of the one heading west
// mirrored, in every
// look (the second gameplay audit, 2026-12-13): the art install of the night
// of 2026-12-12 laid PixelLab's "east" drafts, which show a nose seen from
// the front with its windscreen at the BOTTOM, so on a train lying across
// the board (Detective Very hard 55) the nose pointed down the board, away
// from the track it heads along. The hand-drawn east noses of 2026-12-12
// (docs/Art.md 12.76), the mirrors of the west ones, are back until a nose
// drawn heading east comes (docs/Art.md 17).
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

Future<(int, int, Uint8List)> _rgba(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final data = (await image.toByteData())!.buffer.asUint8List();
  return (image.width, image.height, data);
}

void main() {
  for (final look in <String>['', 'storybook/', 'vintage/']) {
    final name = look.isEmpty ? 'today' : look.replaceAll('/', '');
    test(
      'train_nose_e has the outline of train_nose_w mirrored ($name)',
      () async {
        final (we, he, e) = await _rgba(
          'assets/art/${look}wide/train_nose_e.png',
        );
        final (ww, hw, w) = await _rgba(
          'assets/art/${look}wide/train_nose_w.png',
        );
        expect((we, he), (ww, hw));
        // A nose heading east or west spans the engine's front line down the
        // board: taller than wide.
        expect(he, greaterThan(we));
        var differ = 0;
        for (var y = 0; y < he; y++) {
          for (var x = 0; x < we; x++) {
            final a = (y * we + x) * 4;
            final b = (y * we + (we - 1 - x)) * 4;
            // The outline: the shading keeps its light from the left, so the
            // colours are not a mirror's.
            if ((e[a + 3] == 0) != (w[b + 3] == 0)) differ++;
          }
        }
        expect(differ, 0);
      },
    );
  }
}
