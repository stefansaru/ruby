// The hint told as a walk on the grid (APP-GAM-006): the squares one
// person can still be on, and the reasons that take them away one at a
// time. Walked over every shipped case and every lesson, from the empty
// board to the solved one, and over wrong placements of every kind.
//
// What is checked is checked apart from the code that made the walk: a
// step that cites a statement is set against that statement's own truth
// test on every square it removes and every square it leaves.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';

import 'fixtures.dart';

/// Every case a player can open: the packs of every tier, the Christmas
/// pack and the lessons.
List<CaseDef> _everyCase() => <CaseDef>[
  for (final pack in casePacks.values)
    for (final text in pack) parseCase(text),
  for (final text in christmasPackCases) parseCase(text),
  for (final lesson in lessons) parseCase(lesson.text),
];

/// The squares a person of [c] can stand on that nobody of [pos] is on.
Set<int> _free(CaseDef c, List<int> pos) => <int>{
  for (var x = 0; x < c.cells.length; x++)
    if (c.canOccupy(x) && !pos.contains(x)) x,
};

/// The tests statement [index] of [c] makes of [p]'s own square; with
/// [lie] the statement that is false, taken as its opposite.
List<CellTest> _ownTests(CaseDef c, int index, int p, int? lie) {
  final clue = index == lie ? negate(c.clues[index]) : c.clues[index];
  return <CellTest>[
    for (final a in Atoms(c, <Clue>[clue], rules: false).unary)
      if (a.person == p) a.test,
  ];
}

/// Checks everything a walk that leads to a square must keep to.
void _checkWalk(CaseDef c, List<int> pos, Hint h, HintWalk walk) {
  final why = '${c.id}, ${c.people[h.person].name}';
  final answer = c.solution![h.person];
  expect(walk.wrong, isFalse, reason: why);
  expect(walk.person, h.person, reason: why);
  expect(walk.cell, answer, reason: why);
  expect(walk.steps, isNotEmpty, reason: why);
  expect(walk.start, _free(c, pos), reason: why);
  expect(walk.closing, isNotEmpty, reason: why);

  // One step per statement: a sentence is never said twice in a row
  // (owner, 2026-12-01, problems 24 and 25).
  for (var i = 1; i < walk.steps.length; i++) {
    expect(walk.steps[i].text, isNot(walk.steps[i - 1].text), reason: why);
  }
  var marks = walk.start;
  var phase = 0;
  var lastOwn = -1;
  for (final step in walk.steps) {
    // A step starts from what the one before left, and only removes.
    expect(step.before, marks, reason: why);
    expect(marks.containsAll(step.removed), isTrue, reason: why);
    // The true square is never ruled out. A shipped case has one answer
    // and everybody on the board is on their square, so every other
    // square is in truth impossible: that is all "removed" has to mean.
    expect(
      step.removed.contains(answer),
      isFalse,
      reason: '$why: ${step.text}',
    );
    expect(step.text.trim(), isNotEmpty, reason: why);
    expect(step.spot, isNull, reason: why);
    // What a step takes from the others is never where they stand, and
    // what it shows as left for them always holds it (owner, 2026-12-01).
    step.gone.forEach((int q, Set<int> xs) {
      expect(q, isNot(h.person), reason: why);
      expect(
        xs.contains(c.solution![q]),
        isFalse,
        reason: '$why: ${step.text}',
      );
    });
    step.others.forEach((int q, Set<int> xs) {
      expect(xs.contains(c.solution![q]), isTrue, reason: '$why: ${step.text}');
    });
    // A step that speaks of a line, a square or a crossing lights it
    // (owner, 2026-12-01, problem 26: "highlight it").
    switch (step.technique) {
      case Technique.lastInLine:
        expect(step.lines, hasLength(1), reason: '$why: ${step.text}');
      case Technique.oneFreeSquare:
        // The line, the line across it, and the free square.
        expect(step.lines, hasLength(2), reason: '$why: ${step.text}');
        expect(step.squares, hasLength(1), reason: '$why: ${step.text}');
      case Technique.intersection:
        expect(
          step.lines.isNotEmpty || step.squares.isNotEmpty,
          isTrue,
          reason: '$why: ${step.text}',
        );
      case Technique.subset:
        expect(step.lines, isNotEmpty, reason: '$why: ${step.text}');
      case Technique.single:
        expect(step.lines, hasLength(2), reason: '$why: ${step.text}');
        expect(step.squares, hasLength(1), reason: '$why: ${step.text}');
      case Technique.whatIf:
        expect(step.squares, isNotEmpty, reason: '$why: ${step.text}');
      default:
    }
    switch (step.cause) {
      case WalkCause.words:
        // Only a liar case opens with words; nothing is removed by them.
        expect(step.removed, isEmpty, reason: why);
      case WalkCause.ownStatement:
        expect(phase, lessThanOrEqualTo(1), reason: '$why: own first');
        phase = 1;
        final index = step.clue!;
        expect(c.clues[index].subject, h.person, reason: why);
        // In the order of the card.
        expect(index, greaterThanOrEqualTo(lastOwn), reason: why);
        lastOwn = index;
        // The statement itself says no to every square removed, and
        // one of its tests says no to it.
        final tests = _ownTests(c, index, h.person, h.lie);
        expect(tests, isNotEmpty, reason: why);
        for (final x in step.removed) {
          expect(
            tests.any((CellTest t) => !t.test(c, x)),
            isTrue,
            reason: '$why: ${step.text} removes ${c.cellLabel(x)}',
          );
        }
        expect(step.removed, isNotEmpty, reason: why);
      case WalkCause.taken:
        expect(phase, lessThanOrEqualTo(2), reason: '$why: taken second');
        phase = 2;
        expect(step.removed, isNotEmpty, reason: why);
        for (final x in step.removed) {
          expect(
            pos.any((int y) => y >= 0 && c.conflict(x, y)),
            isTrue,
            reason: '$why: ${c.cellLabel(x)} is in no taken row or column',
          );
        }
      case WalkCause.solver:
        phase = 3;
        // Told because it removes a square or narrows somebody else
        // (GEN-052: a statement's step that only narrows somebody a later
        // step rests on shows their struck marks and nobody's others).
        expect(
          step.removed.isNotEmpty ||
              step.others.isNotEmpty ||
              step.gone.isNotEmpty,
          isTrue,
          reason: '$why: ${step.text}',
        );
      case WalkCause.fallback:
        phase = 4;
    }
    marks = step.left;
  }
  // The walk ends on the square, and on nothing else.
  expect(marks, <int>{answer}, reason: why);

  // Every statement of theirs about a square that rules a free square
  // out is told, before anything else but the words of a liar case,
  // unless the taken rows and columns and the other told statements rule
  // out every square it would (owner, 2026-12-10, TODO 305: the fewest
  // steps; until then every such statement was told).
  final told = <int>{
    for (final s in walk.steps)
      if (s.cause == WalkCause.ownStatement) s.clue!,
  };
  final taken = <int>{
    for (final x in walk.start)
      if (pos.any((int y) => y >= 0 && c.conflict(x, y))) x,
  };
  final outOf = <int, Set<int>>{};
  for (var i = 0; i < c.clues.length; i++) {
    if (c.clues[i].subject != h.person) continue;
    // In a liar case whose lie the solver did not find, no statement of
    // theirs may be taken as true: none is told.
    if (c.liar && h.lie == null) {
      expect(told, isEmpty, reason: why);
      continue;
    }
    // Their false statement waits for the solver's steps: the liar is
    // named last (owner, 2026-12-09, R10 b).
    if (i == h.lie) {
      expect(told.contains(i), isFalse, reason: '$why: the lie told first');
      continue;
    }
    final tests = _ownTests(c, i, h.person, h.lie);
    outOf[i] = <int>{
      for (final x in walk.start)
        if (tests.any((CellTest t) => !t.test(c, x))) x,
    };
  }
  final covered = <int>{
    ...taken,
    for (final i in told) ...outOf[i]!,
  };
  outOf.forEach((int i, Set<int> out) {
    if (told.contains(i)) {
      // Told: it takes something, and something the others do not.
      expect(out, isNotEmpty, reason: '$why: statement $i');
      final others = <int>{
        ...taken,
        for (final j in told)
          if (j != i) ...outOf[j]!,
      };
      expect(
        others.containsAll(out),
        isFalse,
        reason: '$why: statement $i is told for nothing',
      );
    } else {
      // Not told: the taken lines and the told statements take it all.
      expect(
        covered.containsAll(out),
        isTrue,
        reason: '$why: statement $i is not told and takes a square',
      );
    }
  });
  if (told.isNotEmpty) {
    final first = walk.steps.firstWhere(
      (WalkStep s) => s.cause != WalkCause.words,
    );
    expect(first.cause, WalkCause.ownStatement, reason: why);
  }
}

void main() {
  test('APP-GAM-006 GEN-026 the walk of every hint of every shipped case '
      'and lesson only removes squares, keeps the true one, tells the '
      "person's own statements first, and ends on the square", () {
    var walks = 0;
    final fallbacks = <String>[];
    var steps = 0;
    var longest = 0;
    var longestOf = '';
    var twice = 0;
    final cases = _everyCase();
    for (final c in cases) {
      final s = CaseSession(c);
      for (var guard = 0; !s.complete; guard++) {
        expect(guard, lessThan(c.people.length + 1), reason: c.id);
        final h = s.hint()!;
        final walk = hintWalk(c, s.pos, h);
        _checkWalk(c, s.pos, h, walk);
        walks++;
        // A statement told twice in one walk (R13 a, 2026-12-09).
        final cited = <int>{};
        if (walk.steps.any(
          (WalkStep x) =>
              x.cause == WalkCause.solver &&
              x.clue != null &&
              !cited.add(x.clue!),
        )) {
          twice++;
        }
        steps += walk.steps.length;
        if (walk.fallback) {
          fallbacks.add(
            '${c.id}, ${c.people[h.person].name}, with ${h.steps.length} '
            'steps of the solver',
          );
        }
        if (walk.steps.length > longest) {
          longest = walk.steps.length;
          longestOf = '${c.id}, ${c.people[h.person].name}';
        }
        expect(s.place(h.person, h.cell), isTrue, reason: c.id);
      }
      expect(s.solved, isTrue, reason: c.id);
    }
    // The numbers for the report (docs/features/Hints.md).
    // ignore: avoid_print
    print(
      'hint walks: $walks over ${cases.length} cases; fallback last step: '
      '${fallbacks.length}; steps: ${(steps / walks).toStringAsFixed(2)} on average, '
      '$longest at most ($longestOf); a statement told twice: $twice',
    );
    expect(cases.length, greaterThan(500));
    // Consecutive uses of one statement are one step where that is honest
    // (owner, 2026-12-09, R13 a): what is left are uses a step between
    // needs. About 2% of the walks; 3.4% before the ruling.
    expect(twice, lessThan(walks ~/ 33), reason: '$twice of $walks');
    // The solver's own steps reach one square: nothing is taken away
    // without a reason. The one way out is the session's own: a board of
    // a liar case from which the logic solver cannot go on (it solves the
    // case from the empty board, GEN-014, and not from every board with
    // some people placed), where the hint is the stated answer and the
    // walk has no steps of the solver to tell. Rare, and counted.
    for (final what in fallbacks) {
      expect(what, endsWith('with 0 steps of the solver'), reason: what);
    }
    expect(
      fallbacks.length,
      lessThanOrEqualTo(walks ~/ 1000),
      reason: '$fallbacks',
    );
  }, timeout: const Timeout(Duration(minutes: 20)));

  test('APP-GAM-006 the owner\'s example: "beside a boat", then "in column '
      '2", leaves one square', () {
    // Found by what it is, in whatever pack it is today: somebody who
    // says they were beside an object and in a column, and nothing else.
    var found = 0;
    for (final c in _everyCase()) {
      if (c.liar || c.grids.length > 1) continue;
      for (var p = 0; p < c.people.length; p++) {
        final mine = <Clue>[
          for (final clue in c.clues)
            if (clue.subject == p) clue,
        ];
        if (mine.length != 2) continue;
        final first = mine[0];
        final second = mine[1];
        if (first is! Is || first.test is! BesideKind) continue;
        if (second is! Is || second.test is! InCol) continue;
        final beside = first.test as BesideKind;
        if (beside.exactly != null) continue;
        final column = (second.test as InCol).col;
        final s = CaseSession(c);
        final walk = hintWalk(c, s.pos, Hint(p, c.solution![p], wrong: false));
        // No solver step was handed over: their two statements must do.
        final one = walk.steps[0];
        expect(one.cause, WalkCause.ownStatement);
        expect(one.text, contains('said:'));
        expect(one.text, contains('beside'));
        // What is left is exactly the free squares beside such an object.
        expect(one.left, <int>{
          for (final x in _free(c, s.pos))
            if (beside.test(c, x)) x,
        });
        expect(one.objects, <int>{
          for (final x in c.cells)
            if (x.kind == beside.kind) x.index,
        });
        if (one.left.length == 1) continue;
        final two = walk.steps[1];
        expect(two.cause, WalkCause.ownStatement);
        expect(two.text, contains('column ${column + 1}'));
        expect(two.lines, <(int, bool, int)>[(0, false, column)]);
        for (final x in two.left) {
          expect(c.cells[x].col, column);
        }
        found++;
      }
    }
    expect(found, greaterThan(0));
  });

  test('APP-GAM-006 a wrong placement gets a reason of its kind and always '
      'the instruction to take the piece off', () {
    final seen = <WrongReason, int>{};
    final rnd = Random(20261201);
    for (final c in _everyCase()) {
      final answer = c.solution!;
      for (var round = 0; round < 3; round++) {
        final s = CaseSession(c);
        // Some of the others on their own squares, then one on a wrong one.
        final p = rnd.nextInt(c.people.length);
        for (var q = 0; q < c.people.length; q++) {
          if (q != p && rnd.nextBool()) s.place(q, answer[q]);
        }
        final free = _free(c, s.pos).toList()..remove(answer[p]);
        if (free.isEmpty) continue;
        final at = free[rnd.nextInt(free.length)];
        s.place(p, at);
        final h = s.hint()!;
        expect(h.wrong, isTrue);
        expect(h.person, p);
        final walk = hintWalk(c, s.pos, h);
        final why = '${c.id}, ${c.people[p].name} on ${c.cellLabel(at)}';
        expect(walk.wrong, isTrue, reason: why);
        expect(walk.closing, isEmpty, reason: why);
        // The last word is always the same: take them off.
        expect(
          walk.steps.last.text,
          words.hintTakeOff(c, p, Mode.detective),
          reason: why,
        );
        expect(walk.steps.length, greaterThanOrEqualTo(2), reason: why);
        for (final step in walk.steps) {
          expect(step.spot, at, reason: why);
          expect(step.removed.contains(answer[p]), isFalse, reason: why);
        }
        final placed = <int>[
          for (var q = 0; q < c.people.length; q++)
            if (q != p && s.pos[q] >= 0) s.pos[q],
        ];
        // The kind, worked out here apart from the walk: a statement of
        // theirs fails on the square by its own test; else somebody is in
        // the row or column, or touches; else neither.
        int? broken;
        for (var i = 0; i < c.clues.length && broken == null; i++) {
          if (c.liar || c.clues[i].subject != p) continue;
          if (_ownTests(c, i, p, null).any((CellTest t) => !t.test(c, at))) {
            broken = i;
          }
        }
        final clash = placed.any((int y) => c.clash(at, y));
        final reason = walk.reason!;
        seen[reason] = (seen[reason] ?? 0) + 1;
        final first = walk.steps.first;
        if (broken != null) {
          // The first of their statements that fails, in card order: this
          // one, or an earlier one about somebody who is placed right.
          expect(reason, WrongReason.statement, reason: why);
          expect(first.clue, lessThanOrEqualTo(broken), reason: why);
        }
        if (reason == WrongReason.statement) {
          final cited = first.clue!;
          final clue = c.clues[cited];
          expect(c.liar, isFalse, reason: why);
          expect(clue.subject, p, reason: why);
          // False with them there and everybody else where they were.
          final board = List<int>.of(answer)..[p] = at;
          expect(clue.holds(c, board), isFalse, reason: why);
          expect(
            first.marked,
            words.hintWrongStatement(c, p, cited, Mode.detective),
            reason: why,
          );
          expect(walk.steps, hasLength(2), reason: why);
        } else if (clash) {
          expect(reason, WrongReason.clash, reason: why);
          expect(walk.steps, hasLength(2), reason: why);
        } else {
          expect(reason, WrongReason.walk, reason: why);
          // The card said only "Wrong square.": the walk opens by saying
          // that none of their statements is broken (owner, 2026-12-09,
          // R11 a); the find says nothing, so its walk does not.
          if (p != c.silent && walk.steps.length > 1) {
            expect(
              first.marked,
              words.hintBreaksNone(c, p, Mode.detective),
              reason: why,
            );
            expect(first.removed, isEmpty, reason: why);
          }
          // Some step takes the very square away, and the step after
          // says so.
          final at_ = walk.steps.indexWhere(
            (WalkStep s) => s.removed.contains(at),
          );
          expect(at_, greaterThanOrEqualTo(0), reason: why);
          expect(
            walk.steps[at_ + 1].text,
            words.hintNotAmong(c, p, Mode.detective),
            reason: why,
          );
          expect(walk.steps, hasLength(at_ + 3), reason: why);
          // Its steps chain like those of any walk.
          var marks = walk.start;
          for (final step in walk.steps.take(at_ + 1)) {
            expect(step.before, marks, reason: why);
            marks = step.left;
          }
        }
      }
    }
    // ignore: avoid_print
    print('wrong placements explained: $seen');
    for (final reason in WrongReason.values) {
      expect(seen[reason] ?? 0, greaterThan(20), reason: reason.name);
    }
  }, timeout: const Timeout(Duration(minutes: 20)));

  test('APP-GAM-006 the three reasons on a small board, word for word', () {
    final c = parseCase(starterCase);
    // (a) Anna says she was on a chair; the square is no chair.
    var s = CaseSession(c)..place(0, at(c, 1, 2));
    var walk = hintWalk(c, s.pos, s.hint()!);
    expect(walk.reason, WrongReason.statement);
    expect(
      <String>[for (final step in walk.steps) step.marked],
      <String>[
        words.hintWrongStatement(c, 0, 0, Mode.detective),
        'Take **Anna** off this square and place her elsewhere.',
      ],
    );
    expect(
      walk.steps.first.text,
      startsWith('**Anna** said: She was on the **chair**. This square does'),
    );
    expect(walk.steps.first.text, endsWith('not fit that statement.'));
    expect(walk.steps.first.objects, <int>{at(c, 2, 2)});

    // (b) Ben is beside the table, but in the row Anna stands in.
    s = CaseSession(c)
      ..place(0, at(c, 2, 2))
      ..place(1, at(c, 2, 3));
    walk = hintWalk(c, s.pos, s.hint()!);
    expect(walk.reason, WrongReason.clash);
    expect(
      <String>[for (final step in walk.steps) step.text],
      <String>[
        '**Anna** is already in this row, so **Ben** cannot be.',
        'Take **Ben** off this square and place him elsewhere.',
      ],
    );
    expect(walk.steps.first.lines, <(int, bool, int)>[(0, true, 1)]);

    // (c) The ruby (Dan in the case text), which says nothing, on a free
    // square that is not its own: the steps of the walk rule it out.
    s = CaseSession(c)..place(3, at(c, 1, 2));
    walk = hintWalk(c, s.pos, s.hint()!);
    expect(walk.reason, WrongReason.walk);
    expect(walk.steps.length, greaterThanOrEqualTo(3));
    expect(
      walk.steps[walk.steps.length - 2].text,
      'So this square is not one of those left for the **ruby**.',
    );
    expect(
      walk.steps.last.text,
      'Take the **ruby** off this square and place it elsewhere.',
    );
  });

  test('APP-GAM-006 a hint asked for twice on the same board is the same '
      'walk, and one asked for after a move is a new one', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    final first = hintWalk(c, s.pos, s.hint()!);
    final again = hintWalk(c, s.pos, s.hint()!);
    expect(
      <String>[for (final step in again.steps) step.text],
      <String>[for (final step in first.steps) step.text],
    );
    s.place(first.person, first.cell);
    final next = hintWalk(c, s.pos, s.hint()!);
    expect(next.person, isNot(first.person));
    expect(next.start.contains(first.cell), isFalse);
  });

  test('APP-GAM-006 two steps in a row with one sentence are one: what each '
      'takes away put together, a group step kept apart', () {
    const a = WalkStep(
      text: 'Same.',
      cause: WalkCause.solver,
      before: <int>{1, 2, 3},
      removed: <int>{1},
      clue: 0,
      lines: <(int, bool, int)>[(0, true, 0)],
      objects: <int>{5},
      others: <int, Set<int>>{
        1: <int>{7, 8},
      },
      gone: <int, Set<int>>{
        1: <int>{8},
      },
      squares: <int>{4},
      areas: <int>{0},
      premise: 'Only one.',
    );
    const b = WalkStep(
      text: 'Same.',
      cause: WalkCause.solver,
      before: <int>{2, 3},
      removed: <int>{2},
      clue: 0,
      lines: <(int, bool, int)>[(0, false, 1)],
      others: <int, Set<int>>{
        1: <int>{7},
        2: <int>{9},
      },
      gone: <int, Set<int>>{
        1: <int>{7},
      },
      spot: 6,
    );
    final one = oncePerSentence(const <WalkStep>[a, b]);
    expect(one, hasLength(1));
    expect(one.single.removed, <int>{1, 2});
    expect(one.single.before, <int>{1, 2, 3});
    expect(one.single.gone[1], <int>{7, 8});
    expect(one.single.others[1], <int>{7, 8});
    expect(one.single.others[2], <int>{9});
    expect(one.single.lines, hasLength(2));
    expect(one.single.spot, 6);
    expect(one.single.premise, 'Only one.');
    const group = WalkStep(
      text: 'Same.',
      cause: WalkCause.solver,
      technique: Technique.subset,
    );
    expect(oncePerSentence(const <WalkStep>[a, group]), hasLength(2));
  });
}
