// The big backed objects stand with their back on a wall (GEN-079 as
// amended on the night of 2026-12-10), on every case the generator made;
// the frozen book cases (GEN-085) are from before and are left out.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';

void main() {
  test('GEN-079 every bed, sofa, piano, bathtub, worktop, berth, paired '
      'seat, bar counter and console of a generated case has a wall along '
      'its back: above it lying or on one square (or beside a one-square '
      'one), beside it along its length standing', () {
    var seen = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      catPackCases,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        if (c.id.startsWith('book-')) continue;
        for (final group in objectsOf(c)) {
          final first = c.cells[group.first];
          final name = c.kinds[first.kind].name;
          if (!wallBackedKinds.contains(name)) continue;
          final rows = group.map((x) => c.cells[x].row).toSet();
          final cols = group.map((x) => c.cells[x].col).toSet();
          if (rows.length > 1 && cols.length > 1) continue; // A corner.
          seen++;
          bool wall(int cell, Side side) {
            final n = c.neighbor(cell, side);
            return n < 0 || c.cells[n].area != first.area;
          }

          final above = group.every((x) => wall(x, Side.north));
          final left = group.every((x) => wall(x, Side.west));
          final right = group.every((x) => wall(x, Side.east));
          final ok = rows.length == 1
              ? above || (group.length == 1 && (left || right))
              : left || right;
          expect(
            ok,
            isTrue,
            reason:
                '${c.id}: the $name at ${c.cellLabel(first.index)} '
                'with its back to the room',
          );
        }
      }
    }
    expect(seen, greaterThan(500));
  });
}
