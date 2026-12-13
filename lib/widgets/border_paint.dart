/// The painter of the borders (docs/Borders.md): lays the pieces the
/// planner names (`border_plan.dart`) at the board's art scale, 64 art
/// pixels a square, in the board's order. Asked by `case_grid.dart`'s
/// painter:
///
/// 1. [BorderPainter.paintGround], on the floors: the same-ground shade
///    (Q3), the soft blends (R1) and the sunlight of the windows (Q2 b);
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
/// colours. Nothing on the outline (R6).
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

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
/// between inside and outside a bit taller"), hanging into its room. The
/// cap is part of each; the face is the piece's lowest rows.
const int innerWallArt = 19;
const int innerAboveArt = 10;
const int outerWallArt = 29;

/// How much of the floor behind shows through a wall's face: an outer wall
/// 62% wall (the approved mockup, output/scratch/more63/walls_house.png),
/// an inner wall 50% (walls_height A).
const double faceAlpha = 0.62;
const double innerFaceAlpha = 0.5;

/// The shadow at the foot of a wall's face, on the floor of its room, two
/// art pixels: where the wall meets the floor, so that the wall reads
/// without a dark line round it.
const Color footShadow = Color(0x2E000000);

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

/// The sunlight a window casts on the floor inside (Q2 b): warm, light.
const Color sunlight = Color(0x73FFF0BE);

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
  }) : plan = BorderPlan.of(c, gridIndex, hidden: hidden);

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

  /// Whether the painter draws [o] in its wall: a door or window in a wall
  /// it lays. The rest (on the outline, on a low edge or a blend, in a
  /// car) the board draws as before; a window on the outline is the
  /// sunlight only (R6).
  bool draws(Opening o) {
    for (final e in plan.edges) {
      if (!identical(e.opening, o)) continue;
      if (e.kind == BorderKind.wall) return true;
      if (e.kind == BorderKind.outer && !o.isDoor) return true;
      return false;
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
      if (e.kind == BorderKind.blend) _blend(canvas, e, t);
    }
  }

  /// The sunlight of the windows on the floor of their rooms (Q2 b), over
  /// the rooms' shade (APP-UX-037) so that it reads as light, under the
  /// heads.
  void paintLight(Canvas canvas) {
    for (final e in plan.edges) {
      final o = e.opening;
      if (o != null && !o.isDoor) _sun(canvas, e);
    }
  }

  /// The depths of a ragged edge, one per art pixel along it: a random walk
  /// between [least] and [most], from the edge's own seed (the same board
  /// every time).
  List<int> _depths(EdgeBorder e, int least, int most, {bool gaps = false}) {
    var seed = stableHash('${c.id}:border:${e.cell}:${e.side.index}');
    int next() => (seed = mix(seed, 0x9E3779B1)) & 0x7FFFFFFF;
    var depth = (least + most) / 2;
    return <int>[
      for (var t = 0; t < borderArt; t++)
        () {
          depth = (depth + (next() % 3) - 1).clamp(least, most).toDouble();
          if (gaps && next() % 4 == 0) return next() % 3;
          return depth.round();
        }(),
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
        _mirrored(canvas, e, _band(e, _depths(e, 1, 7, gaps: true)));
      case BlendStyle.shore:
        final depths = _depths(e, 3, 8);
        final bank = _band(e, depths);
        _mirrored(canvas, e, bank);
        final foam = foamAt(t);
        canvas
          ..drawPath(
            _band(e, depths, thick: foam),
            Paint()..color = const Color(0xD9FFFFFF),
          )
          ..drawPath(
            _band(e, depths, shift: foam, thick: 1),
            Paint()..color = const Color(0x66FFFFFF),
          );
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

  /// The sunlight a window of edge [e] casts on the floor of its room (Q2
  /// b): below a top wall's face, above a bottom lip, beside a side wall,
  /// or inside the square on the outline. None between two rooms.
  void _sun(Canvas canvas, EdgeBorder e) {
    final int room;
    final Side towards;
    if (e.kind == BorderKind.outer) {
      room = e.cell;
      towards = e.side;
    } else if (e.kind == BorderKind.wall && e.inside) {
      room = e.owner;
      towards = e.owner == e.cell
          ? e.side
          : Side.values[(e.side.index + 2) % 4];
    } else {
      return;
    }
    final r = _rect(room);
    final w = 26 * p;
    final h = 24 * p;
    final lean = 8 * p;
    final Path patch;
    switch (towards) {
      case Side.north || Side.south:
        final top = towards == Side.north
            ? r.top + (e.kind == BorderKind.outer ? 0 : outerWallArt * p)
            : r.bottom - (e.kind == BorderKind.outer ? 0 : lipArt * p) - h;
        final left = r.center.dx - w / 2;
        patch = Path()
          ..moveTo(left, top)
          ..lineTo(left + w, top)
          ..lineTo(left + w + lean, top + h)
          ..lineTo(left + lean, top + h)
          ..close();
      case Side.west || Side.east:
        final side = towards == Side.west ? r.left : r.right - h;
        final top = r.center.dy - w / 2;
        patch = Path()
          ..moveTo(side, top)
          ..lineTo(side + h, top + lean)
          ..lineTo(side + h, top + w + lean)
          ..lineTo(side, top + w)
          ..close();
    }
    canvas
      ..save()
      ..clipRect(r)
      ..drawPath(patch, Paint()..color = sunlight)
      ..restore();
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
  /// line; one down the board, and a low edge down it, with the top line of
  /// its row. On each line the faces first, then the caps down the board,
  /// then the lips, the low edges and their rounded corners. The board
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
      final line = e.across ? x.row + 1 : x.row;
      switch (e.kind) {
        case BorderKind.wall:
          switch (e.part!) {
            case WallPart.face:
              add(faces, line, (Canvas canvas) => _face(canvas, e));
            case WallPart.lip:
              add(fronts, line, (Canvas canvas) => _lip(canvas, e));
            case WallPart.side:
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
    final face = _piece('${material}_face');
    if (face == null) return;
    final room = _rect(e.owner);
    final inner = !e.inside;
    final capTop = inner ? room.top - innerAboveArt * p : room.top;
    final bottom = capTop + (inner ? innerWallArt : outerWallArt) * p;
    final faceTop = capTop + capArt * p;
    final rows = (inner ? innerWallArt : outerWallArt) - capArt;
    final band = Rect.fromLTRB(room.left, faceTop, room.right, bottom);
    final o = e.opening;
    final window = o != null && !o.isDoor;
    final (wa, wb) = _span(room.left, windowFrom, windowTo);
    final sillTop = bottom - sillArt * p;
    canvas.save();
    if (e.isGap) {
      final (a, b) = _span(room.left, doorFrom, doorTo);
      canvas.clipRect(
        Rect.fromLTRB(a, capTop - p, b, bottom + p),
        clipOp: ui.ClipOp.difference,
      );
    }
    if (!inner) {
      // R4: the floor of the area behind under the wall (seen whole through
      // a window's opening).
      canvas
        ..save()
        ..clipRect(Rect.fromLTRB(room.left, capTop, room.right, bottom))
        ..translate(0, bottom - room.top);
      ground.floorOfSquare(canvas, e.giver);
      canvas.restore();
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
    canvas
      ..drawRect(
        Rect.fromLTWH(room.left, bottom, room.width, p),
        Paint()..color = footShadow,
      )
      ..drawRect(
        Rect.fromLTWH(room.left, bottom + p, room.width, p),
        Paint()..color = footShadow.withValues(alpha: 0.09),
      );
    if (o != null && o.isDoor && o.closed) {
      _door(
        canvas,
        material,
        Rect.fromLTRB(room.left, faceTop, room.right, bottom),
      );
    }
    _part(
      canvas,
      face,
      Rect.fromLTRB(room.left, capTop, room.right, faceTop),
      to: capArt,
      paint: _wallPaint(material),
    );
    _capEdges(canvas, room.left, room.right, capTop, faceTop);
    // A party wall: the half of the cap above the line in the other
    // building's material.
    final other = e.material2 == null ? null : _piece('${e.material2}_face');
    if (other != null && inner) {
      _part(
        canvas,
        other,
        Rect.fromLTRB(room.left, capTop, room.right, capTop + 2 * p),
        to: 2,
        paint: _wallPaint(e.material2!),
      );
    }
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
  void _door(Canvas canvas, String material, Rect band) {
    final kind = doorKindOf(material);
    final leaf = kind == null ? null : _piece('door_$kind');
    final (a, b) = _span(band.left, doorFrom, doorTo);
    if (leaf == null) {
      canvas.drawRect(
        Rect.fromLTRB(a, band.top, b, band.bottom),
        Paint()..color = const Color(0xFF7A4A22),
      );
      return;
    }
    final rows = math.min(leaf.height, (band.height / p).round());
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
    final material = e.material;
    if (material == null) return;
    final lip = _piece('${material}_lip');
    if (lip == null) return;
    final o = e.opening;
    final window = o != null && !o.isDoor;
    final closed = o != null && o.isDoor && o.closed;
    final room = _rect(e.owner);
    final into = Rect.fromLTRB(
      room.left,
      room.bottom - lipArt * p,
      room.right,
      room.bottom,
    );
    final (da, db) = _span(room.left, doorFrom, doorTo);
    final (wa, wb) = _span(room.left, windowFrom, windowTo);
    final sillTop = room.bottom - sillArt * p;
    canvas.save();
    if (e.isGap || closed) {
      canvas.clipRect(
        Rect.fromLTRB(da, into.top - p, db, into.bottom + p),
        clipOp: ui.ClipOp.difference,
      );
    }
    if (window) {
      // Through the window, the ground beyond (below the line).
      canvas
        ..save()
        ..clipRect(Rect.fromLTRB(wa, into.top, wb, sillTop))
        ..translate(0, -lipArt * p);
      ground.floorOfSquare(canvas, e.giver);
      canvas
        ..restore()
        ..clipRect(
          Rect.fromLTRB(wa, into.top - p, wb, sillTop),
          clipOp: ui.ClipOp.difference,
        );
    }
    _part(canvas, lip, into, paint: _wallPaint(material));
    _capEdges(canvas, into.left, into.right, into.top, into.top + capArt * p);
    canvas.restore();
    if (closed) _door(canvas, material, into);
    if (window) _windowFrame(canvas, material, wa, wb, into.top, sillTop);
  }

  /// A wall down the board: its cap, inside the room against anything but
  /// a room, on the line between two rooms (split in the two materials
  /// between two buildings). An open door a plain gap as wide as the
  /// opening, a closed door the place's door seen from above across it, a
  /// window a low sill with its pane.
  void _side(Canvas canvas, EdgeBorder e) {
    final material = e.material;
    if (material == null) return;
    final cap = _piece('${material}_cap');
    if (cap == null) return;
    final r = _rect(e.cell);
    final x = r.right;
    final w = cap.width * p;
    final top = r.top;
    final bottom = r.bottom;
    final o = e.opening;
    final (da, db) = _span(top, doorFrom, doorTo);
    final (wa, wb) = _span(top, windowFrom, windowTo);
    canvas.save();
    if (o != null) {
      final (from, to) = o.isDoor ? (da, db) : (wa, wb);
      canvas.clipRect(
        Rect.fromLTRB(x - w - 2 * p, from, x + w + 2 * p, to),
        clipOp: ui.ClipOp.difference,
      );
    }
    if (e.inside) {
      final left = e.owner == e.cell ? x - w : x;
      canvas.drawImageRect(
        cap,
        Rect.fromLTWH(0, 0, cap.width.toDouble(), cap.height.toDouble()),
        Rect.fromLTRB(left, top, left + w, bottom),
        _wallPaint(material),
      );
    } else {
      final second = e.material2 == null ? null : _piece('${e.material2}_cap');
      if (second == null) {
        canvas.drawImageRect(
          cap,
          Rect.fromLTWH(0, 0, cap.width.toDouble(), cap.height.toDouble()),
          Rect.fromLTRB(x - w / 2, top, x + w / 2, bottom),
          _wallPaint(material),
        );
      } else {
        // Each half in its own building's material (4 + 4 px), each with
        // its darkest edge towards its own room.
        final half = cap.width / 2;
        final half2 = second.width / 2;
        canvas
          ..drawImageRect(
            cap,
            Rect.fromLTWH(0, 0, half, cap.height.toDouble()),
            Rect.fromLTRB(x - half * p, top, x, bottom),
            _wallPaint(material),
          )
          ..drawImageRect(
            second,
            Rect.fromLTWH(half2, 0, half2, second.height.toDouble()),
            Rect.fromLTRB(x, top, x + half2 * p, bottom),
            _wallPaint(e.material2!),
          );
      }
    }
    canvas.restore();
    if (o == null) return;
    final left = e.inside ? (e.owner == e.cell ? x - w : x) : x - w / 2;
    if (!o.isDoor) {
      // A low sill in the opening, its two ends shaded, the pane a line.
      canvas
        ..drawRect(
          Rect.fromLTRB(left, wa, left + w, wb),
          Paint()..color = windowFrameOf(material),
        )
        ..drawRect(
          Rect.fromLTRB(left, wa, left + w, wa + p),
          Paint()..color = const Color(0x66000000),
        )
        ..drawRect(
          Rect.fromLTRB(left, wb - p, left + w, wb),
          Paint()..color = const Color(0x66000000),
        )
        ..drawRect(
          Rect.fromLTRB(
            left + w / 2 - p / 2,
            wa + p,
            left + w / 2 + p / 2,
            wb - p,
          ),
          Paint()..color = const Color(0x8899C8E8),
        );
    } else if (o.closed) {
      _doorDown(canvas, material, Rect.fromLTRB(left, da, left + w, db));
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

  late final (List<RoundCorner>, Map<EdgeBorder, List<(bool, int)>>) _rounding =
      () {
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
        return (out, cuts);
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
    if (e.across) {
      final piece = _piece('${strip}_row');
      if (piece != null) {
        final h = piece.height * p;
        final y = r.bottom;
        final top = e.owner == e.cell ? y - h : y;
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
        final left = e.owner == e.cell ? x - w : x;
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
