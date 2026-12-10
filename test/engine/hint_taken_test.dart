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

  test('GEN-052 the first Very easy case whose wrong piece is walked: after '
      '"X must be on column c, row r" no mark of the hinted person stays in '
      'row r or column c, and the step before the last names only squares '
      'the walk still had', () {
    // Until the packs were made again on 2026-12-10 this was tutorial-004
    // (Adam's "A" on the long bench after "Ben must be on column 3, row 4,
    // so row 4 and column 3 are taken"); the first case that walks a wrong
    // piece through a placement is taken now, whatever its number.
    var found = false;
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
      final placing = walk.steps.indexWhere(
        (WalkStep x) => x.technique == Technique.single && x.squares.isNotEmpty,
      );
      if (placing < 0 || walk.steps.length < 2) continue;
      found = true;
      final step = walk.steps[placing];
      for (final placed in step.squares) {
        for (final x in step.left) {
          expect(c.cells[x].row, isNot(c.cells[placed].row), reason: c.id);
          expect(c.cells[x].col, isNot(c.cells[placed].col), reason: c.id);
        }
      }
      // "So this square is not one of those left for them": every square
      // the step before the last names is one the walk still had.
      final notAmong = walk.steps[walk.steps.length - 2];
      final had = <int>{
        ...walk.steps.length > 2
            ? walk.steps[walk.steps.length - 3].left
            : notAmong.before,
      };
      for (final x in notAmong.before) {
        expect(had, contains(x), reason: c.id);
      }
      break;
    }
    expect(found, isTrue);
  });
}
