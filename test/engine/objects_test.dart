// Long objects: which squares are one object, and what that means for
// someone who is on it.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lesson.dart' show lessonSquare;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';

import '../support/oracle.dart';

/// The farm of the owner's screenshot (2026-12-01): a tractor on A3 and
/// A4, a bed on B1 and B2. A second tractor on D1 and a sofa round the
/// corner C3, C4, D4 are added for the other cases of the rule.
const String farm = '''
case x
title X
setting farm
area H House
area Y Yard
area F Field
kind a sit tractor
kind b sit bed
kind c sit stool
kind s sit two-seat sofa
grid Farm 4 4
H.. Hb1 Hc. Ha.
H.. Hb1 H.. H..
Ya2 Y.. Fs3 F..
Ya2 Y.. Fs3 Fs3
open Farm 2 1 S door
person A Adam m
person B Bea f
person C Carl m
victim V Viola f
clue A is on a
clue B is on b
clue C is in F
solution A=1:3:1 B=1:1:2 C=1:4:3 V=1:2:4
''';

void main() {
  final c = parseCase(farm);
  int at(String square) => lessonSquare(c, square);
  int kind(String name) => c.kinds.indexWhere((ObjectKind k) => k.name == name);

  test('GEN-046 the squares of one object are found', () {
    final groups = objectsOf(c);
    List<String> names(List<int> g) => <String>[
      for (final x in g) c.cellLabel(x),
    ];
    expect(groups.map(names), <List<String>>[
      <String>['B1', 'B2'],
      <String>['C1'],
      <String>['D1'],
      <String>['A3', 'A4'],
      <String>['C3', 'C4', 'D4'],
    ]);
    expect(c.sameObject(at('A3'), at('A4')), isTrue);
    expect(c.sameObject(at('A3'), at('D1')), isFalse);
    expect(c.sameObject(at('A1'), at('A2')), isFalse, reason: 'bare floor');
    expect(inLine(c, groups.last), isFalse);
  });

  test('GEN-047 someone on a tractor is not beside that tractor', () {
    final beside = BesideKind(kind('tractor'));
    // Owner, 2026-12-01: Adam on A4 was "beside a tractor", its A3.
    expect(beside.test(c, at('A4')), isFalse);
    expect(beside.test(c, at('A3')), isFalse);
    // Next to it, in the Yard: beside.
    expect(beside.test(c, at('B3')), isTrue);
    expect(beside.test(c, at('B4')), isTrue);
    // Across the wall to the House: not beside.
    expect(beside.test(c, at('A2')), isFalse);
    // The sofa round the corner: on any of its squares, not beside it;
    // in its hollow, it is on two sides.
    final sofa = BesideKind(kind('two-seat sofa'));
    for (final on in <String>['C3', 'C4', 'D4']) {
      expect(sofa.test(c, at(on)), isFalse, reason: on);
    }
    expect(
      BesideKind(kind('two-seat sofa'), exactly: 2).test(c, at('D3')),
      isTrue,
    );
  });

  test('GEN-047 someone on an object does not see it or have it in their '
      'row, and looks over it', () {
    final seesTractor = Sees(kind('tractor'));
    final seesBed = Sees(kind('bed'));
    // On the bed's B2: the bed is not seen. Looking down through no door:
    // nothing. On B1, looking right, the stool is the first object.
    expect(seesBed.test(c, at('B1')), isFalse);
    expect(seesBed.test(c, at('B2')), isFalse);
    expect(Sees(kind('stool')).test(c, at('B1')), isTrue);
    // From the bed's top the view down passes over the bed itself; a wall
    // without an opening then stops it.
    expect(seesTractor.test(c, at('B1')), isFalse);
    // On the tractor's A4, looking up: over A3 (the tractor itself),
    // through the door to A2 and A1: no tractor is seen.
    expect(seesTractor.test(c, at('A4')), isFalse);
    // Beside the bed, the bed is seen.
    expect(seesBed.test(c, at('A1')), isTrue);
    // In the column: the tractor's own other square does not count...
    final inColumn = LineHas(kind('tractor'), row: false);
    expect(inColumn.test(c, at('A4')), isFalse);
    expect(inColumn.test(c, at('A3')), isFalse);
    // ...but for someone above it in the same column it does.
    expect(inColumn.test(c, at('A1')), isTrue);
    // Another tractor counts: D1 is in row 1 with nobody's own tractor.
    expect(LineHas(kind('tractor'), row: true).test(c, at('A1')), isTrue);
  });

  test('GEN-066 whoever is on a rug has no rug in their column, even with '
      'another rug further along it', () {
    // input/problem54 (2026-12-03): "Not on it; say so".
    const rugs = '''
case x
title X
setting home
area A Hall
area B Kitchen
kind r sit round rug
kind c sit stool
grid Home 3 3
Ar. A.. B..
Ar. Ac. B..
A.. A.. Br.
person A Anna f
person B Bea f
victim V Vince m
clue A is in B
clue B is in A
solution A=1:3:3 B=1:1:2 V=1:2:1
''';
    final h = parseCase(rugs);
    int sq(String s) => lessonSquare(h, s);
    int k(String name) => h.kinds.indexWhere((ObjectKind o) => o.name == name);
    final column = LineHas(k('round rug'), row: false);
    final row = LineHas(k('round rug'), row: true);
    // Two rugs in column A, A1 and A2: on either, no rug in the column.
    expect(column.test(h, sq('A1')), isFalse);
    expect(column.test(h, sq('A2')), isFalse);
    // Below them, off the rugs: a rug in the column.
    expect(column.test(h, sq('A3')), isTrue);
    // Across the wall too: walls do not matter in a line. C3 is on a rug,
    // so row 3 holds no rug for it; A3 has the rug on C3 in its row.
    expect(row.test(h, sq('C3')), isFalse);
    expect(row.test(h, sq('A3')), isTrue);
    expect(row.test(h, sq('B1')), isTrue);
    // The stool's own: on the stool, no stool in the row.
    expect(LineHas(k('stool'), row: true).test(h, sq('B2')), isFalse);
    expect(LineHas(k('stool'), row: true).test(h, sq('A2')), isTrue);
    // The second witness agrees on every square.
    final oracle = Oracle(rugs);
    for (final (line, test) in <(String, CellTest)>[
      ('line col r', column),
      ('line row r', row),
      ('line row c', LineHas(k('stool'), row: true)),
    ]) {
      final asked = oracle.squareTest(line.split(' '));
      for (final x in h.cells) {
        expect(
          test.test(h, x.index),
          asked((x.grid, x.row, x.col)),
          reason: '$line at ${h.cellLabel(x.index)}',
        );
      }
    }
  });

  test('GEN-047 GEN-066 the second witness reads the rule the same way on '
      'every square', () {
    final oracle = Oracle(farm);
    for (final (line, test) in <(String, CellTest)>[
      ('beside a', BesideKind(kind('tractor'))),
      ('beside s', BesideKind(kind('two-seat sofa'))),
      ('beside s x2', BesideKind(kind('two-seat sofa'), exactly: 2)),
      ('beside b', BesideKind(kind('bed'))),
      ('sees a', Sees(kind('tractor'))),
      ('sees b', Sees(kind('bed'))),
      ('sees s', Sees(kind('two-seat sofa'))),
      ('line row a', LineHas(kind('tractor'), row: true)),
      ('line col a', LineHas(kind('tractor'), row: false)),
      ('line row s', LineHas(kind('two-seat sofa'), row: true)),
      ('line col s', LineHas(kind('two-seat sofa'), row: false)),
    ]) {
      final asked = oracle.squareTest(line.split(' '));
      for (final x in c.cells) {
        expect(
          test.test(c, x.index),
          asked((x.grid, x.row, x.col)),
          reason: '$line at ${c.cellLabel(x.index)}',
        );
      }
    }
  });
}
