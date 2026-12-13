// The swimmers (owner, 2026-12-13: "people in the water bob up and down
// slowly, as floating, with small circular ripples around the head (each
// out of step)") and the reflections only over water (owner, 2026-12-14,
// input/boat_reflection.png: "Boat should have no reflection if adjacent
// squares underneath it are not water or outside the grid").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/widgets/board_life.dart';

/// A forest lake over the Path: a rowing boat on row 2 above the Path, a
/// canoe in the middle of the lake, a swimmer on row 1 and one on the last
/// row of the lake's column 4, which runs to the board's foot.
const String _lake = '''
case test-swimmers
setting camp
area A Lake
area B Path
kind b sit rowing boat
kind a sit canoe
grid Camp 4 4
A.. A.. A.. A..
Ab1 Ab1 A.. A..
B.. B.. A.. A..
B.. B.. B.. A..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:1:3 B=1:3:1 V=1:4:4
''';

void main() {
  final c = parseCase(_lake);
  int at(int row, int col) =>
      c.cells.firstWhere((x) => x.row == row && x.col == col).index;

  test('APP-UX-020 a person in the water with nothing under it swims; one '
      'on a float or on land does not', () {
    expect(swims(c, at(0, 2)), isTrue);
    expect(swims(c, at(3, 3)), isTrue);
    expect(swims(c, at(1, 0)), isFalse, reason: 'on the boat');
    expect(swims(c, at(2, 0)), isFalse, reason: 'on the Path');
  });

  test('APP-UX-020 a swimmer bobs slowly, one art pixel, each out of step; '
      'still with motion off', () {
    expect(swimBobAt(5, null), 0);
    final a = <int>[];
    final b = <int>[];
    for (var k = 0; k < 200; k++) {
      final t = k * 0.1;
      final x = swimBobAt(at(0, 2), t);
      expect(x.abs(), lessThanOrEqualTo(1));
      a.add(x);
      b.add(swimBobAt(at(3, 3), t));
    }
    expect(a.toSet(), containsAll(<int>[-1, 1]), reason: 'it moves');
    expect(a, isNot(b), reason: 'out of step');
    // Slower than a float's bob.
    expect(swimBobPeriod, greaterThan(bobPeriod));
  });

  test('APP-UX-020 the ripples spread in steps and fade; one still ring '
      'with motion off', () {
    expect(ripplesAt(3, null), hasLength(1));
    final seen = <double>{};
    for (var k = 0; k < 100; k++) {
      final rings = ripplesAt(3, k * 0.05);
      expect(rings, hasLength(2));
      for (final (spread, alpha) in rings) {
        expect(spread, inInclusiveRange(0, 1));
        expect(alpha, inInclusiveRange(0, 1));
        seen.add(spread);
      }
    }
    expect(seen, hasLength(rippleFrames));
  });

  test('APP-UX-038 a reflection only over water: none above land, none on '
      "the board's last row", () {
    // The rowing boat on row 2 above the Path: no reflection.
    expect(floorBelow(c, <int>[at(1, 0), at(1, 1)], 'water'), isFalse);
    // A swimmer on row 1 above the lake: reflected.
    expect(floorBelow(c, <int>[at(0, 2)], 'water'), isTrue);
    // The last row: nothing below, no reflection.
    expect(floorBelow(c, <int>[at(3, 3)], 'water'), isFalse);
  });
}
