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
/// Park, School). The toboggan and the feed bin, drawn lying on
/// 2026-12-03 (input/new17), are in play like the snow bank, tool bench,
/// drying rack, ice sculpture and coal heap, kinds since that day
/// (GEN-064).
library;

import 'cats.dart';
import 'floors.dart';
import 'more_settings.dart';
import 'settings.dart';

/// Where one of the cast may stand (GEN-071; owner, 2026-12-05).
enum Stays {
  /// Anywhere a piece can be.
  anywhere,

  /// Outdoors, and indoors only in a room for animals ([AreaSpec.animals]):
  /// the reindeer ("Animal places only").
  animalPlaces,

  /// Outdoors only: Frosty the snowman ("Never indoors").
  outdoors,
}

/// The only things one can be on that a reindeer may stand on (GEN-071 as
/// amended on the night of 2026-12-05; owner, problem 106, a reindeer "on
/// the chair" in a Garden: "nici pe scaun nu are sens" (it makes no sense
/// on a chair either), ruled "Ground-like things only": rugs, hay bales,
/// logs, fallen trees and footbridges). Every other object a person can be
/// on, chairs, stools, armchairs, benches, sofas, beds, sacks and vehicles,
/// keeps the reindeer off ([CastMember.mayBeOn]).
const Set<String> reindeerGround = <String>{
  'round rug', 'long rug', 'hay bale', 'log', 'fallen tree', 'footbridge', //
};

/// One of the fixed cast. Their letter on the grid is [id], the first
/// letter of the name; no two share one.
class CastMember {
  const CastMember(
    this.id,
    this.name,
    this.what, {
    required this.male,
    this.wears = const <String>{},
    this.stays = Stays.anywhere,
  });

  /// Where they may stand (GEN-071): the reindeer outdoors and in the
  /// rooms for animals, Frosty outdoors only, the others anywhere.
  final Stays stays;

  /// Whether they may stand in [area] (GEN-071).
  bool mayBeIn(AreaSpec area) => switch (stays) {
    Stays.anywhere => true,
    Stays.animalPlaces => !area.indoor || area.animals,
    Stays.outdoors => !area.indoor,
  };

  /// Whether they may be on an object of [kind] (GEN-071 as amended on
  /// 2026-12-05, "Never on any"): Frosty is on no vehicle
  /// ([KindSpec.vehicle]), the sleigh and the toboggan included; the
  /// reindeer, since the night of 2026-12-05, are on nothing one sits on
  /// but the ground-like things of [reindeerGround] (vehicles included).
  /// An object that blocks is nobody's to be on, so no rule names it.
  bool mayBeOn(KindSpec kind) => switch (stays) {
    Stays.anywhere => true,
    Stays.animalPlaces => !kind.sit || reindeerGround.contains(kind.name),
    Stays.outdoors => !kind.vehicle,
  };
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
  CastMember('F', 'Frosty', 'snowman', male: true, stays: Stays.outdoors),
  CastMember('G', 'Ginger', 'gingerbread man', male: true),
  CastMember('P', 'Pebble', 'penguin', male: false),
  CastMember('N', 'Noel', 'nutcracker', male: true),
  CastMember('D', 'Dasher', 'reindeer', male: true, stays: Stays.animalPlaces),
  CastMember('C', 'Comet', 'reindeer', male: true, stays: Stays.animalPlaces),
  CastMember('B', 'Blitzen', 'reindeer', male: true, stays: Stays.animalPlaces),
  CastMember('V', 'Vixen', 'reindeer', male: false, stays: Stays.animalPlaces),
];

const List<SettingDef> christmasSettings = <SettingDef>[
  SettingDef(
    'cabin',
    'Cabin',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Parlour', 'afrxuiq3z'),
      // No office desk with a computer in a North Pole log cabin (room
      // audit, owner 2026-12-05, "Approve all").
      // A candle in the Bedroom, the Hall and the Pantry (TODO 328, night of
      // 2026-12-10), the rooms with no fire, tree or lantern: their light
      // when they have no window (GEN-088).
      AreaSpec('Bedroom', 'brcyzh9', must: 'b', grid: 1),
      AreaSpec('Kitchen', 'ctsodw5j', must: 'owj', grid: 0),
      AreaSpec('Hall', 'rxhz2v89'),
      AreaSpec('Pantry', 's41yek9', must: 'sek', grid: 0),
      AreaSpec('Porch', 'cnlv50', indoor: false, grid: 0),
      AreaSpec('Snowy Yard', 'nlgp0m67', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('a', 'armchair', sit: true),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('c', 'chair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('o', 'stove', sit: false),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('u', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('p', 'fence', sit: false, shape: Shape.three),
      KindSpec('i', 'two-seat sofa', sit: true, shape: Shape.two),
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
      KindSpec('5', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('e', 'crate', sit: false),
      KindSpec('k', 'barrel', sit: false),
      KindSpec('6', 'pine tree', sit: false),
      KindSpec('7', 'sledge', sit: true),
      KindSpec('j', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('8', 'bookshelf', sit: false),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Pantry's larder shelves in place of the kitchen corner counter.
      KindSpec('4', 'larder shelves', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`), on the place's last free
      // code.
      KindSpec('9', 'candle', sit: false),
    ],
    <String>[],
    christmas: true,
    // The cabin round its hall (GEN-090; the Christmas audit, section 1): the
    // parlour the biggest room, the pantry small.
    layout: House(
      spine: 'Hall',
      weights: <String, int>{
        'Parlour': 4,
        'Bedroom': 2,
        'Kitchen': 2,
        'Pantry': 1,
      },
      caps: <String, int>{'Pantry': 4},
    ),
  ),
  SettingDef(
    'workshop',
    'Workshop',
    <String>['Toy Floor', 'Packing Floor'],
    <AreaSpec>[
      // A candle in every workroom (TODO 328, night of 2026-12-10; the
      // Break Room has its fire and its tree): their light when they have
      // no window (GEN-088).
      AreaSpec('Toy Bench', 'wukbo37', must: 'w', grid: 0),
      AreaSpec('Paint Room', 'ubjwo347', must: 'j', grid: 0),
      AreaSpec('Wrapping Room', 'tukrpbo67', must: '6', grid: 1),
      AreaSpec('Store Room', 'skqyhm7'),
      // The mail sacks in place of Santa's toy sack (room audit, owner
      // 2026-12-05, "Approve all").
      AreaSpec('Mail Room', 'dcb25o17', must: '2', grid: 1),
      AreaSpec('Break Room', 'acrxflbeiz'),
      AreaSpec('Loading Bay', 'gqn0yvk', must: 'g0q', indoor: false, grid: 1),
    ],
    <KindSpec>[
      KindSpec('w', 'workbench', sit: false),
      KindSpec('u', 'stool', sit: true),
      KindSpec('k', 'sack', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('q', 'crate', sit: false),
      KindSpec('d', 'school desk', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('e', 'two-seat sofa', sit: true, shape: Shape.two),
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
      // Drawn for the trains' Luggage Car; in the Mail Room since
      // 2026-12-05 (room audit).
      KindSpec('5', 'mail sacks', sit: true, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Wrapping Room's must.
      KindSpec('6', 'wrapping table', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('7', 'candle', sit: false),
    ],
    <String>[],
    christmas: true,
    // The workshop as rooms side by side, no spine (GEN-090; the Christmas
    // audit, section 2): the toy bench the biggest.
    layout: House(
      spine: '',
      weights: <String, int>{
        'Toy Bench': 4,
        'Wrapping Room': 3,
        'Paint Room': 2,
        'Store Room': 2,
        'Mail Room': 2,
        'Break Room': 2,
      },
    ),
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
        animals: true,
      ),
      AreaSpec('Hay Loft', 'hqasz', must: 'h', animals: true),
      // No shop rail of coats in the Tack Room (room audit, owner
      // 2026-12-05); the saddle rack its must since its drawing came the
      // same day (input/new26).
      // A candle in the Tack Room (TODO 328, night of 2026-12-10): its light
      // when it has no window (GEN-088); none in the hay.
      AreaSpec('Tack Room', 'uqbvw01', must: '0', animals: true),
      AreaSpec('Sleigh Shed', 'gqapjku', must: 'g', animals: true),
      AreaSpec(
        'Paddock',
        'nlftdpjeh',
        must: 'ft',
        indoor: false,
        grid: 1,
        namesGrid: true,
      ),
      // The snow bank has the letter c since the clothes rack left the
      // Tack Room (2026-12-05): a digit only where the letters run out.
      AreaSpec('Frozen Pond', 'inrxyc', must: 'ixr', indoor: false),
      AreaSpec('Pine Wood', 'onfmpge', must: 'e', indoor: false),
      // The frozen stream, one square wide, on the Paddock's side, laid by
      // the plan (GEN-094; owner, 2026-12-11).
      AreaSpec('Frozen Stream', '2', must: '2', indoor: false, grid: 1),
    ],
    <KindSpec>[
      KindSpec('h', 'hay bale', sit: true),
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11, its snowy drawing).
      KindSpec('2', 'plank bridge', sit: true),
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
      KindSpec('c', 'snow bank', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('z', 'feed bin', sit: false, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Tack Room's must.
      KindSpec('0', 'saddle rack', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('1', 'candle', sit: false),
    ],
    <String>[],
    christmas: true,
    // The stable as blocks side by side, no spine (GEN-090 as amended on
    // 2026-12-11; the Christmas audit, section 3): the Sleigh Shed the largest.
    layout: House(
      spine: '',
      band: false,
      stream: 'Frozen Stream',
      weights: <String, int>{
        'Sleigh Shed': 3,
        'Hay Loft': 2,
        'Tack Room': 1,
        'Frozen Pond': 3,
        'Pine Wood': 2,
      },
    ),
  ),
  SettingDef(
    'village',
    'Village',
    <String>['Upper Village', 'Lower Village'],
    <AreaSpec>[
      AreaSpec('Market', 'ymlq4hw', must: 'y', indoor: false),
      AreaSpec('Square', 'xjlmw6ig', indoor: false),
      // The museum case left the Bakery (room audit, owner 2026-12-05);
      // since their drawings came the same day (input/new26) the bread oven
      // is its must in place of the stove, the pastry case in place of the
      // long table and the kitchen corner counter, the bread rack in place
      // of the pantry shelf. The Post Office has the mail sacks for Santa's
      // toy sack, the Inn the bar counter for the bakery counter.
      // A floor lamp in the Bakery and the Post Office, on a capital code
      // (TODO 337, 2026-12-11): their light when they have no window
      // (GEN-088). The Inn has its fireplace.
      AreaSpec('Bakery', 'tcsouz6Z', must: 'ouz'),
      AreaSpec('Post Office', 'd3we65Z', must: 'e'),
      AreaSpec('Ice Rink', 'jn892', indoor: false),
      AreaSpec('Snowy Lane', 'nlgpi047j', indoor: false),
      // The pool table left the Inn on 2026-12-02 to free a code for the
      // ice kinds (the places spec, 2.1: 36 codes a place at most).
      AreaSpec('Inn', 'afrthbv1k'),
    ],
    <KindSpec>[
      KindSpec('y', 'stall', sit: false),
      KindSpec('m', 'garden bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('q', 'crate', sit: false),
      KindSpec('x', 'fir tree', sit: false),
      KindSpec('j', 'sledge', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('c', 'chair', sit: true),
      // Drawn on 2026-12-05 (input/new26), each with the code of what it
      // replaced in the Bakery: the place's 36 codes are all in use.
      KindSpec('s', 'bread rack', sit: false),
      KindSpec('o', 'bread oven', sit: false),
      KindSpec('d', 'school desk', sit: false),
      // Drawn for the trains; in the Inn since 2026-12-05 (room audit).
      KindSpec('k', 'bar counter', sit: false, shape: Shape.two),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('g', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('u', 'sales counter', sit: false, shape: Shape.two),
      KindSpec('p', 'fence', sit: false, shape: Shape.three),
      KindSpec('h', 'long table', sit: false, shape: Shape.two),
      KindSpec('b', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('i', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('v', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('w', 'long bench', sit: true, shape: Shape.three),
      KindSpec('z', 'pastry case', sit: false, shape: Shape.two),
      KindSpec('0', 'log pile', sit: false, shape: Shape.three),
      KindSpec('1', 'piano', sit: false, shape: Shape.two),
      // Drawn for the trains; in the Post Office since 2026-12-05.
      KindSpec('3', 'mail sacks', sit: true, shape: Shape.two),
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
      // The floor lamp, on a capital code: the 36 letters and digits were
      // all taken (TODO 337, 2026-12-11).
      KindSpec('Z', 'floor lamp', sit: false),
    ],
    <String>[],
    christmas: true,
    // A village along its lane (GEN-090 as amended on 2026-12-11; the
    // Christmas audit, section 4).
    layout: House(
      spine: 'Snowy Lane',
      band: false,
      spineWidth: 2,
      weights: <String, int>{
        'Market': 3,
        'Square': 3,
        'Ice Rink': 2,
        'Bakery': 2,
        'Post Office': 2,
        'Inn': 2,
      },
    ),
  ),
  SettingDef(
    'wintertown',
    'Winter Town',
    <String>['Old Town', 'New Town'],
    <AreaSpec>[
      AreaSpec('Christmas Market', 'slcbdkm', must: 's', indoor: false),
      // The reception desk in place of the post-office counter (room
      // audit, owner 2026-12-05, "Approve all").
      AreaSpec('Town Hall', 'hfrpqk3'),
      AreaSpec('Clock Square', 'fblnukwx', must: 'u', indoor: false),
      // No museum display case in the Toy Shop (owner, 2026-12-05, problem
      // 85: "The museum display case for the toy store still doesn't make
      // sense"; ruled "Out now + toy counter"): the service counter is its
      // must until the toy counter is drawn (TODO 244). Since it came
      // (input/new26, 2026-12-05) the toy counter is its must, with a toy
      // shelf.
      // A floor lamp in the Toy Shop, a reading lamp in the Chocolate Shop
      // (TODO 328, night of 2026-12-10): their light when they have no
      // window (GEN-088); the halls have their trees.
      AreaSpec('Toy Shop', 'taovqpyg', must: 'v'),
      // No old stove, museum case or bread counter in the Chocolate Shop
      // (owner, 2026-12-05, problems 82 to 84): the service counter (its
      // must), stools and a long rug, all drawn, until the shop's own
      // drawings come (praline counter, sweet-jar shelf, chocolate
      // fountain; docs/Settings.md). They came the same day (input/new26):
      // the praline counter is its must.
      AreaSpec('Chocolate Shop', 'theoz0p456', must: 'z'),
      AreaSpec('Snowy Park', 'nibjkw1', indoor: false),
      AreaSpec('Carol Hall', 'hrfkp2', must: 'k'),
    ],
    <KindSpec>[
      KindSpec('s', 'stall', sit: false),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('c', 'crate', sit: false),
      KindSpec('b', 'garden bench', sit: true),
      KindSpec('d', 'wagon', sit: true, shape: Shape.two),
      KindSpec('k', 'long bench', sit: true, shape: Shape.three),
      KindSpec('m', 'long table', sit: false, shape: Shape.two),
      KindSpec('h', 'chair', sit: true),
      KindSpec('f', 'fir tree', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('p', 'long rug', sit: true, shape: Shape.three),
      KindSpec('q', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('u', 'clock', sit: false),
      KindSpec('w', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('x', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('t', 'small table', sit: false),
      KindSpec('a', 'sack', sit: false),
      KindSpec('o', 'stool', sit: true),
      KindSpec('e', 'shelf', sit: false),
      KindSpec('0', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('i', 'sledge', sit: true),
      KindSpec('j', 'pine tree', sit: false),
      KindSpec('1', 'fence', sit: false, shape: Shape.three),
      KindSpec('2', 'piano', sit: false, shape: Shape.two),
      // Drawn for the Lobby; in the Town Hall since 2026-12-05.
      KindSpec('3', 'reception desk', sit: false, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the shops' own objects.
      KindSpec('v', 'toy counter', sit: false, shape: Shape.two),
      KindSpec('y', 'toy shelf', sit: false),
      KindSpec('z', 'praline counter', sit: false, shape: Shape.two),
      KindSpec('4', 'sweet jar shelf', sit: false),
      KindSpec('5', 'chocolate fountain', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`).
      KindSpec('g', 'floor lamp', sit: false),
      KindSpec('6', 'reading lamp', sit: false),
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
      // The long sofa (with its armchair, GEN-072) in place of the museum
      // display case, and the service counter a must with the clothes rack
      // (owner, 2026-12-05, problem 85, "Out now + toy counter").
      AreaSpec('Department Store', 'facux1h', must: 'xh'),
      AreaSpec('Avenue', 'elgyq', indoor: false),
      // The service counter in place of the bread counter (owner,
      // 2026-12-05, problem 83) until a coffee bar is drawn; the trunk
      // stack in place of the trunk, a look-alike of the suitcase (room
      // audit, owner 2026-12-05).
      AreaSpec('Coffee House', 'diovw01z3', must: 'dw'),
      AreaSpec('Rooftop Garden', 'nbfgy0q', indoor: false),
      // A floor lamp in the Station Hall (TODO 328, night of 2026-12-10):
      // its light when it has no window (GEN-088).
      AreaSpec('Station Hall', 'r25qh46'),
    ],
    <KindSpec>[
      KindSpec('s', 'sledge', sit: true),
      KindSpec('n', 'snow pile', sit: false),
      KindSpec('b', 'garden bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('p', 'bus', sit: true, shape: Shape.three),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('t', 'fence', sit: false, shape: Shape.three),
      KindSpec('f', 'fir tree', sit: false),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('c', 'sack', sit: false),
      KindSpec('u', 'mannequin', sit: false),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('h', 'service counter', sit: false, shape: Shape.two),
      KindSpec('e', 'sleigh', sit: true, shape: Shape.two),
      KindSpec('g', 'pine tree', sit: false),
      KindSpec('y', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('d', 'small table', sit: false),
      KindSpec('i', 'chair', sit: true),
      KindSpec('o', 'stool', sit: true),
      KindSpec('v', 'stove', sit: false),
      KindSpec('0', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('1', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('r', 'crate', sit: false),
      KindSpec('2', 'suitcase', sit: false),
      // Drawn for the trains; in the Station Hall since 2026-12-05.
      KindSpec('5', 'trunk stack', sit: false, shape: Shape.two),
      KindSpec('4', 'barrier', sit: false, shape: Shape.three),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('k', 'snow bank', sit: false, shape: Shape.two),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('m', 'ice sculpture', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('j', 'toboggan', sit: true, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Coffee House's coffee bar (its must, in place of the service
      // counter), coffee sacks (one can be on them) and a cake stand.
      KindSpec('w', 'coffee bar', sit: false, shape: Shape.two),
      KindSpec('z', 'coffee sacks', sit: true),
      KindSpec('3', 'cake stand', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('6', 'floor lamp', sit: false),
    ],
    <String>[],
    christmas: true,
    // A city along its avenue (GEN-090 as amended on 2026-12-11; the
    // Christmas audit, section 6).
    layout: House(
      spine: 'Avenue',
      band: false,
      spineWidth: 2,
      weights: <String, int>{
        'Skating Rink': 3,
        'Department Store': 3,
        'Station Hall': 3,
        'Coffee House': 2,
        'Rooftop Garden': 2,
        'Bus Stop': 2,
      },
    ),
  ),
  SettingDef(
    'ski',
    'Ski Slope',
    <String>['Upper Slope', 'Lower Slope'],
    <AreaSpec>[
      AreaSpec('Slope', 'snjdhk', indoor: false),
      AreaSpec('Ski Lift', 'blnmhpq', must: 'm', indoor: false),
      AreaSpec('Chalet', 'afretuv'),
      // A reading lamp in the Rental Hut (TODO 328, night of 2026-12-10): its
      // light when it has no window (GEN-088); the Chalet has its fire.
      AreaSpec('Rental Hut', 'copwx2', must: 'p'),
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
      KindSpec('b', 'garden bench', sit: true),
      KindSpec('l', 'lantern', sit: false),
      KindSpec('m', 'ski lift', sit: false),
      KindSpec('p', 'ski rack', sit: false, shape: Shape.two),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('a', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('e', 'small table', sit: false),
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
      KindSpec('0', 'small rock', sit: false),
      KindSpec('1', 'big rock', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('2', 'reading lamp', sit: false),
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
      AreaSpec('Boat House', 'cyz01', must: 'z0', animals: true),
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
      KindSpec('a', 'small table', sit: false),
      KindSpec('q', 'long bench', sit: true, shape: Shape.three),
      KindSpec('r', 'log pile', sit: false, shape: Shape.three),
      KindSpec('v', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('b', 'garden bench', sit: true),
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
      KindSpec('2', 'small rock', sit: false),
      KindSpec('3', 'big rock', sit: false, shape: Shape.two),
      KindSpec('m', 'armchair', sit: true),
      KindSpec('f', 'fireplace', sit: false),
      KindSpec('u', 'round rug', sit: true),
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
      // A reading lamp in the Bedroom, a floor lamp in the Hall and the
      // Landing, on capital codes (TODO 337, 2026-12-11): their light when
      // they have no window (GEN-088). The Living Room has its fireplace.
      AreaSpec('Bedroom', 'cbrowu0Y', must: 'b', grid: 1),
      // The vanity unit in place of the wardrobe and a washstand (input/new26;
      // room audit, owner 2026-12-05), with the codes the bin and the paint
      // pot left (owner, 2026-12-05, "Swap out small props"); a sledge keeps
      // the Garage's two kinds of one square.
      AreaSpec('Bathroom', 'rp7uz6', must: 'z', grid: 1),
      AreaSpec('Living Room', 'erm2tlofdguy', must: 'fdg', grid: 0),
      // The Hall Downstairs, the spine of the house plan (GEN-090); the
      // Landing its Upstairs twin (owner, 2026-12-10, night).
      AreaSpec('Hall', 'rpoiwuxqZ', grid: 0),
      AreaSpec('Landing', 'rpoiwuxqZ', grid: 1, onlyWithGrids: true),
      AreaSpec('Snowy Garden', 'c348hij', indoor: false, grid: 0),
      AreaSpec('Garage', 'av589', must: 'a', grid: 0, animals: true),
    ],
    <KindSpec>[
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('s', 'shelf', sit: false),
      KindSpec('p', 'plant', sit: false),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('n', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('1', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('k', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('u', 'long rug', sit: true, shape: Shape.three),
      KindSpec('0', 'corner desk', sit: false, shape: Shape.ell),
      // People can be in the bath since 2026-12-07 (owner, problem 118:
      // "Why can nobody be in the bathtub? People should be able to be in
      // the bath."; ruled "Everyone, every mode"); it blocked until then.
      KindSpec('z', 'bathtub', sit: true, shape: Shape.two),
      KindSpec('e', 'armchair', sit: true),
      KindSpec('m', 'fireplace', sit: false),
      KindSpec('2', 'fir tree', sit: false),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'two-seat sofa', sit: true, shape: Shape.two),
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
      // The codes of the bin and the paint pot since 2026-12-05 (owner,
      // "Swap out small props").
      KindSpec('6', 'washstand', sit: false),
      KindSpec('7', 'vanity unit', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-02 night (docs/Art.md 12.25).
      KindSpec('9', 'tool bench', sit: false, shape: Shape.two),
      // The lamps, on capital codes: the 36 letters and digits were all
      // taken (TODO 337, 2026-12-11).
      KindSpec('Z', 'floor lamp', sit: false),
      KindSpec('Y', 'reading lamp', sit: false),
    ],
    <String>[],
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
    christmas: true,
  ),
  SettingDef(
    'snowtrain',
    'Snow Train',
    <String>['Front Cars', 'Rear Cars'],
    <AreaSpec>[
      // No sofa, double bed, rug or long wooden bench in a train (owner,
      // 2026-12-03, problems 52 and 60); as in the Train (settings.dart):
      // the train's own objects, drawn the same day ([trainKinds]); the
      // second four (trunk stack, mail sacks; bar counter, serving trolley)
      // joined on 2026-12-04. The Engine modern since the same day
      // (problem 66): control desk (its must), driver's seat, console.
      // The room audit of 2026-12-05 (owner, "Approve all"), as in the
      // Train (settings.dart).
      // No room of the train is for animals (GEN-071 as amended on the
      // night of 2026-12-05; owner, problem 105, reindeer in the Engine
      // and the Luggage Car: "renii nu are sens sa intre nici in
      // tren/vagoane", no reindeer in the train or its cars): until then
      // the Luggage Car was one. With every room indoors a Snow Train case
      // cast no reindeer and no Frosty, until the outside came on the night
      // of 2026-12-10 (GEN-092): they stand on the platform and the field.
      AreaSpec('Engine', 'cpiq', must: 'i', grid: 0),
      // No clothes rack in First Class since the night of 2026-12-10, as
      // in the Train (settings.dart).
      AreaSpec('First Class', 'ctlsyz', must: 'cy'),
      AreaSpec('Second Class', 'clyz', must: 'cy'),
      AreaSpec('Dining Car', 'ctsgyrbf', must: 'tgr'),
      // A reading lamp in the Sleeper (TODO 328, night of 2026-12-10): its
      // light when it has no window (GEN-088); the Dining Car has its tree.
      AreaSpec('Sleeper', 'xlwze', must: 'x'),
      AreaSpec('Luggage Car', 'lvdzan', must: 'lvz'),
      // The outside of the train (GEN-092, night of 2026-12-10): a snowy
      // platform, the pine wood, a frozen shore and a snowy field ("Field"), bands
      // beside the cars on either grid. Frosty and the reindeer may stand
      // on them (`Stays.outdoors`, GEN-071), so a Snow Train case casts
      // them again since that night.
      AreaSpec('Platform', 'j8l9anv', must: 'j9', indoor: false),
      AreaSpec('Pine Wood', 'mou043', must: 'm', indoor: false),
      AreaSpec('Shore', '2o3u540', must: '23', indoor: false),
      AreaSpec('Field', 'om6740', must: '67', indoor: false),
    ],
    <KindSpec>[
      KindSpec('c', 'train seat', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('l', 'suitcase', sit: false),
      KindSpec('s', 'fir tree', sit: false),
      KindSpec('g', 'long table', sit: false, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('v', 'sack', sit: false),
      KindSpec('d', 'ladder', sit: false, shape: Shape.three),
      // The outside's kinds (GEN-092), drawn for other Christmas places.
      KindSpec('j', 'lantern', sit: false),
      KindSpec('8', 'clock', sit: false),
      KindSpec('9', 'barrier', sit: false, shape: Shape.three),
      KindSpec('m', 'pine tree', sit: false),
      KindSpec('o', 'snow pile', sit: false),
      KindSpec('u', 'log', sit: true),
      KindSpec('0', 'fallen tree', sit: true, shape: Shape.three),
      KindSpec('2', 'small rock', sit: false),
      KindSpec('3', 'big rock', sit: false, shape: Shape.two),
      KindSpec('4', 'snow bank', sit: false, shape: Shape.two),
      KindSpec('5', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('6', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('7', 'hay bale', sit: true),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`), with the Train's code.
      KindSpec('e', 'reading lamp', sit: false),
      ...trainKinds,
    ],
    <String>[],
    // A row of cars from the engine with the outdoors beside them
    // (GEN-092, night of 2026-12-10).
    layout: TrainLayout(),
    christmas: true,
  ),
  SettingDef(
    'winterpark',
    'Winter Park',
    <String>['North Park', 'South Park'],
    <AreaSpec>[
      // The park bench on the Snowy Lawn and the Snowy Path, as in the Park
      // (owner, 2026-12-11, by multiple choice: "the park bench in the
      // Park").
      AreaSpec('Snowy Lawn', 'nbdhla0', indoor: false),
      AreaSpec('Playground', 'nwlasgh', must: 'wsg', indoor: false),
      AreaSpec('Frozen Pond', 'deiqfm', must: 'eiq', indoor: false),
      AreaSpec('Snowy Path', 'npbhla0', indoor: false),
      AreaSpec('Sledge Hill', 'fdbavxhu', must: 'f', indoor: false),
      // A reading lamp in the Cafe (TODO 328, night of 2026-12-10): its light
      // when it has no window (GEN-088).
      AreaSpec('Cafe', 'tckoyjr', must: 'tkoy'),
      // The frozen stream, one square wide, laid by the plan (GEN-094;
      // owner, 2026-12-11).
      AreaSpec('Frozen Stream', 'z', must: 'z', indoor: false),
    ],
    <KindSpec>[
      KindSpec('n', 'garden bench', sit: true),
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11, its snowy drawing).
      KindSpec('z', 'plank bridge', sit: true),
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
      KindSpec('t', 'small table', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('k', 'sales counter', sit: false, shape: Shape.two),
      KindSpec('o', 'long table', sit: false, shape: Shape.two),
      KindSpec('j', 'corner bench', sit: true, shape: Shape.ell),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('m', 'snow bank', sit: false, shape: Shape.two),
      // Drawn lying on 2026-12-03 (input/new17), out of `awaited`.
      KindSpec('u', 'toboggan', sit: true, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Cafe's counter in place of the kitchen corner counter.
      KindSpec('y', 'corner cafe counter', sit: false, shape: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`).
      KindSpec('r', 'reading lamp', sit: false),
      // Drawn and placed nowhere until 2026-12-11 (owner, by multiple
      // choice; docs/Art.md 12.64): a digit, the letters being all in use.
      KindSpec('0', 'park bench', sit: true, shape: Shape.three),
    ],
    <String>[],
    christmas: true,
    // A park along its path (GEN-090 as amended on 2026-12-11; the Christmas
    // audit, section 11).
    layout: House(
      spine: 'Snowy Path',
      band: false,
      spineWidth: 1,
      stream: 'Frozen Stream',
      weights: <String, int>{
        'Snowy Lawn': 4,
        'Frozen Pond': 2,
        'Playground': 2,
        'Sledge Hill': 2,
        'Cafe': 1,
      },
    ),
  ),
  SettingDef(
    'school_xmas',
    'School',
    <String>['Ground Floor', 'First Floor'],
    <AreaSpec>[
      AreaSpec('Classroom', 'dceobkjq', must: 'dkj', grid: 1),
      // A floor lamp in the Library (TODO 328, night of 2026-12-10): its
      // light when it has no window (GEN-088); the Classroom and the Hall
      // have their trees.
      AreaSpec('Library', 'dctogjq0', must: 'oq', grid: 1),
      AreaSpec('Gym', 'mbvps', must: 'mv', grid: 0),
      AreaSpec('Hall', 'cteobrapqw'),
      AreaSpec('Canteen', 'ctlbup', must: 'tlu', grid: 0),
      AreaSpec('Snowy Yard', 'nxyzihbf', indoor: false, grid: 0),
    ],
    <KindSpec>[
      KindSpec('d', 'school desk', sit: false),
      KindSpec('c', 'chair', sit: true),
      KindSpec('e', 'fir tree', sit: false),
      KindSpec('o', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('b', 'long bench', sit: true, shape: Shape.three),
      KindSpec('k', 'blackboard', sit: false, shape: Shape.two),
      KindSpec('j', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('q', 'bookshelf', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('m', 'mat', sit: true),
      KindSpec('v', 'volleyball net', sit: false, shape: Shape.three),
      KindSpec('p', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('s', 'ball basket', sit: false),
      KindSpec('r', 'long rug', sit: true, shape: Shape.three),
      KindSpec('a', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('w', 'piano', sit: false, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('x', 'pine tree', sit: false),
      KindSpec('y', 'snow pile', sit: false),
      KindSpec('z', 'sledge', sit: true),
      KindSpec('i', 'bin', sit: false),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Canteen's must in place of the bakery counter.
      KindSpec('u', 'serving counter', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`); a digit, the letters
      // being all in use.
      KindSpec('0', 'floor lamp', sit: false),
    ],
    <String>[],
    christmas: true,
    // The school round its hall (GEN-090; the Christmas audit, section 12).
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
  // The stream of the Stable and Winter Park (GEN-094, 2026-12-11).
  'Frozen Stream': 'ice',
  'Pine Wood': 'snowy_forest',
  // The Snow Train's outside (night of 2026-12-10, GEN-092); its Field is
  // snow by `placeFloorOfArea`, the everyday Field being soil.
  'Platform': 'snowy_path',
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
/// drawings (more_settings.dart). The Vintage places (vintage.dart) are in
/// [settings] since 2026-12-11.
final List<SettingDef> allSettings = <SettingDef>[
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
/// ([placeFloorOfArea]: the Camp's Field is grass, the Farm's soil). A copy
/// in another period takes its base's where it has none of its own
/// (GEN-095: the Steam Train's Shore is the Train's sand, not the Snow
/// Train's snow).
String? floorOf(String area, [String? setting]) =>
    placeFloorOfArea[setting]?[area] ??
    placeFloorOfArea[_baseOf[setting]]?[area] ??
    floorOfArea[area] ??
    christmasFloorOfArea[area] ??
    catFloorOfArea[area] ??
    moreFloorOfArea[area];

/// The base of every copy in another period, by the copy's id (GEN-095).
final Map<String, String> _baseOf = <String, String>{
  for (final s in allSettings)
    if (s.base != null) s.id: s.base!,
};

/// The base of the place [id] (GEN-095): `'train'` for `'train_vintage'`;
/// null for a place that is no copy, or no place.
String? baseOf(String id) => _baseOf[id];

/// Whether a door may stand between areas [a] and [b] (GEN-044): a door
/// belongs to a building, so one side at least is indoors, and it never
/// opens onto water. (Owner, 2026-11-29: a door between the rocks and the
/// sea makes no sense.)
bool doorFits(AreaSpec a, AreaSpec b) =>
    (a.indoor || b.indoor) &&
    floorOf(a.name) != 'water' &&
    floorOf(b.name) != 'water';
