// The generator's four findings of the hint sweep of 2026-12-02 (TODO 186),
// asked a second way on the night of 2026-12-10: the square given away with
// the case's rules counted (GEN-062, GEN-071), the same fact told from both
// sides (GEN-063), and the statements kept only because every suspect
// speaks (GEN-019's exception, GEN-020). The first three findings themselves
// (extras that add nothing, two people with one statement, an extra that
// alone gives the square away) are GEN-062 and GEN-063 since that day and
// are held by `checkShipped` (test/gen/extras_test.dart, test/data/).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart' show dropUselessExtras;

/// Every case of every pack of every mode.
List<String> everyCase() => <String>[
  for (final p in casePacks.values) ...p,
  ...catPackCases,
  ...christmasPackCases,
];

/// A small Detective case on the Farm: Anna in row 1 (four squares), Ben in
/// row 2, Cora in the Barn, Vera with her. Not one puzzle: for the checks
/// of single statements only.
String farm({String extras = ''}) =>
    'case easy-001\ntitle The Missing Ruby in the Field\nsetting farm\n'
    'area A Field\narea B Barn\n'
    'kind f block fence\n'
    'grid Farm 4 4\n'
    'A.. A.. A.. B..\nA.. A.. Af. B..\nA.. A.. B.. B..\nA.. A.. B.. B..\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent V Vera f\n'
    'clue A is row 1\nclue B is row 2\nclue C is in B\n'
    '$extras'
    'solution A=1:1:2 B=1:2:1 C=1:3:4 V=1:4:3\n';

void main() {
  group('GEN-062 the lightbulbs together never name the square', () {
    test('GEN-062 an extra that, with the card, leaves one square is named; '
        'one that leaves more is not; a card that names the square by '
        "itself is not the extras' doing", () {
      expect(extrasNameSquare(parseCase(farm())), isNull);
      expect(
        extrasNameSquare(parseCase(farm(extras: 'extra A is in A\n'))),
        isNull,
      );
      expect(
        extrasNameSquare(parseCase(farm(extras: 'extra A is col 2\n'))),
        contains('Anna'),
      );
      // Extras that only together leave one square (row 1 has four).
      expect(
        extrasNameSquare(
          parseCase(
            farm(extras: 'extra A is not col 1\nextra A is not col 3\n'),
          ),
        ),
        isNull,
      );
      expect(
        extrasNameSquare(
          parseCase(
            farm(
              extras:
                  'extra A is not col 1\nextra A is not col 3\n'
                  'extra A is not col 4\n',
            ),
          ),
        ),
        contains('Anna'),
      );
      // The card alone leaves one square: not judged.
      final named = farm(
        extras: 'extra B is in A\n',
      ).replaceFirst('clue A is row 1\n', 'clue A is row 1\nclue A is col 2\n');
      expect(extrasNameSquare(parseCase(named)), isNull);
    });

    test('GEN-062 the generator lets the last extra of a speaker go when '
        "their extras, with the card and the case's rules, leave one "
        'square; the others stay as drawn', () {
      final c = parseCase(farm());
      final cols = <Clue>[
        for (final k in <int>[0, 2, 3]) Is(0, Not(InCol(k))),
      ];
      final kept = dropUselessExtras(c, cols);
      expect(kept, hasLength(2));
      expect(kept[0], same(cols[0]));
      expect(kept[1], same(cols[1]));
      // Two of them leave Anna two squares of row 1: nothing goes.
      expect(dropUselessExtras(c, cols.take(2).toList()), hasLength(2));
    });

    test("GEN-062 GEN-071 over every shipped case, no suspect's extras with "
        "the card and the case's rules leave one square (153 on 2026-12-10, "
        'all Christmas; enforced since 2026-12-11)', () {
      final named = <String>[];
      var frozen = 0;
      for (final text in everyCase()) {
        final c = parseCase(text);
        // The frozen book cases keep their printed text (GEN-085) until
        // the next freeze; they are counted below, not held.
        if (c.id.startsWith('book-')) {
          if (extrasNameSquare(c) != null) frozen++;
          continue;
        }
        final fault = extrasNameSquare(c);
        if (fault == null) continue;
        named.add('${c.id}: $fault');
        // Without a rule that keeps somebody out, GEN-062's own check
        // (each extra against the card and the extras before it) already
        // leaves two squares: only a barred room can take the second.
        expect(c.barred, isNotEmpty, reason: named.last);
        expect(titleModeOf(c.id), Mode.christmas, reason: named.last);
      }
      expect(named, isEmpty, reason: named.take(5).join('\n'));
      // ignore: avoid_print
      print('frozen book cases whose extras name the square: $frozen');
    });
  });

  group('GEN-063 the same fact told from both sides', () {
    const a = 0;
    const b = 1;
    test('GEN-063 pairKey turns a statement about two people round to the '
        'lower-numbered speaker, signs and offsets with it', () {
      expect(
        pairKey(const Rel(a, b, RelKind.sameArea)),
        pairKey(const Rel(b, a, RelKind.sameArea)),
      );
      expect(
        pairKey(const Rel(a, b, RelKind.direction, a: -1, b: 0)),
        pairKey(const Rel(b, a, RelKind.direction, a: 1, b: 0)),
      );
      expect(
        pairKey(const Rel(a, b, RelKind.direction, a: -1, b: 0)),
        isNot(pairKey(const Rel(b, a, RelKind.direction, a: -1, b: 0))),
      );
      expect(
        pairKey(const Rel(a, b, RelKind.offset, a: 2)),
        pairKey(const Rel(b, a, RelKind.offset, a: -2)),
      );
      expect(
        pairKey(const Rel(a, b, RelKind.offset, b: 1)),
        isNot(pairKey(const Rel(b, a, RelKind.offset, a: -1))),
      );
      expect(
        pairKey(const Rel(a, b, RelKind.distance, a: 3)),
        pairKey(const Rel(b, a, RelKind.distance, a: 3)),
      );
      expect(
        pairKey(const AloneWith(a, <int>[b])),
        pairKey(const AloneWith(b, <int>[a])),
      );
      expect(pairKey(const AloneWith(a, <int>[b, 2])), isNull);
      expect(pairKey(const Is(a, InRow(0))), isNull);
      expect(pairKey(const Alone(a)), isNull);
    });

    test('GEN-063 mirroredStatement names the second telling, and never one '
        "speaker's own two statements", () {
      const with1 = Rel(a, b, RelKind.sameArea);
      const with2 = Rel(b, a, RelKind.sameArea);
      expect(mirroredStatement(const <Clue>[with1, with2]), same(with2));
      expect(mirroredStatement(const <Clue>[with1]), isNull);
      expect(
        mirroredStatement(const <Clue>[
          Rel(a, b, RelKind.direction, a: -1, b: 0),
          Rel(b, a, RelKind.direction, a: -1, b: 0),
        ]),
        isNull,
      );
      expect(
        mirroredStatement(const <Clue>[
          Rel(a, b, RelKind.direction, a: -1, b: 0),
          Rel(b, a, RelKind.direction, a: 1, b: 0),
        ]),
        isNotNull,
      );
      // One speaker saying it twice is GEN-019's, not this.
      expect(mirroredStatement(const <Clue>[with1, with1]), isNull);
    });

    test('GEN-063 over every shipped case, the card and the extras never '
        'tell one fact from both sides', () {
      final mirrored = <String>[];
      for (final text in everyCase()) {
        final c = parseCase(text);
        final twice = mirroredStatement(<Clue>[...c.clues, ...c.extras]);
        if (twice != null) {
          mirrored.add('${c.id}: ${clueNotation(c, twice)}');
        }
      }
      // ignore: avoid_print
      print('facts told from both sides: ${mirrored.length}');
      expect(mirrored, isEmpty, reason: mirrored.take(5).join('\n'));
    });
  });

  group('GEN-019 GEN-020 the statements kept so that every suspect speaks', () {
    test("GEN-019 spareOnlyStatements names only a speaker's only "
        'statement, and only one the case does without', () {
      // The first cases of the easiest pack: small enough to solve fast.
      for (final text in casePacks['tutorial']!.take(20)) {
        final c = parseCase(text);
        final spare = spareOnlyStatements(c);
        for (var i = 0; i < c.clues.length; i++) {
          final s = c.clues[i].subject;
          final only =
              s != null &&
              c.clues.where((Clue x) => x.subject == s).length == 1;
          if (!only) {
            expect(spare, isNot(contains(i)), reason: c.id);
            continue;
          }
          final without = List<Clue>.of(c.clues)..removeAt(i);
          final rest = solveExact(
            c.copyWith(clues: without, extras: const <Clue>[]),
          );
          final stillOne =
              rest.length == 1 &&
              rest.single.join(',') == c.solution!.join(',');
          expect(spare.contains(i), stillOne, reason: '${c.id} clue ${i + 1}');
        }
      }
      // No certified solution: nothing to judge.
      final none = parseCase(farm().replaceFirst(RegExp(r'solution .*\n'), ''));
      expect(none.solution, isNull);
      expect(spareOnlyStatements(none), isEmpty);
      // A solve cut short counts the statement as needed: on the first
      // case of the easiest pack that keeps a statement for its speaker
      // (the packs change; on 2026-12-11 the very first case kept none).
      final first = casePacks['tutorial']!
          .map(parseCase)
          .firstWhere((CaseDef c) => spareOnlyStatements(c).isNotEmpty);
      expect(spareOnlyStatements(first), isNotEmpty);
      final tiny = SearchBudget(1);
      expect(spareOnlyStatements(first, budget: tiny), isEmpty);
      expect(tiny.spent, isTrue);
    });

    test('GEN-019 GEN-020 over every shipped case, how many statements stay '
        'only because their speaker would otherwise say nothing (the sweep of '
        '2026-12-02 counted 54; the owner keeps them)', () {
      var spare = 0;
      var cases = 0;
      var unknown = 0;
      final examples = <String>[];
      for (final text in everyCase()) {
        final c = parseCase(text);
        final budget = SearchBudget(200000);
        final found = spareOnlyStatements(c, budget: budget);
        if (budget.spent) unknown++;
        if (found.isEmpty) continue;
        cases++;
        spare += found.length;
        if (examples.length < 5) {
          examples.add(
            '${c.id}: ${found.map((int i) => clueNotation(c, c.clues[i])).join('; ')}',
          );
        }
      }
      // ignore: avoid_print
      print(
        'statements kept for their speaker: $spare in $cases cases '
        '($unknown cases with a solve cut short)\n${examples.join('\n')}',
      );
      // Information, not a rule: every suspect speaks (GEN-020) and a
      // speaker's only statement always stays (GEN-019).
      expect(spare, greaterThanOrEqualTo(0));
    });
  });
}
