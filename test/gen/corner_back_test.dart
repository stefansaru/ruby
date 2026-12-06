import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// A five by five Pier (area A) with a Cafe (area B) down column 5, and a
/// corner bench (h) on the squares the rows give. By default the bench of
/// the owner's problem 98: rows 2 and 3, columns 2 and 3, empty quarter at
/// the top right, standing free of every edge.
String pier({
  String row2 = 'A.. Ah1 A.. A.. B..',
  String row3 = 'A.. Ah1 Ah1 A.. B..',
}) =>
    '''
case test-001
title The Bench
setting beach
area A Pier
area B Cafe
kind h sit corner bench
grid Beach 5 5
A.. A.. A.. A.. B..
$row2
$row3
A.. A.. A.. A.. B..
A.. A.. A.. A.. B..
person A Anna f
silent V Victor m
''';

void main() {
  test('GEN-079 a back is an outer side of the L, along its whole arm', () {
    // A room of rows 0..3 and columns 0..3.
    bool room(int r, int k) => r >= 0 && k >= 0 && r < 4 && k < 4;
    // Empty quarter top right, bend bottom left: the backs are the left
    // side of column 0 and the bottom side of row 1. Against the left edge.
    expect(cornerBackOnEdge(<(int, int)>[(0, 0), (1, 0), (1, 1)], room), true);
    // The same lie in the middle: neither back on the edge.
    expect(cornerBackOnEdge(<(int, int)>[(1, 1), (2, 1), (2, 2)], room), false);
    // Against the bottom edge only.
    expect(cornerBackOnEdge(<(int, int)>[(2, 1), (3, 1), (3, 2)], room), true);
    // Empty quarter bottom right, bend top left, against the top edge.
    expect(cornerBackOnEdge(<(int, int)>[(0, 1), (0, 2), (1, 1)], room), true);
    // Empty quarter top left, bend bottom right, in the bottom right corner.
    expect(cornerBackOnEdge(<(int, int)>[(2, 3), (3, 3), (3, 2)], room), true);
    // Empty quarter bottom left, bend top right, against the right edge.
    expect(cornerBackOnEdge(<(int, int)>[(1, 2), (1, 3), (2, 3)], room), true);
    // The inner corner turned to the edge is not a back: empty quarter
    // bottom right at the room's corner (3, 3).
    expect(cornerBackOnEdge(<(int, int)>[(2, 2), (2, 3), (3, 2)], room), false);
    // A back must lie on the edge over the arm's whole length: a room
    // that reaches out past its left edge at (0, -1), beside the arm's top.
    bool notch(int r, int k) => room(r, k) || (r == 0 && k == -1);
    expect(
      cornerBackOnEdge(<(int, int)>[(0, 0), (1, 0), (1, 1)], notch),
      false,
    );
    // Not a corner: false.
    expect(cornerBackOnEdge(<(int, int)>[(0, 0), (0, 1), (0, 2)], room), false);
    expect(cornerBackOnEdge(<(int, int)>[(0, 0), (0, 1)], room), false);
    expect(cornerBackOnEdge(<(int, int)>[(0, 0), (1, 1), (2, 2)], room), false);
    // Only the corner bench, and only cornered.
    expect(cornerBackKinds, <String>{'corner bench'});
    for (final s in allSettings) {
      for (final k in s.kinds.where((KindSpec k) => k.cornerBack)) {
        expect(k.shapes, <Shape>[Shape.ell], reason: '${s.id} ${k.name}');
      }
    }
  });

  test("GEN-079 the honest check refuses the owner's bench in the middle and "
      'takes one with a back on a wall', () {
    final middle = parseCase(pier());
    expect(looseBack(middle), contains('corner bench at B2'));
    expect(looseBack(middle), contains('no back along the edge of the Pier'));

    // Against the grid's left edge.
    expect(
      looseBack(
        parseCase(
          pier(row2: 'Ah1 A.. A.. A.. B..', row3: 'Ah1 Ah1 A.. A.. B..'),
        ),
      ),
      isNull,
    );
    // Against the Cafe's wall at column 5 (empty quarter top left).
    expect(
      looseBack(
        parseCase(
          pier(row2: 'A.. A.. A.. Ah1 B..', row3: 'A.. A.. Ah1 Ah1 B..'),
        ),
      ),
      isNull,
    );
    // Its inner corner turned to the Cafe's wall: no back on it.
    expect(
      looseBack(
        parseCase(
          pier(row2: 'A.. A.. Ah1 A.. B..', row3: 'A.. A.. Ah1 Ah1 B..'),
        ),
      ),
      contains('corner bench'),
    );
  });

  test('GEN-079 every drawn scene lays its corner benches with a back along '
      "the area's edge", () {
    var benches = 0;
    final ids = <String>[
      for (final s in allSettings)
        if (s.kinds.any((KindSpec k) => k.cornerBack)) s.id,
    ];
    for (final id in ids) {
      for (final side in <int>[6, 8, 10]) {
        for (var seed = 0; seed < 8; seed++) {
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
          expect(looseBack(scene), isNull, reason: '$id $side seed $seed');
          for (final group in objectsOf(scene)) {
            final kind = scene.kinds[scene.cells[group.first].kind];
            if (cornerBackKinds.contains(kind.name)) benches++;
          }
        }
      }
    }
    // The rule leaves the bench its place along the walls.
    expect(benches, greaterThan(10));
  });
}
