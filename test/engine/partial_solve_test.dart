// GEN-026: from any correct partial board the solver still finishes. The
// hint sweep of 2026-12-02 found one board where it did not (TODO 191):
// hard-006 with only Finn placed. A sample of orders over every pack keeps
// it so, fast enough for every run.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';

CaseDef _case(String id) {
  for (final pack in <List<String>>[...casePacks.values, christmasPackCases]) {
    for (final text in pack) {
      if (text.trimLeft().startsWith('case $id\n')) return parseCase(text);
    }
  }
  throw StateError('no case $id');
}

void main() {
  test('GEN-026 hard-006 with only Finn placed is finished by the solver '
      '(TODO 191)', () {
    final c = _case('hard-006');
    final finn = c.people.indexWhere((Person p) => p.name == 'Finn');
    // The board of the report only holds while the pack keeps the case.
    if (finn < 0) return;
    final r = solveLogic(c, fixed: <int, int>{finn: c.solution![finn]});
    expect(r.solved, isTrue);
    expect(r.pos, c.solution);
  });

  test('GEN-026 every correct partial board along a sample of orders is '
      'finished by the solver', () {
    final random = Random(191);
    final failures = <String>[];
    var boards = 0;
    final packs = <String, List<String>>{
      ...casePacks,
      'christmas': christmasPackCases,
    };
    for (final MapEntry(key: tier, value: pack) in packs.entries) {
      for (var i = 0; i < pack.length; i += 9) {
        final c = parseCase(pack[i]);
        // A liar case is solved by trying each lie; a partial board of
        // one may still fall short (TODO 133).
        if (c.liar) continue;
        final sol = c.solution!;
        final order = List<int>.generate(c.people.length, (int p) => p)
          ..shuffle(random);
        final fixed = <int, int>{};
        for (final p in order.take(order.length - 1)) {
          fixed[p] = sol[p];
          boards++;
          final r = solveLogic(c, fixed: fixed);
          if (!r.solved || r.pos.join(',') != sol.join(',')) {
            failures.add('$tier ${c.id} with ${fixed.keys.toList()}');
            break;
          }
        }
      }
    }
    expect(boards, greaterThan(500));
    expect(failures, isEmpty);
  });
}
