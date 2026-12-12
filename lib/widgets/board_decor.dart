/// The decor hills of a board: low soft mounds drawn on the floor of a hills
/// area, after the floor and before the objects and the people. They are not
/// objects of the case: no statement names them and nothing the player must
/// read depends on them (owner, 2026-12-12, input/9.jpeg: "Hills: decor hills
/// drawn on the floor (not clue objects) in three sizes, 1 square, 2 across,
/// 2 down, spread over the area by code, a few variants per place; no cactus
/// on a beach"; docs/ArtStyle.md 22).
library;

import 'package:flutter/painting.dart';

import '../engine/model.dart';
import 'art.dart';
import 'board_life.dart' show mix, unitOf;
import 'grid_geometry.dart';

/// The areas that get decor hills, by the area's name in the data, with the
/// ground they are drawn for: sandy dunes with beach grass on the beach's
/// Hills (the data's "Dunes") and the desert's High Dunes, snow mounds on the
/// Christmas Sledge Hill (its English name "Slope").
const Map<String, String> decorHillAreas = <String, String>{
  'Dunes': 'sand',
  'High Dunes': 'sand',
  'Sledge Hill': 'snow',
};

/// The drawings there are of each ground and size (across, down):
/// `decor/hills_<ground>_<across>x<down>_<n>`, n from 1.
const Map<String, Map<(int, int), int>> decorHillVariants =
    <String, Map<(int, int), int>>{
      'sand': <(int, int), int>{(1, 1): 4, (2, 1): 2, (1, 2): 2},
      'snow': <(int, int), int>{(1, 1): 3, (2, 1): 2, (1, 2): 2},
    };

/// The share of a hills area's free squares left bare, so the hills are
/// spread over the area and not a carpet of them.
const double decorBareShare = 0.3;

/// One decor hill: its top-left square, its size in squares and its drawing.
class DecorHill {
  const DecorHill(
    this.row,
    this.col,
    this.across,
    this.down,
    this.ground,
    this.variant,
  );

  final int row;
  final int col;
  final int across;
  final int down;
  final String ground;

  /// From 1.
  final int variant;

  /// The drawing's key under `assets/art/`.
  String get key => 'decor/hills_${ground}_${across}x${down}_$variant';

  /// The squares it covers, as (row, column).
  List<(int, int)> get squares => <(int, int)>[
    for (var r = row; r < row + down; r++)
      for (var k = col; k < col + across; k++) (r, k),
  ];
}

/// A stable hash of [s] (FNV-1a over its code units): the same on every
/// platform and run, unlike `String.hashCode`.
int stableHash(String s) {
  var h = 0x811C9DC5;
  for (final u in s.codeUnits) {
    h = ((h ^ u) * 0x01000193) & 0xFFFFFFFF;
  }
  return h;
}

/// The decor hills of grid [gridIndex] of [c]: on the free squares (no
/// object) of its hills areas ([decorHillAreas]), a few left bare, each hill
/// one square, two across or two down, all inside its area, chosen from the
/// case's id so the same case always shows the same hills.
List<DecorHill> decorHills(CaseDef c, int gridIndex) {
  final out = <DecorHill>[];
  final seed = stableHash(c.id);
  for (var a = 0; a < c.areas.length; a++) {
    final ground = decorHillAreas[c.areas[a].name];
    if (ground == null) continue;
    final variants = decorHillVariants[ground]!;
    final free = <(int, int)>{
      for (final x in c.cells)
        if (x.grid == gridIndex && x.area == a && x.kind < 0) (x.row, x.col),
    };
    final order = free.toList()
      ..sort((p, q) => p.$1 != q.$1 ? p.$1 - q.$1 : p.$2 - q.$2);
    final taken = <(int, int)>{};
    for (final (row, col) in order) {
      if (taken.contains((row, col))) continue;
      final h = mix(mix(seed, a), row * 64 + col);
      if (unitOf(h) < decorBareShare) continue;
      final right = (row, col + 1);
      final below = (row + 1, col);
      bool open((int, int) p) => free.contains(p) && !taken.contains(p);
      final sizes = <(int, int)>[
        if (open(right)) (2, 1),
        if (open(below)) (1, 2),
        (1, 1),
        (1, 1),
      ];
      final size = sizes[mix(h, 7) % sizes.length];
      final variant = 1 + mix(h, 11) % variants[size]!;
      final hill = DecorHill(row, col, size.$1, size.$2, ground, variant);
      taken.addAll(hill.squares);
      out.add(hill);
    }
  }
  return out;
}

/// Paints [hills] on squares of [g] with [art]'s drawings, each drawing laid
/// over its squares (64 art pixels a square, centred there); a drawing not
/// loaded is left out.
void paintDecorHills(
  Canvas canvas,
  List<DecorHill> hills,
  GridGeometry g,
  Art art,
) {
  final paint = Paint()..filterQuality = artFilter;
  for (final hill in hills) {
    final image = art.drawing(hill.key);
    if (image == null) continue;
    final box = g
        .rectOf(hill.row, hill.col)
        .expandToInclude(
          g.rectOf(hill.row + hill.down - 1, hill.col + hill.across - 1),
        );
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      box,
      paint,
    );
  }
}
