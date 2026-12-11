/// The ground of one grid of a board: its floors, painted by code per area
/// or laid from a drawing square by square, the calm waves on its water,
/// and the sway of a train's cars (owner, 2026-12-11, the phone review of
/// the Detective redraw; docs/features/BoardLife.md, section 9). Taken out
/// of `case_grid.dart`, whose painter asks it, to keep that file short.
library;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show floorOf;
import '../data/periods.dart' show periodOf;
import '../engine/model.dart';
import '../theme/palette.dart' show areaColor;
import 'art.dart';
import 'board_life.dart';
import 'case_grid.dart' show GridGeometry;
import 'floor_paint.dart';

/// The floors, the waves and the sway of grid [gridIndex] of [c], on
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

  /// The cars of a train on this grid (`trainCars`): they sway; and the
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

  /// The sway of the train's cars at [t] in logical pixels, by area
  /// ([swayOf]). Empty when still or not a train.
  Map<int, Offset> swayAt(double? t) {
    if (cars.isEmpty) return const <int, Offset>{};
    final p = g.cell / gridArt;
    return <int, Offset>{
      for (final MapEntry(key: area, value: o) in swayOf(
        c,
        gridIndex,
        t,
      ).entries)
        area: o * p,
    };
  }

  /// [draw] laid once for the squares that stay still, and once for each
  /// swaying car of [sway], moved with it and clipped to it. [under]:
  /// [draw] covers the whole board first, then each car again over it (a
  /// floor: no gap opens where a car moves off). [draw] is told the car it
  /// draws (null: the still squares, or all of them under).
  void swaying(
    Canvas canvas,
    Map<int, Offset> sway,
    void Function(int? car) draw, {
    bool under = false,
  }) {
    if (sway.isEmpty) {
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
    for (final MapEntry(key: car, value: by) in sway.entries) {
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
  /// [sway] moved with them.
  void paintFloors(Canvas canvas, Rect board, Map<int, Offset> sway) {
    final image = painted?.image;
    swaying(canvas, sway, under: true, (int? car) {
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

  /// The water at [t] (at rest when still): its shore and its waves, each
  /// born, travelling one way and fading (`paintWaves`); only with the art
  /// loaded.
  void paintWater(Canvas canvas, Rect board, double? t) {
    if (art == null) return;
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

  /// The floor of square [x]: nothing where the floor is painted by code
  /// ([painted]); else its drawing, mirrored by its row and column so that
  /// no square repeats its neighbour ([stitchFlips]); a colour per area
  /// while the art is not loaded or the floor not drawn.
  void floorSquare(Canvas canvas, Cell x) {
    final rect = g.rectOf(x.row, x.col);
    final art = this.art;
    if (art != null && codeFloors.contains(floors[x.area])) return;
    final floor = art?.floor(c.areas[x.area].name, c.setting);
    if (art == null || floor == null) {
      canvas.drawRect(rect, Paint()..color = areaColor(x.area));
      return;
    }
    final (flipX, flipY) = stitchFlips(areas[x.area]?.seed ?? 0, x.row, x.col);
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
