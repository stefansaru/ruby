// Exploratory campaign of 2026-12-08, agent F: in a case with one false
// statement, is the lie given away at a glance? For every liar case of
// every pack: the false statement with the statements about everyone
// (always true) and the rules alone, and the false statement with the
// rules alone, each asked of the exact solver. Prints the counts and the
// cases. Only when RUBY_EXPLORE is set.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/packs.dart';

void main() {
  test('F liar check', () {
    if (Platform.environment['RUBY_EXPLORE'] == null) return;
    final out = StringBuffer();
    var liars = 0;
    var byGenerals = 0;
    var alone = 0;
    for (final mode in Mode.values) {
      for (final MapEntry(key: tier, value: pack) in packsFor(mode).entries) {
        for (final text in pack) {
          final c = parseCase(text);
          if (!c.liar) continue;
          liars++;
          final lie = c.clues.firstWhere((Clue x) => !x.holds(c, c.solution!));
          final generals = <Clue>[
            for (final x in c.clues)
              if (x.subject == null) x,
          ];
          bool none(List<Clue> clues) => solveExact(
            c.copyWith(clues: clues, liar: false, extras: <Clue>[]),
            limit: 1,
          ).isEmpty;
          if (none(<Clue>[lie])) {
            alone++;
            out.writeln(
              'ALONE ${mode.name} $tier ${c.id}: ${describeClue(c, lie, mode)}',
            );
          } else if (generals.isNotEmpty && none(<Clue>[lie, ...generals])) {
            byGenerals++;
            out.writeln(
              'GENERALS ${mode.name} $tier ${c.id}: '
              '${describeClue(c, lie, mode)} | '
              '${generals.map((g) => describeClue(c, g, mode)).join(' | ')}',
            );
          }
        }
      }
    }
    out.writeln(
      'liar cases $liars; lie impossible alone $alone; '
      'lie contradicted by the statements about everyone $byGenerals',
    );
    File('C:/Users/stefa/github/ruby/output/explore_campaign/F/scan/liar.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(out.toString());
  });
}
