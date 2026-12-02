import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// The owner's case of `input/problem33.jpeg` (tutorial-010 on 2026-12-01),
/// with rows 2 to 4 given: by default the board at column 4, rows 3 and 4,
/// the Pool going on above it and the grid's edge below.
String hotel({
  String row2 = 'Bb2 B.. A.. A..',
  String row3 = 'C.. C.. A.. Av1',
  String row4 = 'Cb3 Cb3 C.. Av1',
}) =>
    '''
case tutorial-010
title The Missing Room Key
setting hotel
area A Pool
area B Attic
area C Suite
kind v sit diving board
kind b sit bed
grid Hotel 4 4
Bb2 B.. B.. B..
$row2
$row3
$row4
person A Anna f
person B Ben m
person C Cora f
silent V Victor m
clue A is in B
clue A is beside b
clue B is col 4
clue C is on b
extra A is col 2
extra B is in A
extra C is in C
extra C is row 4
solution A=1:1:2 B=1:2:4 C=1:4:1 V=1:3:3
''';

List<int> boardOf(String text) {
  final c = parseCase(text);
  return objectsOf(c).firstWhere(
    (List<int> g) => c.kinds[c.cells[g.first].kind].name == 'diving board',
  );
}

void main() {
  test('GEN-050 the fixed end is the one whose square beyond lies outside '
      'the area, the other reaching into it', () {
    // A pool of column 4, rows 1 to 4 (0-based 0..3), and nothing else.
    bool pool(int r, int k) => k == 3 && r >= 0 && r < 4;
    // The owner's board: rows 3 and 4; above, pool; below, the edge.
    expect(mountEnd(<(int, int)>[(2, 3), (3, 3)], pool), 1);
    // Rows 1 and 2: the edge above, the pool below.
    expect(mountEnd(<(int, int)>[(1, 3), (0, 3)], pool), 0);
    // Rows 2 and 3: pool at both ends, nowhere to bolt it.
    expect(mountEnd(<(int, int)>[(1, 3), (2, 3)], pool), isNull);
    // A pool two squares long: both ends on the edge, nothing to dive into.
    bool short(int r, int k) => k == 3 && r >= 0 && r < 2;
    expect(mountEnd(<(int, int)>[(0, 3), (1, 3)], short), isNull);
    // Across: the fixed end left or right.
    bool row(int r, int k) => r == 0 && k >= 0 && k < 5;
    expect(mountEnd(<(int, int)>[(0, 0), (0, 1)], row), 0);
    expect(mountEnd(<(int, int)>[(0, 3), (0, 4)], row), 1);
    // Three in a line, and a cornered object, which has no such end.
    expect(mountEnd(<(int, int)>[(0, 2), (0, 3), (0, 4)], row), 1);
    expect(mountEnd(<(int, int)>[(0, 0), (0, 1), (1, 1)], row), isNull);
    // Only the diving board, and only straight.
    expect(mountedKinds, <String>{'diving board'});
    for (final s in settings) {
      for (final k in s.kinds.where((KindSpec k) => k.mounted)) {
        expect(k.shapes, isNot(contains(Shape.ell)), reason: k.name);
      }
    }
  });

  test("GEN-050 the honest check takes the owner's board and refuses one "
      'that bridges the pool', () {
    final owner = parseCase(hotel());
    expect(looseMount(owner), isNull);
    expect(mountEndOf(owner, boardOf(hotel())), 1);

    // Across row 2 from the Attic's border to the grid's edge: both ends
    // on the edge.
    final bridging = hotel(
      row2: 'Bb2 B.. Av1 Av1',
      row3: 'C.. C.. A.. A..',
      row4: 'Cb3 Cb3 C.. A..',
    );
    expect(looseMount(parseCase(bridging)), contains('diving board at C2'));
    expect(
      checkShipped(bridging, Tier.tutorial),
      contains('no end on the edge'),
    );

    // Down column 4, rows 2 and 3: the Attic above, the pool below at
    // row 4: fixed at the top, drawn as it is.
    final top = hotel(
      row2: 'Bb2 B.. A.. Av1',
      row3: 'C.. C.. A.. Av1',
      row4: 'Cb3 Cb3 C.. A..',
    );
    expect(looseMount(parseCase(top)), isNull);
    expect(mountEndOf(parseCase(top), boardOf(top)), 0);
  });

  test('GEN-050 every drawn hotel scene lays its diving boards with one end '
      "on the pool's edge", () {
    var boards = 0;
    for (final side in <int>[4, 5, 6, 8, 10]) {
      for (var seed = 0; seed < 60; seed++) {
        final scene = drawScene(
          GenConfig(
            id: 'test-001',
            tier: Tier.easy,
            setting: 'hotel',
            grids: <(int, int)>[(side, side)],
            seed: seed,
          ),
          Random(seed),
        );
        if (scene == null) continue;
        expect(looseMount(scene), isNull, reason: '$side seed $seed');
        for (final group in objectsOf(scene)) {
          final kind = scene.kinds[scene.cells[group.first].kind];
          if (kind.name == 'diving board') boards++;
        }
      }
    }
    // The rule leaves the board its place in the pool.
    expect(boards, greaterThan(10));
  });
}
