// The squares a grid word of a statement means (owner, 2026-12-14): its
// card, opened from that word on a case, lights them and shows only its
// text.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/grid_words.dart';
import 'package:ruby/engine/model.dart';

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

  // A kitchen and a garden, a door between them at row 1 and two windows
  // on the outer walls, west at row 3 and east at row 2 (owner, 2026-12-18: "For windows please
  // highlight windows and their squares in front of each. Similar for
  // doors, highlight them and what is in front of each").
  final home = parseCase('''
case openings
setting home
area K Kitchen
area G Garden
grid Home 3 3
K.. G.. G..
K.. G.. G..
K.. G.. G..
open Home 1 1 E door closed
open Home 3 1 W window
open Home 2 3 E window
person A Anna f
silent V Vera f
clue A is front door''');

  test('APP-UX-004 "window" of "in front of a window" means every window '
      'and the squares in front of each; "door" every door, open or closed, '
      'with a square on each side of a door between two squares', () {
    final windows = openingWordLit(
      home,
      const Is(0, FrontOf(door: false)),
      'window',
    );
    expect(windows.openings, hasLength(2));
    expect(windows.openings.every((Opening o) => !o.isDoor), isTrue);
    // A3 and C2, each on an outer wall: one square each.
    expect(windows.squares, <int>{6, 5});
    final doors = openingWordLit(
      home,
      const Negated(Is(0, Not(FrontOf(door: true)))),
      'door',
    );
    expect(doors.openings.single.isDoor, isTrue);
    expect(doors.openings.single.closed, isTrue);
    // A1 and B1, both sides of the door.
    expect(doors.squares, <int>{0, 1});
    // Exactly the squares the clue counts.
    for (final x in home.cells) {
      expect(
        doors.squares.contains(x.index),
        const FrontOf(door: true).test(home, x.index),
      );
      expect(
        windows.squares.contains(x.index),
        const FrontOf(door: false).test(home, x.index),
      );
    }
    for (final clue in <Clue>[
      const OnlyOne(0, FrontOf(door: true)),
      const AllOthers(0, FrontOf(door: true)),
      const Count(FrontOf(door: true), 1),
    ]) {
      expect(openingWordLit(home, clue, 'door').squares, <int>{0, 1});
    }
  });

  test('APP-UX-004 no openings lit for another word, the other opening, or a '
      'statement not in front of one', () {
    const door = Is(0, FrontOf(door: true));
    expect(openingWordLit(home, door, 'window').openings, isEmpty);
    expect(openingWordLit(home, door, 'front').squares, isEmpty);
    expect(
      openingWordLit(home, const Is(0, InRow(1)), 'door').openings,
      isEmpty,
    );
    expect(openingWordLit(home, const Alone(0), 'window').squares, isEmpty);
  });
}
