/// The squares a grid word of a statement means (owner, 2026-12-14): a
/// glossary card opened from "column 3", "row 2", "a corner of the grid"
/// or "the edge" in a statement on a case lights those squares on the
/// board under it, as an area's or an object's card lights theirs, and
/// shows only its text. The word "window" or "door" of "in front of a
/// window" lights every window or door of the case and the squares in
/// front of each (owner, 2026-12-18; `openingWordLit`).
library;

import 'clue.dart';
import 'model.dart';

/// The glossary words about the grid's own squares whose card lights them.
const Set<String> gridWordTerms = <String>{'rowcol', 'edge', 'corner'};

/// The squares the word [term] of statement [clue] in [c] means: the row or
/// column it names, the corners of the grid, its edge squares; empty for
/// any other word or statement (then the card keeps its picture).
Set<int> gridWordSquares(CaseDef c, Clue clue, String term) {
  if (!gridWordTerms.contains(term)) return const <int>{};
  var test = switch (clue) {
    Is(:final test) => test,
    Negated(inner: Is(:final test)) => test,
    _ => null,
  };
  while (test is Not) {
    test = test.inner;
  }
  final means = switch ((term, test)) {
    ('rowcol', InRow() || InCol()) => test,
    ('corner', GridCorner()) => test,
    ('edge', OnBorder()) => test,
    _ => null,
  };
  if (means == null) return const <int>{};
  return <int>{
    for (final x in c.cells)
      if (means.test(c, x.index)) x.index,
  };
}

/// The glossary words for a door or a window whose card, opened from a
/// statement, lights them all (owner, 2026-12-18).
const Set<String> openingWordTerms = <String>{'window', 'door'};

/// What the word [term] of statement [clue] in [c] means on the board
/// (owner, 2026-12-18: "For windows please highlight windows and their
/// squares in front of each. Similar for doors, highlight them and what is
/// in front of each"; APP-UX-004): for "window" in "in front of a window"
/// every window of the map and every square in front of one, for "door" in
/// "in front of a door" every door, open or closed (GEN-097), and its
/// squares, on both sides of a door between two squares. The squares are
/// the ones `FrontOf.holds` counts. Nothing for any other word or
/// statement, and nothing for a card a long press on one opening opened
/// (that lights only its opening).
({List<Opening> openings, Set<int> squares}) openingWordLit(
  CaseDef c,
  Clue clue,
  String term,
) {
  const none = (openings: <Opening>[], squares: <int>{});
  if (!openingWordTerms.contains(term)) return none;
  final door = term == 'door';
  if (!_saysFront(clue, door)) return none;
  final front = FrontOf(door: door);
  return (
    openings: <Opening>[
      for (final o in c.openings)
        if (o.isDoor == door) o,
    ],
    squares: <int>{
      for (final x in c.cells)
        if (front.test(c, x.index)) x.index,
    },
  );
}

/// Whether [clue] says "in front of a door" ([door]) or "of a window".
bool _saysFront(Clue clue, bool door) {
  bool look(CellTest t) => switch (t) {
    Not(:final inner) => look(inner),
    FrontOf(door: final d) => d == door,
    _ => false,
  };
  return switch (clue) {
    Is(:final test) ||
    OnlyOne(:final test) ||
    AllOthers(:final test) ||
    Count(:final test) ||
    Group(:final test) => look(test),
    Negated(:final inner) => _saysFront(inner, door),
    _ => false,
  };
}
