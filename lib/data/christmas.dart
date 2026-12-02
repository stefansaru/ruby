/// Christmas mode: its own places, its own cast and the things that get
/// lost (docs/features/Modes.md). Hand-written, like settings.dart.
///
/// Kept out of the `settings` list on purpose: the tier packs are drawn
/// from that list, and adding to it would change all of them.
library;

import 'floors.dart';
import 'more_settings.dart';
import 'settings.dart';

/// One of the fixed cast. Their letter on the grid is [id], the first
/// letter of the name; no two share one.
class CastMember {
  const CastMember(
    this.id,
    this.name,
    this.what, {
    required this.male,
    this.wears = const <String>{},
  });
  final String id;
  final String name;

  /// The looks drawn into this one's head (`assets/art/christmas_heads/`):
  /// they would have them in every case, at every level, so that what a
  /// picture shows is always what the case says they wear.
  ///
  /// EMPTY FOR EVERYONE since late on 2026-12-01: the cast was drawn again
  /// bare (sheet `heads_christmas_2`), all twelve heads without a hat,
  /// glasses or a scarf, so a hat is given case by case like the other
  /// looks. Until then Santa, Tinsel, Juniper, Frosty and Noel had the hat
  /// of their first head here. The field, its use in the draw and the
  /// check in `checkShipped` stay for a head that is drawn with a look
  /// again; today they have nothing to enforce.
  final Set<String> wears;

  /// What they are, for the art ("snowman") - never shown in a clue.
  final String what;

  /// "He" or "she", and since the evening of 2026-12-01 whether a
  /// statement counts them among the men or the women (GEN-042).
  final bool male;
}

/// Twelve since the evening of 2026-12-01 (owner: "we can include reindeer
/// so that the same cast count is in Christmas as elsewhere"), eight
/// before. The four reindeer are the last, so the lessons, which take the
/// cast from the first, are told with the same characters as before.
const List<CastMember> christmasCast = <CastMember>[
  CastMember('S', 'Santa', 'santa', male: true),
  CastMember('M', 'Mrs Claus', 'mrs claus', male: false),
  CastMember('T', 'Tinsel', 'he-elf', male: true),
  CastMember('J', 'Juniper', 'she-elf', male: false),
  CastMember('F', 'Frosty', 'snowman', male: true),
  CastMember('G', 'Ginger', 'gingerbread man', male: true),
  CastMember('P', 'Pebble', 'penguin', male: false),
  CastMember('N', 'Noel', 'nutcracker', male: true),
  CastMember('D', 'Dasher', 'reindeer', male: true),
  CastMember('C', 'Comet', 'reindeer', male: true),
  CastMember('B', 'Blitzen', 'reindeer', male: true),
  CastMember('V', 'Vixen', 'reindeer', male: false),
];

const List<SettingDef> christmasSettings = <SettingDef>[
  SettingDef(
    'cabin',
    'Cabin',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Parlour', 'afrxuiq3z'),
      AreaSpec('Bedroom', 'brcyz4h', must: 'b', grid: 1),
      AreaSpec('Kitchen', 'ctsodw5j', must: 'owj', grid: 0),
      AreaSpec('Hall', 'rxhz2v8'),
      AreaSpec('Pantry', 'sw1yek', must: 'sek', grid: 0),
      AreaSpec('Porch', 'cnlv50', indoor: false, grid: 0),
      AreaSpec('Snowy Yard', 'nlgp0m67', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('a', 'armchair', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'rug', sit: true),
      KindSpec('c', 'chair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('o', 'stove', sit: false),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('u', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('p', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('i', 'sofa', sit: true, shape: Shape.two),
      KindSpec('m', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('q', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('v', 'long bench', sit: true, shape: Shape.three),
      KindSpec('w', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('y', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('z', 'long rug', sit: true, shape: Shape.three),
      KindSpec('0', 'log pile', sit: false, shape: Shape.three),
      KindSpec('1', 'ladder', sit: false, shape: Shape.three),
      KindSpec('2', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('3', 'piano', sit: false, shape: Shape.two),
      KindSpec('4', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('5', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('e', 'crate', sit: false),
      KindSpec('k', 'barrel', sit: false),
      KindSpec('6', 'pine tree', sit: false),
      KindSpec('7', 'sledge', sit: true),
      KindSpec('j', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('8', 'bookshelf', sit: false),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'workshop',
    'Workshop',
    <String>['Toy Floor', 'Packing Floor'],
    <AreaSpec>[
      AreaSpec('Toy Bench', 'wukbo3', must: 'w', grid: 0),
      AreaSpec('Paint Room', 'ubjwo3', must: 'j', grid: 0),
      AreaSpec('Wrapping Room', 'tukrpbo', must: 'k', grid: 1),
      AreaSpec('Store Room', 'skqyhm'),
      AreaSpec('Mail Room', 'dcb2ko1', must: '2', grid: 1),
      AreaSpec('Break Room', 'acrxflbeiz'),
      AreaSpec('Loading Bay', 'gqn0yvk', must: 'g0q', indoor: false, grid: 1),
    ],
    <KindSpec>[
      KindSpec('w', 'workbench', sit: false),
      KindSpec('u', 'stool', sit: true),
      KindSpec('k', 'sack', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('q', 'crate', sit: false),
      KindSpec('d', 'desk', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('e', 'sofa', sit: true, shape: Shape.two),
      KindSpec('h', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('i', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('m', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('p', 'long rug', sit: true, shape: Shape.three),
      KindSpec('v', 'log pile', sit: false, shape: Shape.three),
      KindSpec('y', 'ladder', sit: false, shape: Shape.three),
      KindSpec('z', 'pool table', sit: false, shape: Shape.two),
      KindSpec('0', 'wagon', sit: true, shape: Shape.two),
      KindSpec('o', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('j', 'paint pot', sit: false),
      KindSpec('2', 'postbox', sit: false),
      KindSpec('1', 'service counter', sit: false, shape: Shape.two),
      KindSpec('3', 'work table', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'stable',
    'Stable',
    <String>['Stalls', 'Paddock'],
    <AreaSpec>[
      AreaSpec('Stalls', 'hqtfa', must: 'ht', grid: 0, namesGrid: true),
      AreaSpec('Hay Loft', 'hqas', must: 'h'),
      AreaSpec('Tack Room', 'uqbcvw'),
      AreaSpec('Sleigh Shed', 'gqapjku', must: 'g'),
      AreaSpec(
        'Paddock',
        'nlftdpjeh',
        must: 'ft',
        indoor: false,
        grid: 1,
        namesGrid: true,
      ),
      AreaSpec('Frozen Pond', 'inrxy', must: 'ixr', indoor: false),
      AreaSpec('Pine Wood', 'onfmpge', must: 'e', indoor: false),
    ],
    <KindSpec>[
      KindSpec('h', 'hay bale', sit: true),
      KindSpec('q', 'crate', sit: false),
      KindSpec('k', 'sack', sit: false),
      KindSpec('u', 'stool', sit: true),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('i', 'ice hole', sit: false),
      KindSpec('o', 'log', sit: true),
      KindSpec('f', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('d', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('p', 'log pile', sit: false, shape: Shape.three),
      KindSpec('a', 'ladder', sit: false, shape: Shape.three),
      KindSpec('c', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('t', 'trough', sit: false, shape: Shape.two),
      KindSpec('j', 'wagon', sit: true, shape: Shape.two),
      KindSpec('r', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('m', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('v', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('x', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('e', 'pine tree', sit: false),
      KindSpec('y', 'sledge', sit: true),
      KindSpec('s', 'haystack', sit: true, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'village',
    'Village',
    <String>['Upper Village', 'Lower Village'],
    <AreaSpec>[
      AreaSpec('Market', 'ymlq4hw', must: 'y', indoor: false),
      AreaSpec('Square', 'xjlmw6ig', indoor: false),
      AreaSpec('Bakery', 'tcsouzh36', must: 'ouz3'),
      AreaSpec('Post Office', 'dckwe65', must: 'e'),
      AreaSpec('Ice Rink', 'jn', indoor: false),
      AreaSpec('Snowy Lane', 'nlgpi047j', indoor: false),
      AreaSpec('Inn', 'afrthbv12u'),
    ],
    <KindSpec>[
      KindSpec('y', 'stall', sit: false),
      KindSpec('m', 'bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('q', 'crate', sit: false),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('j', 'sledge', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('o', 'stove', sit: false),
      KindSpec('d', 'desk', sit: false),
      KindSpec('k', 'sack', sit: false),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('u', 'counter', sit: false, shape: Shape.two),
      KindSpec('p', 'fence', sit: false, shape: Shape.three, also: Shape.ell),
      KindSpec('h', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('i', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('v', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('w', 'long bench', sit: true, shape: Shape.three),
      KindSpec('z', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('0', 'log pile', sit: false, shape: Shape.three),
      KindSpec('1', 'piano', sit: false, shape: Shape.two),
      KindSpec('2', 'pool table', sit: false, shape: Shape.two),
      KindSpec('3', 'display case', sit: false, shape: Shape.two),
      KindSpec('4', 'wagon', sit: true, shape: Shape.two),
      KindSpec('6', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('e', 'postbox', sit: false),
      KindSpec('7', 'pine tree', sit: false),
      KindSpec('5', 'service counter', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
];

/// The floor of each Christmas area that settings.dart does not already
/// have (Bedroom, Kitchen, Hall and Square take theirs from floors.dart).
const Map<String, String> christmasFloorOfArea = <String, String>{
  'Parlour': 'festive_carpet',
  'Pantry': 'tile',
  'Porch': 'deck',
  'Snowy Yard': 'snow',
  'Toy Bench': 'wood',
  'Paint Room': 'tile',
  'Wrapping Room': 'festive_carpet',
  'Store Room': 'concrete',
  'Mail Room': 'wood',
  'Break Room': 'festive_carpet',
  'Loading Bay': 'snow',
  'Stalls': 'straw',
  'Hay Loft': 'straw',
  'Tack Room': 'wood',
  'Sleigh Shed': 'concrete',
  'Paddock': 'snow',
  'Frozen Pond': 'ice',
  'Pine Wood': 'snowy_forest',
  'Market': 'cobble',
  'Bakery': 'tile',
  'Post Office': 'wood',
  'Ice Rink': 'ice',
  'Snowy Lane': 'snow',
  'Inn': 'wood',
};

/// The setting called [id], from the everyday places or the Christmas
/// ones; null when there is none.
SettingDef? findSetting(String id) {
  for (final s in allSettings) {
    if (s.id == id) return s;
  }
  return null;
}

/// Every place there is: the everyday ones, the Christmas ones, and the
/// ones that wait for their drawings (more_settings.dart).
const List<SettingDef> allSettings = <SettingDef>[
  ...settings,
  ...christmasSettings,
  ...moreSettings,
];

/// The shapes the object called [name] can have, wherever it stands: one
/// for most, two for a fence or a hedge (GEN-046). Empty for a name no
/// place has.
List<Shape> objectShapes(String name) {
  for (final s in allSettings) {
    for (final k in s.kinds) {
      if (k.name == name) return k.shapes;
    }
  }
  return const <Shape>[];
}

/// Whether the first shape of the object called [name] is round a corner:
/// what its first drawing (`wide/<name>.png`) shows. A fence's and a
/// hedge's first shape is straight, so their corner form has drawings of
/// its own or none (docs/Art.md).
bool cornerFirst(String name) => objectShapes(name).firstOrNull == Shape.ell;

/// How many squares the object called [name] covers, wherever it stands:
/// every number it can be, smallest first. `[1]` for most, `[3]` for a
/// fence (straight or round a corner), `[2, 3]` for a hedge.
List<int> objectSquareCounts(String name) {
  final counts = <int>{for (final Shape s in objectShapes(name)) s.squares};
  return counts.isEmpty ? const <int>[1] : (counts.toList()..sort());
}

/// How many squares the object called [name] covers at most, wherever it
/// stands. For a name with two sizes (a hedge is two or three squares)
/// see [objectSquareCounts].
int objectSquares(String name) => objectSquareCounts(name).last;

/// The floor an area is drawn with, whichever list its place is in; in
/// the place [setting] (its id) when that place draws it otherwise
/// ([placeFloorOfArea]: the Camp's Field is grass, the Farm's soil).
String? floorOf(String area, [String? setting]) =>
    placeFloorOfArea[setting]?[area] ??
    floorOfArea[area] ??
    christmasFloorOfArea[area] ??
    moreFloorOfArea[area];

/// Whether a door may stand between areas [a] and [b] (GEN-044): a door
/// belongs to a building, so one side at least is indoors, and it never
/// opens onto water. (Owner, 2026-11-29: a door between the rocks and the
/// sea makes no sense.)
bool doorFits(AreaSpec a, AreaSpec b) =>
    (a.indoor || b.indoor) &&
    floorOf(a.name) != 'water' &&
    floorOf(b.name) != 'water';
