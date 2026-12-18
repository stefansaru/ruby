/// The painter of the borders (docs/Borders.md): lays the pieces the
/// planner names (`border_plan.dart`) at the board's art scale, 64 art
/// pixels a square, in the board's order. Asked by `case_grid.dart`'s
/// painter:
///
/// 1. [BorderPainter.paintGround], on the floors: the same-ground shade
///    (Q3) and the soft blends (R1);
/// 2. [BorderPainter.paintGridLines], the grid lines on the floor only
///    (owner, 2026-12-12: "perhaps a thin light line between two thin dark
///    lines");
/// 3. [BorderPainter.byLine], the walls and low edges with the objects: each
///    with the line across the board it goes with, so that a wall at the
///    top of a room is behind the room's objects and the lip at its bottom
///    in front of them (R3 as refined: "draw object over the wall. The wall
///    is behind the object"); the heads come after all of them.
///
/// No black line (docs/Borders.md 1): every piece is drawn in its own
/// colours. On the outline a room has its outer wall, the outdoors nothing
/// (R6 as amended by the owner, 2026-12-13).
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/borders.dart' show AreaClass;
import '../engine/model.dart';
import 'art.dart';
import 'board_ground.dart';
import 'board_life.dart' show mix, stableHash;
import 'border_plan.dart';
import 'grid_geometry.dart';

/// Whether the board draws the borders of docs/Borders.md (true) or the one
/// dark line on every area border of before (false: kept for the tests of
/// the old look, and as a fallback; owner, bravo plan, 2026-12-12).
bool drawnBorders = true;

/// The art pixels of a square the border pieces are drawn at.
const int borderArt = 64;

/// How deep a shore's bank reaches into the water's square on average, in
/// art pixels at [borderArt] a square (`_shoreDepth`); a plank bridge is
/// centred on the water beside it (board_objects.dart, 2026-12-13).
const double shoreMeanDepth = 5.5;

/// A wall's cap, the face rows of a wall piece as drawn and the bottom lip,
/// in art pixels (R2: "a 34 px see-through face, an 18 px bottom lip").
const int capArt = 5;
const int faceArt = 34;
const int lipArt = 18;

/// How tall a wall stands (owner, 2026-12-13, on the mockups of
/// output/scratch/more71/walls_height.png, "A"): a wall between two rooms
/// 30% of a square, centred on the line, 50% opaque, as low as the hedge
/// and the cave's edge he liked in 15.jpeg ("that height for interior walls
/// between rooms"); a wall between a room and the outdoors 45% ("walls
/// between inside and outside a bit taller"). The cap is part of each; the
/// face is the piece's lowest rows.
const int innerWallArt = 19;
const int outerWallArt = 29;

/// How much of a lip (a room's bottom wall) stands above its line: it sits
/// centred on the line between its two rows (owner, 2026-12-13, on walls
/// round 3, the farm: "the wall at row 4 belongs on the line between rows 3
/// and 4, overlapping row 3 a little"). A top wall stands wholly above its
/// line since 2026-12-18 (`BorderPainter._faceTop`; centred on it until
/// then, 10 and 15 art pixels above, docs/History.md).
const int lipAboveArt = 9;

/// The material whose walls across are drawn solid, as the lip at a room's
/// bottom, top walls included: the stations' dressed stone (owner,
/// 2026-12-13, on the train of walls round 3: "I wanted to see a wall like
/// the one on the bottom of row 5, between rows 4 and 5", the separators
/// between a platform and a station room drawn as that wall).
const String solidAcrossMaterial = 'stone';

/// The pale line along the top of a solid wall between two rooms, and down
/// one side of such a wall's cap (see `BorderPainter.betweenRooms`).
const Color roomWallLight = Color(0xFFF6E7C6);

/// How much of the floor behind shows through a wall's face: an outer wall
/// 62% wall (the approved mockup, output/scratch/more63/walls_house.png),
/// an inner wall 50% (walls_height A).
const double faceAlpha = 0.62;
const double innerFaceAlpha = 0.5;

/// A door's opening across a square, in art pixels from its left (or top):
/// as wide as the opening (owner, 2026-12-13, "doors as wide as their
/// openings", mockup doors B: an open door a plain gap, a closed door a
/// full-width door in it).
const int doorFrom = 4;
const int doorTo = 60;

/// A window's opening across a square, and how high its sill stands over
/// the wall's foot (owner, 2026-12-13, windows A: "sill and lower sides, as
/// in 13, but the vertical wall should end where the lateral sides end": in
/// the window the wall is cut away down to the sill, its two sides rising
/// to the wall's top).
const int windowFrom = 20;
const int windowTo = 44;
const int sillArt = 7;

/// The stations' dressed stone, drawn warm (a sandstone) so that its walls
/// read on the platforms' pale asphalt (owner, 2026-12-13, 14.jpeg: "the
/// separator walls between Baggage Room and Platform 1, and Parcels Office
/// and Platform 2 are not visible"; grey on grey until then).
const Color stoneTint = Color(0xFFDCA672);

/// What a window on the board's edge opens on: the daylight beyond the
/// board, where there is no ground to see (owner, 2026-12-13: a room at the
/// edge has its wall there, "its windows and doors drawn on it as on inner
/// outer walls"; through those the ground behind is seen).
const Color daylight = Color(0xD9F6F0E2);

/// The second area on one ground (Q3 b): its floor multiplied by this, a
/// little warmer and darker.
const Color shadeApartColour = Color(0xFFF0E0C2);

/// The grid lines, a light line between two dark ones (Q1), with more
/// contrast since the owner's 14.jpeg (2026-12-13: "the light line a little
/// lighter, the dark lines a little darker"; 25% each until then).
const Color gridDark = Color(0x5C202020);
const Color gridLight = Color(0x66FFFFFF);

/// The closed door of a wall of [material] (`assets/art/borders/door_<kind>`,
/// drawn by tool/pixellab/draw_doors.py): a door kind per place (owner,
/// 2026-12-13: "house panel, shop glass, barn plank, castle arched oak,
/// train sliding, ship hatch...").
String? doorKindOf(String material) => switch (material) {
  'house' => 'panel',
  'brick' => 'shop',
  'stone' => 'oak',
  'log' => 'plank',
  'plank' => 'barn',
  'glass' => 'glass',
  'ship' => 'hatch',
  'cave' => 'cave',
  'castle' => 'castle',
  'car' => 'sliding',
  _ => null,
};

/// A closed door seen from above in a wall down the board: its main colour
/// and its darkest step, by door kind (the drawings' own).
(Color, Color) doorColoursOf(String kind) => switch (kind) {
  'panel' => (const Color(0xFF93602F), const Color(0xFF5C3A1A)),
  'shop' || 'glass' => (const Color(0xFFA8D4E2), const Color(0xFF8E8A80)),
  'oak' => (const Color(0xFF2F5A3C), const Color(0xFF1E3A28)),
  'plank' ||
  'cave' ||
  'castle' => (const Color(0xFF7C5029), const Color(0xFF4E3018)),
  'barn' => (const Color(0xFF8C7A66), const Color(0xFF6A5A4A)),
  'hatch' => (const Color(0xFF98A2A8), const Color(0xFF5E686E)),
  _ => (const Color(0xFFC4C8CC), const Color(0xFF7E848A)),
};

/// A window's frame by wall material: white in plaster, brick, stone and
/// glass; wood in logs, planks, rock and the castle; grey steel on a ship.
Color windowFrameOf(String material) => switch (material) {
  'log' || 'plank' || 'cave' || 'castle' => const Color(0xFF9A6E40),
  'ship' => const Color(0xFFBCC4C8),
  _ => const Color(0xFFF2EEE4),
};

/// The faint pale sheen of a window's glass over what is seen through it
/// ([BorderPainter]'s `_glass`).
const Color glassSheen = Color(0x38E6F4FF);

/// The low edges whose corners are rounded (owner, 2026-12-13, corners C:
/// "larger rounding (about 20 px) where edges meet, one corner drawing per
/// edge kind rotated/mirrored"; `<strip>_round_out` and `_round_in`, made by
/// tool/pixellab/round_corners.py). The see-through ones (fences, railings,
/// ropes, poles, bollards) keep a square corner, where a post reads better
/// than a bent rail.
const Set<String> roundedStrips = <String>{
  'bush_line',
  'snowy_bush_line',
  'hedge',
  'low_stone_wall',
  'brick_yard_wall',
  'kerb',
  'snow_kerb',
  'sett_band',
  'quay_edge',
  'deck_edge',
  'deck_land_edge',
  'platform_edge',
  'gutter',
};

/// The rounded corner's radius, in art pixels (about 20 of 64).
const int roundArt = 20;

/// How long a calm foam line takes to breathe in and out, in seconds
/// (owner, 2026-12-13, water edges A: "a thin foam line that breathes"):
/// four frames of 1, 2, 3 and 2 art pixels.
const double foamBreath = 2.8;

/// The foam's thickness in art pixels at [t] seconds of the board's life;
/// 1 on a still board (motion off, APP-UX-020).
int foamAt(double? t) {
  if (t == null) return 1;
  const frames = <int>[1, 2, 3, 2];
  return frames[((t / (foamBreath / 4)).floor()) % 4];
}

/// How long a shore's curves take to drift one scallop along, in seconds
/// (owner, 2026-12-13: the shore "slightly moving").
const double shoreDrift = 9;

/// Where a rounded corner lies (see [BorderPainter.corners]): the corner
/// point (a grid line crossing, by row and column), the strip, whether it is
/// an inner corner, and the mirror that takes the drawing's orientation to
/// this one.
typedef RoundCorner = ({
  int row,
  int col,
  String strip,
  bool inner,
  int sx,
  int sy,
});

/// The spot to light round a door or window on [side] of [square] (a long
/// press on it, owner 2026-12-13): a band across the line, a third of a
/// square deep, as long as the opening (a door [doorFrom] to [doorTo], a
/// window [windowFrom] to [windowTo]).
Rect openingSpot(Rect square, Side side, {required bool door}) {
  final a = (door ? doorFrom : windowFrom) / borderArt;
  final b = (door ? doorTo : windowTo) / borderArt;
  final w = square.width;
  final h = square.height;
  final depth = square.shortestSide / 3;
  return switch (side) {
    Side.north => Rect.fromLTRB(
      square.left + a * w,
      square.top - depth / 2,
      square.left + b * w,
      square.top + depth / 2,
    ),
    Side.south => Rect.fromLTRB(
      square.left + a * w,
      square.bottom - depth / 2,
      square.left + b * w,
      square.bottom + depth / 2,
    ),
    Side.west => Rect.fromLTRB(
      square.left - depth / 2,
      square.top + a * h,
      square.left + depth / 2,
      square.top + b * h,
    ),
    Side.east => Rect.fromLTRB(
      square.right - depth / 2,
      square.top + a * h,
      square.right + depth / 2,
      square.top + b * h,
    ),
  };
}

/// The painter of the borders of grid [gridIndex] of [c].
class BorderPainter {
  BorderPainter(
    this.c,
    this.gridIndex,
    this.g,
    this.art,
    this.ground, {
    Set<(int, Side)> hidden = const <(int, Side)>{},
    this.page = daylight,
  }) : plan = BorderPlan.of(c, gridIndex, hidden: hidden);

  /// What a window on the board's edge opens on: the page round the board,
  /// its own plain colour (the mode's `ModeLook.ground`; owner, 2026-12-14,
  /// input/20.jpeg: "outside the window on R1C3 the page's white
  /// background, not pink": the half-clear [daylight] let the room's red
  /// carpet through).
  final Color page;

  /// Paints what stands on a square (its objects and critters), seen
  /// through a window of the wall in front of it (owner, 2026-12-14, R26-1:
  /// "the real rendered pixels behind it show"); set by the board before
  /// its walls are drawn. Null: the floor alone.
  void Function(Canvas canvas, int square)? behind;

  /// Set while the walls in front of a head are drawn again to take it out
  /// (docs/Borders.md 12.3): a window's pane is then a hole, nothing drawn
  /// in it (no floor, no copy of the square behind, no glass), so the head
  /// behind shows through; its panes are gathered here, for [glassOver] to
  /// tint the head with (owner, 2026-12-18, easy-068: "the window shows the
  /// floor, where it should show part of her chin and neck").
  List<(Rect, bool)>? cutPanes;

  /// The glass of the panes [cutPanes] gathered, over what is drawn.
  void glassOver(Canvas canvas, List<(Rect, bool)> panes) {
    for (final (r, down) in panes) {
      _paneGlass(canvas, r, down: down);
    }
  }

  /// A window's glass over [r]: recorded while a head is cut ([cutPanes]),
  /// else drawn.
  void _pane(Canvas canvas, Rect r, {bool down = false}) {
    final cut = cutPanes;
    if (cut != null) {
      cut.add((r, down));
    } else {
      _paneGlass(canvas, r, down: down);
    }
  }

  void _paneGlass(Canvas canvas, Rect r, {required bool down}) {
    _glass(canvas, r, down: down);
    if (!down) return;
    // Down the board, the pane a line.
    canvas.drawRect(
      Rect.fromLTRB(
        r.center.dx - p / 2,
        r.top + p,
        r.center.dx + p / 2,
        r.bottom - p,
      ),
      Paint()..color = const Color(0x8899C8E8),
    );
  }

  /// [behind] for square [giver] in the window [opening], at its own place,
  /// not moved ([dy] 0): the pane shows what really reaches into it (owner,
  /// 2026-12-15, by pictures: "Nothing shifted ... should appear directly
  /// behind", output/scratch/more98/unshifted_*.png).
  void _behind(Canvas canvas, Rect opening, int giver, double dy) {
    final paint = behind;
    if (paint == null) return;
    canvas
      ..save()
      ..clipRect(opening)
      ..translate(0, dy);
    paint(canvas, giver);
    canvas.restore();
  }

  final CaseDef c;
  final int gridIndex;
  final GridGeometry g;
  final Art? art;
  final BoardGround ground;
  final BorderPlan plan;

  /// The walls' pieces, as drawn (the room's shade dims them with the room,
  /// APP-UX-037).
  static final Paint _picture = Paint()..filterQuality = artFilter;

  /// The low edges' pieces, as drawn.
  static final Paint _plain = Paint()..filterQuality = artFilter;

  /// The paint of a wall piece of [material] at [alpha]: the stations'
  /// dressed stone drawn warm ([stoneTint]), the rest as drawn.
  static Paint _wallPaint(String material, [double alpha = 1]) {
    final paint = Paint()
      ..filterQuality = artFilter
      ..color = Color.fromRGBO(0, 0, 0, alpha);
    if (material == 'stone') {
      paint.colorFilter = const ColorFilter.mode(stoneTint, BlendMode.modulate);
    }
    return paint;
  }

  /// One art pixel on the board.
  double get p => g.cell / borderArt;

  Rect _rect(int index) {
    final x = c.cells[index];
    return g.rectOf(x.row, x.col);
  }

  ui.Image? _piece(String name) => art?.drawing('borders/$name');

  /// Where the walls stand, over the squares round their lines: the band
  /// of every wall across, from the top of its cap over the line (a face
  /// hangs that far over the square above) to a lip's foot below it, and
  /// of every wall down the board, its cap and a little on each side. The
  /// falling snow and rain are not drawn there, so they fall behind the
  /// walls (owner, 2026-12-14, input/20.jpeg: "falling snow drawn behind
  /// walls and only over outdoor/ice areas (not between Santa and the wall
  /// behind him)"). A little more than the pieces take: a band of open
  /// floor along a wall without a flake reads as its shelter.
  late final Path wallBands = () {
    final out = Path();
    for (final e in plan.edges) {
      if (e.kind != BorderKind.wall || e.onOutline) continue;
      final r = _rect(e.cell);
      if (e.across) {
        final line = e.side == Side.north ? r.top : r.bottom;
        out.addRect(
          Rect.fromLTRB(
            r.left - 5 * p,
            line - (outerWallArt + 1) * p,
            r.right + 5 * p,
            line + (lipArt - lipAboveArt + 1) * p,
          ),
        );
      } else {
        final line = e.side == Side.west ? r.left : r.right;
        out.addRect(
          Rect.fromLTRB(
            line - 6 * p,
            r.top - (capArt + 14) * p,
            line + 6 * p,
            r.bottom,
          ),
        );
      }
    }
    return out;
  }();

  /// [open] less the walls' bands ([wallBands]): where the weather falls.
  Path behindWalls(Path open) =>
      Path.combine(PathOperation.difference, open, wallBands);

  /// [image]'s rows [from] to [to] (all its columns) into [into].
  void _part(
    Canvas canvas,
    ui.Image image,
    Rect into, {
    int from = 0,
    int? to,
    Paint? paint,
  }) {
    final bottom = to ?? image.height;
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(
        0,
        from.toDouble(),
        image.width.toDouble(),
        bottom - from * 1.0,
      ),
      into,
      paint ?? _picture,
    );
  }

  /// Where each door and window was drawn in its wall at the last paint,
  /// in board pixels, when set (null: nothing kept): the tests read it
  /// against [openingRect] (APP-UX-082).
  Map<Opening, Rect>? drawnOpenings;

  /// Keeps where door or window [o] of a wall across was drawn ([drawnOpenings]):
  /// as wide as its opening from [left] (the room's side), [top] to [bottom].
  void _drew(Opening? o, double left, double top, double bottom) {
    final kept = drawnOpenings;
    if (o == null || kept == null) return;
    final (a, b) = o.isDoor
        ? _span(left, doorFrom, doorTo)
        : _span(left, windowFrom, windowTo);
    kept[o] = Rect.fromLTRB(a, top, b, bottom);
  }

  /// Where door or window [o] stands in its wall, in board pixels: as wide
  /// as its opening, as deep as the wall it cuts (a wall across from its cap
  /// to its foot, [acrossSpan]; a wall down the board its cap's width,
  /// [sideRect], along [sideOpening]). What its light covers (owner,
  /// 2026-12-18, build 689: the light of a Cabin's door and window was
  /// "slightly offset lower than the door/window": it lay centred on the
  /// line while the top wall stands above it; APP-UX-082). Null when this
  /// painter does not draw it ([draws]).
  Rect? openingRect(Opening o) {
    for (final e in plan.edges) {
      if (!identical(e.opening, o)) continue;
      if (e.kind != BorderKind.wall) return null;
      if (!e.across) {
        final whole = sideRect(e);
        final span = sideOpening(e);
        if (whole == null || span == null) return null;
        return Rect.fromLTRB(whole.left, span.$1, whole.right, span.$2);
      }
      final span = acrossSpan(e);
      if (span == null) return null;
      final left = _rect(e.owner < 0 ? e.cell : e.owner).left;
      final (a, b) = o.isDoor
          ? _span(left, doorFrom, doorTo)
          : _span(left, windowFrom, windowTo);
      return Rect.fromLTRB(a, span.$1, b, span.$2);
    }
    return null;
  }

  /// Whether the painter draws [o] in its wall: a door or window in a wall
  /// it lays (a room's, on the outline too since 2026-12-13). The rest (on
  /// the outline of the outdoors, on a low edge or a blend, in a car) the
  /// board draws as before.
  bool draws(Opening o) {
    for (final e in plan.edges) {
      if (!identical(e.opening, o)) continue;
      return e.kind == BorderKind.wall;
    }
    return false;
  }

  // ---------------------------------------------------------------------
  // On the floors.

  /// The shade of the second area on one ground and the soft blends, on
  /// the floors and under everything else. [t]: the seconds of the board's
  /// life, for the foam's breath; null on a still board.
  void paintGround(Canvas canvas, {double? t}) {
    if (plan.shaded.isNotEmpty) {
      final tint = Paint()
        ..blendMode = BlendMode.multiply
        ..color = shadeApartColour;
      for (final x in c.cells) {
        if (x.grid == gridIndex && plan.shaded.contains(x.area)) {
          canvas.drawRect(_rect(x.index), tint);
        }
      }
    }
    for (final e in plan.edges) {
      if (e.kind == BorderKind.blend && e.blend != BlendStyle.shore) {
        _blend(canvas, e, t);
      }
    }
    _shores(canvas, t);
  }

  /// How deep a shore's bank reaches into the water at [u] art pixels along
  /// line [line] (across the board when [across]) at [t] seconds: soft
  /// scalloped curves, 3 to 8 art pixels, the same function on the whole
  /// line so that the bank runs on from square to square, drifting a little
  /// (owner, 2026-12-13, input/shore_sawtooth.png: "the water's edge ... is
  /// a sawtooth: make it rounded and slightly moving"; a random walk of
  /// one pixel a step until then).
  double _shoreDepth(bool across, int line, double u, double? t) {
    final seed = stableHash('${c.id}:shore:$across:$line');
    final a = (seed & 0xFF) / 255 * 2 * math.pi;
    final b = (seed >> 8 & 0xFF) / 255 * 2 * math.pi;
    final drift = t == null ? 0.0 : t * 2 * math.pi / shoreDrift;
    return shoreMeanDepth +
        1.6 * math.sin(2 * math.pi * u / 26 + a + drift) +
        0.9 * math.sin(2 * math.pi * u / 41 + b - 0.6 * drift);
  }

  /// The depths of shore [e], one per art pixel along it.
  List<int> shoreDepths(EdgeBorder e, double? t) {
    final x = c.cells[e.cell];
    final line = e.across ? x.row + 1 : x.col + 1;
    final from = (e.across ? x.col : x.row) * borderArt;
    return <int>[
      for (var i = 0; i < borderArt; i++)
        _shoreDepth(e.across, line, from + i + 0.5, t).round(),
    ];
  }

  /// The side of [e]'s owner square that faces the line.
  Side _ownerSide(EdgeBorder e) =>
      e.owner == e.cell ? e.side : Side.values[(e.side.index + 2) % 4];

  /// The shores (R1): on the water, a bank of the land in soft curves and a
  /// line of foam that breathes; where two shores meet in a corner of the
  /// water, the bank turns round it: an outer corner of the water (both
  /// shores in one square) rounded as the low edges' corners ([roundArt]),
  /// an inner one (the land's corner poking into the water) a quarter disc
  /// of bank round the land's corner (owner, 2026-12-13: "round the water
  /// areas' corners properly").
  void _shores(Canvas canvas, double? t) {
    final shores = <(int, Side), (EdgeBorder, List<int>)>{};
    for (final e in plan.edges) {
      if (e.kind == BorderKind.blend && e.blend == BlendStyle.shore) {
        shores[(e.owner, _ownerSide(e))] = (e, shoreDepths(e, t));
      }
    }
    if (shores.isEmpty) return;
    final foam = foamAt(t);
    final land = Path();
    final foamPaths = <(Path, Path)>[];
    final r = roundArt * p;
    // The outer corners of the water first (both shores in one square):
    // where each turns, the straight banks and their foam stop and the
    // rounded bank alone is drawn, so no straight foam or bank pokes into
    // the curve (owner, 2026-12-13, easy-111: "Please check water
    // connections at the corners": the foam broke into stray white pixels
    // where the drifting bank ran past the curve).
    final outer = <(EdgeBorder, EdgeBorder, Offset, Offset, double)>[];
    final boxes = Path();
    for (final MapEntry(key: (cell, side), value: (e, depths))
        in shores.entries) {
      if (side != Side.west && side != Side.east) continue;
      final sq = _rect(cell);
      for (final across in <Side>[Side.north, Side.south]) {
        final other = shores[(cell, across)];
        if (other == null) continue;
        final (e2, depths2) = other;
        final ix = side == Side.west ? 1.0 : -1.0;
        final iy = across == Side.north ? 1.0 : -1.0;
        final corner = Offset(
          side == Side.west ? sq.left : sq.right,
          across == Side.north ? sq.top : sq.bottom,
        );
        // Each bank's depth where the curve leaves it (the curve's box
        // edge), found in two steps from the depths at the corner.
        int at(int from, double away) {
          final i = (away / p).round().clamp(0, borderArt - 1);
          return from == 0 ? i : borderArt - 1 - i;
        }

        final end1 = across == Side.north ? 0 : borderArt - 1;
        final end2 = side == Side.west ? 0 : borderArt - 1;
        var d1 = depths[end1] * p;
        var d2 = depths2[end2] * p;
        for (var step = 0; step < 2; step++) {
          final n1 = depths[at(end1, d2 + r)] * p;
          final n2 = depths2[at(end2, d1 + r)] * p;
          d1 = n1;
          d2 = n2;
        }
        final centre = corner.translate(ix * (d1 + r), iy * (d2 + r));
        outer.add((e, e2, corner, centre, r));
        boxes.addRect(Rect.fromPoints(corner, centre));
      }
    }
    Path outside(Path path) =>
        Path.combine(PathOperation.difference, path, boxes);
    // The straight banks.
    for (final (e, depths) in shores.values) {
      final bank = outside(_band(e, depths));
      _mirrored(canvas, e, bank);
      land.addPath(bank, Offset.zero);
      foamPaths.add((
        outside(_band(e, depths, thick: foam)),
        outside(_band(e, depths, shift: foam, thick: 1)),
      ));
    }
    // The outer corners: the bank rounded.
    for (final (e, e2, corner, centre, r) in outer) {
      final box = Rect.fromPoints(corner, centre);
      final circle = Path()
        ..addOval(Rect.fromCircle(center: centre, radius: r));
      final fillet = Path.combine(
        PathOperation.difference,
        Path()..addRect(box),
        circle,
      );
      // Each half (split on the diagonal) in the ground of the bank it
      // turns from, so no seam runs straight down the corner.
      final half = Path()
        ..moveTo(corner.dx, corner.dy)
        ..lineTo(corner.dx, centre.dy)
        ..lineTo(centre.dx, centre.dy)
        ..close();
      final half2 = Path()
        ..moveTo(corner.dx, corner.dy)
        ..lineTo(centre.dx, corner.dy)
        ..lineTo(centre.dx, centre.dy)
        ..close();
      _mirrored(canvas, e, Path.combine(PathOperation.intersect, fillet, half));
      _mirrored(
        canvas,
        e2,
        Path.combine(PathOperation.intersect, fillet, half2),
      );
      land.addPath(fillet, Offset.zero);
      foamPaths.add(_ring(centre, r - foam * p, r, box, r - (foam + 1) * p));
    }
    // The inner corners.
    for (final MapEntry(key: (cell, side), value: (_, depths))
        in shores.entries) {
      if (side != Side.west && side != Side.east) continue;
      final sq = _rect(cell);
      for (final across in <Side>[Side.north, Side.south]) {
        if (shores[(cell, across)] != null) continue;
        final corner = Offset(
          side == Side.west ? sq.left : sq.right,
          across == Side.north ? sq.top : sq.bottom,
        );
        // The depth of the bank down the board at this corner's end.
        final d1 = depths[across == Side.north ? 0 : borderArt - 1] * p;
        // An inner corner: the square diagonal to the land's corner is
        // water, its two neighbours along the corner have their shores
        // facing the land square at the corner.
        final dx = side == Side.west ? Side.west : Side.east;
        final beside = c.neighbor(cell, across);
        if (beside < 0) continue;
        // [cell] and [across2] are water beside the land square [landSq]
        // (west or east of [cell]), whose corner pokes in at [corner]; the
        // square [beside] (beside [cell] across the corner, diagonal to
        // the land) gets the quarter disc. It must be water.
        final across2 = c.neighbor(beside, dx);
        final landSq = c.neighbor(cell, dx);
        if (across2 < 0 || landSq < 0) continue;
        final opposite = Side.values[(across.index + 2) % 4];
        final third = shores[(across2, opposite)];
        if (third == null) continue;
        if (plan.classes[c.cells[beside].area] != AreaClass.water) continue;
        final (_, depths3) = third;
        final d3 = depths3[side == Side.west ? borderArt - 1 : 0] * p;
        final rad = (d1 + d3) / 2;
        final box = _rect(beside);
        final disc = Path.combine(
          PathOperation.intersect,
          Path()..addOval(Rect.fromCircle(center: corner, radius: rad)),
          Path()..addRect(box),
        );
        _pointMirrored(canvas, corner, landSq, disc);
        land.addPath(disc, Offset.zero);
        foamPaths.add(
          _ring(corner, rad, rad + foam * p, box, rad + (foam + 1) * p),
        );
      }
    }
    // The foam, on the water only: never over a bank.
    canvas
      ..save()
      ..clipPath(
        Path.combine(
          PathOperation.difference,
          Path()..addRect(g.rectOf(0, 0).inflate(1e5)),
          land,
        ),
      );
    for (final (thick, faint) in foamPaths) {
      canvas
        ..drawPath(thick, Paint()..color = const Color(0xD9FFFFFF))
        ..drawPath(faint, Paint()..color = const Color(0x66FFFFFF));
    }
    canvas.restore();
  }

  /// A pane of glass over the window opening [r], the floor beyond seen
  /// through it: a faint pale sheen and a glint from its top left (across
  /// the board, or [down] it), so that a window over a plain floor (the
  /// sea) reads as glass and not as a painted pane (owner, 2026-12-14,
  /// input/cafe_window_lizard.png).
  void _glass(Canvas canvas, Rect r, {bool down = false}) {
    canvas
      ..save()
      ..clipRect(r)
      ..drawRect(r, Paint()..color = glassSheen);
    // Two pale streaks slanting across the pane, the classic glint of
    // glass, one art pixel wide or two.
    final streak = Paint()
      ..color = const Color(0x66FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (down ? 1 : 2) * p;
    final rise = r.height;
    for (final (at, wide) in <(double, double)>[(0.25, 1), (0.55, 0.5)]) {
      final x = r.left + r.width * at;
      streak.strokeWidth = (down ? 1 : 2) * p * wide;
      canvas.drawLine(
        Offset(x, r.bottom),
        Offset(x + rise * 0.6, r.top),
        streak,
      );
    }
    canvas.restore();
  }

  /// The floor of square [giver] mirrored through the point [corner] (the
  /// land diagonal to the square being drawn), into [clip].
  void _pointMirrored(Canvas canvas, Offset corner, int giver, Path clip) {
    canvas
      ..save()
      ..clipPath(clip)
      ..translate(2 * corner.dx, 2 * corner.dy)
      ..scale(-1, -1);
    ground.floorOfSquare(canvas, giver);
    if (plan.shaded.contains(c.cells[giver].area)) {
      canvas.drawPaint(
        Paint()
          ..blendMode = BlendMode.multiply
          ..color = shadeApartColour,
      );
    }
    canvas.restore();
  }

  /// The foam round a corner: the ring between radii [a] and [b] round
  /// [centre], and the faint one out to [c] past it (or in, when [c] is
  /// less than [a]), inside [box].
  (Path, Path) _ring(Offset centre, double a, double b, Rect box, double c) {
    Path ring(double r1, double r2) {
      final lo = math.max(0.0, math.min(r1, r2));
      final hi = math.max(r1, r2);
      return Path.combine(
        PathOperation.intersect,
        Path.combine(
          PathOperation.difference,
          Path()..addOval(Rect.fromCircle(center: centre, radius: hi)),
          Path()..addOval(Rect.fromCircle(center: centre, radius: lo)),
        ),
        Path()..addRect(box),
      );
    }

    return (ring(a, b), c < a ? ring(c, a) : ring(b, c));
  }

  /// The depths of a ragged edge, one per art pixel along it: a random walk
  /// between [least] and [most], from the edge's own seed (the same board
  /// every time).
  List<int> _depths(EdgeBorder e, int least, int most) {
    var seed = stableHash('${c.id}:border:${e.cell}:${e.side.index}');
    int next() => (seed = mix(seed, 0x9E3779B1)) & 0x7FFFFFFF;
    var depth = (least + most) / 2;
    return <int>[
      for (var t = 0; t < borderArt; t++)
        () {
          depth = (depth + (next() % 3) - 1).clamp(least, most).toDouble();
          return depth.round();
        }(),
    ];
  }

  /// How many art pixels a toothed land edge takes to come up to nothing
  /// at an end on the water ([_tapered]).
  static const int taperArt = 12;

  /// [depths] of the toothed edge [e], brought down to nothing over
  /// [taperArt] art pixels at an end where a square of water meets it, so
  /// that the land's edge runs into the shore's curve at the corner
  /// (owner, 2026-12-13, easy-111: "the toothed land edge doesn't meet it";
  /// until then it ended square at the column line beside the water).
  List<int> _tapered(EdgeBorder e, List<int> depths) {
    final x = c.cells[e.cell];
    final grid = c.grids[gridIndex];
    bool wet(int row, int col) {
      for (final (r, k) in <(int, int)>[
        (row - 1, col - 1),
        (row - 1, col),
        (row, col - 1),
        (row, col),
      ]) {
        if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) continue;
        final i = grid.cellAt[r][k];
        if (i >= 0 && plan.classes[c.cells[i].area] == AreaClass.water) {
          return true;
        }
      }
      return false;
    }

    final (startWet, endWet) = e.across
        ? (wet(x.row + 1, x.col), wet(x.row + 1, x.col + 1))
        : (wet(x.row, x.col + 1), wet(x.row + 1, x.col + 1));
    if (!startWet && !endWet) return depths;
    return <int>[
      for (var i = 0; i < depths.length; i++)
        math.min(
          depths[i],
          math.min(
            startWet ? i * 8 ~/ taperArt : 1 << 20,
            endWet ? (depths.length - 1 - i) * 8 ~/ taperArt : 1 << 20,
          ),
        ),
    ];
  }

  /// The line of edge [e] in board pixels: (start, the line's coordinate
  /// across, whether the owner lies past it, i.e. below or to the right).
  (Offset, bool) _line(EdgeBorder e) {
    final r = _rect(e.cell);
    final start = switch (e.side) {
      Side.south => r.bottomLeft,
      Side.east => r.topRight,
      Side.north => r.topLeft,
      Side.west => r.topLeft,
    };
    final ownerPast = e.owner == e.other;
    return (start, ownerPast);
  }

  /// A band of [depths] art pixels along edge [e] on its owner's side,
  /// [shift] art pixels further in, as one path.
  Path _band(EdgeBorder e, List<int> depths, {int shift = 0, int? thick}) {
    final (start, past) = _line(e);
    final path = Path();
    for (var t = 0; t < depths.length; t++) {
      final d = thick ?? depths[t];
      if (d <= 0) continue;
      final from = (thick == null ? shift : depths[t] + shift) * p;
      final along = t * p;
      if (e.across) {
        final y = past ? start.dy + from : start.dy - from - d * p;
        path.addRect(Rect.fromLTWH(start.dx + along, y, p, d * p));
      } else {
        final x = past ? start.dx + from : start.dx - from - d * p;
        path.addRect(Rect.fromLTWH(x, start.dy + along, d * p, p));
      }
    }
    return path;
  }

  /// The giver's floor, mirrored across the line of [e], into [clip].
  void _mirrored(Canvas canvas, EdgeBorder e, Path clip) {
    final (start, _) = _line(e);
    canvas
      ..save()
      ..clipPath(clip);
    if (e.across) {
      canvas
        ..translate(0, 2 * start.dy)
        ..scale(1, -1);
    } else {
      canvas
        ..translate(2 * start.dx, 0)
        ..scale(-1, 1);
    }
    ground.floorOfSquare(canvas, e.giver);
    // In the giver's own shade: an area a shade apart (Q3) spills its
    // shaded floor (owner, 2026-12-13: "the field's grass and the grass at
    // the lake's edge the same shade").
    if (plan.shaded.contains(c.cells[e.giver].area)) {
      canvas.drawPaint(
        Paint()
          ..blendMode = BlendMode.multiply
          ..color = shadeApartColour,
      );
    }
    canvas.restore();
  }

  /// A soft edge (R1, by code from the two floors): a fringe of the
  /// giver's ground over the owner's, a shore's bank and foam on the water,
  /// a snowy bank and its shadow on the ice. The ground spilled over the
  /// line is drawn in its own shade, never darker (owner, 2026-12-13, 13,
  /// 15 and 16: "the field's ground spilling onto the pond's tiles must not
  /// be darker"; until then a 20% shadow lay over a shore's bank). The foam
  /// breathes, 1 to 3 art pixels ([foamAt]; water edges A).
  void _blend(Canvas canvas, EdgeBorder e, double? t) {
    switch (e.blend!) {
      case BlendStyle.fringe:
        // Between two land grounds the toothed edge the shore had until
        // round 5: the upper ground's band, 3 to 8 art pixels deep, a pixel
        // up or down at every step (owner, 2026-12-13, on walls round 3:
        // "the Lawn/Path and Path/Playground edges look weird: use the old
        // sawtooth edge (as the pond had)"; until then a thinner fringe of
        // 1 to 7 pixels with gaps, tufts). The water keeps its soft curves.
        _mirrored(canvas, e, _band(e, _tapered(e, _depths(e, 3, 8))));
      case BlendStyle.shore:
        // Drawn with the others by [_shores].
        break;
      case BlendStyle.bank:
        final depths = _depths(e, 2, 6);
        _mirrored(canvas, e, _band(e, depths));
        canvas
          ..drawPath(
            _band(e, depths, thick: 1),
            Paint()..color = const Color(0x664A78A8),
          )
          ..drawPath(
            _band(e, depths, shift: 1, thick: 1),
            Paint()..color = const Color(0x264A78A8),
          );
    }
  }

  // ---------------------------------------------------------------------
  // The grid lines.

  /// The lines between the squares, on the floor only (owner, 2026-12-12,
  /// on Q1: "grid lines on the floor only, perhaps a thin light line between
  /// two thin dark lines"): drawn before the walls and the objects, which
  /// break them; none on the outline (R6).
  void paintGridLines(Canvas canvas, double dpr) {
    final w = math.max(1 / dpr, p * 0.75);
    final dark = Paint()..color = gridDark;
    final light = Paint()..color = gridLight;
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      final r = g.rectOf(x.row, x.col);
      if (c.neighbor(x.index, Side.east) >= 0) {
        canvas
          ..drawRect(Rect.fromLTWH(r.right - 1.5 * w, r.top, w, r.height), dark)
          ..drawRect(
            Rect.fromLTWH(r.right - 0.5 * w, r.top, w, r.height),
            light,
          )
          ..drawRect(
            Rect.fromLTWH(r.right + 0.5 * w, r.top, w, r.height),
            dark,
          );
      }
      if (c.neighbor(x.index, Side.south) >= 0) {
        canvas
          ..drawRect(
            Rect.fromLTWH(r.left, r.bottom - 1.5 * w, r.width, w),
            dark,
          )
          ..drawRect(
            Rect.fromLTWH(r.left, r.bottom - 0.5 * w, r.width, w),
            light,
          )
          ..drawRect(
            Rect.fromLTWH(r.left, r.bottom + 0.5 * w, r.width, w),
            dark,
          );
      }
    }
  }

  // ---------------------------------------------------------------------
  // The walls and the low edges, with the objects.

  /// Every wall and low edge of the grid with the line across the board it
  /// is drawn with (0 the grid's top edge): a wall across with its own
  /// line; a wall or low edge down the board with the top line of its row,
  /// so under its row's objects (owner, 2026-12-18, "G, everywhere"). On
  /// each line the faces first, the walls and low edges down, then the
  /// fronts: the lips, the low edges across and their rounded corners
  /// (docs/Borders.md 12.2). The board
  /// calls them in the order of their lines, between the objects
  /// (`CaseGrid`'s `wallsAcross`).
  Map<int, List<void Function(Canvas)>> byLine() {
    final faces = <int, List<void Function(Canvas)>>{};
    final sides = <int, List<void Function(Canvas)>>{};
    final fronts = <int, List<void Function(Canvas)>>{};
    void add(
      Map<int, List<void Function(Canvas)>> to,
      int line,
      void Function(Canvas) draw,
    ) => (to[line] ??= <void Function(Canvas)>[]).add(draw);

    for (final e in plan.edges) {
      final x = c.cells[e.cell];
      // A wall across on a square's south side goes with the line below
      // it: after the objects of its row, so a room's bottom wall stands in
      // front of what stands against it, the one on the board's bottom edge
      // too (owner, 2026-12-13, input/zorder_bottom.png: the car and the bed
      // of the bottom row were drawn in front of the wall; from round 5
      // until then the edge's lip went under its row's objects).
      final line = e.side == Side.south ? x.row + 1 : x.row;
      switch (e.kind) {
        case BorderKind.wall:
          switch (e.part!) {
            case WallPart.face:
              add(faces, line, (Canvas canvas) => _face(canvas, e));
            case WallPart.lip:
              // No wall along the board's bottom edge (owner, 2026-12-18,
              // output/scratch/more108, "B, no bottom wall"): the floors
              // run to the edge, the bottom row's objects and heads whole.
              if (!e.onOutline) {
                add(fronts, line, (Canvas canvas) => _lip(canvas, e));
              }
            case WallPart.side:
              // Under every object and critter of its row, an object two
              // rows tall in front of it on both (owner, 2026-12-18, "G,
              // everywhere", output/scratch/more116/side_walls_explained.png;
              // over the objects of its row from 2026-12-15 until then,
              // docs/History.md).
              add(sides, line, (Canvas canvas) => _side(canvas, e));
          }
        case BorderKind.low:
          add(
            e.across ? fronts : sides,
            line,
            (Canvas canvas) => _low(canvas, e),
          );
        case BorderKind.outer ||
            BorderKind.car ||
            BorderKind.blend ||
            BorderKind.shade:
          break;
      }
    }
    for (final k in corners) {
      add(fronts, k.row, (Canvas canvas) => _round(canvas, k));
    }
    final out = <int, List<void Function(Canvas)>>{};
    for (final line in <int>{...faces.keys, ...sides.keys, ...fronts.keys}) {
      out[line] = <void Function(Canvas)>[
        ...?faces[line],
        ...?sides[line],
        ...?fronts[line],
      ];
    }
    return out;
  }

  /// Whether wall [e] across the board stands wholly inside its room: on
  /// the board's edge (no row beyond), and against a train car, whose shell
  /// stays as it is (owner, 2026-12-13, on walls round 3: "keep the car
  /// shells as they are"). Every other lip sits centred on its line
  /// ([lipAboveArt]); a top wall stands above it ([_faceInside]).
  ///
  /// A room's wall on one line keeps one level: where part of it stands
  /// inside (against a car), the rest of that wall on the same line does
  /// too, its doors and windows with it (owner, 2026-12-14, input/18.jpeg:
  /// the Station Cafe's door at R1C1, against the platform, sat lower than
  /// its wall at R1C2 against the Baggage Van; "door and wall at the same
  /// level").
  bool _standsInside(EdgeBorder e) =>
      e.onOutline || _againstCar(e) || _insideLines.contains(_lineOf(e));

  /// Whether top wall [e] hangs inside its room, from its line down: only
  /// against a train car (one level along its line, [_standsInside]).
  /// Every other top wall, the board's top edge too, stands wholly above
  /// its line, its foot on it, so that what stands in the row below it is
  /// in front of it and what stands in the row above is behind it (owner,
  /// 2026-12-18, on output/scratch/more116/top_walls_*.png, "C": "the top
  /// wall on the top row should be at the top row line, and slightly
  /// overflowing above the whole grid"; until then a wall between two rooms
  /// was centred on its line and the board's top wall hung into row 1,
  /// docs/History.md).
  bool _faceInside(EdgeBorder e) => !e.onOutline && _standsInside(e);

  /// Where top wall [e]'s cap starts, in board pixels ([_faceInside]).
  double _faceTop(EdgeBorder e) {
    final room = _rect(e.owner);
    final rows = e.material == solidAcrossMaterial
        ? lipArt
        : !e.inside
        ? innerWallArt
        : outerWallArt;
    return _faceInside(e) ? room.top : room.top - rows * p;
  }

  bool _againstCar(EdgeBorder e) =>
      plan.classes[c.cells[e.giver].area] == AreaClass.car;

  /// The room, the row of its squares and the side of a wall across: one
  /// line of one room's wall.
  (int, int, Side) _lineOf(EdgeBorder e) {
    final owner = c.cells[e.owner];
    final side = e.owner == e.cell
        ? e.side
        : Side.values[(e.side.index + 2) % 4];
    return (owner.area, owner.row, side);
  }

  /// The lines of wall that stand inside their room where they meet a car.
  late final Set<(int, int, Side)> _insideLines = <(int, int, Side)>{
    for (final e in plan.edges)
      if (e.kind == BorderKind.wall &&
          e.across &&
          e.owner >= 0 &&
          !e.onOutline &&
          _againstCar(e))
        _lineOf(e),
  };

  /// A span across a square from [left] (or down it from its top), in board
  /// pixels: (from, to).
  (double, double) _span(double left, int from, int to) =>
      (left + from * p, left + to * p);

  /// A top wall: a cap and a see-through face. Between two rooms it is
  /// centred on the line, 30% of a square, 50% opaque; against the
  /// outdoors it hangs into its room, 45%, 62% opaque, over the floor of the
  /// area behind (R4). An open door is a plain gap, a closed door the
  /// place's door filling it, a window the wall cut away down to its sill
  /// (owner, 2026-12-13, walls_height A, doors B, windows A).
  void _face(Canvas canvas, EdgeBorder e) {
    final material = e.material;
    if (material == null) return;
    if (material == solidAcrossMaterial) {
      final room = _rect(e.owner);
      final top = _faceTop(e);
      _solid(
        canvas,
        e,
        Rect.fromLTRB(room.left, top, room.right, top + lipArt * p),
        line: room.top,
      );
      return;
    }
    final face = _piece('${material}_face');
    if (face == null) return;
    final room = _rect(e.owner);
    final inner = !e.inside;
    final capTop = _faceTop(e);
    // Above its line the wall stands over the square behind it, already
    // drawn: no floor of it is laid under the whole wall (its window still
    // lays the square behind again, unshifted, 12.4).
    final above = !_faceInside(e);
    final bottom = capTop + (inner ? innerWallArt : outerWallArt) * p;
    final faceTop = capTop + capArt * p;
    final rows = (inner ? innerWallArt : outerWallArt) - capArt;
    final band = Rect.fromLTRB(room.left, faceTop, room.right, bottom);
    final o = e.opening;
    final window = o != null && !o.isDoor;
    final (wa, wb) = _span(room.left, windowFrom, windowTo);
    final sillTop = bottom - sillArt * p;
    _drew(o, room.left, capTop, bottom);
    canvas.save();
    if (e.isGap) {
      final (a, b) = _span(room.left, doorFrom, doorTo);
      canvas.clipRect(
        Rect.fromLTRB(a, capTop - p, b, bottom + p),
        clipOp: ui.ClipOp.difference,
      );
    }
    // Cutting a head ([cutPanes]): the window a hole, nothing in it.
    final hole = window && cutPanes != null;
    // Cutting a head, the floor behind is left out: only the see-through
    // face covers the chin, which shows faintly through it as under a wall
    // between two rooms (owner, 2026-12-18, output/scratch/more108, "B,
    // faint chin"; until then the floor took the chin out whole).
    if (!inner && !above && cutPanes == null) {
      // R4: the floor of the area behind under the wall (seen whole through
      // a window's opening). On the outline there is none: the room's own
      // floor shows.
      canvas
        ..save()
        ..clipRect(Rect.fromLTRB(room.left, capTop, room.right, bottom))
        ..translate(0, bottom - room.top);
      ground.floorOfSquare(canvas, e.giver);
      canvas.restore();
    }
    if (window && e.onOutline) {
      canvas.drawRect(
        Rect.fromLTRB(wa, capTop, wb, sillTop),
        Paint()..color = page,
      );
    }
    if (hole && !e.onOutline) {
      _pane(canvas, Rect.fromLTRB(wa, capTop, wb, sillTop));
    } else if (window && !e.onOutline) {
      final opening = Rect.fromLTRB(wa, capTop, wb, sillTop);
      if (inner) {
        // An inner wall lays no floor of the room behind under it (R4):
        // its window does, then what stands there.
        canvas
          ..save()
          ..clipRect(opening)
          ..translate(0, bottom - room.top);
        ground.floorOfSquare(canvas, e.giver);
        canvas.restore();
      }
      _behind(canvas, opening, e.giver, 0);
      _glass(canvas, opening);
    }
    if (window) {
      canvas.clipRect(
        Rect.fromLTRB(wa, capTop - p, wb, sillTop),
        clipOp: ui.ClipOp.difference,
      );
    }
    // The face, see-through: the piece's lowest rows (its foot).
    _part(
      canvas,
      face,
      band,
      from: capArt + faceArt - rows,
      to: capArt + faceArt,
      paint: _wallPaint(material, inner ? innerFaceAlpha : faceAlpha),
    );
    _part(
      canvas,
      face,
      Rect.fromLTRB(room.left, capTop, room.right, faceTop),
      to: capArt,
      paint: _wallPaint(material),
    );
    _capEdges(canvas, room.left, room.right, capTop, faceTop);
    if (o != null && o.isDoor && o.closed) {
      _door(
        canvas,
        material,
        Rect.fromLTRB(room.left, faceTop, room.right, bottom),
        capTop,
      );
    }
    // One wall per boundary, in one material (owner, 2026-12-13: "in
    // side_walls.png the walls are somehow doubled"): between two buildings
    // the lower room's; until then the cap's upper two pixels were drawn in
    // the other building's.
    canvas.restore();
    if (window) _windowFrame(canvas, material, wa, wb, capTop, sillTop);
  }

  /// The cap's two edges a step darker, its top more (owner, 2026-12-13,
  /// 14.jpeg: the walls between the station's rooms and the platforms
  /// were not visible): the wall's line reads on a floor of its own
  /// colour, still in the material's own darker step, never black.
  void _capEdges(
    Canvas canvas,
    double left,
    double right,
    double top,
    double bottom,
  ) {
    canvas
      ..drawRect(
        Rect.fromLTRB(left, top, right, top + p),
        Paint()..color = const Color(0x66000000),
      )
      ..drawRect(
        Rect.fromLTRB(left, bottom - p, right, bottom),
        Paint()..color = const Color(0x40000000),
      );
  }

  /// The closed door of a wall of [material] in the opening of the square
  /// whose wall band is [band]: the place's door, standing on the band's
  /// foot, as wide as the opening, cut where it is taller than the band.
  /// What is left of the wall above it, up to [top] (the wall's cap), is in
  /// the door's colour, not the wall's (owner, 2026-12-14, R26-12).
  void _door(Canvas canvas, String material, Rect band, double top) {
    final kind = doorKindOf(material);
    final leaf = kind == null ? null : _piece('door_$kind');
    final (a, b) = _span(band.left, doorFrom, doorTo);
    if (leaf == null) {
      canvas.drawRect(
        Rect.fromLTRB(a, top, b, band.bottom),
        Paint()..color = const Color(0xFF7A4A22),
      );
      return;
    }
    final rows = math.min(leaf.height, (band.height / p).round());
    final head = band.bottom - rows * p;
    if (head > top) {
      final (main, dark) = doorColoursOf(kind!);
      final edge = Paint()..color = dark;
      canvas
        ..drawRect(Rect.fromLTRB(a, top, b, head), Paint()..color = main)
        ..drawRect(Rect.fromLTRB(a, top, b, top + p), edge)
        ..drawRect(Rect.fromLTRB(a, top, a + p, head), edge)
        ..drawRect(Rect.fromLTRB(b - p, top, b, head), edge);
    }
    _part(
      canvas,
      leaf,
      Rect.fromLTRB(a, band.bottom - rows * p, b, band.bottom),
      from: leaf.height - rows,
      paint: _plain,
    );
  }

  /// A window's frame where its wall is cut away: the two sides from the
  /// sill up to the wall's top ([top]), and the sill, a pixel wider each
  /// side, its underside a step darker.
  void _windowFrame(
    Canvas canvas,
    String material,
    double left,
    double right,
    double top,
    double sillTop,
  ) {
    final frame = Paint()..color = windowFrameOf(material);
    final shade = Paint()..color = const Color(0x40000000);
    canvas
      ..drawRect(Rect.fromLTRB(left, top, left + 2 * p, sillTop), frame)
      ..drawRect(Rect.fromLTRB(right - 2 * p, top, right, sillTop), frame)
      ..drawRect(Rect.fromLTRB(left + p, top, left + 2 * p, sillTop), shade)
      ..drawRect(Rect.fromLTRB(right - 2 * p, top, right - p, sillTop), shade)
      ..drawRect(
        Rect.fromLTRB(left - p, sillTop, right + p, sillTop + 3 * p),
        frame,
      )
      ..drawRect(
        Rect.fromLTRB(left - p, sillTop + 2 * p, right + p, sillTop + 3 * p),
        shade,
      );
  }

  /// A bottom wall (R2): a solid low lip inside the room above the line; an
  /// open door a plain gap, a closed door the place's door filling it, a
  /// window cut down to its sill with the ground beyond seen through it.
  void _lip(Canvas canvas, EdgeBorder e) {
    final room = _rect(e.owner);
    final top = _standsInside(e)
        ? room.bottom - lipArt * p
        : room.bottom - lipAboveArt * p;
    _solid(
      canvas,
      e,
      Rect.fromLTRB(room.left, top, room.right, top + lipArt * p),
      line: room.bottom,
    );
  }

  /// A solid wall across in [into] (a lip, or a station's top wall), on the
  /// line at [line]: an open door a plain gap, a closed door the place's
  /// door filling it, a window cut down to its sill with the room behind
  /// seen through it (a lip: the room's own floor), the ground beyond (a
  /// top wall: the giver's floor, carried over the line) or the daylight.
  void _solid(Canvas canvas, EdgeBorder e, Rect into, {required double line}) {
    final material = e.material;
    if (material == null) return;
    final lip = _piece('${material}_lip');
    if (lip == null) return;
    final o = e.opening;
    final window = o != null && !o.isDoor;
    final closed = o != null && o.isDoor && o.closed;
    final room = _rect(e.owner);
    final (da, db) = _span(room.left, doorFrom, doorTo);
    final (wa, wb) = _span(room.left, windowFrom, windowTo);
    final sillTop = into.bottom - sillArt * p;
    _drew(o, room.left, into.top, into.bottom);
    // The giver lies past the line from the room: below a lip, above a top.
    final giverBelow = line > room.center.dy;
    canvas.save();
    if (e.isGap || closed) {
      canvas.clipRect(
        Rect.fromLTRB(da, into.top - p, db, into.bottom + p),
        clipOp: ui.ClipOp.difference,
      );
    }
    if (window) {
      // Through the window, the ground beyond (below the line); on the
      // board's edge, the daylight over a top wall (the board's bottom edge
      // has no wall since 2026-12-18).
      final opening = Rect.fromLTRB(wa, into.top, wb, sillTop);
      if (e.onOutline) {
        canvas.drawRect(opening, Paint()..color = page);
      } else if (giverBelow) {
        // A room's front wall: through its window the room behind it, its
        // own floor (owner, 2026-12-14, input/18.jpeg: the window between
        // Platform 2 and the Waiting Room showed the platform's snow; "must
        // be the Waiting Room's floor"), as the bottom edge's windows
        // show the room (section 12).
        // Since 2026-12-15 (R26-1) the room as the board drew it, its
        // objects and critters too: the pane is a hole with a tint.
        _pane(canvas, opening);
      } else if (cutPanes != null) {
        // Cutting a head: the hole alone (docs/Borders.md 12.4).
        _pane(canvas, opening);
      } else {
        canvas
          ..save()
          ..clipRect(opening)
          ..translate(0, into.bottom - line);
        ground.floorOfSquare(canvas, e.giver);
        canvas.restore();
        _behind(canvas, opening, e.giver, 0);
        _glass(canvas, opening);
      }
      canvas.clipRect(
        Rect.fromLTRB(wa, into.top - p, wb, sillTop),
        clipOp: ui.ClipOp.difference,
      );
    }
    _part(canvas, lip, into, paint: _wallPaint(material));
    _capEdges(canvas, into.left, into.right, into.top, into.top + capArt * p);
    // Its foot a step darker, inside the wall: a wall standing on the line
    // reads on a floor of its own colour (the stations' warm stone on the
    // rooms' planks); none on the board's edge or on a car's shell. No
    // shadow on the floor beyond (owner, 2026-12-13: "Walls cast NO shadows
    // at all"; two art pixels of it until then, under every face too).
    if (!(giverBelow && _standsInside(e))) {
      canvas.drawRect(
        Rect.fromLTRB(into.left, into.bottom - p, into.right, into.bottom),
        Paint()..color = const Color(0x40000000),
      );
    }
    if (betweenRooms(e)) _roomWallMarks(canvas, into);
    canvas.restore();
    if (closed) _door(canvas, material, into, into.top);
    if (window) _windowFrame(canvas, material, wa, wb, into.top, sillTop);
  }

  /// Whether wall [e] stands between two rooms of a solid material (the
  /// stations' dressed stone), neither of them a car: there the warm stone
  /// lay on a floor of its own colour (the Waiting Room's planks) and the
  /// wall did not read (owner, 2026-12-13 evening, output/scratch/more83/
  /// a_station.png: "the Station Cafe and the Waiting Room have no wall
  /// between them"; the planner had it, the painter drew it, unseen).
  bool betweenRooms(EdgeBorder e) {
    if (e.kind != BorderKind.wall || e.onOutline) return false;
    if (e.material != solidAcrossMaterial) return false;
    final ka = plan.classes[c.cells[e.cell].area];
    final kb = plan.classes[c.cells[e.other].area];
    return ka.isRoom && kb.isRoom && ka != AreaClass.car && kb != AreaClass.car;
  }

  /// The marks that make a solid wall between two rooms read on any floor
  /// (the owner's mockup, a_station.png "Fixed"): a pale line under the
  /// cap's dark top, the wall's lower half a step darker, a dark foot.
  void _roomWallMarks(Canvas canvas, Rect into) {
    final capBottom = into.top + capArt * p;
    canvas
      ..drawRect(
        Rect.fromLTRB(into.left, into.top + p, into.right, into.top + 3 * p),
        Paint()..color = roomWallLight,
      )
      ..drawRect(
        Rect.fromLTRB(into.left, capBottom, into.right, into.bottom),
        Paint()..color = const Color(0x4D000000),
      )
      ..drawRect(
        Rect.fromLTRB(into.left, into.bottom - 2 * p, into.right, into.bottom),
        Paint()..color = const Color(0x8C000000),
      );
  }

  /// Where wall [e] across the board stands, top and bottom, in board
  /// pixels: as [_face] and [_lip] lay it (a top wall's cap to its foot, a
  /// lip, a station's solid wall). Null for anything else.
  (double, double)? acrossSpan(EdgeBorder e) {
    if (e.kind != BorderKind.wall || !e.across || e.material == null) {
      return null;
    }
    final room = _rect(e.owner < 0 ? e.cell : e.owner);
    switch (e.part!) {
      case WallPart.face:
        final top = _faceTop(e);
        final rows = e.material == solidAcrossMaterial
            ? lipArt
            : !e.inside
            ? innerWallArt
            : outerWallArt;
        return (top, top + rows * p);
      case WallPart.lip:
        if (e.onOutline) return null;
        final top = _standsInside(e)
            ? room.bottom - lipArt * p
            : room.bottom - lipAboveArt * p;
        return (top, top + lipArt * p);
      case WallPart.side:
        return null;
    }
  }

  /// The walls across the board meeting at the crossing of grid line [row]
  /// (0 the grid's top edge) and column line [col]: on that line, on the
  /// square left of the crossing or right of it.
  Iterable<EdgeBorder> _acrossAt(int row, int col) =>
      _acrossByCorner[(row, col)] ?? const <EdgeBorder>[];

  late final Map<(int, int), List<EdgeBorder>> _acrossByCorner = () {
    final out = <(int, int), List<EdgeBorder>>{};
    for (final e in plan.edges) {
      if (e.kind != BorderKind.wall || !e.across) continue;
      final x = c.cells[e.cell];
      final line = e.side == Side.south ? x.row + 1 : x.row;
      for (final col in <int>[x.col, x.col + 1]) {
        (out[(line, col)] ??= <EdgeBorder>[]).add(e);
      }
    }
    return out;
  }();

  /// How far wall [e] down the board runs, top and bottom, in board pixels:
  /// its square's height, lengthened at each end to the top (or the foot)
  /// of a wall across meeting it there, so that a corner, an L or a T, is
  /// closed, never clipped (owner, 2026-12-13, on side_walls.png: "the side
  /// wall is lengthened to reach the upper wall"). Pure: the tests read it.
  (double, double) sideSpan(EdgeBorder e) {
    final x = c.cells[e.cell];
    final r = _rect(e.cell);
    final col = e.side == Side.west ? x.col : x.col + 1;
    var top = r.top;
    var bottom = r.bottom;
    for (final a in _acrossAt(x.row, col)) {
      final span = acrossSpan(a);
      if (span != null && span.$1 < top) top = span.$1;
    }
    for (final a in _acrossAt(x.row + 1, col)) {
      final span = acrossSpan(a);
      if (span != null && span.$2 > bottom) bottom = span.$2;
    }
    return (top, bottom);
  }

  /// Whether wall [e] down the board stands inside its room rather than on
  /// its line: on the board's edge (no square beyond, and no frame drawn
  /// there: the wall is the board's edge) and against a train car, whose
  /// shell stays as it is.
  bool _sideInside(EdgeBorder e) =>
      e.onOutline ||
      (e.inside && plan.classes[c.cells[e.giver].area] == AreaClass.car);

  /// A wall down the board: one cap, in one material, centred on the line
  /// (owner, 2026-12-13, on side_walls.png: "the walls are somehow doubled
  /// ... one wall per boundary", a single wall centred on the line between
  /// two areas, never a strip per side: until then a room's cap stood
  /// inside it against the outdoors, and between two buildings it was split
  /// in their two materials); inside its room on the board's edge and
  /// against a car ([_sideInside]). Lengthened to the walls across it meets
  /// ([sideSpan]). An open door a plain gap as wide as the opening, a
  /// closed door the place's door seen from above across it, a window a
  /// low sill with its pane.
  /// Where wall [e] down the board is drawn, whole, in board pixels: its
  /// cap's width on its line ([_sideInside]: inside its room on the board's
  /// edge and against a car), as long as [sideSpan]. Null without its
  /// piece. Pure: the tests read it.
  Rect? sideRect(EdgeBorder e) {
    final material = e.material;
    if (material == null) return null;
    final cap = _piece('${material}_cap');
    if (cap == null) return null;
    final r = _rect(e.cell);
    // The line: the square's east side, or its west on the outline.
    final x = e.side == Side.west ? r.left : r.right;
    final w = cap.width * p;
    final (top, bottom) = sideSpan(e);
    // Inside the room: to the left of the line when the room is west of it.
    final ownerWest = (e.owner == e.cell) == (e.side == Side.east);
    final left = _sideInside(e) ? (ownerWest ? x - w : x) : x - w / 2;
    return Rect.fromLTRB(left, top, left + w, bottom);
  }

  /// Where the opening of wall [e] down the board runs, top and bottom, in
  /// board pixels (null without one): a door [doorFrom] to [doorTo] of its
  /// square, a window [windowFrom] to [windowTo], but always clear of a
  /// wall across meeting it at either end, with as much wall as a door
  /// leaves at a square's end ([doorFrom]) below or above that wall: moved
  /// up or down, as long as it is if it fits, else shortened. Since the top
  /// walls stand above their line (2026-12-18) a top wall covers the lowest
  /// 19 or 29 art pixels of the square above it, where a door ran to its
  /// 60th: the opening cut the wall down the board there, and the wall
  /// across covers only its own side of the line, so the corner was left
  /// open on the other half (owner, 2026-12-18, on output/scratch/more116/
  /// side_walls_explained.png: "could you please check if the walls can be
  /// connected?"; APP-UX-081). Pure: the tests read it.
  (double, double)? sideOpening(EdgeBorder e) {
    final o = e.opening;
    if (o == null) return null;
    final x = c.cells[e.cell];
    final r = _rect(e.cell);
    final col = e.side == Side.west ? x.col : x.col + 1;
    final stub = doorFrom * p;
    var lo = r.top + stub;
    var hi = r.bottom - stub;
    for (final a in _acrossAt(x.row, col)) {
      final span = acrossSpan(a);
      if (span != null && span.$2 + stub > lo) lo = span.$2 + stub;
    }
    for (final a in _acrossAt(x.row + 1, col)) {
      final span = acrossSpan(a);
      if (span != null && span.$1 - stub < hi) hi = span.$1 - stub;
    }
    var (from, to) = o.isDoor
        ? _span(r.top, doorFrom, doorTo)
        : _span(r.top, windowFrom, windowTo);
    if (to - from >= hi - lo) return (lo, hi);
    if (from < lo) (from, to) = (lo, to + lo - from);
    if (to > hi) (from, to) = (from - (to - hi), hi);
    return (from, to);
  }

  void _side(Canvas canvas, EdgeBorder e) {
    final material = e.material;
    if (material == null) return;
    final cap = _piece('${material}_cap');
    if (cap == null) return;
    final whole = sideRect(e)!;
    final (left, top, w, bottom) = (
      whole.left,
      whole.top,
      whole.width,
      whole.bottom,
    );
    final o = e.opening;
    final (from, to) = sideOpening(e) ?? (0.0, 0.0);
    if (o != null) drawnOpenings?[o] = Rect.fromLTRB(left, from, left + w, to);
    canvas.save();
    if (o != null) {
      canvas.clipRect(
        Rect.fromLTRB(left - 2 * p, from, left + w + 2 * p, to),
        clipOp: ui.ClipOp.difference,
      );
    }
    canvas.drawImageRect(
      cap,
      Rect.fromLTWH(0, 0, cap.width.toDouble(), cap.height.toDouble()),
      Rect.fromLTRB(left, top, left + w, bottom),
      _wallPaint(material),
    );
    if (betweenRooms(e)) {
      // As across (betweenRooms): a pale line down its left, dark edges.
      final dark = Paint()..color = const Color(0x8C000000);
      canvas
        ..drawRect(Rect.fromLTRB(left, top, left + p, bottom), dark)
        ..drawRect(Rect.fromLTRB(left + w - p, top, left + w, bottom), dark)
        ..drawRect(
          Rect.fromLTRB(left + p, top, left + 2 * p, bottom),
          Paint()..color = roomWallLight,
        );
    }
    canvas.restore();
    if (o == null) return;
    if (!o.isDoor) {
      // Glass in the opening, the floor seen through it (owner,
      // 2026-12-14, input/cafe_window_lizard.png: "Cafe's bottom left
      // window is not see through"; a solid sill in the frame's colour
      // until then), its two ends shaded, the pane a line.
      _pane(canvas, Rect.fromLTRB(left, from, left + w, to), down: true);
      canvas
        ..drawRect(
          Rect.fromLTRB(left, from, left + w, from + p),
          Paint()..color = const Color(0x66000000),
        )
        ..drawRect(
          Rect.fromLTRB(left, to - p, left + w, to),
          Paint()..color = const Color(0x66000000),
        );
    } else if (o.closed) {
      _doorDown(canvas, material, Rect.fromLTRB(left, from, left + w, to));
    }
  }

  /// A closed door in a wall down the board, seen from above in [into]:
  /// the place's door in its colour, its ends and the meeting of its two
  /// leaves in its darkest step.
  void _doorDown(Canvas canvas, String material, Rect into) {
    final (main, dark) = doorColoursOf(doorKindOf(material) ?? '');
    final edge = Paint()..color = dark;
    canvas
      ..drawRect(into, Paint()..color = main)
      ..drawRect(
        Rect.fromLTRB(into.left, into.top, into.right, into.top + p),
        edge,
      )
      ..drawRect(
        Rect.fromLTRB(into.left, into.bottom - p, into.right, into.bottom),
        edge,
      )
      ..drawRect(
        Rect.fromLTRB(
          into.left,
          into.center.dy - p / 2,
          into.right,
          into.center.dy + p / 2,
        ),
        edge,
      )
      ..drawRect(
        Rect.fromLTRB(into.left, into.top, into.left + p, into.bottom),
        edge,
      )
      ..drawRect(
        Rect.fromLTRB(into.right - p, into.top, into.right, into.bottom),
        edge,
      );
  }

  /// The rounded corners of the low edges (owner, 2026-12-13, corners C):
  /// at every crossing of grid lines where exactly one low edge across the
  /// board and one down it meet, of one strip of [roundedStrips]. Outer
  /// when both stand in one square (its corner), inner when they stand in
  /// two squares round a third of another area (the square both edges
  /// border). Pure: the tests read it.
  List<RoundCorner> get corners => _rounding.$1;

  late final (
    List<RoundCorner>,
    Map<EdgeBorder, List<(bool, int)>>,
    Map<(int, int), (EdgeBorder, EdgeBorder)>,
  )
  _rounding = () {
    final at = <(int, int), List<EdgeBorder>>{};
    for (final e in plan.edges) {
      if (e.kind != BorderKind.low || !roundedStrips.contains(e.strip)) {
        continue;
      }
      final x = c.cells[e.cell];
      final ends = e.across
          ? <(int, int)>[(x.row + 1, x.col), (x.row + 1, x.col + 1)]
          : <(int, int)>[(x.row, x.col + 1), (x.row + 1, x.col + 1)];
      for (final v in ends) {
        (at[v] ??= <EdgeBorder>[]).add(e);
      }
    }
    final out = <RoundCorner>[];
    final cuts = <EdgeBorder, List<(bool, int)>>{};
    final legs = <(int, int), (EdgeBorder, EdgeBorder)>{};
    for (final MapEntry(key: (row, col), value: list) in at.entries) {
      if (list.length != 2) continue;
      final h = list.firstWhere((e) => e.across, orElse: () => list.first);
      final v = list.firstWhere((e) => !e.across, orElse: () => list.first);
      if (!h.across || v.across || h.strip != v.strip) continue;
      // The side of the corner point a square lies on: -1 above or left.
      (int, int) quarter(int square) {
        final y = c.cells[square];
        return (y.col < col ? -1 : 1, y.row < row ? -1 : 1);
      }

      final strip = h.strip!;
      final colPiece = _piece('${strip}_col');
      final rowPiece = _piece('${strip}_row');
      final tc = colPiece?.width ?? 16;
      final tr = rowPiece?.height ?? 16;
      legs[(row, col)] = (h, v);
      if (h.owner == v.owner) {
        final (qx, qy) = quarter(h.owner);
        out.add((
          row: row,
          col: col,
          strip: strip,
          inner: false,
          sx: -qx,
          sy: -qy,
        ));
        (cuts[h] ??= <(bool, int)>[]).add((
          col == c.cells[h.cell].col,
          roundArt,
        ));
        (cuts[v] ??= <(bool, int)>[]).add((
          row == c.cells[v.cell].row,
          roundArt,
        ));
      } else if (h.giver == v.giver) {
        final (nx, ny) = quarter(h.giver);
        out.add((
          row: row,
          col: col,
          strip: strip,
          inner: true,
          sx: nx,
          sy: ny,
        ));
        (cuts[h] ??= <(bool, int)>[]).add((
          col == c.cells[h.cell].col,
          roundArt - tc,
        ));
        (cuts[v] ??= <(bool, int)>[]).add((
          row == c.cells[v.cell].row,
          roundArt - tr,
        ));
      }
    }
    return (out, cuts, legs);
  }();

  /// Where the rounded corners cut a low edge's straight strip: (at its
  /// start, the left or top end; how many art pixels).
  Map<EdgeBorder, List<(bool, int)>> get _cuts => _rounding.$2;

  /// The rounded corner [k], its drawing mirrored to its orientation.
  void _round(Canvas canvas, RoundCorner k) {
    final piece = _piece('${k.strip}_round_${k.inner ? 'in' : 'out'}');
    if (piece == null) return;
    final grid = c.grids[gridIndex];
    final at = k.row < grid.rows
        ? (k.col < grid.cols
              ? g.rectOf(k.row, k.col).topLeft
              : g.rectOf(k.row, k.col - 1).topRight)
        : (k.col < grid.cols
              ? g.rectOf(k.row - 1, k.col).bottomLeft
              : g.rectOf(k.row - 1, k.col - 1).bottomRight);
    final r = roundArt * p;
    final Rect box;
    if (k.inner) {
      final tc = (_piece('${k.strip}_col')?.width ?? 16) * p;
      final tr = (_piece('${k.strip}_row')?.height ?? 16) * p;
      box = Rect.fromLTWH(-tc, -tr, r, r);
    } else {
      box = Rect.fromLTWH(-r, -r, r, r);
      // Outside the curve, the owner's corner is the other side's ground:
      // each half (split on the diagonal) the floor across the leg it turns
      // from, mirrored over that leg's line, so the rounded edge is the
      // border and no corner of the owner's floor pokes out past it (owner,
      // 2026-12-13, cat-easy-019: "every low edge follows its boundary").
      final legs = _rounding.$3[(k.row, k.col)];
      if (legs != null) {
        final (h, v) = legs;
        final sx = k.sx.toDouble();
        final sy = k.sy.toDouble();
        // The box in board coordinates: from the corner point back into the
        // owner's square.
        final far = at.translate(-sx * r, -sy * r);
        final square = Rect.fromPoints(at, far);
        final sliver = Path.combine(
          PathOperation.difference,
          Path()..addRect(square),
          Path()..addOval(Rect.fromCircle(center: far, radius: r)),
        );
        // The half beside the leg across the board (h): nearer its line.
        final nearH = Path()
          ..moveTo(at.dx, at.dy)
          ..lineTo(far.dx, at.dy)
          ..lineTo(far.dx, far.dy)
          ..close();
        final nearV = Path()
          ..moveTo(at.dx, at.dy)
          ..lineTo(at.dx, far.dy)
          ..lineTo(far.dx, far.dy)
          ..close();
        _mirrored(
          canvas,
          h,
          Path.combine(PathOperation.intersect, sliver, nearH),
        );
        _mirrored(
          canvas,
          v,
          Path.combine(PathOperation.intersect, sliver, nearV),
        );
      }
    }
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(k.sx.toDouble(), k.sy.toDouble());
    _part(canvas, piece, box, paint: _plain);
    canvas.restore();
  }

  /// A low edge (docs/Borders.md 5.2, at most 16 px tall): its strip along
  /// the edge on its owner's side, standing on the line, cut where a
  /// rounded corner takes its end.
  void _low(Canvas canvas, EdgeBorder e) {
    final strip = e.strip;
    if (strip == null) return;
    final r = _rect(e.cell);
    canvas.save();
    for (final (start, art) in _cuts[e] ?? const <(bool, int)>[]) {
      final len = art * p;
      final Rect cut;
      if (e.across) {
        cut = start
            ? Rect.fromLTRB(
                r.left - p,
                r.top - g.cell,
                r.left + len,
                r.bottom + g.cell,
              )
            : Rect.fromLTRB(
                r.right - len,
                r.top - g.cell,
                r.right + p,
                r.bottom + g.cell,
              );
      } else {
        cut = start
            ? Rect.fromLTRB(
                r.left - g.cell,
                r.top - p,
                r.right + g.cell,
                r.top + len,
              )
            : Rect.fromLTRB(
                r.left - g.cell,
                r.bottom - len,
                r.right + g.cell,
                r.bottom + p,
              );
      }
      canvas.clipRect(cut, clipOp: ui.ClipOp.difference);
    }
    // The strip's line side (the bottom of a row piece, the right of a
    // column piece) faces the line whichever side owns it: an owner below
    // or to the right draws it mirrored, as its rounded corners are, so a
    // strip and its corner join edge to edge (owner, 2026-12-13, cat-easy-
    // 019: the pier's edge "curls into the squares" where it steps; until
    // then such a strip faced away from the line and met its mirrored
    // corner back to front).
    final mirrored = e.owner != e.cell;
    if (e.across) {
      final piece = _piece('${strip}_row');
      if (piece != null) {
        final h = piece.height * p;
        final y = r.bottom;
        final top = mirrored ? y : y - h;
        if (mirrored) {
          canvas
            ..translate(0, 2 * top + h)
            ..scale(1, -1);
        }
        _part(
          canvas,
          piece,
          Rect.fromLTRB(r.left, top, r.right, top + h),
          paint: _plain,
        );
      }
    } else {
      final piece = _piece('${strip}_col');
      if (piece != null) {
        final w = piece.width * p;
        final x = r.right;
        final left = mirrored ? x : x - w;
        if (mirrored) {
          canvas
            ..translate(2 * left + w, 0)
            ..scale(-1, 1);
        }
        canvas.drawImageRect(
          piece,
          Rect.fromLTWH(0, 0, piece.width.toDouble(), piece.height.toDouble()),
          Rect.fromLTRB(left, r.top, left + w, r.bottom),
          _plain,
        );
      }
    }
    canvas.restore();
  }
}
