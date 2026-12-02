// The extras narrow their speaker's squares, never to one (GEN-062), and no
// two people make the same statement (GEN-063). Owner, 2026-12-02: "an extra
// must narrow its speaker's squares but never to one square; no two people
// make the same statement".
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_clues.dart';
import 'package:ruby/gen/gen_config.dart';

/// Every case of every pack of every mode.
List<String> everyCase() => <String>[
  for (final p in casePacks.values) ...p,
  ...catPackCases,
  ...christmasPackCases,
];

void main() {
  final c = parseCase(casePacks['easy']!.first);
  final pos = c.solution!;
  final at = c.cells[pos[0]];

  test("GEN-062 an extra that says nothing of its speaker's square, or "
      'nothing new, is refused', () {
    expect(
      extraFault(c, const Alone(0), const <Clue>[]),
      contains('adds nothing'),
    );
    final row = Is(0, InRow(at.row));
    expect(extraFault(c, row, <Clue>[row]), contains('adds nothing'));
    expect(extraFault(c, row, const <Clue>[]), isNull);
  });

  test('GEN-062 an extra that gives the square away, alone or with the '
      'card, is refused', () {
    final row = Is(0, InRow(at.row));
    final col = Is(0, InCol(at.col));
    expect(extraFault(c, col, <Clue>[row]), contains('gives the square away'));
    // Another person's card does not count for this speaker.
    expect(extraFault(c, col, <Clue>[Is(1, InRow(at.row))]), isNull);
  });

  test('GEN-062 squaresAllowed is every square a person can stand on where '
      'the statement lets the speaker stand', () {
    final all = squaresAllowed(c, const Alone(0), 0);
    expect(all, <int>{
      for (var x = 0; x < c.cells.length; x++)
        if (c.canOccupy(x)) x,
    });
    final row = squaresAllowed(c, Is(0, InRow(at.row)), 0);
    expect(row, contains(pos[0]));
    expect(row.every((int x) => c.cells[x].row == at.row), isTrue);
  });

  test('GEN-063 the same statement by two people is found, the speaker left '
      'out', () {
    const a = Is(0, OnKind(0));
    const b = Is(1, OnKind(0));
    expect(statementKey(c, a), statementKey(c, b));
    expect(sameStatement(c, const <Clue>[a, b]), same(b));
    expect(sameStatement(c, const <Clue>[a, Is(1, OnKind(1))]), isNull);
    expect(sameStatement(c, const <Clue>[a, a]), isNull);
    expect(
      statementKey(c, const Rel(0, 1, RelKind.sameArea)),
      isNot(statementKey(c, const Rel(1, 0, RelKind.sameArea))),
    );
  });

  test('GEN-062 GEN-063 every made case keeps both rules, its extras in '
      'order', () {
    for (final cfg in <GenConfig>[
      for (var n = 1; n <= 12; n++) catSlot(Tier.normal, n, reseed: 0),
      for (var n = 1; n <= 6; n++) campaignSlot(Tier.hard, n, reseed: 0),
    ]) {
      final made = generateCase(cfg).result!;
      final all = <Clue>[...made.clues, ...made.extras];
      expect(sameStatement(made, all), isNull, reason: cfg.id);
      for (var i = 0; i < made.extras.length; i++) {
        expect(
          extraFault(made, made.extras[i], <Clue>[
            ...made.clues,
            ...made.extras.take(i),
          ]),
          isNull,
          reason: cfg.id,
        );
      }
    }
  });

  test('GEN-062 GEN-063 every shipped case of every mode keeps both rules', () {
    var extras = 0;
    for (final text in everyCase()) {
      final s = parseCase(text);
      expect(
        sameStatement(s, <Clue>[...s.clues, ...s.extras]),
        isNull,
        reason: s.id,
      );
      for (var i = 0; i < s.extras.length; i++) {
        extras++;
        expect(
          extraFault(s, s.extras[i], <Clue>[...s.clues, ...s.extras.take(i)]),
          isNull,
          reason: s.id,
        );
      }
    }
    expect(extras, greaterThan(1000));
  });
}
