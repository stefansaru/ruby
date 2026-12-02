// What a step of the solver rests on (lib/engine/hint_support.dart) and
// the dead end asked again (deadEnd in logic_solver.dart), on their edges:
// GEN-052, 2026-12-02. The walks of every case are checked whole by
// hint_honest_test.dart.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_support.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/lessons/lessons.dart';

void main() {
  final c = parseCase(lessons.first.text);
  final free = <int>[
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x)) x,
  ];

  test('GEN-052 a square nobody can be on is a dead end at once', () {
    final cand = <Set<int>>[
      for (var p = 0; p < c.people.length; p++) <int>{free.first},
    ];
    final dead = deadEnd(c, c.clues, cand, 0, free.last);
    expect(dead?.kind, DeadEndKind.noSquare);
    expect(dead?.person, 0);
  });

  test('GEN-052 a pair never ruled out rests on nothing known; a placed '
      "person's square and its row are shown by the board", () {
    final s = Supports(c, c.clues, <int, int>{1: free.last}, <LogicStep>[]);
    expect(s.of(s.key(0, free.first)), isNull);
    expect(s.stepOf(s.key(0, free.first)), isNull);
    expect(s.free(s.key(1, free.first)), isTrue);
    expect(s.free(s.key(0, free.last)), isTrue);
  });

  test('GEN-052 a step whose reason cannot be told apart rests on '
      'everything ruled out before it', () {
    final a = free.first;
    final b = free[1];
    final steps = <LogicStep>[
      LogicStep(Technique.clue, person: 0, removed: <(int, int)>[(0, a)]),
      // No statement 99: no piece of it to rest on.
      LogicStep(
        Technique.pair,
        person: 1,
        clue: 99,
        removed: <(int, int)>[(1, b)],
      ),
      LogicStep(Technique.counting, clue: 99, removed: <(int, int)>[(1, a)]),
    ];
    final s = Supports(c, c.clues, const <int, int>{}, steps);
    expect(s.of(s.key(0, a)), isEmpty);
    expect(s.of(s.key(1, b)), <int>{s.key(0, a)});
    expect(s.of(s.key(1, a)), <int>{s.key(0, a), s.key(1, b)});
  });
}
