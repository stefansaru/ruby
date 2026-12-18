/// Which doors and windows a case needs on its map (GEN-034).
library;

import 'clue.dart';
import 'model.dart';

/// The openings of [c] a map keeps: every window (since 2026-12-10, when
/// every room indoors got its windows for the daylight, GEN-087; the owner:
/// windows stay clues, and the window seat counts as one), and the doors
/// that [clues] need: when a clue says "in front of a door", or is about
/// what someone can see, because a window or an open door lets people see
/// through a wall (a closed one stops the view, GEN-097, and is kept with
/// the open ones, so that the player sees where the view stops).
/// A door no clue needs is left off the map.
///
/// Both switches list every type and have no default, so a new clue or
/// test cannot be added without deciding here whether it reads openings.
List<Opening> usedOpenings(
  CaseDef c,
  List<Clue> clues, {
  bool keepDoors = false,
}) {
  // A place whose doors are a plan keeps every one of them on the map
  // (GEN-091; the generator says so, the engine reads no place data).
  if (keepDoors) return List<Opening>.of(c.openings);
  var doors = false;
  var sight = false;
  void look(CellTest t) {
    switch (t) {
      case Not(:final CellTest inner):
        look(inner);
      case FrontOf(:final bool door):
        if (door) doors = true;
      case Sees():
        sight = true;
      case InArea() ||
          OnKind() ||
          BesideKind() ||
          InRow() ||
          InCol() ||
          InGrid() ||
          OnBorder() ||
          GridCorner() ||
          AreaCorner() ||
          LineHas():
        break;
    }
  }

  void read(Clue clue) {
    switch (clue) {
      case Is(:final CellTest test) ||
          OnlyOne(:final CellTest test) ||
          AllOthers(:final CellTest test) ||
          Count(:final CellTest test) ||
          Group(:final CellTest test):
        look(test);
      case Negated(:final Clue inner):
        read(inner);
      case Rel() || Alone() || AloneWith() || Others() || More():
        break;
    }
  }

  clues.forEach(read);
  return <Opening>[
    for (final Opening o in c.openings)
      if (!o.isDoor || sight || doors) o,
  ];
}

/// Whether the side [side] of the square [cell] of [c] is on the board's
/// bottom edge: the south side of a square with no square under it, which
/// the board draws with no wall since 2026-12-18 (owner, "B, no bottom
/// wall"). No window or door stands there (GEN-107; owner, 2026-12-18,
/// "No openings there").
bool bottomEdge(CaseDef c, int cell, Side side) =>
    side == Side.south && c.neighbor(cell, side) < 0;
