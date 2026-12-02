/// The settings a case can take place in: plain place names, plain area
/// names, and a small set of objects split into ones a person can be on
/// and ones that block a square. Hand-written; see docs/Settings.md.
///
/// The generator builds scenes from this list and the art list in
/// docs/Art.md is derived from it, so a new object here is a new sprite.
library;

class AreaSpec {
  const AreaSpec(this.name, this.kinds, {this.must = '', this.indoor = true});
  final String name;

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
  /// has one meaning ([sit]) and the same shapes in every place.
  final Shape? also;

  /// Every shape an object of this name can have, [shape] first.
  List<Shape> get shapes => <Shape>[shape, ?also];

  /// Covers more than one square.
  bool get wide => shape != Shape.one;

  /// A landmark stands at most once in an area (GEN-045).
  bool get once => landmarks.contains(name);

  /// One end of it is fixed to the edge of its area ([mountedKinds],
  /// GEN-050).
  bool get mounted => mountedKinds.contains(name);
}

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

/// Rooms that stand at the water's edge and must share a wall with water
/// (GEN-051; owner, 2026-12-02: "A pier must touch water"). Every name of
/// the kind the owner listed, in any place, the waiting ones included:
/// Dock and Quay are in no place yet. The Workshop's Loading Bay is a yard
/// for sleighs and wagons, not a dock on water (its American name, "Loading
/// Dock", is only a word), so it is not one of them.
const Set<String> pierRooms = <String>{
  'Pier', 'Jetty', 'Boat House', 'Dock', 'Quay', //
};

/// The rooms that are water, for [pierRooms] (GEN-051): every room drawn
/// with the water floor, and the two of frozen water a jetty can reach over
/// the ice. The Ice Rink and the Skating Rink are ice but not water.
const Set<String> waterRooms = <String>{
  'Sea', 'Lake', 'Pond', 'Pool', 'River', 'Canal', 'Spring', //
  'Frozen Pond', 'Open Ice', //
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
};

class SettingDef {
  const SettingDef(
    this.id,
    this.name,
    this.gridNames,
    this.areas,
    this.kinds,
    this.titles, {
    this.christmas = false,
  });
  final String id;
  final String name;

  /// The names of the two grids when a case is split in two.
  final List<String> gridNames;
  final List<AreaSpec> areas;
  final List<KindSpec> kinds;

  /// Things that belong to this place, for case titles ("The Last
  /// Ticket"). No word appears in two settings (GEN-033).
  final List<String> titles;

  /// A place of Christmas mode, and of no other mode (owner, 2026-11-27:
  /// one flag instead of a season per place). Its cases are named after
  /// what is lost, so it has no [titles].
  final bool christmas;
}

const List<SettingDef> settings = <SettingDef>[
  SettingDef(
    'home',
    'Home',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Kitchen', 'ctspln1k', must: 'nk'),
      AreaSpec('Bedroom', 'brcowu0', must: 'b'),
      AreaSpec('Bathroom', 'rpzuw', must: 'z'),
      AreaSpec('Living Room', 'crtplofdgyu', must: 'dfg'),
      AreaSpec('Hall', 'rpouwxiq'),
      AreaSpec('Garden', 'epcth2mji34', must: 'e43ph2', indoor: false),
      AreaSpec('Garage', 'av567', must: 'a'),
    ],
    <KindSpec>[
      KindSpec('c', 'chair', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'rug', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('n', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'sofa', sit: true, shape: Shape.two),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('i', 'long bench', sit: true, shape: Shape.three),
      KindSpec('j', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('u', 'long rug', sit: true, shape: Shape.three),
      KindSpec('m', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('v', 'ladder', sit: false, shape: Shape.three),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('y', 'piano', sit: false, shape: Shape.two),
      KindSpec('z', 'bathtub', sit: false, shape: Shape.two),
      KindSpec('0', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('1', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('2', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('3', 'rose bush', sit: false),
      KindSpec('4', 'apple tree', sit: false),
      KindSpec('5', 'crate', sit: false),
      KindSpec('6', 'bin', sit: false),
      KindSpec('7', 'paint pot', sit: false),
      KindSpec('k', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('q', 'bookshelf', sit: false),
    ],
    <String>[
      'Teacup',
      'Key',
      'Slipper',
      'Doorbell',
      'Curtain',
      'Saucepan',
      'Cushion',
      'Doormat',
      'Armchair',
      'Teapot',
      'Photograph',
      'Blanket',
    ],
  ),
  SettingDef(
    'beach',
    'Beach',
    <String>['North Beach', 'South Beach'],
    <AreaSpec>[
      AreaSpec('Sand', 'wdupisvj', indoor: false),
      AreaSpec('Sea', 'bkeamsqjx', indoor: false),
      AreaSpec('Pier', 'ctlhf', indoor: false),
      AreaSpec('Cafe', 'ctnroh', must: 'tonr'),
      AreaSpec('Dunes', 'wpkfiy', must: 'y', indoor: false),
      AreaSpec('Rocks', 'kwix', must: 'kx', indoor: false),
    ],
    <KindSpec>[
      KindSpec('w', 'towel', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('d', 'sunbed', sit: true),
      KindSpec('u', 'umbrella', sit: false),
      KindSpec('p', 'palm', sit: false),
      KindSpec('k', 'rock', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('n', 'counter', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'canoe', sit: true, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('i', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('e', 'raft', sit: true, shape: Shape.two),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('s', 'surfboard', sit: false, shape: Shape.two),
      KindSpec('m', 'air mattress', sit: true, shape: Shape.two),
      KindSpec('h', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('j', 'beach ball', sit: false),
      KindSpec('q', 'swim ring', sit: true),
      KindSpec('x', 'big rock', sit: false, shape: Shape.two),
      KindSpec('y', 'dune', sit: false),
    ],
    <String>[
      'Sandcastle',
      'Seashell',
      'Sunhat',
      'Lighthouse',
      'Tide',
      'Deckchair',
      'Lifebelt',
      'Flip-Flop',
      'Bucket',
      'Crab',
      'Postcard',
      'Parasol',
    ],
  ),
  SettingDef(
    'forest',
    'Forest',
    <String>['East Woods', 'West Woods'],
    <AreaSpec>[
      AreaSpec('Clearing', 'lkufgpn', indoor: false),
      AreaSpec('Pines', 'lkgnfe', must: 'e', indoor: false),
      AreaSpec('Lake', 'bkaijsq', indoor: false),
      AreaSpec('Cabin', 'ctrdomw'),
      AreaSpec('Path', 'lkufnjg', indoor: false),
      AreaSpec('Cave', 'klgvx', must: 'kv'),
    ],
    <KindSpec>[
      KindSpec('u', 'bush', sit: false),
      KindSpec('k', 'rock', sit: false),
      KindSpec('l', 'log', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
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
    ],
    <String>[
      'Acorn',
      'Mushroom',
      'Owl',
      'Trail',
      'Fern',
      'Pinecone',
      'Moss',
      'Birdhouse',
      'Hollow',
      'Footprint',
      'Axe',
      'Birdsong',
    ],
  ),
  SettingDef(
    'city',
    'City',
    <String>['Old Town', 'New Town'],
    <AreaSpec>[
      AreaSpec('Street', 'amilufh', must: 'aum', indoor: false),
      AreaSpec('Shop', 'stbdyl', must: 'syd'),
      AreaSpec('Cafe', 'tckroj', must: 'tokr'),
      AreaSpec('Square', 'nmeihlwju', indoor: false),
      AreaSpec('Bank', 'tclg'),
      AreaSpec('Park', 'neimhlwpf', must: 'ehw', indoor: false),
    ],
    <KindSpec>[
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      KindSpec('n', 'bench', sit: true),
      KindSpec('m', 'lamp', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('i', 'bin', sit: false),
      KindSpec('k', 'counter', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('d', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('y', 'display case', sit: false, shape: Shape.two),
      KindSpec('u', 'bus', sit: true, shape: Shape.three),
      KindSpec('g', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
    ],
    <String>[
      'Taxi',
      'Newspaper',
      'Tram',
      'Alley',
      'Rooftop',
      'Briefcase',
      'Pigeon',
      'Signpost',
      'Receipt',
      'Umbrella',
      'Pavement',
      'Clocktower',
    ],
  ),
  SettingDef(
    'farm',
    'Farm',
    <String>['Farmyard', 'Fields'],
    <AreaSpec>[
      AreaSpec('Barn', 'haogrun', must: 'hogu'),
      AreaSpec('Field', 'haofnu', indoor: false),
      AreaSpec('Yard', 'aghfuin', indoor: false),
      AreaSpec('House', 'ctblwqs'),
      AreaSpec('Pond', 'kdjmve', indoor: false),
      AreaSpec('Orchard', 'hfrnpxy', must: 'x', indoor: false),
    ],
    <KindSpec>[
      KindSpec('h', 'hay bale', sit: true),
      KindSpec('a', 'tractor', sit: true, shape: Shape.two),
      KindSpec('o', 'cow', sit: false),
      KindSpec('g', 'pig', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('k', 'rock', sit: false),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('d', 'boat', sit: true, shape: Shape.two),
      KindSpec('s', 'sofa', sit: true, shape: Shape.two),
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
    ],
    <String>[
      'Scarecrow',
      'Pitchfork',
      'Rooster',
      'Haystack',
      'Milk Pail',
      'Horseshoe',
      'Wheelbarrow',
      'Fence',
      'Egg Basket',
      'Weathervane',
      'Gate',
      'Harvest',
    ],
  ),
  SettingDef(
    'school',
    'School',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      AreaSpec('Classroom', 'dcojkbq', must: 'djk'),
      AreaSpec('Library', 'tcdojgq', must: 'oq'),
      AreaSpec('Gym', 'mbpv', must: 'mv'),
      AreaSpec('Hall', 'ctbarpoq'),
      AreaSpec('Canteen', 'tclupb', must: 'tlu'),
      AreaSpec('Yard', 'neihbfwv', indoor: false),
    ],
    <KindSpec>[
      KindSpec('d', 'desk', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('m', 'mat', sit: true),
      KindSpec('n', 'bench', sit: true),
      KindSpec('e', 'tree', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('i', 'bin', sit: false),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('u', 'counter', sit: false, shape: Shape.two),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('r', 'long rug', sit: true, shape: Shape.three),
      KindSpec('a', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('k', 'blackboard', sit: false, shape: Shape.two),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('j', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('p', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('q', 'bookshelf', sit: false),
    ],
    <String>[
      'Blackboard',
      'Satchel',
      'Ruler',
      'Homework',
      'Bell',
      'Notebook',
      'Chalk',
      'Report Card',
      'Lunchbox',
      'Pencil',
      'Register',
      'Eraser',
    ],
  ),
  SettingDef(
    'train',
    'Train',
    <String>['Front Cars', 'Rear Cars'],
    <AreaSpec>[
      AreaSpec('Engine', 'cpnim', must: 'i'),
      AreaSpec('First Class', 'ctrlofa', must: 'cfo'),
      AreaSpec('Second Class', 'clnja', must: 'cnj'),
      AreaSpec('Dining Car', 'ctrugej', must: 'tg'),
      AreaSpec('Sleeper', 'brlwa', must: 'b'),
      AreaSpec('Luggage Car', 'klhdn', must: 'kl'),
    ],
    <KindSpec>[
      KindSpec('c', 'seat', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('t', 'table', sit: false),
      KindSpec('k', 'trunk', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('l', 'suitcase', sit: false),
      KindSpec('n', 'long bench', sit: true, shape: Shape.three),
      KindSpec('o', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('u', 'counter', sit: false, shape: Shape.two),
      KindSpec('f', 'sofa', sit: true, shape: Shape.two),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('e', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('a', 'long rug', sit: true, shape: Shape.three),
      KindSpec('p', 'log pile', sit: false, shape: Shape.three),
      KindSpec('d', 'ladder', sit: false, shape: Shape.three),
      KindSpec('h', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('i', 'stove', sit: false),
      KindSpec('m', 'crate', sit: false),
    ],
    <String>[
      'Ticket',
      'Luggage',
      'Whistle',
      'Timetable',
      'Platform',
      'Lantern',
      'Carriage',
      'Compartment',
      'Signal',
      'Tunnel',
      'Berth',
      'Luggage Rack',
    ],
  ),
  SettingDef(
    'ship',
    'Ship',
    <String>['Upper Deck', 'Lower Deck'],
    <AreaSpec>[
      AreaSpec('Deck', 'calknh', indoor: false),
      AreaSpec('Bridge', 'ctsnh'),
      AreaSpec('Cabin', 'brctwsd', must: 'b'),
      AreaSpec('Galley', 'tlceghi', must: 'ei'),
      AreaSpec('Hold', 'klf', must: 'kl'),
      AreaSpec('Bow', 'clnha', indoor: false),
    ],
    <KindSpec>[
      KindSpec('c', 'chair', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('k', 'crate', sit: false),
      KindSpec('l', 'barrel', sit: false),
      KindSpec('a', 'lifeboat', sit: true, shape: Shape.two),
      KindSpec('t', 'table', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('n', 'long bench', sit: true, shape: Shape.three),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('e', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('d', 'long rug', sit: true, shape: Shape.three),
      KindSpec('f', 'ladder', sit: false, shape: Shape.three),
      KindSpec('s', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('h', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('i', 'kitchen worktop', sit: false, shape: Shape.two),
    ],
    <String>[
      'Anchor',
      'Porthole',
      'Compass',
      'Logbook',
      'Lifebuoy',
      'Rope',
      'Gangway',
      'Chart',
      'Hammock',
      'Spyglass',
      'Sail',
      'Cargo',
    ],
  ),
  SettingDef(
    'camp',
    'Camp',
    <String>['Lakeside', 'Hillside'],
    <AreaSpec>[
      AreaSpec('Fire Ring', 'flkcumip', must: 'f', indoor: false),
      AreaSpec('Tents', 'ncpim', must: 'n', indoor: false),
      AreaSpec('Lake', 'bkahjswx', indoor: false),
      AreaSpec('Woods', 'elkmidy', must: 'ey', indoor: false),
      AreaSpec('Field', 'ctopvd', indoor: false),
      AreaSpec('Kitchen', 'tcogqr', must: 'gr'),
    ],
    <KindSpec>[
      KindSpec('n', 'tent', sit: true),
      KindSpec('l', 'log', sit: true),
      KindSpec('b', 'canoe', sit: true, shape: Shape.two),
      KindSpec('e', 'tree', sit: false),
      KindSpec('f', 'campfire', sit: false),
      KindSpec('k', 'rock', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('u', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'boat', sit: true, shape: Shape.two),
      KindSpec('d', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('g', 'corner counter', sit: false, shape: Shape.ell),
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
    ],
    <String>[
      'Marshmallow',
      'Sleeping Bag',
      'Torch',
      'Rucksack',
      'Tent Peg',
      'Kettle',
      'Flask',
      'Songbook',
      'Paddle',
      'Guy Rope',
      'Firewood',
      'Billycan',
    ],
  ),
  SettingDef(
    'hotel',
    'Hotel',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      AreaSpec('Lobby', 'odpcflja'),
      AreaSpec('Suite', 'bcdwqa', must: 'b'),
      AreaSpec('Attic', 'bcdwoa', must: 'b'),
      AreaSpec('Bar', 'ctokljmr', must: 'kr'),
      AreaSpec('Pool', 'svuz', must: 'svu', indoor: false),
      AreaSpec('Kitchen', 'tcrnx0', must: 'r0'),
      AreaSpec('Garden', 'epchygi1', must: 'e1phy', indoor: false),
    ],
    <KindSpec>[
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('c', 'chair', sit: true),
      KindSpec('o', 'sofa', sit: true, shape: Shape.two),
      KindSpec('t', 'table', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('d', 'desk', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('k', 'counter', sit: false, shape: Shape.two),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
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
      KindSpec('1', 'rose bush', sit: false),
      KindSpec('0', 'kitchen worktop', sit: false, shape: Shape.two),
    ],
    <String>[
      'Room Key',
      'Luggage Cart',
      'Suite',
      'Guestbook',
      'Trolley',
      'Towel',
      'Minibar',
      'Revolving Door',
      'Elevator',
      'Wake-Up Call',
      'Pillow',
      'Reservation',
    ],
  ),
  SettingDef(
    'park',
    'Park',
    <String>['North Park', 'South Park'],
    <AreaSpec>[
      AreaSpec('Lawn', 'enuhlpma', indoor: false),
      AreaSpec('Playground', 'wnsgla', must: 'wsg', indoor: false),
      AreaSpec('Pond', 'bdiqvx', indoor: false),
      AreaSpec('Path', 'nuhlami', indoor: false),
      AreaSpec('Rose Garden', 'fnhmljy', must: 'y', indoor: false),
      AreaSpec('Cafe', 'tckroj', must: 'tokr'),
    ],
    <KindSpec>[
      KindSpec('n', 'bench', sit: true),
      KindSpec('e', 'tree', sit: false),
      KindSpec('u', 'bush', sit: false),
      KindSpec('f', 'fountain', sit: false),
      KindSpec('w', 'swing', sit: true),
      KindSpec('b', 'boat', sit: true, shape: Shape.two),
      KindSpec('t', 'table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('k', 'counter', sit: false, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('a', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('d', 'raft', sit: true, shape: Shape.two),
      KindSpec('i', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('s', 'slide', sit: true, shape: Shape.two),
      KindSpec('g', 'seesaw', sit: true, shape: Shape.two),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('m', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('q', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('v', 'duck', sit: false),
      KindSpec('x', 'rock', sit: false),
      KindSpec('y', 'rose bush', sit: false),
    ],
    <String>[
      'Picnic',
      'Kite',
      'Duck',
      'Bandstand',
      'Ice Cream',
      'Squirrel',
      'Frisbee',
      'Watering Can',
      'Birdbath',
      'Sundial',
      'Carousel',
      'Balloon',
    ],
  ),
  SettingDef(
    'museum',
    'Museum',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      AreaSpec('Hall', 'uplead'),
      AreaSpec('Gallery', 'vuldea', must: 'uvd'),
      AreaSpec('Dino Room', 'odlep', must: 'o'),
      AreaSpec('Gift Shop', 'vbdlp', must: 'd'),
      AreaSpec('Cafe', 'ctpkrge', must: 'tgkr'),
      AreaSpec('Garden', 'nuphwlfi', must: 'iphw', indoor: false),
    ],
    <KindSpec>[
      KindSpec('n', 'bench', sit: true),
      KindSpec('u', 'statue', sit: false),
      KindSpec('v', 'vase', sit: false),
      KindSpec('o', 'skeleton', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('k', 'counter', sit: false, shape: Shape.two),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('b', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('a', 'long rug', sit: true, shape: Shape.three),
      KindSpec('d', 'display case', sit: false, shape: Shape.two),
      KindSpec('e', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('w', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('i', 'rose bush', sit: false),
    ],
    <String>[
      'Painting',
      'Fossil',
      'Mummy',
      'Catalogue',
      'Exhibit',
      'Audio Guide',
      'Portrait',
      'Relic',
      'Display Case',
      'Ticket Stub',
      'Mask',
      'Sculpture',
    ],
  ),
];
