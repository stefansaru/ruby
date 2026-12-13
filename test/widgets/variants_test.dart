// Which drawing each object is shown with (APP-UX-013), as amended by the
// owner's rulings of 2026-12-02 on the map viewers' report: a kind whose
// second drawing contradicts its room shows only its first there ("indoor
// rooms use ONLY the long bench's first drawing"), and touching one-square
// objects of a kind always differ.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A train of four by four: three control desks apart in the Engine, three
/// side by side in First Class (TODO 228: the desk has three drawings).
const String threeDesks = '''
case test-desks
title The Three Desks
setting train
area E Engine
area F First Class
kind i block control desk
grid Train 4 4
Ei. E.. Ei. E..
E.. E.. E.. Ei.
Fi. Fi. Fi. F..
F.. F.. F.. F..
person A Anna f
person B Ben m
person E Eli m
victim V Vera f
clue A is in E
clue B is row 2
clue E is row 3
solution A=1:1:2 B=1:2:1 E=1:3:4 V=1:4:3
''';

/// A home of four by four: two long benches lying across in the area
/// [benches] is in ("Hall" indoors or "Garden" outdoors), three stools side
/// by side along the bottom in the other.
String twoBenches(String benches, String stools) =>
    '''
case test-variants
title The Two Benches
setting home
area H $benches
area G $stools
kind i sit long bench
kind c sit stool
grid Home 4 4
Hi1 Hi1 Hi1 G..
H.. H.. H.. G..
Hi2 Hi2 Hi2 G..
Gc. Gc. Gc. G..
person A Anna f
person B Ben m
person E Eli m
victim V Vera f
clue A is in H
clue B is row 3
clue E is row 4
solution A=1:1:2 B=1:3:4 E=1:4:3 V=1:2:1
''';

void main() {
  test('APP-UX-013 indoors a long bench is always its first drawing, the '
      'wooden bench; outdoors the two alternate', () {
    final hall = parseCase(twoBenches('Hall', 'Garden'));
    int at(CaseDef c, int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
    final inside = variantsOf(hall);
    expect(inside[at(hall, 1, 1)], 0);
    expect(inside[at(hall, 3, 1)], 0);
    final garden = parseCase(twoBenches('Garden', 'Hall'));
    final outside = variantsOf(garden);
    expect(outside[at(garden, 1, 1)], 0);
    expect(outside[at(garden, 3, 1)], 1);
  });

  test('APP-UX-013 one-square objects of a kind side by side always differ, '
      'whatever order they come in', () {
    final c = parseCase(twoBenches('Hall', 'Garden'));
    int at(int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
    final v = variantsOf(c);
    // Until 2026-12-02 the third stool came between two of both drawings.
    expect(<int?>[v[at(4, 1)], v[at(4, 2)], v[at(4, 3)]], <int>[0, 1, 0]);
  });

  test('APP-UX-013 a one-square kind drawn three times takes all three in '
      'a room, and touching ones still differ (TODO 228)', () {
    expect(drawingsOfOne('control desk'), 3);
    expect(drawingsOfOne('stool'), 2);
    final c = parseCase(threeDesks);
    int at(int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
    final v = variantsOf(c);
    // Apart in the Engine: 0, 1, 2 in reading order.
    expect(<int?>[v[at(1, 1)], v[at(1, 3)], v[at(2, 4)]], <int>[0, 1, 2]);
    // Side by side in First Class: a chessboard from the first.
    expect(<int?>[v[at(3, 1)], v[at(3, 2)], v[at(3, 3)]], <int>[0, 1, 0]);
    expect(variantsOf(c), v);
  });

  test('APP-UX-013 in every shipped case no two touching objects drawn '
      'alike share a drawing', () {
    var pairs = 0;
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      final v = variantsOf(c);
      final groups = objectsOf(c);
      final groupOf = <int, List<int>>{
        for (final g in groups)
          for (final x in g) x: g,
      };
      for (final a in groups) {
        if (a.length != 1) continue;
        for (final s in Side.values) {
          final next = c.neighbor(a.first, s);
          if (next < 0 || next < a.first) continue;
          final b = groupOf[next];
          if (b == null || b.length != 1) continue;
          if (c.cells[next].kind != c.cells[a.first].kind) continue;
          // The train seats show one drawing, it and its mirror in turn
          // (owner, 2026-12-13, B-19 option B; `facingPairKinds`): two side
          // by side in a row face each other, rulings_1213_test.
          if (facingPairKinds.contains(c.kinds[c.cells[next].kind].name)) {
            continue;
          }
          pairs++;
          expect(
            v[a.first],
            isNot(v[b.first]),
            reason: '${c.id} ${c.cellLabel(next)}',
          );
        }
      }
    }
    // Trees beside trees, hay bales beside hay bales: the packs hold many.
    expect(pairs, greaterThan(50));
  });

  test('APP-UX-013 the long bench is drawn 0.45 of a square deep, its '
      'length unchanged; every other long object 0.95 (owner, 2026-12-06: '
      '"Keep, draw it thinner")', () {
    expect(drawnDepth, <String, double>{'long bench': 0.45});
    for (final e in drawnDepth.entries) {
      // A straight long object only: a corner one keeps its square block.
      expect(objectShapes(e.key).every((Shape s) => s != Shape.ell), isTrue);
      expect(e.value, inExclusiveRange(0, 0.95));
    }
  });

  test('APP-UX-013 every chair of a ski lift shows the same drawing (owner, '
      '2026-12-14, input/ski_chairs_summit.png)', () {
    var seen = 0;
    for (final text in <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      final v = variantsOf(c);
      for (final MapEntry(key: first, value: pick) in v.entries) {
        if (c.kinds[c.cells[first].kind].name != 'ski chair') continue;
        expect(pick, 0, reason: c.id);
        seen++;
      }
    }
    expect(seen, greaterThan(1));
  });
}
