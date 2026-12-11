import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';

import '../data/periods.dart';
import '../data/settings.dart'
    show WindowWall, plankBridgeKinds, windowSeatKinds;
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/session.dart';
import '../engine/wording.dart' show Mode, NameKind, Wording, findOf, words;
import '../theme/faces.dart';
import '../theme/palette.dart';
import 'anchors.dart';
import 'area_tabs.dart';
import 'art.dart';
import 'board_motion.dart';
import 'facing.dart';
import 'grid_light.dart';
import 'ink.dart';
import 'piece.dart';
import 'ui_art.dart';

// The tabs of the area names, for a test that taps one (APP-UX-026), and
// the motions of the board, for the screen that runs them (APP-UX-020).
export 'area_tabs.dart';
export 'board_motion.dart';

/// Walls, the tabs that carry the area names on them and the crosses: the
/// ink of the board, one theme colour ([boardInk]).
const Color _wallColor = boardInk;

/// The face of everything written on a map for a printed page: the books
/// are drawn off the phone with a face of their own
/// (`test/book/book_test.dart` loads it under this name).
const String paperFace = 'Roboto';

/// Straight long objects drawn thinner than the 0.95 of a square every other
/// is drawn, squeezed across with their length unchanged: the kind's name to
/// its depth as a share of a square. The long bench (owner, 2026-12-06,
/// problem 99, of its third drawing, `input/new30`, still 0.68 to 0.79 of a
/// square deep where two fifths were asked: ruled "Keep, draw it thinner",
/// no more art rounds; APP-UX-013, docs/Art.md 12.55).
const Map<String, double> drawnDepth = <String, double>{'long bench': 0.45};

/// Where the squares of one grid are inside a box: square cells, and with
/// [numbers] a narrow margin on all four sides for the numbers of the
/// columns and rows (owner, 2026-12-01; APP-UX-010). Without numbers
/// there is no margin and the grid fills the box.
///
/// Everything that needs to know where a square is asks here: the
/// painter, the taps, the lit squares of a walkthrough, the tests.

class GridGeometry {
  GridGeometry(this.grid, Size size, {this.numbers = true})
    : cell = _cell(grid, size, numbers);

  /// The margin, as a share of a square, round a grid of [grid]'s size:
  /// room for a number of one pixel of the Tiny face per art pixel
  /// ([tinyShare], APP-UX-019) and a pixel of air each side, beside half
  /// the wall: 0.255 of a square for one digit, and 0.31 when a
  /// number has two (grids of ten and more). (0.22 until 2026-12-04,
  /// when the numbers were smaller.)
  static double edgeOf(GridDef grid) =>
      math.max(grid.rows, grid.cols) >= 10 ? 0.31 : 0.255;

  /// The least the margin is, in logical pixels: on a grid of twelve by
  /// twelve on a phone a fifth of a square would not hold a number that
  /// can be read.
  static const double minMargin = 10;

  /// The least size of the numbers and the area names: what the least
  /// margin held until 2026-12-04 (0.82 of it). On a grid of ten and more
  /// on a phone a pixel of the face at [tinyShare] would draw them
  /// smaller than they were (APP-UX-019).
  static const double leastNumber = 8.2;

  /// The numbers' size round this grid ([numberSizeOf]).
  double get numberSize => numberSizeOf(cell);

  final GridDef grid;
  final bool numbers;
  final double cell;

  /// The margin's share of a square round this grid ([edgeOf]).
  double get edge => edgeOf(grid);

  static double _cell(GridDef grid, Size size, bool numbers) {
    final edge = edgeOf(grid);
    double fit(double extent, int n) {
      if (!extent.isFinite) return double.infinity;
      if (!numbers) return extent / n;
      final cell = extent / (n + 2 * edge);
      return cell * edge >= minMargin ? cell : (extent - 2 * minMargin) / n;
    }

    final across = fit(size.width, grid.cols);
    final down = fit(size.height, grid.rows);
    final cell = across < down ? across : down;
    // No room at all, or no limit at all: any size will do.
    if (!cell.isFinite) return 40;
    return cell < 1 ? 1 : cell;
  }

  double get margin {
    if (!numbers) return 0;
    final m = cell * edge;
    return m < minMargin ? minMargin : m;
  }

  /// The box the grid takes with its margins.
  Size get size =>
      Size(2 * margin + grid.cols * cell, 2 * margin + grid.rows * cell);

  Rect rectOf(int row, int col) =>
      Rect.fromLTWH(margin + col * cell, margin + row * cell, cell, cell);

  /// The cell index under [at], or -1.
  int cellAt(Offset at) {
    if (at.dx < margin || at.dy < margin) return -1;
    final col = ((at.dx - margin) / cell).floor();
    final row = ((at.dy - margin) / cell).floor();
    if (row < 0 || col < 0 || row >= grid.rows || col >= grid.cols) return -1;
    return grid.cellAt[row][col];
  }
}

/// Art pixels across a square of the grid: the pixel of the coarsest
/// drawings, the first-class facing seats, measured on 2026-12-04
/// (`tool/pixel_pass.py measure`; APP-UX-019).
const double artPixelsPerSquare = 34;

/// A pixel of the Tiny face ([tinyFace]) is an eighth of its size: its
/// capitals are five pixels of 128 units on an em of 1024.
const double tinyPixelsPerEm = 8;

/// The size of the Tiny face, as a share of a square, at which one of its
/// pixels is one art pixel (owner, 2026-12-04, problem 65: "the pixel
/// size of the font and of the numbers in the row and column margins ...
/// as well as the area names"; APP-UX-019): 8/34, 0.235.
const double tinyShare = tinyPixelsPerEm / artPixelsPerSquare;

/// The size of the numbers round a grid of squares of [cell]: one Tiny
/// pixel to an art pixel, never less than [GridGeometry.leastNumber]
/// (APP-UX-019). 0.18 of a square until 2026-12-04.
double numberSizeOf(double cell) =>
    math.max(cell * tinyShare, GridGeometry.leastNumber);

/// The size of the names on the tabs of the areas of [g]: the numbers'
/// size, one Tiny pixel to an art pixel (owner, 2026-12-04: "+38%, on the
/// pixel grid"; APP-UX-019), and so never smaller than the numbers
/// (owner, 2026-12-02: on a grid of ten and more the names were too small
/// to read). A sixth of a square until 2026-12-04.
double tabFontOf(GridGeometry g) => numberSizeOf(g.cell);

/// How opaque the tab of an area's name is: the floor and any object show
/// through (owner, 2026-12-02, "e.g. 35% opacity"; at first only over an
/// object, and the same day on every tab: "all the area tags shown on the
/// grid should be semi-transparent, not just some of them").
const double tabSeeThrough = 0.35;

/// How opaque the tab is on a printed page ([CaseGrid.solidTabs]): half,
/// the owner's ruling of 2026-12-10 (TODO 312, "slightly more
/// transparency"; solid from 2026-12-02 until then).
const double tabPrinted = 0.5;

/// The edge of the white name on a see-through tab: the wall's colour a
/// little under a pixel out in eight directions, so that every stroke of
/// a letter has a dark side whatever floor shows through (APP-UX-008).
const List<Shadow> tabNameEdge = <Shadow>[
  Shadow(color: _wallColor, offset: Offset(0.8, 0)),
  Shadow(color: _wallColor, offset: Offset(-0.8, 0)),
  Shadow(color: _wallColor, offset: Offset(0, 0.8)),
  Shadow(color: _wallColor, offset: Offset(0, -0.8)),
  Shadow(color: _wallColor, offset: Offset(0.6, 0.6)),
  Shadow(color: _wallColor, offset: Offset(-0.6, 0.6)),
  Shadow(color: _wallColor, offset: Offset(0.6, -0.6)),
  Shadow(color: _wallColor, offset: Offset(-0.6, -0.6)),
];

/// What a hint shows on a grid at one of its steps (APP-GAM-006): where
/// one person can still be, what the step rules out, and what it speaks
/// of. Made by the screen from a step of the engine's `HintWalk`; the
/// grid draws it and decides nothing.
class GridMarks {
  const GridMarks({
    required this.letter,
    this.left = const <int>{},
    this.removed = const <int>{},
    this.lines = const <(int, bool, int)>[],
    this.objects = const <int>{},
    this.others = const <String, Set<int>>{},
    this.gone = const <String, Set<int>>{},
    this.squares = const <int>{},
    this.areas = const <int>{},
    this.spot,
  });

  /// The letter on the marks: the person the hint is about.
  final String letter;

  /// The squares still possible: one mark each, black while there are
  /// several and green when there is one.
  final Set<int> left;

  /// The squares this step takes away: a faint mark struck through.
  final Set<int> removed;

  /// (grid, isRow, index) of the rows and columns lit from end to end.
  final List<(int, bool, int)> lines;

  /// The squares of the objects the step names: ringed.
  final Set<int> objects;

  /// Somebody else the step rests on, by their letter, with the squares
  /// still possible for them: small pale marks in a corner of each.
  final Map<String, Set<int>> others;

  /// Squares of somebody else this step takes away, by their letter: small
  /// struck marks in a corner (owner, 2026-12-01: one step per statement,
  /// everyone it rules out at once, each mark with its letter).
  final Map<String, Set<int>> gone;

  /// Single squares the step speaks of, lit like a line (owner,
  /// 2026-12-01, problem 26: "highlight it").
  final Set<int> squares;

  /// The areas the step speaks of, by index: lit, with their outline.
  final Set<int> areas;

  /// The square of a wrong placement the hint is about: framed.
  final int? spot;
}

/// The thin lines between the squares, over the floor tiles and under the
/// walls and the objects: dark grey, so that they show on every floor,
/// snow and ice too (owner, 2026-12-03, problem 51; APP-UX-008).
const Color gridLineColor = Color(0xFF4A4A4A);

/// How thick the lines between the squares are: a sixtieth of a square,
/// never under one pixel.
double gridLineWidth(double cell) => math.max(1, cell / 60);

/// How large a drawn piece (a head, a thing to find) is: 90% of its
/// square, on a bare floor and on an object alike (owner, 2026-12-03,
/// problem 47). A letter's disc is 0.6 of the square.
const double headShare = 0.9;
const double discShare = 0.6;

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
  final half = g.cell * _GridPainter.wallShare / 2;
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

/// One grid of a case. Reports taps on squares.
///
/// With the art loaded ([Art.loaded]) a square shows its area's floor, its
/// object's drawing and people as heads in a ring, or as lettered discs
/// when [heads] is off. Whatever has no drawing, and everything while the
/// art is not loaded, is drawn as a placeholder shape: a colour per area,
/// objects as labelled tiles, people as lettered discs. A placed piece is
/// green or red with a badge (`paintPiece`, APP-GAM-015).
///
/// A long or cornered object (a bed, a fence, a corner sofa) is two or
/// three squares of one object in the case (`Cell.instance`), drawn once
/// over all of them: with the drawing made for the way it lies, in one of
/// its variants, or with its first drawing turned ([Art.long]).
///
/// The widget is as large as its grid: it takes the largest square cells
/// that fit the room it is given ([GridGeometry]).
class CaseGrid extends StatelessWidget {
  const CaseGrid({
    required this.session,
    required this.gridIndex,
    required this.onTapCell,
    this.mode = Mode.detective,
    this.onPaper = false,
    this.solidTabs = false,
    this.heads = true,
    this.numbers = true,
    this.marks,
    this.pulse,
    this.glass = -1,
    this.glassPop,
    this.glassArrive,
    this.arriveFrom = 1,
    this.target = -1,
    this.targetPulse,
    this.steady = false,
    this.placed = -1,
    this.placedPulses = 2,
    this.placedPulse,
    this.onLongPressCell,
    this.onLongPressMoveCell,
    this.onLongPressEnd,
    this.onTapAreaName,
    this.joined,
    this.boardIn,
    this.celebrate,
    super.key,
  });

  /// The board being drawn, from 0 to 1 of its [BoardEntrance.total]
  /// (APP-UX-020: floors and walls sweep in, objects fly in from the
  /// nearest edge). Null or 1: drawn.
  final Animation<double>? boardIn;

  /// The solved celebration, from 0 to 1 of [Celebration.total]: sparkles
  /// (snow, paw prints) burst from the find. Null: none.
  final Animation<double>? celebrate;

  /// The side on which this grid meets the other grid of a two-grid case,
  /// whose rows are the same: the row numbers between the two are shown
  /// once, centred in the gap (owner, 2026-12-02; APP-UX-010). [Side.east]:
  /// this grid draws them, centred on the right edge of its box, which
  /// the screen puts against the other grid's box; [Side.west]: this grid
  /// draws none on its left. Null: numbers on both sides.
  final Side? joined;

  /// A long press on a square (APP-GAM-017: the player's own cross). Null:
  /// a long press does nothing. A tap is reported at once whether or not
  /// this is given: a tap ends before a press is long.
  final ValueChanged<int>? onLongPressCell;

  /// The finger of a long press moved over a square (APP-GAM-017: a
  /// stroke of crosses); reported for every move, the same square again
  /// too. Null: moving does nothing.
  final ValueChanged<int>? onLongPressMoveCell;

  /// The finger of a long press came up, or the press was given up: the
  /// stroke is over.
  final VoidCallback? onLongPressEnd;

  /// A tap on the tab of an area's name ([areaTabAt]), with the area: true
  /// when the screen took it (APP-UX-026: the rules that keep somebody out
  /// of the room), false to let it fall to the square under the tab. Null:
  /// every tap is a tap on a square.
  final bool Function(int area)? onTapAreaName;

  /// The square the magnifying glass is over, or -1 (APP-GAM-016). The
  /// screen says when; the session says which square.
  final int glass;

  /// How large the glass is, from 0 (not there) to 1; a little over 1 on
  /// its way in. Null: full size.
  final Animation<double>? glassPop;

  /// The arrival of the glass over the find of a solved board, from 0 to 1
  /// (eased): the glass grows from [arriveFrom] to its size while the find
  /// zooms from twice its size to [findMagnified] (APP-GAM-016, owner
  /// 2026-12-04). Null: arrived.
  final Animation<double>? glassArrive;

  /// How large the glass is when it starts to arrive: 1 when the idle
  /// glass was already over the square, else [glassArriveFrom].
  final double arriveFrom;

  /// The person who pulses slowly once the case is solved: the piece the
  /// glass found. -1 for nobody.
  final int target;

  /// Runs from 0 to 1 once per pulse of [target].
  final Animation<double>? targetPulse;

  /// The device asks for no animations: [target] does not pulse; it lies
  /// still under the glass of the solved board (no ring since 2026-12-03,
  /// APP-GAM-016).
  final bool steady;

  /// The person just placed, who swells and settles [placedPulses] times
  /// while [placedPulse] runs from 0 to 1 (owner, 2026-12-03; APP-GAM-015:
  /// twice on their square, once on a wrong one). -1 for nobody.
  final int placed;
  final int placedPulses;
  final Animation<double>? placedPulse;

  /// A map for a printed page: no crosses, nobody ringed as selected and
  /// no green or red, which are helps for someone playing on the screen.
  final bool onPaper;

  /// The tabs of the area names as printed ([tabPrinted], half opaque;
  /// owner, 2026-12-10, TODO 312: "slightly more transparency"), not as
  /// see-through as on the screen ([tabSeeThrough]). Solid ink from
  /// 2026-12-02 (the agent's decision: the thin edge of a white name is
  /// lost in print) until then. Apart from [onPaper], which also changes
  /// the faces.
  final bool solidTabs;

  /// People as heads (true) or as letters.
  final bool heads;

  /// The numbers of the columns and rows round the grid.
  final bool numbers;

  /// The marks of a hint's step, or null when no hint is open.
  final GridMarks? marks;

  /// Runs from 0 to 1 while the one green mark of a hint pulses; null or
  /// stopped, the mark is still.
  final Animation<double>? pulse;

  final CaseSession session;
  final int gridIndex;
  final ValueChanged<int> onTapCell;

  /// The story being told: it picks the tokens (people, or cats and a mouse).
  final Mode mode;

  @override
  Widget build(BuildContext context) {
    final grid = session.c.grids[gridIndex];
    return LayoutBuilder(
      builder: (context, box) {
        final geometry = GridGeometry(grid, box.biggest, numbers: numbers);
        return SizedBox.fromSize(
          size: geometry.size,
          child: GestureDetector(
            onTapUp: (details) {
              final at = details.localPosition;
              // A tap on an area's name goes to the screen first; a name
              // it has nothing to say of is the square under it, as
              // before (APP-UX-026).
              if (onTapAreaName != null && !onPaper) {
                final area = areaTabAt(
                  session.c,
                  geometry,
                  tinyFace,
                  at,
                  pos: session.pos,
                );
                if (area >= 0 && onTapAreaName!(area)) return;
              }
              final cell = geometry.cellAt(at);
              if (cell >= 0) onTapCell(cell);
            },
            onLongPressStart: onLongPressCell == null
                ? null
                : (details) {
                    final cell = geometry.cellAt(details.localPosition);
                    if (cell >= 0) onLongPressCell!(cell);
                  },
            // The finger held down and moved: every square it passes
            // (APP-GAM-017, owner, 2026-12-02).
            onLongPressMoveUpdate: onLongPressMoveCell == null
                ? null
                : (details) {
                    final cell = geometry.cellAt(details.localPosition);
                    if (cell >= 0) onLongPressMoveCell!(cell);
                  },
            onLongPressEnd: onLongPressEnd == null
                ? null
                : (_) => onLongPressEnd!(),
            onLongPressCancel: onLongPressEnd,
            child: ValueListenableBuilder<Art?>(
              valueListenable: Art.loaded,
              builder: (context, art, _) => CustomPaint(
                size: geometry.size,
                painter: _GridPainter(
                  session,
                  gridIndex,
                  geometry,
                  onPaper ? -1 : session.selected,
                  List<int>.of(session.pos),
                  Set<int>.of(session.notes),
                  Theme.of(context).colorScheme.onSurface,
                  art,
                  mode,
                  crosses: !onPaper,
                  // On paper a person is a letter: a ring of colour
                  // says nothing in a printed book.
                  heads: heads && !onPaper,
                  onPaper: onPaper,
                  solidTabs: solidTabs,
                  marks: onPaper ? null : marks,
                  pulse: pulse,
                  // On paper too: the books' solved maps lay the glass
                  // over the find (owner, 2026-12-10, TODO 297); none
                  // there until that day.
                  glass: glass,
                  glassPop: glassPop,
                  glassArrive: glassArrive,
                  arriveFrom: arriveFrom,
                  target: onPaper ? -1 : target,
                  targetPulse: targetPulse,
                  steady: steady,
                  placed: onPaper ? -1 : placed,
                  placedPulses: placedPulses,
                  placedPulse: placedPulse,
                  joined: joined,
                  boardIn: onPaper ? null : boardIn,
                  celebrate: onPaper ? null : celebrate,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter(
    this.session,
    this.gridIndex,
    this.g,
    this.selected,
    this.pos,
    this.notes,
    this.ink,
    this.art,
    this.mode, {
    this.crosses = true,
    this.heads = true,
    this.onPaper = false,
    this.solidTabs = false,
    this.marks,
    this.pulse,
    this.glass = -1,
    this.glassPop,
    this.glassArrive,
    this.arriveFrom = 1,
    this.target = -1,
    this.targetPulse,
    this.steady = false,
    this.placed = -1,
    this.placedPulses = 2,
    this.placedPulse,
    this.joined,
    this.boardIn,
    this.celebrate,
  }) : misplaced = <bool>[
         for (var p = 0; p < pos.length; p++) session.misplaced(p),
       ],
       super(
         repaint: Listenable.merge(<Listenable?>[
           pulse,
           glassPop,
           glassArrive,
           targetPulse,
           placedPulse,
           boardIn,
           celebrate,
         ]),
       );

  final int glass;
  final Animation<double>? glassPop;

  /// See [CaseGrid.glassArrive] and [CaseGrid.arriveFrom].
  final Animation<double>? glassArrive;
  final double arriveFrom;
  final int target;
  final Animation<double>? targetPulse;
  final bool steady;

  /// See [CaseGrid.placed].
  final int placed;
  final int placedPulses;
  final Animation<double>? placedPulse;

  /// See [CaseGrid.joined].
  final Side? joined;

  /// See [CaseGrid.boardIn] and [CaseGrid.celebrate].
  final Animation<double>? boardIn;
  final Animation<double>? celebrate;

  /// The turns of the objects as the board is drawn.
  late final BoardEntrance _entrance = BoardEntrance.of(session.c);

  final bool crosses;
  final bool heads;
  final bool onPaper;
  final bool solidTabs;
  final GridMarks? marks;
  final Animation<double>? pulse;

  /// Who stands on a wrong square, as the session says.
  final List<bool> misplaced;

  /// The faces of what is written on the grid.
  String get _letters => onPaper ? paperFace : gridFace;
  String get _small => onPaper ? paperFace : tinyFace;

  /// The language the names on the grid were written in: another
  /// language is another picture.
  final Wording wording = words;

  final CaseSession session;
  final int gridIndex;
  final GridGeometry g;
  final int selected;
  final List<int> pos;

  /// The squares the player has crossed (APP-GAM-017), as they were when
  /// this painter was made.
  final Set<int> notes;
  final Color ink;
  final Art? art;
  final Mode mode;

  static final Paint _picture = Paint()..filterQuality = artFilter;

  void _image(Canvas canvas, ui.Image image, Rect into) => canvas.drawImageRect(
    image,
    Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
    into,
    _picture,
  );

  /// The square beside (row + dr, col + dc) when it is part of the same
  /// object as [x], else null.
  bool _sameObject(Cell x, int dr, int dc) {
    final grid = g.grid;
    final r = x.row + dr;
    final k = x.col + dc;
    if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
    final index = grid.cellAt[r][k];
    if (index < 0) return false;
    final y = session.c.cells[index];
    return x.instance != '.' && y.kind == x.kind && y.instance == x.instance;
  }

  /// The squares of the object each square is part of.
  late final Map<int, List<int>> _objects = <int, List<int>>{
    for (final group in objectsOf(session.c))
      for (final x in group) x: group,
  };

  /// Which drawing each object is shown with, by its first square.
  late final Map<int, int> _variants = variantsOf(session.c);

  /// The period of the case's place, whose drawings win over the shared
  /// ones (docs/Art.md 12.65).
  late final Period _period = periodOf(session.c.setting);

  /// The squares indoors, the wall shadows and the lights (APP-UX-037).
  late final GridLight _light = GridLight.of(session.c);

  /// Draws the object of square [x] from the art. False when there is no
  /// drawing for it, so the caller draws the placeholder tile.
  bool _object(Canvas canvas, Cell x, Rect rect) {
    final name = session.c.kinds[x.kind].name;
    final cell = g.cell;
    final group = _objects[x.index]!;
    if (group.length > 1) {
      final cells = <Cell>[for (final i in group) session.c.cells[i]];
      final way = lieOf(<(int, int)>[for (final y in cells) (y.row, y.col)]);
      // Same-kind objects of a room, and touching ones, alternate their
      // drawings (APP-UX-013).
      // A diving board's plate on the pool's edge (GEN-050).
      final long = art?.long(
        name,
        way,
        _variants[group.first]!,
        mirror: mirrorAlong(session.c, group),
        // Its back to the nearer wall (APP-UX-016).
        back: (String d) => mirrorBack(session.c, group, d),
        period: _period,
      );
      if (long == null) return false;
      // Drawn once, from its first square, over all of them.
      if (group.first != x.index) return true;
      var box = rect;
      for (final y in cells) {
        box = box.expandToInclude(g.rectOf(y.row, y.col));
      }
      // A drawing made for this way is laid as it is; the first drawing
      // of the object (lying across, or with its empty quarter at the top
      // right) is turned to it.
      final turned = long.turns.isOdd;
      final across = way.corner ? cell * 1.94 : cell * (group.length - 0.1);
      final deep = cell * (drawnDepth[name] ?? 0.95);
      final size = way.corner
          ? Size(across, across)
          : (way == Lie.h || turned)
          ? Size(across, deep)
          : Size(deep, across);
      // Only on its own squares: the empty quarter of a corner object is
      // another square, which may hold something else (owner, 2026-12-02,
      // a towel drawn over a corner bench's edge).
      final own = Path();
      for (final y in cells) {
        own.addRect(g.rectOf(y.row, y.col));
      }
      // A window seat laid onto its wall (APP-UX-016, owner 2026-12-06):
      // moved until the couch's back touches the wall line, its window
      // drawn over the line and past it ("Spill past the wall").
      var centre = box.center;
      final onWall = windowSeatShift(session.c, group, long.name, wallShare);
      if (onWall != null) {
        final by = onWall.by * cell;
        final reach = onWall.reach * cell;
        final (Offset move, Rect strip) = switch (onWall.wall) {
          WindowWall.top => (
            Offset(0, -by),
            Rect.fromLTRB(box.left, box.top - reach, box.right, box.top),
          ),
          WindowWall.left => (
            Offset(-by, 0),
            Rect.fromLTRB(box.left - reach, box.top, box.left, box.bottom),
          ),
          WindowWall.right => (
            Offset(by, 0),
            Rect.fromLTRB(box.right, box.top, box.right + reach, box.bottom),
          ),
        };
        centre += move;
        own.addRect(strip);
      }
      canvas
        ..save()
        ..clipPath(own)
        ..translate(centre.dx, centre.dy)
        ..rotate(long.turns * 1.5707963267948966)
        ..scale(long.flipX ? -1 : 1, long.flipY ? -1 : 1);
      _image(
        canvas,
        long.image,
        Rect.fromCenter(
          center: Offset.zero,
          width: size.width,
          height: size.height,
        ),
      );
      canvas.restore();
      return true;
    }
    // A plank bridge runs from bank to bank, snowy on ice (GEN-094).
    final plank = plankBridgeKinds.contains(name)
        ? art?.plankBridge(session.c, group.first)
        : null;
    if (plank != null) {
      _image(canvas, plank, rect);
      return true;
    }
    final single = art?.object(name, _variants[group.first]!, _period);
    if (single != null) {
      // Its back to the nearer wall (APP-UX-016): mirrored about the square.
      final turn = mirrorBack(
        session.c,
        group,
        art!.objectName(name, _variants[group.first]!, _period),
      );
      canvas
        ..save()
        ..translate(turn ? rect.left + rect.right : 0, 0)
        ..scale(turn ? -1 : 1, 1);
      _image(canvas, single, rect.deflate(cell * 0.06));
      canvas.restore();
      return true;
    }
    canvas
      ..save()
      ..clipRect(rect);
    final drawn = _wide(canvas, name, rect);
    canvas.restore();
    return drawn;
  }

  /// A long object on one square only (a hand-written case may have one;
  /// the generator never does): its whole drawing, small.
  bool _wide(Canvas canvas, String name, Rect rect) {
    final cell = g.cell;
    final wide = art?.wide(name, _period);
    if (wide == null) return false;
    _image(
      canvas,
      wide,
      Rect.fromCenter(
        center: rect.center,
        width: cell * 0.92,
        height: cell * 0.92 * wide.height / wide.width,
      ),
    );
    return true;
  }

  /// The numbers of the columns and rows round the grid (APP-UX-010). The
  /// ink of every number is the same distance from the outer edge of the
  /// grid's border on all four sides: half of what the margin leaves
  /// beside the ink of a digit's height, so that the numbers over and
  /// under the grid sit half-way between the edge of the box and the
  /// border, and those beside it as far from the border as those (owner,
  /// 2026-12-01: the numbers under the bottom row were "too close to the
  /// bottom border of the grid"). It is the ink that is placed, not the
  /// text box: Tiny5 draws its digits high in their box and at the left of
  /// it ([inkBox]). On paper the face is another and its box is centred.
  void _numbers(Canvas canvas) {
    final grid = g.grid;
    final cell = g.cell;
    final m = g.margin;
    final far = g.size;
    final size = g.numberSize;
    // The border's outer edge: the wall is drawn across the grid's edge.
    final room = m - cell * wallShare / 2;
    for (final (bool across, int count) in <(bool, int)>[
      (true, grid.cols),
      (false, grid.rows),
    ]) {
      for (var i = 0; i < count; i++) {
        final text = '${i + 1}';
        final painter = TextPainter(
          text: TextSpan(
            text: text,
            style: TextStyle(
              fontFamily: _small,
              fontSize: size,
              height: 1,
              color: ink,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final box = inkBox(painter, text, _small, size);
        // The gap between the ink and the border, the same on all sides:
        // what a number's height leaves of the room, halved.
        final gap = ((room - box.height) / 2).clamp(0.0, room);
        final along = m + (i + 0.5) * cell;
        final List<Offset> centres;
        if (across) {
          final y = room - gap - box.height / 2;
          centres = <Offset>[Offset(along, y), Offset(along, far.height - y)];
        } else {
          final x = room - gap - box.width / 2;
          centres = <Offset>[
            if (joined != Side.west) Offset(x, along),
            // Between two grids, once, in the middle of the gap: the
            // screen sets the two boxes edge to edge (owner, 2026-12-02).
            if (joined == Side.east)
              Offset(far.width, along)
            else
              Offset(far.width - room + gap + box.width / 2, along),
          ];
        }
        for (final at in centres) {
          painter.paint(canvas, at - box.center);
        }
        painter.dispose();
      }
    }
  }

  /// The doors and windows, each on its wall. One on the outer wall of
  /// the grid is set inward so that nothing of it reaches past the wall
  /// into the margin of the numbers (owner, 2026-12-02: a window covered
  /// the row number 4), and clipped at the wall's outer edge.
  void _openings(Canvas canvas) {
    final c = session.c;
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
    // The window the generator writes into a window seat's wall (GEN-080,
    // so that the seat counts as a window in a clue) is the one the seat's
    // own drawing shows: nothing more is drawn there (owner, 2026-12-10,
    // evening: "the seat's own drawn window is enough").
    final seatWindows = <(int, Side)>{};
    for (final group in objectsOf(c)) {
      if (!windowSeatKinds.contains(c.kinds[c.cells[group.first].kind].name)) {
        continue;
      }
      final side = switch (windowSeatWall(c, group)) {
        WindowWall.top => Side.north,
        WindowWall.left => Side.west,
        WindowWall.right => Side.east,
        null => null,
      };
      if (side == null) continue;
      for (final i in group) {
        seatWindows.add((i, side));
      }
    }
    for (final o in c.openings) {
      final x = c.cells[o.cell];
      if (x.grid != gridIndex) continue;
      if (!o.isDoor && seatWindows.contains((o.cell, o.side))) continue;
      var (a, b) = _edge(g.rectOf(x.row, x.col), o.side);
      // On the outer wall: inward by half a wall.
      final inward = switch (o.side) {
        Side.north when x.row == 0 => Offset(0, half),
        Side.south when x.row == grid.rows - 1 => Offset(0, -half),
        Side.west when x.col == 0 => Offset(half, 0),
        Side.east when x.col == grid.cols - 1 => Offset(-half, 0),
        _ => Offset.zero,
      };
      a += inward;
      b += inward;
      final bar = art?.object(o.isDoor ? 'door' : 'window', 0, _period);
      if (bar != null) {
        // The drawing lies left to right; turn it for a wall that runs down.
        final middle = Offset.lerp(a, b, 0.5)!;
        canvas
          ..save()
          ..translate(middle.dx, middle.dy);
        if (a.dx == b.dx) canvas.rotate(1.5707963267948966);
        _image(
          canvas,
          bar,
          Rect.fromCenter(
            center: Offset.zero,
            width: cell * 0.66,
            height: cell * 0.66,
          ),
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
              ? const Color(0xFFB7791F)
              : const Color(0xFF7CC4EE),
      );
    }

    canvas.restore();
  }

  /// How thick a wall is, as a share of a square.
  static const double wallShare = 0.09;

  /// A cross on square [index], in the ink of the board with a pale edge
  /// that keeps it readable on a dark floor: bold and small, in the middle
  /// of the square. The game's and the player's are the same (owner,
  /// 2026-12-03, problem 50; until then the player's was thinner and
  /// reached further).
  void _cross(Canvas canvas, int index) {
    final x = session.c.cells[index];
    if (x.grid != gridIndex) return;
    final cell = g.cell;
    final r = g.rectOf(x.row, x.col).deflate(cell * 0.36);
    final width = cell * 0.05;
    for (final colour in <Color>[
      if (art != null) const Color(0x99FFFFFF),
      _wallColor,
    ]) {
      final line = Paint()
        ..strokeWidth = colour == _wallColor ? width : width * 2
        ..strokeCap = StrokeCap.round
        ..color = colour;
      canvas
        ..drawLine(r.topLeft, r.bottomRight, line)
        ..drawLine(r.topRight, r.bottomLeft, line);
    }
  }

  void _text(
    Canvas canvas,
    String text,
    Offset centre,
    double size,
    Color color, {
    String? face,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: face ?? _small,
          fontSize: size,
          height: 1,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter
      ..paint(canvas, centre - Offset(painter.width / 2, painter.height / 2))
      ..dispose();
  }

  @override
  void paint(Canvas canvas, Size size) {
    // The board being drawn (APP-UX-020): only what the sweep has reached.
    final ms = _ms;
    final swept = ms.isInfinite ? 1.0 : _entrance.sweep(ms);
    if (swept < 1) {
      canvas
        ..save()
        ..clipPath(sweptPart(size, swept));
    }
    _paintAll(canvas, size, ms);
    if (swept < 1) canvas.restore();
  }

  /// Milliseconds into the drawing of the board, read at paint time (the
  /// painter repaints as [boardIn] runs); infinity once it is drawn.
  double get _ms => (boardIn?.value ?? 1) >= 1
      ? double.infinity
      : boardIn!.value * _entrance.totalMs;

  void _paintAll(Canvas canvas, Size size, double ms) {
    final c = session.c;
    final cell = g.cell;
    final thin = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = gridLineWidth(cell)
      ..color = gridLineColor;
    final wall = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = cell * wallShare
      ..strokeCap = StrokeCap.square
      ..color = _wallColor;

    // The order of the board (owner, 2026-12-03, problem 51; tutorial
    // audit A3; APP-UX-008): numbers; floor tiles; thin grid lines; walls;
    // objects; what a hint lights; crosses, people, a hint's marks; the
    // glass; the tabs of the area names; doors and windows.

    // The numbers of the columns and rows, small, on all four sides.
    if (g.numbers) _numbers(canvas);

    // The floor tiles.
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      final rect = g.rectOf(x.row, x.col);
      final floor = art?.floor(c.areas[x.area].name, c.setting);
      if (floor == null) {
        canvas.drawRect(rect, Paint()..color = areaColor(x.area));
      } else {
        // A floor of large tiles is drawn smaller, several times over, so
        // its tiles are not taken for squares of the game.
        final n = art!.floorRepeat(c.areas[x.area].name, c.setting);
        final part = cell / n;
        for (var i = 0; i < n * n; i++) {
          _image(
            canvas,
            floor,
            Rect.fromLTWH(
              rect.left + (i % n) * part,
              rect.top + (i ~/ n) * part,
              part,
              part,
            ),
          );
        }
      }
    }
    // The thin dark grey lines between the squares, over every tile.
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      canvas.drawRect(g.rectOf(x.row, x.col), thin);
    }
    // The thick walls, over the grid lines and under the objects.
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      final rect = g.rectOf(x.row, x.col);
      for (final side in Side.values) {
        if (!c.isWall(x.index, side)) continue;
        final (a, b) = _edge(rect, side);
        canvas.drawLine(a, b, wall);
      }
    }
    // The objects, over the grid lines and the walls.
    final names = <(String, Offset, Color)>[];
    final board = g
        .rectOf(0, 0)
        .expandToInclude(g.rectOf(g.grid.rows - 1, g.grid.cols - 1));
    for (final x in c.cells) {
      if (x.grid != gridIndex || x.kind < 0) continue;
      final rect = g.rectOf(x.row, x.col);
      // Its flight onto a board being drawn (APP-UX-020): not yet there,
      // on its way from the nearest edge, or landed.
      final group = _objects[x.index]!;
      final flight = ms.isInfinite
          ? 1.0
          : _entrance.flight(_entrance.order[group.first] ?? 0, ms);
      if (flight <= 0) continue;
      final moving = flight < 1;
      if (moving) {
        var box = rect;
        for (final i in group) {
          final y = c.cells[i];
          box = box.expandToInclude(g.rectOf(y.row, y.col));
        }
        final (shift, squash) = BoardEntrance.at(
          flight,
          BoardEntrance.away(box, board),
        );
        final foot = box.bottomCenter;
        canvas
          ..save()
          ..translate(shift.dx, shift.dy)
          ..translate(foot.dx, foot.dy)
          ..scale(2 - squash, squash)
          ..translate(-foot.dx, -foot.dy);
      }
      try {
        if (_object(canvas, x, rect)) continue;
        final kind = c.kinds[x.kind];
        // The top strip of a square is kept free for the area name. The
        // squares of one object are drawn as one shape: no gap between them.
        final joined = group.length > 1;
        final tile = RRect.fromRectAndRadius(
          Rect.fromLTRB(
            rect.left + (_sameObject(x, 0, -1) ? 0 : cell * 0.1),
            rect.top + (_sameObject(x, -1, 0) ? 0 : cell * 0.2),
            rect.right - (_sameObject(x, 0, 1) ? 0 : cell * 0.1),
            rect.bottom - (_sameObject(x, 1, 0) ? 0 : cell * 0.05),
          ),
          Radius.circular(
            joined ? cell * 0.04 : cell * (kind.canOccupy ? 0.22 : 0.04),
          ),
        );
        if (kind.canOccupy) {
          // Something a person can be on: a light outlined tile.
          canvas.drawRRect(
            tile,
            Paint()..color = joined ? const Color(0xFFF1E9DA) : Colors.white70,
          );
          if (!joined) {
            canvas.drawRRect(
              tile,
              Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1.5
                ..color = Colors.black54,
            );
          }
        } else {
          // Something that blocks the square: a dark solid tile.
          canvas.drawRRect(tile, Paint()..color = const Color(0xFF5D5348));
        }
        if (joined) {
          // Named once, across its first two squares, after every tile is
          // drawn so that none covers the name; once it has landed.
          if (group.first != x.index || moving) continue;
          final next = c.cells[group[1]];
          names.add((
            words.name(NameKind.object, kind.name),
            Offset.lerp(
                  rect.center,
                  g.rectOf(next.row, next.col).center,
                  0.5,
                )! +
                Offset(0, cell * 0.07),
            kind.canOccupy ? Colors.black87 : Colors.white,
          ));
          continue;
        }
        if (moving) continue;
        final shown = words.name(NameKind.object, kind.name);
        final name = shown.length > 7 ? shown.substring(0, 7) : shown;
        _text(
          canvas,
          name,
          rect.center + Offset(0, kind.canOccupy ? cell * 0.3 : cell * 0.07),
          cell * 0.19,
          kind.canOccupy ? Colors.black87 : Colors.white,
        );
      } finally {
        if (moving) canvas.restore();
      }
    }

    for (final (name, at, colour) in names) {
      _text(canvas, name, at, cell * 0.17, colour);
    }

    // The shade of the rooms indoors, the shadows of their walls and the
    // light of their lamps (APP-UX-037): over the floors, the walls and
    // the objects, under everything a player reads or moves.
    paintShade(canvas, board, _light, c, gridIndex, g.cell, g.rectOf);

    // What a hint's step speaks of: its rows and columns lit, its objects
    // ringed. Over the objects and the walls, under the crosses, the
    // people and the tabs (tutorial audit A3: an outline cut "Lobby").
    final marks = this.marks;
    if (marks != null) _lit(canvas, marks);

    // A cross on every empty square in the row or column of someone
    // already placed: nobody else can go there. In the ink of the board
    // (owner, 2026-12-01: black, "in the same colour as the border").
    // The player's own crosses (APP-GAM-017) are drawn the very same way
    // (owner, 2026-12-03, problem 50); a square both cross has one.
    if (crosses) {
      for (final index in <int>{...session.crossedOut, ...notes}) {
        _cross(canvas, index);
      }
    }
    // The water of a Cats case holds no cat (GEN-070), and is crossed as
    // any other square of a taken row or column, by the game and by the
    // player ([CaseDef.takesCross]; owner, 2026-12-07, problem 120, "X on
    // water too"; from 2026-12-05, problem 97, until then it had no cross).

    // Where the glass is, if it is: over the find of a solved board, else
    // over the last square while it pops in or out.
    final lens = _glassAt;

    // People.
    final find = findOf(c, mode);
    for (var p = 0; p < pos.length; p++) {
      if (pos[p] < 0) continue;
      final x = c.cells[pos[p]];
      if (x.grid != gridIndex) continue;
      final person = c.people[p];
      final colour = person.isSilent ? Colors.black87 : personColor(p);
      final piece = pieceOf(
        art,
        person,
        mode,
        find,
        heads: heads,
        // A printed map keeps the find's drawing among its letters.
        drawnThing: onPaper,
      );
      final drawn = piece.image != null;
      final square = g.rectOf(x.row, x.col);
      // In the middle of its square (owner, 2026-12-01, problem 30: the
      // discs stood low). A drawn piece is 90% of the square, on an object
      // too (owner, 2026-12-03, problem 47).
      var centre = square.center;
      final share = drawn ? headShare : discShare;
      var radius = cell * share / 2;
      // Under the glass only what its ring holds: nothing of the piece may
      // run out under the rim (the art agent's pictures of 2026-12-01).
      final underGlass = lens != null && pos[p] == lens.$1;
      // The find of a solved board lies magnified under the lens, sized by
      // what shows of its drawing so that all of it stays inside the lens
      // (owner, 2026-12-04, problem 75), and zooms out from twice that as
      // the glass arrives (problem 68; APP-GAM-016).
      final lensFind = underGlass && solvedGlass >= 0;
      final box = lensFind && piece.thing ? art?.figureBox(piece.image!) : null;
      if (lensFind) {
        radius =
            findUnderLens(
              cell: cell,
              share: share,
              reach: findReach(box, thing: piece.thing),
              fit: glassFit(g, x.row, x.col),
            ) *
            findZoom(glassArrive?.value ?? 1) /
            findMagnified;
      }
      // The found piece pulses slowly, up to a twelfth larger and back
      // (with the device's animations off it does not: the glass says
      // "found", APP-GAM-016).
      if (p == target && !steady) radius *= findSwell(targetPulse?.value ?? 0);
      if (lensFind) centre += findShift(box, radius);
      // Just placed: it swells by a sixth and settles, once per pulse.
      if (p == placed) {
        radius *= 1 + placeSwell(placedPulse?.value ?? 1, placedPulses);
      }
      // No ring round the selected piece (owner, 2026-12-03: nothing round
      // a piece; the card of the selected person says who it is).
      // Just placed (APP-UX-020, owner 2026-12-04: "Piece placement
      // bounce"): it drops in with a small bounce and a puff of dust; on a
      // wrong square it then shakes.
      final drop = p == placed
          ? placeDrop(
              ((placedPulse?.value ?? 1) * placedPulses).clamp(0.0, 1.0),
              wrong: misplaced[p],
            )
          : null;
      if (drop != null) {
        canvas
          ..save()
          ..translate(drop.dx * cell, drop.dy * cell);
      }
      if (underGlass) {
        canvas
          ..save()
          ..clipPath(
            Path()..addOval(
              Rect.fromCircle(
                center: lens.$2,
                radius: cell * UiArt.glassRing * lens.$3,
              ),
            ),
          );
      }
      paintPiece(
        canvas,
        centre,
        radius,
        piece,
        colour,
        pieceLetter(person, find),
        standing: onPaper
            ? Standing.waiting
            : (misplaced[p] ? Standing.wrong : Standing.right),
        face: _letters,
        square: square,
      );
      if (underGlass) canvas.restore();
      if (drop != null) {
        canvas.restore();
        // Over the piece's foot, so that it shows beside a large head.
        paintDust(canvas, square, cell, drop.dust);
      }
    }

    if (marks != null) _marks(canvas, marks);

    // The magnifying glass, over the pieces and under the tabs.
    if (lens != null) _glass(canvas, lens.$1, lens.$2, lens.$3);

    // The solved celebration, bursting from the find round the glass.
    final burst = celebrate == null
        ? -1.0
        : Celebration.burst(celebrate!.value);
    if (burst >= 0 && solvedGlass >= 0) {
      final x = c.cells[solvedGlass];
      if (x.grid == gridIndex) {
        paintCelebration(
          canvas,
          g.rectOf(x.row, x.col).center,
          cell,
          burst,
          mode,
        );
      }
    }

    // Doors and windows on the walls, under the names (owner, 2026-12-10:
    // "The area label should appear on top of the windows"; from
    // 2026-12-02 until then they lay over the tabs).
    _openings(canvas);

    // The names of the areas, over everything above: a piece, a find, the
    // glass, a lit outline, a door or a window never covers one (tutorial
    // audit A3, owner 2026-12-03; the openings 2026-12-10).
    _areaNames(canvas);
  }

  /// The square of the find of a solved board, or -1: the glass lies over
  /// it for as long as the board is solved (owner, 2026-12-03, problem 46;
  /// APP-GAM-016). The session says whether it is solved; the find is the
  /// case's silent piece.
  late final int solvedGlass = (onPaper || !session.complete || !session.solved)
      ? -1
      : pos[session.c.silent];

  /// The glass to draw on this grid: its square, the middle of its lens,
  /// and its size (0 to a little over 1). Null for none.
  (int, Offset, double)? get _glassAt {
    final int at;
    final double scale;
    if (solvedGlass >= 0) {
      at = solvedGlass;
      // It pulses against the find: smaller while the find is larger
      // (owner, 2026-12-04, problem 75; APP-GAM-016), on its way in too.
      final breath = steady ? 1.0 : glassBreath(targetPulse?.value ?? 0);
      scale = glassArriving(glassArrive?.value ?? 1, arriveFrom) * breath;
    } else {
      at = glass;
      scale = glassPop?.value ?? 1;
    }
    if (at < 0 || scale <= 0.01) return null;
    final x = session.c.cells[at];
    if (x.grid != gridIndex) return null;
    return (
      at,
      glassCentre(g, x.row, x.col),
      scale * glassFit(g, x.row, x.col),
    );
  }

  /// The magnifying glass over square [at] (APP-GAM-016), the middle of
  /// its lens at [centre] ([glassCentre]), [scale] of its size: a little
  /// over one square across inside its ring, so that the square shows
  /// through its lens; the handle away from the nearest edge or corner
  /// ([glassWay], owner, 2026-12-03). The drawing of the art when there is
  /// one (`UiArt.magnifier`), else drawn here: a brass ring, a pale glint,
  /// a dark handle.
  void _glass(Canvas canvas, int at, Offset centre, double scale) {
    final cell = g.cell;
    final x = session.c.cells[at];
    // The ring of the drawn glass ends where the drawing's does
    // (`UiArt.glassRing`), less half its own width.
    final lens = cell * (UiArt.glassRing - 0.085);
    final reach = cell * 1.5;
    // Away from the nearest edge, and from a head (R48).
    final standing = <int>{
      for (final at in pos)
        if (at >= 0) at,
    };
    final (dx, dy) = glassWayClear(
      x.row,
      x.col,
      g.grid.rows,
      g.grid.cols,
      (int r, int k) => standing.contains(g.grid.cellAt[r][k]),
    );
    final way = Offset(dx.toDouble(), dy.toDouble());
    canvas
      ..save()
      ..translate(centre.dx, centre.dy)
      ..scale(scale * way.dx, scale * way.dy);
    final image = art?.ui_(UiArt.magnifier);
    if (image != null) {
      final side = cell * UiArt.glassSide;
      _image(
        canvas,
        image,
        Rect.fromLTWH(
          -UiArt.glassLens * side,
          -UiArt.glassLens * side,
          side,
          side,
        ),
      );
      canvas.restore();
      return;
    }
    const brass = Color(0xFFC9962B);
    const dark = Color(0xFF3B2A1A);
    final from = const Offset(0.7071, 0.7071) * lens;
    final to = const Offset(0.7071, 0.7071) * reach;
    canvas
      // The lens: a faint light, so that the square shows through.
      ..drawCircle(Offset.zero, lens, Paint()..color = const Color(0x2EFFFFFF))
      // The handle, dark with a lighter band.
      ..drawLine(
        from,
        to,
        Paint()
          ..strokeWidth = cell * 0.24
          ..strokeCap = StrokeCap.round
          ..color = dark,
      )
      ..drawLine(
        from * 1.08,
        to * 0.97,
        Paint()
          ..strokeWidth = cell * 0.1
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFF7A5230),
      )
      // The ring: brass between two dark edges.
      ..drawCircle(
        Offset.zero,
        lens,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = cell * 0.17
          ..color = dark,
      )
      ..drawCircle(
        Offset.zero,
        lens,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = cell * 0.11
          ..color = brass,
      )
      ..restore()
      // The glint, upper left inside the ring whichever way the handle
      // points: the light comes from the same side.
      ..save()
      ..translate(centre.dx, centre.dy)
      ..scale(scale)
      ..drawArc(
        Rect.fromCircle(center: Offset.zero, radius: lens * 0.72),
        3.5,
        0.9,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = cell * 0.06
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xD9FFFFFF),
      )
      ..restore();
  }

  /// The rows and columns a hint's step lights, the objects it names and
  /// the square of a wrong placement.
  void _lit(Canvas canvas, GridMarks marks) {
    final c = session.c;
    final grid = g.grid;
    final cell = g.cell;
    for (final (int grid_, bool isRow, int index) in marks.lines) {
      if (grid_ != gridIndex) continue;
      if (index < 0 || index >= (isRow ? grid.rows : grid.cols)) continue;
      final band = isRow
          ? g.rectOf(index, 0).expandToInclude(g.rectOf(index, grid.cols - 1))
          : g.rectOf(0, index).expandToInclude(g.rectOf(grid.rows - 1, index));
      canvas
        ..drawRect(band, Paint()..color = const Color(0x55FFD54F))
        ..drawRect(
          band.deflate(cell * 0.03),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.06
            ..color = const Color(0xFFE08A00),
        );
    }
    // Single squares a step speaks of, and its areas: lit like a line,
    // an area with its outline (owner, 2026-12-01, problem 26).
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = cell * 0.06
      ..strokeCap = StrokeCap.square
      ..color = const Color(0xFFE08A00);
    for (final index in marks.squares) {
      final x = c.cells[index];
      if (x.grid != gridIndex) continue;
      final r = g.rectOf(x.row, x.col);
      canvas
        ..drawRect(r, Paint()..color = const Color(0x55FFD54F))
        ..drawRect(r.deflate(cell * 0.03), edge);
    }
    for (final x in c.cells) {
      if (x.grid != gridIndex || !marks.areas.contains(x.area)) continue;
      final r = g.rectOf(x.row, x.col);
      canvas.drawRect(r, Paint()..color = const Color(0x40FFD54F));
      final inner = r.deflate(cell * 0.03);
      for (final (Side side, Offset a, Offset b) in <(Side, Offset, Offset)>[
        (Side.north, inner.topLeft, inner.topRight),
        (Side.east, inner.topRight, inner.bottomRight),
        (Side.south, inner.bottomLeft, inner.bottomRight),
        (Side.west, inner.topLeft, inner.bottomLeft),
      ]) {
        if (c.isWall(x.index, side)) canvas.drawLine(a, b, edge);
      }
    }
    for (final index in marks.objects) {
      final x = c.cells[index];
      if (x.grid != gridIndex) continue;
      final r = g.rectOf(x.row, x.col).deflate(cell * 0.05);
      canvas
        ..drawRRect(
          RRect.fromRectAndRadius(r, Radius.circular(cell * 0.12)),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.1
            ..color = Colors.white,
        )
        ..drawRRect(
          RRect.fromRectAndRadius(r, Radius.circular(cell * 0.12)),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.055
            ..color = const Color(0xFFE08A00),
        );
    }
    final spot = marks.spot;
    if (spot != null && c.cells[spot].grid == gridIndex) {
      final x = c.cells[spot];
      final r = g.rectOf(x.row, x.col).deflate(cell * 0.04);
      canvas
        ..drawRect(
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.11
            ..color = Colors.white,
        )
        ..drawRect(
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.06
            ..color = standingRed,
        );
    }
  }

  /// The marks of a hint: a small disc with the person's letter on every
  /// square still possible, black while there are several and green when
  /// one is left; a faint struck disc where the step took one away; and
  /// the squares of somebody else the step rests on, as small pale discs
  /// in a corner. Smaller than a placed piece and without a badge, so
  /// that nobody takes a mark for a piece.
  void _marks(Canvas canvas, GridMarks marks) {
    final c = session.c;
    final cell = g.cell;
    Offset centreOf(int index) {
      final x = c.cells[index];
      return g.rectOf(x.row, x.col).center;
    }

    // Not on the square of the wrong piece a hint is about: the piece
    // itself stands there.
    bool here(int index) =>
        c.cells[index].grid == gridIndex && index != marks.spot;

    for (final index in marks.removed) {
      if (!here(index)) continue;
      final at = centreOf(index);
      final r = cell * 0.17;
      canvas.drawCircle(at, r, Paint()..color = const Color(0x8CFFFFFF));
      _text(
        canvas,
        marks.letter,
        at,
        r * 1.25,
        const Color(0x99000000),
        face: _letters,
      );
      canvas
        ..drawCircle(
          at,
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.02
            ..color = const Color(0x99000000),
        )
        ..drawLine(
          at + Offset(-r * 1.25, r * 1.25),
          at + Offset(r * 1.25, -r * 1.25),
          Paint()
            ..strokeWidth = cell * 0.045
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xE6C5221F),
        );
    }
    // Somebody else's marks, left and taken away, in the lower right
    // corner (the tabs with the area names hang from the top and the
    // left): side by side, four to a row, so that a statement that rules
    // out several people shows each letter (owner, 2026-12-01).
    final small = <int, List<(String, bool)>>{};
    void put(Map<String, Set<int>> byLetter, bool struck) {
      byLetter.forEach((String letter, Set<int> squares) {
        for (final index in squares) {
          if (here(index)) {
            (small[index] ??= <(String, bool)>[]).add((letter, struck));
          }
        }
      });
    }

    put(marks.others, false);
    put(marks.gone, true);
    small.forEach((int index, List<(String, bool)> some) {
      final x = c.cells[index];
      final corner = g.rectOf(x.row, x.col).bottomRight;
      // One alone as before; several a little smaller, to fit four.
      final r = cell * (some.length == 1 ? 0.13 : 0.11);
      for (var k = 0; k < some.length; k++) {
        final (letter, struck) = some[k];
        final at =
            corner -
            Offset(
              cell * (0.2 + 0.225 * (k % 4)),
              cell * (0.2 + 0.24 * (k ~/ 4)),
            );
        final ink = struck ? const Color(0x99000000) : const Color(0xDD000000);
        canvas
          ..drawCircle(
            at,
            r,
            Paint()
              ..color = struck
                  ? const Color(0x8CFFFFFF)
                  : const Color(0xF2FFFFFF),
          )
          ..drawCircle(
            at,
            r,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = cell * 0.025
              ..color = ink,
          );
        _text(canvas, letter, at, r * 1.3, ink, face: _letters);
        if (struck) {
          canvas.drawLine(
            at + Offset(-r * 1.2, r * 1.2),
            at + Offset(r * 1.2, -r * 1.2),
            Paint()
              ..strokeWidth = cell * 0.035
              ..strokeCap = StrokeCap.round
              ..color = const Color(0xE6C5221F),
          );
        }
      }
    });
    final one = marks.left.length == 1;
    // The one mark left swells and settles a few times, then stands.
    final t = pulse?.value ?? 0;
    final wave = one ? 0.5 - 0.5 * _cos(t * 6 * 3.141592653589793) : 0.0;
    for (final index in marks.left) {
      if (!here(index)) continue;
      final at = centreOf(index);
      final r = cell * (one ? 0.25 + 0.035 * wave : 0.2);
      canvas
        ..drawCircle(at, r + cell * 0.03, Paint()..color = Colors.white)
        ..drawCircle(
          at,
          r,
          Paint()..color = one ? standingGreen : const Color(0xFF111111),
        );
      _text(canvas, marks.letter, at, r * 1.3, Colors.white, face: _letters);
    }
  }

  static double _cos(double x) => math.cos(x);

  /// Writes each area's name on a tab in the colour of the wall, at the
  /// spot [areaTabs] finds (owner, 2026-12-09, N5 and N6): under the area's
  /// top wall at its top left; on its bottom wall when it is one square
  /// wide with an object on its top square, or when someone stands under
  /// the top-left tab (R45); down the area's column when the name does not
  /// fit across; cut only when it fits neither way.
  ///
  /// Every tab is see-through ([tabSeeThrough]), its name edged all round
  /// ([tabNameEdge]), at the size of [tabFontOf] (owner, 2026-12-02).
  void _areaNames(Canvas canvas) {
    for (final tab in areaTabs(session.c, g, _small, pos: pos)) {
      final painter = tab.written();
      canvas.save();
      // Move to where the tab meets the wall, x running along the wall.
      // Down a column: x runs down, the wall (the long edge) on the left,
      // the tops of the letters to the right (2026-12-09).
      if (tab.turned) {
        canvas
          ..translate(tab.at.dx + tab.height, tab.at.dy)
          ..rotate(1.5707963267948966);
      } else {
        canvas.translate(tab.at.dx, tab.at.dy);
      }
      // A tab on the bottom of its squares stands on the wall below: its
      // flat edge there, its slant at the top (2026-12-07).
      if (tab.bottom) canvas.translate(0, -tab.height);
      final down = tab.bottom || tab.turned ? 0.0 : tab.height;
      final up = tab.height - down;
      canvas
        ..drawPath(
          Path()
            ..moveTo(0, up)
            ..lineTo(tab.width + tab.slant, up)
            ..lineTo(tab.width, down)
            ..lineTo(0, down)
            ..close(),
          // A printed map keeps its tabs darker than the screen's: thin
          // edges of a letter are lost in print (2026-12-02); half opaque
          // since 2026-12-10 (owner, TODO 312).
          Paint()
            ..color = _wallColor.withValues(
              alpha: solidTabs ? tabPrinted : tabSeeThrough,
            ),
        )
        ..translate(tab.pad, (tab.height - painter.height) / 2);
      painter
        ..paint(canvas, Offset.zero)
        ..dispose();
      canvas.restore();
    }
  }

  (Offset, Offset) _edge(Rect r, Side side) => switch (side) {
    Side.north => (r.topLeft, r.topRight),
    Side.east => (r.topRight, r.bottomRight),
    Side.south => (r.bottomLeft, r.bottomRight),
    Side.west => (r.topLeft, r.bottomLeft),
  };

  @override
  bool shouldRepaint(_GridPainter old) =>
      old.selected != selected ||
      old.art != art ||
      old.mode != mode ||
      old.heads != heads ||
      old.ink != ink ||
      old.g.cell != g.cell ||
      old.g.numbers != g.numbers ||
      !identical(old.marks, marks) ||
      old.glass != glass ||
      old.arriveFrom != arriveFrom ||
      old.glassArrive != glassArrive ||
      old.target != target ||
      old.steady != steady ||
      old.placed != placed ||
      old.placedPulses != placedPulses ||
      old.joined != joined ||
      old.boardIn != boardIn ||
      old.celebrate != celebrate ||
      old.solidTabs != solidTabs ||
      !_sameFlags(old.misplaced, misplaced) ||
      old.session != session ||
      !identical(old.wording, wording) ||
      !_same(old.pos, pos) ||
      !setEquals(old.notes, notes);

  static bool _sameFlags(List<bool> a, List<bool> b) {
    for (var i = 0; i < a.length && i < b.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return a.length == b.length;
  }

  static bool _same(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return a.length == b.length;
  }
}
