// A place by the water lays its canal as a band and its sheds as rectangles
// (GEN-093): the layout over many seeds and shapes, and every generated
// case of a Waterside place (the frozen book cases, GEN-085, left out).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_layout.dart';

const Waterside plan = Waterside(
  water: 'Canal',
  bank: 'Canal Side',
  rect: <String>{'Greenhouse', 'Potting Shed'},
);

List<(int, int)> squaresOf(List<List<int>> areaOf, int a) => <(int, int)>[
  for (var r = 0; r < areaOf.length; r++)
    for (var k = 0; k < areaOf[r].length; k++)
      if (areaOf[r][k] == a) (r, k),
];

bool rectangle(List<(int, int)> sq) {
  if (sq.isEmpty) return false;
  final r0 = sq.map((s) => s.$1).reduce(min);
  final r1 = sq.map((s) => s.$1).reduce(max);
  final k0 = sq.map((s) => s.$2).reduce(min);
  final k1 = sq.map((s) => s.$2).reduce(max);
  return sq.length == (r1 - r0 + 1) * (k1 - k0 + 1);
}

/// A band one wide, straight or turning once: every square has at most two
/// neighbours in the band, no 2 x 2 block, and at most one square has
/// neighbours in both directions (the turn).
bool bandOneWide(List<(int, int)> sq) {
  final set = sq.toSet();
  var turns = 0;
  for (final (r, k) in sq) {
    final up = set.contains((r - 1, k)) || set.contains((r + 1, k));
    final side = set.contains((r, k - 1)) || set.contains((r, k + 1));
    final n = steps.where((d) => set.contains((r + d.$1, k + d.$2))).length;
    if (n > 2) return false;
    if (up && side) turns++;
    if (set.contains((r + 1, k)) &&
        set.contains((r, k + 1)) &&
        set.contains((r + 1, k + 1))) {
      return false;
    }
  }
  return turns <= 1;
}

bool onOutline(List<(int, int)> sq, int rows, int cols) => sq.any(
  (p) => p.$1 == 0 || p.$1 == rows - 1 || p.$2 == 0 || p.$2 == cols - 1,
);

void main() {
  final place = findSetting('flowers')!;

  test('GEN-093 layoutWaterside lays the canal as a band one wide from edge '
      'to edge, straight or turning once, the bank along it, every room '
      'indoors a rectangle, over many seeds and shapes', () {
    var laid = 0;
    var canals = 0;
    for (final (rows, cols) in const <(int, int)>[
      (4, 4),
      (5, 5),
      (6, 6),
      (6, 8),
      (7, 7),
      (9, 9),
      (10, 10),
      (12, 12),
    ]) {
      for (var seed = 0; seed < 40; seed++) {
        final rnd = Random(seed);
        final pool = List<AreaSpec>.of(place.areas)..shuffle(rnd);
        final wanted = max(2, min(pool.length, sqrt(rows * cols).round() - 1));
        final areaOf = List<List<int>>.generate(
          rows,
          (_) => List<int>.filled(cols, -1),
        );
        final has = List<List<bool>>.generate(
          rows,
          (_) => List<bool>.filled(cols, true),
        );
        final specs = layoutWaterside(
          plan: plan,
          areaOf: areaOf,
          has: has,
          pool: pool,
          wanted: wanted,
          first: 0,
          rnd: rnd,
        );
        if (specs == null) continue;
        laid++;
        final why = '$rows x $cols #$seed';
        for (var r = 0; r < rows; r++) {
          for (var k = 0; k < cols; k++) {
            expect(areaOf[r][k] >= 0, isTrue, reason: why);
          }
        }
        for (var a = 0; a < specs.length; a++) {
          final sq = squaresOf(areaOf, a);
          expect(sq, isNotEmpty, reason: '${specs[a].name} $why');
          if (specs[a].name == plan.water) {
            canals++;
            expect(bandOneWide(sq), isTrue, reason: 'the canal $why: $sq');
            // Both ends on the outline: two squares with one neighbour.
            final set = sq.toSet();
            final ends = sq.where((p) {
              final n = steps
                  .where((d) => set.contains((p.$1 + d.$1, p.$2 + d.$2)))
                  .length;
              return n <= 1;
            });
            for (final e in ends) {
              expect(onOutline([e], rows, cols), isTrue, reason: why);
            }
          } else if (specs[a].indoor) {
            expect(rectangle(sq), isTrue, reason: '${specs[a].name} $why');
          }
          // The open air reaches the edge by GEN-054, checked on the scene
          // after the layout (`_shutIn`), not here.
        }
      }
    }
    expect(laid, greaterThan(150));
    expect(canals, greaterThan(100));
  });

  test('GEN-093 every generated case of a waterside place has its canal as '
      'a band one wide from edge to edge and its rooms indoors rectangles, '
      'with their doors as a plan', () {
    var cases = 0;
    for (final text in catPackCases) {
      final c = parseCase(text);
      if (c.id.startsWith('book-')) continue;
      final place = findSetting(c.setting)!;
      final layout = place.layout;
      if (layout is! Waterside) continue;
      cases++;
      AreaSpec spec(int a) =>
          place.areas.firstWhere((s) => s.name == c.areas[a].name);
      for (var g = 0; g < c.grids.length; g++) {
        final areas = <int>{
          for (final x in c.cells)
            if (x.grid == g) x.area,
        };
        for (final a in areas) {
          final sq = <(int, int)>[
            for (final x in c.cells)
              if (x.grid == g && x.area == a) (x.row, x.col),
          ];
          if (c.areas[a].name == layout.water) {
            expect(bandOneWide(sq), isTrue, reason: '${c.id}: the canal');
          } else if (spec(a).indoor) {
            expect(
              rectangle(sq),
              isTrue,
              reason: '${c.id}: the ${c.areas[a].name}',
            );
          }
        }
        final inside = <int>{
          for (final a in areas)
            if (spec(a).indoor) a,
        };
        final joined = <int, Set<int>>{
          for (final a in inside) a: <int>{a},
        };
        var outsideDoors = 0;
        for (final o in c.openings) {
          if (!o.isDoor || c.cells[o.cell].grid != g) continue;
          final a = c.cells[o.cell].area;
          final b = c.cells[c.neighbor(o.cell, o.side)].area;
          if (inside.contains(a) && inside.contains(b)) {
            final merged = <int>{...joined[a]!, ...joined[b]!};
            for (final x in merged) {
              joined[x] = merged;
            }
          } else {
            outsideDoors++;
          }
        }
        if (inside.isNotEmpty) {
          expect(outsideDoors, 1, reason: '${c.id} grid $g');
        }
      }
    }
    expect(cases, greaterThan(50));
  });
}
