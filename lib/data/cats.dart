/// Cats mode: its own places (owner, 2026-12-02: three modes, each with its
/// own cases; "let's do for christmas and cats the same number of places as
/// for detective"). Hand-written, like settings.dart. The places spec of
/// 2026-12-02 (`output/places_per_mode/spec_2026-12-02.md`, section 3.2)
/// is where each room comes from.
///
/// Twelve places: five of the Detective places as they are ([catSettings]
/// takes the very same objects: Park, City, School, Ship, Beach), the Home
/// and the Farm in a cat version, the three waiting everyday places the
/// owner gave the cats (Flower Market, Paris, Apartment Building,
/// re-audited against the rulings of 2026-12-02), and two new ones, the
/// Cat Cafe and the Rooftops. Every cat thing is drawn since 2026-12-03
/// (docs/Art.md 12.25 and 12.27) and a kind of its places; the rooms that
/// waited for them (the Nap Room, the Play Room, the Roofs) are rooms.
library;

import 'settings.dart';

/// The places of Cats mode that are not Detective places as they are: the
/// cat versions and the cats' own. Every one is also in [catSettings].
const List<SettingDef> catPlaces = <SettingDef>[
  SettingDef(
    'home_cat',
    'Home',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Kitchen', 'ctsln1kx', must: 'nk', grid: 0),
      // A reading lamp in the Bedroom, a floor lamp in the Living Room, the
      // Hall and the Landing, on capital codes (TODO 337, 2026-12-11): their
      // light when they have no window (GEN-088).
      AreaSpec('Bedroom', 'cbrowu03Y', must: 'b', grid: 1),
      // The vanity unit in place of the wardrobe (input/new26; room audit,
      // owner 2026-12-05), with the code the ladder left (owner,
      // 2026-12-05, "Swap out small props"). The washstand has no code: one
      // more would have to go.
      AreaSpec('Bathroom', 'rpvuz', must: 'z', grid: 1),
      AreaSpec('Living Room', 'crtplofdguy467Z', must: 'fdg', grid: 0),
      // The Hall Downstairs, the spine of the house plan (GEN-090); the
      // Landing its Upstairs twin (owner, 2026-12-10, night).
      AreaSpec('Hall', 'rpoiwuq8Z', grid: 0),
      AreaSpec('Landing', 'rpoiwuq8Z', grid: 1, onlyWithGrids: true),
      AreaSpec('Garden', 'ctpehijm2', must: 'peh2', indoor: false, grid: 0),
      // Without the ladder (2026-12-05) a cat tree keeps the Garage's three
      // long kinds (a long bench left a slot of the Cats pack with no case).
      AreaSpec('Garage', 'a5896', must: 'a', grid: 0),
    ],
    <KindSpec>[
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('s', 'shelf', sit: false),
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
      KindSpec('p', 'plant', sit: false),
      // People can be in the bath since 2026-12-07 (owner, problem 118:
      // "Why can nobody be in the bathtub? People should be able to be in
      // the bath."; ruled "Everyone, every mode"); it blocked until then.
      KindSpec('z', 'bathtub', sit: true, shape: Shape.two),
      KindSpec('f', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('d', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('g', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('y', 'piano', sit: false, shape: Shape.two),
      KindSpec('i', 'long bench', sit: true, shape: Shape.three),
      KindSpec('q', 'bookshelf', sit: false),
      KindSpec('e', 'tree', sit: false),
      KindSpec('h', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('j', 'fence', sit: false, shape: Shape.three),
      KindSpec('m', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('2', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('a', 'car', sit: true, shape: Shape.two),
      // The ladder's code since 2026-12-05 ("Swap out small props").
      KindSpec('v', 'vanity unit', sit: false, shape: Shape.two),
      KindSpec('5', 'crate', sit: false),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('x', 'food bowl', sit: false),
      KindSpec('3', 'cat bed', sit: true),
      KindSpec('4', 'scratching post', sit: false),
      KindSpec('8', 'cardboard box', sit: false),
      KindSpec('9', 'tool bench', sit: false, shape: Shape.two),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('6', 'cat tree', sit: false, shape: Shape.two),
      KindSpec('7', 'window seat', sit: true, shape: Shape.two),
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
  ),
  SettingDef(
    'farm_cat',
    'Farm',
    <String>['Farmyard', 'Fields'],
    <AreaSpec>[
      // A candle in the Barn, a reading lamp in the House (TODO 328, night of
      // 2026-12-10): their light when they have no window (GEN-088).
      AreaSpec('Barn', 'hzaogrun4', must: 'hogu', grid: 0),
      AreaSpec('Field', 'haofun3', indoor: false, grid: 1, namesGrid: true),
      AreaSpec('Yard', 'hagfiun3', indoor: false, grid: 0, namesGrid: true),
      AreaSpec('House', 'ctblswq0125', grid: 0),
      AreaSpec('Pond', 'kdjmve', indoor: false, grid: 1),
      AreaSpec('Orchard', 'hfprnxy3', must: 'x', indoor: false, grid: 1),
      // The stream, one square wide, in the Fields, laid by the plan
      // (GEN-094; owner, 2026-12-11).
      AreaSpec('Stream', '6', must: '6', indoor: false, grid: 1),
    ],
    <KindSpec>[
      KindSpec('h', 'hay bale', sit: true),
      // On a free code: the plank bridge over the stream
      // (GEN-094; AI-drawn draft of 2026-12-11). A cat may be on it, as on
      // the footbridge.
      KindSpec('6', 'plank bridge', sit: true),
      KindSpec('z', 'basket', sit: false),
      KindSpec('a', 'tractor', sit: true, shape: Shape.two),
      KindSpec('o', 'cow', sit: false),
      KindSpec('g', 'pig', sit: false),
      KindSpec('r', 'ladder', sit: false, shape: Shape.three),
      KindSpec('u', 'trough', sit: false, shape: Shape.two),
      KindSpec('n', 'wagon', sit: true, shape: Shape.two),
      KindSpec('f', 'fence', sit: false, shape: Shape.three),
      KindSpec('i', 'log pile', sit: false, shape: Shape.three),
      KindSpec('c', 'chair', sit: true),
      KindSpec('t', 'small table', sit: false),
      KindSpec('b', 'bed', sit: true, shape: Shape.two),
      KindSpec('l', 'long table', sit: false, shape: Shape.two),
      KindSpec('s', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('w', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('q', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('k', 'small rock', sit: false),
      KindSpec('d', 'boat', sit: true, shape: Shape.two),
      KindSpec('j', 'raft', sit: true, shape: Shape.two),
      KindSpec('m', 'footbridge', sit: true, shape: Shape.three),
      KindSpec('v', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('e', 'duck', sit: false),
      KindSpec('p', 'picnic blanket', sit: true, shape: Shape.two),
      KindSpec('x', 'apple tree', sit: false),
      KindSpec('y', 'crate', sit: false),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('0', 'cat bed', sit: true),
      KindSpec('1', 'food bowl', sit: false),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('2', 'window seat', sit: true, shape: Shape.two),
      // Owner, 2026-12-03: "Add the hedge there" (GEN-046: the fence lies
      // only across, the hedge makes the upright and cornered runs).
      KindSpec('3', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): light kinds (`lightKinds`); digits, the letters being
      // all in use.
      KindSpec('4', 'candle', sit: false),
      KindSpec('5', 'reading lamp', sit: false),
    ],
    <String>[],
    // As the Farm (GEN-090 as amended on 2026-12-11), its stream too
    // (GEN-094).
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
    'flowers',
    'Flower Market',
    <String>['Old Market', 'New Market'],
    <AreaSpec>[
      AreaSpec('Flower Rows', '2caefgj', must: '2af', indoor: false),
      AreaSpec('Greenhouse', 'ptofgk', must: 'pfg'),
      AreaSpec('Tulip Beds', 'aegfnju2', must: 'g', indoor: false),
      AreaSpec('Tea Garden', 'htmqrug', must: 'tq', indoor: false),
      AreaSpec('Potting Shed', 'copevfk', must: 'pf'),
      AreaSpec('Canal Side', 'blikfn', indoor: false),
      AreaSpec('Canal', 'dwxyz01', indoor: false),
    ],
    <KindSpec>[
      KindSpec('c', 'crate', sit: false),
      KindSpec('a', 'cart', sit: false),
      KindSpec('e', 'basket', sit: false),
      KindSpec('f', 'planter', sit: false, shape: Shape.two),
      KindSpec('g', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('j', 'wagon', sit: true, shape: Shape.two),
      KindSpec('p', 'plant', sit: false),
      KindSpec('t', 'small table', sit: false),
      KindSpec('o', 'stool', sit: true),
      KindSpec('k', 'long bench', sit: true, shape: Shape.three),
      KindSpec('n', 'fence', sit: false, shape: Shape.three),
      KindSpec('h', 'chair', sit: true),
      KindSpec('m', 'umbrella', sit: false),
      KindSpec('q', 'long table', sit: false, shape: Shape.two),
      KindSpec('r', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('u', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('v', 'ladder', sit: false, shape: Shape.three),
      KindSpec('b', 'garden bench', sit: true),
      KindSpec('l', 'street lamp', sit: false),
      KindSpec('i', 'bicycle', sit: false),
      KindSpec('d', 'boat', sit: true, shape: Shape.two),
      KindSpec('w', 'duck', sit: false),
      KindSpec('x', 'small rock', sit: false),
      KindSpec('y', 'canoe', sit: true, shape: Shape.two),
      KindSpec('z', 'raft', sit: true, shape: Shape.two),
      KindSpec('0', 'reeds', sit: false, shape: Shape.ell),
      KindSpec('1', 'footbridge', sit: true, shape: Shape.three),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the flower stall, the Flower Rows' must in place of the fruit stall.
      KindSpec('2', 'flower stall', sit: false),
    ],
    <String>[],
    // By the water (GEN-093, night of 2026-12-10): the canal a band, the
    // quay along it, the glass house and the shed rectangles.
    layout: Waterside(
      water: 'Canal',
      bank: 'Canal Side',
      rect: <String>{'Greenhouse', 'Potting Shed'},
    ),
  ),
  SettingDef(
    'paris',
    // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
    // 'Paris'". The name is also the label of a one-grid case's grid.
    'Paris',
    <String>['Left Bank', 'Right Bank'],
    <AreaSpec>[
      AreaSpec('Boulevard', 'cltmno', must: 'cmt', indoor: false),
      // The long table in place of the museum display case (owner,
      // 2026-12-05, problem 85, "Out now + toy counter") until the pastry
      // case was drawn the same day (input/new26): now the pastry case in
      // place of the long table, the bread rack in place of the pantry
      // shelf, and a bread oven.
      AreaSpec('Bakery', 'a5hqvxw4', must: 'vx'),
      // A reading lamp in the Bistro and the Bookshop (TODO 328, night of
      // 2026-12-10): their light when they have no window (GEN-088).
      AreaSpec('Bistro', 'ahpyvzs', must: 'ay'),
      AreaSpec('Terrace', 'hau0zn', indoor: false),
      AreaSpec('Kiosk Corner', 'kbino1', must: 'k', indoor: false),
      AreaSpec('Plaza', 'fbenz1', indoor: false),
      AreaSpec('Bookshop', 'drg2j36s', must: '2d'),
    ],
    <KindSpec>[
      KindSpec('c', 'car', sit: true, shape: Shape.two),
      KindSpec('l', 'street lamp', sit: false),
      KindSpec('t', 'tree', sit: false),
      KindSpec('m', 'bus', sit: true, shape: Shape.three),
      KindSpec('n', 'long bench', sit: true, shape: Shape.three),
      KindSpec('o', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('a', 'small table', sit: false),
      KindSpec('h', 'chair', sit: true),
      KindSpec('q', 'basket', sit: false),
      KindSpec('v', 'sales counter', sit: false, shape: Shape.two),
      KindSpec('x', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('p', 'plant', sit: false),
      KindSpec('y', 'long table', sit: false, shape: Shape.two),
      KindSpec('z', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('u', 'umbrella', sit: false),
      KindSpec('0', 'planter', sit: false, shape: Shape.two),
      KindSpec('k', 'kiosk', sit: false),
      KindSpec('b', 'garden bench', sit: true),
      KindSpec('i', 'bin', sit: false),
      KindSpec('1', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('f', 'fountain', sit: false),
      KindSpec('e', 'statue', sit: false),
      KindSpec('d', 'bookshelf', sit: false),
      KindSpec('r', 'armchair', sit: true),
      KindSpec('g', 'round rug', sit: true),
      KindSpec('2', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('j', 'service counter', sit: false, shape: Shape.two),
      KindSpec('3', 'long rug', sit: true, shape: Shape.three),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Bakery's pastry case, bread oven and bread rack, the Bookshop's
      // shop counter.
      KindSpec('w', 'pastry case', sit: false, shape: Shape.two),
      KindSpec('4', 'bread oven', sit: false),
      KindSpec('5', 'bread rack', sit: false),
      KindSpec('6', 'shop counter', sit: false, shape: Shape.two),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`). The place's lamp (l) is
      // the street lamp of the Boulevard.
      KindSpec('s', 'reading lamp', sit: false),
    ],
    <String>[],
    // A town along its boulevard (GEN-090 as amended on 2026-12-11; the
    // audit, section 16).
    layout: House(
      spine: 'Boulevard',
      band: false,
      spineWidth: 2,
      weights: <String, int>{
        'Plaza': 3,
        'Terrace': 2,
        'Bakery': 2,
        'Bistro': 2,
        'Bookshop': 2,
        'Kiosk Corner': 2,
      },
    ),
  ),
  SettingDef(
    'flats',
    'Apartment Building',
    <String>['Lower Floors', 'Upper Floors'],
    <AreaSpec>[
      // A floor lamp in the Stairwell and the Living Room, a reading lamp in
      // the Bedroom, a candle in the Cellar, on capital codes (TODO 337,
      // 2026-12-11): their light when they have no window (GEN-088).
      AreaSpec('Stairwell', 'pbrfgjZ'),
      AreaSpec('Living Room', 'stroqvfkmxZ', must: 'soq'),
      AreaSpec('Bedroom', 'ecpzf0vyY', must: 'e'),
      AreaSpec('Laundry', 'w13gz2', must: 'w'),
      AreaSpec('Roof Terrace', 'ucp45g', indoor: false, grid: 1),
      AreaSpec('Courtyard', 'naib6g74', indoor: false, grid: 0),
      AreaSpec('Cellar', 'dlh89zX', grid: 0),
    ],
    <KindSpec>[
      KindSpec('p', 'plant', sit: false),
      KindSpec('b', 'bicycle', sit: false),
      KindSpec('r', 'round rug', sit: true),
      KindSpec('f', 'long rug', sit: true, shape: Shape.three),
      KindSpec('g', 'long bench', sit: true, shape: Shape.three),
      KindSpec('j', 'steps', sit: true, shape: Shape.three),
      KindSpec('s', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('t', 'small table', sit: false),
      KindSpec('o', 'corner sofa', sit: true, shape: Shape.ell),
      KindSpec('q', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('v', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('e', 'bed', sit: true, shape: Shape.two),
      KindSpec('c', 'chair', sit: true),
      KindSpec('z', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('0', 'corner desk', sit: false, shape: Shape.ell),
      KindSpec('w', 'washer', sit: false),
      KindSpec('1', 'basket', sit: false),
      KindSpec('3', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('u', 'sunbed', sit: true),
      KindSpec('4', 'planter', sit: false, shape: Shape.two),
      KindSpec('5', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('n', 'garden bench', sit: true),
      KindSpec('a', 'tree', sit: false),
      KindSpec('i', 'bin', sit: false),
      KindSpec('6', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('7', 'flower bed', sit: false, shape: Shape.ell),
      KindSpec('d', 'crate', sit: false),
      KindSpec('l', 'barrel', sit: false),
      KindSpec('h', 'shelf', sit: false),
      KindSpec('8', 'ladder', sit: false, shape: Shape.three),
      KindSpec('9', 'log pile', sit: false, shape: Shape.three),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('k', 'scratching post', sit: false),
      KindSpec('y', 'cat bed', sit: true),
      KindSpec('2', 'cardboard box', sit: false),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('m', 'cat tree', sit: false, shape: Shape.two),
      KindSpec('x', 'window seat', sit: true, shape: Shape.two),
      // The lamps, on capital codes: the 36 letters and digits were all
      // taken (TODO 337, 2026-12-11).
      KindSpec('Z', 'floor lamp', sit: false),
      KindSpec('Y', 'reading lamp', sit: false),
      KindSpec('X', 'candle', sit: false),
    ],
    <String>[],
    // Flats round their stairwell (GEN-090; the audit, section 17): the
    // laundry small.
    layout: House(
      spine: 'Stairwell',
      weights: <String, int>{
        'Living Room': 3,
        'Bedroom': 2,
        'Cellar': 2,
        'Laundry': 1,
      },
      caps: <String, int>{'Laundry': 4},
    ),
  ),
  SettingDef(
    'catcafe',
    'Cat Cafe',
    <String>['Downstairs', 'Upstairs'],
    <AreaSpec>[
      AreaSpec('Cafe Room', 'abdefcg4', must: 'bd', grid: 0),
      // A floor lamp in the Reading Nook, the Hall and the Nap Room (TODO
      // 328, night of 2026-12-10): their light when they have no window
      // (GEN-088). No reading lamp here: its English name, "reading lamp",
      // would share a word with the Reading Nook; no candle among cats.
      AreaSpec('Reading Nook', 'onrsqmg5', must: 'sr', grid: 1),
      AreaSpec('Kitchen', 'abtuve', must: 'uv', grid: 0),
      AreaSpec('Hall', 'nwxymri5'),
      AreaSpec('Garden', 'zw01y23', must: 'w013', indoor: false, grid: 0),
      // Out of `awaitedAreas` with its cat bed (2026-12-03).
      AreaSpec('Nap Room', 'nopqmjg5', must: 'j', grid: 1),
      // Out of `awaitedAreas` with its cat tree (2026-12-03).
      AreaSpec('Play Room', 'mhijlk', must: 'k', grid: 1),
    ],
    <KindSpec>[
      KindSpec('a', 'chair', sit: true),
      KindSpec('b', 'small table', sit: false),
      KindSpec('d', 'sales counter', sit: false, shape: Shape.two),
      KindSpec('e', 'corner bench', sit: true, shape: Shape.ell),
      KindSpec('f', 'long table', sit: false, shape: Shape.two),
      KindSpec('m', 'long rug', sit: true, shape: Shape.three),
      KindSpec('n', 'round rug', sit: true),
      KindSpec('o', 'armchair', sit: true),
      KindSpec('p', 'two-seat sofa', sit: true, shape: Shape.two),
      KindSpec('q', 'long sofa', sit: true, shape: Shape.three),
      KindSpec('r', 'bookshelf', sit: false),
      KindSpec('s', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('t', 'shelf', sit: false),
      KindSpec('u', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('v', 'kitchen worktop', sit: false, shape: Shape.two),
      KindSpec('w', 'plant', sit: false),
      KindSpec('x', 'clothes rack', sit: false, shape: Shape.two),
      KindSpec('y', 'long bench', sit: true, shape: Shape.three),
      KindSpec('z', 'garden bench', sit: true),
      KindSpec('0', 'tree', sit: false),
      KindSpec('1', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      KindSpec('2', 'fence', sit: false, shape: Shape.three),
      KindSpec('3', 'flower bed', sit: false, shape: Shape.ell),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('c', 'food bowl', sit: false),
      KindSpec('h', 'scratching post', sit: false),
      KindSpec('i', 'cardboard box', sit: false),
      KindSpec('j', 'cat bed', sit: true),
      KindSpec('l', 'cat tunnel', sit: false, shape: Shape.three),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('g', 'window seat', sit: true, shape: Shape.two),
      KindSpec('k', 'cat tree', sit: false, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all").
      KindSpec('4', 'corner cafe counter', sit: false, shape: Shape.ell),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`); a digit, the letters
      // being all in use.
      KindSpec('5', 'floor lamp', sit: false),
    ],
    <String>[],
    // The cafe round its hall (GEN-090; the audit, section 18): the cafe room
    // the biggest.
    layout: House(
      spine: 'Hall',
      weights: <String, int>{
        'Cafe Room': 6,
        'Play Room': 4,
        'Kitchen': 3,
        'Reading Nook': 3,
        'Nap Room': 3,
      },
    ),
  ),
  SettingDef(
    'rooftops',
    'Rooftops',
    <String>['Roofs', 'Street'],
    <AreaSpec>[
      // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony
      // everywhere"); the same objects and the same metal floor.
      AreaSpec('Balcony', 'bfegh', indoor: false, grid: 0),
      // A candle in the Attic (TODO 328, night of 2026-12-10): its light
      // when it has no window (GEN-088).
      AreaSpec('Attic', 'ijlmnko0', grid: 0),
      AreaSpec('Alley', 'pjqregk', indoor: false, grid: 1),
      // A long table in place of the museum display case (owner,
      // 2026-12-05, problem 85, "Out now + toy counter") until the pastry
      // case was drawn the same day (input/new26): now the pastry case in
      // place of the long table, the bread rack in place of the pantry
      // shelf.
      AreaSpec('Bakery', 'stuvwxy', must: 'wy', grid: 1),
      // Out of `awaitedAreas` with its roof tiles and washing line
      // (2026-12-03, docs/Art.md 12.27).
      AreaSpec('Roofs', 'beacd', must: 'a', indoor: false, grid: 0),
      AreaSpec('Back Yard', 'pjfrhzd', indoor: false, grid: 1),
    ],
    <KindSpec>[
      KindSpec('b', 'plant', sit: false),
      KindSpec('e', 'steps', sit: true, shape: Shape.three),
      KindSpec('f', 'bicycle', sit: false),
      KindSpec('g', 'planter', sit: false, shape: Shape.two),
      KindSpec('h', 'long bench', sit: true, shape: Shape.three),
      KindSpec('i', 'trunk', sit: false),
      KindSpec('j', 'crate', sit: false),
      KindSpec('l', 'wardrobe', sit: false, shape: Shape.two),
      KindSpec('m', 'bookcase', sit: false, shape: Shape.two),
      KindSpec('n', 'long rug', sit: true, shape: Shape.three),
      KindSpec('p', 'bin', sit: false),
      KindSpec('q', 'barrel', sit: false),
      KindSpec('r', 'fence', sit: false, shape: Shape.three),
      KindSpec('s', 'small table', sit: false),
      KindSpec('t', 'chair', sit: true),
      KindSpec('v', 'basket', sit: false),
      KindSpec('w', 'sales counter', sit: false, shape: Shape.two),
      KindSpec('y', 'corner counter', sit: false, shape: Shape.ell),
      KindSpec('z', 'hedge', sit: false, shape: Shape.two, also: Shape.ell),
      // Drawn on 2026-12-02 night (docs/Art.md 12.25), out of `awaited`.
      KindSpec('a', 'chimney', sit: false),
      KindSpec('c', 'skylight', sit: false, shape: Shape.two),
      KindSpec('k', 'cardboard box', sit: false),
      // Drawn in every way it lies on 2026-12-03 (docs/Art.md 12.27).
      KindSpec('d', 'washing line', sit: false, shape: Shape.three),
      KindSpec('o', 'window seat', sit: true, shape: Shape.two),
      // Drawn on 2026-12-05 (input/new26, docs/Art.md 12.49; room audit,
      // owner, "Approve all"; the sheets "Cut all"):
      // the Bakery's pastry case and bread rack.
      // With the letters of the long table and the shelf they replaced.
      KindSpec('x', 'pastry case', sit: false, shape: Shape.two),
      KindSpec('u', 'bread rack', sit: false),
      // The lamps indoors (docs/Art.md 12.58; TODO 328, night of
      // 2026-12-10): a light kind (`lightKinds`); a digit, the letters
      // being all in use.
      KindSpec('0', 'candle', sit: false),
    ],
    <String>[],
  ),
];

/// The Detective places the cats roam as they are (places spec, C2: no
/// drawing there shows a cat find), by id.
const List<String> catSharedPlaces = <String>[
  'park', 'city', 'school', 'ship', 'beach', //
];

/// The places of Cats mode, in the order the pack gives them turns
/// (GEN-061): the Home and the Farm, the five Detective places, the three
/// that waited, the two new; then, since 2026-12-11, the three Vintage
/// places as the Detective mode has them (`vintagePlaces`; owner, by
/// multiple choice: "Detective and Cats" get Vintage places, "plain
/// rotation"), fifteen in all.
final List<SettingDef> catSettings = <SettingDef>[
  catPlaces[0],
  catPlaces[1],
  for (final String id in catSharedPlaces)
    settings.firstWhere((SettingDef s) => s.id == id),
  ...catPlaces.skip(2),
  ...vintagePlaces,
];

/// The twelve places of today in Cats mode ([catSettings] without the
/// Vintage places): the Cats book's chapters, but where a Vintage twin
/// takes a place's chapter (`bookSettings`, gen_book.dart).
final List<SettingDef> catTodaySettings = <SettingDef>[
  for (final s in catSettings)
    if (s.base == null) s,
];

/// The cat table (GEN-070): for every kind that stands in a place of Cats
/// mode, whether a cat can be on it. A Cats case takes its "sit" or "block"
/// from here and not from `KindSpec.sit`, the people's table, which the
/// Detective and Christmas cases keep (owner, 2026-12-04: "for cats mode
/// there should be a different rule on occupiable objects. Cats can occupy
/// very many objects e.g. tree, cat tree, bookcase maybe, etc.. but not
/// swimmingpool or bathtub for instance"; the table of
/// `output/cat_rules/proposal_2026-12-04.md` approved "As proposed").
/// The bathtub was a cat seat from 2026-12-07 (owner, problem 118) and
/// blocks a cat again since 2026-12-08, with everything holding water
/// ([waterKinds], GEN-081). The statue became a cat seat on 2026-12-07
/// (owner, problem 122).
///
/// The rule of thumb: a cat is on anything it would really climb, curl up
/// on or in; never on water, an animal, something hot or moving, or a thin
/// thing with no top. Until 2026-12-05 never on a table, desk or counter
/// where people eat or work either (a house rule); since then those are
/// furniture tops a cat climbs (GEN-073, [catKind]).
const Map<String, bool> catCanBeOn = <String, bool>{
  // People can be on it, a cat too.
  'armchair': true, 'bed': true, 'garden bench': true, 'car': true, //
  'cat bed': true, 'chair': true, 'corner bench': true, 'corner sofa': true,
  'hay bale': true, 'long bench': true, 'long rug': true,
  'long sofa': true, 'mat': true, 'picnic blanket': true, 'round rug': true,
  // The Ship's coil of rope (2026-12-04): a cat curls up on it.
  'rope coil': true,
  'seesaw': true,
  'slide': true,
  'two-seat sofa': true,
  'steps': true,
  'stool': true,
  'sunbed': true, 'swing': true, 'towel': true, 'tractor': true,
  'wagon': true, 'window seat': true,
  // The bus: a cat sits on top of it since the later evening of 2026-12-05
  // (owner: "cats can be both on ('pe') the 'vehicles'"; ruling V1, which
  // replaced "never vehicles"); until then it drove off and blocked a cat.
  'bus': true,
  // It blocks for people; a cat climbs it, sleeps on top or curls up in it.
  'apple tree': true, 'barrel': true, 'basket': true, 'big rock': true,
  'cargo pallet': true, 'cat tree': true, 'cat tunnel': true,
  'dune': true,
  'fence': true,
  'log pile': true,
  'piano': true,
  'small rock': true,
  'surfboard': true, 'tree': true,
  // The statue: a cat sits on its plinth since 2026-12-07 (owner, problem
  // 122: "Why can't cats stand on statues? I think they should be able to
  // stand on statues"); it blocked a cat until then. People stay off it.
  'statue': true,
  // Furniture tops (GEN-073; owner, 2026-12-05, "Cats climb", "Furniture
  // tops"): they block for people, a cat sits on top. A Cats case writes
  // them `block` and lists them on its `climb` line (`climbKinds` in
  // settings.dart). The bookcase, bookshelf, cardboard box, crate, trunk
  // and wardrobe were plain cat seats from 2026-12-04; the tables, desks,
  // counters, shelves, the stall and the tool bench blocked a cat too
  // until 2026-12-05 (the house rule of GEN-070, which this ruling ends).
  'bookcase': true, 'bookshelf': true, 'cardboard box': true, 'crate': true,
  'trunk': true, 'wardrobe': true, //
  'corner counter': true,
  'corner desk': true,
  'sales counter': true,
  'school desk': true,
  'kitchen worktop': true, 'long table': true, 'reception desk': true,
  'service counter': true, 'shelf': true, 'stall': true, 'small table': true,
  'tool bench': true,
  // Added the same evening (owner, 2026-12-05: "Washing machine, Locker,
  // Display case, Kiosk"); the locker stands in no Cats place.
  'display case': true, 'kiosk': true, 'washer': true,
  // The new shop and room objects (input/new26, placed on 2026-12-05;
  // the coordinator's ruling of the same evening): counters, the safe and
  // the flower stall are furniture tops; the deckchair a seat; the ship's
  // wheel and the bread oven block a cat (not furniture tops), and so
  // does the bread rack (not named in the ruling: an agent's reading).
  'bank teller counter': true, 'corner cafe counter': true,
  'flower stall': true, 'pastry case': true, 'safe': true,
  'serving counter': true, 'shop counter': true, 'deckchair': true,
  'bread oven': false, 'bread rack': false, 'ship wheel': false,
  // The cats' Home Bathroom's vanity unit, and the washstand, a table top
  // (owner, 2026-12-05, "Swap out small props").
  'vanity unit': true, 'washstand': true,
  // It blocks for people and for a cat.
  'ball basket': false, 'beach ball': false,
  'beach grass': false, 'bicycle': false, 'bin': false, 'blackboard': false,
  'bush': false, 'cargo net': false, 'chimney': false,
  'clothes rack': false, 'cow': false,
  'flower bed': false, 'food bowl': false, 'fountain': false, 'hedge': false,
  'ladder': false, 'street lamp': false,
  'palm': false, 'pig': false, 'plant': false,
  'planter': false, 'rock pool': false, 'rose bush': false,
  'scratching post': false,
  'skylight': false,
  'trough': false, 'umbrella': false,
  'volleyball net': false, 'washing line': false,
  // Anything holding water ([waterKinds], GEN-081): never a cat. The
  // bathtub was a cat seat from 2026-12-07 (problem 118, "Everyone, every
  // mode") until the owner's ruling of 2026-12-08: cats never stand on
  // anything holding water.
  'bathtub': false,
  // The Ship's anchor winch (2026-12-04): iron and chain, nothing to curl
  // up on.
  'anchor winch': false,
  // The lamps indoors (TODO 328, night of 2026-12-10): a lit lamp or candle
  // is hot and has no top to sit on; a floor lamp is a thin pole. An
  // agent's reading, open for the owner.
  'floor lamp': false, 'reading lamp': false, 'candle': false,
  // The cart, like the wagon beside it: a cat sits in it (owner,
  // 2026-12-09, the cat table `output/cat_rules/audit_2026-12-09.md`, "yes,
  // do the cat table"); it blocked a cat until then.
  'cart': true,
  // On the water (owner, 2026-12-04: "Boats and bridges allowed"): a cat
  // may be on a boat, a raft or a footbridge, and in a canoe since the
  // afternoon of 2026-12-09 (owner, R16: "Cats go in boat but not canoe
  // which doesn't make sense"; the "No canoe" of 2026-12-04, a narrow,
  // tippy boat, did not show in a picture). Not on an air mattress (claws)
  // or a swim ring, which float on the water itself, nor on a duck or in
  // the reeds.
  'boat': true, 'canoe': true, 'footbridge': true, 'raft': true,
  // The plank bridge over a stream, as the footbridge (GEN-094).
  'plank bridge': true,
  // The lifeboat, back on the Ship's Deck since 2026-12-11: as the boat.
  'lifeboat': true,
  // The objects drawn and placed on 2026-12-11 (owner, by multiple choice;
  // an agent's reading, open for the owner): the park bench a seat as the
  // bench; the long desk a furniture top as the desk (GEN-073); the bamboo
  // a thicket of canes with no top, as the bush; the waterfall water
  // ([waterKinds]).
  'park bench': true, 'long desk': true, 'bamboo': false, 'waterfall': false,
  // The kinds of the Train and the Hotel, which came to Cats mode with the
  // Vintage places on 2026-12-11 (the Steam Train, the Grand Hotel; owner,
  // by multiple choice: "Detective and Cats"). An agent's reading by the
  // rule of thumb above, open for the owner: the seats, berths and sacks a
  // cat curls up on; the suitcase and the luggage rack a top it sits on; the
  // pine tree and the fallen tree as the tree and the log; the dining table,
  // the trunk stack, the bar counter and the pool table furniture tops
  // (GEN-073); never the serving trolley (it moves), the coal heap (coal
  // dust), the diving board (out over the water, as the air mattress) or the
  // lane rope (in the water).
  'train seat': true, 'bunk berth': true, 'seat pair table': true,
  'driver seat': true, 'mail sacks': true, 'suitcase': true,
  'luggage rack': true, 'pine tree': true, 'fallen tree': true,
  'dining table': true, 'trunk stack': true, 'bar counter': true,
  'pool table': true,
  'serving trolley': false, 'coal heap': false, 'diving board': false,
  'lane rope': false,
  'air mattress': false, 'swim ring': false, 'duck': false,
  'reeds': false,
};

/// Whether a cat can be on [kind] (GEN-070): the cat table, [catCanBeOn].
/// Throws when a kind of a Cats place has no row in it, so a new kind
/// cannot slip into the Cats pack with the people's rule.
bool catSits(KindSpec kind) {
  final on =
      catCanBeOn[kind.name] ??
      (throw StateError('the cat table has no row for "${kind.name}"'));
  // GEN-081: a row that opened a water object to cats is a fault in the
  // table, not a seat.
  if (on && waterKinds.contains(kind.name)) {
    throw StateError('"${kind.name}" holds water and cannot hold a cat');
  }
  return on;
}

/// Every kind of object that holds water, in any place of any mode
/// (GEN-081; owner, 2026-12-08, of a Cats case that said "Cats can sit on
/// every object." with a bathtub in the room: "anything holding water, not
/// only the bathtub"). No cat and no find stands on one ([catSits]); the
/// cats' climbing line then names it among the objects closed to cats.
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

/// How a Cats case writes [kind] (GEN-070, GEN-073): `sit` when a cat can
/// be on it and it is not a furniture top ([KindSpec.climb]); a furniture
/// top is written `block`, as for people, and goes on the case's `climb`
/// line (`CaseDef.climb`).
({bool sit, bool climb}) catKind(KindSpec kind) {
  final on = catSits(kind);
  if (kind.climb && !on) {
    throw StateError('the furniture top "${kind.name}" blocks a cat');
  }
  return (sit: on && !kind.climb, climb: kind.climb);
}

/// The floor of each room of [catPlaces] that floors.dart does not already
/// have. The rooms of the waiting everyday places keep the floors they had
/// in more_settings.dart.
const Map<String, String> catFloorOfArea = <String, String>{
  'Stairwell': 'stone',
  'Laundry': 'tile',
  'Cellar': 'concrete',
  'Boulevard': 'cobble',
  'Bistro': 'wood',
  'Terrace': 'stone',
  'Kiosk Corner': 'path',
  'Plaza': 'stone',
  'Flower Rows': 'cobble',
  'Greenhouse': 'tile',
  'Tulip Beds': 'soil',
  'Tea Garden': 'grass',
  'Potting Shed': 'wood',
  'Canal Side': 'path',
  'Canal': 'water',
  'Cafe Room': 'wood',
  'Reading Nook': 'carpet',
  // The Fire Escape's floor until problem 108 (2026-12-05).
  'Balcony': 'metal',
  'Alley': 'cobble',
  'Back Yard': 'concrete',
  'Nap Room': 'carpet',
  'Play Room': 'carpet',
  'Roofs': 'roof_tiles',
};

/// The floors of the rooms that wait (`SettingDef.awaitedAreas`, GEN-064):
/// the Roofs wait for their roof tiles too (places spec, 4.3).
const Map<String, String> catAwaitedFloorOfArea = <String, String>{};
