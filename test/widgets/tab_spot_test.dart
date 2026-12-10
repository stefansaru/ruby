// Where an area's name goes, as squares (owner, 2026-12-09, N5, N6 and the
// campaign's R45; APP-UX-008): under the area's top wall at its top left,
// over objects if need be; on the bottom wall only when the area is one
// square wide and its top square holds an object; never mid-area; down the
// area's column when it does not fit across; off a square where someone
// stands. Pure: shapes drawn as text.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/tab_spot.dart';

/// The place for a name that wants [want] squares across on [map]: one
/// line a row, `#` a bare square of the area, `o` one of its squares with
/// an object, `.` a square of another area, `^` one of another area under
/// whose top wall that area's name hangs; `@` a bare square of the area
/// where someone stands.
TabPlace? placeOn(List<String> map, int want) => tabPlace(
  rows: map.length,
  cols: map.first.length,
  mine: (int r, int k) =>
      r >= 0 &&
      k >= 0 &&
      r < map.length &&
      k < map[r].length &&
      map[r][k] != '.' &&
      map[r][k] != '^',
  bare: (int r, int k) => map[r][k] != 'o',
  fits: (int squares) => squares >= want,
  taken: (int r, int k) => map[r][k] == '@',
  hung: (int r, int k) =>
      r >= 0 &&
      k >= 0 &&
      r < map.length &&
      k < map[r].length &&
      map[r][k] == '^',
);

void main() {
  test("APP-UX-008 input/5: the Playground's name at its top left, under its "
      'top wall, never mid-area; down its column when it does not fit', () {
    // The Playground of cat-normal-003 (B), a swing and a slide in it.
    const playground = <String>[
      '......',
      '...#..',
      '...###',
      '...#o#',
      '..#oo#',
      '..####',
    ];
    expect(placeOn(playground, 1), const TabPlace(1, 3, 1));
    // Two squares: no room across its one top square, so down its column
    // (until 2026-12-09 the first empty run of two, mid-area).
    expect(placeOn(playground, 2), const TabPlace(1, 3, 2, vertical: true));
    expect(placeOn(playground, 5), const TabPlace(1, 3, 5, vertical: true));
    // Fits neither way: cut on the longer, the column of five.
    expect(
      placeOn(playground, 6),
      const TabPlace(1, 3, 5, vertical: true, cut: true),
    );
  });

  test('APP-UX-008 input/8b: over the object at the top left (the sleigh of '
      'the Lane, the postbox of the Post Office), not lower down', () {
    const lane = <String>['oo', '##'];
    expect(placeOn(lane, 1), const TabPlace(0, 0, 1));
    expect(placeOn(lane, 2), const TabPlace(0, 0, 2));
    const office = <String>['oo.', '#o#', '###'];
    expect(placeOn(office, 2), const TabPlace(0, 0, 2));
  });

  test('APP-UX-008 input/8a: one square wide with an object on its top '
      'square, the name stands on the bottom wall; up the column when it '
      'does not fit across', () {
    const tack = <String>['.#', '.o', '.#'];
    // The top square is the area's at (0, 1): bare, so the top left.
    expect(placeOn(tack, 1), const TabPlace(0, 1, 1));
    const saddle = <String>['.o', '.#'];
    expect(placeOn(saddle, 1), const TabPlace(1, 1, 1, low: true));
    expect(
      placeOn(saddle, 2),
      const TabPlace(1, 1, 2, vertical: true, low: true),
    );
    // Wider than one square: the top left, over the object.
    expect(placeOn(<String>['o#', '##'], 1), const TabPlace(0, 0, 1));
  });

  test('APP-UX-008 R45: a flat name over a head goes to the bottom wall, at '
      'its left, when nobody stands there; else it stays', () {
    expect(
      placeOn(<String>['@#', '##'], 1),
      const TabPlace(1, 0, 1, low: true),
    );
    // The bottom row's first square with the wall below: (1, 1).
    expect(
      placeOn(<String>['@##', '.##'], 2),
      const TabPlace(1, 1, 2, low: true),
    );
    // Someone there too: it stays.
    expect(placeOn(<String>['@#', '@#'], 1), const TabPlace(0, 0, 1));
    // One row: the bottom is the top.
    expect(placeOn(<String>['@##'], 1), const TabPlace(0, 0, 1));
    // One wide, an object on top, someone on the bottom: up to the top.
    expect(placeOn(<String>['o', '@'], 1), const TabPlace(0, 0, 1));
  });

  test(
    'APP-UX-008 TODO 297 (owner, 2026-12-10, the solutions of the books): '
    'a name never stands on a wall another name hangs from, so no two tags '
    'are side by side; it stays where it hung, or goes where no name hangs',
    () {
      // The Street over the Shop (case 35 of the English detective book): the
      // find on the Street's top left, the Shop's name hanging under the wall
      // the Street's would stand on.
      expect(placeOn(<String>['@#', '##', '^.'], 1), const TabPlace(0, 0, 1));
      // The wall under the bottom row's first square is free: it stands
      // there; wanting two squares it would reach over the other name, so it
      // stays.
      expect(
        placeOn(<String>['@##', '.##', '..^'], 1),
        const TabPlace(1, 1, 1, low: true),
      );
      expect(
        placeOn(<String>['@##', '.##', '..^'], 2),
        const TabPlace(0, 0, 2),
      );
      // Rule 2, one square wide with an object on top: it hangs over the
      // object instead of standing over the other name.
      expect(placeOn(<String>['o', '#', '^'], 1), const TabPlace(0, 0, 1));
      expect(
        placeOn(<String>['o', '#', '.'], 1),
        const TabPlace(1, 0, 1, low: true),
      );
      expect(placeOn(<String>['o', '@', '^'], 1), const TabPlace(0, 0, 1));
    },
  );

  test("APP-UX-008 a run never crosses another area or the grid's edge; none "
      'for an area with no square', () {
    expect(placeOn(<String>['##.##'], 3), const TabPlace(0, 0, 2, cut: true));
    expect(placeOn(<String>['##.##'], 2), const TabPlace(0, 0, 2));
    expect(placeOn(<String>['...'], 1), isNull);
    expect(
      const TabPlace(1, 1, 2, vertical: true, low: true).squares,
      <(int, int)>[(1, 1), (0, 1)],
    );
  });
}
