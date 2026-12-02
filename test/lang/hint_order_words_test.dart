// The sentences of the hint order round (2026-12-02, GEN-052, TODO 186),
// in every language and every story: a dead end of each kind, a group
// with its lines, the silent piece's rule ("its area"), and a broken statement
// about others on the card. Proposed copy, so only checked to be said:
// whole, with the people's names, and never the old general sentence when
// the new one can be said.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/lessons/lessons.dart';

void main() {
  // Cases of every find, both genders, one and two grids, every tier.
  final cases = <(CaseDef, Mode)>[
    for (final l in lessons) (parseCase(l.text), Mode.detective),
    for (final pack in casePacks.values)
      for (final t in pack.take(12)) ...<(CaseDef, Mode)>[
        (parseCase(t), Mode.detective),
        (parseCase(t), Mode.cat),
      ],
    for (final t in christmasPackCases.take(24)) (parseCase(t), Mode.christmas),
  ];

  String plain(String s) => s.replaceAll('**', '');

  // The start of a name: Polish and Romanian decline it ("o Corze").
  String stem(String name) =>
      name.substring(0, name.length < 3 ? name.length : 3);

  void said(String s, String why) {
    expect(s.trim(), isNotEmpty, reason: why);
    expect(s, isNot(contains('null')), reason: why);
    expect(s, isNot(contains('{')), reason: why);
    expect(s, isNot(contains('  ')), reason: why);
  }

  test('GEN-052 a dead end of every kind, and a group with its lines, are '
      'said in every language', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final (c, mode) in cases) {
        if (c.people.length < 3) continue;
        final why = '${language.code} ${c.id} ${mode.name}';
        final x = c.cells.indexWhere((Cell e) => c.canOccupy(e.index));
        final g = c.cells[x].grid;
        final noSpeaker = c.clues.indexWhere((Clue k) => k.subject == null);
        for (final dead in <DeadEnd>[
          const DeadEnd(DeadEndKind.noSquare, person: 1),
          DeadEnd(DeadEndKind.noOne, line: (g, true, 0)),
          DeadEnd(DeadEndKind.noOne, line: (g, false, 1)),
          const DeadEnd(DeadEndKind.tooFew, group: <int>[1, 2]),
          const DeadEnd(DeadEndKind.count, clue: silentRule),
          const DeadEnd(DeadEndKind.count),
          const DeadEnd(DeadEndKind.count, clue: noTouchRule),
          const DeadEnd(DeadEndKind.count, clue: 0),
          if (noSpeaker >= 0) DeadEnd(DeadEndKind.count, clue: noSpeaker),
        ]) {
          final s = w.step(
            c,
            LogicStep(
              Technique.whatIf,
              person: 0,
              removed: <(int, int)>[(0, x)],
              deadEnd: dead,
            ),
            mode,
            null,
          );
          said(s, '$why ${dead.kind}');
          expect(
            plain(s),
            contains(stem(plain(w.pieceTitle(c, 0, mode)))),
            reason: '$why ${dead.kind}',
          );
        }
        // Without what went wrong: the old sentence.
        said(
          w.step(
            c,
            LogicStep(
              Technique.whatIf,
              person: 0,
              removed: <(int, int)>[(0, x)],
            ),
            mode,
            null,
          ),
          why,
        );
        for (final lines in <List<(int, bool, int)>>[
          <(int, bool, int)>[(g, true, 0), (g, true, 2)],
          <(int, bool, int)>[(g, false, 1)],
          <(int, bool, int)>[(g, true, 0), (g, false, 1), (g, false, 2)],
        ]) {
          final s = w.step(
            c,
            LogicStep(
              Technique.subset,
              person: 1,
              group: <int>[1, 2, c.silent],
              lines: lines,
            ),
            mode,
            null,
          );
          said(s, '$why $lines');
          expect(
            plain(s),
            contains(stem(plain(w.pieceTitle(c, 2, mode)))),
            reason: '$why $lines',
          );
        }
        said(w.step(c, LogicStep(Technique.subset), mode, null), why);
        said(
          w.step(
            c,
            LogicStep(Technique.counting, clue: silentRule),
            mode,
            null,
          ),
          why,
        );
      }
    }
  });

  test('APP-GAM-015 a broken statement about others is named on the card, in '
      'every language', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final (c, mode) in cases) {
        if (c.people.length < 3) continue;
        for (final p in <int>[0, 1]) {
          final why = '${language.code} ${c.id} ${mode.name} $p';
          final rel = w.wrongSquare(
            c,
            p,
            WrongWhy.statement(0, Rel(p, 2, RelKind.sameArea)),
            mode,
          );
          said(rel, why);
          expect(
            plain(rel),
            contains(stem(plain(w.pieceTitle(c, 2, mode)))),
            reason: why,
          );
          said(w.wrongSquare(c, p, WrongWhy.statement(0, Alone(p)), mode), why);
        }
      }
    }
  });
}
