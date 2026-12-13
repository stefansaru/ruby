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

import '../data/periods.dart' show periodOf;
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

/// A wall's cap, its see-through face and the bottom lip, in art pixels
/// (R2: "a 34 px see-through face, an 18 px bottom lip").
const int capArt = 5;
const int faceArt = 34;
const int lipArt = 18;

/// How much of the floor behind shows through a wall's face (the approved
/// mockup, output/scratch/more63/walls_house.png: 62% wall).
const double faceAlpha = 0.62;

/// The shadow at the foot of a wall's face, on the floor of its room, two
/// art pixels: where the wall meets the floor, so that the wall reads
/// without a dark line round it.
const Color footShadow = Color(0x2E000000);

/// An open door's gap and a window's opening in a wall down the board, in
/// art pixels from the square's top (the old doorway's 21 of 32, about).
const int gapFrom = 12;
const int gapTo = 52;

/// The sunlight a window casts on the floor inside (Q2 b): warm, light.
const Color sunlight = Color(0x73FFF0BE);

/// The second area on one ground (Q3 b): its floor multiplied by this, a
/// little warmer and darker.
const Color shadeApartColour = Color(0xFFF0E0C2);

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
  /// the floors and under everything else.
  void paintGround(Canvas canvas) {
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
      if (e.kind == BorderKind.blend) _blend(canvas, e);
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
    canvas.restore();
  }

  /// A soft edge (R1, by code from the two floors): a fringe of the
  /// giver's ground over the owner's, a shore's bank and foam on the water,
  /// a snowy bank and its shadow on the ice.
  void _blend(Canvas canvas, EdgeBorder e) {
    switch (e.blend!) {
      case BlendStyle.fringe:
        _mirrored(canvas, e, _band(e, _depths(e, 1, 7, gaps: true)));
      case BlendStyle.shore:
        final depths = _depths(e, 3, 8);
        final bank = _band(e, depths);
        _mirrored(canvas, e, bank);
        canvas
          ..drawPath(bank, Paint()..color = const Color(0x33000000))
          ..drawPath(
            _band(e, depths, thick: 1),
            Paint()..color = const Color(0xD9FFFFFF),
          )
          ..drawPath(
            _band(e, depths, shift: 1, thick: 1),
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
            ? r.top + (e.kind == BorderKind.outer ? 0 : (capArt + faceArt) * p)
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
    final dark = Paint()..color = const Color(0x40303030);
    final light = Paint()..color = const Color(0x40FFFFFF);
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
  /// then the lips and the low edges. The board calls them in the order of
  /// their lines, between the objects (`CaseGrid`'s `wallsAcross`).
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

  /// The gap of an open door across a square from [left], in board
  /// pixels: (from, to).
  (double, double) _gap(double left) => (left + gapFrom * p, left + gapTo * p);

  /// A top wall (R2): a cap and a see-through face hanging into the room
  /// below over the floor of the area behind (R4); a closed door solid in
  /// it, a window an opening, an open door a gap.
  void _face(Canvas canvas, EdgeBorder e) {
    final material = e.material;
    if (material == null) return;
    final face = _piece(
      e.opening == null || e.opening!.isDoor
          ? '${material}_face'
          : '${material}_face_window',
    );
    if (face == null) return;
    final room = _rect(e.owner);
    final behind = e.giver;
    final capTop = room.top + (e.inside ? 0 : -2 * p);
    final faceTop = capTop + capArt * p;
    final bottom = faceTop + faceArt * p;
    final band = Rect.fromLTRB(room.left, faceTop, room.right, bottom);
    canvas.save();
    if (e.isGap) {
      final (a, b) = _gap(room.left);
      canvas.clipRect(
        Rect.fromLTRB(a, capTop - p, b, bottom + p),
        clipOp: ui.ClipOp.difference,
      );
    }
    // R4: the floor of the area behind under the face.
    canvas
      ..save()
      ..clipRect(band)
      ..translate(0, bottom - room.top);
    ground.floorOfSquare(canvas, behind);
    canvas.restore();
    // The face, see-through; the cap solid.
    _part(
      canvas,
      face,
      band,
      from: capArt,
      paint: Paint()
        ..filterQuality = artFilter
        ..color = const Color.fromRGBO(0, 0, 0, faceAlpha),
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
    final o = e.opening;
    if (o != null && o.isDoor && o.closed) {
      final leaf = _piece('${material}_door_leaf');
      if (leaf != null) _part(canvas, leaf, band, from: capArt);
    }
    _part(
      canvas,
      face,
      Rect.fromLTRB(room.left, capTop, room.right, faceTop),
      to: capArt,
    );
    // A party wall: the half of the cap above the line in the other
    // building's material.
    final other = e.material2 == null ? null : _piece('${e.material2}_face');
    if (other != null && !e.inside) {
      _part(
        canvas,
        other,
        Rect.fromLTRB(room.left, capTop, room.right, capTop + 2 * p),
        to: 2,
      );
    }
    canvas.restore();
    if (e.isGap) {
      final jamb = _piece('${material}_face_jamb');
      final (a, b) = _gap(room.left);
      if (jamb != null) {
        _jambs(canvas, jamb, a, b, capTop, bottom);
      }
    }
  }

  /// The two jambs of a gap from [a] to [b], [top] to [bottom]: the end
  /// piece's shade before the gap, mirrored after it.
  void _jambs(
    Canvas canvas,
    ui.Image jamb,
    double a,
    double b,
    double top,
    double bottom,
  ) {
    final w = jamb.width * p;
    _part(canvas, jamb, Rect.fromLTRB(a - w, top, a, bottom));
    canvas
      ..save()
      ..translate(b + w, 0)
      ..scale(-1, 1);
    _part(canvas, jamb, Rect.fromLTRB(0, top, w, bottom));
    canvas.restore();
  }

  /// A bottom wall (R2): a solid low lip inside the room above the line; a
  /// closed door its foot, a window the ground beyond seen through it, an
  /// open door a gap.
  void _lip(Canvas canvas, EdgeBorder e) {
    final material = e.material;
    if (material == null) return;
    final o = e.opening;
    final window = o != null && !o.isDoor;
    final closed = o != null && o.isDoor && o.closed;
    final lip = _piece(
      window
          ? '${material}_lip_window'
          : closed
          ? '${material}_lip_door'
          : '${material}_lip',
    );
    if (lip == null) return;
    final room = _rect(e.owner);
    final into = Rect.fromLTRB(
      room.left,
      room.bottom - lipArt * p,
      room.right,
      room.bottom,
    );
    if (e.isGap) {
      final (a, b) = _gap(room.left);
      canvas
        ..save()
        ..clipRect(
          Rect.fromLTRB(a, into.top - p, b, into.bottom + p),
          clipOp: ui.ClipOp.difference,
        );
      _part(canvas, lip, into);
      canvas.restore();
      final jamb = _piece('${material}_lip_jamb');
      if (jamb != null) _jambs(canvas, jamb, a, b, into.top, into.bottom);
      return;
    }
    if (window) {
      // Through the window, the ground beyond (below the line).
      canvas
        ..save()
        ..clipRect(into)
        ..translate(0, -lipArt * p);
      ground.floorOfSquare(canvas, e.giver);
      canvas.restore();
    }
    _part(canvas, lip, into);
  }

  /// A wall down the board: its cap, inside the room against anything but
  /// a room, on the line between two rooms (split in the two materials
  /// between two buildings). An open door a gap, a closed door its drawing
  /// across the cap, a window a low sill.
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
    canvas.save();
    if (o != null && !(o.isDoor && o.closed)) {
      final from = top + (o.isDoor ? gapFrom : gapFrom + 4) * p;
      final to = top + (o.isDoor ? gapTo : gapTo - 4) * p;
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
        _picture,
      );
    } else {
      final second = e.material2 == null ? null : _piece('${e.material2}_cap');
      if (second == null) {
        canvas.drawImageRect(
          cap,
          Rect.fromLTWH(0, 0, cap.width.toDouble(), cap.height.toDouble()),
          Rect.fromLTRB(x - w / 2, top, x + w / 2, bottom),
          _picture,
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
            _picture,
          )
          ..drawImageRect(
            second,
            Rect.fromLTWH(half2, 0, half2, second.height.toDouble()),
            Rect.fromLTRB(x, top, x + half2 * p, bottom),
            _picture,
          );
      }
    }
    canvas.restore();
    if (o == null) return;
    final left = e.inside ? (e.owner == e.cell ? x - w : x) : x - w / 2;
    if (!o.isDoor) {
      // A low sill in the opening, its two ends shaded.
      final from = top + (gapFrom + 4) * p;
      final to = top + (gapTo - 4) * p;
      canvas
        ..drawRect(
          Rect.fromLTRB(left, from, left + w, to),
          Paint()..color = const Color(0xFFEFE9DA),
        )
        ..drawRect(
          Rect.fromLTRB(left, from, left + w, from + p),
          Paint()..color = const Color(0x66000000),
        )
        ..drawRect(
          Rect.fromLTRB(left, to - p, left + w, to),
          Paint()..color = const Color(0x66000000),
        )
        ..drawRect(
          Rect.fromLTRB(
            left + w / 2 - p / 2,
            from + p,
            left + w / 2 + p / 2,
            to - p,
          ),
          Paint()..color = const Color(0x8899C8E8),
        );
    } else if (o.closed) {
      _closedDoorDown(canvas, Offset(left + w / 2, r.center.dy));
    }
  }

  /// A closed door in a wall down the board, at [centre]: the board's door
  /// drawing, turned (its 21 pixels of 32 a square).
  void _closedDoorDown(Canvas canvas, Offset centre) {
    final door = art?.object('door', 0, periodOf(c.setting));
    if (door == null) {
      canvas.drawRect(
        Rect.fromCenter(
          center: centre,
          width: 6 * p,
          height: (gapTo - gapFrom) * p,
        ),
        Paint()..color = const Color(0xFF7A4A22),
      );
      return;
    }
    final side = g.cell * door.width / 32;
    canvas
      ..save()
      ..translate(centre.dx, centre.dy)
      ..rotate(math.pi / 2)
      ..drawImageRect(
        door,
        Rect.fromLTWH(0, 0, door.width.toDouble(), door.height.toDouble()),
        Rect.fromCenter(center: Offset.zero, width: side, height: side),
        _picture,
      )
      ..restore();
  }

  /// A low edge (docs/Borders.md 5.2, at most 16 px tall): its strip along
  /// the edge on its owner's side, standing on the line.
  void _low(Canvas canvas, EdgeBorder e) {
    final strip = e.strip;
    if (strip == null) return;
    final r = _rect(e.cell);
    if (e.across) {
      final piece = _piece('${strip}_row');
      if (piece == null) return;
      final h = piece.height * p;
      final y = r.bottom;
      final top = e.owner == e.cell ? y - h : y;
      _part(
        canvas,
        piece,
        Rect.fromLTRB(r.left, top, r.right, top + h),
        paint: _plain,
      );
    } else {
      final piece = _piece('${strip}_col');
      if (piece == null) return;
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
}
