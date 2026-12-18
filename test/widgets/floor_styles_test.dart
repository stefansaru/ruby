// Two areas side by side on one floor never share its drawing (owner,
// 2026-12-14, input/22, 23 and 25.jpeg).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart' show floorOf;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/floor_styles.dart';

void main() {
  test('every floor style is drawn', () {
    for (final MapEntry(key: floor, value: n) in floorStyleCounts.entries) {
      for (var s = 0; s < n; s++) {
        final file = File('assets/art/floors/${floorStyleName(floor, s)}.png');
        expect(file.existsSync(), isTrue, reason: file.path);
      }
    }
  });

  test('the first area of a floor keeps its own drawing', () {
    expect(floorStyleName('wood', 0), 'wood');
    expect(floorStyleName('wood', 2), 'wood_3');
  });

  test('no two touching areas of one styled floor share a style, in every '
      'pack case', () {
    var pairs = 0;
    var tooFew = 0;
    for (final pack in <List<String>>[
      ...casePacks.values,
      christmasPackCases,
      catPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final styles = floorStyles(c);
        // A floor with too few drawings for the areas that touch (three
        // stone areas each touching the other two, two stones; 2026-12-18,
        // cat-tutorial-178) cannot keep them all apart.
        if (!floorStylesApart(c)) {
          tooFew++;
          continue;
        }
        for (final x in c.cells) {
          for (final side in Side.values) {
            final n = c.neighbor(x.index, side);
            if (n < 0) continue;
            final a = x.area;
            final b = c.cells[n].area;
            if (a == b) continue;
            final floor = floorOf(c.areas[a].name, c.setting);
            if (floor != floorOf(c.areas[b].name, c.setting)) continue;
            if (!floorStyleCounts.containsKey(floor)) continue;
            pairs++;
            expect(
              styles[a],
              isNot(styles[b]),
              reason:
                  '${c.id}: ${c.areas[a].name} and ${c.areas[b].name} '
                  'on one $floor',
            );
          }
        }
      }
    }
    expect(pairs, greaterThan(1000));
    expect(tooFew, lessThanOrEqualTo(3));
  });

  test('two touching areas in planks run their planks two ways, but where '
      'three touch one another (owner, 2026-12-14, R26-11)', () {
    var pairs = 0;
    final same = <String>[];
    for (final pack in <List<String>>[
      ...casePacks.values,
      christmasPackCases,
      catPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final turns = plankTurns(c);
        bool planks(int a) =>
            plankFloors.contains(floorOf(c.areas[a].name, c.setting));
        for (final x in c.cells) {
          for (final side in <Side>[Side.east, Side.south]) {
            final n = c.neighbor(x.index, side);
            if (n < 0) continue;
            final a = x.area;
            final b = c.cells[n].area;
            if (a == b || !planks(a) || !planks(b)) continue;
            pairs++;
            if (turns[a] == turns[b]) same.add('${c.id} $a $b');
          }
        }
      }
    }
    // ignore: avoid_print
    print('plank pairs: $pairs, same way: ${same.toSet().length}');
    expect(pairs, greaterThan(100));
    expect(same.toSet().length, lessThan(pairs ~/ 20));
  });
}
