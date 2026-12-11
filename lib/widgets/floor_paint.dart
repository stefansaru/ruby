/// The floors painted by code, one continuous texture per area, and the
/// calm waves on the water (owner, 2026-12-11, on the phone review of the
/// Detective redraw: "Perhaps we could use a single image for flooring,
/// that spans across the relevant tiles"; settled by multiple choice the
/// same day: "painted by code per area", one continuous, non-repeating
/// texture across the area's squares, seeded by the case, in the palette;
/// and on the water: "There is no need to blink the water, we should show
/// some kind of calm waves motion"). docs/features/BoardLife.md, section 9.
///
/// Each floor is a plain function of an art pixel of its area, ported from
/// the round-3 recipes of `output/prompts_style/floors_by_code.py`
/// (docs/ArtStyle.md 12) and widened so that nothing repeats from square to
/// square: planks of random lengths that run across the squares, along the
/// area's longer side; tiles and slabs whose grout lines start at the
/// area's corner; sand with its grains and ripples; grass with its tufts.
/// The floors whose look the code cannot make (the organic AI ones:
/// [stitchedFloors]) keep their drawing, laid square by square mirrored by
/// row and column so that no square repeats its neighbour.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/painting.dart';

import '../data/christmas.dart' show floorOf;
import '../engine/model.dart';
import 'board_life.dart' show gridArt, mix, stableHash, unitOf;

/// The palette's colours the floors are painted in (docs/ArtStyle.md 5),
/// as 0xRRGGBB.
abstract final class FloorInk {
  static const int taupe0 = 0x8C7A6B;
  static const int taupe1 = 0xA8967F;
  static const int taupe2 = 0xBFAE9A;
  static const int taupe3 = 0xE3D9CC;
  static const int grey2 = 0xC2BCBF;
  static const int white = 0xFFFFFF;
  static const int wood3 = 0xAD6534;
  static const int wood4 = 0xC47F45;
  static const int wood5 = 0xD99A5B;
  static const int pine0 = 0xA87440;
  static const int pine1 = 0xC08B4C;
  static const int pine2 = 0xE8C487;
  static const int pine3 = 0xF4DCAA;
  static const int metal3 = 0x8B9BB3;
  static const int metal4 = 0xC9D4E3;
  static const int metal5 = 0xE6EDF5;
  static const int brass4 = 0xFBE38A;
  static const int red4 = 0xF28A78;
  static const int rose1 = 0xC97A7E;
  static const int rose2 = 0xE8A3A3;
  static const int rose3 = 0xF6CFC8;
  static const int brick1 = 0x7A2E1A;
  static const int brick2 = 0xB85A2C;
  static const int brick3 = 0xD27A45;
  static const int green2 = 0x2C7A34;
  static const int green3 = 0x56AD3F;
  static const int green4 = 0xA3D65E;
  static const int green5 = 0xCBE88A;
  static const int water1 = 0x1F5A8A;
  static const int water2 = 0x3FA2D6;
  static const int water3 = 0xAEE6F5;
  static const int water4 = 0xDFF6FB;
  static const int cream = 0xFFF4D6;
}

/// The floors the code paints (docs/ArtStyle.md 12: the geometric ones,
/// and since 2026-12-11 the plain natural ones too).
const Set<String> codeFloors = <String>{
  'wood',
  'deck',
  'tile',
  'stone',
  'concrete',
  'carpet',
  'festive_carpet',
  'metal',
  'roof_tiles',
  'grass',
  'meadow',
  'sand',
  'soil',
  'straw',
  'snow',
  'ice',
  'water',
};

/// The floors that keep their AI drawing (docs/ArtStyle.md 12: "organic
/// ones may stay AI"): laid square by square, mirrored by column and by
/// row ([stitchFlips]).
const Set<String> stitchedFloors = <String>{
  'path',
  'snowy_path',
  'cobble',
  'forest',
  'snowy_forest',
  'rock',
};

/// One area of a grid as its floor is painted: the box of its squares in
/// art pixels of the grid (32 a square), and its seed.
@immutable
class FloorArea {
  const FloorArea(this.left, this.top, this.width, this.height, this.seed);

  final int left;
  final int top;
  final int width;
  final int height;
  final int seed;

  /// Whether the planks, the furrows and the ripples run across (left to
  /// right): along the area's longer side.
  bool get across => width >= height;
}

int _h(int seed, int a, [int b = 0, int c = 0]) => mix(mix(mix(seed, a), b), c);

/// The colour (0xRRGGBB) of floor [floor] at art pixel ([x], [y]) of the
/// grid, in [area]. A floor the code does not paint answers its middle
/// grey (never asked by the board).
int floorPixel(String floor, int x, int y, FloorArea area) {
  final lx = x - area.left;
  final ly = y - area.top;
  final s = area.seed;
  // Along and across the area's longer side.
  final (u, v) = area.across ? (lx, ly) : (ly, lx);
  switch (floor) {
    case 'wood':
      return _planks(
        u,
        v,
        s,
        pitch: 4,
        seam: FloorInk.wood3,
        tones: const <int>[FloorInk.wood4, FloorInk.wood5, FloorInk.wood4],
        knot: FloorInk.wood3,
      );
    case 'deck':
      return _planks(
        u,
        v,
        s,
        pitch: 6,
        seam: FloorInk.taupe0,
        tones: const <int>[FloorInk.taupe2, FloorInk.taupe2, FloorInk.taupe1],
        knot: FloorInk.taupe0,
        nails: true,
      );
    // The joints of tiles, slabs and plates start half a tile in from the
    // area's corner, so that none runs along a grid line and doubles it.
    case 'tile':
      return _tile(lx + 4, ly + 4, s);
    case 'stone':
      return _stone(lx, ly + 4, s);
    case 'concrete':
      if ((lx + 8) % 16 == 15 || (ly + 8) % 16 == 15) return FloorInk.taupe2;
      return _h(s, lx, ly, 1) % 1000 < 22 ? FloorInk.taupe2 : FloorInk.taupe3;
    case 'carpet':
      return _stitches(
        lx,
        ly,
        s,
        FloorInk.rose3,
        FloorInk.rose2,
        FloorInk.rose1,
      );
    case 'festive_carpet':
      return _festive(lx, ly, s);
    case 'metal':
      return _metal(lx + 8, ly + 8, s);
    case 'roof_tiles':
      return _roof(lx, ly, s);
    case 'grass':
      return _grass(
        lx,
        ly,
        s,
        FloorInk.green3,
        FloorInk.green4,
        FloorInk.green2,
      );
    case 'meadow':
      return _meadow(lx, ly, s);
    case 'sand':
      return _sand(u, v, s);
    case 'soil':
      return _soil(u, v, s);
    case 'straw':
      return _straw(lx, ly, s);
    case 'snow':
      return _snow(u, v, s);
    case 'ice':
      return _ice(lx, ly, s);
    case 'water':
      // Plain: its texture is the waves drawn over it, moving
      // ([paintWaves]); a speck on it read as dirt (2026-12-11).
      return FloorInk.water2;
  }
  return FloorInk.grey2;
}

/// Planks [pitch] pixels deep with a dark seam under each, of a length
/// drawn per row (20 to 31 pixels) from a random start, so that no joint
/// falls where the row above or the square beside has one; each plank one
/// of [tones]; a knot in about one plank of four.
int _planks(
  int u,
  int v,
  int s, {
  required int pitch,
  required int seam,
  required List<int> tones,
  required int knot,
  bool nails = false,
}) {
  final row = v ~/ pitch;
  final rv = v % pitch;
  if (rv == pitch - 1) return seam;
  final length = 20 + _h(s, row, 7) % 12;
  final at = u + _h(s, row, 8) % length;
  final k = at ~/ length;
  final along = at % length;
  if (along == 0) return seam;
  if (nails && along == 2 && (rv == 1 || rv == pitch - 3)) return seam;
  final h = _h(s, row, k, 3);
  if (h % 4 == 0 && rv == 1 && along == 3 + (h >> 4) % (length - 6)) {
    return knot;
  }
  return tones[(h >> 8) % tones.length];
}

/// Tiles of 8 from the area's corner, cream and pale blue in a checker,
/// with a 1-pixel grout line; one tile in five with a speck of grout.
int _tile(int lx, int ly, int s) {
  final tx = lx % 8;
  final ty = ly % 8;
  if (tx == 7 || ty == 7) return FloorInk.taupe2;
  final i = lx ~/ 8;
  final j = ly ~/ 8;
  final h = _h(s, i, j, 4);
  if (h % 5 == 0 && tx == 1 + (h >> 4) % 5 && ty == 1 + (h >> 8) % 5) {
    return FloorInk.taupe2;
  }
  return (i + j).isEven ? FloorInk.taupe3 : FloorInk.metal4;
}

/// Flagstones in courses of 12, each flag 12 to 23 long from a start of
/// its course's own, a soft joint, two shades and a pore here and there
/// (a dark joint with a lit edge, the round-2 recipe, read as a brick
/// wall at the size of a room, 2026-12-11).
int _stone(int lx, int ly, int s) {
  final course = ly ~/ 12;
  final ty = ly % 12;
  final length = 12 + _h(s, course, 5) % 12;
  final at = lx + _h(s, course, 6) % length;
  final k = at ~/ length;
  final tx = at % length;
  if (ty == 11 || tx == length - 1) return FloorInk.taupe1;
  if (_h(s, lx, ly, 7) % 1000 < 15) return FloorInk.taupe1;
  return _h(s, course, k, 2) % 3 == 0 ? FloorInk.grey2 : FloorInk.taupe2;
}

/// A plain floor with a 2-pixel stitch in about one cell of 8 in three,
/// light or (one in four) dark, at a place of its own.
int _stitches(int lx, int ly, int s, int base, int light, int dark) {
  final h = _h(s, lx ~/ 8, ly ~/ 8, 10);
  if (h % 3 != 0) return base;
  final sx = 1 + (h >> 2) % 5;
  final sy = 1 + (h >> 4) % 6;
  final tx = lx % 8;
  if (ly % 8 == sy && (tx == sx || tx == sx + 1)) {
    return (h >> 9) % 4 != 0 ? light : dark;
  }
  return base;
}

/// A festive carpet: rose, a small cross in each cell of 8 in red or
/// green, the cells' crosses on a staggered lattice.
int _festive(int lx, int ly, int s) {
  final row = ly ~/ 8;
  final shift = row.isOdd ? 4 : 0;
  final cx = (lx + shift) ~/ 8;
  final tx = (lx + shift) % 8;
  final ty = ly % 8;
  final h = _h(s, cx, row, 11);
  final cross =
      (tx == 3 && ty >= 2 && ty <= 4) || (ty == 3 && tx >= 2 && tx <= 4);
  if (cross && h % 3 != 0) {
    return (h >> 4).isEven ? FloorInk.red4 : FloorInk.green4;
  }
  return _h(s, lx, ly, 12) % 1000 < 12 ? FloorInk.rose3 : FloorInk.rose2;
}

/// Plates of 16 from the area's corner, a seam, a rivet in each corner,
/// short tread marks turning cell by cell, and a scratch here and there.
int _metal(int lx, int ly, int s) {
  final px = lx % 16;
  final py = ly % 16;
  if (px == 15 || py == 15) return FloorInk.metal3;
  if ((px == 1 || px == 13) && (py == 1 || py == 13)) return FloorInk.metal3;
  final cx = lx ~/ 4;
  final cy = ly ~/ 4;
  final tx = lx % 4;
  final ty = ly % 4;
  final tread = (cx + cy).isEven
      ? (tx == 1 && ty == 2) || (tx == 2 && ty == 1)
      : (tx == 1 && ty == 1) || (tx == 2 && ty == 2);
  if (tread && px > 2 && px < 13 && py > 2 && py < 13) return FloorInk.metal5;
  if (_h(s, lx, ly, 13) % 1000 < 6) return FloorInk.metal3;
  return FloorInk.metal4;
}

/// Roof tiles in rows of 6, each 8 wide, staggered by half a tile, the
/// lower edge in shadow; two shades by tile.
int _roof(int lx, int ly, int s) {
  final row = ly ~/ 6;
  final ty = ly % 6;
  final at = lx + (row.isOdd ? 4 : 0);
  final tx = at % 8;
  if (ty == 5) return FloorInk.brick1;
  if (ty == 4 && (tx == 0 || tx == 7)) return FloorInk.brick1;
  if (tx == 0) return FloorInk.brick2;
  return _h(s, at ~/ 8, row, 14) % 3 == 0 ? FloorInk.brick2 : FloorInk.brick3;
}

/// A tuft at a place of its own in about half the cells of 8: a light
/// blade over a dark root; a few darker patches.
int _grass(int lx, int ly, int s, int base, int light, int dark) {
  final h = _h(s, lx ~/ 8, ly ~/ 8, 15);
  if (h % 2 == 0) {
    final tx = h >> 4 & 7;
    final ty = 1 + (h >> 8) % 7;
    final cx = lx % 8;
    final cy = ly % 8;
    if ((cx == tx && cy == ty) || (cx == tx + 1 && cy == ty - 1)) return light;
    if (cx == tx + 1 && cy == ty) return dark;
  }
  return _h(s, lx, ly, 16) % 1000 < 15 ? dark : base;
}

/// A meadow: light grass, and a flower (white, yellow or pink) in about
/// one cell of eight in six.
int _meadow(int lx, int ly, int s) {
  final h = _h(s, lx ~/ 8, ly ~/ 8, 17);
  if (h % 6 == 0) {
    final fx = 1 + (h >> 4) % 6;
    final fy = 1 + (h >> 8) % 6;
    if (lx % 8 == fx && ly % 8 == fy) {
      return const <int>[
        FloorInk.white,
        FloorInk.brass4,
        FloorInk.rose3,
      ][(h >> 12) % 3];
    }
  }
  return _grass(lx, ly, s, FloorInk.green4, FloorInk.green5, FloorInk.green3);
}

/// Sand: scattered grains, dark and bright, and broken ripples that run
/// along the area, each a lit line over a darker one, waving gently.
int _sand(int u, int v, int s) {
  final phase = unitOf(_h(s, 18)) * 2 * math.pi;
  final wave = (1.5 * math.sin(u / 6 + phase)).round();
  final r = v + wave;
  final band = r ~/ 11;
  if (_h(s, u ~/ 9, band, 19) % 3 != 0) {
    if (r % 11 == 0) return FloorInk.pine2;
    if (r % 11 == 10) return FloorInk.cream;
  }
  final g = _h(s, u, v, 20) % 1000;
  if (g < 40) return FloorInk.pine2;
  if (g < 46) return FloorInk.cream;
  return FloorInk.pine3;
}

/// Soil: broken furrows along the area, 6 apart, wavering a pixel, and
/// clods, dark and light (a furrow with a lit ridge, unbroken, read as
/// planks, 2026-12-11).
int _soil(int u, int v, int s) {
  final wobble = math.sin(u / 9 + unitOf(_h(s, 21)) * 6.28).round();
  final r = v + wobble;
  if (r % 6 == 5 && _h(s, u ~/ 5, r ~/ 6, 23) % 4 != 0) return FloorInk.wood3;
  final g = _h(s, u, v, 22) % 1000;
  if (g < 30) return FloorInk.wood3;
  if (g < 55) return FloorInk.pine1;
  return FloorInk.pine0;
}

/// Straw: short stalks, three pixels on a slant one way or the other, in
/// most cells of 4.
int _straw(int lx, int ly, int s) {
  final h = _h(s, lx ~/ 4, ly ~/ 4, 23);
  if (h % 4 != 0) {
    final down = (h >> 4).isEven;
    final sx = (h >> 6) & 1;
    final cx = lx % 4 - sx;
    final cy = ly % 4;
    final y0 = (h >> 8) & 1;
    if (cx >= 0 && cx < 3 && cy == (down ? y0 + cx : y0 + 2 - cx)) {
      return (h >> 10).isEven ? FloorInk.pine1 : FloorInk.pine3;
    }
  }
  return FloorInk.pine2;
}

/// Snow: soft drifts (broken lines along the area) and a sparkle here and
/// there.
int _snow(int u, int v, int s) {
  final wave = (2 * math.sin(u / 8 + unitOf(_h(s, 24)) * 6.28)).round();
  final r = v + wave;
  if (r % 14 == 0 && _h(s, u ~/ 7, r ~/ 14, 25) % 3 == 0) {
    return FloorInk.metal4;
  }
  if (_h(s, u, v, 26) % 1000 < 12) return FloorInk.white;
  return FloorInk.water4;
}

/// Ice: a crack (a light slanting line of 4 to 7 pixels ending in a white
/// pixel) in about one cell of 16 in three, and long faint skate marks.
int _ice(int lx, int ly, int s) {
  final h = _h(s, lx ~/ 16, ly ~/ 16, 27);
  if (h % 3 == 0) {
    final len = 4 + (h >> 4) % 4;
    final sx = 2 + (h >> 6) % 6;
    final sy = 2 + (h >> 9) % 6;
    final dir = (h >> 12).isEven ? 1 : -1;
    final i = lx % 16 - sx;
    if (i >= 0 &&
        i < len &&
        ly % 16 == sy + dir * (i ~/ 2) + (dir < 0 ? 4 : 0)) {
      return i == len - 1 ? FloorInk.white : FloorInk.water4;
    }
  }
  final mark = (lx * 2 + ly + _h(s, 28) % 40) % 41;
  if (mark == 0 && _h(s, lx ~/ 12, ly ~/ 12, 29) % 2 == 0) {
    return FloorInk.water4;
  }
  return FloorInk.water3;
}

/// Which way the drawing of a stitched floor ([stitchedFloors]) is laid on
/// the square at ([row], [col]): mirrored left to right by its column,
/// top to bottom by its row, from [seed]. A mirror keeps the edges
/// joined: two squares side by side are mirrored alike top to bottom, so
/// their shared edge is one column of the drawing or its seamless join.
(bool, bool) stitchFlips(int seed, int row, int col) =>
    (mix(seed, 1000 + col).isOdd, mix(seed, 2000 + row).isOdd);

/// The areas of grid [gridIndex] of [c] by index, with their boxes and
/// seeds ([FloorArea]).
Map<int, FloorArea> floorAreas(CaseDef c, int gridIndex) {
  final boxes = <int, (int, int, int, int)>{};
  for (final x in c.cells) {
    if (x.grid != gridIndex) continue;
    final b = boxes[x.area];
    boxes[x.area] = b == null
        ? (x.col, x.row, x.col, x.row)
        : (
            math.min(b.$1, x.col),
            math.min(b.$2, x.row),
            math.max(b.$3, x.col),
            math.max(b.$4, x.row),
          );
  }
  return <int, FloorArea>{
    for (final MapEntry(key: area, value: (l, t, r, b)) in boxes.entries)
      area: FloorArea(
        l * gridArt,
        t * gridArt,
        (r - l + 1) * gridArt,
        (b - t + 1) * gridArt,
        stableHash('${c.id}:floor:$area'),
      ),
  };
}

/// The painted floors of one grid of a case: one picture of the grid on
/// the art grid (32 a square), clear where an area's floor is not
/// painted by code. Made once per case and kept with it, like the
/// shadows (`BoardCast`).
class PaintedFloors {
  const PaintedFloors(this.image, this.size);

  /// The picture, or null when no area of the grid has a painted floor.
  final ui.Image? image;

  /// The grid in art pixels.
  final Size size;

  static final Expando<Map<int, PaintedFloors>> _made =
      Expando<Map<int, PaintedFloors>>();

  /// The painted floors of grid [gridIndex] of [c], made on the first ask.
  static PaintedFloors of(CaseDef c, int gridIndex) =>
      (_made[c] ??= <int, PaintedFloors>{})[gridIndex] ??= _make(c, gridIndex);

  static PaintedFloors _make(CaseDef c, int gridIndex) {
    final grid = c.grids[gridIndex];
    final w = grid.cols * gridArt;
    final h = grid.rows * gridArt;
    final areas = floorAreas(c, gridIndex);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final points = <int, List<double>>{};
    var any = false;
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      final floor = floorOf(c.areas[x.area].name, c.setting);
      if (floor == null || !codeFloors.contains(floor)) continue;
      any = true;
      final area = areas[x.area]!;
      // The most common colour fills the square; the rest go as points.
      final x0 = x.col * gridArt;
      final y0 = x.row * gridArt;
      final counts = <int, int>{};
      final colours = Int32List(gridArt * gridArt);
      for (var y = 0; y < gridArt; y++) {
        for (var k = 0; k < gridArt; k++) {
          final colour = floorPixel(floor, x0 + k, y0 + y, area);
          colours[y * gridArt + k] = colour;
          counts[colour] = (counts[colour] ?? 0) + 1;
        }
      }
      var fill = colours.first;
      var most = -1;
      counts.forEach((int colour, int n) {
        if (n > most) {
          most = n;
          fill = colour;
        }
      });
      canvas.drawRect(
        Rect.fromLTWH(
          x0.toDouble(),
          y0.toDouble(),
          gridArt * 1.0,
          gridArt * 1.0,
        ),
        Paint()
          ..isAntiAlias = false
          ..color = Color(0xFF000000 | fill),
      );
      for (var i = 0; i < colours.length; i++) {
        final colour = colours[i];
        if (colour == fill) continue;
        (points[colour] ??= <double>[])
          ..add(x0 + i % gridArt + 0.5)
          ..add(y0 + i ~/ gridArt + 0.5);
      }
    }
    points.forEach((int colour, List<double> at) {
      canvas.drawRawPoints(
        ui.PointMode.points,
        Float32List.fromList(at),
        Paint()
          ..isAntiAlias = false
          ..strokeWidth = 1
          ..strokeCap = StrokeCap.square
          ..color = Color(0xFF000000 | colour),
      );
    });
    final picture = recorder.endRecording();
    final made = PaintedFloors(
      any ? picture.toImageSync(w, h) : null,
      Size(w.toDouble(), h.toDouble()),
    );
    picture.dispose();
    return made;
  }
}

/// One wave on the water at a moment: where its crest starts, in art
/// pixels of the grid (fractional: it drifts smoothly), and how long it
/// is.
typedef Wave = ({double x, double y, int length});

/// How fast the waves drift, in art pixels a second: the slowest and the
/// fastest (a square crossed in 32 to 64 s: calm water).
const double waveSlowest = 0.5;
const double waveFastest = 1.0;

/// The waves on the water area [area] at [t] seconds (null: the board is
/// still; the waves lie where they are at 0): about two a square, each a
/// crest of 4 to 6 pixels, drifting to the right at its own slow speed and
/// rising and falling half a pixel on a slow sine of its own (owner,
/// 2026-12-11: "calm waves motion"; never a blink). A wave leaves the
/// area's box on the right and comes back on the left, outside the box,
/// so none appears or vanishes in the open water.
List<Wave> wavesOf(FloorArea area, int squares, double? t) {
  final time = t ?? 0;
  final n = math.max(1, squares * 2);
  return <Wave>[
    for (var i = 0; i < n; i++)
      () {
        final length = 4 + _h(area.seed, i, 30) % 3;
        final span = area.width + length + 2;
        final speed =
            waveSlowest +
            (waveFastest - waveSlowest) * unitOf(_h(area.seed, i, 31));
        final start = unitOf(_h(area.seed, i, 32)) * span;
        final x = (start + speed * time) % span - length - 1;
        final row = 3 + _h(area.seed, i, 33) % math.max(1, area.height - 6);
        final phase = unitOf(_h(area.seed, i, 34)) * 2 * math.pi;
        final period = 4 + 2 * unitOf(_h(area.seed, i, 35));
        final y = row + 0.5 * math.sin(2 * math.pi * time / period + phase);
        return (x: area.left + x, y: area.top + y, length: length);
      }(),
  ];
}

/// The waves of every water area of a grid at [t]: each a light crest
/// over a shorter dark trough, on the board's art pixel, clipped to its
/// area ([areaPaths]). [origin] is the top left of the grid's squares on
/// the canvas and [p] the size of an art pixel.
void paintWaves(
  Canvas canvas,
  double? t,
  Map<int, (FloorArea, int)> water,
  Map<int, Path> areaPaths,
  Offset origin,
  double p,
) {
  if (water.isEmpty) return;
  final crest = Paint()..color = const Color(0xFF000000 | FloorInk.water3);
  final trough = Paint()..color = const Color(0xFF000000 | FloorInk.water1);
  for (final MapEntry(key: area, value: (box, squares)) in water.entries) {
    final path = areaPaths[area];
    if (path == null) continue;
    canvas
      ..save()
      ..clipPath(path);
    for (final w in wavesOf(box, squares, t)) {
      final left = origin.dx + w.x * p;
      final top = origin.dy + w.y * p;
      canvas
        ..drawRect(Rect.fromLTWH(left, top, w.length * p, p), crest)
        ..drawRect(
          Rect.fromLTWH(left + p, top + p, (w.length - 2) * p, p),
          trough,
        );
    }
    canvas.restore();
  }
}
