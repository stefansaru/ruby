/// Where on its area an area's name goes, as squares (APP-UX-008). Pure:
/// no Flutter and no words; the tab's painter measures the name and asks
/// here for the squares.
library;

/// A spot for a tab: its row, its first column and how many squares it
/// spans, on one grid.
typedef TabSpot = (int row, int col, int length);

/// Where [want] squares of one area lie side by side in one row, the tab
/// at their top: the first such run, top to bottom and left to right, with
/// no object on any of them and the area's own wall above every one (the
/// tab hangs from that wall); failing that, the first with no object
/// anywhere in the area; failing that, the first over objects (a tab is
/// see-through); null when no row of the area has [want] of its squares
/// side by side (the caller then shrinks the name, as before 2026-12-08).
///
/// [mine] says whether the square at row `r`, column `k` (from 0) is the
/// area's (false off the grid); [bare] whether it holds no object (asked
/// only of the area's own squares). [rows] and [cols] are the grid's size.
///
/// Owner, 2026-12-08 (input/5: "Loc de joacă" squeezed into the
/// Playground's one square under its top wall while its third and sixth
/// rows had room), ruled "prefer empty squares"; the same night, so that a
/// name does not hang mid-area, an empty run under the area's top wall
/// first. From 2026-12-07 until then the area's top rows came first, then
/// its bottom rows, then the others, and a name set narrower in one square
/// counted as fitting.
TabSpot? tabSpot({
  required int rows,
  required int cols,
  required int want,
  required bool Function(int r, int k) mine,
  required bool Function(int r, int k) bare,
}) {
  if (want < 1 || want > cols) return null;
  TabSpot? hanging;
  TabSpot? clear;
  TabSpot? covered;
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k + want <= cols; k++) {
      var whole = true;
      var empty = true;
      var walled = true;
      for (var i = k; i < k + want && whole; i++) {
        whole = mine(r, i);
        if (!whole) break;
        if (!bare(r, i)) empty = false;
        if (mine(r - 1, i)) walled = false;
      }
      if (!whole) continue;
      if (empty && walled) {
        hanging ??= (r, k, want);
      } else if (empty) {
        clear ??= (r, k, want);
      } else {
        covered ??= (r, k, want);
      }
    }
  }
  return hanging ?? clear ?? covered;
}
