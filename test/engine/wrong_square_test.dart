// The one line on the card of somebody on a wrong square (owner,
// 2026-12-02; APP-GAM-015): "Wrong square: " and the first reason the
// hint gives, in every story and every language.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/marks.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/engine/wrong_square.dart';

import 'fixtures.dart';

/// The board of the fixtures with the rule against touching, a statement
/// each and an answer in which nobody touches: a third reason.
CaseDef _noTouch() => board(<String>[
  'rule notouch',
  'clue A is in K',
  'clue B is in G',
  'clue C is in G',
  'clue D is in H',
  'solution A=1:1:1 B=1:2:4 C=1:4:5 D=1:3:2 E=1:5:3',
]);

void main() {
  tearDown(() => setLanguage(Language.enGb));

  test('APP-GAM-015 the line of a wrong square, word for word, in English', () {
    final c = parseCase(starterCase);
    // Anna said she was on a stool; the square is no stool. Said of the
    // square since 2026-12-03 (GEN-041, audit B6).
    var s = CaseSession(c)..place(0, at(c, 1, 2));
    expect(
      noticeWrongSquare(c, s.pos, 0),
      'Wrong square: this square has no stool.',
    );
    // Ben is beside the table, but in the row Anna stands in, right.
    s = CaseSession(c)
      ..place(0, at(c, 2, 2))
      ..place(1, at(c, 2, 3));
    expect(
      noticeWrongSquare(c, s.pos, 1),
      'Wrong square: Ben shares row 2 with Anna.',
    );
    // In her column.
    s = CaseSession(c)
      ..place(0, at(c, 2, 2))
      ..place(3, at(c, 3, 2));
    expect(
      noticeWrongSquare(c, s.pos, 3),
      // Dan is the silent piece of a case about the ruby (GEN-059).
      'Wrong square: the ruby shares column 2 with Anna.',
    );
    // The ruby, which says nothing, on a free square of its own row and
    // column: no plain reason.
    s = CaseSession(c)..place(3, at(c, 1, 2));
    // Just the head (owner, 2026-12-08, input/3: the lightbulb adds a
    // statement and does not show why; "Wrong square: the hint shows why."
    // earlier that day).
    expect(noticeWrongSquare(c, s.pos, 3), 'Wrong square.');
    // Right, or not placed: nothing to say.
    s = CaseSession(c)..place(0, c.solution![0]);
    expect(noticeWrongSquare(c, s.pos, 0), '');
    expect(noticeWrongSquare(c, s.pos, 1), '');
  });

  test('APP-GAM-015 a denied statement of every kind, and touching', () {
    final c = parseCase(starterCase);
    String say(Clue clue) => plainText(
      words.wrongSquare(c, 2, WrongWhy.statement(-1, clue), Mode.detective),
    );
    expect(
      say(const Is(2, InArea(<int>{2}))),
      'Wrong square: this square is not in the Pond.',
    );
    expect(
      say(const Is(2, Not(InArea(<int>{2})))),
      'Wrong square: this square is in the Pond.',
    );
    // A statement between two people has no plain denial: whose statement
    // it breaks, about whom (2026-12-02, TODO 186; until then the bare
    // "Wrong square.", which the sweep found in 477 cases).
    expect(
      say(const Rel(2, 0, RelKind.sameArea)),
      'Wrong square: that breaks her statement about Anna.',
    );
    expect(say(const Alone(2)), 'Wrong square: that breaks her statement.');
    final t = _noTouch();
    expect(
      plainText(
        words.wrongSquare(t, 1, const WrongWhy.clash(0, Clash.touch), Mode.cat),
      ),
      'Wrong square: Ben is next to Anna.',
    );
  });

  test('APP-GAM-015 the card gives the reason the hint gives first', () {
    // Every wrong square of every person of two hand-made cases: the
    // reason of the line is the reason of the hint.
    for (final c in <CaseDef>[parseCase(starterCase), _noTouch()]) {
      final answer = c.solution!;
      for (var p = 0; p < c.people.length; p++) {
        for (final x in c.cells) {
          if (!c.canOccupy(x.index) || x.index == answer[p]) continue;
          // With the first other person on their own square, so that a
          // clash can be the reason too.
          final q = (p + 1) % c.people.length;
          final s = CaseSession(c);
          if (answer[q] != x.index) s.place(q, answer[q]);
          s.place(p, x.index);
          if (!s.misplaced(p)) continue;
          final why = wrongWhyOf(c, s.pos, p)!;
          final walk = hintWalk(c, s.pos, Hint(p, x.index, wrong: true));
          expect(why.reason, walk.reason, reason: '${c.id} $p ${x.index}');
          expect(noticeWrongSquare(c, s.pos, p), startsWith('Wrong square'));
        }
      }
    }
  });

  test('APP-GAM-015 every language says the line, in every story', () {
    final c = _noTouch();
    final whys = <WrongWhy>[
      const WrongWhy.unsaid(),
      const WrongWhy.clash(0, Clash.row, line: 1),
      const WrongWhy.clash(0, Clash.column, line: 3),
      const WrongWhy.clash(0, Clash.touch),
      WrongWhy.clash(c.silent, Clash.touch),
      for (var i = 0; i < c.clues.length; i++)
        WrongWhy.statement(i, c.clues[i]),
    ];
    for (final language in Language.values) {
      setLanguage(language);
      final shorts = <String>{};
      for (final mode in Mode.values) {
        for (final why in whys) {
          // The speaker of a statement, else Ben; the silent piece too.
          for (final p in <int>[why.said?.subject ?? 1, c.silent]) {
            if (p == c.silent && why.reason == WrongReason.statement) continue;
            if (p == why.other) continue;
            final line = plainText(words.wrongSquare(c, p, why, mode));
            final where = '${language.name} ${mode.name} ${why.reason} $p';
            expect(line, endsWith('.'), reason: where);
            expect(line, isNot(contains('null')), reason: where);
            expect(line, isNot(contains('{')), reason: where);
            expect(line, isNot(contains('**')), reason: where);
            if (why.reason == WrongReason.walk) shorts.add(line);
            // Every line begins with the head, the short one without its
            // full stop ("Wrong square.", owner 2026-12-08, input/3).
            final short = words.wrongSquare(
              c,
              p,
              const WrongWhy.unsaid(),
              mode,
            );
            expect(short, isNot(contains(':')), reason: where);
            final head = short.substring(0, short.length - 1);
            expect(line, startsWith(head), reason: where);
          }
        }
      }
      expect(shorts, hasLength(1), reason: language.name);
    }
  });
}
