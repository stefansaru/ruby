/// The frames the game makes from a drawing by changing some of its own
/// colours (docs/ArtStyle.md 11, "code-made ambience"): a flame that
/// flickers and a waterfall's water that falls. Pure: bytes in, bytes out;
/// `Art.load` makes the images. (The water floor's shimmer, two frames
/// that swapped its light and base pixels, went on 2026-12-11: the owner
/// saw it blink, and calm waves drift on the water instead,
/// `floor_paint.dart`.)
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// The palette's colours the flames are drawn in (docs/ArtStyle.md 5): the
/// brass ramp's light and base, the red ramp's light.
const int brassLight = 0xF5C94A;
const int redLight = 0xE8504A;
const int brassBase = 0xC98A1E;

/// The water ramp's base and light (docs/ArtStyle.md 5).
const int waterBase = 0x3FA2D6;
const int waterLight = 0xAEE6F5;

/// How near (RGB distance) a pixel must be to a palette colour to count as
/// it: the drawings on the guide's palette match exactly; today's, drawn
/// before it, have their flames and water near those colours.
const int colourReach = 40;

bool _near(int r, int g, int b, int colour) {
  final dr = r - ((colour >> 16) & 0xFF);
  final dg = g - ((colour >> 8) & 0xFF);
  final db = b - (colour & 0xFF);
  return dr * dr + dg * dg + db * db <= colourReach * colourReach;
}

void _set(Uint8List out, int i, int colour) {
  out[i] = (colour >> 16) & 0xFF;
  out[i + 1] = (colour >> 8) & 0xFF;
  out[i + 2] = colour & 0xFF;
}

/// The three states of a flame in [rgba] (straight RGBA): the drawing as it
/// is, then each pixel of the flame (the brass light and the red light)
/// moved one step and two along brass light -> red light -> brass base
/// (a palette swap of the flame's own pixels). Null when the drawing has no
/// flame pixel, so nothing flickers.
List<Uint8List>? flameFrames(Uint8List rgba) {
  const cycle = <int>[brassLight, redLight, brassBase];
  final flame = <(int, int)>[];
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 128) continue;
    final (r, g, b) = (rgba[i], rgba[i + 1], rgba[i + 2]);
    if (_near(r, g, b, brassLight)) {
      flame.add((i, 0));
    } else if (_near(r, g, b, redLight)) {
      flame.add((i, 1));
    }
  }
  if (flame.isEmpty) return null;
  return <Uint8List>[
    rgba,
    for (var step = 1; step < 3; step++)
      () {
        final out = Uint8List.fromList(rgba);
        for (final (i, at) in flame) {
          _set(out, i, cycle[(at + step) % 3]);
        }
        return out;
      }(),
  ];
}

/// The water ramp's lightest step, the falling water's lit streak
/// (docs/ArtStyle.md 5).
const int waterFoam = 0xDFF6FB;

/// How many frames the falling water of a waterfall has ([fallFrames]):
/// played 150 ms each, looping (docs/ArtStyle.md 11's timing).
const int fallCount = 4;

/// Whether a pixel is falling water: a light blue (blue strong and well
/// above red), the water of the waterfall's drawing whatever palette it
/// was drawn in; never its grey rocks or its cream foam.
bool isFallingWater(int r, int g, int b) => b >= 150 && b - r >= 25;

/// The frames of the water falling in [rgba] (straight RGBA, [width]
/// pixels across; owner, 2026-12-11: "In Case 86 Easy we should have an
/// animation for the waterfall"): the drawing as it is, then
/// [fallCount] - 1 more in which a lit streak ([waterFoam]) a quarter of a
/// period long moves down each column of its water, a quarter of the
/// period a frame, the columns a little out of step, so the water reads as
/// falling. Only the water's own pixels change (a recolour band). Null when
/// the drawing has no water pixel. Drawn frames (`waterfall_f1.png`...) are
/// used instead once they exist.
List<Uint8List>? fallFrames(Uint8List rgba, int width) {
  if (width <= 0) return null;
  final height = rgba.length ~/ (4 * width);
  final water = <int>[];
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 128) continue;
    if (isFallingWater(rgba[i], rgba[i + 1], rgba[i + 2])) water.add(i);
  }
  if (water.isEmpty) return null;
  // The period: a sixth of the drawing's height, a multiple of the frames.
  final period = math.max(
    fallCount * 2,
    (height ~/ 6) ~/ fallCount * fallCount,
  );
  final step = period ~/ fallCount;
  return <Uint8List>[
    for (var k = 0; k < fallCount; k++)
      () {
        final out = Uint8List.fromList(rgba);
        for (final i in water) {
          final x = (i ~/ 4) % width;
          final y = (i ~/ 4) ~/ width;
          final lag = ((x ~/ 3) * 5) % period;
          if ((y - k * step + lag) % period < step) _set(out, i, waterFoam);
        }
        return out;
      }(),
  ];
}
