// A train is a row of cars from the engine with the outdoors beside it
// (GEN-092): the layout over many seeds and shapes, and every generated
// case of a train place (the frozen book cases, GEN-085, left out).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_layout.dart';

const TrainLayout plan = TrainLayout();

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

void main() {
  for (final id in <String>['train', 'snowtrain']) {
    final place = findSetting(id)!;
    test('GEN-092 layoutTrain lays the $id as a band of rectangular cars '
        'across the longer side, the Engine at an end on the outline, with '
        'the outdoors in bands beside, over many seeds and shapes', () {
      var laid = 0;
      for (final (rows, cols) in const <(int, int)>[
        (4, 4),
        (5, 5),
        (6, 6),
        (6, 8),
        (8, 6),
        (7, 7),
        (9, 9),
        (10, 10),
        (12, 12),
      ]) {
        for (var seed = 0; seed < 30; seed++) {
          final rnd = Random(seed);
          final pool = List<AreaSpec>.of(place.areas)..shuffle(rnd);
          // The Engine first, as GEN-057 ranks a pinned area on its grid.
          pool.sort((a, b) => (a.grid ?? 1).compareTo(b.grid ?? 1));
          final areaOf = List<List<int>>.generate(
            rows,
            (_) => List<int>.filled(cols, -1),
          );
          final has = List<List<bool>>.generate(
            rows,
            (_) => List<bool>.filled(cols, true),
          );
          final specs = layoutTrain(
            plan: plan,
            areaOf: areaOf,
            has: has,
            pool: pool,
            first: 0,
            rnd: rnd,
          );
          if (specs == null) continue;
          laid++;
          final why = '$id $rows x $cols #$seed';
          for (var r = 0; r < rows; r++) {
            for (var k = 0; k < cols; k++) {
              expect(areaOf[r][k] >= 0, isTrue, reason: why);
            }
          }
          final alongRows = cols >= rows;
          final cars = <int>[
            for (var a = 0; a < specs.length; a++)
              if (specs[a].indoor) a,
          ];
          expect(cars.length, greaterThanOrEqualTo(2), reason: why);
          // Every car a rectangle; all cars of one depth, one band.
          final depths = <int>{};
          final starts = <int>{};
          for (final a in cars) {
            final sq = squaresOf(areaOf, a);
            expect(rectangle(sq), isTrue, reason: '${specs[a].name} $why');
            final across = sq.map((s) => alongRows ? s.$1 : s.$2);
            depths.add(across.reduce(max) - across.reduce(min) + 1);
            starts.add(across.reduce(min));
          }
          expect(depths, hasLength(1), reason: why);
          expect(starts, hasLength(1), reason: why);
          expect(depths.single, min(rows, cols) >= 7 ? 3 : 2, reason: why);
          // The Engine at an end of the band, on the outline.
          final engine = specs.indexWhere((s) => s.name == plan.engine);
          if (engine >= 0) {
            final sq = squaresOf(areaOf, engine);
            final along = sq.map((s) => alongRows ? s.$2 : s.$1);
            final end = alongRows ? cols - 1 : rows - 1;
            expect(
              along.reduce(min) == 0 || along.reduce(max) == end,
              isTrue,
              reason: 'the Engine not at an end, $why',
            );
            expect(along.toSet().length, lessThanOrEqualTo(2), reason: why);
          }
          // The outdoors on the outline.
          for (var a = 0; a < specs.length; a++) {
            if (specs[a].indoor) continue;
            final sq = squaresOf(areaOf, a);
            expect(
              sq.any(
                (p) =>
                    p.$1 == 0 ||
                    p.$1 == rows - 1 ||
                    p.$2 == 0 ||
                    p.$2 == cols - 1,
              ),
              isTrue,
              reason: '${specs[a].name} $why',
            );
          }
        }
      }
      expect(laid, greaterThan(200));
    });
  }

  test(
    'GEN-092 every generated case of a train place has its cars in one '
    'band with the Engine at an end, a door between consecutive cars, one '
    'door from a car onto the Platform, none onto the wood, shore or field',
    () {
      var cases = 0;
      for (final pack in <Iterable<String>>[
        ...casePacks.values,
        christmasPackCases,
      ]) {
        for (final text in pack) {
          final c = parseCase(text);
          if (c.id.startsWith('book-')) continue;
          final place = findSetting(c.setting)!;
          final layout = place.layout;
          if (layout is! TrainLayout) continue;
          cases++;
          AreaSpec spec(int a) =>
              place.areas.firstWhere((s) => s.name == c.areas[a].name);
          for (var g = 0; g < c.grids.length; g++) {
            final grid = c.grids[g];
            final alongRows = grid.cols >= grid.rows;
            final cars = <int>{
              for (final x in c.cells)
                if (x.grid == g && spec(x.area).indoor) x.area,
            };
            final starts = <int>{};
            for (final a in cars) {
              final sq = <(int, int)>[
                for (final x in c.cells)
                  if (x.grid == g && x.area == a) (x.row, x.col),
              ];
              expect(
                rectangle(sq),
                isTrue,
                reason: '${c.id}: ${c.areas[a].name}',
              );
              starts.add(sq.map((s) => alongRows ? s.$1 : s.$2).reduce(min));
            }
            expect(
              starts,
              hasLength(1),
              reason: '${c.id} grid $g: cars in one band',
            );
            final engine = c.areas.indexWhere((a) => a.name == layout.engine);
            if (engine >= 0 && cars.contains(engine)) {
              final along = <int>[
                for (final x in c.cells)
                  if (x.grid == g && x.area == engine)
                    if (alongRows) x.col else x.row,
              ];
              final end = alongRows ? grid.cols - 1 : grid.rows - 1;
              expect(
                along.reduce(min) == 0 || along.reduce(max) == end,
                isTrue,
                reason: '${c.id}: the Engine not at an end',
              );
            }
            // The doors: between cars a chain, one onto the Platform.
            var onto = 0;
            final joined = <int, Set<int>>{
              for (final a in cars) a: <int>{a},
            };
            for (final o in c.openings) {
              if (!o.isDoor || c.cells[o.cell].grid != g) continue;
              final a = c.cells[o.cell].area;
              final b = c.cells[c.neighbor(o.cell, o.side)].area;
              if (cars.contains(a) && cars.contains(b)) {
                final merged = <int>{...joined[a]!, ...joined[b]!};
                for (final x in merged) {
                  joined[x] = merged;
                }
              } else {
                final outsideArea = cars.contains(a) ? b : a;
                final car = cars.contains(a) ? a : b;
                expect(
                  c.areas[outsideArea].name,
                  layout.platform,
                  reason: c.id,
                );
                expect(c.areas[car].name, isNot(layout.engine), reason: c.id);
                onto++;
              }
            }
            expect(
              joined[cars.first],
              cars,
              reason: '${c.id} grid $g: cars apart',
            );
            final platform = c.areas.indexWhere(
              (a) => a.name == layout.platform,
            );
            final hasPlatform =
                platform >= 0 &&
                c.cells.any((x) => x.grid == g && x.area == platform);
            expect(onto, hasPlatform ? 1 : 0, reason: '${c.id} grid $g');
          }
        }
      }
      expect(cases, greaterThan(50));
    },
  );
}
