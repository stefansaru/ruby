/// The doors and windows drawn on their walls by the grid's painter
/// (`case_grid.dart`), apart so that the painter stays under 2000 lines
/// (test/architecture_test.dart; 2026-12-13, when the borders' round 4 grew
/// it).
library;

import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/periods.dart';
import '../engine/model.dart';
import 'art.dart';
import 'board_life.dart' show CritterAt, paintCritter;
import 'board_objects.dart';
import 'border_paint.dart';
import 'critters.dart';
import 'grid_geometry.dart';
import 'station_paint.dart';

/// The doors and windows, each on its wall. One on the outer wall of
/// the grid is set inward so that nothing of it reaches past the wall
/// into the margin of the numbers (owner, 2026-12-02: a window covered
/// the row number 4), and clipped at the wall's outer edge.
///
/// [wallShare]: how thick a wall is, as a share of a square; [seatWindows]:
/// the windows the window seats draw; [borders]: the walls of
/// docs/Borders.md, which draw their own doors and windows; [image]: draws
/// a drawing into a box.
void paintOpenings(
  Canvas canvas,
  CaseDef c,
  int gridIndex,
  GridGeometry g,
  Art? art,
  Period period, {
  required double wallShare,
  required Set<(int, Side)> seatWindows,
  required BorderPainter? borders,
  required StationPlan? station,
  required void Function(Canvas, ui.Image, Rect) image,
  Map<int, Offset> carBob = const {},
}) {
  final cell = g.cell;
  final grid = g.grid;
  final half = cell * wallShare / 2;
  final outer = Rect.fromLTWH(
    g.margin - half,
    g.margin - half,
    grid.cols * cell + 2 * half,
    grid.rows * cell + 2 * half,
  );
  canvas
    ..save()
    ..clipRect(outer);
  for (final o in c.openings) {
    final x = c.cells[o.cell];
    if (x.grid != gridIndex) continue;
    if (!o.isDoor && seatWindows.contains((o.cell, o.side))) continue;
    // A door or window in a wall the borders lay is drawn in it
    // (docs/Borders.md).
    if (borders != null && borders.draws(o)) continue;
    // A car's windows are drawn on its shell (GEN-100).
    if (!o.isDoor && (station?.inCar(o.cell) ?? false)) continue;
    var (a, b) = edgeOf(g.rectOf(x.row, x.col), o.side);
    // On the outer wall: inward by half a wall.
    final inward = switch (o.side) {
      Side.north when x.row == 0 => Offset(0, half),
      Side.south when x.row == grid.rows - 1 => Offset(0, -half),
      Side.west when x.col == 0 => Offset(half, 0),
      Side.east when x.col == grid.cols - 1 => Offset(-half, 0),
      _ => Offset.zero,
    };
    // On a bobbing train car's wall, with the car.
    final across = c.neighbor(o.cell, o.side);
    final shift =
        carBob[x.area] ??
        (across >= 0 ? carBob[c.cells[across].area] : null) ??
        Offset.zero;
    a += inward + shift;
    b += inward + shift;
    // An open door drawn open, at an angle (GEN-097; owner, 2026-12-11:
    // "a second batch of doors that are open, at an angle e.g. 45
    // degrees"), the closed door's drawing while that one is not there.
    final bar = !o.isDoor
        ? art?.object('window', 0, period)
        : (o.closed ? null : art?.object('door open', 0, period)) ??
              art?.object('door', 0, period);
    if (bar != null) {
      // The drawing lies left to right; turn it for a wall that runs down.
      final middle = Offset.lerp(a, b, 0.5)!;
      canvas
        ..save()
        ..translate(middle.dx, middle.dy);
      if (a.dx == b.dx) canvas.rotate(1.5707963267948966);
      // In a box of its width in art pixels over 32 of a square: 0.66
      // for the 21-pixel door and window, a whole square for the open
      // door of 32 (owner, 2026-12-11: open at 60 degrees, wider).
      final side = bar.width <= 32 ? cell * bar.width / 32 : cell * 0.66;
      image(
        canvas,
        bar,
        Rect.fromCenter(center: Offset.zero, width: side, height: side),
      );
      canvas.restore();
      continue;
    }
    canvas.drawLine(
      Offset.lerp(a, b, 0.25)!,
      Offset.lerp(a, b, 0.75)!,
      Paint()
        ..strokeWidth = cell * 0.13
        ..strokeCap = StrokeCap.round
        ..color = o.isDoor
            ? (o.closed ? const Color(0xFF6E4410) : const Color(0xFFB7791F))
            : const Color(0xFF7CC4EE),
    );
  }

  canvas.restore();
}

/// The two ends of [side] of square [r].
(Offset, Offset) edgeOf(Rect r, Side side) => switch (side) {
  Side.north => (r.topLeft, r.topRight),
  Side.east => (r.topRight, r.bottomRight),
  Side.south => (r.bottomLeft, r.bottomRight),
  Side.west => (r.topLeft, r.bottomLeft),
};

/// What stands on square [square], drawn again where a window shows it
/// (owner, 2026-12-14, R26-1: "through which the real rendered pixels
/// behind it show: floor texture, objects, critters"): the object it is
/// part of, whole (the window clips it), and the critters on it. The
/// object as the board draws it (owner, 2026-12-16: "fix before bravo"):
/// [ridden] says whether someone rides it (a seesaw tilts under its
/// rider), [shift] how far it is moved (a train car's bob, a float's
/// lift), so the pane never differs from the board by a pixel or a tilt.
void paintOnSquare(
  Canvas canvas,
  int square,
  BoardObjects things,
  List<(int, CritterAt, ui.Image)> critters,
  double? t,
  Rect Function(int index) rectOf,
  double cell, {
  bool Function(List<int> group)? ridden,
  Offset Function(List<int> group)? shift,
}) {
  final group = things.groups[square];
  final layout = group == null
      ? null
      : things.layout(group, t: t, ridden: ridden?.call(group) ?? false);
  if (layout != null) {
    final by = shift?.call(group!) ?? Offset.zero;
    canvas
      ..save()
      ..translate(by.dx, by.dy);
    things.paintLayout(canvas, layout);
    canvas.restore();
  }
  for (final (_, k, image) in critters) {
    if (k.square == square) paintCritter(canvas, k, image, rectOf, cell);
  }
}

/// The window's view of a board's squares ([BorderPainter.behind]).
extension WindowView on CritterQueue {
  /// Paints what stands on a square: [paintOnSquare] with these critters.
  void Function(Canvas canvas, int square) onSquare(
    BoardObjects things,
    double? t,
    Rect Function(int index) rectOf,
    double cell, [
    bool Function(List<int> group)? ridden,
    Offset Function(List<int> group)? shift,
  ]) =>
      (Canvas canvas, int square) => paintOnSquare(
        canvas,
        square,
        things,
        critters,
        t,
        rectOf,
        cell,
        ridden: ridden,
        shift: shift,
      );
}
