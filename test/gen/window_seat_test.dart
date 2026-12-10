import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// A Home of five by five: the Living Room (A) in the top left three by
/// three, the Garden outdoors (C) to its right, the Hall (B) indoors along
/// the bottom two rows; window seats (w) where [rows] put them.
String home(List<String> rows) =>
    '''
case test-001
title The Window
setting home_cat
area A Living Room
area B Hall
area C Garden
kind w sit window seat
grid Downstairs 5 5
${rows.join('\n')}
person A Anna f
silent V Victor m
''';

const List<String> plain = <String>[
  'A.. A.. A.. C.. C..',
  'A.. A.. A.. C.. C..',
  'A.. A.. A.. C.. C..',
  'B.. B.. B.. B.. B..',
  'B.. B.. B.. B.. B..',
];

/// [plain] with row [r] (from 0) replaced by [row].
List<String> withRow(int r, String row, [List<String> from = plain]) =>
    List<String>.of(from)..[r] = row;

void main() {
  test('GEN-080 the window lies on an outer wall: above lying across, left '
      'or right standing', () {
    // A room indoors of rows 0..3 and columns 0..3 on a grid of six; the
    // squares beyond are outside.
    bool outside(int r, int k) => r < 0 || k < 0 || r > 3 || k > 3;
    // Lying across along the top.
    expect(windowWall(<(int, int)>[(0, 1), (0, 2)], outside), WindowWall.top);
    expect(windowWall(<(int, int)>[(0, 2), (0, 1)], outside), WindowWall.top);
    // Lying across along the bottom: the drawing has no window there.
    expect(windowWall(<(int, int)>[(3, 1), (3, 2)], outside), isNull);
    // In the middle.
    expect(windowWall(<(int, int)>[(1, 1), (1, 2)], outside), isNull);
    // Standing at the left, at the right, in the middle.
    expect(windowWall(<(int, int)>[(1, 0), (2, 0)], outside), WindowWall.left);
    expect(windowWall(<(int, int)>[(1, 3), (2, 3)], outside), WindowWall.right);
    expect(windowWall(<(int, int)>[(1, 1), (2, 1)], outside), isNull);
    // Both squares must reach the wall: half on it is not on it.
    bool notch(int r, int k) => outside(r, k) || (r == 1 && k == 0);
    expect(windowWall(<(int, int)>[(1, 1), (2, 1)], notch), isNull);
    expect(windowWall(<(int, int)>[(1, 1), (2, 1)], outside), isNull);
    // A room one column wide: left first, the way the drawings are made.
    bool lane(int r, int k) => k != 2;
    expect(windowWall(<(int, int)>[(1, 2), (2, 2)], lane), WindowWall.left);
    // Not two squares in a line.
    expect(windowWall(<(int, int)>[(0, 0)], outside), isNull);
    expect(windowWall(<(int, int)>[(0, 0), (1, 1)], outside), isNull);
    expect(windowWall(<(int, int)>[(0, 0), (0, 2)], outside), isNull);
    expect(windowWall(<(int, int)>[(0, 0), (0, 1), (0, 2)], outside), isNull);
  });

  test('GEN-080 the honest check takes a seat on the outline or beside the '
      'Garden and refuses one in the room, by the Hall, or outdoors', () {
    String? check(List<String> rows) => looseWindowSeat(parseCase(home(rows)));
    expect(check(plain), isNull);
    // Lying across under the grid's top edge.
    expect(check(withRow(0, 'Aw1 Aw1 A.. C.. C..')), isNull);
    // Standing at the grid's left edge.
    expect(
      check(
        withRow(1, 'Aw1 A.. A.. C.. C..', withRow(0, 'Aw1 A.. A.. C.. C..')),
      ),
      isNull,
    );
    // Standing with the Garden, outdoors, at its right.
    expect(
      check(
        withRow(1, 'A.. A.. Aw1 C.. C..', withRow(0, 'A.. A.. Aw1 C.. C..')),
      ),
      isNull,
    );
    // Lying across with the room above and the Hall, indoors, below.
    expect(
      check(withRow(2, 'Aw1 Aw1 A.. C.. C..')),
      contains('no outer wall of the Living Room'),
    );
    // Standing in the middle of the room.
    expect(
      check(
        withRow(1, 'A.. Aw1 A.. C.. C..', withRow(0, 'A.. Aw1 A.. C.. C..')),
      ),
      contains('window seat at B1'),
    );
    // Lying across on the bottom edge: the window would face the room.
    expect(
      check(withRow(4, 'Bw1 Bw1 B.. B.. B..')),
      contains('no outer wall of the Hall'),
    );
    // In the Garden, outdoors, on the outline.
    expect(
      check(withRow(0, 'A.. A.. A.. Cw1 Cw1')),
      contains('in the Garden, outdoors'),
    );
    // In a place of no known setting every room counts as indoors: only
    // the grid's outline is an outer wall.
    String nowhere(List<String> rows) =>
        home(rows).replaceFirst('setting home_cat', 'setting nowhere');
    expect(
      looseWindowSeat(parseCase(nowhere(withRow(0, 'A.. A.. A.. Cw1 Cw1')))),
      isNull,
    );
    expect(
      looseWindowSeat(
        parseCase(
          nowhere(
            withRow(
              1,
              'A.. A.. Aw1 C.. C..',
              withRow(0, 'A.. A.. Aw1 C.. C..'),
            ),
          ),
        ),
      ),
      contains('no outer wall'),
    );
  });

  test('GEN-080 every area that lists a window seat is indoors', () {
    var areas = 0;
    for (final s in allSettings) {
      for (final k in s.kinds) {
        if (!windowSeatKinds.contains(k.name)) continue;
        for (final a in s.areas) {
          if (!a.allows(k)) continue;
          areas++;
          expect(a.indoor, isTrue, reason: '${s.id} ${a.name}');
        }
      }
    }
    expect(areas, greaterThan(0));
  });

  test('GEN-080 every drawn scene lays its window seats with the window on '
      'an outer wall, some standing at the right', () {
    var seats = 0;
    var right = 0;
    var across = 0;
    final ids = <String>[
      for (final s in allSettings)
        if (s.kinds.any((KindSpec k) => windowSeatKinds.contains(k.name))) s.id,
    ];
    expect(ids, isNotEmpty);
    for (final id in ids) {
      for (final side in <int>[6, 8, 10]) {
        for (var seed = 0; seed < 12; seed++) {
          final scene = drawScene(
            GenConfig(
              id: 'test-001',
              tier: Tier.easy,
              setting: id,
              grids: <(int, int)>[(side, side)],
              seed: seed,
            ),
            Random(seed),
          );
          if (scene == null) continue;
          expect(
            looseWindowSeat(scene),
            isNull,
            reason: '$id $side seed $seed',
          );
          final place = findSetting(id)!;
          for (final group in objectsOf(scene)) {
            final first = scene.cells[group.first];
            if (!windowSeatKinds.contains(scene.kinds[first.kind].name)) {
              continue;
            }
            seats++;
            final grid = scene.grids[first.grid];
            bool outside(int r, int k) {
              if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) {
                return true;
              }
              final at = grid.cellAt[r][k];
              if (at < 0) return true;
              final name = scene.areas[scene.cells[at].area].name;
              return !place.areas
                  .firstWhere((AreaSpec a) => a.name == name)
                  .indoor;
            }

            final wall = windowWall(<(int, int)>[
              for (final x in group) (scene.cells[x].row, scene.cells[x].col),
            ], outside);
            if (wall == WindowWall.right) right++;
            if (wall == WindowWall.top) across++;
          }
        }
      }
    }
    // The rule leaves the seat its places along the outer walls.
    // Ten on 2026-12-11 after the lamps joined the rooms; "some" is enough.
    expect(seats, greaterThan(5));
    expect(right, greaterThan(0));
    expect(across, greaterThan(0));
  });
}
