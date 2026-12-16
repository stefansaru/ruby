/// Which way round an object with a back is drawn (APP-UX-016).
library;

import '../data/christmas.dart' show findSetting;
import '../data/settings.dart';
import '../engine/model.dart';

/// A side of a drawing, or of a room seen on the grid: left or right.
enum Back { left, right }

/// Where the back is in each drawing of an object with a back
/// ([backedKinds]): the headboard of a bed, the backrest of a sofa, a
/// seat or a bench, the body of a piano, the taps of a bath, the
/// splashback of a worktop (the chair's two drawings went with the chair
/// on 2026-12-11: the round stool that took its place has no back); and
/// the window of a window seat standing
/// ([windowSeatKinds], GEN-080), which turns to its outer wall instead of
/// the nearer one. By the drawing's name under `assets/art/`.
///
/// Looked at drawing by drawing on 2026-12-02 (docs/Art.md section
/// 12.23). A drawing that is not listed is drawn as it is: a front view
/// whose back is at the top (a sofa lying across, a bed lying down, an
/// armchair), which a mirror left to right cannot move.
const Map<String, Back> drawnBacks = <String, Back>{
  'wide/bed_h1': Back.left,
  'wide/bed_h2': Back.left,
  'wide/two-seat_sofa_v1': Back.left,
  'wide/two-seat_sofa_v2': Back.left,
  'wide/long_sofa_v1': Back.left,
  'wide/long_sofa_v2': Back.left,
  'wide/piano_v1': Back.left,
  'wide/piano_v2': Back.left,
  'wide/bathtub_h1': Back.left,
  'wide/bathtub_h2': Back.left,
  'wide/kitchen_worktop_v1': Back.left,
  'wide/kitchen_worktop_v2': Back.left,
  // The train's, drawn on 2026-12-03 (input/new17): lying down, the
  // carriage wall (the berth) or the window (the paired seats) at the left.
  'wide/bunk_berth_v1': Back.left,
  'wide/bunk_berth_v2': Back.left,
  'wide/seat_pair_table_v1': Back.left,
  'wide/seat_pair_table_v2': Back.left,
  // Drawn on 2026-12-04 (input/new19): lying down, the bar at the left and
  // its stools at the right.
  'wide/bar_counter_v1': Back.left,
  'wide/bar_counter_v2': Back.left,
  // Redrawn on 2026-12-13 (owner, the disputed 44): standing, its mirror
  // at the left. Its second standing drawing has no mirror and is drawn as
  // it is.
  'wide/vanity_unit_v1': Back.left,
  // Drawn on 2026-12-03 (docs/Art.md 12.27): standing, the window at the
  // left; lying, at the top. A window seat turns its window to the outer
  // wall its place has ([windowSeatFacing], GEN-080), not to the nearer
  // wall.
  'wide/window_seat_v1': Back.left,
  'wide/window_seat_v2': Back.left,
  'objects/bunk': Back.right,
  // Both seats have their backrest at the left (looked at on 2026-12-13:
  // the second was listed at the right, a drawing older than today's).
  'objects/train_seat': Back.left,
  'objects/train_seat_2': Back.left,
  'objects/garden_bench': Back.right,
  'objects/garden_bench_2': Back.left,
  // The standing wardrobes (owner, 2026-12-11, round 3 of the pilot;
  // docs/ArtStyle.md 3): seen from the side, the doors and their handle at
  // the right, the back at the LEFT. Listed on 2026-12-13, when the owner
  // saw one at a room's right wall with its doors to the wall (13.jpeg):
  // they were drawn so since 2026-12-11 but this table still waited for
  // them, so they were drawn as they are, never turned. The bookcase is
  // never stood up (owner, 2026-12-11: "Never stand it").
  'wide/wardrobe_v1': Back.left,
  'wide/wardrobe_v2': Back.left,
  // The back-room cupboards (areaDrawings, 2026-12-16), the wardrobe's own
  // standing drawings recoloured: the doors and handle at the right too.
  // Not listed when they were made, they stood with their doors to the
  // Laundry's right wall (owner, 2026-12-16, more99/
  // compare_wardrobe_cat-easy-178.png: "the wardrobe in the top right
  // corner is facing the wrong way"). Every area drawing of a backed kind
  // is now listed (facing_test).
  'wide/wardrobe_backroom_v1': Back.left,
  'wide/wardrobe_backroom_v2': Back.left,
  // The larder shelves standing (looked at on 2026-12-16, with the
  // wardrobe): seen from the side, the wooden back at the left and the
  // shelves of jars open to the right. Lying across they face the camera
  // and stay as drawn.
  'wide/larder_shelves_v1': Back.left,
  'wide/larder_shelves_v2': Back.left,
};

/// The side of its area whose wall is nearer the object of [c] on the
/// squares [group], or null when there is none to turn its back to.
///
/// A wall is the area's border or the grid's outline. From each row of
/// the object, the squares of its area are counted leftwards from its
/// leftmost square there, and rightwards from its rightmost, up to the
/// first square that is not in the area; each side takes its fewest. The
/// side with fewer is nearer. Null for an object of a kind without a back
/// ([backedKinds]), a cornered one (its shape is fixed: a mirror would
/// change it), and one exactly in the middle (as many squares each way):
/// that one is drawn as it is. Pure: no Flutter.
///
/// A tie whose one side is the grid's outline (off the grid or a hole in
/// it) and whose other is an area's border goes to the grid's edge (owner,
/// 2026-12-07, problem 114, `input/problem114.jpeg`: "if Couch is adjacent
/// to grid border should be back against the grid because otherwise it
/// looks weird"; ruled "Grid edge wins a tie"). The side's wall is the one
/// beyond its fewest squares, on any row that has that fewest. Two borders
/// or two edges in a tie: drawn as it is.
///
/// The owner's book page (`input/problem36.png`, 2026-12-02): the sofa on
/// column 5, rows 1 and 2, has the grid's edge on its right and two squares
/// of First Class or more on its left: its wall is the right one.
Back? nearerWall(CaseDef c, List<int> group) {
  if (group.isEmpty) return null;
  final first = c.cells[group.first];
  if (first.kind < 0 || !backedKinds.contains(c.kinds[first.kind].name)) {
    return null;
  }
  final rows = <int>{for (final x in group) c.cells[x].row};
  final cols = <int>{for (final x in group) c.cells[x].col};
  // Round a corner: neither in a line nor one square.
  if (rows.length > 1 && cols.length > 1) return null;
  final grid = c.grids[first.grid];
  bool inArea(int r, int k) {
    if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
    final at = grid.cellAt[r][k];
    return at >= 0 && c.cells[at].area == first.area;
  }

  // Beyond the area at (r, k): the grid's outline (off the grid or a hole)
  // rather than another area.
  bool edge(int r, int k) =>
      r < 0 ||
      k < 0 ||
      r >= grid.rows ||
      k >= grid.cols ||
      grid.cellAt[r][k] < 0;

  int? left;
  int? right;
  // Whether the wall at the side's fewest is the grid's outline on some row.
  var leftEdge = false;
  var rightEdge = false;
  for (final r in rows) {
    final here = <int>[
      for (final x in group)
        if (c.cells[x].row == r) c.cells[x].col,
    ];
    final lo = here.reduce((int a, int b) => a < b ? a : b);
    final hi = here.reduce((int a, int b) => a > b ? a : b);
    var l = 0;
    while (inArea(r, lo - l - 1)) {
      l++;
    }
    var h = 0;
    while (inArea(r, hi + h + 1)) {
      h++;
    }
    final le = edge(r, lo - l - 1);
    final he = edge(r, hi + h + 1);
    if (left == null || l < left) {
      left = l;
      leftEdge = le;
    } else if (l == left) {
      leftEdge = leftEdge || le;
    }
    if (right == null || h < right) {
      right = h;
      rightEdge = he;
    } else if (h == right) {
      rightEdge = rightEdge || he;
    }
  }
  if (left == right) {
    // A tie: the grid's edge wins over an area's border (owner, 2026-12-07,
    // problem 114); two of a kind stay as drawn.
    if (leftEdge == rightEdge) return null;
    return leftEdge ? Back.left : Back.right;
  }
  return left! < right! ? Back.left : Back.right;
}

/// True when [drawing] (its name under `assets/art/`, such as
/// `objects/seat` or `wide/bed_h1`), laid as it is on the squares [group]
/// of [c], is mirrored left to right, so that its back is at the nearer
/// wall ([nearerWall]). Owner, 2026-12-02 (`input/problem36.png`): "The
/// sofa placed towards the wall makes less sense, than a sofa flipped
/// horizontally in this case. So does the bed."
///
/// A window seat ([windowSeatKinds]) turns its window to the outer wall of
/// its room instead ([windowSeatFacing], GEN-080; owner, 2026-12-05,
/// problem 108: "The window seat should be adjacent to the wall, perhaps
/// flipped horizontally").
bool mirrorBack(CaseDef c, List<int> group, String drawing) {
  final back = drawnBacks[drawing];
  if (back == null) return false;
  final wall = windowSeatOf(c, group)
      ? windowSeatFacing(c, group)
      : pairFacing(c, group) ?? nearerWall(c, group);
  return wall != null && wall != back;
}

/// Where the back of the one-square object of [c] on the squares [group]
/// goes when its kind faces its neighbours in turn ([facingPairKinds]):
/// counting the objects of its kind in its area and its row from the left,
/// the first's back at the left, the second's at the right, the third's at
/// the left again, so that each two face each other (owner, 2026-12-13,
/// B-19 option B). Null for any other object and for one alone in its row,
/// which turns its back to the nearer wall ([nearerWall]). Pure: no
/// Flutter.
Back? pairFacing(CaseDef c, List<int> group) {
  if (group.length != 1) return null;
  final x = c.cells[group.first];
  if (x.kind < 0 || !facingPairKinds.contains(c.kinds[x.kind].name)) {
    return null;
  }
  var before = 0;
  var all = 0;
  for (final y in c.cells) {
    if (y.grid == x.grid &&
        y.area == x.area &&
        y.row == x.row &&
        y.kind == x.kind) {
      all++;
      if (y.col < x.col) before++;
    }
  }
  // Alone in its row: it turns to the nearer wall as before.
  if (all < 2) return null;
  return before.isEven ? Back.left : Back.right;
}

/// Whether the object of [c] on the squares [group] is a window seat
/// ([windowSeatKinds]).
bool windowSeatOf(CaseDef c, List<int> group) {
  if (group.isEmpty) return false;
  final kind = c.cells[group.first].kind;
  return kind >= 0 && windowSeatKinds.contains(c.kinds[kind].name);
}

/// The side, left or right, of the outer wall a standing window seat of
/// [c] on the squares [group] has its window on (GEN-080), or null when
/// it lies across (its window is at the top, which a mirror cannot move)
/// or has none. Asks [windowWall], as the generator and the ship check
/// do: beyond an outer wall is the grid's outline or a room outdoors (a
/// room of no known place counts as indoors). Pure: no Flutter.
Back? windowSeatFacing(CaseDef c, List<int> group) =>
    switch (windowSeatWall(c, group)) {
      WindowWall.left => Back.left,
      WindowWall.right => Back.right,
      WindowWall.top || null => null,
    };

/// The outer wall, above, left or right, that the window of the window
/// seat of [c] on the squares [group] is on (GEN-080), or null when it has
/// none (a hand-written case). As [windowSeatFacing], but lying across too.
WindowWall? windowSeatWall(CaseDef c, List<int> group) {
  if (group.isEmpty) return null;
  final first = c.cells[group.first];
  final grid = c.grids[first.grid];
  final place = findSetting(c.setting);
  bool indoor(int area) {
    final name = c.areas[area].name;
    for (final s in place?.areas ?? const <AreaSpec>[]) {
      if (s.name == name) return s.indoor;
    }
    return true;
  }

  return windowWall(
    <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
    (int r, int k) {
      if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return true;
      final at = grid.cellAt[r][k];
      return at < 0 || !indoor(c.cells[at].area);
    },
  );
}

/// How thick the grid draws a long object, as a share of a square: its
/// drawing is centred across its squares and 0.95 of a square deep, so
/// that 0.025 of floor shows on each long side (`CaseGrid`).
const double longDepth = 0.95;

/// Where the window lies across the depth of each drawing of a window seat
/// ([windowSeatKinds]): from its first row (lying across, the window at
/// the top) or column (standing, at the left) to the one after its last,
/// in pixels of the drawing's depth of 80. Measured with PIL on
/// 2026-12-06: lying, the cream frame, the glass and the frame's lower
/// outline run from row 1 to row 23 (the seat's back starts at 24); standing, the open
/// casement runs from column 1 to column 20 (the seat's outline starts at
/// 21). [windowSeatShift] lays the end, the couch's back, on the wall line's
/// inner edge; the window (23 and 20 pixels, about a quarter of a square,
/// nearly three times the wall line's 0.09) is cut off there since
/// 2026-12-13, the wall's own window drawn in its place.
const Map<String, (int, int)> windowBands = <String, (int, int)>{
  'wide/window_seat_h1': (1, 24),
  'wide/window_seat_h2': (1, 24),
  'wide/window_seat_v1': (1, 21),
  'wide/window_seat_v2': (1, 21),
};

/// The depth in pixels of every window seat drawing (160 by 80 lying,
/// 80 by 160 standing).
const int windowDrawingDepth = 80;

/// How a window seat is laid onto its wall: the wall its window is on, how
/// far the drawing is moved towards it, and how far past its squares' edge
/// it then reaches, each as a share of a square.
typedef WindowSeatShift = ({WindowWall wall, double by, double reach});

/// How far the drawing [drawing] of the window seat of [c] on the squares
/// [group] is moved towards its window wall ([windowSeatWall]): until the
/// couch's back (the end of its window, [windowBands]) touches the inner
/// edge of the wall line, which the grid draws [wallShare] of a square
/// thick and centred on the squares' edge. The grid cuts the window off
/// there and draws the wall's own window instead (owner, 2026-12-13, B-12
/// option B); until then the whole window lay over the wall line and past
/// it, into the room beyond or the margin round the grid (APP-UX-016;
/// owner, 2026-12-06, of
/// `output/round_1206/window_zoom_right.png`: "not the window must be
/// touching the wall but the couch itself must be touching the wall"; on
/// the window then too deep for the room, ruled "Spill past the wall").
/// Earlier the same day the window's outer edge lay on the line's outer
/// edge, leaving the couch a window's depth from the wall (docs/History.md).
/// Null for any other object, a drawing with no band, or a seat with no
/// outer wall. Pure: no Flutter.
WindowSeatShift? windowSeatShift(
  CaseDef c,
  List<int> group,
  String drawing,
  double wallShare,
) {
  if (!windowSeatOf(c, group)) return null;
  final band = windowBands[drawing];
  if (band == null) return null;
  final wall = windowSeatWall(c, group);
  if (wall == null) return null;
  final start = band.$1 / windowDrawingDepth;
  final end = band.$2 / windowDrawingDepth;
  final by = (1 - longDepth) / 2 + longDepth * end - wallShare / 2;
  return (
    wall: wall,
    by: by,
    reach: by - (1 - longDepth) / 2 - longDepth * start,
  );
}
