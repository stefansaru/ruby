/// Christmas mode: its own places, its own cast and the things that get
/// lost (docs/features/Modes.md). Hand-written, like settings.dart.
///
/// Kept out of the `settings` list on purpose: the Detective packs are
/// drawn from that list, and adding to it would change all of them.
///
/// Twelve places since 2026-12-02 (owner: "the same number of places as
/// for detective", GEN-061): the four that were (Cabin, Workshop, Stable,
/// Village), the four winter places that waited for their drawings
/// (re-audited against the rulings of 2026-12-02, places spec 2.4), and
/// four Detective places in winter (Grandma's House, Snow Train, Winter
/// Park, School). The kinds not drawn in every way they lie yet (the
/// toboggan, the feed bin) wait in `awaited` and `awaits` (GEN-064); the
/// snow bank, tool bench, drying rack, ice sculpture and coal heap are
/// kinds since 2026-12-03.
library;

import 'cats.dart';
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
      KindSpec('p', 'fence', sit: false, shape: Shape.three),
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
      AreaSpec('Paint Room', 'ubjwo34', must: 'j', grid: 0),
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
      // Drawn lying on 2026-12-02 night (docs/Art.md 12.25), for the Paint
      // Room it was asked for.
      KindSpec('4', 'drying rack', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'stable',
    'Stable',
    <String>['Stalls', 'Paddock'],
    <AreaSpec>[
      AreaSpec(
        'Stalls',
        'hqtfaz',
        must: 'ht',
        grid: 0,
        namesGrid: true,
      ),
      AreaSpec('Hay Loft', 'hqasz', must: 'h'),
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
      AreaSpec('Frozen Pond', 'inrxy0', must: 'ixr', indoor: false),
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
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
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
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('0', 'snow bank', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('z', 'feed bin', sit: false, shape: Shape.two),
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
      AreaSpec('Ice Rink', 'jn892', indoor: false),
      AreaSpec('Snowy Lane', 'nlgpi047j', indoor: false),
      // The pool table left the Inn on 2026-12-02 to free a code for the
      // ice kinds (the places spec, 2.1: 36 codes a place at most).
      AreaSpec('Inn', 'afrthbv1u'),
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
      KindSpec('p', 'fence', sit: false, shape: Shape.three),
      KindSpec('h', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('i', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('v', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('w', 'long bench', sit: true, shape: Shape.three),
      KindSpec('z', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('0', 'log pile', sit: false, shape: Shape.three),
      KindSpec('1', 'piano', sit: false, shape: Shape.two),
      KindSpec('3', 'display case', sit: false, shape: Shape.two),
      KindSpec('4', 'wagon', sit: true, shape: Shape.two),
      KindSpec('6', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('e', 'postbox', sit: false),
      KindSpec('7', 'pine tree', sit: false),
      KindSpec('5', 'service counter', sit: false, shape: Shape.two),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('8', 'snow bank', sit: false, shape: Shape.two),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('9', 'ice sculpture', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('2', 'toboggan', sit: true, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'wintertown',
    'Winter Town',
    <String>['Old Town', 'New Town'],
    <AreaSpec>[
      AreaSpec('Christmas Market', 'slcbdkm', must: 's', indoor: false),
      AreaSpec('Town Hall', 'hfrpqkg'),
      AreaSpec('Clock Square', 'fblnukwx', must: 'u', indoor: false),
      AreaSpec('Toy Shop', 'taoygqp', must: 'y'),
      AreaSpec('Chocolate Shop', 'thevzy0', must: 'zy'),
      AreaSpec('Snowy Park', 'nibjkw1', indoor: false),
      AreaSpec('Carol Hall', 'hrfkp2', must: 'k'),
    ],
    <KindSpec>[
      KindSpec('s', 'stall', sit: false),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('c', 'crate', sit: false),
      KindSpec('b', 'bench', sit: true),
      KindSpec('d', 'wagon', sit: true, shape: Shape.two),
      KindSpec('k', 'long bench', sit: true, shape: Shape.three),
      KindSpec('m', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'chair', sit: true),
      KindSpec('f', 'fir tree', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('p', 'long rug', sit: true, shape: Shape.three),
      KindSpec('q', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('g', 'service counter', sit: false, shape: Shape.two),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('u', 'clock', sit: false),
      KindSpec('w', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('x', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('t', 'table', sit: false),
      KindSpec('a', 'sack', sit: false),
      KindSpec('o', 'stool', sit: true),
      KindSpec('y', 'display case', sit: false, shape: Shape.two),
      KindSpec('e', 'shelf', sit: false),
      KindSpec('v', 'stove', sit: false),
      KindSpec('z', 'counter', sit: false, shape: Shape.two),
      KindSpec('0', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('i', 'sledge', sit: true),
      KindSpec('j', 'pine tree', sit: false),
      KindSpec('1', 'fence', sit: false, shape: Shape.three),
      KindSpec('2', 'piano', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'wintercity',
    'Winter City',
    <String>['Uptown', 'Downtown'],
    <AreaSpec>[
      AreaSpec('Skating Rink', 'snkmj', indoor: false),
      AreaSpec('Bus Stop', 'blnpqt', must: 'p', indoor: false),
      AreaSpec('Department Store', 'facuwxh', must: 'wx'),
      AreaSpec('Avenue', 'elgyq', indoor: false),
      AreaSpec('Coffee House', 'diovz01', must: 'dz'),
      AreaSpec('Rooftop Garden', 'nbfgy0q', indoor: false),
      AreaSpec('Station Hall', 'r23qh4'),
    ],
    <KindSpec>[
      KindSpec('s', 'sledge', sit: true),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('b', 'bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('p', 'bus', sit: true, shape: Shape.three),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('t', 'fence', sit: false, shape: Shape.three),
      KindSpec('f', 'fir tree', sit: false),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('c', 'sack', sit: false),
      KindSpec('u', 'mannequin', sit: false),
      KindSpec('w', 'display case', sit: false, shape: Shape.two),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('h', 'service counter', sit: false, shape: Shape.two),
      KindSpec('e', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('g', 'pine tree', sit: false),
      KindSpec('y', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('d', 'table', sit: false),
      KindSpec('i', 'chair', sit: true),
      KindSpec('o', 'stool', sit: true),
      KindSpec('v', 'stove', sit: false),
      KindSpec('z', 'counter', sit: false, shape: Shape.two),
      KindSpec('0', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('1', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('r', 'crate', sit: false),
      KindSpec('2', 'suitcase', sit: false),
      KindSpec('3', 'trunk', sit: false),
      KindSpec('4', 'barrier', sit: false, shape: Shape.three),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('k', 'snow bank', sit: false, shape: Shape.two),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('m', 'ice sculpture', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('j', 'toboggan', sit: true, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'ski',
    'Ski Slope',
    <String>['Upper Slope', 'Lower Slope'],
    <AreaSpec>[
      AreaSpec('Slope', 'snjdhk', indoor: false),
      AreaSpec('Ski Lift', 'blnmhpq', must: 'm', indoor: false),
      AreaSpec('Chalet', 'afretuv'),
      AreaSpec('Rental Hut', 'copwx', must: 'p'),
      AreaSpec('Sun Terrace', 'ielqyp', indoor: false),
      AreaSpec('Pine Forest', 'gnjkzd', must: 'j', indoor: false),
      AreaSpec('Summit', 'nlb01qd', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('s', 'sledge', sit: true),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('j', 'pine tree', sit: false),
      KindSpec('d', 'fence', sit: false, shape: Shape.three),
      KindSpec('h', 'barrier', sit: false, shape: Shape.three),
      KindSpec('k', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('b', 'bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('m', 'ski lift', sit: false),
      KindSpec('p', 'ski rack', sit: false, shape: Shape.two),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('r', 'rug', sit: true),
      KindSpec('e', 'table', sit: false),
      KindSpec('t', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('u', 'long table', sit: false, shape: Shape.two),
      KindSpec('v', 'long rug', sit: true, shape: Shape.three),
      KindSpec('c', 'crate', sit: false),
      KindSpec('o', 'stool', sit: true),
      KindSpec('w', 'service counter', sit: false, shape: Shape.two),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('i', 'chair', sit: true),
      KindSpec('y', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('g', 'log', sit: true),
      KindSpec('z', 'log pile', sit: false, shape: Shape.three),
      KindSpec('0', 'rock', sit: false),
      KindSpec('1', 'big rock', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'frozenlake',
    'Frozen Lake',
    <String>['North Shore', 'South Shore'],
    <AreaSpec>[
      AreaSpec('Open Ice', 'isnhjpk', must: 'i', indoor: false),
      AreaSpec('Fishing Hut', 'tocaqrv'),
      AreaSpec('Jetty', 'blcqvw', indoor: false),
      AreaSpec('Shore', 'gndexrw', indoor: false),
      AreaSpec('Boat House', 'cyz01', must: 'z0'),
      AreaSpec('Island', 'gnd2x3r', indoor: false),
      AreaSpec('Warming Hut', 'mfua456', must: 'f'),
    ],
    <KindSpec>[
      KindSpec('i', 'ice hole', sit: false),
      KindSpec('s', 'sledge', sit: true),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('h', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('j', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('t', 'stool', sit: true),
      KindSpec('o', 'stove', sit: false),
      KindSpec('c', 'crate', sit: false),
      KindSpec('a', 'table', sit: false),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('r', 'log pile', sit: false, shape: Shape.three),
      KindSpec('v', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('b', 'bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('w', 'fence', sit: false, shape: Shape.three),
      KindSpec('g', 'log', sit: true),
      KindSpec('d', 'pine tree', sit: false),
      KindSpec('e', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('x', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('y', 'barrel', sit: false),
      KindSpec('z', 'boat', sit: true, shape: Shape.two),
      KindSpec('0', 'canoe', sit: true, shape: Shape.two),
      KindSpec('1', 'ladder', sit: false, shape: Shape.three),
      KindSpec('2', 'rock', sit: false),
      KindSpec('3', 'big rock', sit: false, shape: Shape.two),
      KindSpec('m', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('u', 'rug', sit: true),
      KindSpec('4', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('5', 'long rug', sit: true, shape: Shape.three),
      KindSpec('6', 'long table', sit: false, shape: Shape.two),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('p', 'snow bank', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('k', 'toboggan', sit: true, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'grandma',
    "Grandma's House",
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Kitchen', 'ctspln1k', must: 'nk', grid: 0),
      AreaSpec('Bedroom', 'cbrowu0', must: 'b', grid: 1),
      AreaSpec('Bathroom', 'rpwuz', must: 'z', grid: 1),
      AreaSpec('Living Room', 'erm2tlofdguy', must: 'fdg', grid: 0),
      AreaSpec('Hall', 'rpoiwuxq', grid: 1),
      AreaSpec('Snowy Garden', 'c348hij', indoor: false, grid: 0),
      AreaSpec('Garage', 'av5679', must: 'a', grid: 0),
    ],
    <KindSpec>[
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('n', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('1', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('k', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'rug', sit: true),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('u', 'long rug', sit: true, shape: Shape.three),
      KindSpec('0', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('z', 'bathtub', sit: false, shape: Shape.two),
      KindSpec('e', 'armchair', sit: true),
      KindSpec('m', 'fireplace', sit: false),
      KindSpec('2', 'fir tree', sit: false),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'sofa', sit: true, shape: Shape.two),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('y', 'piano', sit: false, shape: Shape.two),
      KindSpec('i', 'long bench', sit: true, shape: Shape.three),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('q', 'bookshelf', sit: false),
      KindSpec('3', 'pine tree', sit: false),
      KindSpec('4', 'snow pile', sit: false),
      KindSpec('8', 'sledge', sit: true),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('j', 'fence', sit: false, shape: Shape.three),
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      KindSpec('v', 'ladder', sit: false, shape: Shape.three),
      KindSpec('5', 'crate', sit: false),
      KindSpec('6', 'bin', sit: false),
      KindSpec('7', 'paint pot', sit: false),
      // Drawn lying on 2026-12-02 night (docs/Art.md 12.25).
      KindSpec('9', 'tool bench', sit: false, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'snowtrain',
    'Snow Train',
    <String>['Front Cars', 'Rear Cars'],
    <AreaSpec>[
      // No sofa, double bed, rug or long wooden bench in a train (owner,
      // 2026-12-03, problems 52 and 60); as in the Train (settings.dart):
      // the train's own objects, drawn the same day ([trainKinds]).
      AreaSpec('Engine', 'cpimq', must: 'i', grid: 0),
      AreaSpec('First Class', 'ctlshyz', must: 'cy'),
      AreaSpec('Second Class', 'cljyz', must: 'cjy'),
      AreaSpec('Dining Car', 'ctsugejr', must: 'tgr'),
      AreaSpec('Sleeper', 'xlwz', must: 'x'),
      AreaSpec('Luggage Car', 'klvdhz', must: 'klvz'),
    ],
    <KindSpec>[
      KindSpec('c', 'seat', sit: true),
      KindSpec('p', 'log pile', sit: false, shape: Shape.three),
      KindSpec('i', 'stove', sit: false),
      KindSpec('m', 'crate', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('l', 'suitcase', sit: false),
      KindSpec('s', 'fir tree', sit: false),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('u', 'counter', sit: false, shape: Shape.two),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('e', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('k', 'trunk', sit: false),
      KindSpec('v', 'sack', sit: false),
      KindSpec('d', 'ladder', sit: false, shape: Shape.three),
      KindSpec('h', 'clothes rack', sit: false, shape: Shape.two),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('q', 'coal heap', sit: false, shape: Shape.two),
      ...trainKinds,
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'winterpark',
    'Winter Park',
    <String>['North Park', 'South Park'],
    <AreaSpec>[
      AreaSpec('Snowy Lawn', 'nbdhla', indoor: false),
      AreaSpec('Playground', 'nwlasgh', must: 'wsg', indoor: false),
      AreaSpec('Frozen Pond', 'deiqfm', must: 'eiq', indoor: false),
      AreaSpec('Snowy Path', 'npbhla', indoor: false),
      AreaSpec('Sledge Hill', 'fdbavxhu', must: 'f', indoor: false),
      AreaSpec('Cafe', 'tckorj', must: 'tkor'),
    ],
    <KindSpec>[
      KindSpec('n', 'bench', sit: true),
      KindSpec('b', 'pine tree', sit: false),
      KindSpec('d', 'snow pile', sit: false),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('l', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'fence', sit: false, shape: Shape.three),
      KindSpec('w', 'swing', sit: true),
      KindSpec('s', 'slide', sit: true, shape: Shape.two),
      KindSpec('g', 'seesaw', sit: true, shape: Shape.two),
      KindSpec('e', 'ice hole', sit: false),
      KindSpec('i', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('q', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('f', 'sledge', sit: true),
      KindSpec('p', 'lantern', sit: false),
      KindSpec('v', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('x', 'log pile', sit: false, shape: Shape.three),
      KindSpec('t', 'table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('k', 'counter', sit: false, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('r', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('m', 'snow bank', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('u', 'toboggan', sit: true, shape: Shape.two),
    ],
    <String>[],
    christmas: true,
  ),
  SettingDef(
    'school_xmas',
    'School',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      AreaSpec('Classroom', 'dceobkjq', must: 'dkj', grid: 1),
      AreaSpec('Library', 'dctogjq', must: 'oq', grid: 1),
      AreaSpec('Gym', 'mbvps', must: 'mv', grid: 0),
      AreaSpec('Hall', 'cteobrapqw'),
      AreaSpec('Canteen', 'ctlbup', must: 'tlu', grid: 0),
      AreaSpec('Snowy Yard', 'nxyzihbf', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('d', 'desk', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('e', 'fir tree', sit: false),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('k', 'blackboard', sit: false, shape: Shape.two),
      KindSpec('j', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('q', 'bookshelf', sit: false),
      KindSpec('t', 'table', sit: false),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('m', 'mat', sit: true),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('p', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('s', 'ball basket', sit: false),
      KindSpec('r', 'long rug', sit: true, shape: Shape.three),
      KindSpec('a', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('w', 'piano', sit: false, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('u', 'counter', sit: false, shape: Shape.two),
      KindSpec('n', 'bench', sit: true),
      KindSpec('x', 'pine tree', sit: false),
      KindSpec('y', 'snow pile', sit: false),
      KindSpec('z', 'sledge', sit: true),
      KindSpec('i', 'bin', sit: false),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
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
  // The places that joined on 2026-12-02 (GEN-061).
  'Christmas Market': 'cobble',
  'Town Hall': 'wood',
  'Clock Square': 'stone',
  'Toy Shop': 'wood',
  'Chocolate Shop': 'tile',
  'Snowy Park': 'snow',
  'Skating Rink': 'ice',
  'Department Store': 'festive_carpet',
  'Avenue': 'cobble',
  'Coffee House': 'wood',
  'Rooftop Garden': 'snow',
  'Station Hall': 'stone',
  'Slope': 'snow',
  'Ski Lift': 'snowy_path',
  'Chalet': 'wood',
  'Rental Hut': 'concrete',
  'Sun Terrace': 'deck',
  'Summit': 'snow',
  'Open Ice': 'ice',
  'Fishing Hut': 'wood',
  'Jetty': 'deck',
  'Shore': 'snow',
  'Boat House': 'concrete',
  'Island': 'snowy_forest',
  'Warming Hut': 'festive_carpet',
  'Carol Hall': 'stone',
  'Bus Stop': 'snowy_path',
  'Pine Forest': 'snowy_forest',
  'Snowy Garden': 'snow',
  'Snowy Lawn': 'snow',
  'Snowy Path': 'snowy_path',
  'Sledge Hill': 'snow',
};

/// The setting called [id], from the everyday places or the Christmas
/// ones; null when there is none.
SettingDef? findSetting(String id) {
  for (final s in allSettings) {
    if (s.id == id) return s;
  }
  return null;
}

/// Every place there is, each once: the Detective ones, the cats' own
/// (cats.dart; the five Detective places the cats share are already in
/// [settings]), the Christmas ones, and the ones that wait for their
/// drawings (more_settings.dart).
const List<SettingDef> allSettings = <SettingDef>[
  ...settings,
  ...catPlaces,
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
    catFloorOfArea[area] ??
    moreFloorOfArea[area];

/// Whether a door may stand between areas [a] and [b] (GEN-044): a door
/// belongs to a building, so one side at least is indoors, and it never
/// opens onto water. (Owner, 2026-11-29: a door between the rocks and the
/// sea makes no sense.)
bool doorFits(AreaSpec a, AreaSpec b) =>
    (a.indoor || b.indoor) &&
    floorOf(a.name) != 'water' &&
    floorOf(b.name) != 'water';
