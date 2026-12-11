// The two decisions the case screen made itself until 2026-12-11 (TODO 156;
// owner, the night of 2026-12-11, batch 10: "move both decisions into the
// engine, a test each"): the solved card's line and whether a card shows
// what its person wears. The engine decides, the view draws.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

import 'fixtures.dart';

void main() {
  test('the session says the solved line, only once the case is solved', () {
    final c = parseCase(casePacks['easy']!.first);
    final s = CaseSession(c);
    expect(s.solvedLine(Mode.detective), isNull);
    final answer = c.solution!;
    for (var p = 0; p < answer.length - 1; p++) {
      s.place(p, answer[p]);
    }
    // All but one placed: not solved yet.
    expect(s.solvedLine(Mode.detective), isNull);
    s.place(answer.length - 1, answer.last);
    for (final mode in Mode.values) {
      expect(s.solvedLine(mode), markedSolved(c, answer, mode));
    }
    expect(describeSolved(c, answer), isNotEmpty);
    // A wrong board, complete, says nothing.
    final wrong = CaseSession(c);
    final first = answer.first;
    wrong
      ..place(0, answer[1])
      ..place(1, first);
    for (var p = 2; p < answer.length; p++) {
      wrong.place(p, answer[p]);
    }
    if (wrong.complete) expect(wrong.solvedLine(Mode.detective), isNull);
  });

  test('GEN-059 a card shows the looks of somebody, never of a thing, but '
      'of a named find (the mouse, the kitten)', () {
    final c = board();
    // Anna wears a hat, Ben nothing.
    expect(showsLooks(c, 0), isTrue);
    expect(showsLooks(c, 1), isFalse);
    // The silent piece with a look (no case text can give it one): a thing
    // in the detective's story shows none; the cats' first find, the
    // mouse, is named, and shows it.
    final dressed = CaseDef(
      id: c.id,
      setting: c.setting,
      grids: c.grids,
      areas: c.areas,
      kinds: c.kinds,
      cells: c.cells,
      openings: c.openings,
      people: <Person>[
        for (final p in c.people)
          if (p.isSilent)
            Person(
              id: p.id,
              name: p.name,
              gender: p.gender,
              traits: const <String>{'hat'},
              isSilent: true,
            )
          else
            p,
      ],
      clues: c.clues,
    );
    final silent = dressed.silent;
    expect(dressed.people[silent].traits, isNotEmpty);
    expect(findOf(dressed, Mode.cat).named, isTrue);
    expect(showsLooks(dressed, silent, Mode.cat), isTrue);
    expect(findOf(dressed).named, isFalse);
    expect(showsLooks(dressed, silent), isFalse);
    expect(showsLooks(c, c.silent, Mode.cat), isFalse);
  });
}
