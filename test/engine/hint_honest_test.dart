// GEN-052 (owner, 2026-12-02, on the campaign sweep): a hint walk uses
// nothing it has not shown. Every step is re-derived from the board and
// what the walk showed before it (test/support/walk_honesty.dart), apart
// from the code that builds the walk. The normal suite walks a sample:
// every case and lesson from one board drawn along its solver's order, and
// a wrong placement in one case of three. RUBY_HONEST_ALL=1 walks every
// board along the solver's order of every case (minutes); the campaign
// sweep (test/explore/campaign, RUBY_CAMPAIGN) remains the full sweep.
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';

import '../support/walk_honesty.dart';

List<(CaseDef, Mode)> _all() => <(CaseDef, Mode)>[
  for (final l in lessons) (parseCase(l.text), Mode.detective),
  for (final pack in casePacks.values)
    for (final t in pack) (parseCase(t), Mode.detective),
  for (final t in christmasPackCases) (parseCase(t), Mode.christmas),
];

/// The people in the order the solver places them.
List<int> _order(CaseDef c) => <int>[
  for (final s in solveLogic(c).steps)
    if (s.technique == Technique.single) s.person!,
];

void main() {
  final everything = Platform.environment['RUBY_HONEST_ALL'] == '1';

  test('GEN-052 a hint walk uses nothing it has not shown, over every case '
      '(${everything ? 'every board' : 'a sample'})', () {
    final rnd = Random(20261202);
    final leaps = <String>[];
    var walks = 0;
    var longest = 0;
    final cases = _all();
    for (var ci = 0; ci < cases.length; ci++) {
      final (c, mode) = cases[ci];
      final answer = c.solution!;
      final order = _order(c);
      final firsts = everything
          ? <int>[for (var k = 0; k < order.length; k++) k]
          : <int>[rnd.nextInt(order.length)];
      for (final k in firsts) {
        final s = CaseSession(c);
        for (final p in order.take(k)) {
          s.place(p, answer[p]);
        }
        final h = s.hint();
        if (h == null) continue;
        final walk = hintWalk(c, s.pos, h, mode: mode);
        walks++;
        longest = max(longest, walk.steps.length);
        leaps.addAll(walkLeaps(c, s.pos, h, walk, mode));
      }
      // A wrong placement whose square fits the person's statements.
      if (!everything && ci % 3 != 0) continue;
      final s = CaseSession(c);
      final p = order[rnd.nextInt(order.length)];
      for (final q in order) {
        if (q != p && rnd.nextBool()) s.place(q, answer[q]);
      }
      final spots = <int>[
        for (var x = 0; x < c.cells.length; x++)
          if (c.canOccupy(x) && !s.pos.contains(x) && x != answer[p]) x,
      ];
      if (spots.isEmpty) continue;
      s.place(p, spots[rnd.nextInt(spots.length)]);
      final h = s.hint()!;
      final walk = hintWalk(c, s.pos, h, mode: mode);
      walks++;
      leaps.addAll(walkLeaps(c, s.pos, h, walk, mode));
    }
    expect(walks, greaterThan(1000));
    expect(leaps, isEmpty, reason: leaps.take(20).join('\n'));
  }, timeout: const Timeout(Duration(minutes: 60)));

  test('GEN-052 the three kinds the sweep found, chosen by what the walk '
      'does (not by case id, so a remade pack keeps them): a statement about '
      "company resting on another person's squares, a line only one person "
      'can still be in, a count', () {
    // In the sweep of 2026-12-02 these were normal-082 (Eva's "alone"
    // resting on her untold "beside a potted plant"), normal-046 ("Column
    // 3 must hold someone, and only Eli can still be there") and hard-006
    // (the wallet's rule). Here the first board along the solver's order,
    // in pack order, whose walk has a step of each kind and rests on
    // somebody else.
    bool company(CaseDef c, WalkStep s) {
      final i = s.clue;
      if (s.technique != Technique.pair || i == null || i < 0) return false;
      final clue = c.clues[i];
      return (clue is Alone || clue is AloneWith) && s.others.isNotEmpty;
    }

    final kinds = <String, bool Function(CaseDef, WalkStep)>{
      'company': company,
      'line': (CaseDef c, WalkStep s) =>
          s.technique == Technique.lastInLine && s.others.length > 1,
      'count': (CaseDef c, WalkStep s) =>
          s.technique == Technique.counting && s.others.isNotEmpty,
    };
    final found = <String, String>{};
    for (final (c, mode) in _all()) {
      if (found.length == kinds.length) break;
      final order = _order(c);
      for (var k = 0; k < order.length && found.length < kinds.length; k++) {
        final s = CaseSession(c);
        for (final p in order.take(k)) {
          s.place(p, c.solution![p]);
        }
        final h = s.hint();
        if (h == null) continue;
        final walk = hintWalk(c, s.pos, h, mode: mode);
        for (final MapEntry(:key, :value) in kinds.entries) {
          if (found.containsKey(key)) continue;
          if (!walk.steps.any((WalkStep w) => value(c, w))) continue;
          expect(
            walkLeaps(c, s.pos, h, walk, mode),
            isEmpty,
            reason: '$key: ${c.id} with $k placed',
          );
          found[key] = '${c.id} with $k placed';
        }
      }
    }
    expect(found.keys.toSet(), kinds.keys.toSet(), reason: '$found');
  });
}
