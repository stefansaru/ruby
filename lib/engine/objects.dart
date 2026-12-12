/// Which squares make one object (GEN-046).
///
/// A bed is two squares, a long sofa three, a corner sofa three round a
/// corner. The rules never ask: every clue reads the kind of each square
/// on its own. Only drawing and the checks of a shipped case need to know
/// which squares belong together.
library;

import 'model.dart';

/// The vehicles, by the English (UK) name of their kind (the key every case
/// stores; the vehicle line of `landmarks` in lib/data/settings.dart and
/// the toboggan). The one list the engine keeps of them (GEN-078; owner,
/// 2026-12-05, "cats can be both on ("pe") the "vehicles", while people
/// can be "inside" the vehicles"): a person or a Christmas character on one
/// is "in" it ("She was in the car.", "Era în mașină."), a cat "on" it
/// ("She was on the car."), and the card of one says where in it one can
/// be. The engine reads no data (GEN-023), so the names are here.
const Set<String> vehicleKinds = <String>{
  'car', 'bus', 'tractor', 'boat', 'canoe', 'lifeboat', 'rickshaw', //
  'wagon', 'sleigh', 'toboggan',
};

/// The objects a person is IN that are no vehicle, by the English (UK)
/// name of their kind: the bathtub (owner, 2026-12-07, problem 118: "Why
/// can nobody be in the bathtub? People should be able to be in the
/// bath."; ruled "Everyone, every mode"). Its card says "People can be in
/// it." (`ObjectUse.getIn`); each language says "in the bathtub" with its
/// own word (its list of the objects one is in, `enInKinds` and the like).
///
/// The tent too since 2026-12-09 (owner, R08: "She was in the tent."):
/// its card says "People can be in it.".
const Set<String> inObjectKinds = <String>{bathKind, 'tent'};

/// The bathtub: in a Cats case it holds water and no cat (GEN-081).
const String bathKind = 'bathtub';

/// The objects that hold water, by the English (UK) name of their kind
/// (GEN-081; GEN-101: owner, 2026-12-12, input/8, "Cats don't go in the
/// water" covers the water floors and every object that holds water). The
/// engine's copy of the data's `waterKinds` (`KindSpec.holdsWater`), as
/// [vehicleKinds] is: the engine reads no data (GEN-023), and a test holds
/// the two lists equal.
const Set<String> waterObjectKinds = <String>{
  'bathtub',
  'fountain',
  'rock pool',
  'trough',
  'well',
  'ice hole',
  'waterfall',
};

/// True when object [kind] of case [c] is a vehicle ([vehicleKinds]).
bool isVehicle(CaseDef c, int kind) =>
    kind >= 0 && vehicleKinds.contains(c.kinds[kind].name);

/// True when object [kind] of case [c] holds water ([waterObjectKinds]).
bool holdsWater(CaseDef c, int kind) =>
    kind >= 0 && waterObjectKinds.contains(c.kinds[kind].name);

/// The squares the cats' water rule keeps every cat off (GEN-101; owner,
/// 2026-12-12, input/8): every square of a closed area (GEN-070) that no
/// cat can be on, the water and whatever stands in it that holds no cat
/// (a duck, the reeds, a swim ring), and every square of an object that
/// holds water. Not a boat, a raft, a canoe or a bridge on the water: a
/// cat may be there (owner, 2026-12-07, problem 121). What a tap on the
/// word "water" of the rule line lights.
Set<int> catWaterSquares(CaseDef c) => <int>{
  for (final x in c.cells)
    if (holdsWater(c, x.kind) ||
        (c.areas[x.area].closed && (x.kind < 0 || !c.canBeOnKind(x.kind))))
      x.index,
};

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
