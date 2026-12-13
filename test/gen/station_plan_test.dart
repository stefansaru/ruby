// A train is a station (GEN-100): the layout over many seeds and shapes,
// and every generated case of a station place (the books' too, GEN-085).
// The train as a row of cars (GEN-092) is retired; the cars one square wide
// (2026-12-12, morning) too: every car two squares wide since the owner's
// option A of 2026-12-12.
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_station.dart';

const List<String> stations = <String>['train', 'snowtrain', 'train_vintage'];

List<(int, int)> squaresOf(List<List<int>> areaOf, int a) => <(int, int)>[
  for (var r = 0; r < areaOf.length; r++)
    for (var k = 0; k < areaOf[r].length; k++)
      if (areaOf[r][k] == a) (r, k),
];

/// Whether every square past the engine's [nose] line, away from its [cab]
/// line, is off the grid or a square the grid lacks (the open track): the
/// nose faces out (GEN-100). [down]: the tracks run down the grid.
bool noseFacesOut(
  List<List<bool>> has,
  List<(int, int)> nose,
  List<(int, int)> cab,
  bool down,
) {
  final front = down ? nose.first.$1 : nose.first.$2;
  final back = down ? cab.first.$1 : cab.first.$2;
  final step = front - back;
  for (final (r0, k0) in nose) {
    final (r, k) = down ? (r0 + step, k0) : (r0, k0 + step);
    if (r >= 0 && k >= 0 && r < has.length && k < has[r].length && has[r][k]) {
      return false;
    }
  }
  return true;
}

void main() {
  test('GEN-092 is retired: no place lays a train as a band of cars; every '
      'train is a station since 2026-12-12', () {
    expect(
      File('docs/requirements/gen/GEN-092.md').readAsStringSync(),
      contains('**Status:** retired'),
    );
    for (final id in stations) {
      expect(findSetting(id)!.layout, isA<StationLayout>(), reason: id);
    }
  });

  test("GEN-100 the engine's nose is one object of two squares, nobody on "
      'it', () {
    final nose = trainKinds.firstWhere((KindSpec k) => k.name == trainNoseKind);
    expect(nose.shape, Shape.two);
    expect(nose.sit, isFalse);
  });

  for (final id in stations) {
    final place = findSetting(id)!;
    final plan = place.layout as StationLayout;
    test('GEN-100 layoutStation lays the $id with a track two squares deep, '
        'the train from the building end, cars two wide of one area each, '
        'the engine two by two at the far end facing out, an empty track one '
        'square deep and no square, over many seeds and shapes', () {
      var laid = 0;
      var two = 0;
      var down = 0;
      var across = 0;
      var short = 0;
      for (final (rows, cols) in const <(int, int)>[
        (4, 4),
        (5, 5),
        (6, 6),
        (6, 8),
        (7, 7),
        (8, 8),
        (9, 9),
        (10, 10),
        (11, 11),
        (12, 12),
      ]) {
        for (var seed = 0; seed < 40; seed++) {
          final rnd = Random(seed);
          final pool = List<AreaSpec>.of(place.areas)..shuffle(rnd);
          final areaOf = List<List<int>>.generate(
            rows,
            (_) => List<int>.filled(cols, -1),
          );
          final has = List<List<bool>>.generate(
            rows,
            (_) => List<bool>.filled(cols, true),
          );
          final out = layoutStation(
            plan: plan,
            areaOf: areaOf,
            has: has,
            pool: pool,
            first: 0,
            rnd: rnd,
          );
          if (out == null) continue;
          laid++;
          final why = '$id $rows x $cols #$seed';
          final specs = out.specs;
          for (var r = 0; r < rows; r++) {
            for (var k = 0; k < cols; k++) {
              expect(has[r][k] == (areaOf[r][k] >= 0), isTrue, reason: why);
            }
          }
          bool car(AreaSpec s) => s.indoor && !plan.building.contains(s.name);
          int acrossOf((int, int) s) => out.down ? s.$2 : s.$1;
          int alongOf((int, int) s) => out.down ? s.$1 : s.$2;
          final lanes = <int>{};
          var cars = 0;
          var shortCars = 0;
          var engine = false;
          for (var a = 0; a < specs.length; a++) {
            final sq = squaresOf(areaOf, a);
            expect(sq.length, greaterThanOrEqualTo(2), reason: why);
            if (!car(specs[a])) continue;
            // Two squares wide, on the train's two lanes.
            final acrossSet = sq.map(acrossOf).toSet();
            final alongSet = sq.map(alongOf).toSet();
            expect(acrossSet, hasLength(2), reason: '${specs[a].name} $why');
            expect(
              acrossSet.last - acrossSet.first,
              1,
              reason: '${specs[a].name} $why',
            );
            lanes.addAll(acrossSet);
            expect(sq.length, 2 * alongSet.length, reason: why);
            if (specs[a].name == plan.engine) {
              engine = true;
              expect(alongSet, hasLength(2), reason: why);
            } else {
              cars++;
              expect(
                alongSet.length,
                anyOf(plan.carLength, plan.shortCar),
                reason: '${specs[a].name} $why',
              );
              if (alongSet.length == plan.shortCar) shortCars++;
            }
          }
          // One train, one way; one short car at most.
          expect(lanes, hasLength(2), reason: why);
          expect(shortCars, lessThanOrEqualTo(1), reason: why);
          short += shortCars;
          // Every grid with the engine shows a car with it.
          if (engine) expect(cars, greaterThan(0), reason: why);
          out.down ? down++ : across++;
          // A terminus: the engine at the far end, its nose across its
          // front line facing out along the open track, its cab coupled to
          // the cars or, with none, by the building's band.
          if (out.nose case final List<(int, int)> nose) {
            final e = specs.indexWhere((s) => s.name == plan.engine);
            final mine = squaresOf(areaOf, e);
            expect(nose, hasLength(2), reason: why);
            for (final s in nose) {
              expect(areaOf[s.$1][s.$2], e, reason: why);
            }
            expect(nose.map(alongOf).toSet(), hasLength(1), reason: why);
            final cab = mine.where((s) => !nose.contains(s)).toList();
            expect(cab, contains(out.cab), reason: why);
            expect(noseFacesOut(has, nose, cab, out.down), isTrue, reason: why);
          }
          // Every square the grid lacks lies on a track line: the train's
          // two or one empty one parallel to them.
          final trackLines = <int>{
            for (var r = 0; r < rows; r++)
              for (var k = 0; k < cols; k++)
                if (!has[r][k])
                  if (out.down) k else r,
          };
          final empty = trackLines.difference(lanes);
          if (empty.isNotEmpty) two++;
          expect(empty.length, lessThanOrEqualTo(1), reason: why);
        }
      }
      expect(laid, greaterThan(300));
      expect(two, greaterThan(10), reason: 'two tracks drawn');
      expect(down, greaterThan(20));
      expect(across, greaterThan(20));
      expect(short, greaterThan(10), reason: 'short cars where they fit');
    });
  }

  test('GEN-100 a station is drawn in good time on every size, twelve by '
      'twelve too', () {
    for (final (tier, number) in const <(Tier, int)>[
      (Tier.tutorial, 1),
      (Tier.easy, 1),
      (Tier.normal, 101),
      (Tier.hard, 101),
      (Tier.huge, 1),
      (Tier.huge, 69),
      (Tier.huge, 135),
    ]) {
      final slot = campaignSlot(tier, number, reseed: 0);
      final cfg = GenConfig(
        id: slot.id,
        tier: tier,
        setting: 'train',
        grids: slot.grids,
        seed: slot.seed,
        irregular: slot.irregular,
        traits: slot.traits,
      );
      final watch = Stopwatch()..start();
      final made = generateCase(cfg);
      expect(made.result, isNotNull, reason: slot.id);
      expect(watch.elapsed.inSeconds, lessThan(30), reason: slot.id);
    }
  });

  test('GEN-103 no window on a station engine, in any shipped case', () {
    var engines = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final plan = findSetting(c.setting)!.layout;
        if (plan is! StationLayout) continue;
        final engine = c.areas.indexWhere((a) => a.name == plan.engine);
        if (engine < 0) continue;
        engines++;
        for (final o in c.openings) {
          if (o.isDoor) continue;
          expect(c.cells[o.cell].area, isNot(engine), reason: c.id);
        }
      }
    }
    expect(engines, greaterThan(50));
  });

  test('GEN-100 every generated case of a station place: the engine two by '
      'two with its nose across its front line and its seat alone, the nose '
      'facing out, the cars two wide with no door, half their squares bare '
      'at least, things along one lane, two of a kind face to face across '
      'the aisle only, every room of the building a door, no missing square '
      'off a track', () {
    var cases = 0;
    var facing = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final place = findSetting(c.setting)!;
        final plan = place.layout;
        if (plan is! StationLayout) continue;
        cases++;
        AreaSpec spec(int a) =>
            place.areas.firstWhere((s) => s.name == c.areas[a].name);
        bool isCar(int a) =>
            spec(a).indoor && !plan.building.contains(spec(a).name);
        for (var g = 0; g < c.grids.length; g++) {
          final grid = c.grids[g];
          final carCells = c.cells
              .where((x) => x.grid == g && isCar(x.area))
              .toList();
          if (carCells.isEmpty) continue;
          // The way the tracks run: the train's two lanes.
          final cols = carCells.map((x) => x.col).toSet();
          final rows = carCells.map((x) => x.row).toSet();
          final down = cols.length == 2;
          expect(down || rows.length == 2, isTrue, reason: c.id);
          int alongOf(Cell x) => down ? x.row : x.col;
          int acrossOf(Cell x) => down ? x.col : x.row;
          final has = <List<bool>>[
            for (final row in grid.cellAt) <bool>[for (final i in row) i >= 0],
          ];
          for (final a in carCells.map((x) => x.area).toSet()) {
            final mine = carCells.where((x) => x.area == a).toList();
            final why = '${c.id} ${c.areas[a].name}';
            expect(mine.map(acrossOf).toSet(), hasLength(2), reason: why);
            if (spec(a).name == plan.engine) {
              expect(mine, hasLength(4), reason: why);
              final nose = mine
                  .where(
                    (x) => x.kind >= 0 && c.kinds[x.kind].name == plan.nose,
                  )
                  .toList();
              expect(nose, hasLength(2), reason: why);
              expect(nose.first.instance, nose.last.instance, reason: why);
              expect(nose.map(alongOf).toSet(), hasLength(1), reason: why);
              final cab = mine.where((x) => !nose.contains(x)).toList();
              expect(
                cab.map((x) => x.kind < 0 ? '' : c.kinds[x.kind].name).toSet(),
                <String>{'', plan.cab},
                reason: why,
              );
              expect(
                noseFacesOut(
                  has,
                  <(int, int)>[for (final x in nose) (x.row, x.col)],
                  <(int, int)>[for (final x in cab) (x.row, x.col)],
                  down,
                ),
                isTrue,
                reason: '$why: the nose faces into the station',
              );
              continue;
            }
            // A car: no door, a square for a person, things on half its
            // squares at most.
            expect(
              c.openings.where(
                (o) => o.isDoor && mine.any((x) => x.index == o.cell),
              ),
              isEmpty,
              reason: why,
            );
            expect(
              mine.any((x) => x.kind < 0 || c.kinds[x.kind].canOccupy),
              isTrue,
              reason: why,
            );
            expect(
              mine.where((x) => x.kind >= 0).length,
              lessThanOrEqualTo(mine.length ~/ 2 + 1),
              reason: '$why: crowded',
            );
            // Each thing along one lane; two of a kind meet only face to
            // face across the aisle.
            final things = <String, List<Cell>>{};
            for (final x in mine.where((x) => x.kind >= 0)) {
              final key = x.instance == '.'
                  ? 'one ${x.index}'
                  : '${x.kind} ${x.instance}';
              (things[key] ??= <Cell>[]).add(x);
            }
            for (final t in things.values) {
              expect(t.map(acrossOf).toSet(), hasLength(1), reason: why);
            }
            final list = things.values.toList();
            for (var i = 0; i < list.length; i++) {
              for (var j = i + 1; j < list.length; j++) {
                final p = list[i];
                final q = list[j];
                if (p.first.kind != q.first.kind) continue;
                final touch = p.any(
                  (x) => q.any(
                    (y) => (x.row - y.row).abs() + (x.col - y.col).abs() == 1,
                  ),
                );
                if (!touch) continue;
                final sameLane = acrossOf(p.first) == acrossOf(q.first);
                expect(sameLane, isFalse, reason: '$why: two in a row');
                expect(
                  p.map(alongOf).toSet(),
                  q.map(alongOf).toSet(),
                  reason: '$why: not face to face',
                );
                facing++;
              }
            }
          }
          // The squares a grid lacks are on the train's two lines or on
          // one more line parallel to them.
          final lines = <int>{};
          for (var r = 0; r < grid.rows; r++) {
            for (var k = 0; k < grid.cols; k++) {
              if (grid.cellAt[r][k] < 0) lines.add(down ? k : r);
            }
          }
          expect(
            lines.difference(down ? cols : rows).length,
            lessThanOrEqualTo(1),
            reason: c.id,
          );
        }
        for (var a = 0; a < c.areas.length; a++) {
          if (!plan.building.contains(spec(a).name)) continue;
          expect(
            c.openings.any((o) => o.isDoor && c.cells[o.cell].area == a) ||
                c.openings.any(
                  (o) =>
                      o.isDoor &&
                      c.neighbor(o.cell, o.side) >= 0 &&
                      c.cells[c.neighbor(o.cell, o.side)].area == a,
                ),
            isTrue,
            reason: '${c.id} ${c.areas[a].name} has no door',
          );
        }
      }
    }
    expect(cases, greaterThan(50));
    expect(facing, greaterThan(0), reason: 'two of a kind face to face');
  });
}
