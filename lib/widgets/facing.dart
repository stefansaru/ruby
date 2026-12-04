/// Which way round an object with a back is drawn (APP-UX-016).
library;

import '../data/settings.dart';
import '../engine/model.dart';

/// A side of a drawing, or of a room seen on the grid: left or right.
enum Back { left, right }

/// Where the back is in each drawing of an object with a back
/// ([backedKinds]): the headboard of a bed, the backrest of a sofa, a
/// chair, a seat or a bench, the body of a piano, the taps of a bath, the
/// splashback of a worktop. By the drawing's name under `assets/art/`.
///
/// Looked at drawing by drawing on 2026-12-02 (docs/Art.md section
/// 12.23). A drawing that is not listed is drawn as it is: a front view
/// whose back is at the top (a sofa lying across, a bed lying down, an
/// armchair), which a mirror left to right cannot move.
const Map<String, Back> drawnBacks = <String, Back>{
  'wide/bed_h1': Back.left,
  'wide/bed_h2': Back.left,
  'wide/sofa_v1': Back.left,
  'wide/sofa_v2': Back.left,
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
  // Drawn on 2026-12-04 (input/new20): standing, the front window at the
  // left; lying, at the top.
  'wide/control_console_v1': Back.left,
  'wide/control_console_v2': Back.left,
  'objects/bunk': Back.right,
  'objects/chair': Back.left,
  'objects/chair_2': Back.left,
  'objects/seat': Back.left,
  'objects/seat_2': Back.right,
  'objects/bench': Back.right,
  'objects/bench_2': Back.left,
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

  int? left;
  int? right;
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
    left = left == null || l < left ? l : left;
    right = right == null || h < right ? h : right;
  }
  if (left == right) return null;
  return left! < right! ? Back.left : Back.right;
}

/// True when [drawing] (its name under `assets/art/`, such as
/// `objects/seat` or `wide/bed_h1`), laid as it is on the squares [group]
/// of [c], is mirrored left to right, so that its back is at the nearer
/// wall ([nearerWall]). Owner, 2026-12-02 (`input/problem36.png`): "The
/// sofa placed towards the wall makes less sense, than a sofa flipped
/// horizontally in this case. So does the bed."
bool mirrorBack(CaseDef c, List<int> group, String drawing) {
  final back = drawnBacks[drawing];
  if (back == null) return false;
  final wall = nearerWall(c, group);
  return wall != null && wall != back;
}
