// The corners of the engine the other tests do not reach: every refusal of
// the parser, the rarer clue forms and their sentences, the hint sentence
// of every technique, and what the solver and the session do when a case
// cannot be finished by logic.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

import 'fixtures.dart';

/// Expects [text] to be refused with a message containing [why].
void refused(String text, String why) {
  expect(
    () => parseCase(text),
    throwsA(
      isA<CaseFormatException>().having(
        (CaseFormatException e) => e.toString(),
        'message',
        contains(why),
      ),
    ),
    reason: why,
  );
}

String swap(String from, String to) {
  expect(starterCase, contains(from));
  return starterCase.replaceFirst(from, to);
}

void main() {
  group('the parser refuses', () {
    test('GEN-006 malformed header and scene lines, each with its reason', () {
      refused(
        swap('setting home\n', 'setting home\nrule sideways\n'),
        'unknown rule',
      );
      refused(
        swap('kind c sit stool', 'kind c sit'),
        'kind <code> sit|behind|block',
      );
      refused(
        swap('kind t block small table', 'kind c block small table'),
        'defined twice',
      );
      refused(swap('grid Home 4 4', 'grid Home 0 4'), 'out of range');
      refused(swap('grid Home 4 4', 'grid Home 4 27'), 'out of range');
      refused(
        swap('person A Anna f', 'person A Anna f hat extra'),
        'm|f [traits]',
      );
      refused(swap('G.. Gc. K.. Kt.', 'G.. G.1 K.. Kt.'), 'needs an object');
      refused('${starterCase}grid Home 1 1\nG..\n', 'defined twice');
    });

    test('GEN-006 an area on two grids', () {
      refused('''
case test-split
title Split
setting home
area K Kitchen
grid Up 2 2
K.. K..
K.. K..
grid Down 2 2
K.. K..
K.. K..
person A Anna f
victim V Vera f
''', 'spread over two grids');
    });

    test('GEN-006 unknown tests and clues, and an offset of nothing', () {
      refused(swap('clue A is on c', 'clue A is under c'), 'unknown test');
      refused(
        swap('clue A is on c', 'clue * every in G'),
        'unknown general clue',
      );
      refused(
        swap('clue A is on c', 'clue A offset B * *'),
        'needs a row or a column',
      );
    });

    test('GEN-035 extras need a solution to be checked against', () {
      final text = starterCase.replaceFirst(RegExp('solution.*\n'), '');
      refused('${text}extra A is in G\n', 'need a stated solution');
    });

    test('a refusal names its line, or the case when it has none', () {
      expect(
        CaseFormatException('bad word', 7).toString(),
        'Case line 7: bad word',
      );
      expect(CaseFormatException('no grid', 0).toString(), 'Case: no grid');
    });
  });

  group('rarer clue forms', () {
    test('GEN-004 "everyone else" splits into one piece per person', () {
      final c = board(<String>['clue A allothers not in K']);
      final pos = boardPlacement(c);
      expect(c.clues.single.holds(c, pos), isTrue);
      expect(Atoms(c, c.clues).unary, hasLength(c.people.length));
      expect(writeCase(c), contains('clue A allothers not in K\n'));
      // Anna herself in the Garden breaks it: she must be the exception.
      final moved = List<int>.of(pos)..[0] = at(c, 2, 4);
      expect(c.clues.single.holds(c, moved), isFalse);
    });

    test('GEN-024 negated "exactly N sides" and "in my row" read plainly', () {
      final c = board(<String>[
        'clue A is not beside t x2',
        'clue B is not line row c',
      ]);
      final said = <String>[for (final x in c.clues) describeClue(c, x)];
      expect(
        said[0],
        contains('did **not** have a **small table** on exactly **2**'),
      );
      expect(said[1], contains('had **no** stool in his **row**'));
    });

    test('GEN-011 a negated clue has a sentence but is never stored', () {
      final c = board(<String>['clue A alone']);
      final lie = negate(c.clues.single);
      expect(lie, isA<Negated>());
      expect(describeClue(c, lie), startsWith('This is **false**: '));
      expect(lie.subject, 0);
      expect(() => clueNotation(c, lie), throwsArgumentError);
    });

    test('GEN-027 a tall grid says how many rows stay empty', () {
      final c = parseCase('''
case test-tall
title Tall
setting home
area K Kitchen
area H Hall
grid Home 4 2
K.. K..
K.. K..
H.. H..
H.. H..
person A Anna f
victim V Vera f
''');
      expect(describeRules(c), <String>['**2** rows stay empty.']);
    });
  });

  group('hint sentences', () {
    final c = board(<String>['clue A is in K', 'clue * count 2 on c']);

    test('GEN-026 every technique has a sentence', () {
      String say(LogicStep s, [Mode mode = Mode.detective]) =>
          describeStep(c, s, mode: mode);
      expect(
        say(LogicStep(Technique.lastInLine, person: 1, line: (0, true, 2))),
        '**Row 3** must hold someone, and only **Ben** is still possible '
        'there.',
      );
      expect(
        say(LogicStep(Technique.lastInLine, person: 1, line: (0, false, 2))),
        startsWith('**Column 3** must hold someone'),
      );
      // In one line, the line named; crossing, the squares named
      // (2026-12-01, the owner's problem 26).
      expect(
        say(
          LogicStep(
            Technique.intersection,
            person: 2,
            line: (0, true, 2),
            removed: const <(int, int)>[(0, 9)],
          ),
        ),
        'Every square left for **Cora** is in **row 3**, so nobody else can '
        'be in that row.',
      );
      expect(
        say(
          LogicStep(
            Technique.intersection,
            person: 2,
            removed: <(int, int)>[(0, c.cells[5].index)],
          ),
        ),
        // The owner's sentence (2026-12-08, input/4).
        'Wherever **Cora** goes, she shares a row or a column with '
        '**column ${c.cells[5].col + 1}, row ${c.cells[5].row + 1}**. So '
        'nobody else can be there.',
      );
      expect(say(LogicStep(Technique.subset)), contains('rows or columns'));
      expect(
        say(LogicStep(Technique.whatIf, person: 3)),
        // Never "dead end" (owner, 2026-12-02).
        contains('**Dan** cannot work'),
      );
      expect(
        say(
          LogicStep(
            Technique.subset,
            person: 1,
            group: const <int>[1, 2],
            lines: const <(int, bool, int)>[(0, true, 3), (0, true, 4)],
          ),
        ),
        '**Ben** and **Cora** fill **rows 4 and 5**, so nobody else can be '
        'there.',
      );
      expect(
        say(LogicStep(Technique.liarSplit)),
        contains('one statement is false'),
      );
      expect(
        say(LogicStep(Technique.single, person: 0, placed: at(c, 2, 1))),
        // "must be on" (owner, 2026-12-08).
        '**Anna** must be on **column 1, row 2**, so **row 2** and **column 1** '
        'are taken.',
      );
      expect(
        say(LogicStep(Technique.clue, person: 0, clue: 0)),
        '**Anna** said: She was in the **Kitchen**.',
      );
      expect(
        say(LogicStep(Technique.counting, clue: 1)),
        // "Statement:" (owner, 2026-12-12, the gameplay audit C-19).
        startsWith('Statement: Counting the ruby, exactly **2**'),
      );
      expect(
        say(LogicStep(Technique.pair, clue: noTouchRule)),
        contains('next to'),
      );
      expect(say(LogicStep(Technique.counting)), isEmpty);
    });

    test('the rule of the silent piece is told in the words of the mode', () {
      final step = LogicStep(Technique.counting, clue: silentRule);
      expect(
        describeStep(c, step),
        'Only one person found the ruby, so its area holds the ruby and '
        'exactly **one** person.',
      );
      expect(describeStep(c, step, mode: Mode.cat), contains('mouse'));
      expect(describeStep(c, step, mode: Mode.cat), isNot(contains('ruby')));
    });

    test('the sentences of a hint: for the silent piece, for a harder step, '
        'and a square by its column and row', () {
      expect(
        words.hintOneLeft(c, c.silent, Mode.detective),
        'One square is left for the **ruby**.',
      );
      expect(
        words.hintTakeOff(c, c.silent, Mode.detective),
        'Take the **ruby** off this square and place it elsewhere.',
      );
      // The mouse is "the mouse" since 2026-12-03 (GEN-041, audit B1).
      expect(
        words.hintTakeOff(c, c.silent, Mode.cat),
        'Take the **mouse** off this square and place it elsewhere.',
      );
      expect(
        words.hintTakeOff(c, 1, Mode.detective),
        'Take **Ben** off this square and place him elsewhere.',
      );
      expect(
        describeStep(
          c,
          LogicStep(Technique.lastInLine, person: 1, line: (0, true, 0)),
        ),
        '**Row 1** must hold someone, and only **Ben** is still possible '
        'there.',
      );
      expect(
        describeStep(
          c,
          LogicStep(Technique.lastInLine, person: 1, line: (0, false, 3)),
        ),
        '**Column 4** must hold someone, and only **Ben** is still possible '
        'there.',
      );
      // APP-GAM-014: the column first, both numbers.
      expect(words.square(c, at(c, 1, 4)), 'column 4, row 1');
      expect(
        describeStep(
          c,
          LogicStep(Technique.single, person: 1, placed: at(c, 1, 4)),
        ),
        '**Ben** must be on **column 4, row 1**, so **row 1** and **column 4** '
        'are taken.',
      );
    });

    test('the solved line and the rules sheet in both modes', () {
      final solved = board(<String>[
        'clue A is on c',
        'solution A=1:2:1 B=1:1:4 C=1:3:5 D=1:4:3 E=1:5:2',
      ]);
      final pos = solved.solution!;
      expect(
        describeSolved(solved, pos),
        // GEN-075 (owner, 2026-12-05, problem 95).
        '**Dan** found the ruby in the **Hall**.',
      );
      expect(
        describeSolved(solved, pos, Mode.cat),
        '**Dan** found the mouse in the **Hall**.',
      );
      expect(describeSilent(solved, Mode.cat), contains('hidden mouse'));
      for (final mode in Mode.values) {
        final steps = howToPlay(mode);
        expect(steps, hasLength(3));
        expect(steps[0], startsWith('**Read.**'));
        expect(steps[1], startsWith('**Place.**'));
        expect(steps[2], startsWith('**Find.**'));
      }
      expect(howToPlay(Mode.cat).join(), isNot(contains('thief')));
      expect(howToPlay().join(), isNot(contains('thief')));
      expect(howToPlay().join(), contains('**found**'));
      expect(howToPlay().join(), isNot(contains('mouse')));
    });
  });

  group('cases logic cannot finish', () {
    test('GEN-011 a liar case where every statement as the lie fails', () {
      final c = board(<String>[
        'rule liar',
        'clue A is row 1',
        'clue A is row 2',
        'clue A is row 3',
      ]);
      final r = solveLogic(c);
      expect(r.solved, isFalse);
      expect(r.contradiction, isTrue);
      expect(r.pos, everyElement(-1));
    });

    test('GEN-026 a hint still names someone, the silent piece last', () {
      // Without Cora\'s second statement the starter case has several
      // answers: the solver cannot finish it, the stated answer still stands.
      final c = parseCase(starterCase.replaceFirst('clue C is beside r\n', ''));
      expect(solveLogic(c).solved, isFalse);
      final s = CaseSession(c);
      final order = <int>[];
      for (var i = 0; i < c.people.length; i++) {
        final h = s.hint()!;
        expect(h.wrong, isFalse);
        expect(h.cell, c.solution![h.person]);
        order.add(h.person);
        s.place(h.person, h.cell);
      }
      expect(order.toSet(), hasLength(c.people.length));
      expect(order.last, c.silent);
      expect(s.solved, isTrue);
    });
  });
}
