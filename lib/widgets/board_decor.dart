/// The decor of a board's hills: small flat things lying on the rippled
/// floor of a hills area (no mound under them since 2026-12-13), drawn
/// after the floor and before the objects and the people. They are not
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

/// The areas that get decor, by the area's name in the data, with the
/// ground it is drawn for: small beach things on the beach's Hills (the
/// data's "Dunes"), tracks in the sand on the desert's High Dunes. No lake or pond shore has decor:
/// a shore is no beach (owner, 2026-12-13). The Christmas Sledge Hill (its
/// English name "Slope") has none since 2026-12-13 (owner: its snow mounds
/// could read as the "snow pile" kind); its drafts stay in
/// `sprites/pixellab/decor/hills_snow_*`.
const Map<String, String> decorHillAreas = <String, String>{
  'Dunes': 'beach',
  'High Dunes': 'desert',
};

/// The floor each ground of decor lies on: sand, drawn as the dunes'
/// rippled sand there ([decorFloorDrawing]).
const Map<String, String> decorGroundFloor = <String, String>{
  'beach': 'sand',
  'desert': 'sand',
};

/// What each decor drawing shows, by its ground and size (across, down),
/// one list a variant: the check that no decor looks like a clue kind of
/// its place (owner, 2026-12-13 11:08, input/decor_beachgrass.png: "careful
/// with these objects as sandy areas non-beach related might not get these
/// kind of objects"), and that every thing is flat ([decorFlatThings]).
///
/// No mound under them since 2026-12-13 (owner, input/hills_mounds.png:
/// "remove the pale round mounds under the decor"): the things lie straight
/// on the dunes' rippled floor ([decorFloorDrawing]), cut out of the
/// mound drafts by `tool/pixellab/flat_decor.py`. The beach gets small beach
/// things that are no kind of it (never the beach ball, the towel, the swim
/// ring, a rock, the beach grass); the desert tracks in the sand (never a
/// cactus, a palm, a rock, nor anything of a beach).
/// `test/widgets/decor_hills_test.dart` reads these lists against the kinds
/// of every place with that area.
const Map<String, Map<(int, int), List<List<String>>>> decorShows =
    <String, Map<(int, int), List<List<String>>>>{
      'beach': <(int, int), List<List<String>>>{
        (1, 1): <List<String>>[
          <String>['toy bucket', 'toy spade'],
          <String>['flip-flops'],
          <String>['seashells', 'starfish'],
          <String>['flip-flops', 'seashell'],
          <String>['seashells'],
        ],
        (2, 1): <List<String>>[
          <String>['toy bucket', 'toy spade', 'seashells'],
          <String>['flip-flops', 'starfish', 'seashells'],
        ],
        (1, 2): <List<String>>[
          <String>['toy bucket', 'toy spade', 'seashell'],
          <String>['flip-flops', 'starfish'],
          <String>['seashells'],
        ],
      },
      'desert': <(int, int), List<List<String>>>{
        (1, 1): <List<String>>[
          <String>['lizard tracks'],
          <String>['footprints'],
        ],
        (2, 1): <List<String>>[
          <String>['lizard tracks'],
          <String>['footprints'],
        ],
        (1, 2): <List<String>>[
          <String>['lizard tracks'],
          <String>['footprints'],
        ],
      },
    };

/// The things a decor drawing may show: small flat things a person may
/// stand on, as decor lies on free squares (owner, 2026-12-13: "if the
/// objects are like flip-flops or sand toys, then characters can be on
/// them. If the objects are like driftwood then characters can't be on
/// them"). Never driftwood, a log, a rock, a fence, a tumbleweed, a twig
/// or a sand castle: they would read as something in the way. (The dune
/// kind keeps its driftwood: it is a clue object nobody stands on.)
const Set<String> decorFlatThings = <String>{
  'seashell',
  'seashells',
  'starfish',
  'flip-flops',
  'toy bucket',
  'toy spade',
  'footprints',
  'lizard tracks',
};

/// The floor drawing of the areas with decor, in place of their floor's
/// own: the dunes' rippled sand (owner, 2026-12-13: "give the Hills area
/// (and the desert's dunes) a rippled dune floor"), `floors/dunes`, made
/// by `tool/pixellab/flat_decor.py`. Their floor is still sand for every
/// rule ([decorGroundFloor]); only the drawing differs.
const Map<String, String> decorFloorDrawing = <String, String>{
  'Dunes': 'dunes',
  'High Dunes': 'dunes',
};

/// The drawings there are of each ground and size (across, down):
/// `decor/hills_<ground>_<across>x<down>_<n>`, n from 1 ([decorShows]).
final Map<String, Map<(int, int), int>> decorHillVariants =
    <String, Map<(int, int), int>>{
      for (final MapEntry(key: ground, value: sizes) in decorShows.entries)
        ground: <(int, int), int>{
          for (final MapEntry(key: size, value: drawings) in sizes.entries)
            size: drawings.length,
        },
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
