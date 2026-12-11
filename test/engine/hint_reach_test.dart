// The owner's problems 24 to 29 (2026-12-01): a hint that showed one
// statement in two steps, a step that said "in one line" of two squares
// that only crossed, and a case the owner took for one that needs a guess
// ("The Wrong Parasol"). It did not: the walk left out the step it rested
// on. What is checked here holds for every shipped case.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';

import '../support/walk_honesty.dart';

/// "The Wrong Parasol", normal-038 as it was made on the night of
/// 2026-12-01: the case of `input/problem28.jpeg` and `problem29.jpeg`.
const String _parasol = '''
case normal-038
title The Wrong Parasol
setting beach
area A Dunes
area B Rocks
area C Cafe
area D Sea
area E Pier
kind y block dune
kind k block small rock
kind x block big rock
kind o block long table
kind q sit swim ring
kind t block small table
grid Beach 6 6
C.. C.. Co2 Bx1 Bx1 B..
C.. D.. Co2 B.. B.. B..
D.. D.. Dq. Ay. Bk. B..
A.. A.. A.. A.. Et. E..
Ay. A.. A.. A.. E.. E..
A.. Ay. A.. A.. A.. A..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Vanda f
clue A is not beside k
clue B is border
clue C is line col o
clue D is beside y
clue D is col 2
clue E is line row y
clue E is beside y
solution A=1:4:4 B=1:1:6 C=1:3:3 D=1:5:2 E=1:6:1 V=1:2:5
''';

/// "The Wrong Birdsong", normal-039 of the same night: the case of
/// `input/problem24.jpeg` to `problem26.jpeg`, played in cat mode.
const String _birdsong = '''
case normal-039
title The Wrong Birdsong
setting forest
area A Cave
area B Path
area C Cabin
area D Pines
area E Clearing
kind v block big rock
kind l sit log
kind f block fence
kind c sit stool
kind e block pine tree
kind u block bush
grid Forest 6 6
De. D.. B.. B.. B.. C..
D.. D.. Eu. B.. B.. C..
De. D.. E.. B.. Bf2 Cc.
D.. E.. E.. Bf2 Bf2 C..
A.. A.. A.. A.. A.. A..
Al. A.. A.. Av1 Av1 A..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Victor m
clue A is in D
clue A is row 1
clue B dir C 0 1
clue C only beside f
clue D is not beside v
clue E is areacorner
clue E offset C * -2
solution A=1:1:2 B=1:3:6 C=1:2:5 D=1:6:1 E=1:4:3 V=1:5:4
''';

/// Every shipped case: the packs of every tier and the Christmas pack.
List<CaseDef> _shipped() => <CaseDef>[
  for (final pack in casePacks.values)
    for (final text in pack) parseCase(text),
  for (final text in christmasPackCases) parseCase(text),
];

int _at(CaseDef c, int col, int row) =>
    c.cells.indexWhere((Cell x) => x.col == col - 1 && x.row == row - 1);

int _person(CaseDef c, String name) =>
    c.people.indexWhere((Person p) => p.name == name);

/// A walk with no sentence twice in a row, whose last step leaves only
/// the square of the hint.
void _reaches(CaseDef c, CaseSession s, String why) {
  final h = s.hint()!;
  expect(h.wrong, isFalse, reason: why);
  expect(h.cell, c.solution![h.person], reason: why);
  final walk = hintWalk(c, s.pos, h);
  for (var i = 1; i < walk.steps.length; i++) {
    expect(
      walk.steps[i].text,
      isNot(walk.steps[i - 1].text),
      reason: '$why: step ${i + 1} says what step $i said',
    );
  }
  if (walk.fallback) {
    // Only where the solver cannot go on at all: a liar case seen from
    // some boards (TODO 133). Then nothing of the solver is told.
    expect(c.liar, isTrue, reason: why);
    expect(h.steps, isEmpty, reason: why);
    return;
  }
  expect(walk.steps.last.left, <int>{h.cell}, reason: why);
}

void main() {
  test('GEN-014 GEN-010 every shipped case and lesson is finished by the '
      'logic solver from the empty board, with no guess, on its one '
      'solution', () {
    final watch = Stopwatch()..start();
    final cases = <CaseDef>[
      ..._shipped(),
      for (final lesson in lessons) parseCase(lesson.text),
    ];
    for (final c in cases) {
      final r = solveLogic(c);
      expect(r.solved, isTrue, reason: c.id);
      expect(r.pos, c.solution, reason: c.id);
      expect(solveExact(c), hasLength(1), reason: c.id);
    }
    // ignore: avoid_print
    print('${cases.length} cases solved by logic in ${watch.elapsed}');
  }, timeout: const Timeout(Duration(minutes: 20)));

  test('GEN-026 APP-GAM-006 from every correct partial board along the '
      "solver's own order, and from sampled others, the hint walk reaches "
      'one square for the next person, never saying a sentence twice in a '
      'row', () {
    final watch = Stopwatch()..start();
    final rnd = Random(20261201);
    var boards = 0;
    for (final c in _shipped()) {
      final answer = c.solution!;
      // The order in which the solver places people from the empty board.
      final order = <int>[];
      for (final step in solveLogic(c).steps) {
        final p = step.person;
        if (step.technique == Technique.single && !order.contains(p)) {
          order.add(p!);
        }
      }
      expect(order, hasLength(c.people.length), reason: c.id);
      for (var k = 0; k < order.length; k++) {
        final s = CaseSession(c);
        for (final p in order.take(k)) {
          s.place(p, answer[p]);
        }
        _reaches(c, s, '${c.id}, the first $k of the solver placed');
        boards++;
      }
      // Some boards the solver's order never passes through.
      for (var round = 0; round < 3; round++) {
        final s = CaseSession(c);
        for (var p = 0; p < c.people.length; p++) {
          if (rnd.nextInt(3) == 0) s.place(p, answer[p]);
        }
        if (s.complete) continue;
        _reaches(c, s, '${c.id}, placed ${s.pos}');
        boards++;
      }
    }
    // ignore: avoid_print
    print('$boards boards walked in ${watch.elapsed}');
  }, timeout: const Timeout(Duration(minutes: 20)));

  test('GEN-026 APP-GAM-006 a crossing step says the truth: its one line '
      'holds every square left for the person, or the squares it names '
      'share a row or column with each of them; a subset names the lines '
      'its group fills', () {
    var lines = 0;
    var crossings = 0;
    for (final c in _shipped()) {
      final cand = <Set<int>>[
        for (var q = 0; q < c.people.length; q++)
          <int>{
            for (var x = 0; x < c.cells.length; x++)
              if (c.canOccupy(x)) x,
          },
      ];
      final r = solveLogic(c);
      // In a liar case the steps of the wrong guesses come first: only
      // the winner's, after the last split, run on one board.
      final from = r.steps.lastIndexWhere(
        (LogicStep s) => s.technique == Technique.liarSplit,
      );
      for (final s in r.steps.skip(from + 1)) {
        final why = '${c.id}: ${s.technique.name}';
        if (s.technique == Technique.intersection) {
          final mine = cand[s.person!];
          final line = s.line;
          if (line != null) {
            lines++;
            for (final x in mine) {
              final cell = c.cells[x];
              expect(cell.grid, line.$1, reason: why);
              expect(line.$2 ? cell.row : cell.col, line.$3, reason: why);
            }
          } else {
            crossings++;
            expect(s.squaresOut, isNotEmpty, reason: why);
            for (final y in s.squaresOut) {
              for (final x in mine) {
                expect(c.conflict(x, y), isTrue, reason: why);
              }
            }
          }
        }
        if (s.technique == Technique.subset) {
          expect(s.group, isNotEmpty, reason: why);
          expect(s.lines, isNotEmpty, reason: why);
          for (final (int q, int x) in s.removed) {
            expect(s.group.contains(q), isFalse, reason: why);
            final cell = c.cells[x];
            expect(
              s.lines.any(
                ((int, bool, int) l) =>
                    l.$1 == cell.grid && (l.$2 ? cell.row : cell.col) == l.$3,
              ),
              isTrue,
              reason: why,
            );
          }
        }
        for (final (int q, int x) in s.removed) {
          cand[q].remove(x);
        }
      }
    }
    // ignore: avoid_print
    print('intersection steps: $lines in one line, $crossings crossing');
    expect(crossings, greaterThan(0));
  });

  group('APP-GAM-006 the owner\'s "The Wrong Parasol" (problems 28, 29)', () {
    final c = parseCase(_parasol);

    test('needs no guess: the logic solver finishes it, on its one '
        'solution', () {
      final r = solveLogic(c);
      expect(r.solved, isTrue);
      expect(r.hardest, Technique.intersection);
      expect(solveExact(c), hasLength(1));
    });

    test('with Adam, Carl, Dana and Eva placed, the walk for Bea tells the '
        'step about the victim that "only Bea can still be in row 1" rests '
        'on', () {
      final s = CaseSession(c);
      for (final (String who, int col, int row) in <(String, int, int)>[
        ('Adam', 4, 4),
        ('Carl', 3, 3),
        ('Dana', 2, 5),
        ('Eva', 1, 6),
      ]) {
        expect(s.place(_person(c, who), _at(c, col, row)), isTrue);
      }
      final h = s.hint()!;
      expect(h.person, _person(c, 'Bea'));
      final walk = hintWalk(c, s.pos, h);
      expect(walk.steps.map((WalkStep w) => w.cause), <WalkCause>[
        WalkCause.ownStatement,
        WalkCause.taken,
        WalkCause.solver,
        WalkCause.solver,
      ]);
      // Column 5 must hold someone; the big rock fills its square in row
      // 1, so only the victim can be there: on column 5, row 2.
      final victim = walk.steps[2];
      expect(victim.technique, Technique.lastInLine);
      expect(victim.lines, <(int, bool, int)>[(0, false, 4)]);
      // The victim's marks as the walk has shown them (GEN-052), among
      // them the one square in column 5.
      expect(victim.others.keys, <int>[c.silent]);
      expect(victim.others[c.silent], contains(_at(c, 5, 2)));
      expect(walkLeaps(c, s.pos, h, walk, Mode.detective), isEmpty);
      final last = walk.steps[3];
      expect(last.technique, Technique.lastInLine);
      expect(last.lines, <(int, bool, int)>[(0, true, 0)]);
      expect(last.left, <int>{_at(c, 6, 1)});
    });
  });

  group('APP-GAM-006 the owner\'s "The Wrong Birdsong" (problems 24 to '
      '26)', () {
    final c = parseCase(_birdsong);
    final s = CaseSession(c)..place(0, _at(c, 2, 1));
    final h = s.hint()!;
    final walk = hintWalk(c, s.pos, h, mode: Mode.cat);
    final cora = _person(c, 'Cora');

    test("Cora's statement is one step, which takes away everybody's "
        'squares it rules out, each with its letter', () {
      expect(h.person, cora);
      final first = walk.steps.first;
      expect(first.cause, WalkCause.ownStatement);
      expect(first.left, <int>{_at(c, 5, 2), _at(c, 4, 3)});
      for (final who in <String>['Bea', 'Dana', 'Eva']) {
        expect(first.gone[_person(c, who)], first.left, reason: who);
      }
      expect(first.gone[c.silent], first.left);
      expect(
        walk.steps.where((WalkStep w) => w.text == first.text),
        hasLength(1),
      );
    });

    // Until 2026-12-02 the walk then crossed Cora's two squares ("in the
    // same row or column as column 4, row 2"). Since GEN-052 a walk tells
    // only what her square rests on: Eva's statement rules out column 4,
    // row 3 from Cora's two marks alone. The crossing sentence is checked
    // over every case above.
    test('GEN-052 after "only beside a fence", one statement that rests on '
        'nothing but what was shown leaves Cora one square', () {
      expect(walk.steps, hasLength(2));
      final eva = walk.steps[1];
      expect(eva.technique, Technique.pair);
      expect(eva.before, <int>{_at(c, 5, 2), _at(c, 4, 3)});
      expect(eva.left, <int>{_at(c, 5, 2)});
      expect(walkLeaps(c, s.pos, h, walk, Mode.cat), isEmpty);
    });
  });
}
