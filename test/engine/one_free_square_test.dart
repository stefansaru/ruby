// The technique "one free square" (owner, 2026-12-02; docs/Techniques.md
// section 4): a row or column that must hold someone has one free square
// left, so somebody stands there and nobody else is in that square's row
// or column. Unit cases on the fixture board, one on a two-grid pack case,
// the waiting silent piece (GEN-031), and a soundness sweep against the exact
// solver over every pack case, with correct placements and with statements
// left out (many answers). RUBY_FREE_ALL=1 tries more boards per case.
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/lang/en/en_statements.dart' show enGridWhere;
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';

import 'fixtures.dart';

List<LogicStep> _free(LogicResult r) => <LogicStep>[
  for (final s in r.steps)
    if (s.technique == Technique.oneFreeSquare) s,
];

void main() {
  // The fixture board (5 by 5): blocks at row 1 column 3, row 1 column 5,
  // row 4 column 2 and row 5 column 5. Dan (3) and Ben (1) put down by
  // hand; nothing else is said.
  group('GEN-013 one free square on the fixture board', () {
    test('in a column: column 5 has only row 3 left, so row 3 empties', () {
      final c = board();
      // Dan in row 2 and Ben in row 4 leave column 5 one free square.
      final r = solveLogic(
        c,
        max: Technique.oneFreeSquare,
        fixed: <int, int>{3: at(c, 2, 1), 1: at(c, 4, 3)},
      );
      final steps = _free(r);
      expect(steps, isNotEmpty);
      final s = steps.first;
      expect(s.line, (0, false, 4));
      expect(s.square, at(c, 3, 5));
      expect(s.lines, <(int, bool, int)>[(0, true, 2)]);
      expect(s.person, isNull, reason: 'nobody is placed: not known who');
      expect(s.placed, isNull);
      // Everybody but on the square loses the rest of row 3.
      expect(
        s.removed.toSet(),
        containsAll(<(int, int)>[
          for (final p in <int>[0, 2, 4])
            for (final col in <int>[2, 4]) (p, at(c, 3, col)),
        ]),
      );
      expect(s.removed.every(((int, int) r) => r.$2 != s.square), isTrue);
      // Without the technique the same squares stay.
      final before = solveLogic(
        c,
        max: Technique.lastInLine,
        fixed: <int, int>{3: at(c, 2, 1), 1: at(c, 4, 3)},
      );
      expect(
        before.steps.expand((LogicStep s) => s.removed).toSet(),
        isNot(contains((0, at(c, 3, 2)))),
      );
      expect(
        describeStep(c, s),
        '**Column 5** has one free square left, so someone stands on '
        '**column 5, row 3**, and nobody else can be in **row 3**.',
      );
    });

    test('in a row: row 1 has only column 4 left, so column 4 empties', () {
      final c = board();
      final r = solveLogic(
        c,
        max: Technique.oneFreeSquare,
        fixed: <int, int>{3: at(c, 2, 1), 1: at(c, 3, 2)},
      );
      final s = _free(r).first;
      expect(s.line, (0, true, 0));
      expect(s.square, at(c, 1, 4));
      expect(s.lines, <(int, bool, int)>[(0, false, 3)]);
      expect(
        s.removed.toSet(),
        containsAll(<(int, int)>[
          for (final p in <int>[0, 2, 4])
            for (final row in <int>[4, 5]) (p, at(c, row, 4)),
        ]),
      );
      expect(
        describeStep(c, s),
        '**Row 1** has one free square left, so someone stands on '
        '**column 4, row 1**, and nobody else can be in **column 4**.',
      );
    });

    test('not fired while every line has two free squares or more, nor on '
        "a placed person's own line", () {
      final c = board();
      // Dan alone in row 2: his row and column have one square, his own,
      // and every other line keeps two or more.
      final r = solveLogic(
        c,
        max: Technique.oneFreeSquare,
        fixed: <int, int>{3: at(c, 2, 1)},
      );
      expect(_free(r), isEmpty);
      // From the empty board nothing is free alone either.
      expect(_free(solveLogic(c, max: Technique.oneFreeSquare)), isEmpty);
    });

    test('GEN-031 the waiting silent piece: only it can take the square; '
        'last in line keeps her there, the free square empties the row, and '
        'she is still placed last', () {
      final c = board(<String>['clue A is not col 5', 'clue C is not col 5']);
      final r = solveLogic(
        c,
        max: Technique.oneFreeSquare,
        fixed: <int, int>{3: at(c, 2, 1), 1: at(c, 4, 3)},
      );
      final i = r.steps.indexWhere(
        (LogicStep s) =>
            s.technique == Technique.lastInLine && s.line == (0, false, 4),
      );
      expect(i, greaterThanOrEqualTo(0));
      expect(r.steps[i].person, c.silent);
      final j = r.steps.indexWhere(
        (LogicStep s) => s.technique == Technique.oneFreeSquare,
      );
      expect(j, greaterThan(i));
      expect(r.steps[j].square, at(c, 3, 5));
      // Nobody else in row 3 now, though the silent piece is not placed.
      expect(
        r.steps[j].removed.map(((int, int) r) => r.$1).toSet(),
        containsAll(<int>[0, 2]),
      );
      final singles = <int>[
        for (final s in r.steps)
          if (s.technique == Technique.single) s.person!,
      ];
      if (singles.contains(c.silent)) expect(singles.last, c.silent);
    });
  });

  test('GEN-015 one free square is tried right after last in line, at its '
      'weight, and its step names its line and its square', () {
    expect(
      () => LogicStep(Technique.oneFreeSquare, line: (0, true, 1)),
      throwsArgumentError,
    );
    expect(
      () => LogicStep(Technique.oneFreeSquare, square: 3),
      throwsArgumentError,
    );
    expect(Technique.oneFreeSquare.weight, Technique.lastInLine.weight);
    expect(
      Technique.oneFreeSquare.index,
      Technique.lastInLine.index + 1,
      reason: 'tried right after last in line',
    );
  });

  test('GEN-013 one free square on a two-grid case: the line, the square and '
      'the line across are on one grid, and the sentence names it', () {
    LogicStep? found;
    CaseDef? where;
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      if (c.grids.length < 2) continue;
      for (final s in _free(solveLogic(c))) {
        found = s;
        where = c;
        break;
      }
      if (found != null) break;
    }
    expect(found, isNotNull, reason: 'no two-grid case uses the technique');
    final c = where!;
    final s = found!;
    final grid = c.cells[s.square!].grid;
    expect(s.line!.$1, grid);
    expect(s.lines.single.$1, grid);
    for (final (_, x) in s.removed) {
      expect(c.cells[x].grid, grid);
    }
    final text = describeStep(c, s);
    expect(text, contains('free square'));
    // With two grids the line is named with its grid.
    // "Row 4 on the Ground Floor", "Column 2 downstairs" (owner,
    // 2026-12-12, the gameplay audit C-20).
    expect(
      text,
      contains(
        '**${enGridWhere(words.name(NameKind.grid, c.grids[grid].label))} ',
      ),
    );
  });

  test('GEN-013 one free square never rules out a square an answer uses: '
      'every pack case and lesson, with correct placements and with '
      'statements left out (checked with the exact solver)', () {
    final everything = Platform.environment['RUBY_FREE_ALL'] == '1';
    final rnd = Random(20261202);
    final texts = <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      ...catPackCases,
      for (final l in lessons) l.text,
    ];
    var boards = 0;
    var fired = 0;
    var many = 0;
    for (final text in texts) {
      final full = parseCase(text);
      for (var round = 0; round < (everything ? 6 : 2); round++) {
        // Round 0: the case as shipped, from correct placements. Later
        // rounds: some statements left out, so it has many answers.
        var c = full;
        // A "Very hard" grid with statements left out can have answers
        // spread so thin that counting four hundred took hours with the
        // plain search (the packs of the afternoon of 2026-12-03), and such
        // grids were checked as shipped only. With the solver of that
        // evening the whole sweep takes seconds; a board whose count runs
        // past the budget is left out, the same one on every machine
        // (GEN-067).
        if (round > 0 && !full.liar && full.clues.length > 1) {
          final keep = <Clue>[
            for (final clue in full.clues)
              if (rnd.nextInt(3) != 0) clue,
          ];
          c = full.copyWith(clues: keep);
        }
        final budget = SearchBudget(5000000);
        final answers = solveExact(c, limit: 400, budget: budget);
        if (budget.spent || answers.length >= 400) continue;
        if (answers.length > 1) many++;
        final answer = answers.isEmpty
            ? null
            : answers[rnd.nextInt(answers.length)];
        final fixed = <int, int>{
          if (answer != null)
            for (var p = 0; p < c.people.length; p++)
              if (rnd.nextInt(4) == 0) p: answer[p],
        };
        // The answers that keep the placements: what the solver must keep.
        final fits = <List<int>>[
          for (final a in answers)
            if (fixed.entries.every(
              (MapEntry<int, int> e) => a[e.key] == e.value,
            ))
              a,
        ];
        final used = <int, Set<int>>{
          for (var p = 0; p < c.people.length; p++)
            p: <int>{for (final a in fits) a[p]},
        };
        final r = solveLogic(c, fixed: fixed);
        boards++;
        if (answers.isNotEmpty) {
          expect(r.contradiction, isFalse, reason: '${c.id} round $round');
        }
        for (final s in _free(r)) {
          fired++;
          for (final (p, x) in s.removed) {
            expect(
              used[p],
              isNot(contains(x)),
              reason:
                  '${c.id} round $round: ${c.people[p].name} on '
                  '${c.cellLabel(x)} is in an answer',
            );
          }
        }
      }
    }
    expect(boards, greaterThan(2000));
    expect(fired, greaterThan(200));
    expect(many, greaterThan(100));
  }, timeout: const Timeout(Duration(minutes: 30)));
}
