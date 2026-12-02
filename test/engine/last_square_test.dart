// When the magnifying glass may show (APP-GAM-016): the session says
// which piece is the last one and which square is left for it, and says
// neither while anything on the board is wrong.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/lessons/lessons.dart';

import 'fixtures.dart';

void main() {
  test('APP-GAM-016 the last square is named when one piece waits, '
      'everybody else is right and one square is left', () {
    final c = parseCase(starterCase);
    final answer = c.solution!;
    final s = CaseSession(c);
    expect(s.lastPiece, -1);
    expect(s.lastSquare, -1);
    // Two pieces still wait: nothing.
    s
      ..place(0, answer[0])
      ..place(1, answer[1]);
    expect(s.lastPiece, -1);
    expect(s.lastSquare, -1);
    // One waits (the silent one), the others are right.
    s.place(2, answer[2]);
    expect(s.lastPiece, c.victim);
    expect(s.lastSquare, answer[c.victim]);
    // Placed: nobody waits.
    s.place(c.victim, answer[c.victim]);
    expect(s.lastPiece, -1);
    expect(s.lastSquare, -1);
  });

  test('APP-GAM-016 with a mistake on the board the last square is not '
      'named', () {
    final c = parseCase(starterCase);
    final answer = c.solution!;
    final s = CaseSession(c)
      ..place(0, answer[0])
      ..place(1, answer[1]);
    // The third on a wrong free square: one piece waits, but not all the
    // others are right.
    final wrong = c.cells
        .map((Cell x) => x.index)
        .firstWhere(
          (int x) =>
              c.canOccupy(x) && !answer.contains(x) && !s.pos.contains(x),
        );
    s.place(2, wrong);
    expect(s.misplaced(2), isTrue);
    expect(s.lastPiece, -1);
    expect(s.lastSquare, -1);
    // Put right, it is named again.
    s.place(2, answer[2]);
    expect(s.lastSquare, answer[c.victim]);
  });

  test('APP-GAM-016 the rule is general: whoever is the one piece left, '
      'not only the silent one', () {
    final c = parseCase(starterCase);
    final answer = c.solution!;
    for (var last = 0; last < c.people.length; last++) {
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        if (p != last) s.place(p, answer[p]);
      }
      expect(s.lastPiece, last);
      // The people fill this grid: one row and one column are free, and
      // they meet on the last piece's square.
      expect(s.lastSquare, answer[last]);
    }
  });

  test('APP-GAM-016 in every shipped case and lesson, one step before the '
      'end: the square named is the square of the solution, it is the only '
      'one the board leaves open, and where the board leaves several none '
      'is named', () {
    final cases = <CaseDef>[
      for (final pack in casePacks.values)
        for (final text in pack) parseCase(text),
      for (final text in christmasPackCases) parseCase(text),
      for (final lesson in lessons) parseCase(lesson.text),
    ];
    var named = 0;
    var open = 0;
    for (final c in cases) {
      final answer = c.solution!;
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        if (p != c.victim) s.place(p, answer[p]);
      }
      expect(s.lastPiece, c.victim, reason: c.id);
      // What the board leaves open, worked out here from rows and
      // columns alone.
      final free = <int>[
        for (final x in c.cells)
          if (c.canOccupy(x.index) &&
              !s.pos.contains(x.index) &&
              !s.pos.any((int y) => y >= 0 && c.clash(x.index, y)))
            x.index,
      ];
      expect(free.contains(answer[c.victim]), isTrue, reason: c.id);
      if (free.length == 1) {
        named++;
        expect(s.lastSquare, answer[c.victim], reason: c.id);
      } else {
        // More columns than people, or the like: the glass would give a
        // square away, so it is not shown.
        open++;
        expect(s.lastSquare, -1, reason: c.id);
      }
    }
    // ignore: avoid_print
    print(
      'last square named in $named of ${cases.length} cases; in $open '
      'the board leaves more than one square open',
    );
    expect(named, greaterThan(cases.length ~/ 2));
  });
}
