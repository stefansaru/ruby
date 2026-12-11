/// The frames the game makes from a drawing by changing some of its own
/// colours (docs/ArtStyle.md 11, "code-made ambience"): a flame that
/// flickers and water that shimmers. Pure: bytes in, bytes out; `Art.load`
/// makes the images.
library;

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

/// The second state of water's shimmer in [rgba]: its light pixels and its
/// base pixels swapped. Null when it has neither.
Uint8List? shimmerFrame(Uint8List rgba) {
  final out = Uint8List.fromList(rgba);
  var changed = false;
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 128) continue;
    final (r, g, b) = (rgba[i], rgba[i + 1], rgba[i + 2]);
    if (_near(r, g, b, waterLight)) {
      _set(out, i, waterBase);
      changed = true;
    } else if (_near(r, g, b, waterBase)) {
      _set(out, i, waterLight);
      changed = true;
    }
  }
  return changed ? out : null;
}
