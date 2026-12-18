// The hint's names and pictures of why, and the squares on request (owner,
// 2026-12-11, batch 9: item 25 ruled "all as proposed" on
// docs/features/Hints.md, "Proposed (2026-12-10, night)"):
//
// 1. every step of the solver carries the glossary's id of its technique,
//    the person's own statements none;
// 2. a counting step about one area carries the count its tab shows, a
//    group step its people, a dead end that leaves somebody with no
//    square that somebody's squares in the order the solver took them;
// 3. a person's open squares, read from the board: the squares their
//    own statements, the rules and the people placed right leave.
//
// Walked over packs of every story from the empty board to the solved one.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

/// The cases walked: the packs where counting, groups and dead ends are
/// told, and a Christmas pack, a few dozen of each.
List<CaseDef> _cases() => <CaseDef>[
  for (final tier in <String>['hard', 'expert', 'huge'])
    for (final text in casePacks[tier]!.take(40)) parseCase(text),
  for (final text in christmasPackCases.skip(800).take(40)) parseCase(text),
];

/// Every walk of [c] from the empty board, each hinted person placed on
/// their square in turn.
Iterable<(List<int>, HintWalk)> _walks(CaseDef c) sync* {
  final session = CaseSession(c);
  for (var guard = 0; guard < c.people.length + 1; guard++) {
    final h = session.hint();
    if (h == null) return;
    final pos = session.pos;
    yield (pos, hintWalk(c, pos, h, mode: Mode.detective));
    session.place(h.person, h.cell);
  }
}

/// Whether [shown] lies all in [area].
bool _certainIn(CaseDef c, Set<int> shown, int area) =>
    shown.isNotEmpty && shown.every((int x) => c.cells[x].area == area);

void main() {
  late final all = <(CaseDef, List<int>, HintWalk)>[
    for (final c in _cases())
      for (final (pos, w) in _walks(c)) (c, pos, w),
  ];

  test('GEN-052 every step of the solver names its technique by its glossary '
      "card, and no step of the person's own statements does", () {
    var named = 0;
    final ids = <String>{for (final t in glossary) t.id};
    for (final (c, _, w) in all) {
      for (final s in w.steps) {
        final term = s.term;
        if (s.cause == WalkCause.ownStatement || s.cause == WalkCause.taken) {
          expect(term, isNull, reason: '${c.id}: ${s.text}');
          continue;
        }
        if (s.cause != WalkCause.solver) continue;
        final i = s.clue;
        final own =
            s.technique == Technique.clue &&
            i != null &&
            i >= 0 &&
            c.clues[i].subject == w.person;
        if (own) {
          expect(term, isNull, reason: '${c.id}: ${s.text}');
        } else {
          expect(term, techniqueTerm(s.technique!), reason: s.text);
          expect(ids, contains(term));
          named++;
        }
      }
    }
    expect(named, greaterThan(200));
  });

  test('GEN-052 a counting step about one area shows how many are there for '
      'certain of the number its statement or rule names', () {
    var counted = 0;
    var full = 0;
    for (final (c, _, w) in all) {
      for (final s in w.steps) {
        final n = s.count;
        if (n == null) continue;
        counted++;
        expect(s.technique, Technique.counting, reason: s.text);
        expect(s.areas, <int>{n.area}, reason: s.text);
        final i = s.clue!;
        final want = i == silentRule
            ? 1
            : switch (c.clues[i]) {
                Others(:final count) => count,
                AloneWith(:final others) => others.length,
                Count(:final count) => count,
                _ => -1,
              };
        expect(n.need, want, reason: '${c.id}: ${s.text}');
        // Counted from the marks the step starts from: the person's own,
        // and the others as the step shows them (placed people stand on
        // one square).
        expect(n.have, inInclusiveRange(0, c.people.length), reason: s.text);
        if (n.have >= n.need) full++;
        // The hinted person counts only when the marks the step starts
        // from leave them nowhere else.
        final mine = _certainIn(c, s.before, n.area);
        final counts = switch (i) {
          silentRule => w.person != c.silent,
          _ => switch (c.clues[i]) {
            Others(:final subject, :final who) =>
              subject != w.person && who.matches(c.people[w.person]),
            AloneWith(:final subject) => subject != w.person,
            _ => true,
          },
        };
        if (counts && mine) expect(n.have, greaterThan(0), reason: s.text);
      }
    }
    expect(counted, greaterThan(5));
    // The count is a reason: most of the time the area is full.
    expect(full, greaterThan(0));
  });

  test('GEN-052 a counting step about a count of none shows no count on '
      'its tab ("0 of 0" told nothing, the gameplay audit of 2026-12-12, '
      'A-15, Cats Very hard 2)', () {
    // Until 2026-12-18 cat-huge-002 had such a step; the packs made again
    // that day moved it, so the first Cats case that has one is taken.
    var none = 0;
    for (final text in catPackCases) {
      if (none > 0) break;
      final c = parseCase(text);
      for (final (_, w) in _walks(c)) {
        for (final s in w.steps) {
          final i = s.clue;
          if (s.technique != Technique.counting || i == null || i < 0) continue;
          if (s.areas.length != 1) continue;
          final zero = switch (c.clues[i]) {
            Others(:final count) => count == 0,
            AloneWith(:final others) => others.isEmpty,
            Count(:final count) => count == 0,
            _ => false,
          };
          if (!zero) continue;
          none++;
          expect(s.count, isNull, reason: s.text);
        }
      }
    }
    expect(none, greaterThan(0));
    for (final (_, _, w) in all) {
      for (final s in w.steps) {
        if (s.count != null) expect(s.count!.need, greaterThan(0));
      }
    }
  });

  test('GEN-052 a group step carries its people, the person first when in '
      'it; no other step carries any', () {
    var groups = 0;
    for (final (c, _, w) in all) {
      for (final s in w.steps) {
        if (s.technique != Technique.subset) {
          expect(s.group, isEmpty, reason: s.text);
          continue;
        }
        groups++;
        expect(s.group.length, inInclusiveRange(2, 3), reason: s.text);
        expect(s.group.toSet(), hasLength(s.group.length));
        if (s.group.contains(w.person)) expect(s.group.first, w.person);
        // Each of them is named by the sentence.
        for (final q in s.group) {
          if (q == c.silent) continue;
          expect(s.text, contains(c.people[q].name), reason: s.text);
        }
      }
    }
    expect(groups, greaterThan(0));
  });

  test('GEN-052 a dead end that leaves somebody with no square draws their '
      'squares, six at most, and says "..." beyond', () {
    var chains = 0;
    for (final (c, _, w) in all) {
      for (final s in w.steps) {
        if (s.chainOf == null) {
          expect(s.chain, isEmpty);
          expect(s.chainCut, isFalse);
          continue;
        }
        chains++;
        expect(s.technique, Technique.whatIf, reason: s.text);
        expect(s.chain, isNotEmpty);
        expect(s.chain.length, lessThanOrEqualTo(chainAtMost));
        expect(s.chain.toSet(), hasLength(s.chain.length));
        // The one left with no square is named by the sentence.
        final q = s.chainOf!;
        if (q != c.silent) {
          expect(s.text, contains(c.people[q].name), reason: s.text);
        }
      }
    }
    expect(chains, greaterThan(0));
  });

  test('GEN-052 deadEnd lists every square the one left with none lost, '
      'each once, in the order of the steps that took them', () {
    var seen = 0;
    for (final c in _cases().take(60)) {
      final cand = <Set<int>>[
        for (var p = 0; p < c.people.length; p++)
          <int>{
            for (var x = 0; x < c.cells.length; x++)
              if (c.canOccupy(x)) x,
          },
      ];
      final answer = c.solution!;
      // Suppose each person on a wrong square of their row: many run
      // into somebody with no square.
      for (var p = 0; p < c.people.length && seen < 200; p++) {
        for (final x in cand[p].take(6)) {
          if (x == answer[p]) continue;
          final dead = deadEnd(c, c.clues, cand, p, x);
          if (dead == null || dead.kind != DeadEndKind.noSquare) continue;
          final q = dead.person!;
          if (q == p) {
            expect(dead.chain, isEmpty);
            continue;
          }
          seen++;
          expect(dead.chain.toSet(), cand[q], reason: '${c.id} $p@$x');
          expect(dead.chain, hasLength(cand[q].length));
        }
      }
    }
    expect(seen, greaterThan(20));
  });

  test("GEN-052 a person's open squares are those their own statements, "
      'the rules and the people placed right leave, and always hold their '
      'square', () {
    var checked = 0;
    for (final c in _cases()) {
      final answer = c.solution!;
      final session = CaseSession(c);
      final atoms = Atoms(c, c.clues).unary;
      for (var step = 0; step <= c.people.length; step += 2) {
        for (var p = 0; p < c.people.length; p++) {
          final open = session.openSquaresOf(p);
          expect(open, contains(answer[p]), reason: '${c.id} ${c.people[p]}');
          for (var x = 0; x < c.cells.length; x++) {
            final placedClash = <int>[
              for (var q = 0; q < c.people.length; q++)
                if (q != p && session.pos[q] >= 0) session.pos[q],
            ].any((int y) => c.clash(y, x));
            final own = atoms.every(
              (UnaryAtom u) =>
                  u.person != p || (c.liar && u.clue >= 0) || u.test.test(c, x),
            );
            expect(
              open.contains(x),
              c.canOccupy(x) && !placedClash && own,
              reason: '${c.id} ${c.people[p].name} ${c.cellLabel(x)}',
            );
          }
          checked++;
        }
        // Two more people on their squares.
        for (var k = 0, q = 0; k < 2 && q < c.people.length; q++) {
          if (session.pos[q] < 0) {
            session.place(q, answer[q]);
            k++;
          }
        }
      }
    }
    expect(checked, greaterThan(500));
  });

  test('GEN-052 a wrong piece does not narrow anyone: only the people placed '
      'right count', () {
    final c = parseCase(casePacks['hard']!.first);
    final answer = c.solution!;
    final session = CaseSession(c);
    final before = session.openSquaresOf(1);
    // Person 0 on a square that is not theirs, out of row and column of
    // person 1's answer.
    final wrong = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.canOccupy(x) && x != answer[0] && !c.clash(x, answer[1])) x,
    ].first;
    session.place(0, wrong);
    expect(session.openSquaresOf(1), before);
    // On their own square they do.
    session.remove(0);
    session.place(0, answer[0]);
    expect(
      session.openSquaresOf(1),
      before.where((int x) => !c.clash(answer[0], x)).toSet(),
    );
  });
}
