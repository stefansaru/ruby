/// Which squares make one object (GEN-046).
///
/// A bed is two squares, a long sofa three, a corner sofa three round a
/// corner. The rules never ask: every clue reads the kind of each square
/// on its own. Only drawing and the checks of a shipped case need to know
/// which squares belong together.
library;

import 'model.dart';

/// The squares of every object: one list per object, each in reading
/// order, the lists in reading order of their first square. Squares of
/// the same kind and instance that touch are one object; a square with
/// the instance `.` is an object by itself.
List<List<int>> objectGroups(List<Cell> cells, List<GridDef> grids) {
  final groupOf = <int, List<int>>{};
  final out = <List<int>>[];
  for (final x in cells) {
    if (x.kind < 0 || groupOf.containsKey(x.index)) continue;
    final group = <int>[x.index];
    groupOf[x.index] = group;
    if (x.instance != '.') {
      final grid = grids[x.grid];
      final todo = <Cell>[x];
      while (todo.isNotEmpty) {
        final at = todo.removeLast();
        for (final (dr, dc) in const <(int, int)>[
          (0, 1),
          (1, 0),
          (0, -1),
          (-1, 0),
        ]) {
          final r = at.row + dr;
          final k = at.col + dc;
          if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) continue;
          final index = grid.cellAt[r][k];
          if (index < 0 || groupOf.containsKey(index)) continue;
          final y = cells[index];
          if (y.kind != x.kind || y.instance != x.instance) continue;
          groupOf[index] = group;
          group.add(index);
          todo.add(y);
        }
      }
      group.sort();
    }
    out.add(group);
  }
  return out;
}

/// The objects of case [c].
List<List<int>> objectsOf(CaseDef c) => objectGroups(c.cells, c.grids);

/// True when the squares of [group] lie in one row or one column.
bool inLine(CaseDef c, List<int> group) {
  final first = c.cells[group.first];
  return group.every((int x) => c.cells[x].row == first.row) ||
      group.every((int x) => c.cells[x].col == first.col);
}
