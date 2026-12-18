/// The settings a case can take place in: plain place names, plain area
/// names, and a small set of objects split into ones a person can be on
/// and ones that block a square. Hand-written; see docs/Settings.md.
///
/// The generator builds scenes from this list and the art list in
/// docs/Art.md is derived from it, so a new object here is a new sprite.
library;

import 'layout.dart';

export 'layout.dart';
export 'vintage.dart';

class AreaSpec {
  const AreaSpec(
    this.name,
    this.kinds, {
    this.must = '',
    this.indoor = true,
    this.grid,
    this.namesGrid = false,
    this.awaits = '',
    this.animals = false,
    this.onlyWithGrids = false,
  });
  final String name;

  /// An area that exists only when the case has two grids (GEN-057 as
  /// amended on the night of 2026-12-10): the Landing, the upstairs twin of
  /// the Hall, which a bungalow of one grid does not have. The generator
  /// leaves it out of a case of one grid.
  final bool onlyWithGrids;

  /// A room indoors where an animal may be: a stall, a hay loft, a shed, a
  /// garage, a boat house; a luggage car until the night of 2026-12-05,
  /// when no reindeer was left in a train, problem 105 (GEN-071; owner,
  /// 2026-12-05: "I would like reindeer to not be inside people
  /// buildings/house/cafe but they can be inside barn, etc."; ruling
  /// "Animal places only").
  /// The reindeer of a Christmas case may stand in it and outdoors, and
  /// nowhere else. Read only where the cast has an animal (Christmas).
  final bool animals;

  /// The codes of the kinds this area will list once they are drawn
  /// (GEN-064; owner, 2026-12-02: the new kinds "must not enter packs until
  /// their drawings exist"). Each is a kind of its place's
  /// [SettingDef.awaited]; the generator never reads it. When a drawing
  /// arrives its code moves to [kinds] (and its kind to
  /// [SettingDef.kinds]), and the packs are made again.
  final String awaits;

  /// In a case of two grids, the only grid this area may be on: 0 for the
  /// first of its setting's grid names, 1 for the second; null for either
  /// (GEN-057; owner, 2026-12-02, of snow "Upstairs": "Fix all"). The
  /// Kitchen is Downstairs, the Bedroom Upstairs, the Hold on the Lower
  /// Deck.
  final int? grid;

  /// The grid named [grid] is named after this area ("Stalls", "Paddock"):
  /// in a case of two grids that grid always holds it (GEN-057).
  final bool namesGrid;

  /// The codes of the objects that belong in this area. An object is only
  /// ever placed in an area that lists it (GEN-029): a boat on the Lake,
  /// never in the Pines.
  final String kinds;

  /// The codes of the objects of which at least one always stands in this
  /// area (GEN-048; owner, 2026-12-01: "Named-thing rooms hold that
  /// thing"): a pine tree in the Pines, a bed in the Bedroom. Each is one
  /// of [kinds]. Empty for a room whose floor or plain name says enough
  /// (Hall, Path, Sand, Lake). From the room audit of 2026-12-01
  /// (`output/room_audit_2026-12-01.md`), which the owner approved whole.
  final String must;

  /// Indoor areas can have a window on an outer wall.
  final bool indoor;

  bool allows(KindSpec kind) => kinds.contains(kind.code);

  /// Whether [kind] is one of the objects this area must show one of.
  bool needs(KindSpec kind) => must.contains(kind.code);
}

/// The squares an object covers (GEN-046): one; two or three in a line,
/// lying across or down; or three round a corner.
enum Shape {
  one(1),
  two(2),
  three(3),
  ell(3);

  const Shape(this.squares);
  final int squares;
}

class KindSpec {
  const KindSpec(
    this.code,
    this.name, {
    required this.sit,
    this.shape = Shape.one,
    this.also,
  });

  /// One character, unique within its setting: a lower-case letter, or a
  /// digit where a place has more than twenty-six kinds (2026-12-01; the
  /// case text takes any character but `.` for a kind, docs/Levels.md).
  final String code;
  final String name;

  /// A person can be on it; otherwise it blocks its square.
  final bool sit;

  /// The squares it covers: a bed two, a long sofa three, a corner sofa
  /// three round a corner. Each square counts on its own in every rule.
  final Shape shape;

  /// A second shape the same name can have (GEN-046 as amended on
  /// 2026-12-01; owner: "Same name, several shapes"): a fence runs straight
  /// over three squares or turns a corner, a hedge covers two in a line or
  /// three round a corner. The generator chooses per object. The name still
  /// has one meaning ([sit]) and the same shapes in every place. Since
  /// 2026-12-12 a one-square name may have a long second shape: the
  /// waterfall, one square or two lying across ([acrossOnly]).
  final Shape? also;

  /// Every shape an object of this name can have, [shape] first.
  List<Shape> get shapes => <Shape>[shape, ?also];

  /// Covers more than one square in its first shape: its drawing is under
  /// `wide/`. A waterfall (one square first) is not wide, but may stretch.
  bool get wide => shape != Shape.one;

  /// One of its shapes covers more than one square: the generator lays it
  /// whole by one of its shapes (GEN-046). The waterfall since 2026-12-12.
  bool get stretches => shapes.any((Shape s) => s != Shape.one);

  /// A landmark stands at most once in an area (GEN-045).
  bool get once => landmarks.contains(name);

  /// One end of it is fixed to the edge of its area ([mountedKinds],
  /// GEN-050).
  bool get mounted => mountedKinds.contains(name);

  /// A cornered object with a back along its two outer sides, at least one
  /// of which lies against its area's edge ([cornerBackKinds], GEN-079).
  bool get cornerBack => cornerBackKinds.contains(name);

  /// It has a back, which the grid turns to the nearer wall of its area
  /// ([backedKinds], APP-UX-016). A matter of drawing only: the generator
  /// never asks.
  bool get backed => backedKinds.contains(name);

  /// A furniture top a cat may stand on although it blocks for people
  /// ([climbKinds], GEN-073). Only a Cats case reads it.
  bool get climb => climbKinds.contains(name);

  /// It holds water ([waterKinds]; GEN-081, GEN-101): never a cat in a
  /// Cats case, and the cats' water line covers it (owner, 2026-12-12,
  /// input/8). The engine keeps the same list (`waterObjectKinds`).
  bool get holdsWater => waterKinds.contains(name);

  /// A vehicle ([vehicleKinds]): no reindeer and no Frosty on it (GEN-071).
  bool get vehicle => vehicleKinds.contains(name);

  /// People stand only on its seat at the back ([backSeatKinds], GEN-077).
  /// A Cats case never reads it.
  bool get backSeat => backSeatKinds.contains(name);
}

/// Every kind of object that holds water, in any place of any mode
/// (GEN-081; owner, 2026-12-08, of a Cats case that said "Cats can sit on
/// every object." with a bathtub in the room: "anything holding water, not
/// only the bathtub"). No cat and no find stands on one (`catSits`); the
/// cats' water line covers it (GEN-101, owner 2026-12-12: "Cats don't go
/// in the water" covers every object that holds water).
/// People and the Christmas cast keep the people's table (a person is in
/// the bathtub, GEN-002). Not here: the washer, vanity unit and washstand,
/// furniture tops a cat sits on top of (GEN-073), and the barrel, a cat seat
/// on its lid since 2026-12-04; the vase holds a little water for flowers
/// and stands in no place of Cats mode. (Open for the owner, 2026-12-08.)
const Set<String> waterKinds = <String>{
  'bathtub',
  'fountain',
  'rock pool',
  'trough',
  'well',
  'ice hole',
  // Placed in the Park's Pond and the Forest's Lake on 2026-12-11.
  'waterfall',
};

/// The vehicles (owner, 2026-12-05, section V of the evening's round:
/// "car, bus, tractor, boat, canoe, lifeboat, rickshaw, wagon, sleigh,
/// toboggan", the vehicle line of [landmarks] and the toboggan). In a
/// Christmas case the reindeer and Frosty are never on one, by the rule
/// that keeps them out of people's rooms (GEN-071 as amended that evening:
/// "Never on any"; "Reindeer and snowmen can't be here").
const Set<String> vehicleKinds = <String>{
  'car', 'bus', 'tractor', 'boat', 'canoe', 'lifeboat', 'rickshaw', 'wagon',
  'sleigh', 'toboggan', //
};

/// The vehicles whose people sit only at the back (GEN-077; owner,
/// 2026-12-05: "For tractors i am not sure, as people can only stay in the
/// square with chair. Perhaps we should restrict the seating to only the
/// 'back seat' in case of the tractor", ruled "People seat, cats both").
/// The drawings put the tractor's engine at the left lying across and at
/// the bottom standing, so the seat is the right square or the top one.
/// Not the car and not the boat (TODO 3, closed 2026-12-10): their drawings
/// keep a place for a head on each square (docs/Art.md 12.12, "the roof of
/// the car, ... the seats of the sleigh and the boats"), and the owner's
/// ruling of 2026-12-05 restricted the tractor alone ("people can be
/// 'inside' the vehicles, in the front, middle ... or back").
const Set<String> backSeatKinds = <String>{'tractor'};

/// The furniture tops (GEN-073; owner, 2026-12-05: "we should have a rule
/// for cats to stay in places humans can't", ruled "Cats climb",
/// "Furniture tops": tables, desks, counters, shelves, bookcases,
/// wardrobes, chests, boxes, crates, stalls; never stoves, ovens,
/// fireplaces, water, plants, trees or vehicles). Each blocks a square for
/// people; in a Cats case a cat, and the find, may stand on it, and the
/// case lists it on its `climb` line. A name, so it means the same in
/// every place, like [landmarks]. Detective and Christmas never read it.
/// The washer, the locker, the display case and the kiosk were added the
/// same evening (owner, 2026-12-05, asked which other blocking objects cats
/// may sit on: "Washing machine, Locker, Display case, Kiosk").
const Set<String> climbKinds = <String>{
  // Tables.
  'small table', 'long table', 'dining table', 'work table', 'pool table', //
  'tool bench', 'workbench', //
  // Desks.
  'school desk', 'corner desk', 'reception desk', 'control desk', //
  // Counters.
  'till counter', 'kitchen corner counter', 'service desk', 'bar counter', //
  'kitchen worktop', //
  // Shelves and bookcases.
  'shelf', 'bookshelf', 'bookcase', //
  // Wardrobes, chests, boxes, crates.
  'wardrobe', 'trunk', 'trunk stack', 'cardboard box', 'crate', //
  // Stalls.
  'stall', //
  // The owner's four more (2026-12-05).
  'washer', 'locker', 'display case', 'kiosk', //
  // The new shop and room objects (input/new26, drawn and placed on
  // 2026-12-05; the coordinator's ruling of the same evening): their
  // counters and tables, shelves, the safe (a box) and the flower stall.
  // Not the chocolate fountain, bread oven, ship wheel, saddle rack, spice
  // sacks or cake stand.
  'shop counter', 'praline counter', 'coffee bar', 'toy counter', //
  'pastry case', 'canteen counter', 'bank teller counter', 'vanity unit', //
  'wrapping table', 'corner cafe counter', //
  // The washstand, a wash table with a bowl and jug, a table top (owner,
  // 2026-12-05, with "Swap out small props").
  'washstand', //
  'larder shelves', 'sweet jar shelf', 'toy shelf', //
  'safe', 'flower stall', //
  // The long desk, placed on 2026-12-11 (owner, by multiple choice: "the
  // long desk in the offices"): a desk top, as the corner desk.
  'long desk', //
};

/// Objects with a back that the grid turns to the nearer wall of their
/// area, by mirroring their drawing left to right (APP-UX-016; owner,
/// 2026-12-02, of a book page, `input/problem36.png`: "Perhaps we can flip
/// horizontally certain objects, to look more realistic"). Judged from the
/// drawings (docs/Art.md section 12.23): each of these has at least one
/// drawing with its back at its left or right side (`drawnBacks`,
/// `lib/widgets/facing.dart`). Not the armchair, bookcase or bookshelf,
/// drawn from the front with the back at the top; not the
/// sunbed, which stands out on a beach or by a pool; not a cornered sofa
/// or bench, whose shape a mirror would change. None is mounted
/// ([mountedKinds]).
const Set<String> backedKinds = <String>{
  'bed', 'bunk', 'two-seat sofa', 'long sofa', 'piano', 'bathtub', //
  // No chair since 2026-12-11: the stool that took its place is round and
  // has no back (owner, by multiple choice: "A stool instead").
  'kitchen worktop', 'train seat', 'garden bench', //
  // The train's, drawn on 2026-12-03 (input/new17): the berth's back is
  // the carriage wall, the paired seats' the window.
  'bunk berth', 'seat pair table', //
  // Drawn on 2026-12-04 (input/new19): the bar counter's back is the wall
  // behind the bar, its stools at the front. Not the trunk stack: its
  // drawings are piles seen from the front corner, with no side that
  // reads as a back (docs/Art.md 12.33).
  'bar counter', //
  // The wardrobe standing up and down the board (owner, 2026-12-13,
  // 13.jpeg: "the wardrobe at the bottom right faces the wrong way: flip it
  // to stand with its back against the wall"): its standing drawings, made
  // since 2026-12-11, show its side with the doors to the right, so it
  // turns as every backed object does. Lying across, it is a front view and
  // stays as drawn.
  'wardrobe', //
  // The larder shelves standing, the same way (2026-12-16, looked at with
  // the wardrobe the owner saw facing a wall: more99/
  // compare_wardrobe_cat-easy-178.png): the back at the left, the shelves
  // open to the right; lying across, a front view.
  'larder shelves', //
  // Redrawn standing on 2026-12-13 (owner, the disputed 44: "redraw"; its
  // fault was no mirror): its mirror along its left edge, turned to the
  // nearer wall.
  'vanity unit', //
  // The control console (drawn 2026-12-04, input/new20, its back the
  // locomotive's front window) left every place with the station
  // (GEN-100, 2026-12-12): an engine of two squares has no room for it.
};

/// The backed one-square kinds that face each other in turn along a row of
/// their area instead of turning to the nearer wall: the first from the
/// left its back at the left, the next at the right, and so on, all with
/// the kind's first drawing; one alone in its row still turns to the nearer
/// wall (owner, 2026-12-13, on the audit's B-19,
/// `output/scratch/more75/B-19.png` option B: "the train seats facing each
/// other in turn (the seat and its mirror)"). A matter of drawing only
/// (`pairFacing`, `lib/widgets/facing.dart`; `variantsOf`).
const Set<String> facingPairKinds = <String>{'train seat'};

/// Long objects that only ever lie across, never up and down and never
/// round a corner (GEN-046 as amended on 2026-12-03). The fence: its
/// upright drawings read as a row of poles ("railroad tracks"), its corner
/// drawings have such an arm, and the last try at drawing it upright
/// failed; owner, 2026-12-03: "Hedge instead": the hedge, which every
/// garden, park and snowy yard with a fence also lists, makes the upright
/// and cornered runs, and where no hedge fits (a Pier, a Street, a Jetty,
/// a Bus Stop, an Alley) the fence only lies across.
///
/// The bookcase since 2026-12-11 (owner, after the style pilot, of the
/// bookcase standing up and down: "The round 3 vertical bookcase is hard to
/// understand what it is. Let's think of something else instead, maybe a
/// different long object veritcally"; ruled by multiple choice "Never stand
/// it"): it lies across only, and a room that needs a long object up and
/// down takes another long kind it lists.
///
/// The volleyball net since 2026-12-12 (owner, art round 4, of its two
/// standing drawings: "no vertical nets please, just use something else
/// instead"): it lies across only, its standing drawings are gone, and a
/// court whose room has no row for it takes another of its objects.
///
/// The waterfall's second shape since 2026-12-12 (owner: "Make a wider
/// waterfall too if possible"; of the drafts, the two-square ones lying
/// across kept beside the one-square ones): two squares lying across only,
/// a wide fall seen from the front; one running down a column would read
/// as a stream. Its first shape stays one square.
///
/// The six straight counters where staff stand ([staffCounterKinds])
/// since 2026-12-12 (owner, on a mockup): whoever stood behind a counter
/// (GEN-099, retired 2026-12-13, docs/History.md) showed over its top only
/// when it lay across. Kept since: their drawings, props and tops are made
/// for a counter lying across. The corner café counter keeps its L.
const Set<String> acrossOnly = <String>{
  'fence',
  'bookcase',
  'volleyball net',
  'waterfall',
  'shop counter',
  'till counter',
  'bar counter',
  'bank teller counter',
  'reception desk',
  'coffee bar',
};

/// Long objects with one end fixed to the edge of their area, and the
/// other end free inside it (GEN-050; owner, 2026-12-01, of a diving board
/// whose bolted plate stood in the middle of the pool: "that thing to jump
/// in the pool must be drawn upside down if the connection point is not on
/// the pool edge. It makes no sense"). Every drawing of one has the fixed
/// end at its first square: the left when it lies across, the top when it
/// lies down (docs/Art.md section 12.17). Only kinds where the wrong end
/// reads as nonsense; a bed, a sofa or a bath can stand out in a room.
const Set<String> mountedKinds = <String>{'diving board'};

/// Which end of a straight object on [squares] (row, column; two or three
/// in a line, in any order) is its fixed end (GEN-050): 0 for the top or
/// left one, 1 for the bottom or right one, or null when neither can be,
/// because both ends meet the area's edge or neither does. [inArea] says
/// whether a square lies in the object's own area (false off the grid).
///
/// The fixed end is the one whose square beyond, along the object's
/// length, is outside the area (the area's border or the grid's outline);
/// the free end's square beyond is in the area: the board reaches out over
/// the pool.
int? mountEnd(
  List<(int, int)> squares,
  bool Function(int row, int col) inArea,
) {
  final sorted = List<(int, int)>.of(squares)
    ..sort(
      ((int, int) a, (int, int) b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2,
    );
  final (r0, k0) = sorted.first;
  final (r1, k1) = sorted.last;
  final dr = (r1 - r0).sign;
  final dk = (k1 - k0).sign;
  // Not in a line: a cornered object has no such end.
  if ((dr != 0) == (dk != 0)) return null;
  final firstOpen = inArea(r0 - dr, k0 - dk);
  final lastOpen = inArea(r1 + dr, k1 + dk);
  if (firstOpen == lastOpen) return null;
  return firstOpen ? 1 : 0;
}

/// Cornered objects with a back (GEN-079; owner, 2026-12-05, problem 98, a
/// corner bench standing in the middle of a Sports Hall: "the corner bench
/// appears in weird places, maybe it could have one of the back edges
/// against an area margin", ruled "One back on a wall"). Its two backs are
/// the two outer sides of the L ([cornerBackOnEdge]); at least one of them
/// lies along its area's edge. Only kinds the owner named: a corner sofa
/// or a corner desk can stand out in a room.
const Set<String> cornerBackKinds = <String>{'corner bench'};

/// The backed kinds ([backedKinds]) the generator lays with their back on a
/// wall of their room (GEN-079 as amended on the night of 2026-12-10;
/// owner, on `output/scratch/more4/home-23-rect`: "the sofa is facing the
/// wall, it should ideally be placed on the upper wall of the living
/// room"): the wall above it when it lies across or takes one square, the
/// wall beside it when it stands (the grid mirrors the drawing to that
/// side, APP-UX-016). A chair, a seat or a bench stands free: it belongs at
/// a table as much as by a wall.
const Set<String> wallBackedKinds = <String>{
  'bed', 'bunk', 'two-seat sofa', 'long sofa', 'piano', 'bathtub', //
  'kitchen worktop', 'bunk berth', 'seat pair table', 'bar counter', //
};

/// Counters with a working front and a back (GEN-098; owner, 2026-12-11,
/// on Detective Easy 81: "the serving countertop seen from behind makes
/// little sense, perhaps on the bottom of the room we can find something
/// else to put, like a table for the cafeteria"). The board looks down
/// the grid, so a counter lying across against its room's bottom wall
/// shows the player its back; it is never laid there. The kitchen corner counters
/// turn round a corner and are not in the list: an L has a front either
/// way.
const Set<String> counterKinds = <String>{
  'canteen counter', 'till counter', 'service desk', 'shop counter', //
  'bank teller counter', 'bar counter', 'coffee bar', 'praline counter', //
  'toy counter', 'reception desk', 'kitchen worktop', //
};

/// The counters where staff stand: the shop, till, bar and bank teller
/// counters, the reception desk, the coffee bar and the corner café
/// counter. Like every counter they block their squares: nobody stands on
/// them, and a statement says "beside the bar counter" (owner, 2026-12-13:
/// "Let's drop the "behind counter" and replace it with "beside counter""
/// and "Make sure nobody can be placed behind, only beside. It looks
/// weird"). From 2026-12-11 to 2026-12-13 a person could stand behind them
/// (GEN-099, retired, docs/History.md). A Cats case keeps them as
/// furniture tops a cat climbs ([climbKinds], GEN-073). The set names
/// them for the generator's check (`staffCounterFault`) and for their
/// tops, which still face the staff's side (`kindTops`).
const Set<String> staffCounterKinds = <String>{
  'shop counter', 'till counter', 'bar counter', //
  'bank teller counter', 'reception desk', 'coffee bar', //
  'corner cafe counter', //
};

/// Whether a counter on [squares] (row, column) stands against its room's
/// bottom wall with the room above it (GEN-098): it lies in one row, the
/// square below each of its squares is outside its area ([outside]: off
/// the grid or another area), and the square above at least one of them
/// is inside. A counter in a room one row deep has a wall above too and is
/// not refused.
bool counterOnBottomWall(
  List<(int, int)> squares,
  bool Function(int row, int col) outside,
) {
  final row = squares.first.$1;
  if (squares.any(((int, int) s) => s.$1 != row)) return false;
  return squares.every(((int, int) s) => outside(s.$1 + 1, s.$2)) &&
      squares.any(((int, int) s) => !outside(s.$1 - 1, s.$2));
}

/// Whether a cornered object on [squares] (row, column; three squares of a
/// two-by-two block) has at least one of its two backs along its area's
/// edge (GEN-079). [inArea] says whether a square lies in the object's own
/// area (false off the grid). False for any other shape.
///
/// The bend square is the one diagonally opposite the empty quarter of the
/// block. The two backs are the sides of the bend square that face away
/// from the empty quarter, each running on along its arm: the outer side
/// of the arm up or down, and the outer side of the arm across. A back is
/// on the edge when the square beyond each of its two squares, on that
/// side, is outside the area (another area, or off the grid).
bool cornerBackOnEdge(
  List<(int, int)> squares,
  bool Function(int row, int col) inArea,
) {
  if (squares.length != 3) return false;
  final rows = <int>{for (final (int r, _) in squares) r};
  final cols = <int>{for (final (_, int k) in squares) k};
  if (rows.length != 2 || cols.length != 2) return false;
  final top = rows.reduce((int a, int b) => a < b ? a : b);
  final left = cols.reduce((int a, int b) => a < b ? a : b);
  if (!rows.contains(top + 1) || !cols.contains(left + 1)) return false;
  (int, int)? empty;
  for (final r in <int>[top, top + 1]) {
    for (final k in <int>[left, left + 1]) {
      if (!squares.contains((r, k))) empty = (r, k);
    }
  }
  if (empty == null) return false;
  final (er, ek) = empty;
  // The bend, diagonally opposite the empty quarter.
  final br = 2 * top + 1 - er;
  final bk = 2 * left + 1 - ek;
  // Away from the empty quarter, down or up and right or left.
  final dr = br - er;
  final dk = bk - ek;
  // The arm up or down (column bk) backs onto the side dk.
  final upright = !inArea(br, bk + dk) && !inArea(er, bk + dk);
  // The arm across (row br) backs onto the side dr.
  final across = !inArea(br + dr, bk) && !inArea(br + dr, ek);
  return upright || across;
}

/// Seats built into a window (GEN-080; owner, 2026-12-05, problem 108:
/// "The window seat should be adjacent to the wall, perhaps flipped
/// horizontally or adjacent to the wall"; ruled "Generator + mirror, plus
/// make sure the object is placed exactly where it is supposed to be, i.e.
/// directly on the edge and on a wall from the interior towards the
/// outside"). Its window side lies along an outer wall of its area
/// ([windowWall]). The drawings put the window along the top lying across
/// (`wide/window_seat_h1`, `_h2`) and at the left standing (`_v1`, `_v2`),
/// which the grid mirrors when the outer wall is at the right
/// (`mirrorBack`, `lib/widgets/facing.dart`).
const Set<String> windowSeatKinds = <String>{'window seat'};

/// The side of a window seat on which its window lies (GEN-080).
enum WindowWall { top, left, right }

/// The outer wall a window seat on [squares] (row, column; two squares in
/// a line) has its window on (GEN-080), or null when it has none.
///
/// [outside] says whether a square is beyond the outer walls of the seat's
/// area: off the grid, or in an area outdoors (`AreaSpec.indoor` false).
/// Lying across, the wall is directly above both squares ([WindowWall.top]);
/// the drawings have no window at the bottom, so a wall only below does not
/// count. Standing, it is directly left of both squares, or else directly
/// right of both: left first, the way the drawings are made, so a seat
/// with an outer wall on both sides is drawn as it is. Any other shape has
/// none. The seat's own area must be indoors too; the callers ask that
/// (an area outdoors has no outer wall to sit in), the generator by never
/// laying one there and `checkShipped` by refusing it. The generator, the
/// ship check and the grid's mirror all ask this one function, so they
/// cannot disagree.
WindowWall? windowWall(
  List<(int, int)> squares,
  bool Function(int row, int col) outside,
) {
  if (squares.length != 2) return null;
  final (r0, k0) = squares[0];
  final (r1, k1) = squares[1];
  if (r0 == r1 && (k0 - k1).abs() == 1) {
    return outside(r0 - 1, k0) && outside(r1 - 1, k1) ? WindowWall.top : null;
  }
  if (k0 == k1 && (r0 - r1).abs() == 1) {
    if (outside(r0, k0 - 1) && outside(r1, k1 - 1)) return WindowWall.left;
    if (outside(r0, k0 + 1) && outside(r1, k1 + 1)) return WindowWall.right;
  }
  return null;
}

/// The kinds of object that give light, by name: a lamp (the city's lamp
/// post), a lantern, a fireplace, a stove, and the fir tree, the lit
/// Christmas tree (owner, 2026-12-10, evening: "The christmas tree should
/// also emit light"), and the campfire, in every place, since 2026-12-18
/// (owner, by multiple choice, "Everywhere", before bravo; it was ruled no
/// light on the evening of 2026-12-10, docs/History.md). The view lifts the shade round one (APP-UX-037, `lib/widgets/grid_light.dart`)
/// and the generator sets one in a room indoors that gets no window
/// (GEN-088). The floor lamp, the reading lamp and the candle joined on the
/// night of 2026-12-10, when their drawings came (docs/Art.md 12.58; owner,
/// that evening: "let's add some indoor lamps objects too, Especially to
/// dark areas"; TODO 328): the floor lamp for living rooms, lobbies,
/// libraries, halls, shops and offices, the reading lamp for bedrooms, cafes,
/// bistros and hotel rooms, the candle for cabins, caves, barns, attics and
/// the Christmas rooms with no lantern or fireplace. Each one square, it
/// blocks (`sit: false`). A room lists one of them at most, and only where
/// it has no light; the five places whose 36 letters and digits were taken
/// (home, home_cat, flats, grandma, village) list theirs on capital codes
/// since 2026-12-11 (TODO 337).
const Set<String> lightKinds = <String>{
  'street lamp',
  'lantern',
  'fireplace',
  'stove',
  'fir tree',
  'floor lamp',
  'reading lamp',
  'candle',
  'campfire',
};

/// How many windows a room indoors gets (GEN-087; owner, 2026-12-10,
/// evening, by multiple choice: "One per four squares, at most three"): one
/// for every [wallPerWindow] pieces of outer wall, [windowsAtMost] at most,
/// one at least when it has an outer wall at all. A window seat's window
/// counts as one of them.
const int wallPerWindow = 4;
const int windowsAtMost = 3;

/// Natural spaces: rooms indoors that no one built, with no door and no
/// window (GEN-087, GEN-091 as amended on 2026-12-11; owner, 2026-12-11, of
/// `easy-108`: "In case 108 Easy the cave should have no door and no
/// window", then by multiple choice "Every natural space (caves, grottos,
/// tents) has no door and no window, lit by a candle or a lantern"). One is
/// entered from the open air as a room with no opening: no door joins it to
/// a building or to the outdoors, no window is set in its walls, and it
/// keeps a light of its own (GEN-088) whether or not it touches the open
/// air. A name, so it means the same in every place; the Grotto and the
/// Tent are in no place yet (the Camp's Tents are an area outdoors, which
/// has no door or window anyway).
const Set<String> naturalRooms = <String>{'Cave', 'Grotto', 'Tent'};

/// Rooms of glass (owner, 2026-12-10, evening, on `more4/flowers-3`: "the
/// greenhouse should have more windows"; built on the night of
/// 2026-12-11, GEN-087 amended): a window for every [wallPerGlassWindow]
/// pieces of outer wall, [glassWindowsAtMost] at most.
const Set<String> glassRooms = <String>{'Greenhouse'};
const int wallPerGlassWindow = 2;
const int glassWindowsAtMost = 6;

/// Rooms half open to the sky, shaded between the outdoors and a room
/// indoors (APP-UX-037; owner, 2026-12-10, evening: "light the balconies at
/// 'B' level ... rather than 'C' (interior, current)", and by multiple
/// choice every group offered: the balconies and terraces, the roofed open
/// places, the glass house, the walled open air). Read by the view only
/// (`lib/widgets/grid_light.dart`): no rule reads it, and [AreaSpec.indoor]
/// stays what it is for every rule (a Greenhouse is indoors for the
/// windows and the window seats, a Market outdoors for Frosty).
const Set<String> halfOpenRooms = <String>{
  'Balcony', 'Terrace', 'Roof Terrace', 'Sun Terrace', 'Rooftop Garden', //
  'Porch', 'Deck', 'Loading Bay', 'Jetty', 'Pier', //
  'Greenhouse', //
  'Courtyard', 'Yard', 'Snowy Yard', 'Back Yard', 'Well Yard', //
  'Market', 'Christmas Market', 'Square', 'Clock Square', //
};

/// Rooms that stand at the water's edge and must share a wall with water
/// (GEN-051; owner, 2026-12-02: "A pier must touch water"). Every name of
/// the kind the owner listed, in any place, the waiting ones included:
/// Dock and Quay are in no place yet. The Workshop's Loading Bay is a yard
/// for sleighs and wagons, not a dock on water (its American name, "Loading
/// Dock", is only a word), so it is not one of them.
const Set<String> pierRooms = <String>{
  'Pier', 'Jetty', 'Boat House', 'Dock', 'Quay', //
};

/// The rooms that are water, for [pierRooms] (GEN-051) and footbridges
/// (GEN-053): every room drawn with the water floor, and the two of frozen
/// water a jetty or a footbridge can reach over the ice. The Ice Rink and
/// the Skating Rink are ice but not water.
const Set<String> waterRooms = <String>{
  'Sea', 'Lake', 'Pond', 'Pool', 'River', 'Canal', 'Spring', //
  'Frozen Pond', 'Open Ice', //
  // The streams of the open-air places (GEN-094, 2026-12-11).
  'Stream', 'Frozen Stream', //
};

/// Bridges of one square over a stream one square wide (GEN-094; owner,
/// 2026-12-11: "go ahead, make the AI draft of the plank bridge"): each
/// stands on a square of water with land on two opposite sides of it
/// ([plankSpans]), never beside another.
const Set<String> plankBridgeKinds = <String>{'plank bridge'};

/// The kind across a station engine's front line, two squares (GEN-100;
/// one square until the cars grew two wide on 2026-12-12): drawn heading
/// away from its cab (`Art.trainNose`).
const String trainNoseKind = 'train nose';

/// How many of its squares a pier has beside water at least (GEN-051 as
/// amended on 2026-12-02: a Pier of twenty squares met the Sea at one).
const int pierWetSquares = 2;

/// Objects that cross water from bank to bank (GEN-053; owner, 2026-12-02:
/// footbridges "must cross water"): each lies in a room of [waterRooms]
/// and the square beyond each of its ends is land ([spansWater]).
const Set<String> bridgeKinds = <String>{'footbridge'};

/// Whether a straight object on [squares] (row, column; in a line) spans
/// water from land to land (GEN-053): the square beyond each end, along
/// the object's length, is [land]: on the grid, in an outdoor room that is
/// not water. Not the grid's outline, not the wall of a room indoors.
bool spansWater(
  List<(int, int)> squares,
  bool Function(int row, int col) land,
) {
  final sorted = List<(int, int)>.of(squares)
    ..sort(
      ((int, int) a, (int, int) b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2,
    );
  final (r0, k0) = sorted.first;
  final (r1, k1) = sorted.last;
  final dr = (r1 - r0).sign;
  final dk = (k1 - k0).sign;
  if ((dr != 0) == (dk != 0)) return false;
  return land(r0 - dr, k0 - dk) && land(r1 + dr, k1 + dk);
}

/// Whether a plank bridge ([plankBridgeKinds]) may stand on square (r, k)
/// (GEN-094): it crosses its stream from bank to bank, so the squares on two
/// opposite sides of it, above and below or left and right, are [land].
bool plankSpans(int r, int k, bool Function(int row, int col) land) =>
    (land(r - 1, k) && land(r + 1, k)) || (land(r, k - 1) && land(r, k + 1));

/// Furniture that comes in groups (GEN-072; owner, 2026-12-05, problem 81:
/// three tables in the Cafe; "I would like the room to be more visually
/// varied and more naturally looking"; ruling "Furniture groups"): a
/// table gets a chair or a stool beside it, a desk a chair, a sofa a rug
/// or an armchair. The chair gave way to the stool on 2026-12-11 (owner,
/// after the style pilot: "The chair looks horrible", ruled "A stool
/// instead"): the stool is now the partner of tables and desks alike. The
/// key is the kind that heads the group, the value the
/// kinds of one square that may stand beside it, in order. Where a room
/// lists the head and one of its partners, the head is laid only with a
/// partner on a free square beside it (orthogonally, in the same room);
/// with no room for one the head is not laid. A room that lists none of
/// the partners lays the head as before. The long table, the corner desk
/// and the long and corner sofas are the same furniture (agent reading of
/// the ruling, 2026-12-05).
const Map<String, List<String>> furnitureGroups = <String, List<String>>{
  'small table': <String>['stool'],
  'long table': <String>['stool'],
  'school desk': <String>['stool'],
  'corner desk': <String>['stool'],
  // The long desk, placed on 2026-12-11: the same furniture as the desk.
  'long desk': <String>['stool'],
  'two-seat sofa': <String>['round rug', 'armchair'],
  'long sofa': <String>['round rug', 'armchair'],
  'corner sofa': <String>['round rug', 'armchair'],
};

/// The smallest room of water there is (GEN-055; owner, 2026-12-02: "water
/// rooms at least 4 squares"). A Pool or a Lake of two squares reads as a
/// puddle.
const int waterRoomMin = 4;

/// The most objects of one kind a room holds (GEN-056; owner, 2026-12-02:
/// "at most 2 objects of one kind per room"): six banquet tables made a
/// Break Room a feast hall, three beds a dormitory.
const int kindsPerRoom = 2;

/// Two areas of a place of which a case has one (owner, 2026-12-14, R26-6:
/// the flats' Basement and Wine Cellar, "for variety"): of the two, the
/// one later in the shuffled pool leaves it. No random call.
const Map<String, String> eitherAreas = <String, String>{
  'Wine Cellar': 'Basement',
};

/// What may stand on an ice floor (GEN-058; owner, 2026-12-02: "no
/// furniture on ice floors"), judged from the drawings: a sledge, a snow
/// pile and an ice hole belong on the ice, reeds stand frozen in it and a
/// footbridge crosses it. Benches, corner benches, fences and tables are
/// furniture of the bank, not of the ice.
const Set<String> onIce = <String>{
  'sledge', 'snow pile', 'ice hole', 'reeds', 'footbridge', //
  // The plank bridge crosses a frozen stream (GEN-094, 2026-12-11).
  'plank bridge', //
  // Drawn for the ice (places spec of 2026-12-02, X3), in play since
  // 2026-12-03 (GEN-064).
  'toboggan', 'snow bank', 'ice sculpture', //
};

/// Where a kind's second drawing contradicts the room, so that only its
/// first is shown there (owner, 2026-12-02: "indoor rooms use ONLY the long
/// bench's first drawing").
enum FirstOnly {
  /// Rooms indoors: the long bench's second drawing was the green iron
  /// park bench when this was ruled; since then it is a walnut bench with a
  /// red cushion (objects_long_fine_3; noticed 2026-12-05), which would
  /// suit a room too. Kept until the slim long bench (docs/Art.md 12.51)
  /// replaces both drawings.
  indoor,

  /// Rooms outdoors: the corner bench's second drawing is a teal booth
  /// with striped cushions, a cafe seat.
  outdoor,

  /// The Christmas places: the hedge's second drawing is in flower.
  christmas,
}

/// The kinds whose second drawing contradicts some of their rooms, and
/// where (judged from every second drawing against the rooms listing its
/// kind, 2026-12-02; `docs/Settings.md`). Every one is long: two of one
/// long kind never touch (GEN-056), so a room showing the first drawing
/// twice never shows it as one object.
const Map<String, FirstOnly> firstDrawingOnly = <String, FirstOnly>{
  'long bench': FirstOnly.indoor,
  'corner bench': FirstOnly.outdoor,
  'hedge': FirstOnly.christmas,
};

/// Whether an object called [kind] in [area] of [place] is shown only in
/// its first drawing ([firstDrawingOnly]).
bool onlyFirstDrawing(String kind, SettingDef place, AreaSpec area) =>
    switch (firstDrawingOnly[kind]) {
      FirstOnly.indoor => area.indoor,
      FirstOnly.outdoor => !area.indoor,
      FirstOnly.christmas => place.christmas,
      null => false,
    };

/// Objects a room has one of, if any (GEN-045; owner, 2026-12-01: two
/// fireplaces in one room is rarely the case), and every vehicle. The
/// third line came with the long objects of the evening of 2026-12-01
/// (`output/prompts/long_objects_plan.json`).
const Set<String> landmarks = <String>{
  'fireplace', 'stove', 'fountain', 'campfire', 'well', 'statue', 'skeleton',
  'drum kit', 'kiosk', 'phone box', 'postbox', 'workbench', 'fir tree',
  'washer', 'printer', 'server', 'screen', 'trophy', //
  'piano', 'pool table', 'bathtub', 'blackboard', 'footbridge',
  'volleyball net', 'diving board', 'slide', 'seesaw', //
  'car', 'tractor', 'sleigh', 'boat', 'canoe', 'lifeboat', 'rickshaw',
  'wagon', 'bus', //
  // The places of the ruby round (2026-12-02): a town has one clock and a
  // slope one lift; the toboggan is a vehicle and the ice sculpture the
  // rink's one carving (in play since 2026-12-03, GEN-064).
  'clock', 'ski lift', 'toboggan', 'ice sculpture', //
  // The ship's wheel (owner, 2026-12-11, input/4, on the Ship's Bridge with
  // two: "there shouldnt be 2 timone in the same room on the boat. The boats
  // could have 'timone' though"). The waterfall, placed the same day, is
  // what the plan of the waiting objects made it (docs/Art.md 12.11): one
  // to a pond or a lake.
  'ship wheel', 'waterfall', //
};

/// The train's own objects (owner, 2026-12-03, problems 52 and 60: "no
/// sofa, double bed, rugs or long wooden bench in the train"), drawn the
/// same day (input/new17, prompts by agent ART), in the Train and the Snow
/// Train alike with the same codes. The bunk berths are the Sleeper's bed
/// and the paired seats a seat for two with a little table across the
/// join: two squares, one can be on them, each with a back
/// ([backedKinds]). The luggage rack and the dining car's table are one
/// square each and block.
///
/// The second four (owner, 2026-12-03 evening, by multiple choice: "add
/// train objects so train rooms reach three long kinds (two squares or
/// more) per room"), drawn on 2026-12-04 (input/new19, docs/Art.md 12.33):
/// for the Luggage Car a row of stacked trunks (two squares, blocks) and a
/// heap of mail sacks (two squares, one can be on it); for the Dining Car
/// a long bar counter with stools (two squares, blocks; its back the wall
/// behind the bar, [backedKinds]) and a serving trolley (one square; it
/// blocks, the art side's choice, as the owner gave only its size).
///
/// The modern Engine (owner, 2026-12-04, problem 66: "the stove doesn't
/// make sense to be inside the locomotive ... modern locomotive controls in
/// 1 tile, several variants, display with joystick, some panel with
/// buttons, a train driver chair"; rulings "Control desk + driver seat",
/// "Modern in both trains", "Long control console"), drawn the same day
/// (input/new20, docs/Art.md 12.39): a control desk (one square, blocks,
/// three drawings; the Engine's must), a driver's seat (one square, one
/// can be on it) and a control console along the front window (two
/// squares, blocks; its back the window, [backedKinds]). The stove, the
/// log pile and the coal heap left both Engines, and both trains, then;
/// their codes i, p and q went to these three. Since the station (GEN-100,
/// 2026-12-12) the engine is its nose and its cab: the driver seat stays.
const List<KindSpec> trainKinds = <KindSpec>[
  KindSpec('x', 'bunk berth', sit: true, shape: Shape.two),
  KindSpec('y', 'seat pair table', sit: true, shape: Shape.two),
  KindSpec('z', 'luggage rack', sit: false),
  KindSpec('r', 'dining table', sit: false),
  KindSpec('a', 'trunk stack', sit: false, shape: Shape.two),
  KindSpec('n', 'mail sacks', sit: true, shape: Shape.two),
  KindSpec('f', 'serving trolley', sit: false),
  KindSpec('p', 'driver seat', sit: true),
  // The engine's front (GEN-100; owner, 2026-12-11, night: "the engine's
  // front square its drawn nose (an object, nobody on it)"), across both
  // lanes since the cars grew two wide (owner, 2026-12-12, option A). The
  // control desk, the control console and the bar counter left the
  // trains with the station: the engine has its nose and its cab's seat.
  KindSpec('h', 'train nose', sit: false, shape: Shape.two),
];

class SettingDef {
  const SettingDef(
    this.id,
    this.name,
    this.gridNames,
    this.areas,
    this.kinds, {
    this.christmas = false,
    this.awaited = const <KindSpec>[],
    this.awaitedAreas = const <AreaSpec>[],
    this.layout = const OpenAir(),
    this.base,
  });
  final String id;
  final String name;

  /// The id of the place this one is a copy of in another period (GEN-095;
  /// owner, 2026-12-11, by multiple choice: "a copy with a base", as the
  /// winter places are copies): `'train'` for the Steam Train. Null for a
  /// place of its own. A copy is made by `periodCopy` (vintage.dart) from
  /// its base's rooms and kinds, so it keeps their names, codes, grids and
  /// plan; it takes its base's floors and place strip where it has none of
  /// its own. Read by the floors (`floorOf`), the strip (`placeTopOf`) and
  /// the books' chapters (`bookSettings`); the generator draws a copy as
  /// any place, from its own lists.
  final String? base;

  /// How the place lays out its areas (GEN-089, night of 2026-12-10): a
  /// [House] round a hall, a [StationLayout] of tracks and platforms, a [Waterside]
  /// with its canal, or the [OpenAir] growth every place had until then.
  /// Read by the generator only; a place keeps [OpenAir] until its own
  /// plan is built and drawn for the owner.
  final Layout layout;

  /// The kinds this place will have once they are drawn (GEN-064): listed
  /// in the rooms' [AreaSpec.awaits], with codes of their own that no kind
  /// of [kinds] has. Never drawn into a scene, never in a pack, never named
  /// to a player.
  final List<KindSpec> awaited;

  /// The rooms of this place that wait for a drawing (GEN-064): a room
  /// whose every must kind is awaited (the Play Room is its cat tree), or
  /// that has fewer than two drawn kinds. The generator draws only from
  /// [areas]; a room moves there when its drawing arrives.
  final List<AreaSpec> awaitedAreas;

  /// The names of the two grids when a case is split in two.
  final List<String> gridNames;
  final List<AreaSpec> areas;
  final List<KindSpec> kinds;

  /// A place of Christmas mode, and of no other mode (owner, 2026-11-27:
  /// one flag instead of a season per place).
  final bool christmas;
}

/// The places of Detective mode, in the order its packs give them turns
/// (GEN-061): the twelve of today ([todaySettings]). Five of them are Cats
/// places too, as they are (`catSettings` in cats.dart). The three Vintage
/// copies (`vintagePlaces`, vintage.dart) took turns after the twelve from
/// 2026-12-11 and are parked since 2026-12-12 (owner: out of every pack
/// before bravo, to return in a fourth mode, History, after it; GEN-095):
/// they stay in `allSettings` (christmas.dart), in no pack.
final List<SettingDef> settings = <SettingDef>[...todaySettings];

/// The twelve places of today in Detective mode, in the order the packs
/// give them turns (GEN-061); the books' twelve chapters, but where a
/// Vintage twin takes a place's chapter (`bookSettings`, gen_book.dart).
const List<SettingDef> todaySettings = <SettingDef>[
  SettingDef(
    'home',
    'Home',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Kitchen', 'ctspln1k', must: 'nk', grid: 0),
      // A reading lamp in the Bedroom, a floor lamp in the Living Room, the
      // Hall and the Landing (TODO 337, 2026-12-11: capital codes, owner by
      // multiple choice "Allow capital letters"): their light when they
      // have no window (GEN-088).
      AreaSpec('Bedroom', 'brcowu0Y', must: 'b', grid: 1),
      AreaSpec('Bathroom', 'rpzu96', must: 'z', grid: 1),
      AreaSpec('Living Room', 'crtplofdgyuZ', must: 'dfg', grid: 0),
      // The Hall is Downstairs and joins the rooms (the spine of the house
      // plan, GEN-090); the Landing is its Upstairs twin (owner, 2026-12-10,
      // night: "a Hall downstairs and a Landing upstairs"). Until then one
      // Hall stood Upstairs only.
      AreaSpec('Hall', 'rpouwxiqZ', grid: 0),
      AreaSpec('Landing', 'rpouwxiqZ', grid: 1, onlyWithGrids: true),
      AreaSpec('Garden', 'epcth2mji34', must: 'e43ph2', indoor: false, grid: 0),
      // The bin and the paint pot left the Garage to free two codes for the
      // Bathroom (owner, 2026-12-05, "Swap out small props"); the cardboard
      // box keeps its two kinds of one square.
      AreaSpec('Garage', 'av578', must: 'a', grid: 0),
    ],
    <KindSpec>[
      KindSpec('c', 'stool', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('n', 'kitchen corner counter', sit: false, shape: Shape.ell),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('i', 'long bench', sit: true, shape: Shape.three),
      KindSpec('j', 'fence', sit: false, shape: Shape.three),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('u', 'long rug', sit: true, shape: Shape.three),
      KindSpec('m', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('v', 'ladder', sit: false, shape: Shape.three),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('y', 'piano', sit: false, shape: Shape.two),
      // People can be in the bath since 2026-12-07 (owner, problem 118:
      // "Why can nobody be in the bathtub? People should be able to be in
      // the bath."; ruled "Everyone, every mode"); it blocked until then.
      KindSpec('z', 'bathtub', sit: true, shape: Shape.two),
      KindSpec('0', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('1', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('2', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('3', 'flower bush', sit: false),
      KindSpec('4', 'apple tree', sit: false),
      KindSpec('5', 'crate', sit: false),
      // The codes of the bin and the paint pot since 2026-12-05 (owner,
      // "Swap out small props"): the Bathroom's washstand, and a cardboard
      // box for the Garage.
      KindSpec('6', 'washstand', sit: false),
      KindSpec('7', 'cardboard box', sit: false),
      KindSpec('k', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('q', 'bookshelf', sit: false),
      // Drawn lying on 2026-12-02 night (docs/Art.md 12.25), for the Garage
      // it was asked for (docs/Settings.md, "Rooms below the minimums").
      KindSpec('8', 'tool bench', sit: false, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Bathroom's long kind in place of the wardrobe.
      KindSpec('9', 'vanity unit', sit: false, shape: Shape.two),
      // The lamps, on capital codes: the 36 letters and digits were all
      // taken (TODO 337, 2026-12-11).
      KindSpec('Z', 'floor lamp', sit: false),
      KindSpec('Y', 'reading lamp', sit: false),
    ],
    // A house round its hall (GEN-090; owner, 2026-12-10, night): the
    // living room the largest room, the garage for one car.
    layout: House(
      spine: 'Hall',
      weights: <String, int>{
        'Living Room': 3,
        'Kitchen': 2,
        'Bedroom': 2,
        'Garage': 2,
        'Bathroom': 1,
      },
      caps: <String, int>{'Garage': 6},
    ),
  ),
  SettingDef(
    'beach',
    'Beach',
    <String>['North Beach', 'South Beach'],
    <AreaSpec>[
      AreaSpec('Sand', 'wdupisvj3', indoor: false),
      AreaSpec('Sea', 'bkeamsqjx', indoor: false),
      // The indoor dining chair and side table left the Pier for the rope
      // coil and the barrel drawn for the Ship (room audit, owner
      // 2026-12-05, "Approve all").
      AreaSpec('Pier', '1lhf3', indoor: false),
      // A reading lamp on the Cafe's side table (TODO 328, night of
      // 2026-12-10): the Cafe's light when it has no window (GEN-088).
      AreaSpec('Cafe', 'ctno2hr', must: 'ton2'),
      AreaSpec('Dunes', 'wpkfiyz', must: 'y', indoor: false),
      AreaSpec('Rocks', 'kwixg', must: 'kx', indoor: false),
    ],
    <KindSpec>[
      KindSpec('w', 'towel', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('d', 'sunbed', sit: true),
      KindSpec('u', 'umbrella', sit: false),
      KindSpec('p', 'palm', sit: false),
      KindSpec('k', 'small rock', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('n', 'till counter', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'canoe', sit: true, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('i', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('e', 'raft', sit: true, shape: Shape.two),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('s', 'surfboard', sit: true, shape: Shape.two),
      KindSpec('m', 'air mattress', sit: true, shape: Shape.two),
      KindSpec('h', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('j', 'beach ball', sit: false),
      KindSpec('q', 'swim ring', sit: true),
      KindSpec('x', 'big rock', sit: false, shape: Shape.two),
      KindSpec('y', 'dune', sit: false),
      KindSpec('g', 'rock pool', sit: false, shape: Shape.two),
      KindSpec('z', 'beach grass', sit: false, shape: Shape.two),
      // The Ship's drawings, on the Pier since 2026-12-05 (room audit).
      KindSpec('1', 'barrel', sit: false),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Cafe's counter in place of the kitchen corner counter, and a
      // deckchair on the Sand and the Pier.
      KindSpec('2', 'corner cafe counter', sit: false, shape: Shape.ell),
      KindSpec('3', 'deckchair', sit: true),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('r', 'reading lamp', sit: false),
    ],
  ),
  SettingDef(
    'forest',
    'Forest',
    <String>['East Woods', 'West Woods'],
    <AreaSpec>[
      // The bamboo in the Clearing and the waterfall in the Lake (owner,
      // 2026-12-11, by multiple choice: "the waterfall in the Forest and the
      // Park; the bamboo in the Park and the Forest").
      AreaSpec('Clearing', 'lkufgpn1', indoor: false),
      AreaSpec('Pines', 'lkgnfe', must: 'e', indoor: false),
      AreaSpec('Lake', 'bkaijsq0', indoor: false),
      // A candle in the Cabin and the Cave (TODO 328, night of 2026-12-10):
      // their light when they have no window (GEN-088).
      AreaSpec('Cabin', 'ctrdomwh'),
      AreaSpec('Path', 'lkufng', indoor: false),
      AreaSpec('Cave', 'klgvxyh', must: 'kv'),
      // The stream, one square wide, laid by the plan (GEN-094; owner,
      // 2026-12-11).
      AreaSpec('Stream', 'z', must: 'z', indoor: false),
    ],
    <KindSpec>[
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11).
      KindSpec('z', 'plank bridge', sit: true),
      KindSpec('u', 'bush', sit: false),
      KindSpec('k', 'small rock', sit: false),
      KindSpec('l', 'log', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('c', 'stool', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('d', 'bed', sit: true, shape: Shape.two),
      KindSpec('a', 'canoe', sit: true, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('g', 'log pile', sit: false, shape: Shape.three),
      KindSpec('i', 'raft', sit: true, shape: Shape.two),
      KindSpec('j', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('n', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('m', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('s', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('e', 'pine tree', sit: false),
      KindSpec('q', 'duck', sit: false),
      KindSpec('v', 'big rock', sit: false, shape: Shape.two),
      KindSpec('x', 'campfire', sit: false),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('y', 'stalagmites', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('h', 'candle', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64): digits, the letters being all in use.
      // The waterfall a rock cliff with its pool, one square, or two lying
      // across (GEN-046 as amended on 2026-12-12; [acrossOnly]); the bamboo
      // a clump of canes, two. Both block.
      KindSpec('0', 'waterfall', sit: false, also: Shape.two),
      KindSpec('1', 'bamboo', sit: false, shape: Shape.two),
    ],
    // A forest along its path (GEN-090 as amended on 2026-12-11; the audit,
    // section 4): the Pines and the Clearing the bulk, the Lake a block at an
    // end, the Cabin with its door onto the path. The Cave has no door
    // (`naturalRooms`, owner, 2026-12-11).
    layout: House(
      spine: 'Path',
      band: false,
      spineWidth: 1,
      stream: 'Stream',
      weights: <String, int>{
        'Pines': 3,
        'Clearing': 3,
        'Lake': 2,
        'Cabin': 2,
        'Cave': 1,
      },
    ),
  ),
  SettingDef(
    'city',
    'City',
    <String>['Old Town', 'New Town'],
    <AreaSpec>[
      AreaSpec('Street', 'amilufh', must: 'aum', indoor: false),
      // No park bench in a shop; the Bank's must was the reception desk,
      // not the post-office counter (room audit, owner 2026-12-05,
      // "Approve all"), and since its drawing came the same day the bank
      // teller counter, with a safe (input/new26, "Cut all"). No museum
      // display case in the Shop (owner, 2026-12-05, problem 85, "Out now
      // + toy counter": the display case stays in museum rooms only); it
      // keeps three long kinds.
      // A floor lamp in the Shop and the Bank, a reading lamp in the Cafe
      // (TODO 328, night of 2026-12-10): their light when they have no
      // window (GEN-088).
      AreaSpec('Shop', 'stbdqr', must: 'sd'),
      AreaSpec('Cafe', 'tckxojv', must: 'tokx'),
      AreaSpec('Square', 'nmeihlwu', indoor: false),
      // The reception desk left the Bank for the teller counter (owner,
      // 2026-12-05, "Remove the desk").
      // The long desk in the Bank, the City's office (owner, 2026-12-11, by
      // multiple choice: "the long desk in the offices").
      AreaSpec('Bank', 'tclgyzr0', must: 'y'),
      AreaSpec('Park', 'neimhlwpf', must: 'ehw', indoor: false),
    ],
    <KindSpec>[
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('m', 'street lamp', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('i', 'bin', sit: false),
      KindSpec('k', 'till counter', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('d', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('u', 'bus', sit: true, shape: Shape.three),
      KindSpec('g', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('q', 'service desk', sit: false, shape: Shape.two),
      // The reception desk was here for the Bank from the room audit to the
      // same evening of 2026-12-05 ("Remove the desk").
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Cafe's counter in place of the kitchen corner counter; the Bank's
      // teller counter (its must) and its safe.
      KindSpec('x', 'corner cafe counter', sit: false, shape: Shape.ell),
      KindSpec('y', 'bank teller counter', sit: false, shape: Shape.two),
      KindSpec('z', 'safe', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`). The place's lamp (m) is
      // the street lamp outdoors.
      KindSpec('r', 'floor lamp', sit: false),
      KindSpec('v', 'reading lamp', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64): a digit, the letters being all in use.
      KindSpec('0', 'long desk', sit: false, shape: Shape.two),
    ],
    // A town along its street (GEN-090 as amended on 2026-12-11; the audit of
    // 2026-12-10, section 5): the Square and the Park blocks beside it.
    layout: House(
      spine: 'Street',
      band: false,
      spineWidth: 2,
      weights: <String, int>{
        'Square': 3,
        'Park': 3,
        'Shop': 2,
        'Cafe': 2,
        'Bank': 2,
      },
    ),
  ),
  SettingDef(
    'farm',
    'Farm',
    <String>['Farmyard', 'Fields'],
    <AreaSpec>[
      // A candle in the Barn, a reading lamp in the House (TODO 328, night of
      // 2026-12-10): their light when they have no window (GEN-088).
      AreaSpec('Barn', 'haogrun0', must: 'hogu', grid: 0),
      AreaSpec('Field', 'haofnuz', indoor: false, grid: 1, namesGrid: true),
      AreaSpec('Yard', 'aghfuinz', indoor: false, grid: 0, namesGrid: true),
      AreaSpec('House', 'ctblwqs1', grid: 0),
      AreaSpec('Pond', 'kdjmve', indoor: false, grid: 1),
      AreaSpec('Orchard', 'hfrnpxyz', must: 'x', indoor: false, grid: 1),
      // The stream, one square wide, in the Fields, laid by the plan
      // (GEN-094; owner, 2026-12-11).
      AreaSpec('Stream', '2', must: '2', indoor: false, grid: 1),
    ],
    <KindSpec>[
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11).
      KindSpec('2', 'plank bridge', sit: true),
      KindSpec('h', 'hay bale', sit: true),
      KindSpec('a', 'tractor', sit: true, shape: Shape.two),
      KindSpec('o', 'cow', sit: false),
      KindSpec('g', 'pig', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('k', 'small rock', sit: false),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('d', 'boat', sit: true, shape: Shape.two),
      KindSpec('s', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('i', 'log pile', sit: false, shape: Shape.three),
      KindSpec('r', 'ladder', sit: false, shape: Shape.three),
      KindSpec('u', 'trough', sit: false, shape: Shape.two),
      KindSpec('n', 'wagon', sit: true, shape: Shape.two),
      KindSpec('j', 'raft', sit: true, shape: Shape.two),
      KindSpec('m', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('q', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('v', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('e', 'duck', sit: false),
      KindSpec('x', 'apple tree', sit: false),
      KindSpec('y', 'crate', sit: false),
      // Owner, 2026-12-03: "Add the hedge there" (GEN-046: the fence lies
      // only across, the hedge makes the upright and cornered runs).
      KindSpec('z', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`); digits, the letters being
      // all in use.
      KindSpec('0', 'candle', sit: false),
      KindSpec('1', 'reading lamp', sit: false),
    ],
    // A farmstead round its yard (GEN-090 as amended on 2026-12-11; the audit,
    // section 6): the Barn and the House beside the Yard with their doors onto
    // it; the Fields grid, with no yard, in two strips.
    layout: House(
      spine: 'Yard',
      band: false,
      spineWidth: 2,
      stream: 'Stream',
      weights: <String, int>{
        'Barn': 3,
        'House': 2,
        'Field': 3,
        'Orchard': 2,
        'Pond': 2,
      },
    ),
  ),
  SettingDef(
    'school',
    'School',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      // A floor lamp in the Classroom, the Library and the Hall (TODO 328,
      // night of 2026-12-10): their light when they have no window
      // (GEN-088).
      AreaSpec('Classroom', 'dcojkbqu', must: 'djk', grid: 1),
      AreaSpec('Library', 'tcdojgqu', must: 'oq', grid: 1),
      AreaSpec('Gym', 'mbvs', must: 'mv', grid: 0),
      AreaSpec('Hall', 'ctbaroqu'),
      AreaSpec('Canteen', 'tclxpb', must: 'tlx', grid: 0),
      AreaSpec('Yard', 'neihbfw', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('d', 'school desk', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('m', 'mat', sit: true),
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('e', 'tree', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('i', 'bin', sit: false),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('r', 'long rug', sit: true, shape: Shape.three),
      KindSpec('a', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('k', 'blackboard', sit: false, shape: Shape.two),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('j', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('p', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('q', 'bookshelf', sit: false),
      KindSpec('s', 'ball basket', sit: false),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Canteen's must in place of the bakery counter.
      KindSpec('x', 'canteen counter', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('u', 'floor lamp', sit: false),
    ],
    // A school round its hall (GEN-090; the audit of 2026-12-10, section 8): the
    // gym the biggest room.
    layout: House(
      spine: 'Hall',
      weights: <String, int>{
        'Gym': 3,
        'Classroom': 2,
        'Library': 2,
        'Canteen': 2,
      },
    ),
  ),
  SettingDef(
    'train',
    'Train',
    <String>['Front Cars', 'Rear Cars'],
    // A train station since 2026-12-12 (GEN-100; owner, 2026-12-11, night:
    // "Perhaps we should go for "Train station" in which to have trains like
    // vertical sauseges 1 square wide and long with cars separate and with
    // railroad tracks design and platforms and station buildings and such";
    // ruled on the mock boards the same night). No sofa, double bed, rug or
    // long wooden bench in a train still (owner, 2026-12-03, problems 52 and
    // 60), nor in its station (the long bench is checked over the whole
    // place): the platforms have the park bench, the Waiting Room seats.
    <AreaSpec>[
      // The cars, two squares wide since 2026-12-12 (one until then): names
      // short enough to fit (the mock: "1st Class" and "Dining" fit a car one
      // square wide, "First Class" and "Dining Car" not).
      AreaSpec('Engine', 'hp', must: 'hp', grid: 0),
      AreaSpec('1st Class', 'ctlyz', must: 'cy'),
      AreaSpec('2nd Class', 'clyz', must: 'cy'),
      AreaSpec('Buffet', 'rtfyk', must: 'r'),
      AreaSpec('Sleeper', 'xle', must: 'x'),
      AreaSpec('Baggage Van', 'anlz', must: 'nl'),
      // The station building.
      AreaSpec('Ticket Hall', 'dgo', must: 'dg'),
      AreaSpec('Waiting Room', 'cgso', must: 'co'),
      AreaSpec('Station Cafe', 'wstv', must: 'ws'),
      AreaSpec('Parcels', '23na', must: '2'),
      AreaSpec('Cloakroom', '4la', must: '4'),
      // The platforms beside the tracks, and the yard.
      AreaSpec('Platform 1', 'j6o8l9', must: 'j', indoor: false),
      AreaSpec('Platform 2', 'j6o8l9', must: 'j', indoor: false),
      AreaSpec('Platform 3', 'j6o8l9', must: 'j', indoor: false),
      AreaSpec('Garden', '0mq6', must: '0m', indoor: false),
      AreaSpec('Forecourt', 'uj9', must: 'u', indoor: false),
    ],
    <KindSpec>[
      KindSpec('c', 'train seat', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('l', 'suitcase', sit: false),
      KindSpec('k', 'candle', sit: false),
      KindSpec('e', 'reading lamp', sit: false),
      ...trainKinds,
      // The station's own (GEN-100), drawn for other places already.
      KindSpec('d', 'till counter', sit: false, shape: Shape.two),
      KindSpec('g', 'plant', sit: false),
      KindSpec('o', 'clock', sit: false),
      KindSpec('w', 'coffee bar', sit: false, shape: Shape.two),
      KindSpec('s', 'stool', sit: true),
      KindSpec('v', 'pastry case', sit: false, shape: Shape.two),
      KindSpec('2', 'cardboard box', sit: false),
      KindSpec('3', 'crate', sit: false),
      KindSpec('4', 'locker', sit: false),
      KindSpec('j', 'street lamp', sit: false),
      KindSpec('6', 'park bench', sit: true, shape: Shape.three),
      KindSpec('8', 'kiosk', sit: false),
      KindSpec('9', 'bin', sit: false),
      KindSpec('0', 'flower bush', sit: false),
      KindSpec('m', 'tree', sit: false),
      KindSpec('q', 'bush', sit: false),
      KindSpec('u', 'phone box', sit: false),
    ],
    // A station (GEN-100, 2026-12-12), a row of cars from the engine with
    // the outdoors beside them until then (GEN-092, retired).
    layout: StationLayout(),
  ),
  SettingDef(
    'ship',
    'Ship',
    <String>['Upper Deck', 'Lower Deck'],
    <AreaSpec>[
      // No boat on a deck (owner, 2026-12-04, problem 79: "for the decks i
      // think we shouldn't show boats ... like rope"; "Yes, no boat on any
      // deck"): the lifeboat left the Deck and the Bow and the ship; the
      // rope and the anchor (drawn on objects_deck, docs/Art.md 12.42, 12.43)
      // stand there instead. The lifeboat is back on the Deck since
      // 2026-12-11 (owner, by multiple choice: "the lifeboat back on the
      // Ship's Deck"); the Bow stays without it. Off the Deck again on
      // 2026-12-14 (owner, R26-10: "it looks odd ... looks like a regular
      // boat"); what else stands on a deck is still open.
      // No indoor dining chair on the open deck (room audit, owner
      // 2026-12-05); a deckchair since its drawing came the same day
      // (input/new26), and the ship's wheel as the Bridge's must.
      // A rope coil, a life ring and a ventilator in place of the lifeboat
      // (owner, 2026-12-15).
      AreaSpec('Deck', 'lknhpayquv', indoor: false, grid: 0),
      AreaSpec('Bridge', 'ctsnx', must: 'x', grid: 0),
      // A reading lamp in the Cabin (TODO 328, night of 2026-12-10): its light
      // when it has no window (GEN-088).
      AreaSpec('Cabin', 'brctwsdo', must: 'b', grid: 1),
      AreaSpec('Galley', 'tlceghi', must: 'ei', grid: 1),
      AreaSpec('Hold', 'klfjm', must: 'kl', grid: 1),
      AreaSpec('Bow', 'lnpa', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('c', 'stool', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('k', 'crate', sit: false),
      KindSpec('l', 'barrel', sit: false),
      // A deck hatch (one can be on it) and an anchor winch (it blocks);
      // players read the winch as "anchor" (owner, 2026-12-04; the id keeps
      // the drawing's name, `objects/anchor_winch`). The deck hatch took
      // the place of the coil of rope ("rope") on 2026-12-11, on both ships
      // (owner: "The rope still looks like shit. Maybe we can draw something
      // else instead?", then by multiple choice the deck hatch).
      KindSpec('p', 'deck hatch', sit: true),
      KindSpec('a', 'anchor winch', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('n', 'long bench', sit: true, shape: Shape.three),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('e', 'kitchen corner counter', sit: false, shape: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('d', 'long rug', sit: true, shape: Shape.three),
      KindSpec('f', 'ladder', sit: false, shape: Shape.three),
      KindSpec('s', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('h', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('i', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('j', 'cargo pallet', sit: false, shape: Shape.two),
      KindSpec('m', 'cargo net', sit: false, shape: Shape.three),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Bridge's wheel (its must) and a deckchair on the open decks.
      KindSpec('x', 'ship wheel', sit: false),
      KindSpec('y', 'deckchair', sit: true),
      // The Deck's own things (owner, 2026-12-15; PixelLab drafts).
      KindSpec('q', 'rope coil', sit: true),
      KindSpec('u', 'life ring', sit: false),
      KindSpec('v', 'ventilator', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('o', 'reading lamp', sit: false),
      // Back on the Deck since 2026-12-11 (owner, by multiple choice), on a
      // free letter; it left the ship on 2026-12-04 (problem 79).
    ],
    // A ship along its deck (GEN-090 as amended on 2026-12-11; the audit,
    // section 10): the Bridge and the Bow beside the Deck; the Lower Deck, with
    // no deck of its own, in two strips.
    layout: House(
      spine: 'Deck',
      band: false,
      spineWidth: 2,
      weights: <String, int>{
        'Bridge': 2,
        'Bow': 2,
        'Hold': 3,
        'Cabin': 2,
        'Galley': 2,
      },
    ),
  ),
  SettingDef(
    'camp',
    'Camp',
    <String>['Lakeside', 'Hillside'],
    <AreaSpec>[
      // No indoor dining chair at the campfire (room audit, owner
      // 2026-12-05); since the camp chair was drawn the same day
      // (input/new26) it stands at the Fire Ring, and in the Tents and the
      // Field in place of the dining chair.
      AreaSpec('Fire Ring', 'flkumip0', must: 'f', indoor: false),
      AreaSpec('Tents', 'n0pim', must: 'n', indoor: false),
      AreaSpec('Lake', 'bkahjswx', indoor: false, grid: 0, namesGrid: true),
      AreaSpec('Woods', 'elkmidy', must: 'ey', indoor: false),
      AreaSpec('Field', '0pvdz', indoor: false),
      AreaSpec('Kitchen', 'tcogqr', must: 'gr'),
    ],
    <KindSpec>[
      KindSpec('n', 'tent', sit: true),
      KindSpec('l', 'log', sit: true),
      KindSpec('b', 'canoe', sit: true, shape: Shape.two),
      KindSpec('e', 'tree', sit: false),
      KindSpec('f', 'campfire', sit: false),
      KindSpec('k', 'small rock', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('u', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'boat', sit: true, shape: Shape.two),
      KindSpec('d', 'fence', sit: false, shape: Shape.three),
      KindSpec('g', 'kitchen corner counter', sit: false, shape: Shape.ell),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('i', 'log pile', sit: false, shape: Shape.three),
      KindSpec('h', 'raft', sit: true, shape: Shape.two),
      KindSpec('j', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('m', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('q', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('s', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('w', 'duck', sit: false),
      KindSpec('x', 'swim ring', sit: true),
      KindSpec('y', 'pine tree', sit: false),
      KindSpec('r', 'kitchen worktop', sit: false, shape: Shape.two),
      // Owner, 2026-12-03: "Add the hedge there" (GEN-046: the fence lies
      // only across, the hedge makes the upright and cornered runs).
      KindSpec('z', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // a camp chair in place of the indoor dining chair outdoors.
      KindSpec('0', 'camp chair', sit: true),
    ],
  ),
  SettingDef(
    'hotel',
    'Hotel',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      // A floor lamp in the Lobby and the Attic, a reading lamp in the Suite,
      // a candle on the Bar's tables (TODO 328, night of 2026-12-10): their
      // light when they have no window (GEN-088).
      // The long desk in the Lobby, the hotel's office beside its reception
      // (owner, 2026-12-11, by multiple choice: "the long desk in the
      // offices").
      AreaSpec('Lobby', 'opcflja3d6', grid: 0),
      AreaSpec('Suite', 'bcpwqak', must: 'b', grid: 1),
      AreaSpec('Attic', 'bctwoad', must: 'b', grid: 1),
      // The bar counter in place of the bakery counter and the kitchen L
      // (room audit, owner 2026-12-05, "Approve all").
      AreaSpec('Bar', 'cto4ljm5', must: '4'),
      AreaSpec('Pool', 'svuz2', must: 'svu', indoor: false, grid: 0),
      AreaSpec('Kitchen', 'tcrnx0', must: 'r0', grid: 0),
      AreaSpec('Garden', 'epchygi1', must: 'e1phy', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('c', 'stool', sit: true),
      KindSpec('o', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('t', 'small table', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('r', 'kitchen corner counter', sit: false, shape: Shape.ell),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('n', 'long table', sit: false, shape: Shape.two),
      KindSpec('g', 'long bench', sit: true, shape: Shape.three),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('a', 'long rug', sit: true, shape: Shape.three),
      KindSpec('i', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('j', 'piano', sit: false, shape: Shape.two),
      KindSpec('m', 'pool table', sit: false, shape: Shape.two),
      KindSpec('s', 'air mattress', sit: true, shape: Shape.two),
      KindSpec('v', 'diving board', sit: true, shape: Shape.two),
      KindSpec('q', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('x', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('y', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('u', 'swim ring', sit: true),
      KindSpec('z', 'beach ball', sit: false),
      KindSpec('1', 'flower bush', sit: false),
      KindSpec('0', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('2', 'lane rope', sit: false, shape: Shape.three),
      // Drawn on 2026-12-03 (input/new17), in place of the service desk
      // the Lobby had until then (TODO 189).
      KindSpec('3', 'reception desk', sit: false, shape: Shape.two),
      // Drawn for the Dining Car; in the Bar since 2026-12-05.
      KindSpec('4', 'bar counter', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`).
      KindSpec('d', 'floor lamp', sit: false),
      KindSpec('k', 'reading lamp', sit: false),
      KindSpec('5', 'candle', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64).
      KindSpec('6', 'long desk', sit: false, shape: Shape.two),
    ],
    // A hotel round its lobby downstairs (GEN-090; the audit, section 12): the
    // suite the biggest room upstairs, the kitchen small.
    layout: House(
      spine: 'Lobby',
      weights: <String, int>{'Suite': 5, 'Attic': 4, 'Bar': 4, 'Kitchen': 3},
      caps: <String, int>{'Kitchen': 6},
    ),
  ),
  SettingDef(
    'park',
    'Park',
    <String>['North Park', 'South Park'],
    <AreaSpec>[
      // The park bench on the Lawn and the Path, the waterfall in the Pond,
      // the bamboo on the Lawn and in the Rose Garden (owner, 2026-12-11, by
      // multiple choice).
      AreaSpec('Lawn', 'enuhlpma13', indoor: false),
      AreaSpec('Playground', 'wnsglah', must: 'wsg', indoor: false),
      AreaSpec('Pond', 'bdiqvx2', indoor: false),
      AreaSpec('Path', 'nuhlam1', indoor: false),
      AreaSpec('Rose Garden', 'fnhmly3', must: 'y', indoor: false),
      // A reading lamp in the Cafe (TODO 328, night of 2026-12-10): its light
      // when it has no window (GEN-088).
      AreaSpec('Cafe', 'tckzojr', must: 'tokz'),
      // The stream, one square wide, laid by the plan (GEN-094; owner,
      // 2026-12-11).
      AreaSpec('Stream', '0', must: '0', indoor: false),
    ],
    <KindSpec>[
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('e', 'tree', sit: false),
      KindSpec('u', 'bush', sit: false),
      KindSpec('f', 'fountain', sit: false),
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11).
      KindSpec('0', 'plank bridge', sit: true),
      KindSpec('w', 'swing', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('t', 'small table', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('k', 'till counter', sit: false, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('a', 'fence', sit: false, shape: Shape.three),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('d', 'raft', sit: true, shape: Shape.two),
      KindSpec('i', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('s', 'slide', sit: true, shape: Shape.two),
      KindSpec('g', 'seesaw', sit: true, shape: Shape.two),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('m', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('q', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('v', 'duck', sit: false),
      KindSpec('x', 'small rock', sit: false),
      KindSpec('y', 'flower bush', sit: false),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Cafe's counter in place of the kitchen corner counter.
      KindSpec('z', 'corner cafe counter', sit: false, shape: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('r', 'reading lamp', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64): digits, the letters being all in use.
      // The park bench of green slats, three squares, one sits on it; the
      // waterfall one square or two lying across (GEN-046 as amended on
      // 2026-12-12) and the bamboo two, both block.
      KindSpec('1', 'park bench', sit: true, shape: Shape.three),
      KindSpec('2', 'waterfall', sit: false, also: Shape.two),
      KindSpec('3', 'bamboo', sit: false, shape: Shape.two),
    ],
    // A park along its path (GEN-090 as amended on 2026-12-11; the audit of
    // 2026-12-10, section 13): the Lawn the bulk, the Pond, the Playground and
    // the Rose Garden blocks beside the path, the Cafe with its door onto it.
    layout: House(
      spine: 'Path',
      band: false,
      spineWidth: 1,
      stream: 'Stream',
      weights: <String, int>{
        'Lawn': 4,
        'Pond': 2,
        'Playground': 2,
        'Rose Garden': 2,
        'Cafe': 1,
      },
    ),
  ),
  SettingDef(
    'museum',
    'Museum',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      // A floor lamp in the Hall and the Gift Shop, a reading lamp in the Cafe
      // (TODO 328, night of 2026-12-10): their light when they have no
      // window (GEN-088). The Gallery and the Dino Room show their exhibits
      // and get no lamp.
      // The fallen pillar in the Hall and the Gallery (owner, 2026-12-11, by
      // multiple choice: "the fallen pillar in the Museum").
      AreaSpec('Hall', 'upladmr'),
      AreaSpec('Gallery', 'vuldear', must: 'uvd'),
      AreaSpec('Dino Room', 'odlp', must: 'o'),
      AreaSpec('Gift Shop', 'vbdlpjxm', must: 'd', grid: 0),
      AreaSpec('Cafe', 'ctpkygeq', must: 'tgky', grid: 0),
      AreaSpec('Garden', 'nuphwlfi', must: 'iphw', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('u', 'statue', sit: false),
      KindSpec('v', 'vase', sit: false),
      KindSpec('o', 'skeleton', sit: false),
      KindSpec('c', 'stool', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('k', 'till counter', sit: false, shape: Shape.two),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('b', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('a', 'long rug', sit: true, shape: Shape.three),
      KindSpec('d', 'display case', sit: false, shape: Shape.two),
      KindSpec('e', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('i', 'flower bush', sit: false),
      KindSpec('j', 'service desk', sit: false, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the shop counter for a shop that is not a bakery, and the Cafe's
      // counter in place of the kitchen corner counter.
      KindSpec('x', 'shop counter', sit: false, shape: Shape.two),
      KindSpec('y', 'corner cafe counter', sit: false, shape: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`).
      KindSpec('m', 'floor lamp', sit: false),
      KindSpec('q', 'reading lamp', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64): a stone column lying, three squares,
      // drawn to be sat on like the fallen tree (docs/Art.md 12.11).
      KindSpec('r', 'fallen pillar', sit: true, shape: Shape.three),
    ],
    // A museum round its hall (GEN-090; the audit, section 14): the gallery
    // and the dino room large, the shop and the cafe small.
    layout: House(
      spine: 'Hall',
      weights: <String, int>{
        'Gallery': 6,
        'Dino Room': 6,
        'Gift Shop': 3,
        'Cafe': 3,
      },
    ),
  ),
];
