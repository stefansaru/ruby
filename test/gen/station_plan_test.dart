// A train is a station (GEN-100): the layout over many seeds and shapes,
// and every generated case of a station place (the books' too, GEN-085).
// The train as a row of cars (GEN-092) is retired.
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_station.dart';

const List<String> stations = <String>['train', 'snowtrain', 'train_vintage'];

List<(int, int)> squaresOf(List<List<int>> areaOf, int a) => <(int, int)>[
  for (var r = 0; r < areaOf.length; r++)
    for (var k = 0; k < areaOf[r].length; k++)
      if (areaOf[r][k] == a) (r, k),
];

/// Whether the square past [nose], away from [cab], is off the grid or a
/// square the grid lacks (the open track): the nose faces out (GEN-100).
bool noseFacesOut(
  List<List<int>> areaOf,
  List<List<bool>> has,
  (int, int) nose,
  (int, int) cab,
) {
  final (r, k) = (2 * nose.$1 - cab.$1, 2 * nose.$2 - cab.$2);
  return r < 0 ||
      k < 0 ||
      r >= areaOf.length ||
      k >= areaOf[r].length ||
      !has[r][k];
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

  for (final id in stations) {
    final place = findSetting(id)!;
    final plan = place.layout as StationLayout;
    test('GEN-100 layoutStation lays the $id as tracks one square wide, the '
        'train from the building end, cars of one area each, the engine two '
        'squares at the far end facing out, the empty track no square, over '
        'many seeds and shapes', () {
      var laid = 0;
      var two = 0;
      var down = 0;
      var across = 0;
      for (final (rows, cols) in const <(int, int)>[
        (4, 4),
        (5, 5),
        (6, 6),
        (6, 8),
        (7, 7),
        (9, 9),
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
          final length = min(rows, cols) >= plan.longFrom
              ? plan.longCars
              : plan.carLength;
          final lines = <int>{};
          final ways = <bool>{};
          for (var a = 0; a < specs.length; a++) {
            final sq = squaresOf(areaOf, a);
            expect(sq.length, greaterThanOrEqualTo(2), reason: why);
            if (!car(specs[a])) continue;
            final cols0 = sq.map((s) => s.$2).toSet();
            final rows0 = sq.map((s) => s.$1).toSet();
            final isDown = cols0.length == 1;
            expect(isDown || rows0.length == 1, isTrue, reason: why);
            ways.add(isDown);
            lines.add(isDown ? cols0.single : rows0.single);
            expect(
              sq.length,
              specs[a].name == plan.engine ? 2 : length,
              reason: '${specs[a].name} $why',
            );
          }
          // One train, one way.
          expect(lines, hasLength(1), reason: why);
          expect(ways, hasLength(1), reason: why);
          ways.single ? down++ : across++;
          // A terminus: the engine at the far end, its nose facing out
          // along the open track (the grid's edge or the bare rails past
          // it), its cab coupled to the cars or, with none, by the
          // building's band.
          if (out.nose case final (int, int) nose) {
            final (r, k) = nose;
            final (cr, ck) = out.cab!;
            final e = specs.indexWhere((s) => s.name == plan.engine);
            expect(areaOf[r][k], e, reason: why);
            expect(areaOf[cr][ck], e, reason: why);
            expect(
              noseFacesOut(areaOf, has, nose, out.cab!),
              isTrue,
              reason: why,
            );
            final (br, bk) = (2 * cr - r, 2 * ck - k);
            expect(
              br >= 0 && bk >= 0 && br < rows && bk < cols && has[br][bk],
              isTrue,
              reason: '$why: the cab is coupled to the train or the band',
            );
          }
          // Every square the grid lacks lies on a track line: the train's
          // or an empty one parallel to it.
          final missing = <(int, int)>[
            for (var r = 0; r < rows; r++)
              for (var k = 0; k < cols; k++)
                if (!has[r][k]) (r, k),
          ];
          final down0 = ways.single;
          final trackLines = <int>{
            for (final (r, k) in missing)
              if (down0) k else r,
          };
          if (trackLines.difference(lines).isNotEmpty) two++;
          expect(trackLines.length, lessThanOrEqualTo(2), reason: why);
        }
      }
      expect(laid, greaterThan(200));
      expect(two, greaterThan(10), reason: 'two tracks drawn');
      expect(down, greaterThan(20));
      expect(across, greaterThan(20));
    });
  }

  test('GEN-100 every generated case of a station place: the engine its '
      'nose and its seat alone, the nose facing out, the cars one square wide with no door, a '
      'square for a person in each, every room of the building a door, no '
      'missing square off a track', () {
    var cases = 0;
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
        for (var a = 0; a < c.areas.length; a++) {
          final mine = c.cells.where((Cell x) => x.area == a).toList();
          final s = spec(a);
          final why = '${c.id} ${s.name}';
          if (s.name == plan.engine) {
            expect(mine, hasLength(2), reason: why);
            final names = mine.map((x) => c.kinds[x.kind].name).toSet();
            expect(names, <String>{plan.nose, plan.cab}, reason: why);
            // The nose faces out along the open track, never into the
            // building (the board review of 2026-12-12).
            final nose = mine.firstWhere(
              (x) => c.kinds[x.kind].name == plan.nose,
            );
            final cab = mine.firstWhere((x) => x != nose);
            final grid = c.grids[nose.grid];
            final has = <List<bool>>[
              for (final row in grid.cellAt)
                <bool>[for (final i in row) i >= 0],
            ];
            final areaOf = <List<int>>[
              for (final row in grid.cellAt)
                <int>[
                  for (final i in row)
                    if (i >= 0) c.cells[i].area else -1,
                ],
            ];
            expect(
              noseFacesOut(
                areaOf,
                has,
                (nose.row, nose.col),
                (cab.row, cab.col),
              ),
              isTrue,
              reason: '$why: the nose faces into the station',
            );
            continue;
          }
          if (plan.building.contains(s.name)) {
            expect(
              c.openings.any((o) => o.isDoor && c.cells[o.cell].area == a) ||
                  c.openings.any(
                    (o) =>
                        o.isDoor &&
                        c.neighbor(o.cell, o.side) >= 0 &&
                        c.cells[c.neighbor(o.cell, o.side)].area == a,
                  ),
              isTrue,
              reason: '$why has no door',
            );
          }
          if (!s.indoor || plan.building.contains(s.name)) continue;
          // A car: one square wide, no door, a square for a person.
          final rows = mine.map((x) => x.row).toSet();
          final cols = mine.map((x) => x.col).toSet();
          expect(rows.length == 1 || cols.length == 1, isTrue, reason: why);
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
        }
        // The squares a grid lacks are on the lines of its cars or on one
        // more line parallel to them.
        for (var g = 0; g < c.grids.length; g++) {
          final grid = c.grids[g];
          final carCells = c.cells.where(
            (x) =>
                x.grid == g &&
                spec(x.area).indoor &&
                !plan.building.contains(spec(x.area).name),
          );
          final down = carCells.map((x) => x.col).toSet().length == 1;
          final lines = <int>{};
          for (var r = 0; r < grid.rows; r++) {
            for (var k = 0; k < grid.cols; k++) {
              if (grid.cellAt[r][k] < 0) lines.add(down ? k : r);
            }
          }
          expect(lines.length, lessThanOrEqualTo(2), reason: c.id);
        }
      }
    }
    expect(cases, greaterThan(50));
  });
}
