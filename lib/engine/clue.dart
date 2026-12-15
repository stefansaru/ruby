/// Clue types. Every clue has one exact meaning, given by [Clue.holds];
/// the wording shown to the player is derived from the same object
/// (see wording.dart), so the text and the check cannot drift apart.
library;

import 'model.dart';

/// A yes/no question about one square: "is it in the Kitchen?".
sealed class CellTest {
  const CellTest();
  bool test(CaseDef c, int cell);
}

class InArea extends CellTest {
  const InArea(this.areas);
  final Set<int> areas;
  @override
  bool test(CaseDef c, int cell) => areas.contains(c.cells[cell].area);
}

class OnKind extends CellTest {
  const OnKind(this.kind);
  final int kind;
  @override
  bool test(CaseDef c, int cell) => c.cells[cell].kind == kind;
}

/// Beside = directly above, below, left or right, and in the same area.
/// The object someone is on is not beside them: the other squares of a
/// bed do not count for whoever is on the bed (GEN-047).
class BesideKind extends CellTest {
  const BesideKind(this.kind, {this.exactly});
  final int kind;
  final int? exactly;

  int count(CaseDef c, int cell) {
    var n = 0;
    for (final s in Side.values) {
      final o = c.neighbor(cell, s);
      if (o >= 0 &&
          c.cells[o].area == c.cells[cell].area &&
          c.cells[o].kind == kind &&
          !c.sameObject(cell, o)) {
        n++;
      }
    }
    return n;
  }

  @override
  bool test(CaseDef c, int cell) {
    final n = count(c, cell);
    return exactly == null ? n > 0 : n == exactly;
  }
}

/// The objects that cross from one area to another, a statement beside
/// which says its area (GEN-106 as amended on 2026-12-15).
const Set<String> crossingKinds = <String>{'footbridge', 'plank bridge'};

/// Whether a statement about being beside a [kind] in case [c] says its
/// area: ", in the same area as the plank bridge" (GEN-106). True when an
/// object of that kind has a square next to it, directly above, below, left
/// or right, in another area that a piece could stand on: there "beside"
/// would seem to hold and does not ([BesideKind] counts its own area only).
/// Owner, 2026-12-14 00:26 (input/beside_same_area.png): "Why is 'beside the
/// plank bridge' not valid on the Path?"; said "only where it matters".
///
/// Only for a crossing, whose two ends lie in other areas ([crossingKinds]):
/// owner, 2026-12-15 (input/46.jpeg, "beside a street lamp, in the same
/// area as the street lamp" on a platform): "it sounds weird ... let's just
/// give this additional hint only for footbridges or similar that have
/// different start and end areas".
bool besideCrossesAreas(CaseDef c, int kind) {
  if (!crossingKinds.contains(c.kinds[kind].name)) return false;
  for (var o = 0; o < c.cells.length; o++) {
    if (c.cells[o].kind != kind) continue;
    for (final s in Side.values) {
      final n = c.neighbor(o, s);
      if (n >= 0 && c.cells[n].area != c.cells[o].area && c.canOccupy(n)) {
        return true;
      }
    }
  }
  return false;
}

/// The areas other than its own that a statement about being beside a
/// [kind] in case [c] leaves out among [squares]: each square of [squares]
/// that is next to an object of that kind across an area's border, beside
/// none in its own area, gives its area (GEN-106). A hint step says why
/// those squares do not count: "The **Path** is another area, so its
/// squares are not **beside** it."
List<int> besideOtherAreas(CaseDef c, int kind, Iterable<int> squares) {
  final beside = BesideKind(kind);
  final out = <int>[];
  for (final x in squares) {
    if (beside.test(c, x) || c.cells[x].kind == kind) continue;
    final area = c.cells[x].area;
    if (out.contains(area)) continue;
    for (final s in Side.values) {
      final o = c.neighbor(x, s);
      if (o >= 0 && c.cells[o].kind == kind && c.cells[o].area != area) {
        out.add(area);
        break;
      }
    }
  }
  return out..sort();
}

/// In front of a door or window: on either side of it. Every door counts,
/// open or closed (GEN-097).
class FrontOf extends CellTest {
  const FrontOf({required this.door});
  final bool door;
  @override
  bool test(CaseDef c, int cell) {
    for (final s in Side.values) {
      final o = c.openingAt(cell, s);
      if (o != null && o.isDoor == door) return true;
    }
    return false;
  }
}

class InRow extends CellTest {
  const InRow(this.row);
  final int row;
  @override
  bool test(CaseDef c, int cell) => c.cells[cell].row == row;
}

class InCol extends CellTest {
  const InCol(this.col);
  final int col;
  @override
  bool test(CaseDef c, int cell) => c.cells[cell].col == col;
}

class InGrid extends CellTest {
  const InGrid(this.grid);
  final int grid;
  @override
  bool test(CaseDef c, int cell) => c.cells[cell].grid == grid;
}

/// On the outline of the grid.
class OnBorder extends CellTest {
  const OnBorder();
  @override
  bool test(CaseDef c, int cell) =>
      Side.values.any((Side s) => c.neighbor(cell, s) < 0);
}

/// A corner of the grid: two outline sides that meet.
class GridCorner extends CellTest {
  const GridCorner();
  @override
  bool test(CaseDef c, int cell) {
    bool out(Side s) => c.neighbor(cell, s) < 0;
    return (out(Side.north) || out(Side.south)) &&
        (out(Side.west) || out(Side.east));
  }
}

/// A corner of its area: two walls that meet.
class AreaCorner extends CellTest {
  const AreaCorner();
  @override
  bool test(CaseDef c, int cell) {
    bool wall(Side s) => c.isWall(cell, s);
    return (wall(Side.north) || wall(Side.south)) &&
        (wall(Side.west) || wall(Side.east));
  }
}

/// Could see an object of this kind: looking straight along the row or
/// column, the first object met is of this kind. Walls stop the view unless
/// they have a window or an open door just there (a closed door stops it as
/// the wall does, GEN-097); any object stops the view behind it. The
/// object someone is on is not seen and does not stop their view (GEN-047).
class Sees extends CellTest {
  const Sees(this.kind);
  final int kind;
  @override
  bool test(CaseDef c, int cell) {
    for (final s in Side.values) {
      var at = cell;
      while (true) {
        if (!c.viewPasses(at, s)) break;
        final next = c.neighbor(at, s);
        final k = c.cells[next].kind;
        if (k >= 0 && !c.sameObject(cell, next)) {
          if (k == kind) return true;
          break;
        }
        at = next;
      }
    }
    return false;
  }
}

/// An object of this kind is somewhere else in the same row (or column),
/// and the person is not on one (GEN-066; owner, 2026-12-03, problem 54:
/// "Not on it; say so"): whoever stands on a rug has no rug in their
/// column, even with a second rug further along it. The object someone is
/// on does not count either (GEN-047).
class LineHas extends CellTest {
  const LineHas(this.kind, {required this.row});
  final int kind;
  final bool row;
  @override
  bool test(CaseDef c, int cell) {
    final me = c.cells[cell];
    if (me.kind == kind) return false;
    for (final o in c.cells) {
      if (o.grid != me.grid || o.kind != kind || o.index == cell) continue;
      if (c.sameObject(cell, o.index)) continue;
      if (row ? o.row == me.row : o.col == me.col) return true;
    }
    return false;
  }
}

class Not extends CellTest {
  const Not(this.inner);
  final CellTest inner;
  @override
  bool test(CaseDef c, int cell) => !inner.test(c, cell);
}

/// Which people a counting clue talks about.
class Selector {
  const Selector.any() : gender = null, trait = null, negate = false;
  const Selector.gender(Gender this.gender) : trait = null, negate = false;
  const Selector.trait(String this.trait, {this.negate = false})
    : gender = null;

  final Gender? gender;
  final String? trait;
  final bool negate;

  /// The silent piece is a thing ([Person.isThing]): it is no man and no
  /// woman and wears nothing, so only "anyone" counts it. So since
  /// 2026-12-01 for what is lost at Christmas, when its statements began
  /// to count men and women; since 2026-12-02 for the silent piece of
  /// every case (GEN-059: a ruby is no man, and a mouse no female cat).
  bool matches(Person p) {
    if (p.isThing) return gender == null && trait == null;
    if (gender != null) return p.gender == gender;

    if (trait != null) return p.traits.contains(trait) != negate;
    return true;
  }
}

/// How two people stand relative to each other.
enum RelKind {
  /// Direction: [Rel.a] is the row sign, [Rel.b] the column sign
  /// (-1 above/left, 1 below/right, 0 any). Same grid.
  direction,

  /// Exact offset: subject row - other row == a, column likewise;
  /// null leaves that axis free. Same grid.
  offset,
  diagonal,
  sameArea,
  notSameArea,
  sameGrid,

  /// Same row and column, on different grids.
  samePosition,

  /// Exactly [Rel.a] steps apart, counting rows plus columns. Same grid.
  distance,
}

sealed class Clue {
  const Clue();

  /// The person who makes the statement; null for a general clue.
  int? get subject;

  bool holds(CaseDef c, List<int> pos);
}

/// "[subject] was ...": a statement about the square the subject stood on.
class Is extends Clue {
  const Is(this.subject, this.test);
  @override
  final int subject;
  final CellTest test;
  @override
  bool holds(CaseDef c, List<int> pos) => test.test(c, pos[subject]);
}

class Rel extends Clue {
  const Rel(this.subject, this.other, this.kind, {this.a, this.b});
  @override
  final int subject;
  final int other;
  final RelKind kind;
  final int? a;
  final int? b;

  /// The relation between a square for the subject and one for the other.
  bool between(CaseDef c, int x, int y) {
    final s = c.cells[x];
    final o = c.cells[y];
    final same = s.grid == o.grid;
    final dr = s.row - o.row;
    final dc = s.col - o.col;
    switch (kind) {
      case RelKind.direction:
        return same && (a == 0 || dr.sign == a) && (b == 0 || dc.sign == b);
      case RelKind.offset:
        return same && (a == null || dr == a) && (b == null || dc == b);
      case RelKind.diagonal:
        return same && dr != 0 && dr.abs() == dc.abs();
      case RelKind.sameArea:
        return s.area == o.area;
      case RelKind.notSameArea:
        return s.area != o.area;
      case RelKind.sameGrid:
        return same;
      case RelKind.samePosition:
        return !same && dr == 0 && dc == 0;
      case RelKind.distance:
        return same && dr.abs() + dc.abs() == a;
    }
  }

  @override
  bool holds(CaseDef c, List<int> pos) => between(c, pos[subject], pos[other]);
}

/// Nobody else was in the subject's area, not even the silent piece.
class Alone extends Clue {
  const Alone(this.subject);
  @override
  final int subject;
  @override
  bool holds(CaseDef c, List<int> pos) {
    final area = c.cells[pos[subject]].area;
    for (var p = 0; p < pos.length; p++) {
      if (p != subject && c.cells[pos[p]].area == area) return false;
    }
    return true;
  }
}

/// Exactly the subject and [others] were in the subject's area.
class AloneWith extends Clue {
  const AloneWith(this.subject, this.others);
  @override
  final int subject;
  final List<int> others;
  @override
  bool holds(CaseDef c, List<int> pos) {
    final area = c.cells[pos[subject]].area;
    for (var p = 0; p < pos.length; p++) {
      if (p == subject) continue;
      if ((c.cells[pos[p]].area == area) != others.contains(p)) return false;
    }
    return true;
  }
}

/// Exactly [count] other people matching [who] were in the subject's area.
class Others extends Clue {
  const Others(this.subject, this.who, this.count);
  @override
  final int subject;
  final Selector who;
  final int count;
  @override
  bool holds(CaseDef c, List<int> pos) {
    final area = c.cells[pos[subject]].area;
    var n = 0;
    for (var p = 0; p < pos.length; p++) {
      if (p != subject &&
          who.matches(c.people[p]) &&
          c.cells[pos[p]].area == area) {
        n++;
      }
    }
    return n == count;
  }
}

/// The subject was the only person for whom [test] is true.
class OnlyOne extends Clue {
  const OnlyOne(this.subject, this.test);
  @override
  final int subject;
  final CellTest test;
  @override
  bool holds(CaseDef c, List<int> pos) {
    for (var p = 0; p < pos.length; p++) {
      if (test.test(c, pos[p]) != (p == subject)) return false;
    }
    return true;
  }
}

/// [test] is true for everyone except the subject.
class AllOthers extends Clue {
  const AllOthers(this.subject, this.test);
  @override
  final int subject;
  final CellTest test;
  @override
  bool holds(CaseDef c, List<int> pos) {
    for (var p = 0; p < pos.length; p++) {
      if (test.test(c, pos[p]) == (p == subject)) return false;
    }
    return true;
  }
}

/// General clue: exactly [count] people satisfy [test].
class Count extends Clue {
  const Count(this.test, this.count);
  final CellTest test;
  final int count;
  @override
  int? get subject => null;
  @override
  bool holds(CaseDef c, List<int> pos) =>
      pos.where((int x) => test.test(c, x)).length == count;
}

/// General clue: more people were in area [more] than in area [fewer].
class More extends Clue {
  const More(this.more, this.fewer);
  final int more;
  final int fewer;
  @override
  int? get subject => null;
  @override
  bool holds(CaseDef c, List<int> pos) {
    var n = 0;
    for (final x in pos) {
      final area = c.cells[x].area;
      if (area == more) n++;
      if (area == fewer) n--;
    }
    return n > 0;
  }
}

/// General clue: [test] is true for every person matching [who].
class Group extends Clue {
  const Group(this.who, this.test);
  final Selector who;
  final CellTest test;
  @override
  int? get subject => null;
  @override
  bool holds(CaseDef c, List<int> pos) {
    for (var p = 0; p < pos.length; p++) {
      if (who.matches(c.people[p]) && !test.test(c, pos[p])) return false;
    }
    return true;
  }
}

/// A statement known to be false; used when a case has one liar.
class Negated extends Clue {
  const Negated(this.inner);
  final Clue inner;
  @override
  int? get subject => inner.subject;
  @override
  bool holds(CaseDef c, List<int> pos) => !inner.holds(c, pos);
}

/// The opposite of [clue], kept as simple as possible.
Clue negate(Clue clue) => switch (clue) {
  Is(:final int subject, :final CellTest test) => Is(
    subject,
    test is Not ? test.inner : Not(test),
  ),
  Negated(:final Clue inner) => inner,
  _ => Negated(clue),
};
