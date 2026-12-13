// The ski lift as the board reads it (GEN-103): the line from its pylons
// and chairs, the cable's spans only between consecutive pylons, the chairs
// on alternate cables, the Piste's edge poles along its sides only.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/widgets/ski_lift_paint.dart';

const String _ski = '''
case test-ski-line
setting ski
area S Summit
area P Piste
area C Car Park
kind i block pylon
kind 3 sit ski chair
grid Ski 5 3
S.. Si. S..
S.. P3. S..
S.. Pi. S..
C.. P3. C..
C.. Ci. C..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:2 B=1:4:1 D=1:5:3
''';

void main() {
  final c = parseCase(_ski);
  int at(int r, int k) => c.grids.first.cellAt[r][k];

  test('GEN-103 the lift is read from its pylons and chairs, from the '
      'Summit down', () {
    final line = LiftLine.of(c, 0)!;
    expect(line.down, isTrue);
    expect(line.squares, <int>[for (var r = 0; r < 5; r++) at(r, 1)]);
    expect(line.pylons(c), <int>[at(0, 1), at(2, 1), at(4, 1)]);
  });

  test('GEN-103 the cable is drawn only between consecutive pylons', () {
    final line = LiftLine.of(c, 0)!;
    expect(line.spans(c), <(int, int)>[
      (at(0, 1), at(2, 1)),
      (at(2, 1), at(4, 1)),
    ]);
  });

  test('GEN-103 the chairs take turns on the two cables; a pylon on none', () {
    final line = LiftLine.of(c, 0)!;
    expect(line.sideOf(c, at(1, 1)), 1);
    expect(line.sideOf(c, at(3, 1)), -1);
    expect(line.sideOf(c, at(2, 1)), 0);
  });

  test('GEN-103 no lift where a grid has fewer than two pylons', () {
    final one = parseCase(
      _ski
          .replaceFirst('Si. S..', 'S.. S..')
          .replaceFirst('Pi. S..', 'P.. S..'),
    );
    expect(LiftLine.of(one, 0), isNull);
  });

  test('GEN-103 the Piste has edge poles along its sides, never across its '
      'ends', () {
    final piste = c.areas.indexWhere((a) => a.name == 'Piste');
    final poles = pistePoles(c, 0, piste);
    // Three squares down column 2, two sides each, two poles a side.
    expect(poles, hasLength(12));
    for (final p in poles) {
      expect(p.dx, anyOf(closeTo(1.08, 1e-9), closeTo(1.92, 1e-9)));
      expect(p.dy, inInclusiveRange(1, 4));
    }
  });
}
