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

import '../data/christmas.dart' show baseOf, floorOf;
import '../engine/model.dart';
import '../engine/objects.dart';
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
  static const int wood2 = 0x7C3F26;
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
  static const int green1 = 0x215C2F;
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
  // Since the second phone review of 2026-12-11 (owner: "The path tiles
  // look a bit odd"; "the floor on the Evergreens looks weird, it can be
  // improved"): a gravel path and a forest floor of moss and needles.
  'path',
  'forest',
};

/// The painted floors whose PixelLab tile is laid instead since 2026-12-12
/// (owner: "put the new PixelLab art into the game, so I can see it on the
/// phone"; docs/Art.md 13): those light enough to see a pawn on
/// (APP-AST-004). The water stays the code's (its waves and shore). The
/// floors whose first tile was too dark (carpet, deck, festive carpet,
/// forest, meadow, roof tiles, soil, wood) were drawn lighter and joined on
/// 2026-12-12, night (docs/Art.md 16).
const Set<String> pixelLabFloors = <String>{
  'carpet',
  'concrete',
  'deck',
  'festive_carpet',
  'forest',
  'grass',
  'ice',
  'meadow',
  'metal',
  'path',
  'roof_tiles',
  'sand',
  'snow',
  'soil',
  'stone',
  'straw',
  'tile',
  'wood',
};

/// Whether the code paints the floor [floor] in the place [setting]: one of
/// [codeFloors] whose PixelLab tile is not laid instead ([pixelLabFloors]),
/// and the path of a built place, which is paved ([pathOf]).
bool codePaints(String? floor, String? setting) =>
    floor != null &&
    codeFloors.contains(floor) &&
    (!pixelLabFloors.contains(floor) ||
        (floor == 'path' && pathOf(setting) != 'path'));

/// The floors that keep their AI drawing (docs/ArtStyle.md 12: "organic
/// ones may stay AI"): laid square by square, mirrored by column and by
/// row ([stitchFlips]).
const Set<String> stitchedFloors = <String>{
  'snowy_path',
  'cobble',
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
      // Its texture is the waves drawn over it, moving ([paintWaves]); a
      // speck on it read as dirt (2026-12-11). Since the second phone
      // review of that day ("please research better water effects"): a
      // few long, faint streaks of a lighter blue lie still under the
      // waves and give the water a depth.
      return _water(lx, ly, s);
    case 'path':
      return _gravel(lx, ly, s);
    case pavedPath:
      return _paving(lx, ly, s);
    case 'forest':
      return _forest(lx, ly, s);
  }
  return FloorInk.grey2;
}

/// The water's still streaks: a lighter blue a step from its base, in
/// broken lines two rows deep, level, about one cell of 16 by 9
/// in three (the agent's, 2026-12-11, after the pixel-art ponds that show
/// their depth in two or three bands of blue).
int _water(int u, int v, int s) {
  final cell = _h(s, u ~/ 16, v ~/ 9, 40);
  if (cell % 3 == 0) {
    final start = (cell >> 4) % 6;
    final length = 6 + (cell >> 8) % 8;
    final at = u % 16 - start;
    final row = (4 + (cell >> 12) % 3) % 9;
    if (v % 9 == row && at >= 0 && at < length) return waterMid;
    if (v % 9 == row + 1 && at >= 2 && at < length - 2) return waterMid;
  }
  return FloorInk.water2;
}

/// The lighter blue of the water's streaks and its shore (a fifth of the
/// way from its base to its light, `#53aedc`).
const int waterMid = 0x53AEDC;

/// The pebbles of the gravel path, rows of [_pebbleCell] wide: 0 the
/// ground, 1 lit, 2 the pebble's body, 3 its shaded foot. Two shapes: a
/// round one of 3 by 3 and a long one of 4 by 2.
const List<List<String>> _pebbles = <List<String>>[
  <String>['.11.', '1223', '.33.'],
  <String>['112.', '2233'],
];
const int _pebbleCell = 7;

/// A gravel path: a pale taupe ground of rounded pebbles, each lit on its
/// top and shaded at its foot, in about six cells of 7 by 6 in ten,
/// staggered row by row, with a speck here and there. A path, not sand:
/// grey-taupe and pebbled (owner, the second phone review of 2026-12-11:
/// "The path tiles look a bit odd"; it was an AI drawing laid square by
/// square).
int _gravel(int lx, int ly, int s) {
  final row = ly ~/ 6;
  final shift = row.isOdd ? 3 : 0;
  final col = (lx + shift) ~/ _pebbleCell;
  final cx = (lx + shift) % _pebbleCell;
  final cy = ly % 6;
  final h = _h(s, col, row, 41);
  if (h % 10 < 6) {
    final shape = _pebbles[(h >> 4) % _pebbles.length];
    final dx = cx - (h >> 6) % 3;
    final dy = cy - (h >> 8) % 3;
    if (dy >= 0 && dy < shape.length && dx >= 0 && dx < 4) {
      final light = (h >> 10) % 3 == 0 ? FloorInk.grey2 : FloorInk.taupe3;
      switch (shape[dy][dx]) {
        case '1':
          return light == FloorInk.grey2 ? FloorInk.taupe3 : FloorInk.cream;
        case '2':
          return light;
        case '3':
          return FloorInk.taupe1;
      }
    }
  }
  final speck = _h(s, lx, ly, 42) % 1000;
  if (speck < 14) return FloorInk.taupe1;
  if (speck < 24) return FloorInk.taupe3;
  return FloorInk.taupe2;
}

/// What a path floor is painted as in a built place ([pavedPathPlaces]):
/// stone paving, not gravel.
const String pavedPath = 'path_paved';

/// The places whose path floor is paved, not gravel (owner, 2026-12-11, on
/// the second review's pictures, by multiple choice: "Paving in towns"):
/// the built places among those with a path floor (the school's Yard, the
/// Flower Market's Canal Side, Paris's Kiosk Corner, the Cairo Bazaar's Old
/// Gate, the Indian Street's Tea Stall, London's Bus Stop), and their
/// copies in another period. Gravel stays in nature and on the land: the
/// park, the forest, the farm (both), the camp, the music festival's field,
/// the desert oasis, the jungle.
const Set<String> pavedPathPlaces = <String>{
  'school',
  'flowers',
  'paris',
  'cairo',
  'india',
  'london',
};

/// The floor a path area of the place [setting] is painted as: [pavedPath]
/// in a built place ([pavedPathPlaces], or a copy of one), else 'path'.
String pathOf(String? setting) =>
    pavedPathPlaces.contains(setting) ||
        pavedPathPlaces.contains(baseOf(setting ?? ''))
    ? pavedPath
    : 'path';

/// Stone paving for a path in a built place: slabs of 10 by 8 laid in
/// courses, each course half a slab on from the last, a joint of the
/// darker taupe, two greys of stone by slab and a pore here and there
/// (owner, 2026-12-11: "Paving in towns").
int _paving(int lx, int ly, int s) {
  final course = (ly + 4) ~/ 8;
  final ty = (ly + 4) % 8;
  final at = lx + 5 + (course.isOdd ? 5 : 0);
  final tx = at % 10;
  if (ty == 7 || tx == 9) return FloorInk.taupe1;
  if (_h(s, lx, ly, 48) % 1000 < 15) return FloorInk.taupe1;
  if (ty == 0 && tx < 8) return FloorInk.taupe3;
  return _h(s, at ~/ 10, course, 49) % 3 == 0
      ? FloorInk.grey2
      : FloorInk.taupe2;
}

/// A forest floor: the middle leaf green (`#2c7a34`) for its ground, soft
/// patches of moss in the grass's green (blobs from a coarse hash, eased
/// and dithered at their edge, so they have no square corners), and fallen
/// needles, short slanted strokes of brown, in about one cell of 8 in
/// three (owner, the second phone review of 2026-12-11: "the floor on the
/// Evergreens looks weird, it can be improved"; it was a camouflage of
/// blotches). Two steps lighter than first painted (`#215c2f` ground,
/// `#2c7a34` moss), on the owner's ruling of the same evening, so that the
/// dark pines stand out on it.
int _forest(int lx, int ly, int s) {
  final h = _h(s, lx ~/ 8, ly ~/ 8, 43);
  if (h % 3 == 0) {
    final down = (h >> 3).isEven;
    final sx = 1 + (h >> 4) % 4;
    final sy = 1 + (h >> 6) % 4;
    final i = lx % 8 - sx;
    final y = ly % 8;
    if (i >= 0 && i < 3 && y == (down ? sy + i ~/ 2 : sy + 1 - i ~/ 2)) {
      return (h >> 9) % 3 == 0 ? FloorInk.wood2 : FloorInk.pine0;
    }
  }
  // Moss: a smooth field of the hashes at the corners of cells of 7, its
  // edge dithered.
  double at(int i, int j) => unitOf(_h(s, i, j, 44));
  final gx = lx / 7;
  final gy = ly / 7;
  final i = gx.floor();
  final j = gy.floor();
  double ease(double f) => f * f * (3 - 2 * f);
  final fx = ease(gx - i);
  final fy = ease(gy - j);
  final top = at(i, j) + (at(i + 1, j) - at(i, j)) * fx;
  final bottom = at(i, j + 1) + (at(i + 1, j + 1) - at(i, j + 1)) * fx;
  final moss = top + (bottom - top) * fy;
  if (moss > 0.64 || (moss > 0.58 && (lx + ly).isEven)) {
    return _h(s, lx, ly, 45) % 1000 < 30 ? FloorInk.green4 : FloorInk.green3;
  }
  return _h(s, lx, ly, 46) % 1000 < 20 ? FloorInk.green3 : FloorInk.green2;
}

/// The pool-side paving under the foot of a diving board (owner, the
/// second phone review of 2026-12-11: "the jumping ramp makes no sense
/// because it has no ground underneath"; ruled the same evening: its foot
/// square paved, the board over the water): pale slabs of 8 with a grout
/// line, and a coping of the darker taupe along each side that meets the
/// water ([wet]: north, east, south, west).
int pavingPixel(int x, int y, int s, (bool, bool, bool, bool) wet) {
  final (north, east, south, west) = wet;
  if ((north && y < 2) ||
      (south && y > 29) ||
      (west && x < 2) ||
      (east && x > 29)) {
    return (north && y == 0) ||
            (south && y == 31) ||
            (west && x == 0) ||
            (east && x == 31)
        ? FloorInk.taupe0
        : FloorInk.taupe1;
  }
  if (x % 8 == 7 || y % 8 == 7) return FloorInk.taupe2;
  return _h(s, x, y, 47) % 1000 < 20 ? FloorInk.taupe2 : FloorInk.taupe3;
}

/// The squares of grid [gridIndex] of [c] paved for a diving board: for
/// each diving board on water, the end of it farther from the middle of
/// its water (its foot; on a tie, its last square). The board's other
/// squares stay water: it reaches out over the pool.
Set<int> pavedSquares(CaseDef c, int gridIndex) {
  final out = <int>{};
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    if (first.grid != gridIndex) continue;
    if (c.kinds[first.kind].name != 'diving board') continue;
    if (floorOf(c.areas[first.area].name, c.setting) != 'water') continue;
    var rows = 0.0;
    var cols = 0.0;
    var n = 0;
    for (final x in c.cells) {
      if (x.grid == gridIndex && x.area == first.area) {
        rows += x.row;
        cols += x.col;
        n++;
      }
    }
    final mid = (rows / n, cols / n);
    double away(int i) {
      final x = c.cells[i];
      return math.pow(x.row - mid.$1, 2) + math.pow(x.col - mid.$2, 2) * 1.0;
    }

    final ends = <int>[...group]
      ..sort((int a, int b) {
        final x = c.cells[a];
        final y = c.cells[b];
        return x.row != y.row ? x.row - y.row : x.col - y.col;
      });
    final head = ends.first;
    final tail = ends.last;
    out.add(away(head) > away(tail) ? head : tail);
  }
  return out;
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
    final paved = pavedSquares(c, gridIndex);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final points = <int, List<double>>{};
    var any = false;
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      final named = floorOf(c.areas[x.area].name, c.setting);
      if (named == null || !codePaints(named, c.setting)) continue;
      final floor = named == 'path' ? pathOf(c.setting) : named;
      any = true;
      final area = areas[x.area]!;
      // A paved square: its sides that meet the water.
      bool wet(Side side) {
        final n = c.neighbor(x.index, side);
        return n >= 0 &&
            c.cells[n].area == x.area &&
            !paved.contains(n) &&
            !c.isWall(x.index, side);
      }

      final sides = paved.contains(x.index)
          ? (wet(Side.north), wet(Side.east), wet(Side.south), wet(Side.west))
          : null;
      // The most common colour fills the square; the rest go as points.
      final x0 = x.col * gridArt;
      final y0 = x.row * gridArt;
      final counts = <int, int>{};
      final colours = Int32List(gridArt * gridArt);
      for (var y = 0; y < gridArt; y++) {
        for (var k = 0; k < gridArt; k++) {
          final colour = sides != null
              ? pavingPixel(k, y, area.seed, sides)
              : floorPixel(floor, x0 + k, y0 + y, area);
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
/// pixels of the grid (fractional: it moves smoothly), how long it is
/// (fractional: it grows and shrinks) and how strongly it shows (0 to 1).
typedef Wave = ({double x, double y, double length, double alpha});

/// How long one wave lives, the slowest and the quickest, in seconds; it
/// then rests a little and is born again elsewhere.
const double waveLifeShortest = 3.0;
const double waveLifeLongest = 5.0;

/// The share of its cycle a wave is seen: the rest it rests unseen, so the
/// water always has a few waves at different stages.
const double waveShown = 0.8;

/// How far a wave travels in its life, the least and the most, in art
/// pixels: a few (owner, 2026-12-11, on the second review's pictures: "so
/// they go left and right").
const double waveTravelLeast = 3.0;
const double waveTravelMost = 6.0;

/// The waves on the water area [area] at [t] seconds (owner, 2026-12-11,
/// on the pictures of the second phone review: "short waves are okay
/// perhaps but make them appear and dissapear. so they go left and right.
/// when these reach their rightmost point they should dissappear rather
/// than starting to go the other way around left. similar when they go
/// left. they should appear gradually small move and then dissappear"):
/// about two a square, each with a life of its own. It is born small (a
/// pixel long, faint), grows to its full 6 to 8 pixels as it travels 3 to
/// 6 pixels one way (left or right, its own for that life), and shrinks
/// and fades out at the end of its travel; it never turns back. It then
/// rests unseen and is born again in another cell of 16 by 16 of the area,
/// going its own way; the waves' lives are staggered, so the water always
/// shows a few at different stages. A wave also rises and falls half a
/// pixel. Still ([t] null): each at the middle of its first life, at rest.
/// Waves wholly unseen at [t] are left out.
List<Wave> wavesOf(FloorArea area, int squares, double? t) => <Wave>[
  for (var i = 0; i < waveCount(squares); i++)
    if (waveAt(area, squares, i, t) case final Wave w) w,
];

/// How many waves an area of [squares] water squares has: two a square.
int waveCount(int squares) => math.max(1, squares * 2);

/// Wave [i] of [wavesOf] at [t], or null while it rests unseen.
Wave? waveAt(FloorArea area, int squares, int i, double? t) {
  final n = waveCount(squares);
  final across = math.max(1, area.width ~/ 16);
  final down = math.max(1, area.height ~/ 16);
  final cells = across * down;
  final cycle =
      (waveLifeShortest +
          (waveLifeLongest - waveLifeShortest) * unitOf(_h(area.seed, i, 30))) /
      waveShown;
  final double v;
  final int life;
  if (t == null) {
    v = 0.5;
    life = 0;
  } else {
    final shifted = t + unitOf(_h(area.seed, i, 31)) * cycle;
    life = (shifted / cycle).floor();
    final u = shifted / cycle - life;
    if (u >= waveShown) return null;
    v = u / waveShown;
  }
  // Where this life is: the cells dealt out evenly among the waves, each
  // life moving on by a step of its own.
  final h = _h(area.seed, i, life, 32);
  final cell = ((i * cells) ~/ n + life * (1 + h % 3)) % cells;
  final cx = cell % across;
  final cy = cell ~/ across;
  final full = 6.0 + h % 3;
  final travel =
      waveTravelLeast +
      (waveTravelMost - waveTravelLeast) * unitOf(_h(area.seed, i, life, 33));
  final way = (h >> 8).isEven ? 1.0 : -1.0;
  // Its size: from nothing to full and back, smoothly.
  final grow = math.sin(math.pi * v);
  final length = 1 + (full - 1) * grow;
  final middle = cx * 16 + 8 + (unitOf(_h(area.seed, i, life, 34)) - 0.5) * 4;
  final centre = middle + way * travel * (v - 0.5);
  final row = math.min(
    cy * 16 + 3 + _h(area.seed, i, life, 35) % 10,
    area.height - 3,
  );
  final phase = unitOf(_h(area.seed, i, 36)) * 2 * math.pi;
  final rise = 0.5 * math.sin(2 * math.pi * (t ?? 0) / 5 + phase);
  return (
    x: area.left + centre - length / 2,
    y: area.top + row + rise,
    length: length,
    alpha: math.min(1.0, grow * 2),
  );
}

/// The shore of the water: for each water square, its sides that meet
/// something not its water (another area, a wall, the board's edge), as
/// rectangles in art pixels of the grid: the rim one pixel in (lit, still)
/// and a broken second line three pixels in (breathing slowly). Made once
/// per grid.
typedef Shore = ({List<Rect> rim, List<Rect> inner});

/// The water of a grid at [t] (docs/features/BoardLife.md 10 and 11): its
/// shore's rim, lit and still, with a broken line inside it that breathes
/// over 6 s; its waves ([wavesOf]), each an arc (a light crest whose ends
/// dip a pixel, a darker line under its middle) as long and as strong as
/// its life says. On the board's art pixel, each area clipped to its path
/// ([areaPaths]). [origin] is the top left of the grid's squares on the
/// canvas and [p] the size of an art pixel.
void paintWaves(
  Canvas canvas,
  double? t,
  Map<int, (FloorArea, int)> water,
  Map<int, Path> areaPaths,
  Offset origin,
  double p, {
  Shore? shore,
}) {
  if (water.isEmpty) return;
  Rect onBoard(Rect r) => Rect.fromLTWH(
    origin.dx + r.left * p,
    origin.dy + r.top * p,
    r.width * p,
    r.height * p,
  );
  if (shore != null) {
    final rim = Paint()..color = const Color(0xFF000000 | waterMid);
    for (final r in shore.rim) {
      canvas.drawRect(onBoard(r), rim);
    }
    final breath = t == null ? 0.5 : 0.5 + 0.5 * math.sin(2 * math.pi * t / 6);
    final inner = Paint()
      ..color = const Color(0xFF000000 | waterMid)
          .withValues(alpha: 0.35 + 0.5 * breath);
    for (final r in shore.inner) {
      canvas.drawRect(onBoard(r), inner);
    }
  }
  for (final MapEntry(key: area, value: (box, count)) in water.entries) {
    final path = areaPaths[area];
    if (path == null) continue;
    canvas
      ..save()
      ..clipPath(path);
    for (final w in wavesOf(box, count, t)) {
      final left = origin.dx + w.x * p;
      final top = origin.dy + w.y * p;
      final l = w.length;
      final crest = Paint()
        ..color = const Color(0xFF000000 | FloorInk.water3)
            .withValues(alpha: w.alpha);
      if (l < 3) {
        // Newly born or nearly gone: a short crest only.
        canvas.drawRect(Rect.fromLTWH(left, top, l * p, p), crest);
        continue;
      }
      final end = Paint()
        ..color = const Color(0xFF86CDEA).withValues(alpha: w.alpha);
      canvas
        ..drawRect(Rect.fromLTWH(left, top + p, p, p), end)
        ..drawRect(Rect.fromLTWH(left + p, top, (l - 2) * p, p), crest)
        ..drawRect(Rect.fromLTWH(left + (l - 1) * p, top + p, p, p), end);
      if (l >= 5) {
        canvas.drawRect(
          Rect.fromLTWH(left + 2 * p, top + p, (l - 4) * p, p),
          Paint()..color = const Color(0xFF2E7DB0).withValues(alpha: w.alpha),
        );
      }
    }
    canvas.restore();
  }
}

/// The shore of the water squares [wet] of grid [gridIndex] of [c]
/// ([Shore]): a side is shore where the next square is not of the same
/// area or is paved ([paved]), or a wall stands there, or the board ends.
Shore shoreOf(CaseDef c, int gridIndex, Set<int> wet, Set<int> paved) {
  final rim = <Rect>[];
  final inner = <Rect>[];
  for (final i in wet) {
    final x = c.cells[i];
    final left = x.col * gridArt.toDouble();
    final top = x.row * gridArt.toDouble();
    for (final side in Side.values) {
      final n = c.neighbor(i, side);
      final open =
          n >= 0 &&
          c.cells[n].area == x.area &&
          !paved.contains(n) &&
          !c.isWall(i, side);
      if (open) continue;
      // The broken inner line: pieces of 3 to 5 at places of the square's
      // own, about half its side.
      final pieces = <(double, double)>[
        for (var k = 0; k < 4; k++)
          if (mix(i * 4 + side.index, k) % 3 != 0)
            (k * 8 + 1.0 + mix(i, k + 9) % 3, 3.0 + mix(i, k + 17) % 3),
      ];
      switch (side) {
        case Side.north:
          rim.add(Rect.fromLTWH(left, top, 32, 1));
          for (final (a, l) in pieces) {
            inner.add(Rect.fromLTWH(left + a, top + 3, l, 1));
          }
        case Side.south:
          rim.add(Rect.fromLTWH(left, top + 31, 32, 1));
          for (final (a, l) in pieces) {
            inner.add(Rect.fromLTWH(left + a, top + 28, l, 1));
          }
        case Side.west:
          rim.add(Rect.fromLTWH(left, top, 1, 32));
          for (final (a, l) in pieces) {
            inner.add(Rect.fromLTWH(left + 3, top + a, 1, l));
          }
        case Side.east:
          rim.add(Rect.fromLTWH(left + 31, top, 1, 32));
          for (final (a, l) in pieces) {
            inner.add(Rect.fromLTWH(left + 28, top + a, 1, l));
          }
      }
    }
  }
  return (rim: rim, inner: inner);
}
