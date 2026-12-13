// The squares a grid word of a statement means (owner, 2026-12-14): its
// card, opened from that word on a case, lights them and shows only its
// text.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/grid_words.dart';

void main() {
  final c = parseCase(casePacks['easy']!.first);
  final grid = c.grids.first;

  test('APP-UX-004 a row, a column, the corners and the edge', () {
    expect(gridWordSquares(c, const Is(0, InRow(1)), 'rowcol'), <int>{
      for (final x in c.cells)
        if (x.row == 1) x.index,
    });
    expect(gridWordSquares(c, const Is(0, Not(InCol(2))), 'rowcol'), <int>{
      for (final x in c.cells)
        if (x.col == 2) x.index,
    });
    expect(
      gridWordSquares(c, const Negated(Is(0, GridCorner())), 'corner'),
      hasLength(4),
    );
    expect(
      gridWordSquares(c, const Is(0, OnBorder()), 'edge'),
      hasLength(2 * grid.rows + 2 * grid.cols - 4),
    );
  });

  test('APP-UX-004 nothing for another word, a word not about its '
      'statement, or a statement that is not about one square', () {
    expect(gridWordSquares(c, const Is(0, InRow(1)), 'beside'), isEmpty);
    expect(gridWordSquares(c, const Is(0, OnBorder()), 'rowcol'), isEmpty);
    expect(gridWordSquares(c, const Alone(0), 'corner'), isEmpty);
  });
}
