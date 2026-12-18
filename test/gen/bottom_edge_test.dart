// No window or door on the board's bottom edge (GEN-107; owner, 2026-12-18,
// "No openings there"): the edge has no wall since that day, so an opening
// there would be drawn nowhere, yet a statement could use it.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/openings.dart';
import 'package:ruby/gen/gen_check.dart';

void main() {
  test("GEN-107 no case of any pack has a window or a door on the board's "
      'bottom edge', () {
    var cases = 0;
    var southWindows = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      catPackCases,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        cases++;
        expect(bottomOpening(c), isNull, reason: c.id);
        for (final o in c.openings) {
          expect(bottomEdge(c, o.cell, o.side), isFalse, reason: c.id);
          // A south window inside the board (onto a yard) is still allowed.
          if (!o.isDoor && o.side == Side.south) southWindows++;
        }
      }
    }
    expect(cases, 3600);
    expect(southWindows, greaterThan(0));
  });

  test('GEN-107 bottomEdge is the south side of a square with nothing under '
      'it, and checkShipped names an opening there', () {
    final c = parseCase(casePacks['easy']!.first);
    final last = c.cells.lastWhere((Cell x) => x.grid == 0);
    expect(bottomEdge(c, last.index, Side.south), isTrue);
    expect(bottomEdge(c, last.index, Side.north), isFalse);
    final top = c.cells.first;
    expect(bottomEdge(c, top.index, Side.south), c.grids[0].rows == 1);
    final moved = c.copyWith(
      openings: <Opening>[Opening(last.index, Side.south, isDoor: false)],
    );
    expect(bottomOpening(moved), contains('bottom edge'));
  });
}
