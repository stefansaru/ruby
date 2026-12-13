// GEN-052 (exploratory campaign A, 2026-12-08): a step of a hint that
// places somebody else says "so row 4 and column 3 are taken", and then no
// mark of the person the hint is about stands in that row or column. In
// the walk of a wrong piece the person's own statements are not told, so
// the solver had fewer squares for them than the grid's marks: the step
// struck only the marks the solver still had, and marks stood in the row
// it had just called taken (tutorial-004: Adam's "A" on the long bench
// after "Ben must be on column 3, row 4, so row 4 and column 3 are
// taken"), in 134 of the 147 such walks of the Detective packs. Since
// 2026-12-11, night (owner, TODO 130) such a walk tells only that other
// statements rule the square out, and the test keeps it so.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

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
  test('GEN-052 no hint places anybody else, so none leaves a mark in a '
      'row or column a placement took: the walk of a wrong piece and of an '
      'empty board, over every Detective case', () {
    final faults = <String>[];
    var wrongWalks = 0;
    var placements = 0;
    final placed = <String>[];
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
        // A hint is about the first person the solver places, so its walk
        // places nobody else; since the owner's ruling of 2026-12-11,
        // night (TODO 130) the walk of a wrong piece tells no step of the
        // solver either: no walk places anybody else any more.
        final placing = <WalkStep>[
          ...walk.steps,
          ...first.steps,
        ].where((WalkStep x) => x.technique == Technique.single).length;
        if (placing > 0) placed.add(c.id);
        placements += placing;
      }
    }
    expect(faults, isEmpty, reason: faults.take(10).join('\n'));
    expect(wrongWalks, greaterThan(100));
    expect(placements, 0, reason: placed.join(', '));
  });

  test('GEN-052 APP-GAM-006 a wrong piece whose square fits its own '
      'statements is told only that other statements rule it out: no step '
      'of the solver, no placement of anybody else', () {
    // Owner, 2026-12-11, night, batch 1 (TODO 130). Until then this was
    // the first Very easy case whose wrong piece was walked through a
    // placement of somebody else ("Ben must be on column 3, row 4"), a
    // square the player had not asked about.
    var found = 0;
    for (final text in casePacks['tutorial']!) {
      final c = parseCase(text);
      final s = CaseSession(c);
      final p = c.people.indexWhere((Person x) => !x.isSilent);
      final right = c.cells[c.solution![p]];
      final wrong = c.cells.firstWhere(
        (Cell x) =>
            x.index != right.index &&
            c.canOccupy(x.index) &&
            x.row != right.row &&
            x.col != right.col,
      );
      s.place(p, wrong.index);
      final walk = hintWalk(c, s.pos, s.hint()!, mode: Mode.detective);
      if (walk.reason != WrongReason.walk) continue;
      found++;
      expect(
        <String>[for (final step in walk.steps) step.text],
        <String>[
          'This square does not fit: other statements rule it out.',
          words.hintTakeOff(c, p, Mode.detective),
        ],
        reason: c.id,
      );
      for (final step in walk.steps) {
        expect(step.technique, isNull, reason: c.id);
        expect(step.squares, isEmpty, reason: c.id);
        expect(step.gone, isEmpty, reason: c.id);
      }
    }
    expect(found, greaterThan(0));
  });
}
