// Every lamp flickers (owner, 2026-12-14, input/18.jpeg: the black
// lanterns at R2C1 and R4C4 did not; four flame pixels, and the street,
// floor and reading lamps and the fir tree outside the fire kinds).
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/settings.dart' show lightKinds;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart' show fireKinds;
import 'package:ruby/widgets/life_frames.dart';

void main() {
  test('every light kind flickers', () {
    expect(fireKinds.containsAll(lightKinds), isTrue);
    for (final kind in lightKinds) {
      expect(Art.fireArt, contains(kind.replaceAll(' ', '_')), reason: kind);
    }
  });

  test('a lamp with no flame gets its light tinted in three frames', () {
    // 2 x 2: a warm light pixel, a dark post pixel, two clear.
    final rgba = Uint8List.fromList(<int>[
      240, 200, 120, 255, //
      30, 40, 30, 255, //
      0, 0, 0, 0, //
      0, 0, 0, 0, //
    ]);
    final frames = lightFrames(rgba, 2)!;
    expect(frames, hasLength(3));
    final lit = <int>{for (final f in frames) f[2]};
    expect(lit.length, 3, reason: 'the light wavers');
    for (final f in frames) {
      expect(f.sublist(4, 8), <int>[30, 40, 30, 255], reason: 'post kept');
    }
  });

  testWidgets('every drawn lamp has frames of its own or made', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final kind in lightKinds) {
      final file = kind.replaceAll(' ', '_');
      for (final key in <String>['objects/$file', 'objects/${file}_2']) {
        final image = art.drawing(key);
        if (image == null) continue;
        final drawn = art.drawing('${key}_f1') != null;
        expect(
          drawn || art.framesOf(image) != null,
          isTrue,
          reason: '$key neither drawn nor made frames',
        );
      }
    }
  });
}
