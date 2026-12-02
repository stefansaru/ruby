/// Which way round a long object with a fixed end is drawn (GEN-050).
library;

import '../data/settings.dart';
import '../engine/model.dart';

/// True when the long object of [c] on the squares [group] is drawn
/// mirrored along its length, so that its fixed end lies on its area's
/// edge: a diving board whose bottom or right end meets the pool's edge.
///
/// Every drawing of such an object has its fixed end at the top or the
/// left (docs/Art.md section 12.17), so it is mirrored exactly when the
/// fixed end is the bottom or right one ([mountEnd] gives 1). An object
/// of any other kind, a cornered one, or one whose ends are both on the
/// edge or both free (a hand-written case; the generator and the pack
/// check refuse it) is drawn as it is. Pure: no Flutter.
///
/// The owner's case (`input/problem33.jpeg`, 2026-12-01): a board on
/// column 4, rows 3 and 4 of a 4 by 4 pool case, the pool going on above
/// row 3 and the grid's edge below row 4. Its plate was drawn at row 3, in
/// the water; mirrored, it is drawn at row 4, on the edge.
bool mirrorAlong(CaseDef c, List<int> group) {
  if (group.length < 2) return false;
  final first = c.cells[group.first];
  if (first.kind < 0 || !mountedKinds.contains(c.kinds[first.kind].name)) {
    return false;
  }
  final grid = c.grids[first.grid];
  final end = mountEnd(
    <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
    (int r, int k) {
      if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
      final at = grid.cellAt[r][k];
      return at >= 0 && c.cells[at].area == first.area;
    },
  );
  return end == 1;
}
