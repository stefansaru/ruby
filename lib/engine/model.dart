/// The case model: grids, areas, objects, people. Pure Dart, no Flutter.
///
/// Coordinates are 0-based here. Players and the case text format see
/// 1-based rows (1 at the top) and 1-based columns (1 on the left); a
/// player reads a square as the wording names it ("column 2, row 3",
/// `Wording.square`). [colLabel] and [CaseDef.cellLabel] ("B", "B3") are
/// a notation for messages to a developer, for the tools and for the keys
/// of lesson steps: no player reads them (APP-GAM-014, 2026-12-01).
library;

import 'clue.dart';
import 'objects.dart';

enum Gender { male, female }

enum Side { north, east, south, west }

/// A piece of a case: a suspect, or the silent piece. Exactly one piece
/// per case is the silent piece: what the case is about (the lost ruby,
/// the cats' mouse, what is lost at Christmas; GEN-059). It makes no
/// statement and is placed last.
class Person {
  const Person({
    required this.id,
    required this.name,
    required this.gender,
    this.traits = const <String>{},
    bool isSilent = false,
    // TRANSITION (2026-12-02): the old name of [isSilent], read until
    // lib/gen and the tests say `isSilent:`; then removed.
    bool isVictim = false,
  }) : isSilent = isSilent || isVictim;

  /// One character, unique in the case; what a token shows.
  final String id;
  final String name;
  final Gender gender;
  final Set<String> traits;

  /// The silent piece: what the case is about.
  final bool isSilent;

  /// TRANSITION (2026-12-02): the old name of [isSilent]; removed when no
  /// file outside lib/engine reads it.
  bool get isVictim => isSilent;

  /// A thing to the rules: no man, no woman, and wearing nothing, so only
  /// a statement about anyone counts it (`Selector.matches`). True of the
  /// silent piece of every case in every mode since 2026-12-02 (GEN-059:
  /// "no murder keyword anywhere", owner); until then only of what is lost
  /// at Christmas.
  bool get isThing => isSilent;

  /// What is lost in a Christmas case: the piece with the letter `?`
  /// ([lostId]).
  bool get isLost => id == lostId;
}

/// A kind of object ("chair", "tree"). A person can stand on a square
/// holding an object only when [canOccupy] is true.
class ObjectKind {
  const ObjectKind(
    this.code,
    this.name, {
    required this.canOccupy,
    this.behind = false,
  }) : assert(canOccupy || !behind, 'one stands behind a kind one can be at');
  final String code;
  final String name;
  final bool canOccupy;

  /// A counter where staff stand (GEN-099; owner, 2026-12-11: "Counters
  /// should have space for people to be behind them", then by multiple
  /// choice "Only some counters", worded "behind the counter"): whoever is
  /// on one of its squares stands behind it, and a statement says "behind
  /// the sales counter" where it says "on the stool" of a kind one sits on.
  /// Every rule reads it as any kind one can be on ([canOccupy] is true):
  /// only the wording and the drawing tell it apart. The case text writes
  /// it `behind` in place of `sit` (docs/Levels.md).
  final bool behind;
}

class AreaDef {
  const AreaDef(this.code, this.name, {this.closed = false});
  final String code;
  final String name;

  /// No piece stands on the bare floor of this area; an object in it one
  /// can be on still holds one (GEN-070; owner, 2026-12-04: "Boats and
  /// bridges allowed"). The water of a Cats case: no cat swims, and the
  /// find is not in the water either. The case text says it with a
  /// `closed` line (docs/Levels.md).
  final bool closed;
}

/// What a rule that keeps some of the cast out of some areas says
/// (GEN-071; owner, 2026-12-05: "I would like reindeer to not be inside
/// people buildings/house/cafe but they can be inside barn, etc.. Similar
/// to the snowman Frosty, which can't be inside the house at all.").
/// The case text names it by [name] (docs/Levels.md); the wording says it.
enum BarredRule {
  /// Animals stay out of the buildings of people: out of every area
  /// indoors but a stable's room, a garage or a boat house (a luggage car
  /// too until the night of 2026-12-05, problem 105), and off what one
  /// sits on but ground-like things (problem 106). Said with the case's
  /// own areas and objects ("Reindeer stay only in the Paddock.").
  animals,

  /// Never indoors, and on no vehicle ("Frosty doesn't go in the
  /// Kitchen.").
  outdoors,
}

/// A rule of a case that keeps [people] out of [areas] (GEN-071): no one
/// of them stands on any square of those areas. It is a rule of the case
/// like the no-touch rule, written in the case text as a `barred` line,
/// read by both solvers (as a piece about one person, `Atoms`), by the
/// hint (which names it) and by [CaseDef.check].
///
/// Since 2026-12-05 (later that evening) the same rule keeps them off the
/// squares of [kinds] too: the vehicles (owner, by multiple choice, "Never
/// on any": "Reindeer and snowmen can't be here"). The case text adds them
/// after `off` on the `barred` line (docs/Levels.md).
class Barred {
  const Barred(
    this.rule,
    this.people,
    this.areas, [
    this.kinds = const <int>[],
  ]);
  final BarredRule rule;

  /// The people it keeps out, by index, in the order of the case.
  final List<int> people;

  /// The areas they are kept out of, by index, in order.
  final List<int> areas;

  /// The kinds of object they are kept off, by index, in order: the
  /// vehicles of a Christmas case (GEN-071 as amended on 2026-12-05).
  final List<int> kinds;
}

/// The clue index a step of the solver gives the rule `c.barred[i]`
/// (GEN-071): -3 for the first, -4 for the second. The two rules that
/// are not clues have -1 and -2 (`silentRule`, `noTouchRule`).
int barredRuleIndex(int i) => -3 - i;

/// The rule of `c.barred` a clue index [index] stands for, or -1 when
/// it stands for none ([barredRuleIndex]).
int barredOfIndex(int index) => index <= -3 ? -3 - index : -1;

/// One usable square. Squares cut out of an irregular grid do not exist.
class Cell {
  const Cell({
    required this.index,
    required this.grid,
    required this.row,
    required this.col,
    required this.area,
    required this.kind,
    required this.instance,
  });
  final int index;
  final int grid;
  final int row;
  final int col;
  final int area;

  /// Index into [CaseDef.kinds], or -1 for bare floor.
  final int kind;

  /// Squares of the same kind and instance that touch are one drawn object.
  final String instance;
}

/// A door or window on one side of a square. A door is open or closed
/// (GEN-097; owner, 2026-12-11: "you can see through it if it's open
/// only"): a window and an open door let the view through their wall, a
/// closed door stops it as the wall does. Whoever stands on either side of
/// any of them is in front of it.
class Opening {
  const Opening(
    this.cell,
    this.side, {
    required this.isDoor,
    this.closed = false,
  }) : assert(isDoor || !closed, 'a window is never closed');
  final int cell;
  final Side side;
  final bool isDoor;

  /// A closed door (GEN-097). Never true of a window.
  final bool closed;

  /// The same door, [closed] or open; a window stays as it is.
  Opening withClosed(bool closed) =>
      Opening(cell, side, isDoor: isDoor, closed: isDoor && closed);
}

/// "C" for the third column, in the notation of the tools and of lesson
/// keys. A player reads "column 3" (until 2026-12-01 the grid showed
/// these letters).
String colLabel(int col) => String.fromCharCode(65 + col);

/// How two people on two squares break a placement rule: they share a
/// row, they share a column, or they touch in a no-touch case.
enum Clash { row, column, touch }

/// Ids of cases made on request begin with this; shipped ids never do.
const String randomIdPrefix = 'random-';

bool isRandomId(String caseId) => caseId.startsWith(randomIdPrefix);

/// Ids of tutorial lessons begin with this; no other case id does.
const String lessonIdPrefix = 'lesson-';

bool isLessonId(String caseId) => caseId.startsWith(lessonIdPrefix);

class GridDef {
  const GridDef(this.name, this.rows, this.cols, this.cellAt);

  /// As stored in the case text: one word, `_` for a space.
  final String name;
  final int rows;
  final int cols;

  /// The name as a player reads it.
  String get label => name.replaceAll('_', ' ');

  /// One person per row and column: the shorter side.
  int get capacity => rows < cols ? rows : cols;

  /// `[row][col]` to cell index, -1 where the grid has no square.
  final List<List<int>> cellAt;
}

/// What can be lost in a Christmas case (docs/features/Modes.md). The word
/// is what the case text holds, one word with `_` for a space; [lostName]
/// is how a sentence says it. Ten since 2026-12-01 (owner). The reindeer
/// was the first of them until that evening, when reindeer joined the cast
/// (owner: "Replace it"); the toy drum took its place, at the end.
const List<String> lostThings = <String>[
  'present',
  'star',
  'bell',
  'mitten',
  'candy_cane',
  'snow_globe',
  'stocking',
  'wreath',
  'toy_train',
  'toy_drum',
];

/// How many of [lostThings], from the first, have a drawing: all ten
/// since `christmas/lost_toy_drum.png` was cut (night of 2026-12-01; it was
/// 9). The lessons and the printed books keep to them, because a lesson or
/// a page about a "?" disc would be a poor one; a thing added to the list
/// before its drawing goes last and this stays below the length until it
/// is cut. Raising it changed the Christmas tellings of lessons 10 to 13
/// (lib/lessons/telling.dart) and the plan of the Christmas book
/// (lib/gen/gen_book.dart); the shipped packs do not read it.
const int drawnLostThings = 10;

String lostName(String thing) =>
    thing == 'bell' ? 'sleigh bell' : thing.replaceAll('_', ' ');

/// The letter of what is lost: it is the one to find.
const String lostId = '?';

/// The name the lost thing goes by in the list of people: "Star",
/// "Candy cane", "Bell". It is the thing's key with a capital: the art
/// (`christmasTokenName`) and every language find the thing by it, so what
/// a player reads ("Sleigh bell", tutorial audit B8) is the wording's to
/// say (`Wording.personName`), not this name's.
String lostPersonName(String lost) =>
    lost[0].toUpperCase() + lost.substring(1).replaceAll('_', ' ');

/// The looks a statement can count, in the order a case lists them: the
/// same three in every mode (owner, the evening of 2026-12-01: "Hat,
/// glasses and scarf in every mode"). Until that evening an everyday case
/// had hats and glasses and a Christmas case glasses and scarves.
const List<String> allLooks = <String>['hat', 'glasses', 'scarf'];

/// A complete case: the scene, the cast, the clues and the certified answer.
class CaseDef {
  CaseDef({
    required this.id,
    required this.setting,
    required this.grids,
    required this.areas,
    required this.kinds,
    required this.cells,
    required this.openings,
    required this.people,
    required this.clues,
    this.title = '',
    this.extras = const <Clue>[],
    this.liar = false,
    this.noTouch = false,
    this.lost,
    this.solution,
    this.barred = const <Barred>[],
    Set<int> climb = const <int>{},
    Set<int> seat = const <int>{},
  }) : climb = Set<int>.unmodifiable(climb),
       seat = Set<int>.unmodifiable(seat) {
    _neighbor = List<List<int>>.generate(cells.length, (int i) {
      final c = cells[i];
      final g = grids[c.grid];
      int at(int r, int k) =>
          (r < 0 || k < 0 || r >= g.rows || k >= g.cols) ? -1 : g.cellAt[r][k];
      return <int>[
        at(c.row - 1, c.col),
        at(c.row, c.col + 1),
        at(c.row + 1, c.col),
        at(c.row, c.col - 1),
      ];
    });
  }

  final String id;

  /// A lesson's hand-written title ("The First Case"), from its `title`
  /// line; empty for every other case: the case titles were retired on
  /// 2026-12-11 (owner, batch 6: "retire the case titles"; GEN-033), and
  /// no case of a pack or a book has one since.
  final String title;
  final String setting;
  final List<GridDef> grids;
  final List<AreaDef> areas;
  final List<ObjectKind> kinds;
  final List<Cell> cells;
  final List<Opening> openings;
  final List<Person> people;
  final List<Clue> clues;

  /// Extra true statements a player can ask for (GEN-035). The case is
  /// complete without them: the solvers and the rules never read them.
  final List<Clue> extras;

  /// Case rule: exactly one personal statement is false.
  final bool liar;

  /// Case rule: no two people touch, not even diagonally.
  final bool noTouch;

  /// A Christmas case: what was lost, one of [lostThings]. It is the
  /// silent piece ([silent]); null everywhere else.
  final String? lost;

  /// Person index to cell index.
  final List<int>? solution;

  /// The rules that keep some people out of some areas (GEN-071): in a
  /// Christmas case, the reindeer out of the buildings of people and
  /// Frosty out of every area indoors. Empty in every other case.
  final List<Barred> barred;

  /// The kinds, by index, that block yet a piece of this case may stand on
  /// (GEN-073; owner, 2026-12-05: "we should have a rule for cats to stay
  /// in places humans can't", ruled "Cats climb", "Furniture tops"): in a
  /// Cats case the furniture tops present (tables, desks, counters,
  /// shelves, bookcases, wardrobes, chests, boxes, crates, stalls), for the
  /// cats and the find alike. The case text says it with a `climb` line
  /// (docs/Levels.md). Empty in every Detective and Christmas case.
  final Set<int> climb;

  /// Whether a piece of this case may be on an object of kind [k]: a kind
  /// one sits on, or a kind of [climb] (GEN-073).
  bool canBeOnKind(int k) => kinds[k].canOccupy || climb.contains(k);

  /// The kinds, by index, whose people stand only on the seat at the back
  /// (GEN-077; owner, 2026-12-05: "Perhaps we should restrict the seating
  /// to only the 'back seat' in case of the tractor", ruled "People seat,
  /// cats both"): the tractor of a Detective or Christmas case. Of an
  /// object of such a kind lying across, only its right square holds a
  /// piece; standing, only its top square ([isSeatFront]). The drawings
  /// put the engine at the left lying and at the bottom standing, and are
  /// never mirrored. The case text says it with a `seat` line
  /// (docs/Levels.md). Empty in every Cats case: a cat is on either square.
  final Set<int> seat;

  /// The squares of [seat] objects that are not their seat.
  late final Set<int> _seatFront = () {
    final out = <int>{};
    if (seat.isEmpty) return out;
    for (final group in objectGroups(cells, grids)) {
      if (group.length < 2 || !seat.contains(cells[group.first].kind)) {
        continue;
      }
      final rows = <int>{for (final x in group) cells[x].row};
      final cols = <int>{for (final x in group) cells[x].col};
      final int keep;
      if (rows.length == 1) {
        // Lying across: the seat is the right end.
        keep = group.reduce(
          (int a, int b) => cells[a].col > cells[b].col ? a : b,
        );
      } else if (cols.length == 1) {
        // Standing: the seat is the top end.
        keep = group.reduce(
          (int a, int b) => cells[a].row < cells[b].row ? a : b,
        );
      } else {
        continue;
      }
      out.addAll(group.where((int x) => x != keep));
    }
    return out;
  }();

  /// True when [cell] is a square of a [seat] object that is not its seat
  /// (GEN-077): the tractor's engine. No piece stands there.
  bool isSeatFront(int cell) => _seatFront.contains(cell);

  /// For each person, the areas a rule of [barred] keeps them out of.
  late final List<Set<int>> _barredAreas = () {
    final out = List<Set<int>>.generate(people.length, (_) => <int>{});
    for (final b in barred) {
      for (final p in b.people) {
        out[p].addAll(b.areas);
      }
    }
    return out;
  }();

  /// For each person, the kinds a rule of [barred] keeps them off (GEN-071
  /// as amended on 2026-12-05: the vehicles).
  late final List<Set<int>> _barredKinds = () {
    final out = List<Set<int>>.generate(people.length, (_) => <int>{});
    for (final b in barred) {
      for (final p in b.people) {
        out[p].addAll(b.kinds);
      }
    }
    return out;
  }();

  /// True when a rule of the case keeps [person] out of the area of
  /// [cell], or off the object on it (GEN-071).
  bool barredFrom(int person, int cell) =>
      _barredAreas[person].contains(cells[cell].area) ||
      _barredKinds[person].contains(cells[cell].kind);

  /// The rule of [barred] that keeps [person] off the object on [cell],
  /// by index, or -1 when none does (GEN-071 as amended on 2026-12-05).
  int barredKindRuleOf(int person, int cell) {
    final k = cells[cell].kind;
    if (k < 0) return -1;
    for (var i = 0; i < barred.length; i++) {
      if (barred[i].people.contains(person) && barred[i].kinds.contains(k)) {
        return i;
      }
    }
    return -1;
  }

  /// The rule of [barred] that keeps [person] out of [area], by index,
  /// or -1 when none does.
  int barredRuleOf(int person, int area) {
    for (var i = 0; i < barred.length; i++) {
      if (barred[i].people.contains(person) && barred[i].areas.contains(area)) {
        return i;
      }
    }
    return -1;
  }

  /// Whether [person] may stand on [cell]: a square a piece can be on
  /// ([canOccupy]) in an area no rule keeps them out of (GEN-071).
  bool canStand(int person, int cell) =>
      canOccupy(cell) && !barredFrom(person, cell);

  late final List<List<int>> _neighbor;

  /// The number of the object each square is part of, or -1 for bare
  /// floor: the squares of a bed share one number.
  late final List<int> _objectOf = () {
    final of = List<int>.filled(cells.length, -1);
    final groups = objectGroups(cells, grids);
    for (var i = 0; i < groups.length; i++) {
      for (final x in groups[i]) {
        of[x] = i;
      }
    }
    return of;
  }();

  /// True when squares [a] and [b] are part of one object (GEN-047):
  /// someone on a bed is on it, and is not beside it, does not see it and
  /// does not have it in their row.
  bool sameObject(int a, int b) =>
      _objectOf[a] >= 0 && _objectOf[a] == _objectOf[b];

  /// The index of the silent piece: what the case is about (GEN-059).
  int get silent => people.indexWhere((Person p) => p.isSilent);

  /// TRANSITION (2026-12-02): the old name of [silent]; removed when no
  /// file outside lib/engine reads it.
  int get victim => silent;

  /// How many people the grids can hold.
  int get capacity => grids.fold(0, (int sum, GridDef g) => sum + g.capacity);

  /// The people fill the grids, so every row of a grid that is not taller
  /// than wide holds someone, and every column of one not wider than tall.
  bool get isFull => people.length == capacity;

  /// The same scene and cast with different clues or rules.
  CaseDef copyWith({
    List<Clue>? clues,
    List<Clue>? extras,
    List<Opening>? openings,
    bool? liar,
    bool? noTouch,
    List<int>? solution,
    String? id,
    String? title,
    List<AreaDef>? areas,
    List<Barred>? barred,
    Set<int>? climb,
    Set<int>? seat,
    String? lost,
  }) => CaseDef(
    id: id ?? this.id,
    title: title ?? this.title,
    setting: setting,
    grids: grids,
    areas: areas ?? this.areas,
    kinds: kinds,
    cells: cells,
    openings: openings ?? this.openings,
    people: people,
    clues: clues ?? this.clues,
    extras: extras ?? this.extras,
    liar: liar ?? this.liar,
    noTouch: noTouch ?? this.noTouch,
    lost: lost ?? this.lost,
    solution: solution ?? this.solution,
    barred: barred ?? this.barred,
    climb: climb ?? this.climb,
    seat: seat ?? this.seat,
  );

  /// The square on [side] of [cell], or -1 at the outline.
  int neighbor(int cell, Side side) => _neighbor[cell][side.index];

  /// Whether a piece may stand on [cell]: bare floor of an area that is
  /// not [AreaDef.closed], or an object one can be on (GEN-002, GEN-070),
  /// which in a Cats case includes the furniture tops of [climb] (GEN-073);
  /// of a [seat] object only its seat (GEN-077).
  bool canOccupy(int cell) {
    final k = cells[cell].kind;
    if (k < 0) return !areas[cells[cell].area].closed;
    return canBeOnKind(k) && !isSeatFront(cell);
  }

  /// Whether [cell] is bare floor of a closed area (GEN-070): the water of
  /// a Cats case. Nobody stands on it; a tap on it says the water rule. It
  /// takes the crosses as any other square ([takesCross]).
  bool isClosed(int cell) =>
      cells[cell].kind < 0 && areas[cells[cell].area].closed;

  /// Whether [cell] takes a cross, the game's or the player's: a square a
  /// piece can stand on ([canOccupy]) or the water of a Cats case
  /// ([isClosed]). Owner, 2026-12-07, problem 120: "The x's should be shown
  /// normally because they help you to narrow down the missing thing";
  /// ruled "X on water too" (GEN-070). From 2026-12-05 (problem 97) until
  /// then the water took no cross.
  bool takesCross(int cell) => canOccupy(cell) || isClosed(cell);

  /// True when two people could not both stand on these squares.
  bool conflict(int a, int b) {
    if (a == b) return true;
    final x = cells[a];
    final y = cells[b];
    return x.grid == y.grid && (x.row == y.row || x.col == y.col);
  }

  /// True when two people on these squares break a placement rule of this
  /// case: the same row or column, or touching in a no-touch case.
  bool clash(int a, int b) => conflict(a, b) || (noTouch && touching(a, b));

  bool touching(int a, int b) {
    final x = cells[a];
    final y = cells[b];
    return x.grid == y.grid &&
        (x.row - y.row).abs() <= 1 &&
        (x.col - y.col).abs() <= 1;
  }

  /// A wall: the outline of the grid or the border between two areas.
  bool isWall(int cell, Side side) {
    final n = neighbor(cell, side);
    return n < 0 || cells[n].area != cells[cell].area;
  }

  /// The view passes from [cell] across its [side] (GEN-097): no wall is
  /// there, or the wall has a window or an open door just there. The
  /// outline of the grid stops it always.
  bool viewPasses(int cell, Side side) {
    if (neighbor(cell, side) < 0) return false;
    if (!isWall(cell, side)) return true;
    final o = openingAt(cell, side);
    return o != null && !o.closed;
  }

  /// The opening on this side of this square, seen from either side.
  Opening? openingAt(int cell, Side side) {
    final n = neighbor(cell, side);
    final back = Side.values[(side.index + 2) % 4];
    for (final o in openings) {
      if (o.cell == cell && o.side == side) return o;
      if (n >= 0 && o.cell == n && o.side == back) return o;
    }
    return null;
  }

  /// TRANSITION (2026-12-02): the old name of [answerIn]; removed when no
  /// file outside lib/engine calls it.
  int murdererIn(List<int> pos) => answerIn(pos);

  /// The answer in [pos]: the one other person in the silent piece's area
  /// (who found the ruby, the cat that found the mouse; GEN-003), or -1
  /// when the silent piece is alone or has more than one companion.
  int answerIn(List<int> pos) {
    final v = silent;
    final area = cells[pos[v]].area;
    var found = -1;
    for (var p = 0; p < people.length; p++) {
      if (p == v || cells[pos[p]].area != area) continue;
      if (found >= 0) return -1;
      found = p;
    }
    return found;
  }

  /// The statements a liar could have made: every clue with a speaker.
  List<int> get statements => <int>[
    for (int i = 0; i < clues.length; i++)
      if (clues[i].subject != null) i,
  ];

  /// Checks the placement rules and every clue against a full placement.
  /// Returns null when it is a valid answer, otherwise the reason it is not.
  /// Throws an [ArgumentError] when [pos] is not a full placement: one
  /// square of this case for every person.
  String? check(List<int> pos) {
    checkPlacement(pos);
    for (var p = 0; p < people.length; p++) {
      if (!canOccupy(pos[p])) return '${people[p].name} is on a blocked square';
      if (barredFrom(p, pos[p])) {
        return '${people[p].name} is in an area a rule keeps them out of';
      }
      for (var q = 0; q < p; q++) {
        if (conflict(pos[p], pos[q])) {
          return '${people[p].name} and ${people[q].name} share a line';
        }
        if (noTouch && touching(pos[p], pos[q])) {
          return '${people[p].name} and ${people[q].name} touch';
        }
      }
    }
    if (answerIn(pos) < 0) {
      return 'the silent piece is not alone with one person';
    }
    var broken = 0;
    for (final clue in clues) {
      if (clue.holds(this, pos)) continue;
      if (!liar || clue.subject == null) return 'a clue is broken';
      broken++;
    }
    if (liar && broken != 1) return 'exactly one statement must be false';
    return null;
  }

  /// Throws an [ArgumentError] unless [pos] gives every person a square
  /// of this case ([partial]: or -1, not placed). For the entry points
  /// that take a placement from their caller; the solvers' own loops do
  /// not ask (docs/Architecture.md, "Errors and boundaries").
  void checkPlacement(List<int> pos, {bool partial = false}) {
    if (pos.length != people.length) {
      throw ArgumentError.value(
        pos.length,
        'pos',
        'a placement of case $id has ${people.length} entries',
      );
    }
    for (var p = 0; p < pos.length; p++) {
      final x = pos[p];
      if ((x < 0 && !(partial && x == -1)) || x >= cells.length) {
        throw ArgumentError.value(
          x,
          'pos[$p]',
          'case $id has squares 0 to ${cells.length - 1}',
        );
      }
    }
  }

  /// How [a] and [b] clash, or null when two people may stand on them:
  /// the same row first, then the same column, then touching.
  Clash? clashOf(int a, int b) {
    final x = cells[a];
    final y = cells[b];
    if (x.grid == y.grid && a != b) {
      if (x.row == y.row) return Clash.row;
      if (x.col == y.col) return Clash.column;
    }
    return noTouch && a != b && touching(a, b) ? Clash.touch : null;
  }

  /// "B3", and with two grids "B3 (Upper Deck)": both grids have a B3.
  /// The notation of tools and tests; a player reads `Wording.square`.
  String placeLabel(int cell) => grids.length > 1
      ? '${cellLabel(cell)} (${grids[cells[cell].grid].label})'
      : cellLabel(cell);

  /// "B3": lettered column, numbered row, in the notation of the tools.
  String cellLabel(int cell) {
    final c = cells[cell];
    return '${colLabel(c.col)}${c.row + 1}';
  }
}
