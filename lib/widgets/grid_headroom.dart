/// The room above a board for the tall drawings of its first row (owner,
/// 2026-12-13 morning: "The tall objects on the top row shouldn't be cut at
/// the top of the border"; and on the coordinator's question: "draw them as
/// they are overlapping the top part on top of the column numbers"). A
/// drawing in row 1 rises whole over the board's top edge and over the
/// column numbers; where it rises higher than the margin of the numbers,
/// the screen leaves that much more room above the grid, so that nothing
/// cuts it (the zoom view clips at its own edge).
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../engine/model.dart';
import 'art.dart';
import 'board_objects.dart';
import 'border_paint.dart'
    show borderArt, lipArt, outerWallArt, solidAcrossMaterial;
import 'border_plan.dart';
import 'case_grid.dart' show GridGeometry, boardWallShare;

/// How far, as a share of a square, the tallest drawing standing in the
/// first row of any grid of [c] rises above the top of the grid's box (its
/// margin of numbers included): 0 when every drawing stays inside it, or
/// with no [art]. Kept per case and art.
double headroomOf(CaseDef c, Art? art, {bool numbers = true}) {
  if (art == null) return 0;
  final kept = _kept[c];
  if (kept != null && identical(kept.$1, art) && kept.$2 == numbers) {
    return kept.$3;
  }
  var need = 0.0;
  for (var gi = 0; gi < c.grids.length; gi++) {
    final grid = c.grids[gi];
    // Squares of 64 logical pixels: one art pixel of PixelLab's grid each.
    const cell = 64.0;
    final edge = numbers ? GridGeometry.edgeOf(grid) : 0.0;
    final g = GridGeometry(
      grid,
      Size((grid.cols + 2 * edge) * cell, (grid.rows + 2 * edge) * cell),
      numbers: numbers,
    );
    final objects = BoardObjects(c, g, art, wallShare: boardWallShare);
    for (final group in objects.order(gi)) {
      if (!group.any((int i) => c.cells[i].row == 0)) continue;
      final l = objects.layout(group);
      if (l == null) continue;
      need = math.max(need, -l.box.top / g.cell);
      // A table's tops rise over the board's top wall (owner, 2026-12-18).
      for (final (top, at) in l.tops) {
        final seen = art.figureBox(top);
        final y = at.top + (seen?.top ?? 0) * at.height;
        need = math.max(need, -y / g.cell);
      }
    }
    // The board's top wall stands wholly above the grid (owner, 2026-12-18,
    // "C": "slightly overflowing above the whole grid").
    for (final e in BorderPlan.make(c, gi).edges) {
      if (e.kind != BorderKind.wall ||
          !e.onOutline ||
          e.side != Side.north ||
          e.material == null) {
        continue;
      }
      final rows = e.material == solidAcrossMaterial ? lipArt : outerWallArt;
      need = math.max(need, rows / borderArt - g.margin / g.cell);
    }
  }
  _kept[c] = (art, numbers, need);
  return need;
}

final Expando<(Art, bool, double)> _kept = Expando<(Art, bool, double)>();

/// [child], a grid of [grid] (its numbers round it when [numbers]), with
/// room above it for a drawing that rises [share] of a square above its
/// box ([headroomOf]): the grid is laid as though it had [share] of a row
/// more, and that room left empty above it. Nothing changes where [share]
/// is 0, and the grid's own box (where the taps go) is the same as without.
class GridHeadroom extends StatelessWidget {
  const GridHeadroom({
    required this.grid,
    required this.share,
    required this.child,
    super.key,
    this.numbers = true,
  });

  /// Grid [grid] of [c], with the room the tallest drawing of the first row
  /// of any of its grids needs ([headroomOf]), the same over every grid so
  /// that two stay level.
  GridHeadroom.forCase(
    CaseDef c,
    int grid, {
    required this.child,
    super.key,
    this.numbers = true,
  }) : grid = c.grids[grid],
       share = headroomOf(c, Art.loaded.value, numbers: numbers);

  final GridDef grid;
  final double share;
  final bool numbers;
  final Widget child;

  /// The room left above a grid of [grid] given [box], for a rise of
  /// [share] of a square.
  static double roomOf(
    GridDef grid,
    BoxConstraints box,
    double share, {
    bool numbers = true,
  }) {
    if (share <= 0) return 0;
    double cellAt(double height) =>
        GridGeometry(grid, Size(box.maxWidth, height), numbers: numbers).cell;
    if (!box.maxHeight.isFinite) return share * cellAt(double.infinity);
    // The grid's height less the room, whose size follows from the
    // grid's square: a few steps settle it.
    var height = box.maxHeight;
    for (var n = 0; n < 6; n++) {
      height = math.max(0, box.maxHeight - share * cellAt(height));
    }
    return box.maxHeight - height;
  }

  @override
  Widget build(BuildContext context) {
    if (share <= 0) return child;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints box) => Padding(
        padding: EdgeInsets.only(
          top: roomOf(grid, box, share, numbers: numbers),
        ),
        child: child,
      ),
    );
  }
}
