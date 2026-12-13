/// Where on its area an area's name goes, as squares (APP-UX-008). Pure:
/// no Flutter and no words; the tab's painter measures the name and asks
/// here for the squares.
library;

/// Where the tab of an area's name goes: the square where it meets its
/// wall ([row], [col]), how many squares it runs along ([length]), and how.
///
/// - Flat and hanging (neither [vertical] nor [low]): at the top of the
///   squares (row, col) to (row, col + length - 1), from the area's top
///   wall.
/// - Flat and standing ([low]): at the bottom of those squares, on the
///   area's bottom wall.
/// - [vertical]: down the area's column from the top of (row, col) to the
///   bottom of (row + length - 1, col), along the left of the squares;
///   with [low], up from the bottom of (row, col) to the top of
///   (row - length + 1, col), its end on the area's bottom wall.
/// - [cut]: the name does not hold there whole and is cut with an
///   ellipsis (no spot of the rule holds it).
/// - [right]: at the area's right-hand corner: a flat tab ends at the right
///   of its last square, a vertical one runs down (or up) the right of its
///   column (rule 6).
class TabPlace {
  const TabPlace(
    this.row,
    this.col,
    this.length, {
    this.vertical = false,
    this.low = false,
    this.cut = false,
    this.right = false,
  });

  final int row;
  final int col;
  final int length;
  final bool vertical;
  final bool low;
  final bool cut;
  final bool right;

  /// The squares under the tab, as (row, column).
  List<(int, int)> get squares => <(int, int)>[
    for (var i = 0; i < length; i++)
      if (!vertical) (row, col + i) else (low ? row - i : row + i, col),
  ];

  @override
  bool operator ==(Object other) =>
      other is TabPlace &&
      other.row == row &&
      other.col == col &&
      other.length == length &&
      other.vertical == vertical &&
      other.low == low &&
      other.cut == cut &&
      other.right == right;

  @override
  int get hashCode => Object.hash(row, col, length, vertical, low, cut, right);

  @override
  String toString() =>
      'TabPlace($row, $col, $length'
      '${vertical ? ', vertical' : ''}${low ? ', low' : ''}'
      '${cut ? ', cut' : ''}${right ? ', right' : ''})';
}

/// Where the name of one area goes (owner, 2026-12-09, N5 and N6, and the
/// campaign's R45; APP-UX-008):
///
/// 1. **Under the area's top wall, at its top left**: the first square of
///    the area, top to bottom and left to right, the tab hanging from the
///    wall above it and running right along the area's squares of that
///    row, over objects if need be (a tab is see-through), **at the
///    face's full width** ([fitsFull]; owner, 2026-12-10, TODO 312: "Living
///    Room" and "Bathroom" squeezed onto one square while the row had room
///    "look narrower"; until then the fewest squares that held the name,
///    squeezed down to 60%).
/// 1b. **When that row is too short for the full width, the tab stands on
///    the area's bottom wall at its left**, the lowest row's first square
///    from the left with the area's wall below it, when the full name fits
///    there (owner, 2026-12-10, ruled "Full width first, then the bottom
///    wall": the Cats book's case 8, the Living Room's one top square at
///    column 6, "should go on bottom"; case 11, the Orchard "in the bottom
///    left part of the orchard"). Only then squeezed on the top row.
/// 2. **On the bottom wall only when the area is one square wide and its
///    top square holds an object**: the tab stands on the bottom wall of
///    its lowest square.
/// 3. **Never mid-area.**
/// 4. **A name that does not fit across runs down the area's column**
///    ([TabPlace.vertical]): from the top-left square down (or, on the
///    bottom wall of rule 2, up from it), instead of being cut. Only when
///    it fits neither way is it cut, on whichever of the two is longer.
/// 5. **Off a square where someone stands** (R45): a flat tab hanging
///    over a square in [taken] goes to the area's bottom wall, at its
///    lowest row's left (the first square from the left with the area's
///    wall below it), when the whole name fits there, nobody stands under
///    it and no other area's name hangs from that wall ([hung]: owner,
///    2026-12-10, TODO 297, the solutions of the books: "Street" stood on
///    the wall over the hanging "Shop", "We should avoid having adjacent
///    labels, even in the solution"); else it stays. A tab of rule 2
///    likewise goes up to the top-left square, and stands on its bottom
///    wall only where no other name hangs from it.
/// 6. **A tab that would still cover a head moves to a free corner of its
///    area** (owner, 2026-12-13: "an area tab that would cover a head moves
///    to a free corner of its area"; the audit of the walls build r4 found
///    "Reading Nook", "Playground", "Platform 1" and "Platform 2" over a
///    head, vertical tabs and a flat one with no bottom wall free): flat at
///    the top left, the bottom left, the top right, the bottom right, then
///    down (or up) a column at each of the four corners, the first whose
///    squares nobody stands on and beside no other area's name (standing
///    on a bottom wall no other name hangs from; hanging at a right-hand
///    corner with no other name hanging just past it). With no corner free
///    it stays.
///
/// [mine] says whether the square at row `r`, column `k` (from 0) is the
/// area's (false off the grid); [bare] whether it holds no object (asked
/// only of the area's own squares); [fits] whether the whole name holds on
/// that many squares side by side (set narrower if need be, never under
/// the caller's floor: 80% of the face since 2026-12-10, TODO 335; a name
/// that holds nowhere at that width goes on to the next place), [fitsFull]
/// whether it holds there at the face's full width (the same as [fits]
/// when left out); [taken]
/// whether somebody stands on a square; [hung] whether another area's name
/// hangs under the top wall of a square (the first square of that area,
/// top to bottom and left to right; false off the grid). [rows] and [cols]
/// are the grid's size. Null when the area has no square on the grid.
///
/// Until 2026-12-09 (from 2026-12-08, input/5, "prefer empty squares") the
/// first run of empty squares under the area's top wall came first, then
/// any empty run, then one over objects, wherever in the area it was
/// (docs/History.md).
TabPlace? tabPlace({
  required int rows,
  required int cols,
  required bool Function(int r, int k) mine,
  required bool Function(int r, int k) bare,
  required bool Function(int squares) fits,
  bool Function(int squares)? fitsFull,
  bool Function(int r, int k)? taken,
  bool Function(int r, int k)? hung,
}) {
  final first = _firstPlace(
    rows: rows,
    cols: cols,
    mine: mine,
    bare: bare,
    fits: fits,
    fitsFull: fitsFull,
    taken: taken,
    hung: hung,
  );
  if (first == null || taken == null) return first;
  bool clear(TabPlace p) => !p.squares.any(((int, int) s) => taken(s.$1, s.$2));
  if (clear(first)) return first;
  // Rule 6: a free corner.
  // Never beside another area's name (TODO 297): standing on a wall
  // another name hangs from, or hanging at a right-hand corner with the
  // next square along the first of another area, whose name hangs there.
  bool alone(TabPlace p) {
    if (hung == null) return true;
    if (p.low && !p.vertical) {
      return !p.squares.any(((int, int) s) => hung(s.$1 + 1, s.$2));
    }
    if (!p.right || p.low) return true;
    return p.vertical
        ? !hung(p.row, p.col + 1)
        : !hung(p.row, p.col + p.length);
  }

  for (final p in _corners(rows, cols, mine, fits)) {
    if (clear(p) && alone(p)) return p;
  }
  return first;
}

/// The places at the four corners of the area that hold its name (set
/// narrower if need be, never cut), in the order of rule 6.
List<TabPlace> _corners(
  int rows,
  int cols,
  bool Function(int r, int k) mine,
  bool Function(int squares) fits,
) {
  int? least(int most) {
    for (var i = 1; i <= most; i++) {
      if (fits(i)) return i;
    }
    return null;
  }

  // The area's top row and its bottom-wall row (the lowest square with
  // the area's wall below it), and their first and last squares.
  int? top;
  for (var r = 0; r < rows && top == null; r++) {
    for (var k = 0; k < cols; k++) {
      if (mine(r, k)) {
        top = r;
        break;
      }
    }
  }
  if (top == null) return const <TabPlace>[];
  int? low;
  for (var r = rows - 1; r >= 0 && low == null; r--) {
    for (var k = 0; k < cols; k++) {
      if (mine(r, k) && !mine(r + 1, k)) {
        low = r;
        break;
      }
    }
  }
  int firstIn(int r, bool Function(int k) ok) {
    for (var k = 0; k < cols; k++) {
      if (ok(k)) return k;
    }
    return -1;
  }

  int lastIn(int r, bool Function(int k) ok) {
    for (var k = cols - 1; k >= 0; k--) {
      if (ok(k)) return k;
    }
    return -1;
  }

  final out = <TabPlace>[];
  final t = top;
  final topLeft = firstIn(t, (k) => mine(t, k));
  final topRight = lastIn(t, (k) => mine(t, k));
  // Flat: hanging at the top left and the top right, standing at the
  // bottom left and the bottom right.
  var n = 0;
  while (mine(t, topLeft + n)) {
    n++;
  }
  var len = least(n);
  if (len != null) out.add(TabPlace(t, topLeft, len));
  int? lowLeft;
  int? lowRight;
  if (low != null) {
    final b = low;
    bool walled(int k) => mine(b, k) && !mine(b + 1, k);
    lowLeft = firstIn(b, walled);
    lowRight = lastIn(b, walled);
    n = 0;
    while (walled(lowLeft + n)) {
      n++;
    }
    len = least(n);
    if (len != null) out.add(TabPlace(b, lowLeft, len, low: true));
  }
  n = 0;
  while (mine(t, topRight - n)) {
    n++;
  }
  len = least(n);
  if (len != null) {
    out.add(TabPlace(t, topRight - len + 1, len, right: true));
  }
  if (low != null) {
    final b = low;
    bool walled(int k) => mine(b, k) && !mine(b + 1, k);
    n = 0;
    while (walled(lowRight! - n)) {
      n++;
    }
    len = least(n);
    if (len != null) {
      out.add(TabPlace(b, lowRight - len + 1, len, low: true, right: true));
    }
  }
  // Down a column from the top corners, up one from the bottom corners.
  for (final (k, right) in <(int, bool)>[(topLeft, false), (topRight, true)]) {
    n = 0;
    while (mine(t + n, k)) {
      n++;
    }
    len = least(n);
    if (len != null) {
      out.add(TabPlace(t, k, len, vertical: true, right: right));
    }
  }
  if (low != null) {
    final b = low;
    for (final (k, right) in <(int, bool)>[
      (lowLeft!, false),
      (lowRight!, true),
    ]) {
      n = 0;
      while (mine(b - n, k)) {
        n++;
      }
      len = least(n);
      if (len != null) {
        out.add(TabPlace(b, k, len, vertical: true, low: true, right: right));
      }
    }
  }
  return out;
}

/// Rules 1 to 5 of [tabPlace].
TabPlace? _firstPlace({
  required int rows,
  required int cols,
  required bool Function(int r, int k) mine,
  required bool Function(int r, int k) bare,
  required bool Function(int squares) fits,
  bool Function(int squares)? fitsFull,
  bool Function(int r, int k)? taken,
  bool Function(int r, int k)? hung,
}) {
  final full = fitsFull ?? fits;
  // The top left: the first square of the area, row by row. The square
  // above it is never the area's.
  int? r0;
  int? k0;
  for (var r = 0; r < rows && r0 == null; r++) {
    for (var k = 0; k < cols; k++) {
      if (mine(r, k)) {
        (r0, k0) = (r, k);
        break;
      }
    }
  }
  if (r0 == null || k0 == null) return null;
  final top = r0;
  final left = k0;
  bool on(int r, int k) => taken != null && taken(r, k);
  bool clear(TabPlace p) => !p.squares.any(((int, int) s) => on(s.$1, s.$2));
  // A flat tab standing on its bottom wall, with no other area's name
  // hanging from that wall under any of its squares (TODO 297).
  bool alone(TabPlace p) =>
      hung == null || !p.squares.any(((int, int) s) => hung(s.$1 + 1, s.$2));
  int across(int r, int k, [bool Function(int r, int k)? also]) {
    var n = 0;
    while (mine(r, k + n) && (also == null || also(r, k + n))) {
      n++;
    }
    return n;
  }

  // The least of [most] squares that holds the name, or null; [whole] at
  // the face's full width.
  int? least(int most, {bool whole = false}) {
    for (var i = 1; i <= most; i++) {
      if (whole ? full(i) : fits(i)) return i;
    }
    return null;
  }

  // The tab standing on the area's bottom wall at its left: the lowest
  // row's first square from the left with the area's wall below it, the
  // name on the squares from there that have the wall below them. Null
  // when the name does not hold there ([whole] as for [least]), or when
  // somebody stands under it or another area's name hangs from that wall.
  TabPlace? standingLow({required bool whole}) {
    for (var r = rows - 1; r >= 0; r--) {
      for (var k = 0; k < cols; k++) {
        if (!mine(r, k) || mine(r + 1, k)) continue;
        final low = least(
          across(r, k, (int r, int k) => !mine(r + 1, k)),
          whole: whole,
        );
        if (low == null) return null;
        final standing = TabPlace(r, k, low, low: true);
        return clear(standing) && alone(standing) ? standing : null;
      }
    }
    return null;
  }

  // One square wide: every square of the area in the top-left's column.
  var oneWide = true;
  var bottom = top;
  for (var r = 0; r < rows && oneWide; r++) {
    for (var k = 0; k < cols; k++) {
      if (!mine(r, k)) continue;
      if (k != left) {
        oneWide = false;
        break;
      }
      if (r > bottom) bottom = r;
    }
  }
  final down = () {
    var n = 0;
    while (mine(top + n, left)) {
      n++;
    }
    return n;
  }();

  if (oneWide && !bare(top, left)) {
    // Rule 2: on the bottom wall of the lowest square.
    final height = bottom - top + 1;
    final flat = TabPlace(bottom, left, 1, low: true);
    final hanging = TabPlace(top, left, 1);
    if (fits(1)) {
      return !(clear(flat) && alone(flat)) && clear(hanging) ? hanging : flat;
    }
    final up = least(height);
    if (up != null) {
      return TabPlace(bottom, left, up, vertical: true, low: true);
    }
    return height > 1
        ? TabPlace(bottom, left, height, vertical: true, low: true, cut: true)
        : TabPlace(bottom, left, 1, low: true, cut: true);
  }

  final run = across(top, left);
  // Rule 1: the top row at full width; rule 1b: the bottom wall at full
  // width; then the top row squeezed (TODO 312).
  final whole = least(run, whole: true);
  final flat = whole ?? least(run);
  if (whole == null) {
    final low = standingLow(whole: true);
    if (low != null && low.squares.first != (top, left)) return low;
  }
  if (flat != null) {
    final hanging = TabPlace(top, left, flat);
    if (clear(hanging)) return hanging;
    // Rule 5: someone stands under it; the bottom wall, at its left.
    final low = standingLow(whole: false);
    return low != null && low.squares.first != (top, left) ? low : hanging;
  }
  final long = least(down);
  if (long != null) return TabPlace(top, left, long, vertical: true);
  return run >= down
      ? TabPlace(top, left, run, cut: true)
      : TabPlace(top, left, down, vertical: true, cut: true);
}
