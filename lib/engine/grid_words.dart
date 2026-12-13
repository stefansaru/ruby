/// The squares a grid word of a statement means (owner, 2026-12-14): a
/// glossary card opened from "column 3", "row 2", "a corner of the grid"
/// or "the edge" in a statement on a case lights those squares on the
/// board under it, as an area's or an object's card lights theirs, and
/// shows only its text.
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
