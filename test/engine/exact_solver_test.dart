// The exact solver with its shadow and tables (2026-12-03) against the plain
// search it replaced (solveExactPlain, kept in the engine): the same solutions in
// the same order, so a `limit` cuts at the same one. The generator draws its
// statements from the solutions found, so this is what keeps the packs the
// same for the same seeds (GEN-016, GEN-067).

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/lessons/lessons.dart';

String _show(List<List<int>> found) =>
    found.map((List<int> a) => a.join(',')).join(' | ');

void main() {
  final sample = <CaseDef>[
    for (final l in lessons) parseCase(l.text),
    for (final pack in <List<String>>[
      for (final t in Tier.values) casePacks[t.name]!,
      christmasPackCases,
      catPackCases,
    ])
      for (var i = 0; i < pack.length; i += 23) parseCase(pack[i]),
  ];

  test('GEN-067 GEN-010 the exact solver finds what the plain search finds, '
      'in the same order, with all the statements and with some left out', () {
    var compared = 0;
    for (final c in sample) {
      final cases = <(CaseDef, int)>[
        (c, 2),
        // Fewer statements: several answers, cut at the limit.
        if (c.clues.length > 2)
          (c.copyWith(clues: c.clues.sublist(2)), c.people.length > 9 ? 6 : 40),
        if (c.clues.length > 4 && c.people.length <= 8)
          (c.copyWith(clues: c.clues.sublist(0, c.clues.length ~/ 2)), 40),
      ];
      for (final (x, limit) in cases) {
        final plain = _show(solveExactPlain(x, limit: limit));
        expect(
          _show(solveExactTables(x, limit: limit)),
          plain,
          reason: '${c.id}, ${x.clues.length} statements, limit $limit',
        );
        expect(
          _show(solveExact(x, limit: limit)),
          plain,
          reason: '${c.id}, ${x.clues.length} statements, limit $limit',
        );
        compared++;
      }
    }
    expect(compared, greaterThan(150));
  });

  test('GEN-067 the solver asked twice about one scene with other statements '
      'answers each as if asked first', () {
    // The tables of a scene are kept between calls (by its squares); a
    // stale table would show here.
    final c = parseCase(casePacks['hard']![3]);
    final fresh = <String>[
      for (var i = 0; i < c.clues.length; i++)
        _show(
          solveExactPlain(
            c.copyWith(clues: <Clue>[...c.clues]..removeAt(i)),
            limit: 40,
          ),
        ),
    ];
    for (var round = 0; round < 2; round++) {
      for (var i = 0; i < c.clues.length; i++) {
        expect(
          _show(
            solveExactTables(
              c.copyWith(clues: <Clue>[...c.clues]..removeAt(i)),
              limit: 40,
            ),
          ),
          fresh[i],
          reason: 'without statement $i, round $round',
        );
      }
    }
  });

  test('GEN-067 a limit below one is refused', () {
    final c = parseCase(casePacks['tutorial']!.first);
    expect(() => solveExact(c, limit: 0), throwsArgumentError);
    expect(() => solveExactTables(c, limit: 0), throwsArgumentError);
    expect(() => solveExactPlain(c, limit: 0), throwsArgumentError);
  });

  test('GEN-067 a case with more areas than a 32-bit set holds is still '
      'solved exactly', () {
    // Thirty-one areas on six by six: one of six squares in the top left
    // corner, every other square an area of its own.
    const codes = 'ABCDEFGHIJKLMNOPQRSTUVWXYabcde';
    var next = 0;
    final rows = <String>[];
    final areas = <String>['area Z Den'];
    final code = <(int, int), String>{};
    for (var r = 0; r < 6; r++) {
      final row = <String>[];
      for (var k = 0; k < 6; k++) {
        final a = r < 2 && k < 3 ? 'Z' : codes[next++];
        if (a != 'Z') areas.add('area $a Room $a');
        code[(r, k)] = a;
        row.add('$a..');
      }
      rows.add(row.join(' '));
    }
    final text = <String>[
      'case many-areas',
      'title The Many Rooms',
      'setting home',
      ...areas,
      'grid Home 6 6',
      ...rows,
      'person A Anna f',
      'person B Ben m',
      'person C Cora f',
      'person D Dan m',
      'person E Eve f',
      'silent V Vera f',
      'clue A is in Z',
      for (final (p, i) in <(String, int)>[
        ('B', 2),
        ('C', 3),
        ('D', 4),
        ('E', 5),
      ])
        'clue $p is in ${code[(i, i)]}',
      'solution A=1:2:2 B=1:3:3 C=1:4:4 D=1:5:5 E=1:6:6 V=1:1:1',
    ].join('\n');
    final c = parseCase(text);
    expect(c.areas.length, 31);
    final found = solveExact(c, limit: 40);
    expect(found, hasLength(greaterThan(1)));
    for (final a in found) {
      expect(c.check(a), isNull);
    }
    expect(_show(found), _show(solveExactPlain(c, limit: 40)));
    expect(() => solveExactTables(c), throwsArgumentError);
  });

  test('GEN-067 "more in A than in B" and its opposite give the same answers '
      'both ways', () {
    // Never drawn together by the generator (a liar never lies about a
    // general clue), but the solver must still be right about them.
    for (final text in casePacks['expert']!.take(4)) {
      final c = parseCase(text);
      if (c.people.length < 8 || c.liar) continue;
      final rest = c.clues.sublist(c.clues.length ~/ 2);
      for (final extra in <Clue>[
        const Negated(More(0, 1)),
        const More(1, 0),
        Negated(More(2, c.areas.length - 1)),
      ]) {
        final x = c.copyWith(clues: <Clue>[...rest, extra]);
        expect(
          _show(solveExactTables(x, limit: 10)),
          _show(solveExactPlain(x, limit: 10)),
          reason: '${c.id} with ${extra.runtimeType}',
        );
      }
    }
  });
}
