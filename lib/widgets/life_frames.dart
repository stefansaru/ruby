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

/// How many flame pixels a drawing needs for [flameFrames] to be seen: the
/// black lantern had four (owner, 2026-12-14, input/18.jpeg: its light at
/// R2C1 and R4C4 "did not" flicker), which no eye catches on a phone.
const int flameAtLeast = 20;

/// The warm glow a lamp's light pixels are tinted towards ([glowFrames]).
const int glowWarm = 0xFFE7A0;

/// Whether a pixel is a lamp's light: warm and bright (a flame, a lit shade,
/// lit glass), or pale glass in the drawing's upper part, where a street
/// lamp's head is ([upper]).
bool isLampLight(int r, int g, int b, {required bool upper}) {
  if (r >= 200 && g >= 140 && b <= 175 && r - b >= 40) return true;
  if (!upper) return false;
  final hi = math.max(r, math.max(g, b));
  final lo = math.min(r, math.min(g, b));
  return lo >= 150 && hi - lo <= 32;
}

/// Three states of every lamp's light in [rgba] (straight RGBA, [width]
/// pixels across), for a light kind whose drawing has too few flame pixels
/// for [flameFrames] (owner, 2026-12-14: "every lamp flickers"): the light
/// pixels ([isLampLight]) tinted towards [glowWarm] by 30%, 55% and 15%,
/// so the light wavers while the frame and post stay as drawn. Null when
/// the drawing has no light pixel.
List<Uint8List>? glowFrames(Uint8List rgba, int width) {
  if (width <= 0) return null;
  final height = rgba.length ~/ (4 * width);
  final light = <int>[];
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 128) continue;
    final y = (i ~/ 4) ~/ width;
    final upper = y < height * 0.55;
    if (isLampLight(rgba[i], rgba[i + 1], rgba[i + 2], upper: upper)) {
      light.add(i);
    }
  }
  if (light.isEmpty) return null;
  Uint8List tinted(double share) {
    final out = Uint8List.fromList(rgba);
    for (final i in light) {
      for (var k = 0; k < 3; k++) {
        final to = (glowWarm >> (16 - 8 * k)) & 0xFF;
        out[i + k] = (rgba[i + k] + (to - rgba[i + k]) * share).round();
      }
    }
    return out;
  }

  return <Uint8List>[tinted(0.30), tinted(0.55), tinted(0.15)];
}

/// The frames of a light kind's drawing: its flame's palette swap where it
/// has flame enough ([flameAtLeast]), else its light's glow ([glowFrames]).
List<Uint8List>? lightFrames(Uint8List rgba, int width) {
  var flame = 0;
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 128) continue;
    final (r, g, b) = (rgba[i], rgba[i + 1], rgba[i + 2]);
    if (_near(r, g, b, brassLight) || _near(r, g, b, redLight)) flame++;
  }
  return flame >= flameAtLeast ? flameFrames(rgba) : glowFrames(rgba, width);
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

/// Where a drawing (straight RGBA, [width] wide) stands, column by column:
/// the row under the lowest pixel at least half opaque, -1 where the
/// column is clear.
List<int> feetOf(Uint8List rgba, int width) {
  final height = rgba.length ~/ (4 * width);
  return <int>[
    for (var x = 0; x < width; x++)
      () {
        for (var y = height - 1; y >= 0; y--) {
          if (rgba[(y * width + x) * 4 + 3] >= 128) return y + 1;
        }
        return -1;
      }(),
  ];
}

/// Which quarter of a cornered drawing holds its elbow, by the name's way
/// (`_ne1`: its empty quarter at the top right, so its elbow at the bottom
/// left): (column, row) of the quarter, 0 or 1; null for a straight one.
(int, int)? elbowOf(String key) {
  final way = RegExp(r'_(ne|nw|se|sw)\d').firstMatch(key)?.group(1);
  return switch (way) {
    'ne' => (0, 1),
    'nw' => (1, 1),
    'se' => (0, 0),
    'sw' => (1, 0),
    _ => null,
  };
}

/// The top surface of a blank table's drawing (straight RGBA, [width] by
/// [height]): the box, in pixels, of the first run of rows under its
/// outline whose middle third is near one colour (the table's top face),
/// as wide as that colour runs along its middle row; in [elbow]'s quarter
/// for a cornered one ([elbowOf]). Null when nothing is opaque. Where the
/// view lays the tops (owner, the second phone review of 2026-12-11: the
/// plates were drawn under the tabletop, the teapot "in a weird position
/// at the bottom of the countertop").
(int, int, int, int)? topFaceOf(
  Uint8List rgba,
  int width,
  int height, [
  (int, int)? elbow,
]) {
  int at(int x, int y, int k) => rgba[(y * width + x) * 4 + k];
  bool solid(int x, int y) => at(x, y, 3) >= 128;
  var x0 = width;
  var y0 = height;
  var x1 = 0;
  var y1 = 0;
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      if (!solid(x, y)) continue;
      x0 = math.min(x0, x);
      x1 = math.max(x1, x + 1);
      y0 = math.min(y0, y);
      y1 = math.max(y1, y + 1);
    }
  }
  if (x1 <= x0) return null;
  if (elbow != null) {
    final (qx, qy) = elbow;
    if (qx == 0) {
      x1 = math.min(x1, width ~/ 2);
    } else {
      x0 = math.max(x0, width ~/ 2);
    }
    if (qy == 0) {
      y1 = math.min(y1, height ~/ 2);
    } else {
      y0 = math.max(y0, height ~/ 2);
    }
  }
  final span = x1 - x0;
  final c0 = x0 + span ~/ 3;
  final c1 = math.max(c0 + 1, x1 - span ~/ 3);
  // The mean colour of each row's middle third, null where it is mostly
  // clear.
  final rows = <List<double>?>[];
  for (var y = y0; y < y1; y++) {
    var n = 0;
    final sum = <double>[0, 0, 0];
    for (var x = c0; x < c1; x++) {
      if (!solid(x, y)) continue;
      n++;
      for (var k = 0; k < 3; k++) {
        sum[k] += at(x, y, k);
      }
    }
    rows.add(n * 2 < c1 - c0 ? null : <double>[for (final v in sum) v / n]);
  }
  double lum(List<double> c) => 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2];
  var i = 0;
  while (i < rows.length && (rows[i] == null || lum(rows[i]!) < 70)) {
    i++;
  }
  if (i >= rows.length) return null;
  // The face's colour: the mean of its first four rows (a lit edge on its
  // first row does not set it).
  final first = <List<double>>[
    for (var j = i; j < math.min(rows.length, i + 4); j++)
      if (rows[j] case final List<double> r) r,
  ];
  final ref = <double>[
    for (var k = 0; k < 3; k++)
      first.fold<double>(0, (double a, List<double> r) => a + r[k]) /
          first.length,
  ];
  bool near(List<double>? c) =>
      c != null &&
      (c[0] - ref[0]).abs() + (c[1] - ref[1]).abs() + (c[2] - ref[2]).abs() <
          100;
  var end = i;
  var j = i;
  while (j < rows.length) {
    if (near(rows[j])) {
      end = j++;
      continue;
    }
    // A line across the face (a plank's seam) is stepped over.
    final r = rows[j];
    if (j + 2 < rows.length &&
        r != null &&
        lum(r) >= 40 &&
        (near(rows[j + 1]) || near(rows[j + 2]))) {
      j++;
      continue;
    }
    break;
  }
  final top = y0 + i;
  final bottom = y0 + end + 1;
  // Its width: as far as the face's colour runs along its middle row.
  final my = (top + bottom) ~/ 2;
  final cx = (c0 + c1) ~/ 2;
  final mid = <int>[at(cx, my, 0), at(cx, my, 1), at(cx, my, 2)];
  bool same(int x) =>
      solid(x, my) &&
      (at(x, my, 0) - mid[0]).abs() +
              (at(x, my, 1) - mid[1]).abs() +
              (at(x, my, 2) - mid[2]).abs() <
          100;
  final lo = elbow == null ? 0 : x0;
  final hi = elbow == null ? width : x1;
  var l = cx;
  while (l - 1 >= lo && (same(l - 1) || (l - 2 >= lo && same(l - 2)))) {
    l--;
  }
  var r = cx;
  while (r + 1 < hi && (same(r + 1) || (r + 2 < hi && same(r + 2)))) {
    r++;
  }
  return (l, top, r + 1, bottom);
}
