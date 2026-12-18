/// Where the light of a door or window falls (a long press on it, a tap on
/// "door" or "window" in a statement): over the opening as the board draws
/// it, from the same geometry its painter draws it with (APP-UX-082; owner,
/// 2026-12-18, build 689: the light of a Cabin's door and window was
/// "slightly offset lower than the door/window", centred on the line while
/// the top wall stands above it since that day, docs/Borders.md).
library;

import 'dart:ui';

import '../engine/model.dart';
import 'art.dart';
import 'board_ground.dart';
import 'border_paint.dart';
import 'grid_geometry.dart';
import 'station_paint.dart';

/// Where door or window [o] of grid [gridIndex] of [c] is drawn on a board
/// of geometry [g], in the board's pixels: in a wall the borders lay, the
/// opening in it ([BorderPainter.openingRect]); on a train car's rim, its
/// pane ([StationPlan.windowRect]); else (the old look, a door on a low
/// edge) the band across its line ([openingSpot]), where the board draws
/// it. [art]: the drawings loaded, as the board has them.
Rect openingLight(
  CaseDef c,
  int gridIndex,
  GridGeometry g,
  Opening o, {
  Art? art,
}) {
  final x = c.cells[o.cell];
  final spot = openingSpot(g.rectOf(x.row, x.col), o.side, door: o.isDoor);
  final (borders, station) = _painters(c, gridIndex, g, art);
  return borders?.openingRect(o) ??
      station?.windowRect(o, g.rectOf, g.cell) ??
      spot;
}

/// The painters of the last board asked about, kept while it is the same
/// (a lesson's spotlight asks on every layout).
(Object?, BorderPainter?, StationPlan?) _last = (null, null, null);

(BorderPainter?, StationPlan?) _painters(
  CaseDef c,
  int gridIndex,
  GridGeometry g,
  Art? art,
) {
  final key = (c, gridIndex, g.grid, g.cell, g.numbers, art, drawnBorders);
  if (_last.$1 != key) {
    _last = (
      key,
      drawnBorders && art != null
          ? BorderPainter(
              c,
              gridIndex,
              g,
              art,
              BoardGround(c, gridIndex, g, art),
            )
          : null,
      StationPlan.of(c, gridIndex),
    );
  }
  return (_last.$2, _last.$3);
}
