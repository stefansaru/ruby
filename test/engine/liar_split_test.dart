// GEN-026, TODO 133 (owner, 2026-12-11, night, batch 1: "fix the engine
// (the liar split uses the people placed)"): in a liar case a statement
// the people placed break is the lie, and one they make true is not.
// christmas-expert-077 of the packs of 2026-12-01 ran into a board the
// split could not go on from at its fourth hint: its walk is kept here.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';

/// christmas-expert-077 as the packs of the night of 2026-12-01 had it
/// (git 41873df), the case of TODO 133.
const _expert077 = '''
case christmas-expert-077
title The Cheerful Mitten
setting cabin
lost mitten
rule liar
area A Porch
area B Kitchen
area C Snowy Yard
area D Hall
area E Parlour
area F Bedroom
kind 5 sit corner bench
kind l block lantern
kind j block counter
kind n block snow pile
kind 2 block clothes rack
kind f block fireplace
kind b sit bed
grid Cabin 7 7
A.. A.. A.. A.. A.. B.. Bj2
A.. A51 A51 A.. Al. B.. Bj2
A.. A51 A.. F.. F.. B.. Cn.
A.. A.. Al. F.. F.. C.. C..
A.. A.. F.. F.. F.. E.. E..
A.. Fb4 Fb4 F.. D.. D23 E..
D.. D.. D.. D.. D.. D23 Ef.
open Cabin 6 1 E door
open Cabin 3 6 E door
open Cabin 3 6 W door
open Cabin 6 1 S door
open Cabin 6 5 W door
open Cabin 1 7 N window
open Cabin 6 7 E window
open Cabin 7 2 S window
person F Frosty m
person B Blitzen m
person T Tinsel m
person M Mrs_Claus f
person P Pebble f
person V Vixen f
victim ? Mitten m
clue F diag P
clue F is col 5
clue B is beside j
clue T is in D
clue M is line col 2
clue M is not sees j
clue P is front window
clue P others f 0
clue V is line col l
clue V with B
clue * count 0 on 5
solution F=1:4:5 B=1:2:1 T=1:7:2 M=1:3:6 P=1:6:7 V=1:1:3 ?=1:5:4
''';

List<CaseDef> _liarCases() => <CaseDef>[
  for (final pack in <List<String>>[
    ...casePacks.values,
    christmasPackCases,
    catPackCases,
  ])
    for (final text in pack)
      if (text.contains('\nrule liar')) parseCase(text),
];

void main() {
  test('GEN-026 christmas-expert-077 of 2026-12-01 walked hint by hint: '
      'every hint keeps its reasons and names the lie (TODO 133)', () {
    final c = parseCase(_expert077);
    expect(c.liar, isTrue);
    final lie = solveLogic(c).lie;
    expect(lie, isNotNull);
    final s = CaseSession(c);
    var hints = 0;
    while (!s.complete) {
      final h = s.hint()!;
      hints++;
      expect(h.wrong, isFalse);
      expect(h.lie, lie, reason: 'hint $hints');
      expect(h.steps, isNotEmpty, reason: 'hint $hints');
      final walk = hintWalk(c, s.pos, h, mode: Mode.christmas);
      expect(walk.fallback, isFalse, reason: 'hint $hints');
      expect(walk.cell, c.solution![h.person]);
      expect(s.place(h.person, h.cell), isTrue);
    }
    expect(hints, c.people.length);
    expect(s.solved, isTrue);
  });

  test('GEN-026 GEN-011 with everybody placed right the liar split tries '
      'only the lie when their squares break it, never a statement they '
      'make true, and every statement from the empty board', () {
    final cases = _liarCases();
    expect(cases, isNotEmpty);
    var alone = 0;
    for (final c in cases) {
      final lie = solveLogic(c).lie!;
      expect(liarCandidates(c, const <int, int>{}), c.statements);
      final all = <int, int>{
        for (var p = 0; p < c.people.length; p++) p: c.solution![p],
      };
      final tried = liarCandidates(c, all);
      expect(tried, contains(lie), reason: c.id);
      for (final i in tried) {
        // Never a statement the squares make true.
        expect(brokenBy(c, negate(c.clues[i]), all), isFalse, reason: c.id);
      }
      if (brokenBy(c, c.clues[lie], all)) {
        expect(tried, <int>[lie], reason: c.id);
        alone++;
      }
      // The answer is the same from the full board.
      final r = solveLogic(c, fixed: all);
      expect(r.solved, isTrue, reason: c.id);
      expect(r.lie, lie, reason: c.id);
    }
    // Most lies are about a square: the people placed show them.
    expect(alone, greaterThan(cases.length ~/ 2), reason: '$alone');
  });

  test('GEN-026 a statement the people placed break is the lie: the split '
      'tries it alone, on a board with only its speaker placed', () {
    var seen = 0;
    for (final c in _liarCases()) {
      final lie = solveLogic(c).lie!;
      final who = c.clues[lie].subject!;
      final fixed = <int, int>{who: c.solution![who]};
      if (!brokenBy(c, c.clues[lie], fixed)) continue;
      seen++;
      expect(liarCandidates(c, fixed), <int>[lie], reason: c.id);
      final r = solveLogic(c, fixed: fixed);
      expect(r.solved, isTrue, reason: c.id);
      expect(r.lie, lie, reason: c.id);
      expect(r.pos, c.solution, reason: c.id);
      // One split step: the one statement tried.
      expect(
        r.steps.where((LogicStep s) => s.technique == Technique.liarSplit),
        hasLength(1),
        reason: c.id,
      );
    }
    expect(seen, greaterThan(0));
  });

  test(
    'GEN-026 brokenBy reads a piece about the people placed alone: a '
    'square, a pair, a count; a piece about somebody open proves nothing',
    () {
      final c = parseCase(_expert077);
      final answer = c.solution!;
      // "Frosty is in column 5": true on his square, broken one column off.
      const frosty = 0;
      final col5 = c.clues[1];
      expect(brokenBy(c, col5, <int, int>{frosty: answer[frosty]}), isFalse);
      final off = c.cells.indexWhere(
        (Cell x) => c.canOccupy(x.index) && x.col == 0,
      );
      expect(brokenBy(c, col5, <int, int>{frosty: off}), isTrue);
      // "Frosty is diagonal to Pebble": a pair, open while Pebble is.
      final diag = c.clues[0];
      expect(brokenBy(c, diag, <int, int>{frosty: off}), isFalse);
      expect(
        brokenBy(c, diag, <int, int>{frosty: answer[frosty], 4: answer[4]}),
        isFalse,
      );
      // "Nobody is on a corner bench": a count over everybody, decided only
      // with everybody placed.
      final count = c.clues.last;
      final all = <int, int>{
        for (var p = 0; p < c.people.length; p++) p: answer[p],
      };
      expect(brokenBy(c, count, all), isFalse);
      final bench = c.cells.indexWhere(
        (Cell x) => c.canOccupy(x.index) && x.kind == 0,
      );
      expect(bench, greaterThanOrEqualTo(0));
      expect(brokenBy(c, count, <int, int>{...all, 1: bench}), isTrue);
      // With Blitzen open the count is not decided.
      final open = <int, int>{...all, 1: bench}..remove(1);
      expect(brokenBy(c, count, open), isFalse);
    },
  );
}
