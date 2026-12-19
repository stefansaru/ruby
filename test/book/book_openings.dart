// The doors and windows of a book's chapter, as the board draws them in its
// walls (owner, 2026-12-19, on the draft book's "What you will see" page:
// "Windows and doors should be shown inside the walls, in a small sub
// section of their own. Latest pictures of objects/windows/doors must be
// used, not old drawings"). Each picture is a piece of a real map of the
// chapter, cut round one of its openings: the board's own drawing, in the
// place's own wall, never a drawing of its own. Until 2026-12-19 the page
// showed objects/door, door_open and window, the board's fallbacks, among
// the objects nobody can be on.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/grid_geometry.dart';

/// The three kinds of opening the page shows, in its order, by their
/// glossary ids (GEN-097: a door open or closed).
const List<String> openingIds = <String>['closeddoor', 'opendoor', 'window'];

/// The glossary id of [o]'s kind.
String openingId(Opening o) => !o.isDoor
    ? 'window'
    : o.closed
    ? 'closeddoor'
    : 'opendoor';

/// One opening of a case to cut out, with the piece of its map that shows
/// it and how well that piece shows it alone.
class OpeningCut {
  const OpeningCut(this.c, this.opening, this.cut, this.score);
  final CaseDef c;
  final Opening opening;

  /// In logical pixels of the map drawn 1100 wide (`openingCut`).
  final Rect cut;

  /// Higher is better; below zero, an object stands on a square the
  /// opening joins.
  final int score;
}

/// The piece of [c]'s map, drawn [width] logical pixels wide, round [o]: a
/// square and a fifth along the wall, three quarters of a square on the
/// wall's side (the walls stand above their line, owner 2026-12-18, "C")
/// and a little over half a square on the other. A wall that runs down is
/// cut standing. The best piece holds no object on the two squares the
/// opening joins, lies in a wall across (as the page reads a door) and
/// inside the board. The map is drawn as a scene (`CaseGrid.scene`): no
/// name's tab, which would put a word of one language in the picture and
/// hangs from the walls, by the doors (2026-12-19: with the tabs, the train,
/// the camp, the cats' farm and the winter town had no closed door clear of
/// one), and the lines between the squares faint.
OpeningCut openingCut(CaseDef c, Opening o, {double width = 1100}) {
  var at = o.cell;
  var side = o.side;
  // The opening as the top or left side of a square where it can be: a
  // wall stands on the line above its square.
  final across = c.neighbor(at, side);
  if (across >= 0 && (side == Side.south || side == Side.east)) {
    at = across;
    side = side == Side.south ? Side.north : Side.west;
  }
  final x = c.cells[at];
  final grid = c.grids[x.grid];
  final g = GridGeometry(grid, Size(width, double.infinity));
  final r = g.rectOf(x.row, x.col);
  final s = g.cell;
  var cut = switch (side) {
    Side.north => Rect.fromLTRB(
      r.left - 0.2 * s,
      r.top - 0.75 * s,
      r.right + 0.2 * s,
      r.top + 0.55 * s,
    ),
    Side.south => Rect.fromLTRB(
      r.left - 0.2 * s,
      r.bottom - 0.75 * s,
      r.right + 0.2 * s,
      r.bottom + 0.3 * s,
    ),
    Side.west => Rect.fromLTRB(
      r.left - 0.55 * s,
      r.top - 0.2 * s,
      r.left + 0.55 * s,
      r.bottom + 0.2 * s,
    ),
    Side.east => Rect.fromLTRB(
      r.right - 0.55 * s,
      r.top - 0.2 * s,
      r.right + 0.55 * s,
      r.bottom + 0.2 * s,
    ),
  };
  // Across, within the board's columns: the margin holds the row numbers
  // and the board's dark outline (2026-12-19, the first sheet of pieces).
  // Down, within its rows. Up, into the margin, where a top wall stands.
  final left = g.rectOf(0, 0).left;
  final right = g.rectOf(0, grid.cols - 1).right;
  final edge = cut.left < left || cut.right > right;
  cut = Rect.fromLTRB(
    math.max(left, cut.left),
    math.max(0, cut.top),
    math.min(right, cut.right),
    math.min(g.rectOf(grid.rows - 1, 0).bottom, cut.bottom),
  );
  var score = edge ? -3 : 0;
  if (side == Side.north || side == Side.south) score += 4;
  final other = c.neighbor(at, side);
  // On the board's top edge the map shows only the foot of the top wall,
  // the opening's frame cut by the picture's edge (2026-12-19, the Home's
  // window).
  if (other < 0) score -= 8;
  // An object on the square in front of the wall rises over the opening;
  // one on the square behind it is drawn before the wall, mostly hidden.
  if (c.cells[at].kind >= 0) score -= 20;
  if (other >= 0 && c.cells[other].kind >= 0) score -= 2;
  return OpeningCut(c, o, cut, score);
}

/// [child], a map drawn [width] wide, cut to [cut].
class CutView extends StatelessWidget {
  const CutView({
    required this.cut,
    required this.width,
    required this.child,
    super.key,
  });

  final Rect cut;
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: cut.width,
    height: cut.height,
    child: ClipRect(
      child: OverflowBox(
        alignment: Alignment.topLeft,
        minWidth: width,
        maxWidth: width,
        minHeight: 0,
        maxHeight: double.infinity,
        child: Transform.translate(
          offset: -cut.topLeft,
          child: SizedBox(width: width, child: child),
        ),
      ),
    ),
  );
}
