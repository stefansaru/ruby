import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart'
    show ValueListenable, listEquals, setEquals;
import 'package:flutter/material.dart';

import '../data/christmas.dart' show floorOf;
import '../engine/model.dart';
import '../engine/session.dart';
import '../engine/wording.dart' show Mode, NameKind, Wording, findOf, words;
import '../theme/faces.dart';
import '../theme/palette.dart';
import 'area_tabs.dart';
import 'art.dart';
import 'board_decor.dart';
import 'board_ground.dart';
import 'board_life.dart';
import 'board_motion.dart';
import 'board_objects.dart';
import 'border_paint.dart';
import 'case_grid_openings.dart';
import 'glass_math.dart';
import 'grid_geometry.dart';
import 'grid_light.dart';
import 'hint_marks_paint.dart';
import 'ink.dart';
import 'perches.dart';
import 'piece.dart';
import 'ski_lift_paint.dart';
import 'station_paint.dart';
import 'ui_art.dart';

// The tabs of the area names, for a test that taps one (APP-UX-026), and
// the motions of the board, for the screen that runs them (APP-UX-020).
export 'area_tabs.dart';
export 'board_motion.dart';
export 'glass_math.dart';
export 'grid_geometry.dart';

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

/// How opaque a whole tab (its name too) is drawn over a head when the
/// name cannot move off the head's square (R45 found no free bottom wall):
/// the face shows through and the name still reads (the emulator audit of
/// 2026-12-12: Anna under "Woods" on Normal 98). The agent's choice of the
/// two the main session offered (faded or moved to a next free corner):
/// another corner would set a name mid-area or beside another area's name,
/// both against APP-UX-008's rules, and would jump as people are placed.
const double tabOverHead = 0.45;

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
    this.tinted = const <String, Color>{},
    this.count,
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

  /// The letters of [others] drawn in their own colour, not pale: the
  /// people of a group that fills some lines (owner, 2026-12-11, batch 9).
  final Map<String, Color> tinted;

  /// A count to show on the tab of an area: the area, the words ("2 of
  /// 2"), how many are there and how many the statement names (batch 9).
  final (int area, String text, int have, int need)? count;
}

/// The thin lines between the squares, over the floor tiles and under the
/// walls and the objects: dark grey, so that they show on every floor,
/// snow and ice too (owner, 2026-12-03, problem 51; APP-UX-008).
const Color gridLineColor = Color(0xFF4A4A4A);

/// How thick the lines between the squares are: a sixtieth of a square,
/// never under one pixel.
double gridLineWidth(double cell) => math.max(1, cell / 60);

/// How thick a wall is, as a share of a square.
const double boardWallShare = 0.09;

/// The line across the board the wall on [side] of a square in [row] lies
/// on, counted from the grid's top edge (0): its top is line [row], its
/// bottom line [row] + 1. Null for a wall down the board (west, east).
///
/// The board draws a wall across with the objects (docs/ArtStyle.md 9;
/// owner, 2026-12-12, "7: draw couch on top of wall", refining "walls
/// should be drawn on top of the objects behind them"): after the objects
/// whose bottom row is above it, so that the low lip at the bottom of a
/// room covers what stands at that bottom, and before the objects of the
/// rows below it, so that the wall at the top of a room is behind its
/// objects and a sofa or a wardrobe there rises over it. The walls down the
/// board stay under every object.
int? wallLineOf(int row, Side side) => switch (side) {
  Side.north => row,
  Side.south => row + 1,
  Side.east || Side.west => null,
};

/// Whether the heads stand in depth order (owner, 2026-12-13, the mockups
/// of output/scratch/more87, "capped"; docs/Borders.md 12): a head is
/// behind the front walls and the objects in front of it, but never loses
/// more than its lowest [headCoverMost]. Off: every head on top, as until
/// then (the tests compare the two).
bool headsInDepth = true;

/// The most of a head's height (its drawing's visible box) that what stands
/// in front of it may cover: its lowest quarter (owner, 2026-12-13).
const double headCoverMost = 0.25;

/// The band of a head drawn in [figure] (its visible box) that what stands
/// in front of it may cover: the lowest [headCoverMost] of its height.
Rect headCoverBand(Rect figure) => Rect.fromLTRB(
  figure.left,
  figure.bottom - figure.height * headCoverMost,
  figure.right,
  figure.bottom,
);

/// How large a drawn piece (a head, a thing to find) is: 90% of its
/// square, on a bare floor and on an object alike (owner, 2026-12-03,
/// problem 47). A letter's disc is 0.6 of the square.
const double headShare = 0.9;
const double discShare = 0.6;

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
    this.life,
    this.onTapCritter,
    super.key,
  });

  /// Told when a tap lands on a critter of the living board, before the tap
  /// goes on to its square as any tap does (a tap is never lost): the
  /// critter hops or flaps, and the screen plays its tiny sound (owner,
  /// 2026-12-12: "a tapped critter reacts a little").
  final VoidCallback? onTapCritter;

  /// The seconds of the board's life (`board_life.dart`; docs/ArtStyle.md
  /// 11): floats bob, flames flicker, creatures visit, rain or snow falls.
  /// Null: a still board (reduced motion, APP-UX-020; any board off the
  /// case screen), with no weather, no creature and no bob.
  final ValueListenable<double>? life;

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
              _tapCritter(geometry, at);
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
                  life: onPaper ? null : life,
                  dpr: MediaQuery.maybeDevicePixelRatioOf(context) ?? 1,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

extension on CaseGrid {
  /// A tap at [at] on a critter of the living board: it reacts
  /// ([CritterStir.tapped]) and [CaseGrid.onTapCritter] is told.
  void _tapCritter(GridGeometry geometry, Offset at) {
    final t = life?.value;
    final art = Art.loaded.value;
    if (t == null || onPaper || art == null) return;
    final c = session.c;
    final plan = LifePlan.of(c, gridIndex, WeatherPlan.of(c, mode), mode);
    final stir = CritterStir.of(c.id, gridIndex);
    Rect rectAt(int i) => geometry.rectOf(c.cells[i].row, c.cells[i].col);
    final things = BoardObjects(c, geometry, art, wallShare: boardWallShare);
    for (final (n, critter, image) in critterFrames(
      plan,
      t,
      art.drawing,
      (int square, Critter _) => session.pos.contains(square),
      null,
      perchFinder(c, things, art.perches, art.keyOf),
    )) {
      final box = critterBox(
        critter,
        rectAt(critter.square),
        geometry.cell,
        image.width,
        image.height,
      );
      // A finger's room round a small critter: a third of a square.
      final reach = Rect.fromCenter(
        center: box.center,
        width: math.max(box.width, geometry.cell / 3),
        height: math.max(box.height, geometry.cell / 3),
      );
      if (!reach.contains(at)) continue;
      stir.tapped[n] = t;
      onTapCritter?.call();
      return;
    }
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
    this.life,
    this.dpr = 1,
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
           life,
         ]),
       );

  /// See [CaseGrid.life]; and the device pixels to a logical one, for the
  /// whole art pixel (docs/ArtStyle.md 1).
  final ValueListenable<double>? life;
  final double dpr;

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

  /// The objects as this grid lays them (`board_objects.dart`): the order
  /// they are drawn in, each on its squares (docs/ArtStyle.md 1, 9).
  late final BoardObjects _things = BoardObjects(
    session.c,
    g,
    art,
    wallShare: wallShare,
    dpr: dpr,
    labels: _labelSquares,
  );

  /// The tabs of the area names as laid with nobody placed, in squares
  /// from the grid's top left ([BoardObjects.labels]): the tops on the
  /// tables keep out of them (the emulator audit of 2026-12-12).
  List<Rect> get _labelSquares {
    if (art == null) return const <Rect>[];
    final origin = g.rectOf(0, 0).topLeft;
    return <Rect>[
      for (final tab in areaTabs(session.c, g, _small))
        Rect.fromLTRB(
          (tab.box.left - origin.dx) / g.cell,
          (tab.box.top - origin.dy) / g.cell,
          (tab.box.right - origin.dx) / g.cell,
          (tab.box.bottom - origin.dy) / g.cell,
        ),
    ];
  }

  /// The squares indoors and the lights (APP-UX-037).
  late final GridLight _light = GridLight.of(session.c);

  /// The floor of each area by its index ('ice', 'water'...).
  late final List<String?> _floors = <String?>[
    for (final a in session.c.areas) floorOf(a.name, session.c.setting),
  ];

  /// The squares of this grid whose floor is [floor].
  Iterable<int> _on(String floor) => session.c.cells
      .where((Cell x) => x.grid == gridIndex && _floors[x.area] == floor)
      .map((Cell x) => x.index);

  Rect _rectAt(int index) {
    final x = session.c.cells[index];
    return g.rectOf(x.row, x.col);
  }

  /// The weather of the case, the squares in the open where it falls and
  /// the creatures that visit them (docs/ArtStyle.md 11).
  late final WeatherPlan _weather = WeatherPlan.of(session.c, mode);
  late final List<int> _open = openSquares(session.c, gridIndex, _light.levels);
  late final Path _openPath = () {
    final path = Path();
    for (final s in _open) {
      path.addRect(_rectAt(s));
    }
    return path;
  }();
  late final LifePlan _lifePlan = LifePlan.of(
    session.c,
    gridIndex,
    _weather,
    mode,
  );

  /// The shadows and the reflections on ice, made once per case.
  late final BoardCast? _cast = art == null
      ? null
      : BoardCast.of(session.c, gridIndex, art!, _light, wallShare);
  late final Path _water = _ground.waterPath;
  late final Path _ice = floorPath(session.c, gridIndex, g, 'ice');

  /// The floors, the calm waves and the bob of a train's cars
  /// (`board_ground.dart`; owner, 2026-12-11).
  late final BoardGround _ground = BoardGround(session.c, gridIndex, g, art);

  /// The decor hills of this grid's hills areas (`board_decor.dart`; owner,
  /// 2026-12-12, input/9.jpeg): on the floor, under every object.
  late final List<DecorHill> _hills = decorHills(session.c, gridIndex);

  /// The station of this grid (GEN-100), or null for any other place.
  late final StationPlan? _station = StationPlan.of(session.c, gridIndex);

  /// How far the object [group] is lifted at [t]: a float on water bobs
  /// ([floatBob]), on its own phase and pace.
  int _bob(List<int> group, double? t) => floatBob(session.c, group, t);

  /// How far a person on [square] rides up on a float at [t], in squares:
  /// the bob of the float it stands on, in step with it (owner,
  /// 2026-12-13); 0 anywhere else.
  double _floatLift(int square, double? t) {
    final group = _things.groups[square];
    return group == null ? 0 : _bob(group, t) / gridArt;
  }

  /// How far a person on [square] rides up on a seesaw at [t], in squares
  /// ([BoardObjects.seesawLift]); 0 anywhere else.
  double _riderLift(int square, double? t) {
    final x = session.c.cells[square];
    if (t == null || x.kind < 0) return 0;
    if (session.c.kinds[x.kind].name != seesawKind) return 0;
    final group = _things.groups[square];
    final l = group == null ? null : _things.layout(group, ridden: true);
    return l == null ? 0 : _things.seesawLift(l, square, t);
  }

  /// Whether smoke rises from the object [group]: a chimney, a fire in the
  /// open, the Sleigh Shed's stove (docs/ArtStyle.md 11).
  bool _smokes(List<int> group) {
    final first = session.c.cells[group.first];
    final kind = session.c.kinds[first.kind].name;
    final open = (_light.levels[first.area] ?? Shade.open) == Shade.open;
    return kind == 'chimney' ||
        (kind == 'fireplace' && open) ||
        (kind == 'stove' && session.c.areas[first.area].name == 'Sleigh Shed');
  }

  /// No creature where a head stands (for a sparrow, in the square above
  /// too) or a hint's mark lies (docs/ArtStyle.md 11).
  bool _blocked(int square, Critter kind) {
    final x = session.c.cells[square];
    final above = x.row > 0 ? g.grid.cellAt[x.row - 1][x.col] : -1;
    if (pos.contains(square)) return true;
    if (kind.tall && above >= 0 && pos.contains(above)) {
      return true;
    }
    final m = marks;
    return m != null &&
        (m.left.contains(square) ||
            m.removed.contains(square) ||
            m.objects.contains(square) ||
            m.squares.contains(square) ||
            m.others.values.any((Set<int> s) => s.contains(square)) ||
            m.gone.values.any((Set<int> s) => s.contains(square)));
  }

  /// The reflections (docs/ArtStyle.md 11): the still ones of the objects
  /// on ice (made once, [_cast]); the floats on water, wavy, bobbing with
  /// them; and every drawn piece on ice or water (owner, 2026-12-11: "heads
  /// reflect too").
  void _reflections(Canvas canvas, Rect board, double? t) {
    final c = session.c;
    final p = g.cell / gridArt;
    final ice = _cast?.ice;
    if (ice != null) {
      canvas.drawImageRect(
        ice,
        Offset.zero & _cast!.size,
        board,
        Paint()..filterQuality = artFilter,
      );
    }
    for (final group in _things.order(gridIndex)) {
      final first = c.cells[group.first];
      if (_floors[first.area] != 'water') continue;
      if (!floatKinds.contains(c.kinds[first.kind].name)) continue;
      if (!floorBelow(c, group, 'water')) continue;
      final l = _things.layout(group, t: t);
      if (l == null) continue;
      final lift = _bob(group, t) * p;
      final foot = _things.footOf(l) - lift;
      paintReflection(
        canvas,
        foot: foot,
        band: Rect.fromLTRB(
          l.box.left - 2 * p,
          foot,
          l.box.right + 2 * p,
          foot + waterReach * p,
        ),
        floor: _water,
        p: p,
        reach: waterReach,
        wave: t ?? 0,
        draw: (Canvas canvas) {
          canvas
            ..save()
            ..translate(0, -lift);
          _things.paintLayout(canvas, l);
          canvas.restore();
        },
      );
    }
    final find = findOf(c, mode);
    for (var n = 0; n < pos.length; n++) {
      if (pos[n] < 0) continue;
      final x = c.cells[pos[n]];
      final floor = _floors[x.area];
      if (x.grid != gridIndex || (floor != 'ice' && floor != 'water')) continue;
      final person = c.people[n];
      if (!floorBelow(c, <int>[pos[n]], floor!)) continue;
      final piece = pieceOf(art, person, mode, find, heads: heads);
      if (piece.image == null) continue;
      // On a float, with it (owner, 2026-12-13); swimming, with its bob.
      final centre = g
          .rectOf(x.row, x.col)
          .center
          .translate(0, -g.cell * _floatLift(pos[n], t))
          .translate(
            0,
            swims(c, pos[n]) ? -g.cell * swimBobAt(pos[n], t) / gridArt : 0,
          );
      final radius = g.cell * headShare / 2;
      final foot = centre.dy + radius;
      final reach = floor == 'ice' ? iceReach : waterReach;
      paintReflection(
        canvas,
        foot: foot,
        band: Rect.fromLTRB(
          centre.dx - radius - 2 * p,
          foot,
          centre.dx + radius + 2 * p,
          foot + reach * p,
        ),
        floor: floor == 'ice' ? _ice : _water,
        p: p,
        reach: reach,
        wave: floor == 'ice' ? null : t ?? 0,
        draw: (Canvas canvas) => paintPiece(
          canvas,
          centre,
          radius,
          piece,
          personColor(n),
          pieceLetter(person, find),
          standing: Standing.right,
          face: _letters,
        ),
      );
    }
  }

  /// The placeholder of square [x] of the object [group] that has no
  /// drawing: a tile, named once it has landed.
  void _placeholder(
    Canvas canvas,
    Cell x,
    List<int> group,
    bool moving,
    List<(String, Offset, Color)> names,
  ) {
    final c = session.c;
    final cell = g.cell;
    final rect = g.rectOf(x.row, x.col);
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
    if (moving) return;
    if (joined) {
      // Named once, across its first two squares, after every tile is
      // drawn so that none covers the name; once it has landed.
      if (group.first != x.index) return;
      final next = c.cells[group[1]];
      names.add((
        words.name(NameKind.object, kind.name),
        Offset.lerp(rect.center, g.rectOf(next.row, next.col).center, 0.5)! +
            Offset(0, cell * 0.07),
        kind.canOccupy ? Colors.black87 : Colors.white,
      ));
      return;
    }
    final shown = words.name(NameKind.object, kind.name);
    final name = shown.length > 7 ? shown.substring(0, 7) : shown;
    _text(
      canvas,
      name,
      rect.center + Offset(0, kind.canOccupy ? cell * 0.3 : cell * 0.07),
      cell * 0.19,
      kind.canOccupy ? Colors.black87 : Colors.white,
    );
  }

  /// The numbers of the columns under the grid and of the rows on its left
  /// (APP-UX-010; on four sides until 2026-12-13). The
  /// ink of every number is the same distance from the outer edge of the
  /// grid's border on both sides: half of what the margin leaves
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
          // Under the grid only: none over it, where the tall drawings of
          // the top row rise (owner, 2026-12-13: "we can hide the grid
          // numbers on the top and on the right, because the top row
          // objects can protrude vertically. The grid can be left where it
          // is today"). The margin stays, so the board does not move.
          centres = <Offset>[Offset(along, far.height - y)];
        } else {
          final x = room - gap - box.width / 2;
          centres = <Offset>[
            // On the left only (the same ruling), none on the right.
            if (joined != Side.west) Offset(x, along),
            // Between two grids, once, in the middle of the gap: the
            // screen sets the two boxes edge to edge (owner, 2026-12-02);
            // they are the right-hand grid's left numbers.
            if (joined == Side.east) Offset(far.width, along),
          ];
        }
        for (final at in centres) {
          painter.paint(canvas, at - box.center);
        }
        painter.dispose();
      }
    }
  }

  /// How thick a wall is, as a share of a square.
  static const double wallShare = boardWallShare;

  /// The windows left to the window seats: none since 2026-12-13 (owner,
  /// B-12 option B: "the window seat's pane kept inside the wall, drawn
  /// like the other windows"); the seat's window is drawn in its wall as
  /// every other window, the seat's own pane cut at the wall.
  static const Set<(int, Side)> _seatWindows = {};

  /// The walls, low edges and soft blends of docs/Borders.md, or null for
  /// the one dark line of before ([drawnBorders] off, or the art not
  /// loaded: the pieces are drawings).
  late final BorderPainter? _borders = drawnBorders && art != null
      ? BorderPainter(
          session.c,
          gridIndex,
          g,
          art,
          _ground,
          hidden: _seatWindows,
        )
      : null;

  /// The ripples round a swimmer of [radius] on [square] (index [index]) at
  /// [t] ([ripplesAt]): flat rings on the water at the line of its chin,
  /// under the head, one art pixel thick, in steps, a little wider than
  /// the head at most.
  void _ripples(
    Canvas canvas,
    Rect square,
    double radius,
    int index,
    double? t,
  ) {
    final p = g.cell / gridArt;
    final water = Offset(square.center.dx, square.center.dy + radius * 0.62);
    // On the water only, never over a bank or the land beside.
    canvas
      ..save()
      ..clipPath(_water);
    for (final (spread, alpha) in ripplesAt(index, t)) {
      final w = radius * (1.0 + 0.35 * spread) * 2;
      canvas.drawOval(
        Rect.fromCenter(center: water, width: w, height: w * 0.32),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = p
          ..color = Color.fromRGBO(255, 255, 255, alpha),
      );
    }
    canvas.restore();
  }

  /// The lowest quarter of the head [piece] drawn in [tile] ([headCoverBand]):
  /// of its drawing's visible box when measured, else of the tile.
  Rect _coverBand(Piece piece, Rect tile) {
    final image = piece.image;
    final share = image == null || piece.part != null
        ? null
        : art?.figureBox(image);
    final figure = share == null || piece.turns % 4 != 0
        ? tile
        : Rect.fromLTRB(
            tile.left + share.left * tile.width,
            tile.top + share.top * tile.height,
            tile.left + share.right * tile.width,
            tile.top + share.bottom * tile.height,
          );
    return headCoverBand(figure);
  }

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
      // From two squares above the box: a tall drawing of the first row
      // rises over it (owner, 2026-12-13 morning).
      final up = 2 * g.cell;
      canvas
        ..save()
        ..clipPath(
          sweptPart(
            Size(size.width, size.height + up),
            swept,
          ).shift(Offset(0, -up)),
        );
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
    // audit A3; APP-UX-008; and on 2026-12-11, docs/ArtStyle.md 9:
    // "first floor, then grid lines, then objects from top to bottom", the
    // heads last): numbers; floor tiles and the reflections on ice and
    // water; thin grid lines; walls; the shadows; the objects row by row
    // from the top; the shade; what a hint lights; the people; the
    // weather; crosses, a hint's marks; the glass; doors and windows; the
    // tabs of the area names.
    final t = life?.value;
    final drawn = ms.isInfinite && !onPaper && art != null;

    // The numbers of the columns and rows, small, on all four sides.
    if (g.numbers) _numbers(canvas);

    final board = g
        .rectOf(0, 0)
        .expandToInclude(g.rectOf(g.grid.rows - 1, g.grid.cols - 1));
    // The cars of a train bob, each a little out of step, the outdoors still
    // (owner, 2026-12-12): their floors, lines, walls, shadows, objects,
    // shells and the people in them move with them.
    final carBob = _ground.carBob(t, dpr);

    // The floors: each area's painted by code as one texture across its
    // squares (owner, 2026-12-11), the organic ones a drawing a square;
    // calm waves drift on the water, at rest on a still board ("no need
    // to blink the water").
    _ground
      ..paintFloors(canvas, board, carBob)
      ..paintWater(canvas, board, t);
    // The borders on the floors (docs/Borders.md): the second area on one
    // ground a shade apart, the soft edges between grounds.
    final borders = _borders;
    borders?.paintGround(canvas, t: t);
    // The decor hills on the floor of a hills area, before the objects and
    // the people (docs/ArtStyle.md 22).
    if (art != null) paintDecorHills(canvas, _hills, g, art!);
    // The Piste's edge poles, under every object (GEN-103).
    paintPistePoles(canvas, c, gridIndex, g);
    // The weather on the floors in the open, the ice's glint, and the
    // reflections on ice and water (docs/ArtStyle.md 11), under the lines.
    // A station's rails, its platforms' edges, its buffer stops and its cars'
    // runners, on the floors (docs/ArtStyle.md 20).
    _station?.paintTrack(canvas, g.rectOf, cell, shift: carBob);
    paintWeatherFloors(canvas, _weather, t, _open, _rectAt, cell);
    paintGlints(canvas, t, _on('ice'), _rectAt, cell);
    if (drawn) _reflections(canvas, board, t);
    // The thin dark grey lines between the squares, over every tile; with
    // the borders, a light line between two dark ones, on the floor only.
    if (borders != null) {
      borders.paintGridLines(canvas, dpr);
    } else {
      for (final x in c.cells) {
        if (x.grid != gridIndex) continue;
        canvas.drawRect(
          g.rectOf(x.row, x.col).shift(carBob[x.area] ?? Offset.zero),
          thin,
        );
      }
    }
    // The thick walls, over the grid lines. A wall between a bobbing car
    // and the still outdoors goes with the car. The walls down the board
    // (west and east) here, under every object; each wall across the
    // board with the objects ([wallsAcross]): over those of the row above
    // it, under those of the row below it.
    final across = <int, List<void Function()>>{};
    // With the borders, their walls and low edges by line instead
    // (docs/Borders.md), and no dark line.
    if (borders != null) {
      for (final MapEntry(key: line, value: draws)
          in borders.byLine().entries) {
        across[line] = <void Function()>[
          for (final draw in draws) () => draw(canvas),
        ];
      }
    }
    for (final x in c.cells) {
      if (x.grid != gridIndex || borders != null) continue;
      final rect = g.rectOf(x.row, x.col);
      final by = carBob[x.area];
      for (final side in Side.values) {
        if (!c.isWall(x.index, side)) continue;
        // A car's shell is its wall; a coupler joins two cars (GEN-100).
        if (_station?.carWall(x.index, side) ?? false) continue;
        if (by == null && carBob.isNotEmpty) {
          final n = c.neighbor(x.index, side);
          if (n >= 0 && carBob.containsKey(c.cells[n].area)) continue;
        }
        final (a, b) = _edge(rect, side);
        final shift = by ?? Offset.zero;
        void draw() =>
            _ground.wallLine(canvas, x.index, side, a + shift, b + shift, wall);
        final line = wallLineOf(x.row, side);
        if (line == null) {
          draw();
        } else {
          (across[line] ??= <void Function()>[]).add(draw);
        }
      }
    }
    final lines = across.keys.toList()..sort();
    var nextLine = 0;
    // The walls across the board up to line [last] (from the top, 0 the
    // grid's top edge), each once.
    void wallsAcross(int last) {
      while (nextLine < lines.length && lines[nextLine] <= last) {
        for (final draw in across[lines[nextLine]]!) {
          draw();
        }
        nextLine++;
      }
    }

    // The cars' shells and the couplers, under the objects inside them and
    // the people (owner, 2026-12-13, input/train_inside.png: "The objects
    // inside of the train should be drawn on top of the train. Currently
    // chairs appear behind the train outer shell"; over both until then).
    _station?.paintShells(canvas, g.rectOf, cell, shift: carBob);

    // The shadows of every standing object, one layer over the floors and
    // walls and under every object (docs/ArtStyle.md 10), once drawn.
    final shadows = drawn ? _cast!.shadows : null;
    if (shadows != null) {
      _ground.bobbing(
        canvas,
        carBob,
        (_) => canvas.drawImageRect(
          shadows,
          Offset.zero & _cast!.size,
          board,
          Paint()
            ..filterQuality = artFilter
            ..color = const Color.fromRGBO(0, 0, 0, shadowAlpha),
        ),
      );
    } else if (!ms.isInfinite && !onPaper && _cast != null) {
      // While the board is drawn, each shadow with its object.
      paintShadowsInFlight(
        canvas,
        _cast,
        _things.order(gridIndex),
        (List<int> o) => _entrance.flight(_entrance.order[o.first] ?? 0, ms),
        (List<int> o) => boxOfSquares(c, g, o),
        board,
        (List<int> o) => carBob[c.cells[o.first].area] ?? Offset.zero,
      );
    }
    // The objects, row by row from the top: a lower one over a higher one
    // (docs/ArtStyle.md 9).
    final names = <(String, Offset, Color)>[];
    // Each object drawn, by its bottom row, its box and how to draw it again:
    // what may cover the lowest quarter of a head behind it.
    final fronts = <(int, Rect, List<int>, void Function())>[];
    for (final group in _things.order(gridIndex)) {
      final first = c.cells[group.first];
      // The walls across the board above this object's bottom row: behind
      // it, so that a sofa at the top of its room rises over the wall at
      // its back (owner, 2026-12-12, "7: draw couch on top of wall").
      wallsAcross(group.map((int i) => c.cells[i].row).reduce(math.max));
      // Its flight onto a board being drawn (APP-UX-020): not yet there,
      // on its way from the nearest edge, or landed.
      final flight = ms.isInfinite
          ? 1.0
          : _entrance.flight(_entrance.order[group.first] ?? 0, ms);
      if (flight <= 0) continue;
      final moving = flight < 1;
      if (moving) flownTo(canvas, boxOfSquares(c, g, group), flight, board);
      try {
        final layout = _things.layout(
          group,
          t: t,
          ridden: group.any(pos.contains),
        );
        if (layout == null) {
          for (final i in group) {
            _placeholder(canvas, c.cells[i], group, moving, names);
          }
          continue;
        }
        // A float bobs (docs/ArtStyle.md 11); a train car's things bob
        // with it.
        final lift = _bob(group, t) * cell / gridArt;
        final by = carBob[first.area] ?? Offset.zero;
        void draw() {
          canvas
            ..save()
            ..translate(by.dx, by.dy - lift);
          _things.paintLayout(canvas, layout);
          canvas.restore();
        }

        draw();
        if (!moving) {
          fronts.add((
            group.map((int i) => c.cells[i].row).reduce(math.max),
            layout.box.shift(Offset(by.dx, by.dy - lift)),
            group,
            draw,
          ));
        }
        if (!moving && _smokes(group)) {
          paintSmoke(canvas, t, group.first, layout.box, cell);
        }
      } finally {
        if (moving) canvas.restore();
      }
    }

    // The rest: the lips at the bottom of the lowest objects' rooms, in
    // front of them, and the grid's bottom edge.
    wallsAcross(1 << 30);
    // The ski lift's cables, under every head (GEN-103).
    paintLiftCables(canvas, c, _things.liftOf(gridIndex), _things.boxAt);

    for (final (name, at, colour) in names) {
      _text(canvas, name, at, cell * 0.17, colour);
    }

    // The creatures round the plants outdoors, over the objects and under
    // every head (docs/ArtStyle.md 11).
    paintLife(
      canvas,
      _lifePlan,
      t,
      (String key) => art?.drawing(key),
      _rectAt,
      cell,
      _blocked,
      CritterStir.of(c.id, gridIndex),
      // A bird on a tree lands on one of its perches (owner, 2026-12-13).
      art == null ? null : perchFinder(c, _things, art!.perches, art!.keyOf),
      (int square, Offset foot) => footSquareOf(c, square, foot),
    );

    // The shade of the rooms indoors and the light of their lamps
    // (APP-UX-037; no wall casts a shadow since 2026-12-13): over the
    // floors, the walls and the objects, under everything a player reads
    // or moves. The lamps breathe while the board lives (docs/ArtStyle.md
    // 11).
    final tops = <(Offset, int, double)>[
      for (final (at, square) in _things.topLights(gridIndex))
        (at, c.cells[square].area, flameLightAt(square, t)),
    ];
    paintShade(
      canvas,
      board,
      _light,
      c,
      gridIndex,
      g.cell,
      g.rectOf,
      breath: breathAt(t),
      flame: flamesOf(c, t),
      tops: tops,
    );

    // What a hint's step speaks of: its rows and columns lit, its objects
    // ringed. Over the objects and the walls, under the crosses, the
    // people and the tabs (tutorial audit A3: an outline cut "Lobby").
    final marks = this.marks;
    if (marks != null) _lit(canvas, marks);
    // Doors and windows on the walls, before every head: an open door's
    // leaf or a window's frame never covers a face (the emulator audit of
    // 2026-12-12: a door's plank over Ginger's head, a window over Ben's
    // chin; docs/ArtStyle.md 9, the heads last). Under the names (owner,
    // 2026-12-10: "The area label should appear on top of the windows").
    // Over the people from 2026-12-02 until 2026-12-12.
    paintOpenings(
      canvas,
      session.c,
      gridIndex,
      g,
      art,
      _things.period,
      wallShare: wallShare,
      seatWindows: _seatWindows,
      borders: _borders,
      station: _station,
      image: _image,
      carBob: carBob,
    );

    // Where the glass is, if it is: over the find of a solved board, else
    // over the last square while it pops in or out.
    final lens = _glassAt;

    // People. The X of a piece on a wrong square waits until everything
    // else of the board is drawn (below).
    final wrongs = <Rect>[];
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
        // A printed map keeps the find's drawing among its letters; so
        // does a solved board under its glass (the gameplay audit of
        // 2026-12-12, A-07: in Letters the coin stayed a "?" disc there).
        drawnThing:
            onPaper || (lens != null && pos[p] == lens.$1 && solvedGlass >= 0),
      );
      final drawn = piece.image != null;
      final square = g.rectOf(x.row, x.col);
      // In the middle of its square (owner, 2026-12-01, problem 30: the
      // discs stood low). A drawn piece is 90% of the square, on an object
      // too (owner, 2026-12-03, problem 47).
      // In a bobbing train car, with it.
      var centre = square.center + (carBob[x.area] ?? Offset.zero);
      // On a seesaw's end, up and down with its tilt (owner, 2026-12-12).
      centre = centre.translate(0, -cell * _riderLift(pos[p], t));
      // On a float on the water, up and down with it (owner, 2026-12-13).
      centre = centre.translate(0, -cell * _floatLift(pos[p], t));
      // In the water with nothing under it, it swims: up and down slowly,
      // each out of step, ripples round it (owner, 2026-12-13).
      final swimmer = !onPaper && swims(c, pos[p]);
      if (swimmer) {
        centre = centre.translate(0, -cell * swimBobAt(pos[p], t) / gridArt);
      }
      final share = drawn ? headShare : discShare;
      var radius = cell * share / 2;
      // Inside a car, a little smaller, under its shell (GEN-100).
      if (drawn && (_station?.inCar(pos[p]) ?? false)) {
        radius *= carHeadShare / headShare;
      }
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
      // In depth order, capped (docs/Borders.md 12): the front walls below
      // its row and the objects of the rows below that rise into its
      // lowest quarter are taken out of the head there; above it the head
      // is whole. Not inside a car, over which a head stays, nor under the
      // glass or on paper.
      final tile = Rect.fromCircle(center: centre, radius: radius);
      final band = headsInDepth && !onPaper && !underGlass && drop == null
          ? _coverBand(piece, tile)
          : null;
      final covers = band == null || (_station?.inCar(pos[p]) ?? false)
          ? const <void Function()>[]
          : <void Function()>[
              for (final line in lines)
                if (line > x.row && line <= x.row + 2) ...across[line]!,
              // Not the object it is on (a bed two squares long).
              for (final (row, box, group, draw) in fronts)
                if (row > x.row &&
                    box.overlaps(band) &&
                    !group.contains(pos[p]))
                  draw,
            ];
      if (swimmer && drawn) _ripples(canvas, square, radius, pos[p], t);
      if (covers.isNotEmpty) {
        canvas.saveLayer(tile.inflate(radius), Paint());
      }
      paintPiece(
        canvas,
        centre,
        radius,
        piece,
        colour,
        pieceLetter(person, find),
        // The X of a wrong piece is drawn last, over everything else (the
        // emulator audit of 2026-12-12: hidden behind a counter's front on
        // Normal 10); under the glass, where the lens's ring holds it, in
        // its place as before.
        standing: onPaper
            ? Standing.waiting
            : (misplaced[p] && underGlass ? Standing.wrong : Standing.right),
        face: _letters,
        square: square,
      );
      if (covers.isNotEmpty) {
        canvas
          ..save()
          ..clipRect(band!)
          ..saveLayer(band, Paint()..blendMode = BlendMode.dstOut);
        for (final draw in covers) {
          draw();
        }
        canvas
          ..restore()
          ..restore()
          ..restore();
      }
      if (underGlass) canvas.restore();
      if (!onPaper && misplaced[p] && !underGlass) {
        wrongs.add(
          drop == null
              ? square
              : square.shift(Offset(drop.dx * cell, drop.dy * cell)),
        );
      }
      if (drop != null) {
        canvas.restore();
        // Over the piece's foot, so that it shows beside a large head.
        paintDust(canvas, square, cell, drop.dust);
      }
    }

    // Rain or snow over the areas in the open, over the objects and the
    // heads, under the player's marks (docs/ArtStyle.md 11). The crosses
    // come after the people since then: a cross is on an empty square, so
    // only the weather sees the change (2026-12-11).
    paintWeather(canvas, _weather, t, _open, _openPath, _rectAt, cell);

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

    // The names of the areas, over everything above: a piece, a find, the
    // glass, a lit outline, a door or a window never covers one (tutorial
    // audit A3, owner 2026-12-03; the openings 2026-12-10).
    _areaNames(canvas);

    // The X of every piece on a wrong square, over all: a counter's front,
    // a door, a name (the emulator audit of 2026-12-12; APP-GAM-015).
    for (final square in wrongs) {
      paintWrongX(canvas, square);
    }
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

  /// The marks of a hint ([paintHintMarks], hint_marks_paint.dart).
  void _marks(Canvas canvas, GridMarks marks) => paintHintMarks(
    canvas,
    marks,
    c: session.c,
    gridIndex: gridIndex,
    g: g,
    t: pulse?.value ?? 0,
    write: (canvas, text, at, size, color) =>
        _text(canvas, text, at, size, color, face: _letters),
    // Never over an area's name (owner, 2026-12-13 evening).
    tabs: <Rect>[
      for (final tab in areaTabs(session.c, g, _small, pos: pos)) tab.box,
    ],
  );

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
    // The squares where a head is drawn (a little inside: a tab that only
    // touches the square's edge leaves the face alone).
    final heads = <Rect>[
      if (!onPaper)
        for (final at in pos)
          if (at >= 0 && session.c.cells[at].grid == gridIndex)
            g
                .rectOf(session.c.cells[at].row, session.c.cells[at].col)
                .deflate(g.cell * (1 - headShare) / 2),
    ];
    for (final tab in areaTabs(session.c, g, _small, pos: pos)) {
      paintAreaTab(
        canvas,
        tab,
        // A printed map keeps its tabs darker than the screen's: thin
        // edges of a letter are lost in print (2026-12-02); half opaque
        // since 2026-12-10 (owner, TODO 312).
        _wallColor.withValues(alpha: solidTabs ? tabPrinted : tabSeeThrough),
        // Its name over a face (not only its slanted end over a corner).
        faint: heads.any((Rect h) => h.overlaps(tab.nameBox)),
        cell: g.cell,
      );
      // The count of a hint's counting step, past the tab (batch 9), drawn
      // in the tab's own frame as paintAreaTab lays it.
      final count = marks?.count;
      if (count != null && count.$1 == tab.area) {
        canvas.save();
        if (tab.turned) {
          canvas
            ..translate(tab.at.dx + tab.height, tab.at.dy)
            ..rotate(1.5707963267948966);
        } else {
          canvas.translate(tab.at.dx, tab.at.dy);
        }
        if (tab.bottom) canvas.translate(0, -tab.height);
        paintTabCount(canvas, tab, count.$2, count.$3, count.$4);
        canvas.restore();
      }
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
      old.life != life ||
      old.dpr != dpr ||
      old.solidTabs != solidTabs ||
      !listEquals(old.misplaced, misplaced) ||
      old.session != session ||
      !identical(old.wording, wording) ||
      !listEquals(old.pos, pos) ||
      !setEquals(old.notes, notes);
}

/// [session]'s grid [gridIndex] as [CaseGrid] paints it with nothing
/// moving: the lists' cached pictures (APP-UX-040, `case_picture.dart`).
void paintStillBoard(
  Canvas canvas,
  CaseSession session,
  int gridIndex,
  GridGeometry g,
  Color ink,
  Art? art,
  Mode mode, {
  required bool heads,
  required double dpr,
}) => _GridPainter(
  session,
  gridIndex,
  g,
  session.selected,
  List<int>.of(session.pos),
  Set<int>.of(session.notes),
  ink,
  art,
  mode,
  heads: heads,
  dpr: dpr,
).paint(canvas, g.size);
