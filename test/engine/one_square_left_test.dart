// After a placement, the person with one square left is selected next
// (owner, 2026-12-12; APP-GAM-019), counted from the board alone: the rows
// and columns of the people placed and the player's own crosses, never
// the statements or the solution.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';

import 'fixtures.dart';

void main() {
  test('APP-GAM-019 the board leaves its open squares to everyone waiting: '
      'the rows and columns of the people placed and the crosses go', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    // Nobody placed: every square someone can be on.
    expect(s.boardOpenSquares, <int>{
      for (final x in c.cells)
        if (c.canOccupy(x.index)) x.index,
    });
    expect(s.oneSquareLeft, -1);
    // Cora on her square takes row 3 and column 1.
    s.place(2, at(c, 3, 1));
    final open = s.boardOpenSquares;
    expect(open.any((int x) => c.cells[x].row == 2), isFalse);
    expect(open.any((int x) => c.cells[x].col == 0), isFalse);
    expect(open, isNot(contains(at(c, 2, 4))), reason: 'the table blocks');
    expect(open.length, 8);
    // A cross of the player's takes its square away.
    s.toggleNote(at(c, 1, 2));
    expect(s.boardOpenSquares, isNot(contains(at(c, 1, 2))));
  });

  test('APP-GAM-019 one square left: the first person waiting in the '
      "list's order, whoever's square it is", () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    s.place(2, at(c, 3, 1));
    // Every open square crossed but row 1, column 2: not Anna's square
    // (row 2, column 2), and still she is the one: the board alone counts.
    for (final x in s.boardOpenSquares.toList()) {
      if (x != at(c, 1, 2)) s.toggleNote(x);
    }
    expect(s.boardOpenSquares, <int>{at(c, 1, 2)});
    expect(s.oneSquareLeft, 0);
    // Everyone placed: nobody waits.
    final all = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      all.place(p, c.solution![p]);
    }
    expect(all.oneSquareLeft, -1);
  });

  test('APP-GAM-019 a placement on its square selects the person with one '
      'square left; a wrong one keeps the selection (APP-GAM-015)', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    // Every square crossed but Cora's (row 3, column 1) and Ben's (row 1,
    // column 4): once Cora stands on hers, one square is left.
    for (final x in s.boardOpenSquares.toList()) {
      if (x != at(c, 3, 1) && x != at(c, 1, 4)) s.toggleNote(x);
    }
    s.select(2);
    s.tap(at(c, 3, 1));
    expect(s.oneSquareLeft, 0);
    expect(s.selected, 0, reason: 'Anna, first in the list, waits');
    // Ben on a wrong square: the selection stays on him.
    final t = CaseSession(c);
    t.select(1);
    t.tap(at(c, 1, 2));
    expect(t.misplaced(1), isTrue);
    expect(t.selected, 1);
  });
}
