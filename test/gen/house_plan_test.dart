// A house is laid out as a plan (GEN-090) and its doors are a plan
// (GEN-091): the layout functions over many seeds and shapes, and every
// generated case of a House place (the books' too since 2026-12-11,
// GEN-085).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_layout.dart';

const House plan = House(
  spine: 'Hall',
  weights: <String, int>{
    'Living Room': 3,
    'Kitchen': 2,
    'Bedroom': 2,
    'Garage': 2,
    'Bathroom': 1,
  },
  caps: <String, int>{'Garage': 6},
);

/// The squares (row, col) of area [a] in [areaOf].
List<(int, int)> squaresOf(List<List<int>> areaOf, int a) => <(int, int)>[
  for (var r = 0; r < areaOf.length; r++)
    for (var k = 0; k < areaOf[r].length; k++)
      if (areaOf[r][k] == a) (r, k),
];

/// Whether [squares] fill their bounding box (a rectangle) or all of it
/// but one rectangular corner (an L).
bool rectangleOrL(List<(int, int)> squares) {
  if (squares.isEmpty) return false;
  final r0 = squares.map((s) => s.$1).reduce(min);
  final r1 = squares.map((s) => s.$1).reduce(max);
  final k0 = squares.map((s) => s.$2).reduce(min);
  final k1 = squares.map((s) => s.$2).reduce(max);
  final box = (r1 - r0 + 1) * (k1 - k0 + 1);
  if (squares.length == box) return true;
  // The missing squares must form one rectangle in a corner of the box.
  final set = squares.toSet();
  final missing = <(int, int)>[
    for (var r = r0; r <= r1; r++)
      for (var k = k0; k <= k1; k++)
        if (!set.contains((r, k))) (r, k),
  ];
  final mr0 = missing.map((s) => s.$1).reduce(min);
  final mr1 = missing.map((s) => s.$1).reduce(max);
  final mk0 = missing.map((s) => s.$2).reduce(min);
  final mk1 = missing.map((s) => s.$2).reduce(max);
  final full = missing.length == (mr1 - mr0 + 1) * (mk1 - mk0 + 1);
  final corner = (mr0 == r0 || mr1 == r1) && (mk0 == k0 || mk1 == k1);
  return full && corner;
}

/// Whether the squares of a spine are one wide: no 2 x 2 block of them.
bool oneWide(List<(int, int)> squares) {
  final set = squares.toSet();
  for (final (r, k) in squares) {
    if (set.contains((r + 1, k)) &&
        set.contains((r, k + 1)) &&
        set.contains((r + 1, k + 1))) {
      return false;
    }
  }
  return true;
}

bool touch(List<(int, int)> a, List<(int, int)> b) {
  final set = b.toSet();
  for (final (r, k) in a) {
    for (final (dr, dk) in steps) {
      if (set.contains((r + dr, k + dk))) return true;
    }
  }
  return false;
}

void main() {
  final home = findSetting('home')!;
  final pool = home.areas;

  test('GEN-090 layoutHouse lays the rooms as rectangles or an L round a '
      'spine one square wide that touches every room, with the outdoors '
      'as a band on the outline, over many seeds and grid shapes', () {
    var laid = 0;
    var spines = 0;
    for (final (rows, cols) in const <(int, int)>[
      (4, 4),
      (5, 5),
      (6, 6),
      (7, 7),
      (6, 8),
      (8, 6),
      (9, 9),
      (10, 10),
      (12, 12),
    ]) {
      for (var seed = 0; seed < 40; seed++) {
        final rnd = Random(seed);
        final shuffled = List<AreaSpec>.of(pool)..shuffle(rnd);
        final wanted = max(
          2,
          min(shuffled.length, sqrt(rows * cols).round() - 1),
        );
        final areaOf = List<List<int>>.generate(
          rows,
          (_) => List<int>.filled(cols, -1),
        );
        final has = List<List<bool>>.generate(
          rows,
          (_) => List<bool>.filled(cols, true),
        );
        // Every other seed cuts two corners, as cfg.irregular does.
        if (seed.isOdd) {
          has[0][0] = false;
          has[0][1] = false;
          has[rows - 1][cols - 1] = false;
        }
        final specs = layoutHouse(
          plan: plan,
          areaOf: areaOf,
          has: has,
          pool: shuffled,
          wanted: wanted,
          first: 0,
          rnd: rnd,
        );
        if (specs == null) continue;
        laid++;
        // Every square the grid has is taken, none it has not.
        for (var r = 0; r < rows; r++) {
          for (var k = 0; k < cols; k++) {
            expect(
              areaOf[r][k] >= 0,
              has[r][k],
              reason: '$rows x $cols #$seed',
            );
          }
        }
        final squares = <int, List<(int, int)>>{
          for (var a = 0; a < specs.length; a++) a: squaresOf(areaOf, a),
        };
        final spine = specs.indexWhere((s) => s.name == plan.spine);
        for (var a = 0; a < specs.length; a++) {
          final s = specs[a];
          final sq = squares[a]!;
          expect(sq, isNotEmpty, reason: '${s.name} $rows x $cols #$seed');
          if (!s.indoor) {
            // The band touches the outline.
            expect(
              sq.any(
                (p) =>
                    p.$1 == 0 ||
                    p.$1 == rows - 1 ||
                    p.$2 == 0 ||
                    p.$2 == cols - 1,
              ),
              isTrue,
            );
            continue;
          }
          if (a == spine) continue;
          expect(
            rectangleOrL(sq),
            isTrue,
            reason: '${s.name} $rows x $cols #$seed: $sq',
          );
        }
        // A corridor joins two rooms or more; with one room to join the
        // spine stands beside it as a room.
        final others = specs
            .where((s) => s.indoor && s.name != plan.spine)
            .length;
        if (spine >= 0 && others >= 2) {
          spines++;
          expect(
            oneWide(squares[spine]!),
            isTrue,
            reason: '$rows x $cols #$seed',
          );
          for (var a = 0; a < specs.length; a++) {
            if (a == spine || !specs[a].indoor) continue;
            expect(
              touch(squares[spine]!, squares[a]!),
              isTrue,
              reason: 'the ${specs[a].name} off the hall, $rows x $cols #$seed',
            );
          }
          // The garage keeps to its cap where a neighbour on its side can
          // take the spare length (alone on its side it fills the strip).
          final garage = specs.indexWhere((s) => s.name == 'Garage');
          if (garage >= 0 && others >= 4) {
            final n = squares[garage]!.length;
            final living = specs.indexWhere((s) => s.name == 'Living Room');
            if (living >= 0) {
              expect(
                n,
                lessThanOrEqualTo(squares[living]!.length),
                reason:
                    'the garage bigger than the living room, '
                    '$rows x $cols #$seed',
              );
            }
          }
        }
      }
    }
    expect(laid, greaterThan(200));
    expect(spines, greaterThan(100));
  });

  test('GEN-090 a house varies its plan: the corridor, the spine along a '
      'wall, a room across the house at one end; few houses are only rooms '
      'in bands along the spine', () {
    var grids = 0;
    var allBands = 0;
    var crossing = 0;
    var atWall = 0;
    for (final (rows, cols) in const <(int, int)>[
      (5, 5),
      (6, 6),
      (7, 7),
      (6, 8),
      (8, 6),
      (9, 9),
    ]) {
      for (var seed = 0; seed < 60; seed++) {
        final rnd = Random(seed);
        final shuffled = List<AreaSpec>.of(pool)..shuffle(rnd);
        final areaOf = List<List<int>>.generate(
          rows,
          (_) => List<int>.filled(cols, -1),
        );
        final specs = layoutHouse(
          plan: plan,
          areaOf: areaOf,
          has: List<List<bool>>.generate(
            rows,
            (_) => List<bool>.filled(cols, true),
          ),
          pool: shuffled,
          wanted: max(2, min(shuffled.length, sqrt(rows * cols).round() - 1)),
          first: 0,
          rnd: rnd,
        );
        if (specs == null) continue;
        final spine = specs.indexWhere((s) => s.name == plan.spine);
        final rooms = <int>[
          for (var a = 0; a < specs.length; a++)
            if (specs[a].indoor && a != spine) a,
        ];
        if (spine < 0 || rooms.length < 2) continue;
        grids++;
        // The house's box: the squares indoors.
        final house = <(int, int)>[
          for (var a = 0; a < specs.length; a++)
            if (specs[a].indoor) ...squaresOf(areaOf, a),
        ];
        final r0 = house.map((s) => s.$1).reduce(min);
        final r1 = house.map((s) => s.$1).reduce(max);
        final k0 = house.map((s) => s.$2).reduce(min);
        final k1 = house.map((s) => s.$2).reduce(max);
        final h = r1 - r0 + 1;
        final w = k1 - k0 + 1;
        (int, int) span(List<(int, int)> sq) => (
          sq.map((s) => s.$1).reduce(max) - sq.map((s) => s.$1).reduce(min) + 1,
          sq.map((s) => s.$2).reduce(max) - sq.map((s) => s.$2).reduce(min) + 1,
        );
        bool band(int a) {
          final (rs, ks) = span(squaresOf(areaOf, a));
          return (w >= h && ks == w) || (h >= w && rs == h);
        }

        if (rooms.every(band)) allBands++;
        final hall = squaresOf(areaOf, spine);
        final across = hall.map((s) => s.$1).toSet().length == 1;
        // A room across the house, through the spine's axis.
        if (rooms.any((a) {
          final (rs, ks) = span(squaresOf(areaOf, a));
          return across ? rs == h : ks == w;
        })) {
          crossing++;
        }
        // The spine along an outer wall of the house.
        final line = across ? hall.first.$1 : hall.first.$2;
        if (across ? (line == r0 || line == r1) : (line == k0 || line == k1)) {
          atWall++;
        }
      }
    }
    expect(grids, greaterThan(200));
    expect(crossing, greaterThan(grids ~/ 10));
    expect(atWall, greaterThan(grids ~/ 10));
    // Before the variants (2026-12-11) about one house in seven was only
    // bands on such a sweep.
    expect(allBands, lessThan(grids ~/ 10));
  });

  test('GEN-090 GEN-091 every generated case of a House place has its rooms '
      'as rectangles or an L, the outdoors on the outline, and its doors as '
      'a tree with one door outside, none onto an object', () {
    var cases = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      catPackCases,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final place = findSetting(c.setting)!;
        final layout = place.layout;
        if (layout is! House) continue;
        // The plan needs a grid five a side, and a band outdoors deep enough
        // for everyone who must stand outdoors (GEN-071); else the areas
        // grew free (night of 2026-12-11).
        final mustOut = c.lost == null
            ? 0
            : max(
                0,
                c.people.length -
                    1 -
                    christmasCast
                        .where(
                          (m) =>
                              place.areas.any((a) => a.indoor && m.mayBeIn(a)),
                        )
                        .length,
              );
        cases++;
        AreaSpec spec(int a) =>
            place.areas.firstWhere((s) => s.name == c.areas[a].name);
        for (var g = 0; g < c.grids.length; g++) {
          final grid = c.grids[g];
          if (grid.rows < 5 ||
              grid.cols < 5 ||
              mustOut > houseBandDepth(grid.rows, grid.cols)) {
            continue;
          }
          final areas = <int>{
            for (final x in c.cells)
              if (x.grid == g) x.area,
          };
          for (final a in areas) {
            final sq = <(int, int)>[
              for (final x in c.cells)
                if (x.grid == g && x.area == a) (x.row, x.col),
            ];
            if (!spec(a).indoor) {
              expect(
                sq.any(
                  (p) =>
                      p.$1 == 0 ||
                      p.$1 == grid.rows - 1 ||
                      p.$2 == 0 ||
                      p.$2 == grid.cols - 1,
                ),
                isTrue,
                reason: '${c.id}: the ${c.areas[a].name} off the outline',
              );
            } else if (c.areas[a].name != layout.spine) {
              expect(
                rectangleOrL(sq),
                isTrue,
                reason: '${c.id}: the ${c.areas[a].name} $sq',
              );
            } else if (areas
                    .where(
                      (b) => spec(b).indoor && c.areas[b].name != layout.spine,
                    )
                    .length >=
                2) {
              // A corridor where it joins two rooms or more.
              expect(
                oneWide(sq),
                isTrue,
                reason: '${c.id}: the ${c.areas[a].name}',
              );
            }
          }
          // The doors: a tree over the rooms indoors, one door outside,
          // bare floor on both sides.
          // A natural space (a cave) is joined by no door (GEN-091 as
          // amended on 2026-12-11).
          final inside = <int>{
            for (final a in areas)
              if (spec(a).indoor && !naturalRooms.contains(c.areas[a].name)) a,
          };
          final joined = <int, Set<int>>{
            for (final a in inside) a: <int>{a},
          };
          var outsideDoors = 0;
          for (final o in c.openings) {
            if (!o.isDoor || c.cells[o.cell].grid != g) continue;
            final n = c.neighbor(o.cell, o.side);
            expect(
              c.cells[o.cell].kind,
              -1,
              reason: '${c.id}: a door onto an object',
            );
            expect(
              c.cells[n].kind,
              -1,
              reason: '${c.id}: a door onto an object',
            );
            final a = c.cells[o.cell].area;
            final b = c.cells[n].area;
            if (inside.contains(a) && inside.contains(b)) {
              final merged = <int>{...joined[a]!, ...joined[b]!};
              for (final x in merged) {
                joined[x] = merged;
              }
            } else {
              outsideDoors++;
            }
          }
          // A grid of a town with no street of its own (the Stable, the
          // Ship's Lower Deck) has its doors as a house has them (GEN-091
          // as amended later on 2026-12-11).
          final street = areas.where((a) => c.areas[a].name == layout.spine);
          final asHouse = layout.band || street.isEmpty;
          if (inside.isNotEmpty && asHouse) {
            expect(
              joined[inside.first],
              inside,
              reason: '${c.id} grid $g: rooms apart',
            );
          }
          final outside = areas.where(
            (a) => !spec(a).indoor && !waterRooms.contains(c.areas[a].name),
          );
          if (asHouse) {
            expect(
              outsideDoors,
              outside.isEmpty || inside.isEmpty ? 0 : 1,
              reason: '${c.id} grid $g: doors to the outside',
            );
          } else {
            // A town: every building its own door onto the street, none
            // between buildings (GEN-091 as amended on 2026-12-11).
            for (final a in inside) {
              final mine = c.openings.where(
                (o) =>
                    o.isDoor &&
                    c.cells[o.cell].grid == g &&
                    (c.cells[o.cell].area == a ||
                        c.cells[c.neighbor(o.cell, o.side)].area == a),
              );
              expect(mine.length, 1, reason: '${c.id} grid $g: doors of $a');
              final o = mine.single;
              final other = c.cells[o.cell].area == a
                  ? c.cells[c.neighbor(o.cell, o.side)].area
                  : c.cells[o.cell].area;
              expect(
                street.contains(other),
                isTrue,
                reason: '${c.id} grid $g: a door not onto the street',
              );
            }
          }
        }
      }
    }
    expect(cases, greaterThan(100));
  });
}
