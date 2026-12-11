/// The magnifying glass and the find under it, as plain sums of a
/// square's place and size (APP-GAM-016, APP-GAM-015): where the glass
/// lies, how large it is, how the find is drawn under its lens. Taken out
/// of `case_grid.dart` on 2026-12-11 (that file keeps under 2000 lines),
/// which exports it.
library;

import 'dart:math' as math;

import 'package:flutter/painting.dart';

import 'art.dart' show Art;
import 'case_grid.dart' show GridGeometry, boardWallShare, discShare, headShare;
import 'piece.dart' show thingShare;
import 'ui_art.dart';

/// Which way the handle of the magnifying glass points from the square at
/// [row], [col] of a grid of [rows] by [cols]: away from the nearest edge
/// or corner (owner, 2026-12-03, problem 46; APP-GAM-016). Across: east
/// (1) in the left half, west (-1) in the right half; down: south (1) in
/// the top half, north (-1) in the bottom half. The very middle column or
/// row, on a grid of an odd size, takes east or south: the way the drawing
/// lies (the agent's decision).
(int, int) glassWay(int row, int col, int rows, int cols) {
  int away(int i, int n) => 2 * i + 1 > n ? -1 : 1;
  return (away(col, cols), away(row, rows));
}

/// [glassWay], but turned away from a square where someone stands (owner,
/// 2026-12-09, R48: the handle covered the finder's face; APP-GAM-016):
/// the handle lies over the square across the corner it points to; when
/// [taken] says someone stands there, the first other way, mirrored across
/// then down then both, whose square is on the grid and free. When none
/// is, the way of [glassWay].
(int, int) glassWayClear(
  int row,
  int col,
  int rows,
  int cols,
  bool Function(int r, int k) taken,
) {
  final (dx, dy) = glassWay(row, col, rows, cols);
  for (final (x, y) in <(int, int)>[
    (dx, dy),
    (-dx, dy),
    (dx, -dy),
    (-dx, -dy),
  ]) {
    final r = row + y;
    final k = col + x;
    if (r < 0 || k < 0 || r >= rows || k >= cols) continue;
    if (!taken(r, k)) return (x, y);
  }
  return (dx, dy);
}

/// The middle of the lens of the glass over the square at [row], [col]:
/// the middle of the square (owner, 2026-12-04, problem 68: "please center
/// the magnifying glass"; APP-GAM-016). Until then it was moved inward at
/// the edge; now the glass is drawn smaller there ([glassFit]).
Offset glassCentre(GridGeometry g, int row, int col) =>
    g.rectOf(row, col).center;

/// How large the glass over the square at [row], [col] may be, 1 at most:
/// just small enough for its ring to stay inside the outer edge of the
/// grid's outer wall with its lens centred on the square (APP-GAM-016,
/// 2026-12-04; about 0.82 in a corner).
double glassFit(GridGeometry g, int row, int col) {
  final centre = glassCentre(g, row, col);
  final half = g.cell * boardWallShare / 2;
  final board = Rect.fromLTWH(
    g.margin,
    g.margin,
    g.grid.cols * g.cell,
    g.grid.rows * g.cell,
  ).inflate(half);
  final room = <double>[
    centre.dx - board.left,
    board.right - centre.dx,
    centre.dy - board.top,
    board.bottom - centre.dy,
  ].reduce(math.min);
  return math.min(1, room / (g.cell * UiArt.glassRing));
}

/// How large the glass of the solved board is at [t] (0 to 1, eased) of
/// its arrival, from [from] (APP-GAM-016, owner 2026-12-04: "move it
/// slowly so that when it zooms in the object zooms out").
double glassArriving(double t, double from) => from + (1 - from) * t;

/// How much larger than its square's share the find is drawn under the
/// lens at [t] of the glass's arrival: from twice down to [findMagnified],
/// on the glass's clock (APP-GAM-016, 2026-12-04).
double findZoom(double t) => 2 + (findMagnified - 2) * t;

/// How magnified the find lies under the lens of the solved board.
const double findMagnified = 1.2;

/// How large the glass is when it starts to arrive over a find it was not
/// already over: a quarter of its size.
const double glassArriveFrom = 0.25;

/// The wave of one slow pulse of the found piece at [t] (0 to 1 of the
/// pulse): 0 at rest, 1 at the top of the pulse, and back.
double pulseWave(double t) => 0.5 - 0.5 * math.cos(t * 2 * math.pi);

/// How much the found piece grows at the top of its pulse: a twelfth.
const double findPulse = 0.08;

/// How much the glass of the solved board shrinks at the top of the find's
/// pulse (owner, 2026-12-04, problem 75: "the magnifying glass should be
/// pulsating too in opposite direction from the object"; APP-GAM-016).
const double glassPulse = 0.04;

/// How large the found piece is at [t] of its pulse.
double findSwell(double t) => 1 + findPulse * pulseWave(t);

/// How large the glass of the solved board is at [t] of the find's pulse:
/// smaller while the find is larger, on the same clock.
double glassBreath(double t) => 1 - glassPulse * pulseWave(t);

/// What is left of the clear lens round the find: its corners stay this
/// far inside the lens, so that none touches the ring.
const double lensMargin = 0.94;

/// How far the visible drawing of a find reaches from its middle, as a
/// share of the radius it is drawn at: half the diagonal of [box] (the
/// visible part, in shares of the drawing, [Art.figureBox]) in the square
/// a thing is drawn in ([thingShare]); a drawing not measured counts whole.
/// A head or a lettered disc ([thing] false) is round: its radius.
double findReach(Rect? box, {required bool thing}) {
  if (!thing) return 1;
  final b = box ?? const Rect.fromLTRB(0, 0, 1, 1);
  return thingShare * math.sqrt(b.width * b.width + b.height * b.height);
}

/// The radius the find is drawn at under the lens of the solved board, at
/// rest and arrived (owner, 2026-12-04, problem 75: "The feather toy
/// doesn't fit inside the magnifying glass"; APP-GAM-016): magnified
/// ([findMagnified]) as long as its visible drawing ([reach]), at the top
/// of its pulse, stays inside the clear lens of the glass at the bottom of
/// its own, [fit] of its size ([glassFit]); smaller when it would not.
/// [share] is the piece's share of its square ([headShare], [discShare]).
double findUnderLens({
  required double cell,
  required double share,
  required double reach,
  required double fit,
}) {
  final magnified = cell * share / 2 * findMagnified;
  final room = cell * UiArt.glassClear * fit * (1 - glassPulse) * lensMargin;
  return math.min(magnified, room / (reach * (1 + findPulse)));
}

/// How far a thing drawn at [radius] is moved so that the middle of its
/// visible part ([box], shares of the drawing) is the middle of its
/// circle: under the lens the find is centred by what shows of it.
Offset findShift(Rect? box, double radius) {
  if (box == null) return Offset.zero;
  final side = 2 * radius * thingShare;
  return (const Offset(0.5, 0.5) - box.center) * side;
}

/// How much larger a placed piece is drawn at [t] (0 to 1) of a run of
/// [pulses] pulses: up to a sixth, back to nothing between pulses and at
/// the end (owner, 2026-12-03; APP-GAM-015).
double placeSwell(double t, int pulses) {
  final s = math.sin(math.pi * pulses * t.clamp(0, 1));
  return 0.17 * s * s;
}
