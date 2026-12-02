import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

import 'fixtures.dart';

void main() {
  test('APP-GAM-001 placing, replacing and removing people', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    expect(s.complete, isFalse);
    expect(s.place(0, at(c, 2, 2)), isTrue);
    expect(s.personAt(at(c, 2, 2)), 0);
    // A table cannot hold a person.
    expect(s.place(1, at(c, 2, 4)), isFalse);
    expect(s.pos[1], -1);
    // Ben cannot take Anna's square: nobody is pushed off.
    expect(s.place(1, at(c, 2, 2)), isFalse);
    expect(s.pos[0], at(c, 2, 2));
    expect(s.pos[1], -1);
    // Anna can be put where she already is, and moved.
    expect(s.place(0, at(c, 2, 2)), isTrue);
    expect(s.place(0, at(c, 1, 2)), isTrue);
    expect(s.personAt(at(c, 2, 2)), -1);
    s.remove(0);
    expect(s.personAt(at(c, 1, 2)), -1);
  });

  test('APP-GAM-017 the player crosses a square and uncrosses it; a cross '
      'never blocks a placement, goes under one, and goes on Start again', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    final free = at(c, 2, 2);
    expect(s.notes, isEmpty);
    expect(s.toggleNote(free), isTrue);
    expect(s.notes, <int>{free});
    // A note only: the game's own crosses do not read it.
    expect(s.crossedOut, isEmpty);
    expect(s.toggleNote(free), isTrue);
    expect(s.notes, isEmpty);
    // Not on a table, nor outside the case, nor under a piece.
    expect(s.toggleNote(at(c, 2, 4)), isFalse);
    expect(s.toggleNote(-1), isFalse);
    expect(s.toggleNote(c.cells.length), isFalse);
    s.place(1, at(c, 4, 1));
    expect(s.toggleNote(at(c, 4, 1)), isFalse);
    expect(s.notes, isEmpty);
    // A placement on a crossed square is made, and the cross goes.
    s.toggleNote(free);
    expect(s.place(0, free), isTrue);
    expect(s.notes, isEmpty);
    // Also by a tap.
    s.remove(0);
    s
      ..toggleNote(free)
      ..select(0);
    expect(s.tap(free), TapOutcome.placed);
    expect(s.notes, isEmpty);
    // The set handed out cannot be changed from outside.
    expect(() => s.notes.add(free), throwsUnsupportedError);
    // Start again clears them with the pieces.
    s.toggleNote(at(c, 1, 1));
    s.clear();
    expect(s.notes, isEmpty);
    // A solved board takes no cross.
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    expect(s.solved, isTrue);
    final empty = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => c.canOccupy(x) && s.personAt(x) < 0);
    expect(s.toggleNote(empty), isFalse);
    expect(s.notes, isEmpty);
  });

  test('GEN-001 APP-GAM-001 people sharing a row or column are reported, not refused', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c)
      ..place(0, at(c, 2, 2))
      ..place(1, at(c, 2, 3))
      ..place(2, at(c, 4, 1));
    expect(s.conflicts, <int>{0, 1});
    s.place(1, at(c, 1, 4));
    expect(s.conflicts, isEmpty);
  });

  test(
    'GEN-003 APP-GAM-002 solved only with everyone on the certified squares',
    () {
      final c = parseCase(starterCase);
      final s = CaseSession(c);
      for (var p = 0; p < 3; p++) {
        s.place(p, c.solution![p]);
      }
      expect(s.solved, isFalse);
      s.place(3, c.solution![3]);
      expect(s.complete, isTrue);
      expect(s.solved, isTrue);
      expect(c.people[s.murderer].name, 'Cora');
      s.clear();
      expect(s.pos.every((int x) => x == -1), isTrue);
    },
  );

  test('GEN-026 hints walk any shipped case to its solution', () {
    for (final pack in casePacks.values) {
      final c = parseCase(pack.first);
      final s = CaseSession(c);
      for (var i = 0; i < c.people.length; i++) {
        final h = s.hint()!;
        expect(h.wrong, isFalse);
        expect(s.pos[h.person], -1);
        expect(h.cell, c.solution![h.person]);
        s.place(h.person, h.cell);
      }
      expect(s.solved, isTrue);
      expect(s.hint(), isNull);
    }
  });

  test('GEN-026 a hint points at a wrong placement first', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c)..place(0, c.solution![2]);
    final h = s.hint()!;
    expect(h.wrong, isTrue);
    expect(h.person, 0);
    expect(h.cell, c.solution![2]);
  });

  test('GEN-026 a hint carries the steps that explain it', () {
    final c = parseCase(casePacks['easy']!.first);
    final s = CaseSession(c);
    for (var i = 0; i < c.people.length; i++) {
      final h = s.hint()!;
      expect(h.because, isNotEmpty);
      for (final step in h.because) {
        expect(step.removed.any(((int, int) r) => r.$1 == h.person), isTrue);
        expect(describeStep(c, step), isNotEmpty);
      }
      s.place(h.person, h.cell);
    }
  });

  test('squares in the row and column of a placed person are crossed out', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    expect(s.crossedOut, isEmpty);
    s.place(0, at(c, 2, 2));
    final crossed = s.crossedOut;
    // Row 2 and column B, without the person's own square and without
    // squares nobody could stand on anyway (the table on D2).
    expect(crossed, <int>{
      at(c, 2, 1),
      at(c, 2, 3),
      at(c, 1, 2),
      at(c, 3, 2),
      at(c, 4, 2),
    });
    s.remove(0);
    expect(s.crossedOut, isEmpty);
  });

  test('APP-GAM-015 a wrong piece crosses nothing out: crosses come only '
      'from people on their own squares', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    // Anna on a square that is not hers: her row and column stay open.
    s.place(0, at(c, 3, 3));
    expect(s.misplaced(0), isTrue);
    expect(s.crossedOut, isEmpty);
    // Ben on his own square crosses out his row and column; the square
    // Anna stands on is taken, not crossed.
    s.place(1, c.solution![1]);
    expect(s.misplaced(1), isFalse);
    final ben = c.solution![1];
    for (final x in s.crossedOut) {
      expect(c.conflict(x, ben), isTrue);
      expect(s.pos.contains(x), isFalse);
    }
    expect(s.crossedOut, isNotEmpty);
    expect(s.crossedOut.contains(at(c, 3, 3)), isFalse);
    // Moved to her own square, Anna crosses out too.
    final before = s.crossedOut.length;
    s.place(0, c.solution![0]);
    expect(s.crossedOut.length, greaterThan(before));
  });

  test('APP-GAM-015 after a wrong placement the selection stays on that '
      'person; after a right one it moves to the next who waits', () {
    final c = parseCase(starterCase);
    final s = CaseSession(c);
    expect(s.selected, 0);
    // Wrong: Anna stays selected, whoever else is waiting.
    expect(s.tap(at(c, 3, 3)), TapOutcome.placed);
    expect(s.misplaced(0), isTrue);
    expect(s.selected, 0);
    // A tap on her lifts her; she is still the one selected.
    expect(s.tap(at(c, 3, 3)), TapOutcome.lifted);
    expect(s.selected, 0);
    // Right: on to Ben.
    expect(s.tap(c.solution![0]), TapOutcome.placed);
    expect(s.misplaced(0), isFalse);
    expect(s.selected, 1);
    // Ben wrong: he stays; then right: on to Cora.
    expect(s.tap(at(c, 3, 3)), TapOutcome.placed);
    expect(s.selected, 1);
    s.tap(at(c, 3, 3));
    expect(s.tap(c.solution![1]), TapOutcome.placed);
    expect(s.selected, 2);
  });

  group('GEN-036 a statement about others is judged among those placed', () {
    // Owner, 2026-12-01 (input/problem22.jpeg): "Tick this kind of checks
    // considering only the characters placed on the grid. A tick can turn
    // into a cross later".
    final c = board(<String>[
      'clue C only beside c',
      'clue B dir C 1 0',
      'clue A alone',
      'clue A alonewith B',
      'clue A others any 1',
      'clue * count 1 beside c',
      'clue * group f in G',
      'clue * more K G',
    ]);
    final played = c.copyWith(
      clues: const <Clue>[],
      solution: boardPlacement(c),
    );
    final only = c.clues[0];
    final below = c.clues[1];
    final alone = c.clues[2];
    final aloneWith = c.clues[3];
    final others = c.clues[4];
    final count = c.clues[5];
    final group = c.clues[6];
    final more = c.clues[7];

    test("GEN-036 the owner's case: the only one beside a chair is "
        'ticked, then crossed', () {
      final s = CaseSession(played);
      expect(s.markOf(only), ClueMark.open, reason: 'Cora not placed');
      // Cora beside the Kitchen chair, nobody else placed.
      s.place(2, at(c, 2, 2));
      expect(s.markOf(only), ClueMark.met);
      // Ben placed, not beside a chair: still met.
      s.place(1, at(c, 4, 1));
      expect(s.markOf(only), ClueMark.met);
      // Anna beside the Garden chair: the tick turns into a cross.
      s.place(0, at(c, 3, 4));
      expect(s.markOf(only), ClueMark.broken);
      // Anna lifted: a tick again.
      s.remove(0);
      expect(s.markOf(only), ClueMark.met);
    });

    test('GEN-036 a relation waits for the person it names', () {
      final s = CaseSession(played)..place(1, at(c, 3, 2));
      // "He was in a row below Cora": Cora not placed, cannot be judged.
      expect(s.markOf(below), ClueMark.open);
      s.place(2, at(c, 2, 2));
      expect(s.markOf(below), ClueMark.met);
      s.place(2, at(c, 4, 4));
      expect(s.markOf(below), ClueMark.broken);
    });

    test('GEN-036 alone, alone with, others', () {
      final s = CaseSession(played)..place(0, at(c, 1, 1));
      expect(s.markOf(alone), ClueMark.met);
      expect(s.markOf(aloneWith), ClueMark.open, reason: 'Ben not placed');
      expect(s.markOf(others), ClueMark.open, reason: 'one more may come');
      s.place(1, at(c, 1, 2));
      expect(s.markOf(alone), ClueMark.broken);
      expect(s.markOf(aloneWith), ClueMark.met);
      expect(s.markOf(others), ClueMark.met);
      s.place(3, at(c, 2, 3));
      expect(s.markOf(aloneWith), ClueMark.broken);
      expect(s.markOf(others), ClueMark.broken);
      // Others that can no longer be reached: nobody left to come.
      final t = CaseSession(played)
        ..place(0, at(c, 1, 1))
        ..place(1, at(c, 4, 4))
        ..place(2, at(c, 4, 5))
        ..place(3, at(c, 3, 3));
      expect(t.markOf(others), ClueMark.open, reason: 'Eva may come');
      t.place(4, at(c, 5, 1));
      expect(t.markOf(others), ClueMark.broken);
    });

    test('GEN-036 general statements wait for someone they speak of', () {
      final s = CaseSession(played);
      for (final x in <Clue>[count, group, more]) {
        expect(s.markOf(x), ClueMark.open, reason: 'empty board');
      }
      s.place(2, at(c, 2, 2));
      expect(s.markOf(count), ClueMark.met);
      s.place(0, at(c, 1, 1));
      expect(s.markOf(count), ClueMark.broken);

      final g = CaseSession(played)..place(1, at(c, 1, 4));
      expect(g.markOf(group), ClueMark.open, reason: 'no woman placed');
      g.place(0, at(c, 2, 5));
      expect(g.markOf(group), ClueMark.met);
      g.place(2, at(c, 2, 2));
      expect(g.markOf(group), ClueMark.broken);

      final m = CaseSession(played)..place(0, at(c, 1, 1));
      expect(m.markOf(more), ClueMark.met);
      m
        ..place(1, at(c, 2, 4))
        ..place(2, at(c, 3, 4));
      expect(m.markOf(more), ClueMark.open, reason: 'two may still come');
      m.place(3, at(c, 4, 4));
      expect(m.markOf(more), ClueMark.broken);
    });

    test('GEN-036 a denial is judged like its relation; other denials wait '
        'for the full board', () {
      // Never stored in a case; the engine can still be asked.
      final notBelow = negate(below);
      final notAlone = negate(alone);
      final s = CaseSession(played)..place(1, at(c, 3, 2));
      expect(s.markOf(notBelow), ClueMark.open);
      expect(s.markOf(notAlone), ClueMark.open);
      s.place(2, at(c, 4, 4));
      expect(s.markOf(notBelow), ClueMark.met);
      s.place(0, at(c, 1, 1));
      expect(s.markOf(notAlone), ClueMark.open);
    });

    test('GEN-036 the victim with one companion is ticked, with two '
        'crossed', () {
      final s = CaseSession(played)..place(4, at(c, 5, 2));
      expect(s.victimMark, ClueMark.open);
      s.place(3, at(c, 4, 3));
      expect(s.victimMark, ClueMark.met);
      s.place(0, at(c, 3, 1));
      expect(s.victimMark, ClueMark.broken);
    });
  });

  test('APP-GAM-015 how two squares clash is named: row, column, or touch '
      'in a no-touch case', () {
    final c = parseCase(starterCase);
    expect(c.clashOf(at(c, 2, 1), at(c, 2, 3)), Clash.row);
    expect(c.clashOf(at(c, 1, 2), at(c, 3, 2)), Clash.column);
    expect(c.clashOf(at(c, 1, 1), at(c, 2, 2)), isNull);
    expect(c.clashOf(at(c, 1, 1), at(c, 1, 1)), isNull);
    final near = c.copyWith(noTouch: true);
    expect(near.clashOf(at(c, 1, 1), at(c, 2, 2)), Clash.touch);
    expect(near.clashOf(at(c, 1, 1), at(c, 3, 3)), isNull);
  });
}
