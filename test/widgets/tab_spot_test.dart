// Where an area's name goes, as squares (owner, 2026-12-08, input/5,
// "prefer empty squares", and the same night "under the area's own wall";
// APP-UX-008): the first run, top to bottom and left to right, of the
// area's squares in one row with no object and the area's wall above each;
// else the first with no object; else the first over objects; else none.
// Pure: shapes drawn as text.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/tab_spot.dart';

/// The spot for a name of [want] squares on [map]: one line a row, `#` a
/// bare square of the area, `o` one of its squares with an object, `.` a
/// square of another area.
TabSpot? spotOn(List<String> map, int want) => tabSpot(
  rows: map.length,
  cols: map.first.length,
  want: want,
  mine: (int r, int k) =>
      r >= 0 && k >= 0 && r < map.length && k < map[r].length && map[r][k] != '.',
  bare: (int r, int k) => map[r][k] == '#',
);

void main() {
  test("APP-UX-008 input/5: the Playground's third row, not its one square "
      'under the top wall', () {
    // The Playground of cat-normal-003 (B), a swing and a slide in it.
    const playground = <String>[
      '......',
      '...#..',
      '...###',
      '...#o#',
      '..#oo#',
      '..####',
    ];
    expect(spotOn(playground, 1), (1, 3, 1));
    // Two squares: under the wall of the Rose Garden, not mid-area.
    expect(spotOn(playground, 2), (2, 4, 2));
    expect(spotOn(playground, 3), (2, 3, 3));
    expect(spotOn(playground, 4), (5, 2, 4));
  });

  test('APP-UX-008 a bare run comes before one over objects, wherever it is; '
      'top to bottom, then left to right', () {
    const map = <String>['oo##.', '#o###', '#####'];
    expect(spotOn(map, 2), (0, 2, 2));
    expect(spotOn(map, 3), (1, 2, 3));
    expect(spotOn(map, 4), (2, 0, 4));
    expect(spotOn(map, 5), (2, 0, 5));
  });

  test("APP-UX-008 an empty run under the area's own wall comes before an "
      'earlier one mid-area (owner, 2026-12-08, night)', () {
    const map = <String>['o#..', '##..', '####'];
    expect(spotOn(map, 2), (2, 2, 2));
    // With no empty run under the wall, the first empty one.
    expect(spotOn(<String>['o#', '##'], 2), (1, 0, 2));
  });

  test('APP-UX-008 over objects only when no bare run is long enough', () {
    const map = <String>['#oo#', '.o#.'];
    expect(spotOn(map, 3), (0, 0, 3));
    expect(spotOn(map, 4), (0, 0, 4));
    expect(spotOn(map, 2), (0, 0, 2));
    // Every run of two crosses an object: the first, top left.
    expect(spotOn(<String>['o#o', '#o#'], 2), (0, 0, 2));
  });

  test("APP-UX-008 a run never crosses another area or the grid's edge; none "
      'when no row is long enough', () {
    const column = <String>['.#.', '.#.', '.#.'];
    expect(spotOn(column, 1), (0, 1, 1));
    expect(spotOn(column, 2), isNull);
    // Split by another area: two runs of two, not one of four.
    expect(spotOn(<String>['##.##'], 3), isNull);
    expect(spotOn(<String>['##.##'], 2), (0, 0, 2));
    expect(spotOn(<String>['##'], 3), isNull);
    expect(spotOn(<String>['##'], 0), isNull);
  });
}
