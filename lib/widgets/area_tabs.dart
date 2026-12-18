/// The tabs of the area names on a grid: where each hangs and how its name
/// is set, for the grid's painter, which draws them (APP-UX-008), and for
/// its taps, which find them (APP-UX-026). Out of case_grid.dart so that
/// both read one layout.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/borders.dart' show AreaClass;
import '../data/settings.dart' show trainNoseKind;
import '../engine/model.dart';
import '../engine/wording.dart' show NameKind, words;
import '../theme/palette.dart' show boardInk;
import 'border_paint.dart'
    show
        borderArt,
        innerWallArt,
        lipAboveArt,
        lipArt,
        outerWallArt,
        solidAcrossMaterial;
import 'border_plan.dart';
import 'case_grid.dart' show GridGeometry, tabFontOf, tabOverHead;
import 'tab_spot.dart';

export 'tab_spot.dart' show TabPlace, tabPlace;

/// The edge of the white name on a see-through tab: the wall's colour a
/// little under a pixel out in eight directions, so that every stroke of
/// a letter has a dark side whatever floor shows through (APP-UX-008).
const List<Shadow> tabNameEdge = <Shadow>[
  Shadow(color: boardInk, offset: Offset(0.8, 0)),
  Shadow(color: boardInk, offset: Offset(-0.8, 0)),
  Shadow(color: boardInk, offset: Offset(0, 0.8)),
  Shadow(color: boardInk, offset: Offset(0, -0.8)),
  Shadow(color: boardInk, offset: Offset(0.6, 0.6)),
  Shadow(color: boardInk, offset: Offset(-0.6, 0.6)),
  Shadow(color: boardInk, offset: Offset(0.6, -0.6)),
  Shadow(color: boardInk, offset: Offset(-0.6, -0.6)),
];

/// How far round the tab of an area's name a tap still counts as a tap on
/// it, in logical pixels: the tab is about a quarter of a square tall, less
/// than a fingertip (APP-UX-026).
const double tabTouchSlack = 4;

/// Half the side of the box round a square's middle where a tap is always
/// the square's, never a tab's, as a share of the square (2026-12-16: a
/// tab standing on top of a bottom wall, F6, reaches nearer the middle
/// than a tab on the wall's line did).
const double tabFreeMiddle = 0.12;

/// The highest a tab standing on a bottom wall stands, in pixels of [g]:
/// never with its middle in the middle of the square, which stays the
/// square's ([tabFreeMiddle]). On a top wall standing wholly above its line
/// (owner, 2026-12-18, "C"; up to 29 art pixels) the tab overlaps the
/// wall's top a little rather than take the taps of the square.
double tabFootMost(GridGeometry g) =>
    g.cell * (0.5 - tabFreeMiddle) - tabDepthOf(g) / 2 - 1;

/// How deep the tabs of grid [g] are, across their wall: in step with the
/// name's size ([tabFontOf]).
double tabDepthOf(GridGeometry g) => tabFontOf(g) / 0.17 * 0.2;

/// The narrowest a name is ever set, per cent of the face's own width
/// (the `wdth` axis of Tiny5): narrower reads as a squeezed name (owner,
/// 2026-12-10, TODO 335, on cat-expert-082: "the Roof Terrace label appears
/// stretched", set at 60% on its one square). A name that does not hold at
/// this width where the tab is offered moves on to the next place of
/// APP-UX-008 (the bottom wall, down the column) and is cut with an
/// ellipsis only when none holds it. From 2026-12-02 until then 60.
const double tabLeastWidth = 80;

/// How high whatever stands on the bottom side of each square of grid
/// [gridIndex] of [c] rises above that side, on the square's own side, in
/// art pixels at [borderArt] a square: a room's bottom wall (its lip, all
/// of it on the board's edge and against a train car, else the part above
/// the line), the wall of a room below (all of it since 2026-12-18), a low edge (a fence, a
/// hedge) of the square's own area. Nothing there: no entry. A tab standing
/// on a bottom wall stands on top of it, on its area's floor, never on the
/// wall (owner, 2026-12-16, the player audit's F6: "Cave" lay over the
/// board's bottom stone wall on Detective Very easy 3 solved).
Map<int, int> tabFeetOf(CaseDef c, int gridIndex) =>
    (_feet[c] ??= <int, Map<int, int>>{})[gridIndex] ??= _footings(
      c,
      gridIndex,
    );

final Expando<Map<int, Map<int, int>>> _feet =
    Expando<Map<int, Map<int, int>>>();

Map<int, int> _footings(CaseDef c, int gridIndex) {
  // Made afresh, not `BorderPlan.of`: that keeps the first plan asked for,
  // and the painter's leaves out a window seat's windows.
  final plan = BorderPlan.make(c, gridIndex);
  bool car(int cell) =>
      cell >= 0 && plan.classes[c.cells[cell].area] == AreaClass.car;
  final out = <int, int>{};
  for (final e in plan.edges) {
    // The square above the line: its south side.
    if (e.side != Side.south) continue;
    final above = e.cell;
    final int art;
    switch (e.kind) {
      case BorderKind.wall when e.part == WallPart.lip && e.owner == above:
        // None on the board's bottom edge (owner, 2026-12-18).
        art = e.onOutline
            ? 0
            : car(e.giver)
            ? lipArt
            : lipAboveArt;
      case BorderKind.wall when e.part == WallPart.face && e.owner != above:
        // A wall against a train car stands wholly in its room.
        // Every other top wall stands wholly in the square above its line
        // (owner, 2026-12-18, "C").
        art = car(above)
            ? 0
            : e.material == solidAcrossMaterial
            ? lipArt
            : !e.inside
            ? innerWallArt
            : outerWallArt;
      case BorderKind.low when e.owner == above:
        art = lowEdgeMost;
      default:
        art = 0;
    }
    if (art > 0) out[above] = art;
  }
  return out;
}

/// The tab of one area's name on one grid, where the painter draws it and
/// where a tap finds it ([areaTabs]; APP-UX-008, APP-UX-026).
class AreaTab {
  const AreaTab({
    required this.area,
    required this.name,
    required this.face,
    required this.font,
    required this.at,
    required this.turned,
    required this.width,
    required this.height,
    required this.pad,
    required this.slant,
    required this.narrow,
    this.bottom = false,
    this.upward = false,
    this.most,
  });

  /// The area, by index in the case.
  final int area;

  /// Its name, in the language in use.
  final String name;
  final String face;
  final double font;

  /// Where the tab meets the wall: its top left; when [bottom], its
  /// bottom left, the tab then standing on the bottom of its squares; when
  /// [turned], the top left of the tab running down the left of the
  /// area's column.
  final Offset at;

  /// Down the area's column, the name reading from the top down, the tops
  /// of its letters to the right (owner, 2026-12-09, N6: "Display them
  /// vertically if you need to"). From 2026-12-02 to 2026-12-09 a turned
  /// tab ran up the area's left wall, reading upwards (docs/History.md).
  final bool turned;

  /// Set flat on the bottom of its squares, inside the area (since
  /// 2026-12-07): its flat edge on the wall below, its slant at the top.
  final bool bottom;

  /// [turned] and standing on the area's bottom wall, running up its
  /// column from there (rule 2 and the corners of rule 6).
  final bool upward;

  /// Along the wall: the name with its padding ([pad] each side), and the
  /// slanted end ([slant]) past it. Across: [height].
  final double width;
  final double height;
  final double pad;
  final double slant;

  /// How wide the face is set, per cent of its own width, and the width
  /// the name is cut to with an ellipsis (null: whole).
  final double narrow;
  final double? most;

  /// The box the tab covers on the grid, its slanted end included.
  Rect get box => turned
      ? Rect.fromLTWH(at.dx, at.dy, height, width + slant)
      : bottom
      ? Rect.fromLTWH(at.dx, at.dy - height, width + slant, height)
      : Rect.fromLTWH(at.dx, at.dy, width + slant, height);

  /// [box] without the slanted end: where the name is.
  Rect get nameBox => turned
      ? Rect.fromLTWH(at.dx, at.dy, height, width)
      : bottom
      ? Rect.fromLTWH(at.dx, at.dy - height, width, height)
      : Rect.fromLTWH(at.dx, at.dy, width, height);

  /// The name as it is written on the tab, laid out; the caller disposes
  /// of it.
  TextPainter written() => tabName(name, face, font, narrow, most: most);
}

/// [name] in [face] at [font], [width] per cent as wide as the face is
/// drawn by default; cut to [most] pixels with an ellipsis when given.
TextPainter tabName(
  String name,
  String face,
  double font,
  double width, {
  double? most,
}) => TextPainter(
  text: TextSpan(
    text: name,
    style: TextStyle(
      fontFamily: face,
      fontSize: font,
      height: 1,
      fontVariations: <FontVariation>[
        FontVariation('wdth', width),
        const FontVariation('wght', 500),
      ],
      // The tab is the colour of the wall; the name stands out on it.
      color: Colors.white,
      // Edged all round in the wall's colour, so that it reads on a tab
      // that lets the floor and any object show through.
      shadows: tabNameEdge,
    ),
  ),
  textDirection: TextDirection.ltr,
  maxLines: 1,
  ellipsis: most == null ? null : '…',
)..layout(maxWidth: most ?? double.infinity);

/// The tabs of the area names on grid [g] of [c], written in [face]
/// (APP-UX-008; owner, 2026-12-09, N5 and N6): each name whole at its full
/// width on as many squares as it needs, set narrower down to
/// [tabLeastWidth] (80% of the face's width since 2026-12-10, TODO 335;
/// 60% before) only when no spot holds it whole (owner, 2026-12-10, TODO
/// 312; until then the fewest squares, squeezed), where [tabPlace] says:
/// under the area's top wall at its top left, over objects if need be; on
/// the area's bottom wall at its left when the top row is too short for
/// the full width; on the bottom wall of a one-square-wide area whose top
/// square holds an object; never mid-area; down the area's column when it
/// does not fit across, and cut with an ellipsis only when it fits neither
/// way. A flat tab over a square where someone stands
/// in [pos] (a square index per person, -1 for nobody) moves to the area's
/// bottom wall when the name fits there and nobody stands under it (R45);
/// one that would still cover a head moves to a free corner of its area
/// (rule 6 of [tabPlace], owner 2026-12-13). An area on another grid has
/// none here.
///
/// From 2026-12-07 to 2026-12-09 the first run of the area's squares that
/// held the whole name came first, empty squares before objects, anywhere
/// in the area, and a name that fit no row was turned up the area's left
/// wall, reading upwards (docs/History.md).
List<AreaTab> areaTabs(
  CaseDef c,
  GridGeometry g,
  String face, {
  List<int> pos = const <int>[],
}) {
  final grid = g.grid;
  final gridIndex = c.grids.indexOf(grid);
  final cell = g.cell;
  final font = tabFontOf(g);
  // The name sits on a tab that hangs from the wall: as wide as the name
  // at the wall, cut slanted at its far end. Its size follows the name's,
  // as it did at a sixth of a square.
  final height = tabDepthOf(g);
  final pad = font / 0.17 * 0.07;
  final slant = height * 0.7;
  // The room for the name on [squares] squares: their width less the
  // padding (the slanted end may reach a little past them).
  double room(int squares) => squares * cell - 2 * pad;
  final standing = <int>{
    for (final at in pos)
      if (at >= 0) at,
  };
  // The first square of each area on this grid, top to bottom and left to
  // right: where its name hangs unless it moves. A name standing on its
  // bottom wall never stands over another's hanging there (owner,
  // 2026-12-10, TODO 297: no two tags side by side).
  // An engine's nose is a drawing of its own, the train's front: the
  // Engine's name keeps to its cab (the board review of 2026-12-12: the
  // name over the nose on Easy 127 and Christmas Expert 74).
  bool nose(int index) {
    final kind = c.cells[index].kind;
    return kind >= 0 && c.kinds[kind].name == trainNoseKind;
  }

  final firstOf = <int, (int, int)>{};
  for (var r = 0; r < grid.rows; r++) {
    for (var k = 0; k < grid.cols; k++) {
      final cell = grid.cellAt[r][k];
      if (cell >= 0 && !nose(cell)) {
        firstOf.putIfAbsent(c.cells[cell].area, () => (r, k));
      }
    }
  }
  final hanging = <(int, int), int>{
    for (final MapEntry<int, (int, int)> e in firstOf.entries) e.value: e.key,
  };
  final tabs = <AreaTab>[];
  for (var a = 0; a < c.areas.length; a++) {
    // The nose is left out of the area's squares unless the name, kept to
    // the cab, would be cut ([offNose] false then): a whole name over the
    // nose reads better than a cut one beside it ("Locomotivă" holds on no
    // one square).
    var offNose = true;
    bool mine(int r, int k) =>
        r >= 0 &&
        k >= 0 &&
        r < grid.rows &&
        k < grid.cols &&
        grid.cellAt[r][k] >= 0 &&
        c.cells[grid.cellAt[r][k]].area == a &&
        !(offNose && nose(grid.cellAt[r][k]));
    bool bare(int r, int k) => c.cells[grid.cellAt[r][k]].kind < 0;
    final name = words.name(NameKind.area, c.areas[a].name, place: c.setting);
    final full = tabName(name, face, font, 100);
    final wide = full.width;
    full.dispose();
    // How narrow the whole name is set on [squares] squares, or null when
    // even at [tabLeastWidth] of the face's width it does not fit there:
    // the tab then tries its next place rather than squeeze the name.
    final fits = <int, double?>{};
    double? fitOn(int squares) => fits.putIfAbsent(squares, () {
      final space = room(squares);
      if (wide <= space) return 100;
      final narrow = (100 * space / wide).clamp(tabLeastWidth, 100.0);
      final set = tabName(name, face, font, narrow);
      final ok = set.width <= space;
      set.dispose();
      return ok ? narrow : null;
    });
    TabPlace? placeIt() => tabPlace(
      rows: grid.rows,
      cols: grid.cols,
      mine: mine,
      bare: bare,
      fits: (int squares) => fitOn(squares) != null,
      // At the face's full width first (owner, 2026-12-10, TODO 312).
      fitsFull: (int squares) => fitOn(squares) == 100,
      taken: (int r, int k) => standing.contains(grid.cellAt[r][k]),
      hung: (int r, int k) {
        final other = hanging[(r, k)];
        return other != null && other != a;
      },
    );
    var place = placeIt();
    if (place != null && place.cut) {
      offNose = false;
      place = placeIt() ?? place;
    }
    if (place == null) continue; // The area is on another grid.
    // Standing on the bottom wall: on top of it, on the area's floor (F6).
    double footUnder(TabPlace p) {
      if (!p.low) return 0;
      final feet = tabFeetOf(c, gridIndex);
      var most = 0.0;
      // A flat tab's slanted end may reach into the next square of the
      // area: on top of its wall too.
      final next = (p.row, p.col + p.length);
      for (final (r, k)
          in p.vertical
              ? <(int, int)>[(p.row, p.col)]
              : <(int, int)>[...p.squares, if (mine(next.$1, next.$2)) next]) {
        most = math.max(
          most,
          (feet[grid.cellAt[r][k]] ?? 0) * cell / borderArt,
        );
      }
      return math.min(most, tabFootMost(g));
    }

    // Up a column from the bottom wall, the wall takes its height off the
    // run: the name is set narrower if need be, or runs a square further
    // up while the area goes on and nobody stands there; else it hangs
    // from the top of those squares when that is the area's top wall
    // (over the object, as rule 1 lets it); it is cut only when it cannot.
    double? fitUp(double space) {
      final narrow = wide <= space
          ? 100.0
          : (100 * space / wide).clamp(tabLeastWidth, 100.0);
      final set = tabName(name, face, font, narrow);
      final ok = set.width <= space;
      set.dispose();
      return ok ? narrow : null;
    }

    var foot = footUnder(place);
    var squares = place.length;
    var lift = place.vertical ? foot : 0.0;
    var narrow = lift == 0 ? fitOn(squares) : fitUp(room(squares) - lift);
    if (narrow == null && lift > 0) {
      // One square more up the column while the area goes on and nobody
      // stands there.
      var run = squares;
      double? up;
      while (up == null &&
          mine(place.row - run, place.col) &&
          !standing.contains(grid.cellAt[place.row - run][place.col])) {
        run++;
        up = fitUp(room(run) - lift);
      }
      final top = place.row - run + 1;
      if (up != null) {
        squares = run;
        narrow = up;
        place = TabPlace(
          place.row,
          place.col,
          run,
          vertical: true,
          low: true,
          right: place.right,
        );
      } else if (!mine(top - 1, place.col) && fitOn(run) != null) {
        squares = run;
        place = TabPlace(
          top,
          place.col,
          run,
          vertical: true,
          right: place.right,
        );
        foot = lift = 0;
        narrow = fitOn(run);
      }
    }
    final space = room(squares) - lift;
    double? most;
    if (narrow == null) {
      // Cut: set as narrow as the rule allows, then cut to the room.
      narrow = (100 * space / wide).clamp(tabLeastWidth, 100.0);
      most = math.max(space, font);
    }
    final set = tabName(name, face, font, narrow, most: most);
    final width = set.width + 2 * pad;
    set.dispose();
    final square = g.rectOf(place.row, place.col);
    // The square past the tab's far end: when it is the area's too, the
    // slanted end may reach into it; else the tab stays on its squares,
    // never over a neighbour's wall or the grid's edge.
    final past = place.vertical
        ? (place.low ? place.row - squares : place.row + squares, place.col)
        : (place.row, place.col + squares);
    final open = !(place.vertical && place.low) && mine(past.$1, past.$2);
    final end = open
        ? slant
        : (squares * cell - lift - width).clamp(0.0, slant);
    final Offset at;
    if (place.vertical) {
      // The top left of the tab down the left of the column (the right at a
      // right-hand corner, rule 6); standing on the bottom wall, its end
      // there.
      final x = place.right ? square.right - height : square.left;
      at = place.low
          ? Offset(x, square.bottom - foot - width - end)
          : Offset(x, square.top);
    } else {
      // At a right-hand corner (rule 6) the tab ends at the right of its
      // last square.
      final x = place.right
          ? square.left + squares * cell - width - end
          : square.left;
      at = place.low ? Offset(x, square.bottom - foot) : Offset(x, square.top);
    }
    tabs.add(
      AreaTab(
        area: a,
        name: name,
        face: face,
        font: font,
        at: at,
        turned: place.vertical,
        bottom: place.low && !place.vertical,
        upward: place.low && place.vertical,
        width: width,
        height: height,
        pad: pad,
        slant: end,
        narrow: narrow,
        most: most,
      ),
    );
  }
  return tabs;
}

/// The area whose name's tab on grid [g] of [c] is under [at] (with
/// [tabTouchSlack] round it), or -1. Where two tabs meet, the nearer.
/// [pos] as for [areaTabs]: a tab is found where it is drawn.
int areaTabAt(
  CaseDef c,
  GridGeometry g,
  String face,
  Offset at, {
  List<int> pos = const <int>[],
}) {
  var best = -1;
  var bestDistance = double.infinity;
  // The middle of a square is always the square's: the slack stops a
  // pixel short of it, and a tab as deep as half a square takes no tap
  // (2026-12-09: a tap on a tab no longer falls to the square, R15).
  final slack = math.min(tabTouchSlack, g.cell / 2 - tabDepthOf(g) - 1);
  if (slack < 0) return -1;
  // A tab standing on top of a bottom wall reaches nearer the middle
  // (2026-12-16, F6): the middle of a square stays the square's.
  final col = ((at.dx - g.margin) / g.cell).floor();
  final row = ((at.dy - g.margin) / g.cell).floor();
  final middle = g.rectOf(row, col).center;
  if ((at.dx - middle.dx).abs() < g.cell * tabFreeMiddle &&
      (at.dy - middle.dy).abs() < g.cell * tabFreeMiddle) {
    return -1;
  }
  for (final tab in areaTabs(c, g, face, pos: pos)) {
    final box = tab.box;
    if (!box.inflate(slack).contains(at)) continue;
    final distance = (box.center - at).distance;
    if (distance < bestDistance) {
      best = tab.area;
      bestDistance = distance;
    }
  }
  return best;
}

/// Draws [tab] on [canvas]: its see-through ground in [ground] and its name
/// over it; the whole at [tabOverHead] when [faint] (its name over a head
/// it cannot move off, the emulator audit of 2026-12-12). [cell] is the
/// square's size. Out of case_grid.dart (kept under 2000 lines).
void paintAreaTab(
  Canvas canvas,
  AreaTab tab,
  Color ground, {
  required double cell,
  bool faint = false,
}) {
  final painter = tab.written();
  if (faint) {
    canvas.saveLayer(
      tab.box.inflate(cell * 0.05),
      Paint()..color = const Color.fromRGBO(0, 0, 0, tabOverHead),
    );
  }
  canvas.save();
  // Move to where the tab meets the wall, x running along the wall. Down a
  // column: x runs down, the wall (the long edge) on the left, the tops of
  // the letters to the right (2026-12-09).
  if (tab.turned) {
    canvas
      ..translate(tab.at.dx + tab.height, tab.at.dy)
      ..rotate(1.5707963267948966);
  } else {
    canvas.translate(tab.at.dx, tab.at.dy);
  }
  // A tab on the bottom of its squares stands on the wall below: its flat
  // edge there, its slant at the top (2026-12-07).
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
      Paint()..color = ground,
    )
    ..translate(tab.pad, (tab.height - painter.height) / 2);
  painter
    ..paint(canvas, Offset.zero)
    ..dispose();
  canvas.restore();
  if (faint) canvas.restore();
}
