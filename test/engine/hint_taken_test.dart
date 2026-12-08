// GEN-052 (exploratory campaign A, 2026-12-08): a step of a hint that
// places somebody else says "so row 4 and column 3 are taken", and then no
// mark of the person the hint is about stands in that row or column. In
// the walk of a wrong piece the person's own statements are not told, so
// the solver had fewer squares for them than the grid's marks: the step
// struck only the marks the solver still had, and marks stood in the row
// it had just called taken (tutorial-004: Adam's "A" on the long bench
// after "Ben must be on column 3, row 4, so row 4 and column 3 are
// taken"), in 134 of the 147 such walks of the Detective packs.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';

String _fault(CaseDef c, int i, WalkStep step, int x) =>
    '${c.id} step ${i + 1} "${step.text}": mark on '
    '${c.cells[x].col + 1},${c.cells[x].row + 1}';

/// The steps of [walk] that place somebody other than the person it is
/// about and leave that person a mark in the placed square's row or
/// column, described.
List<String> _marksLeftInTakenLines(CaseDef c, HintWalk walk) => <String>[
  for (final (i, step) in walk.steps.indexed)
    if (step.technique == Technique.single)
      for (final placed in step.squares)
        for (final x in step.left)
          if (c.conflict(x, placed)) _fault(c, i, step, x),
];

void main() {
  test('GEN-052 a placement in a hint takes every mark of the hinted '
      'person in its row and column, in the walk of a wrong piece and of '
      'an empty board, over every Detective case', () {
    final faults = <String>[];
    var wrongWalks = 0;
    var placements = 0;
    for (final pack in casePacks.values) {
      for (final text in pack) {
        final c = parseCase(text);
        final answer = c.solution!;
        // The first speaker on a square in neither the row nor the column
        // of their own, as a player putting them wrong would.
        final p = c.people.indexWhere((Person x) => !x.isSilent);
        final right = c.cells[answer[p]];
        final wrong = c.cells.firstWhere(
          (Cell x) =>
              x.index != right.index &&
              c.canOccupy(x.index) &&
              x.row != right.row &&
              x.col != right.col,
        );
        final s = CaseSession(c)..place(p, wrong.index);
        final walk = hintWalk(c, s.pos, s.hint()!);
        if (walk.reason == WrongReason.walk) wrongWalks++;
        faults.addAll(_marksLeftInTakenLines(c, walk));
        final empty = CaseSession(c);
        final first = hintWalk(c, empty.pos, empty.hint()!);
        faults.addAll(_marksLeftInTakenLines(c, first));
        placements += <WalkStep>[
          ...walk.steps,
          ...first.steps,
        ].where((WalkStep x) => x.technique == Technique.single).length;
      }
    }
    expect(faults, isEmpty, reason: faults.take(10).join('\n'));
    // The test saw what it checks: wrong pieces whose square a chain of
    // steps rules out, and placements in them.
    expect(wrongWalks, greaterThan(100));
    expect(placements, greaterThan(50));
  });

  test('GEN-052 tutorial-004: after "Ben must be on column 3, row 4" no '
      'mark of Adam stays in row 4 or column 3, and the squares left for '
      'him at the end are those the walk has shown', () {
    final c = parseCase(casePacks['tutorial']![3]);
    expect(c.id, 'tutorial-004');
    final s = CaseSession(c);
    final adam = c.people.indexWhere((Person x) => x.name == 'Adam');
    final wrong = c.cells.firstWhere((Cell x) => x.col == 1 && x.row == 0);
    s.place(adam, wrong.index);
    final walk = hintWalk(c, s.pos, s.hint()!, mode: Mode.detective);
    expect(walk.reason, WrongReason.walk);
    final ben = walk.steps.indexWhere(
      (WalkStep x) =>
          x.technique == Technique.single && x.text.startsWith('**Ben**'),
    );
    expect(ben, greaterThanOrEqualTo(0));
    for (final x in walk.steps[ben].left) {
      expect(c.cells[x].row, isNot(3), reason: 'row 4 is taken');
      expect(c.cells[x].col, isNot(2), reason: 'column 3 is taken');
    }
    // "So this square is not one of those left for Adam": rows 2 and 3,
    // columns 1 and 2, less the cashier's desk, once Carl takes row 1
    // and column 4.
    final notAmong = walk.steps[walk.steps.length - 2];
    String at(int x) => '${c.cells[x].col + 1},${c.cells[x].row + 1}';
    expect(notAmong.before.map(at).toSet(), <String>{'2,2', '1,3', '2,3'});
  });
}
