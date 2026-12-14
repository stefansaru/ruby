/// The ground of one grid of a board: its floors, painted by code per area
/// or laid from a drawing square by square, the calm waves on its water,
/// and the bob of a train's cars (owner, 2026-12-11, the phone review of
/// the Detective redraw; docs/features/BoardLife.md, section 9). Taken out
/// of `case_grid.dart`, whose painter asks it, to keep that file short.
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show floorOf;
import '../data/periods.dart' show periodOf;
import '../engine/model.dart';
import '../theme/palette.dart' show areaColor;
import 'art.dart';
import 'board_life.dart';
import 'case_grid.dart' show GridGeometry;
import 'floor_paint.dart';
import 'floor_styles.dart';
import 'ski_lift_paint.dart' show pisteFloor;

/// Whether the water is drawn from its frames (`floors/water_f1`...) where
/// they are loaded (owner, 2026-12-12), or painted with the calm waves of
/// 2026-12-11 (`paintWaves`, kept for a board without the frames and for
/// the tests that read the waves).
bool drawnWater = true;

/// How long a frame of the drawn water lasts, in milliseconds: nine frames
/// in 1.8 s, a slow ripple.
const int waterFrameMs = 200;

/// The floors, the waves and the bob of grid [gridIndex] of [c], on
/// squares of [g], with [art] (null: not loaded, a colour per area).
class BoardGround {
  BoardGround(this.c, this.gridIndex, this.g, this.art);

  final CaseDef c;
  final int gridIndex;
  final GridGeometry g;
  final Art? art;

  static final Paint _picture = Paint()..filterQuality = artFilter;

  /// The floor of each area by its index ('wood', 'water'...).
  late final List<String?> floors = <String?>[
    for (final a in c.areas) floorOf(a.name, c.setting),
  ];

  /// Each area's floor style: two areas side by side on one floor are
  /// drawn with two drawings of it (`floorStyles`, owner 2026-12-14).
  late final List<int> styles = floorStyles(c);

  /// The areas whose planks are turned a quarter ([plankTurns], R26-11).
  late final List<bool> plankTurned = plankTurns(c);

  /// The floors painted by code, one picture per case.
  late final PaintedFloors? painted = art == null
      ? null
      : PaintedFloors.of(c, gridIndex);

  /// Each area's box and seed.
  late final Map<int, FloorArea> areas = floorAreas(c, gridIndex);

  /// The squares of each area of this grid as one path.
  late final Map<int, Path> areaPaths = () {
    final out = <int, Path>{};
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      (out[x.area] ??= Path()).addRect(g.rectOf(x.row, x.col));
    }
    return out;
  }();

  /// The water areas of this grid with their boxes and sizes in squares:
  /// where the calm waves drift.
  late final Map<int, (FloorArea, int)> water = () {
    final squares = <int, int>{};
    for (final x in c.cells) {
      if (x.grid == gridIndex && floors[x.area] == 'water') {
        squares[x.area] = (squares[x.area] ?? 0) + 1;
      }
    }
    return <int, (FloorArea, int)>{
      for (final MapEntry(key: area, value: n) in squares.entries)
        area: (areas[area]!, n),
    };
  }();

  /// The squares paved for a diving board's foot ([pavedSquares]; the
  /// second phone review of 2026-12-11): water no more.
  late final Set<int> paved = pavedSquares(c, gridIndex);

  /// The water squares of this grid, less the paved ones: by area, as
  /// (row, column), and all as one path (where the waves drift and the
  /// reflections lie) and their shore ([shoreOf]).
  late final Map<int, List<(int, int)>> wet = () {
    final out = <int, List<(int, int)>>{};
    for (final x in c.cells) {
      if (x.grid != gridIndex || floors[x.area] != 'water') continue;
      if (paved.contains(x.index)) continue;
      (out[x.area] ??= <(int, int)>[]).add((x.row, x.col));
    }
    return out;
  }();
  late final Map<int, Path> wetPaths = <int, Path>{
    for (final MapEntry(key: area, value: squares) in wet.entries)
      area: () {
        final path = Path();
        for (final (row, col) in squares) {
          path.addRect(g.rectOf(row, col));
        }
        return path;
      }(),
  };
  late final Path waterPath = () {
    final path = Path();
    for (final p in wetPaths.values) {
      path.addPath(p, Offset.zero);
    }
    return path;
  }();
  late final Shore shore = shoreOf(c, gridIndex, <int>{
    for (final x in c.cells)
      if (x.grid == gridIndex &&
          floors[x.area] == 'water' &&
          !paved.contains(x.index))
        x.index,
  }, paved);

  /// The walls with an open door drawn open in them (GEN-097, its drawing
  /// `objects/door_open` there), as (square, side) from both squares the
  /// wall parts: the wall is not drawn across the doorway, so the gap
  /// shows (owner, 2026-12-11, the open door at 60 degrees).
  late final Set<(int, Side)> doorways = () {
    final out = <(int, Side)>{};
    if (art?.object('door open', 0, periodOf(c.setting)) == null) return out;
    for (final o in c.openings) {
      if (!o.isDoor || o.closed || c.cells[o.cell].grid != gridIndex) continue;
      out.add((o.cell, o.side));
      final n = c.neighbor(o.cell, o.side);
      if (n >= 0) out.add((n, Side.values[(o.side.index + 2) % 4]));
    }
    return out;
  }();

  /// How wide a doorway is, as a share of its wall: the closed door's
  /// drawing's width (21 of 32 pixels).
  static const double doorwayShare = 21 / 32;

  /// The wall on [side] of square [index] from [a] to [b] with [wall]: in
  /// two pieces where an open door stands in it ([doorways]), the
  /// doorway's middle [doorwayShare] of the square left open (the
  /// stroke's square caps allowed for), else whole.
  void wallLine(
    Canvas canvas,
    int index,
    Side side,
    Offset a,
    Offset b,
    Paint wall,
  ) {
    if (!doorways.contains((index, side))) {
      canvas.drawLine(a, b, wall);
      return;
    }
    final cap = wall.strokeWidth / 2 / (b - a).distance;
    final cut = (1 - doorwayShare) / 2 - cap;
    if (cut <= 0) return;
    canvas
      ..drawLine(a, Offset.lerp(a, b, cut)!, wall)
      ..drawLine(Offset.lerp(a, b, 1 - cut)!, b, wall);
  }

  /// The cars of a train on this grid (`trainCars`): they bob; and the
  /// squares that never do, as one path.
  late final Set<int> cars = trainCars(c, gridIndex).keys.toSet();
  late final Path stillPath = () {
    final path = Path();
    for (final x in c.cells) {
      if (x.grid == gridIndex && !cars.contains(x.area)) {
        path.addRect(g.rectOf(x.row, x.col));
      }
    }
    return path;
  }();

  /// The bob of the train's cars at [t] in logical pixels on a screen of
  /// [dpr] device pixels to one, by area ([trainBobOf]). Empty when still
  /// or not a train.
  Map<int, Offset> carBob(double? t, double dpr) {
    if (cars.isEmpty) return const <int, Offset>{};
    return trainBobOf(c, gridIndex, t, dpr: dpr);
  }

  /// [draw] laid once for the squares that stay still, and once for each
  /// bobbing car of [bob], moved with it and clipped to it. [under]:
  /// [draw] covers the whole board first, then each car again over it (a
  /// floor: no gap opens where a car moves off). [draw] is told the car it
  /// draws (null: the still squares, or all of them under).
  void bobbing(
    Canvas canvas,
    Map<int, Offset> bob,
    void Function(int? car) draw, {
    bool under = false,
  }) {
    if (bob.isEmpty) {
      draw(null);
      return;
    }
    if (under) {
      draw(null);
    } else {
      canvas
        ..save()
        ..clipPath(stillPath);
      draw(null);
      canvas.restore();
    }
    for (final MapEntry(key: car, value: by) in bob.entries) {
      final path = areaPaths[car];
      if (path == null) continue;
      canvas
        ..save()
        ..translate(by.dx, by.dy)
        ..clipPath(path);
      draw(car);
      canvas.restore();
    }
  }

  /// Every floor of the grid ([board]: its squares' box), the cars of
  /// [bob] moved with them.
  void paintFloors(Canvas canvas, Rect board, Map<int, Offset> bob) {
    final image = painted?.image;
    bobbing(canvas, bob, under: true, (int? car) {
      for (final x in c.cells) {
        if (x.grid != gridIndex || (car != null && x.area != car)) continue;
        floorSquare(canvas, x);
      }
      if (image != null) {
        canvas.drawImageRect(
          image,
          Offset.zero & painted!.size,
          board,
          _picture,
        );
      }
    });
  }

  /// The drawn frames of the water (`floors/water_f1`... , PixelLab's
  /// tile-safe waves of 2026-12-12), or empty when they are not drawn or
  /// [drawnWater] is off.
  late final List<ui.Image> waterFrames = () {
    final art = this.art;
    if (art == null || !drawnWater) return const <ui.Image>[];
    final out = <ui.Image>[];
    for (var n = 1; ; n++) {
      final f = art.drawing('floors/water_f$n');
      if (f == null) break;
      out.add(f);
    }
    return out;
  }();

  /// The water at [t] (at rest when still): since 2026-12-12 its drawn
  /// frames laid square by square, all in step, a new one every
  /// [waterFrameMs] (owner, 2026-12-12: "the new water waves ... replacing
  /// the painted waves"; still, the first); else, as before, its shore and
  /// its waves, each born, travelling one way and fading (`paintWaves`).
  /// Only with the art loaded.
  void paintWater(Canvas canvas, Rect board, double? t) {
    if (art == null) return;
    final frames = waterFrames;
    if (frames.isNotEmpty) {
      final frame =
          frames[t == null
              ? 0
              : (t * 1000 / waterFrameMs).floor() % frames.length];
      final from = Rect.fromLTWH(
        0,
        0,
        frame.width.toDouble(),
        frame.height.toDouble(),
      );
      for (final squares in wet.values) {
        for (final (row, col) in squares) {
          canvas.drawImageRect(frame, from, g.rectOf(row, col), _picture);
        }
      }
      return;
    }
    paintWaves(
      canvas,
      t,
      water,
      wetPaths,
      board.topLeft,
      g.cell / gridArt,
      shore: shore,
    );
  }

  /// The squares' box of this grid.
  late final Rect board = g
      .rectOf(0, 0)
      .expandToInclude(
        g.rectOf(c.grids[gridIndex].rows - 1, c.grids[gridIndex].cols - 1),
      );

  /// The whole floor of square [index], painted by code or drawn, wherever
  /// the canvas has been moved to (docs/Borders.md: under a wall's
  /// see-through face the floor of the area behind, R4; a soft edge's
  /// fringe, the giver's ground mirrored, R1).
  void floorOfSquare(Canvas canvas, int index) {
    final x = c.cells[index];
    floorSquare(canvas, x);
    final image = painted?.image;
    if (image == null || !codePaints(floors[x.area], c.setting)) return;
    canvas
      ..save()
      ..clipRect(g.rectOf(x.row, x.col))
      ..drawImageRect(image, Offset.zero & painted!.size, board, _picture)
      ..restore();
  }

  /// The floor of square [x]: nothing where the floor is painted by code
  /// ([painted]); else its drawing, mirrored by its row and column so that
  /// no square repeats its neighbour ([stitchFlips]); a colour per area
  /// while the art is not loaded or the floor not drawn.
  void floorSquare(Canvas canvas, Cell x) {
    final rect = g.rectOf(x.row, x.col);
    final art = this.art;
    if (art != null && codePaints(floors[x.area], c.setting)) return;
    final floor = art?.floor(c.areas[x.area].name, c.setting, styles[x.area]);
    if (art == null || floor == null) {
      canvas.drawRect(rect, Paint()..color = areaColor(x.area));
      return;
    }
    final (flipX, flipY) = stitchFlips(areas[x.area]?.seed ?? 0, x.row, x.col);
    // The Piste's grooming runs down the run (GEN-103, 2026-12-13): its
    // drawing's stripes run top to bottom, so a Piste lying across the grid
    // turns it a quarter.
    final box = areas[x.area];
    final turned =
        (floors[x.area] == pisteFloor &&
            box != null &&
            box.width > box.height) ||
        plankTurned[x.area];
    // A floor of large tiles is drawn smaller, several times over, so
    // its tiles are not taken for squares of the game.
    final n = art.floorRepeat(c.areas[x.area].name, c.setting);
    final part = rect.width / n;
    for (var i = 0; i < n * n; i++) {
      final at = Rect.fromLTWH(
        rect.left + (i % n) * part,
        rect.top + (i ~/ n) * part,
        part,
        part,
      );
      canvas
        ..save()
        ..translate(at.center.dx, at.center.dy)
        ..scale(flipX ? -1 : 1, flipY ? -1 : 1)
        ..rotate(turned ? math.pi / 2 : 0)
        ..drawImageRect(
          floor,
          Rect.fromLTWH(0, 0, floor.width.toDouble(), floor.height.toDouble()),
          Rect.fromCenter(center: Offset.zero, width: part, height: part),
          _picture,
        )
        ..restore();
    }
  }
}
