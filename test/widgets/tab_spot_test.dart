// Where an area's name goes, as squares (owner, 2026-12-09, N5, N6 and the
// campaign's R45; APP-UX-008): under the area's top wall at its top left,
// over objects if need be; on the bottom wall only when the area is one
// square wide and its top square holds an object; never mid-area; down the
// area's column when it does not fit across; off a square where someone
// stands. Pure: shapes drawn as text.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/tab_spot.dart';

/// The place for a name that wants [want] squares across on [map], and
/// [full] squares at the face's full width (the same when left out): one
/// line a row, `#` a bare square of the area, `o` one of its squares with
/// an object, `.` a square of another area, `^` one of another area under
/// whose top wall that area's name hangs; `@` a bare square of the area
/// where someone stands.
TabPlace? placeOn(List<String> map, int want, {int? full}) => tabPlace(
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
  fitsFull: (int squares) => squares >= (full ?? want),
  taken: (int r, int k) => map[r][k] == '@',
  hung: (int r, int k) =>
      r >= 0 &&
      k >= 0 &&
      r < map.length &&
      k < map[r].length &&
      map[r][k] == '^',
);

void main() {
  test('APP-UX-008 TODO 312 (owner, 2026-12-10, the Cats book): a name at '
      "the face's full width first, on as many squares of the top row as it "
      'needs; on the bottom wall at its left when the top row is too short; '
      'squeezed on the top row only when neither holds it', () {
    // "Living Room" over a wide room: two squares unsqueezed, not one
    // squeezed (cases 3, 4, 7, 9).
    expect(
      placeOn(<String>['####', '####'], 1, full: 2),
      const TabPlace(0, 0, 2),
    );
    // The Cats book's case 8: the Living Room's top row is its one square
    // at column 6 (rows 2 and 3), its lower part three wide: "should go on
    // bottom", the bottom wall's left, two squares at full width.
    const living = <String>['..#', '..#', '###', '###'];
    expect(placeOn(living, 1, full: 2), const TabPlace(3, 0, 2, low: true));
    // Case 11: the Orchard's top square holds an apple tree and is alone
    // in its row; "in the bottom left part of the orchard".
    const orchard = <String>['..o', '.##', '###'];
    expect(placeOn(orchard, 1, full: 2), const TabPlace(2, 0, 2, low: true));
    // No row holds it whole: squeezed on the top row, as before.
    expect(
      placeOn(<String>['..#', '..#'], 1, full: 2),
      const TabPlace(0, 2, 1),
    );
    // The bottom wall taken by somebody, or by another name hanging under
    // it: squeezed on the top row.
    expect(
      placeOn(<String>['..#', '..#', '###', '@##'], 1, full: 2),
      const TabPlace(0, 2, 1),
    );
    expect(
      placeOn(<String>['..#', '..#', '###', '^^^'], 1, full: 2),
      const TabPlace(0, 2, 1),
    );
    // A name that fits one square whole stays at the top left.
    expect(placeOn(living, 1), const TabPlace(0, 2, 1));
  });

  test("APP-UX-008 input/5: the Playground's name at its top left, under its "
      'top wall, never mid-area; on its bottom wall when its one top square '
      'is too short (2026-12-10, TODO 312); down its column when neither '
      'holds it', () {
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
    // Two squares: no room across its one top square, so on the bottom
    // wall at its left, (5, 2) (owner, 2026-12-10, TODO 312; down its
    // column from 2026-12-09 until then, and before that the first empty
    // run of two, mid-area).
    expect(placeOn(playground, 2), const TabPlace(5, 2, 2, low: true));
    // Five squares: the bottom row holds four, so down its column.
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
      'its left, when nobody stands there; else to a free corner (rule 6, '
      'owner 2026-12-13)', () {
    expect(
      placeOn(<String>['@#', '##'], 1),
      const TabPlace(1, 0, 1, low: true),
    );
    // The bottom row's first square with the wall below: (1, 1).
    expect(
      placeOn(<String>['@##', '.##'], 2),
      const TabPlace(1, 1, 2, low: true),
    );
    // Someone there too: the top right (rule 6); it stayed until
    // 2026-12-13.
    expect(
      placeOn(<String>['@#', '@#'], 1),
      const TabPlace(0, 1, 1, right: true),
    );
    // One row: the bottom is the top; the top right.
    expect(placeOn(<String>['@##'], 1), const TabPlace(0, 2, 1, right: true));
    // Every corner taken: it stays.
    expect(placeOn(<String>['@@'], 1), const TabPlace(0, 0, 1));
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
      // It stayed until 2026-12-13; now the top right, a free corner (rule
      // 6).
      expect(
        placeOn(<String>['@#', '##', '^.'], 1),
        const TabPlace(0, 1, 1, right: true),
      );
      // The wall under the bottom row's first square is free: it stands
      // there; wanting two squares it would reach over the other name, so it
      // stays.
      expect(
        placeOn(<String>['@##', '.##', '..^'], 1),
        const TabPlace(1, 1, 1, low: true),
      );
      expect(
        placeOn(<String>['@##', '.##', '..^'], 2),
        const TabPlace(0, 1, 2, right: true),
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
