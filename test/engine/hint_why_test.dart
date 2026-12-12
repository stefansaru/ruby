// GEN-068: a hint step that cites a statement about others names the
// squares it takes from the person and says why; a square on an object a
// "beside" statement speaks of is said to be on it (owner, 2026-12-04,
// problem 69).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/marks.dart' show plainText;
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

/// The case "The Dusty Painting in the Pier" (normal-086 of the packs of
/// 2026-12-03), kept here so that a remade pack does not move it: the same
/// shape as problem 69 (the phone's "The Magic Gold Coin in the Engine",
/// no longer in the packs): Faye alone was beside a swim ring, and Anna,
/// in the Sea, has one square beside the swim ring and one on it.
const pier = '''
case normal-086
title The Dusty Painting in the Pier
setting beach
area A Sea
area B Sand
area C Dunes
area D Rocks
area E Cafe
area F Pier
kind q sit swim ring
kind j block beach ball
kind y block dune
kind k block small rock
kind i sit picnic blanket
kind n block sales counter
kind c sit stool
grid Beach 7 7
A.. A.. F.. F.. F.. E.. E..
A.. Aq. F.. Fc. F.. E.. E..
A.. A.. A.. E.. E.. E.. E..
Cy. C.. A.. Aq. E.. Ec. Ec.
D.. Di1 Di1 D.. E.. B.. Bj.
D.. D.. D.. Dk. En2 B.. B..
D.. D.. D.. Dk. En2 B.. B..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vlad m
clue A with E
clue B offset E * -2
clue B is beside i
clue C is line row y
clue D is beside j
clue E is col 4
clue F only beside q
extra A is line col j
extra A is areacorner
extra B is line col q
extra C is beside c
extra C is not border
extra E is line col c
extra F is line row q
solution A=1:1:7 B=1:6:2 C=1:4:5 D=1:5:6 E=1:3:4 F=1:2:1 V=1:7:3
''';

int _at(CaseDef c, int col, int row) =>
    c.cells.firstWhere((Cell x) => x.col == col - 1 && x.row == row - 1).index;

int _who(CaseDef c, String name) =>
    c.people.indexWhere((Person p) => p.name == name);

void main() {
  test('GEN-068 a step of "only she was beside" says which square goes and '
      'why the square on the object stays (problem 69)', () {
    final c = parseCase(pier);
    final s = CaseSession(c);
    for (final name in <String>['Bea', 'Dana', 'Faye']) {
      final q = _who(c, name);
      s.place(q, c.solution![q]);
    }
    final anna = _who(c, 'Anna');
    final h = s.hint()!;
    expect(h.person, anna);
    final walk = hintWalk(c, s.pos, h);
    final step = walk.steps.firstWhere(
      (WalkStep x) => x.text.startsWith('**Faye** said:'),
    );
    expect(step.cause, WalkCause.solver);
    expect(step.removed, contains(_at(c, 3, 4)));
    expect(step.left, contains(_at(c, 4, 4)));
    expect(
      step.text,
      contains(
        '**Column 3, row 4** is beside a **swim ring**, so **Anna** cannot '
        'be there.',
      ),
    );
    expect(
      step.text,
      endsWith(
        'The **swim ring** stands on **column 4, row 4**, and **on** is not '
        '**beside**.',
      ),
    );
    // What the grid shows is not changed: the square taken is struck,
    // the one on the object stays a mark.
    expect(step.removed.contains(_at(c, 4, 4)), isFalse);
  });

  test('GEN-068 every step of a statement about others names each square '
      'it takes, over the Normal pack', () {
    var named = 0;
    for (final text in casePacks['normal']!) {
      final c = parseCase(text);
      final s = CaseSession(c);
      while (!s.complete) {
        final h = s.hint();
        if (h == null) break;
        final walk = hintWalk(c, s.pos, h);
        for (final step in walk.steps) {
          final i = step.clue;
          if (step.cause != WalkCause.solver || i == null || i < 0) continue;
          final clue = c.clues[i];
          if (clue is Is || clue is Negated || c.liar) continue;
          final test = switch (clue) {
            OnlyOne(:final CellTest test) ||
            AllOthers(:final CellTest test) ||
            Count(:final CellTest test) ||
            Group(:final CellTest test) => test,
            _ => null,
          };
          if (test == null) continue;
          if (step.removed.isEmpty || step.removed.length > 3) continue;
          for (final x in step.removed) {
            final said = plainText(
              words.hintSquareOut(
                c,
                h.person,
                x,
                test,
                test.test(c, x),
                Mode.detective,
              ),
            );
            expect(
              plainText(step.text),
              contains(said),
              reason: '${c.id}: ${step.text}',
            );
            named++;
          }
        }
        s.place(h.person, c.solution![h.person]);
      }
    }
    expect(named, greaterThan(0));
  });

  test('GEN-068 a counting step states its premise: only the people the '
      'count needs can still be on the kind it counts, over the Hard pack '
      '(owner, 2026-12-09, R12 a)', () {
    var said = 0;
    for (final text in casePacks['hard']!) {
      final c = parseCase(text);
      final s = CaseSession(c);
      while (!s.complete) {
        final h = s.hint();
        if (h == null) break;
        final walk = hintWalk(c, s.pos, h);
        for (final step in walk.steps) {
          final i = step.clue;
          if (step.technique != Technique.counting || i == null || i < 0) {
            continue;
          }
          final clue = c.clues[i];
          if (clue is! Count || clue.test is! OnKind) continue;
          final kind = (clue.test as OnKind).kind;
          final plain = plainText(step.text);
          final at = plain.indexOf('Only ');
          if (at < 0) continue;
          // After the statement, before any square it names.
          final out = plain.indexOf('cannot be there');
          expect(out < 0 || out > at, isTrue, reason: '${c.id}: $plain');
          // "on a log", "in the bathtub": the kind's own preposition
          // (GEN-078; a Hard pack of 200 holds a bathtub count since
          // 2026-12-09).
          // "behind" a counter where staff stand (GEN-099): the Ticket
          // Hall's since the station (2026-12-12).
          final still = RegExp(' can still be (on|in|behind) ');
          expect(plain, matches(still), reason: '${c.id}: $plain');
          // The one hinted is among those named, the count's number of them,
          // and the answer puts each of them on the kind.
          final bold = step.text.toLowerCase();
          final from = bold.indexOf('only ');
          final who = bold.substring(from, still.firstMatch(bold)!.start);
          final names = <int>[
            for (var q = 0; q < c.people.length; q++)
              if (who.contains(
                '**${pieceTitle(c, q, Mode.detective).toLowerCase()}**',
              ))
                q,
          ];
          expect(names, contains(h.person), reason: '${c.id}: $plain');
          expect(names, hasLength(clue.count), reason: '${c.id}: $plain');
          for (final q in names) {
            expect(
              c.cells[c.solution![q]].kind,
              kind,
              reason: '${c.id}: $plain',
            );
          }
          said++;
        }
        s.place(h.person, c.solution![h.person]);
      }
    }
    expect(said, greaterThan(5));
  });
}
