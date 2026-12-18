/// The critters of the board (docs/drafts/Critters.md as the owner ruled it
/// on 2026-12-12; docs/features/BoardLife.md, section 14): which small
/// creatures each place has, where on its board each may go, how each
/// moves, and how one is startled (a piece placed on its square) or
/// tapped. Part of the board's life (`board_life.dart`, which exports it);
/// like the rest of it, plain functions of the case and the seconds.
///
/// The owner's answers (TODO.md, "Critters ... owner's answers"): critters
/// now and then (one every 20 to 40 s, gone in a few seconds); a placed
/// piece makes a critter scurry off (no game effect); a tapped critter
/// reacts a little (a hop or a flap and a tiny sound, the Sound and
/// Vibration switches respected); one and a half times life size; no
/// mouse, rat, fish or cat critter in Cats; critters hide in the rain;
/// everything at once.
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show findSetting, floorOf;
import '../engine/model.dart';
import '../engine/wording.dart' show Mode;
import 'board_life.dart';
import 'critter_feet.dart';
import 'perches.dart' show landsOn;

/// How a critter moves (docs/drafts/Critters.md 2.1).
enum CritterWay {
  /// The four creatures of 2026-12-11 (sparrow, butterfly, bee, snail),
  /// each with its own motion ([critterAt]).
  first,

  /// Comes in at one side of its free square, stops a moment (its second
  /// motion: a sniff, a peck, a look), and goes off at the other side.
  walker,

  /// Flies in, sits (its first motion), flies off (its second): the
  /// robin, as the sparrow does.
  flier,

  /// Hovers over its water square, its wings beating (the dragonfly).
  hover,

  /// Rises from its water square, plays its frames and sinks (a fish, a
  /// seal).
  swimmer,

  /// Sits on the bank beside its water, croaks, and hops off (the frog).
  leaper,

  /// Stands in the water at its shore, dipping its head (a heron).
  wader,

  /// Stays where it is (an owl on a crown, a bat under its cave's roof),
  /// its frames now and then.
  stayer,

  /// Lowers itself on a thread from the top of its square, indoors, and
  /// climbs back (the spider).
  dangler,
}

/// A creature of the board. Its drawings are `assets/art/life/`: for the
/// four first ones `<file>_f1.png`... (AI drafts of 2026-12-11), for the
/// rest `<file>_<motion>_f1.png`... (PixelLab, 2026-12-12), each motion
/// on its own canvas (32 or 48 pixels), the critter at its foot.
enum Critter {
  sparrow('bird', <(String, int)>[('', 9)], CritterWay.first),
  butterfly('butterfly', <(String, int)>[('', 5)], CritterWay.first),
  bee('bee', <(String, int)>[('', 5)], CritterWay.first),
  snail('snail', <(String, int)>[('', 9)], CritterWay.first),
  mouse(
    'mouse',
    <(String, int)>[('scurry', 4), ('sniff', 4)],
    CritterWay.walker,
    width: 18,
    seen: 29,
  ),
  kitchenBeetle(
    'kitchen_beetle',
    <(String, int)>[('scuttle', 4)],
    CritterWay.walker,
    width: 10,
    seen: 28,
  ),
  ladybird(
    'ladybird',
    <(String, int)>[('crawl', 4), ('fly', 8)],
    CritterWay.walker,
    width: 6,
    seen: 25,
    drawnLeft: true,
  ),
  spider(
    'spider',
    <(String, int)>[('dangle', 4)],
    CritterWay.dangler,
    width: 8,
    seen: 30,
  ),
  gecko(
    'gecko',
    <(String, int)>[('dash', 4), ('headbob', 4)],
    CritterWay.walker,
    width: 20,
    seen: 30,
  ),
  crab(
    'crab',
    <(String, int)>[('scuttle', 4), ('claws', 4)],
    CritterWay.walker,
    width: 14,
    seen: 30,
  ),
  seagull(
    'seagull',
    <(String, int)>[('walk', 4), ('look', 4)],
    CritterWay.walker,
    width: 20,
    seen: 38,
    // Its look turns the head left and right: slow, as a gull does (owner,
    // 2026-12-13: "turns its head left and right too fast").
    stopMs: 560,
  ),
  pigeon(
    'pigeon',
    <(String, int)>[('walk', 4), ('peck', 4)],
    CritterWay.walker,
    width: 16,
    seen: 27,
  ),
  squirrel(
    'squirrel',
    <(String, int)>[('run', 4), ('nibble', 8)],
    CritterWay.walker,
    width: 18,
    seen: 44,
  ),
  frog(
    'frog',
    <(String, int)>[('croak', 4), ('hop', 8)],
    CritterWay.leaper,
    width: 12,
    seen: 27,
  ),
  fish(
    'fish',
    <(String, int)>[('swim', 8)],
    CritterWay.swimmer,
    width: 14,
    seen: 23,
  ),
  koi(
    'koi',
    <(String, int)>[('swim', 8)],
    CritterWay.swimmer,
    width: 14,
    seen: 23,
  ),
  dragonfly(
    'dragonfly',
    <(String, int)>[('wings', 4)],
    CritterWay.hover,
    width: 16,
    seen: 30,
  ),
  hedgehog(
    'hedgehog',
    <(String, int)>[('trundle', 4), ('sniff', 4)],
    CritterWay.walker,
    width: 16,
    seen: 30,
  ),
  rabbit(
    'rabbit',
    <(String, int)>[('hop', 4), ('ears', 4)],
    CritterWay.walker,
    width: 16,
    seen: 36,
  ),
  snowHare(
    'snow_hare',
    <(String, int)>[('hop', 4), ('ears', 4)],
    CritterWay.walker,
    width: 16,
    seen: 36,
  ),
  hen(
    'hen',
    <(String, int)>[('strut', 4), ('peck', 4)],
    CritterWay.walker,
    width: 18,
    seen: 36,
  ),
  bat(
    'bat',
    <(String, int)>[('stretch', 4)],
    CritterWay.stayer,
    width: 16,
    seen: 20,
  ),
  owl(
    'owl',
    <(String, int)>[('blink', 4)],
    CritterWay.stayer,
    width: 16,
    seen: 34,
  ),
  robin(
    'robin',
    <(String, int)>[('hop', 4), ('fly', 4)],
    CritterWay.flier,
    width: 12,
    seen: 27,
  ),
  fox(
    'fox',
    <(String, int)>[('trot', 4), ('sniff', 4)],
    CritterWay.walker,
    width: 28,
    seen: 44,
  ),
  seal(
    'seal',
    <(String, int)>[('look', 8)],
    CritterWay.swimmer,
    width: 20,
    seen: 44,
  ),
  scarab(
    'scarab',
    <(String, int)>[('push', 4)],
    CritterWay.walker,
    width: 10,
    seen: 30,
  ),
  snake(
    'snake',
    <(String, int)>[('slither', 8), ('tongue', 4)],
    CritterWay.walker,
    width: 28,
    seen: 43,
  ),
  parrot(
    'parrot',
    <(String, int)>[('bob', 4), ('fly', 4)],
    CritterWay.flier,
    width: 20,
    seen: 41,
  ),
  rat(
    'rat',
    <(String, int)>[('scurry', 4), ('sniff', 4)],
    CritterWay.walker,
    width: 20,
    seen: 30,
    drawnLeft: true,
  ),
  heron(
    'heron',
    <(String, int)>[('dip', 4), ('foot', 4)],
    CritterWay.wader,
    width: 20,
    seen: 35,
  ),
  ibis(
    'ibis',
    <(String, int)>[('dip', 4), ('foot', 4)],
    CritterWay.wader,
    width: 20,
    seen: 35,
  );

  const Critter(
    this.file,
    this.motions,
    this.way, {
    this.width = 0,
    this.seen = 0,
    this.stopMs = 170,
    this.drawnLeft = false,
  });

  /// How long each frame of a walker's second motion lasts, in ms, while
  /// it stops in the middle of its square (a sniff, a peck, a look).
  final int stopMs;

  /// Whether its drawings face left (the ladybird's and the rat's, every
  /// motion): mirrored when it goes right, so that a walker always faces
  /// the way it goes (owner, 2026-12-13, on walls round 3: "the ladybird
  /// walks backwards"). The rest face right. The scarab faces left too, but
  /// pushes its ball ahead of it walking backwards, as a dung beetle does.
  final bool drawnLeft;

  /// The start of its drawings' names under `assets/art/life/`.
  final String file;

  /// Its motions in order, each with its number of frames ('' for the four
  /// first ones, whose frames have no motion in their name).
  final List<(String, int)> motions;
  final CritterWay way;

  /// How wide it is in life, in art pixels at 64 a square
  /// (docs/drafts/Critters.md 3.1), and how wide its still drawing's
  /// visible part is, in its own pixels: together they give its size on
  /// the board ([pixel]). 0 for the four first ones.
  final int width;
  final int seen;

  /// How many times life size the critters are drawn (owner, 2026-12-12,
  /// on the draft's Q12: "B. One and a half times that, easier to see on a
  /// phone").
  static const double lifeSize = 1.5;

  /// One pixel of its drawings on the board, in squares: one and a half
  /// times its width in life ([lifeSize]) over its drawing's visible
  /// width; for the four first ones, drawn on canvases of half a square,
  /// a 64th.
  double get pixel =>
      seen == 0 ? 1 / (2 * gridArt) : lifeSize * width / 64 / seen;

  /// All its frames, every motion's in order.
  int get frames => motions.fold<int>(0, (int n, (String, int) m) => n + m.$2);

  /// The first frame of motion [m] among [frames].
  int startOf(int m) {
    var n = 0;
    for (var i = 0; i < m && i < motions.length; i++) {
      n += motions[i].$2;
    }
    return n;
  }

  /// Frame [k] (looping) of motion [m], as a number among [frames].
  int frameOf(int m, int k) {
    final motion = m.clamp(0, motions.length - 1);
    return startOf(motion) + k % motions[motion].$2;
  }

  /// The motion that frame [n] (from 0, among [frames]) belongs to.
  int motionOf(int n) {
    var k = n;
    for (var m = 0; m < motions.length; m++) {
      if (k < motions[m].$2) return m;
      k -= motions[m].$2;
    }
    return 0;
  }

  /// The drawing of frame [n] (from 0, among [frames]) under `assets/art/`.
  String drawing(int n) {
    var k = n;
    for (final (name, count) in motions) {
      if (k < count) {
        return name.isEmpty
            ? 'life/${file}_f${k + 1}'
            : 'life/${file}_${name}_f${k + 1}';
      }
      k -= count;
    }
    return 'life/${file}_f1';
  }

  /// Taller than a third of a square: never in the square above a head
  /// either (the sparrow's rule, docs/drafts/Critters.md 0).
  bool get tall => switch (this) {
    sparrow || robin || owl || heron || ibis || parrot || seagull => true,
    _ => false,
  };

  /// Never in a Cats case (owner, 2026-12-12: "no mouse, rat, fish or cat
  /// critters in Cats"; the cats' mouse and fish are finds).
  bool get notInCats => switch (this) {
    mouse || rat || fish || koi => true,
    _ => false,
  };

  /// Still out in a shower (docs/drafts/Critters.md Q11, A: "the frog,
  /// the snail, the duck and the hen stay"); every other critter in the
  /// open hides.
  bool get outInRain => switch (this) {
    frog || snail || hen => true,
    _ => false,
  };

  /// Still out in falling snow (docs/drafts/Critters.md 2.2: "in the snow
  /// only the robin, the hare, the fox, the squirrel and the seal come").
  bool get outInSnow => switch (this) {
    robin || snowHare || fox || squirrel || seal => true,
    _ => false,
  };
}

/// How often a critter comes, by the draft's words (docs/drafts/Critters.md
/// 2.3): common 3, now and then 1, rare a quarter, and a rare one at most
/// once every [rareGap] seconds a board.
const double common = 3;
const double nowAndThen = 1;
const double rare = 0.25;
const double rareGap = 180;

/// One line of a place's critters: who, in which areas (by name), how
/// often.
typedef CritterLine = (Critter, List<String>, double);

/// The critters of each place, by its id (a copy in another period takes
/// its base's: `train_vintage` the Train's), from docs/drafts/Critters.md
/// section 1 with the areas the places have today. The sparrow, the
/// butterfly, the bee and the snail come as before wherever their plants
/// and floors are ([LifePlan]); the robin takes the sparrow's crowns on a
/// snowy floor. Not built yet: the ants (by code), the History places
/// (the scarab, the snake, the parrot, the rat, the koi and the ibis are
/// drawn and wait for them).
const Map<String, List<CritterLine>>
critterPlaces = <String, List<CritterLine>>{
  'home': <CritterLine>[
    (Critter.hedgehog, <String>['Garden'], nowAndThen),
    (Critter.ladybird, <String>['Garden'], common),
    (Critter.mouse, <String>['Garage', 'Hall'], rare),
    (Critter.kitchenBeetle, <String>['Kitchen'], rare),
  ],
  'home_cat': <CritterLine>[
    (Critter.ladybird, <String>['Garden'], common),
    (Critter.hedgehog, <String>['Garden'], nowAndThen),
    (Critter.spider, <String>['Garage'], rare),
  ],
  'beach': <CritterLine>[
    (Critter.crab, <String>['Sand', 'Rocks'], common),
    (Critter.gecko, <String>['Rocks', 'Dunes'], nowAndThen),
    (Critter.seagull, <String>['Pier', 'Sand'], common),
    (Critter.fish, <String>['Sea'], nowAndThen),
  ],
  'forest': <CritterLine>[
    (Critter.squirrel, <String>['Pines', 'Clearing'], common),
    (Critter.owl, <String>['Pines'], rare),
    (Critter.frog, <String>['Stream', 'Lake'], nowAndThen),
    (Critter.dragonfly, <String>['Lake'], nowAndThen),
    (Critter.bat, <String>['Cave'], rare),
  ],
  'city': <CritterLine>[
    (Critter.pigeon, <String>['Square', 'Street'], common),
    (Critter.ladybird, <String>['Park'], nowAndThen),
  ],
  'farm': <CritterLine>[
    (Critter.hen, <String>['Yard'], common),
    (Critter.mouse, <String>['Barn'], nowAndThen),
    (Critter.rabbit, <String>['Field', 'Orchard'], nowAndThen),
    (Critter.hedgehog, <String>['Orchard'], rare),
    (Critter.frog, <String>['Pond', 'Stream'], nowAndThen),
    (Critter.dragonfly, <String>['Pond'], nowAndThen),
  ],
  'farm_cat': <CritterLine>[
    (Critter.hen, <String>['Yard'], common),
    (Critter.rabbit, <String>['Field', 'Orchard'], nowAndThen),
    (Critter.hedgehog, <String>['Orchard'], nowAndThen),
    (Critter.frog, <String>['Pond', 'Stream'], nowAndThen),
    (Critter.dragonfly, <String>['Pond'], nowAndThen),
  ],
  'school': <CritterLine>[
    (Critter.ladybird, <String>['Yard'], common),
    (Critter.pigeon, <String>['Yard'], nowAndThen),
  ],
  'train': <CritterLine>[
    (
      Critter.pigeon,
      <String>['Platform 1', 'Platform 2', 'Platform 3', 'Forecourt'],
      common,
    ),
    (Critter.mouse, <String>['Parcels', 'Baggage Van'], rare),
  ],
  'ship': <CritterLine>[
    (Critter.seagull, <String>['Deck', 'Bow'], common),
    (Critter.mouse, <String>['Hold'], rare),
  ],
  'camp': <CritterLine>[
    (Critter.squirrel, <String>['Woods'], common),
    (Critter.frog, <String>['Lake'], nowAndThen),
    (Critter.fish, <String>['Lake'], nowAndThen),
    (Critter.dragonfly, <String>['Lake'], nowAndThen),
  ],
  'hotel': <CritterLine>[
    (Critter.ladybird, <String>['Garden'], common),
    (Critter.dragonfly, <String>['Pool'], nowAndThen),
  ],
  'park': <CritterLine>[
    (Critter.squirrel, <String>['Lawn', 'Rose Garden'], common),
    (Critter.frog, <String>['Pond', 'Stream'], nowAndThen),
    (Critter.fish, <String>['Pond'], rare),
    (Critter.dragonfly, <String>['Pond', 'Stream'], nowAndThen),
    (Critter.heron, <String>['Pond'], rare),
    (Critter.pigeon, <String>['Path'], common),
  ],
  'museum': <CritterLine>[
    (Critter.ladybird, <String>['Garden'], nowAndThen),
    (Critter.mouse, <String>['Hall', 'Dino Room'], rare),
  ],
  'flowers': <CritterLine>[
    (Critter.ladybird, <String>['Tulip Beds', 'Greenhouse'], common),
    (Critter.dragonfly, <String>['Canal'], nowAndThen),
    (Critter.frog, <String>['Canal'], nowAndThen),
    (Critter.pigeon, <String>['Canal Side'], nowAndThen),
  ],
  'paris': <CritterLine>[
    (Critter.pigeon, <String>['Plaza', 'Boulevard', 'Kiosk Corner'], common),
  ],
  'flats': <CritterLine>[
    (Critter.pigeon, <String>['Roof Terrace'], common),
    (Critter.ladybird, <String>['Courtyard'], nowAndThen),
    (Critter.spider, <String>['Basement', 'Wine Cellar'], rare),
  ],
  'catcafe': <CritterLine>[
    (Critter.ladybird, <String>['Garden'], common),
  ],
  'rooftops': <CritterLine>[
    (Critter.pigeon, <String>['Roofs', 'Balcony'], common),
    (Critter.seagull, <String>['Roofs'], rare),
  ],
  'cabin': <CritterLine>[
    (Critter.robin, <String>['Snowy Yard', 'Porch'], common),
    (Critter.snowHare, <String>['Snowy Yard'], nowAndThen),
    (Critter.mouse, <String>['Pantry'], nowAndThen),
  ],
  'workshop': <CritterLine>[
    (Critter.mouse, <String>['Store Room', 'Toy Bench'], nowAndThen),
    (Critter.robin, <String>['Loading Bay'], common),
  ],
  'stable': <CritterLine>[
    (Critter.mouse, <String>['Hay Loft', 'Stalls'], nowAndThen),
    (Critter.robin, <String>['Paddock'], common),
    (Critter.owl, <String>['Pine Wood'], rare),
    (Critter.fox, <String>['Pine Wood', 'Paddock'], rare),
    (Critter.snowHare, <String>['Pine Wood'], nowAndThen),
  ],
  'village': <CritterLine>[
    (Critter.robin, <String>['Square', 'Snowy Lane'], common),
    (Critter.pigeon, <String>['Market'], nowAndThen),
    (Critter.mouse, <String>['Post Office'], rare),
  ],
  'wintertown': <CritterLine>[
    (Critter.robin, <String>['Clock Square', 'Snowy Park'], common),
    (Critter.pigeon, <String>['Christmas Market', 'Clock Square'], nowAndThen),
    (Critter.squirrel, <String>['Snowy Park'], nowAndThen),
  ],
  'wintercity': <CritterLine>[
    (Critter.pigeon, <String>['Avenue', 'Bus Stop'], common),
    (Critter.robin, <String>['Rooftop Garden'], common),
  ],
  'ski': <CritterLine>[
    (Critter.snowHare, <String>['Pine Forest', 'Piste'], nowAndThen),
    (Critter.fox, <String>['Pine Forest'], rare),
    (Critter.robin, <String>['Sun Terrace'], common),
  ],
  'frozenlake': <CritterLine>[
    (Critter.seal, <String>['Open Ice'], rare),
    (Critter.fox, <String>['Shore', 'Pine Point'], rare),
    (Critter.robin, <String>['Jetty', 'Shore'], common),
    (Critter.snowHare, <String>['Pine Point'], nowAndThen),
  ],
  'grandma': <CritterLine>[
    (Critter.robin, <String>['Snowy Garden'], common),
    (Critter.mouse, <String>['Kitchen'], nowAndThen),
  ],
  'snowtrain': <CritterLine>[
    (
      Critter.robin,
      <String>['Garden', 'Platform 1', 'Platform 2', 'Platform 3'],
      common,
    ),
    (
      Critter.pigeon,
      <String>['Platform 1', 'Platform 2', 'Platform 3', 'Forecourt'],
      nowAndThen,
    ),
    (Critter.mouse, <String>['Parcels'], rare),
  ],
  'winterpark': <CritterLine>[
    (Critter.robin, <String>['Snowy Lawn', 'Playground'], common),
    (Critter.squirrel, <String>['Snowy Lawn', 'Snowy Path'], nowAndThen),
    (Critter.snowHare, <String>['Sledge Hill'], nowAndThen),
  ],
  'school_xmas': <CritterLine>[
    (Critter.robin, <String>['Snowy Yard'], common),
  ],
};

/// The critters of the place [setting] in [mode]: its own lines
/// ([critterPlaces]), or its base's for a copy in another period, less
/// those Cats may not have ([Critter.notInCats]).
List<CritterLine> critterLinesOf(String setting, Mode mode) {
  final own =
      critterPlaces[setting] ??
      critterPlaces[findSetting(setting)?.base ?? ''] ??
      const <CritterLine>[];
  return <CritterLine>[
    for (final line in own)
      if (mode != Mode.cat || !line.$1.notInCats) line,
  ];
}

/// Whether a critter may stand on [square] of [c]: no object covers it,
/// and none stands on the square below it, whose drawing reaches up into
/// it or meets its foot (owner, 2026-12-12, input/bird_hover.png: "Bird
/// seems to hover above that bush": a critter at the foot of the square
/// just above a hedge read as floating over it). A long object covers
/// every square it spans; a person is kept off at draw time (the board's
/// `blocked`, [critterFrames]).
bool critterRoom(CaseDef c, int square) {
  final x = c.cells[square];
  if (x.kind >= 0) return false;
  final grid = c.grids[x.grid];
  if (x.row + 1 >= grid.rows) return true;
  final below = grid.cellAt[x.row + 1][x.col];
  return below < 0 || c.cells[below].kind < 0;
}

/// The squares of the areas [names] on grid [gridIndex] of [c] where
/// [kind] may come, by its way (never where an object's drawing is,
/// [critterRoom], but the owl's crown and the seal's ice hole): a free square (no object) of a dry floor
/// for a walker, a flier, a stayer under a roof or a dangler; a free
/// water square for a swimmer or a hover; a water square at the shore for
/// a wader; a free land square beside the water for a leaper; a tree's
/// crown for an owl; an ice hole for the seal on ice.
List<int> critterSquares(
  CaseDef c,
  int gridIndex,
  Critter kind,
  List<String> names,
) {
  final grid = c.grids[gridIndex];
  String? floor(int i) => floorOf(c.areas[c.cells[i].area].name, c.setting);
  bool wet(int i) => floor(i) == 'water';
  bool named(int i) => names.contains(c.areas[c.cells[i].area].name);
  bool free(int i) => critterRoom(c, i);
  String? kindAt(int i) =>
      c.cells[i].kind < 0 ? null : c.kinds[c.cells[i].kind].name;
  Iterable<int> around(int i) sync* {
    final x = c.cells[i];
    for (final (dr, dk) in const <(int, int)>[
      (0, 1),
      (0, -1),
      (1, 0),
      (-1, 0),
    ]) {
      final r = x.row + dr;
      final k = x.col + dk;
      if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) continue;
      final at = grid.cellAt[r][k];
      if (at >= 0) yield at;
    }
  }

  final mine = <int>[
    for (final x in c.cells)
      if (x.grid == gridIndex && named(x.index)) x.index,
  ];
  switch (kind.way) {
    case CritterWay.swimmer:
      return <int>[
        for (final i in mine)
          if ((wet(i) && free(i)) || kindAt(i) == 'ice hole') i,
      ];
    case CritterWay.hover:
      return <int>[
        for (final i in mine)
          if (wet(i) && free(i)) i,
      ];
    case CritterWay.wader:
      return <int>[
        for (final i in mine)
          if (wet(i) && free(i) && around(i).any((int n) => !wet(n))) i,
      ];
    case CritterWay.leaper:
      // The bank: a free dry square of another area beside the water.
      return <int>{
        for (final i in mine)
          if (wet(i))
            for (final n in around(i))
              if (!wet(n) && free(n) && floor(n) != 'ice') n,
      }.toList()..sort();
    case CritterWay.stayer when kind == Critter.owl:
      // On a crown with a perch (owner, 2026-12-13 morning; perches.dart).
      return <int>[
        for (final i in mine)
          if (kindAt(i) case final String k when landsOn(Critter.owl, k)) i,
      ];
    case CritterWay.first ||
        CritterWay.walker ||
        CritterWay.flier ||
        CritterWay.stayer ||
        CritterWay.dangler:
      return <int>[
        for (final i in mine)
          if (free(i) && !wet(i) && floor(i) != 'ice') i,
      ];
  }
}

/// How long a critter stays, in seconds: a few (owner, 2026-12-12: "gone
/// in a few seconds"), from [stayLeast] to [stayLeast] + [staySpread].
const double stayLeast = 4;
const double staySpread = 3;

/// How far apart two critters come, start to start, in seconds (owner,
/// 2026-12-12: "one every 20-40 s").
const double comeLeast = 20;
const double comeSpread = 20;

/// The visits of a board's critters: one at a time, a new one every
/// [comeLeast] to [comeLeast] + [comeSpread] seconds, staying a few
/// ([stayLeast]); each picked among [lines] (a critter, its squares and
/// how often it comes) by its weight, a rare one at most once every
/// [rareGap] seconds; none whose time meets a fall of [weather] when it
/// hides from it ([Critter.outInRain], [Critter.outInSnow]) and stands in
/// the open ([open]). Two hours of visits, from [seed].
List<(LifeSpot, double, double)> critterVisits(
  List<(Critter, List<LifeSpot>, double)> lines,
  int seed, {
  WeatherPlan? weather,
  bool Function(int square)? open,
}) {
  final out = <(LifeSpot, double, double)>[];
  final usable = <(Critter, List<LifeSpot>, double)>[
    for (final l in lines)
      if (l.$2.isNotEmpty && l.$3 > 0) l,
  ];
  if (usable.isEmpty) return out;
  var lastRare = -rareGap;
  var at = comeLeast + comeSpread * unitOf(mix(seed, 0xC0));
  for (var n = 0; at < 7200; n++) {
    final h = mix(seed, 0xC1 + n * 7);
    final stay = stayLeast + staySpread * unitOf(mix(h, 1));
    final choices = <(Critter, List<LifeSpot>, double)>[
      for (final l in usable)
        if (l.$3 > rare || at - lastRare >= rareGap) l,
    ];
    if (choices.isNotEmpty) {
      final total = choices.fold<double>(0, (double s, l) => s + l.$3);
      var pick = unitOf(mix(h, 2)) * total;
      var line = choices.last;
      for (final l in choices) {
        if (pick < l.$3) {
          line = l;
          break;
        }
        pick -= l.$3;
      }
      final spot = line.$2[mix(h, 3) % line.$2.length];
      final hides = switch (weather?.kind) {
        Weather.rain => !line.$1.outInRain,
        Weather.snow => !line.$1.outInSnow,
        _ => false,
      };
      final outside = open?.call(spot.square) ?? true;
      final wet =
          hides &&
          outside &&
          weather!.spells.any((s) => s.$1 < at + stay && s.$2 > at);
      if (!wet) {
        out.add((spot, at, at + stay));
        if (line.$3 <= rare) lastRare = at;
      }
    }
    at += comeLeast + comeSpread * unitOf(mix(h, 4));
  }
  return out;
}

/// The lines of the critters of grid [gridIndex] of [c] in [mode]: each
/// critter of the place's list with its squares, and the four first
/// creatures at their plants and floors ([firstSpots], from
/// `LifePlan.of`), the robin taking the sparrow's crowns on a snowy floor.
List<(Critter, List<LifeSpot>, double)> critterLines(
  CaseDef c,
  int gridIndex,
  Mode mode,
  List<LifeSpot> firstSpots,
) {
  final lines = <(Critter, List<LifeSpot>, double)>[];
  bool snowy(int area) {
    final f = floorOf(c.areas[area].name, c.setting) ?? '';
    return f == 'ice' || f.contains('snow');
  }

  final robins = <LifeSpot>[];
  final byKind = <Critter, List<LifeSpot>>{};
  for (final s in firstSpots) {
    if (s.kind == Critter.sparrow && snowy(s.area)) {
      robins.add((kind: Critter.robin, square: s.square, area: s.area));
    } else {
      (byKind[s.kind] ??= <LifeSpot>[]).add(s);
    }
  }
  for (final MapEntry(key: kind, value: spots) in byKind.entries) {
    lines.add((kind, spots, kind == Critter.snail ? nowAndThen : common));
  }
  if (robins.isNotEmpty) lines.add((Critter.robin, robins, nowAndThen));
  for (final (kind, names, weight) in critterLinesOf(c.setting, mode)) {
    final squares = critterSquares(c, gridIndex, kind, names);
    lines.add((
      kind,
      <LifeSpot>[
        for (final i in squares) (kind: kind, square: i, area: c.cells[i].area),
      ],
      weight,
    ));
  }
  return lines;
}

/// How long a startled critter takes to get away, in seconds (a piece
/// placed on its square: owner, 2026-12-12, "a placed piece makes a
/// critter scurry away").
const double scurryTime = 0.5;

/// How long a tapped critter's hop or flap lasts, in seconds, and how high
/// it hops, in art pixels of 32 (owner, 2026-12-12: "a tapped critter
/// reacts a little (a hop or flap ...)").
const double tapTime = 0.45;
const double tapHop = 3;

/// A critter of the board at [age] seconds into its visit with [left] to
/// go: the four first ones as before ([critterAt]), the rest by their way.
/// [scared]: seconds since a piece was placed on its square (it scurries
/// off, [scurryTime], then is gone: null alpha 0); [tapped]: seconds since
/// it was tapped (a hop or a flap, [tapTime]).
CritterAt critterNow(
  LifeSpot spot,
  double age,
  double left, {
  double? scared,
  double? tapped,
  Offset? perch,
}) {
  var at = spot.kind.way == CritterWay.first
      ? critterAt(spot, age, left, perch)
      : _moving(spot, age, left, perch);
  if (tapped != null && tapped >= 0 && tapped < tapTime) {
    final u = tapped / tapTime;
    final hop = tapHop * math.sin(math.pi * u);
    final k = spot.kind;
    // A flier flaps (its flying frames), anything else hops on the spot.
    final frame = switch (k.way) {
      CritterWay.flier => k.frameOf(1, (tapped / 0.08).floor()),
      CritterWay.first when k == Critter.sparrow =>
        1 + (tapped / 0.08).floor() % 5,
      _ => at.frame,
    };
    at = _with(at, frame: frame, foot: at.foot - Offset(0, hop));
  }
  if (scared != null && scared >= 0) {
    if (scared >= scurryTime) return _with(at, alpha: 0);
    final u = scared / scurryTime;
    final k = spot.kind;
    // The way it faces: off the way it walked.
    final away = at.flip != k.drawnLeft ? -1.0 : 1.0;
    final by = switch (k.way) {
      // Up and off for what flies; a quick dash off its square for the
      // rest; under the water for a swimmer.
      CritterWay.first when k != Critter.snail => Offset(
        away * 24 * u,
        -28 * u,
      ),
      CritterWay.flier || CritterWay.hover => Offset(away * 24 * u, -28 * u),
      CritterWay.swimmer || CritterWay.wader => Offset(0, 4 * u),
      CritterWay.stayer || CritterWay.dangler => Offset(0, -10 * u),
      _ => Offset(away * 32 * u * u + away * 8 * u, 0),
    };
    final frame = k.way == CritterWay.walker
        ? k.frameOf(0, (scared / 0.06).floor())
        : at.frame;
    at = _with(at, frame: frame, foot: at.foot + by, alpha: at.alpha * (1 - u));
  }
  return at;
}

CritterAt _with(CritterAt a, {int? frame, Offset? foot, double? alpha}) => (
  kind: a.kind,
  square: a.square,
  frame: frame ?? a.frame,
  foot: foot ?? a.foot,
  flip: a.flip,
  alpha: alpha ?? a.alpha,
);

/// A critter of the PixelLab set at [age] into its visit with [left] to go
/// ([critterNow]): its foot in art pixels of 32 from its square's top
/// left. Each faces right as drawn and is mirrored when it goes left.
CritterAt _moving(LifeSpot spot, double age, double left, [Offset? perch]) {
  final k = spot.kind;
  final s = spot.square;
  final whole = age + left;
  final fade = math.min(1.0, math.min(age, left) / 0.35);
  CritterAt at(int frame, Offset foot, bool flip, double alpha) => (
    kind: k,
    square: s,
    frame: frame,
    foot: foot,
    flip: flip,
    alpha: alpha.clamp(0.0, 1.0),
  );
  int loop(int m, double ms) => k.frameOf(m, (age * 1000 / ms).floor());
  switch (k.way) {
    case CritterWay.walker:
      // In at one side, a stop in the middle, off at the other.
      final leftward = mix(s, (whole * 1000).round()).isOdd;
      final walk = math.min(1.6, whole * 0.3);
      final (x, walking) = age < walk
          ? (16 - 12 * (1 - age / walk), true)
          : left < walk
          ? (16 + 12 * (1 - left / walk), true)
          : (16.0, false);
      final frame = walking || k.motions.length < 2
          ? loop(0, 110)
          : loop(1, k.stopMs.toDouble());
      final dx = leftward ? 32 - x : x;
      return at(frame, Offset(dx, walkerGround), leftward != k.drawnLeft, fade);
    case CritterWay.flier:
      // As the sparrow: flies in (its second motion), sits (its first),
      // flies off; mirrored to face the way it flies. On an object, on its
      // perch.
      final x = perch?.dx ?? 16.0 + mix(s, 0x5A) % 9 - 4;
      final sit = perch?.dy ?? 28.0;
      final flying = math.max(flightTime - age, flightTime - left);
      if (flying > 0) {
        final u = flying / flightTime;
        final off = u * u * flightReach;
        final arriving = age < left;
        final visit = mix(s, (whole * 1000).round());
        final fromRight = (arriving ? visit : visit >> 3).isEven;
        final side = fromRight ? 1.0 : -1.0;
        return at(
          loop(1, 90),
          Offset(x + side * off, sit - off),
          arriving == fromRight,
          1,
        );
      }
      return at(loop(0, 220), Offset(x, sit), false, 1);
    case CritterWay.hover:
      final tick = (age / 0.09).floor();
      final x =
          16.0 + 6 * math.sin(2 * math.pi * age / 3) + mix(s, tick) % 3 - 1;
      final y = 18.0 + mix(s, tick + 7) % 3 - 1 - (1 - fade) * 20;
      return at(
        loop(0, 60),
        Offset(x, y),
        math.cos(2 * math.pi * age / 3) < 0,
        1,
      );
    case CritterWay.swimmer:
      // Up from the water, its frames once through over the visit, down.
      final n = k.motions.first.$2;
      final frame = k.frameOf(0, ((age / whole) * n).floor().clamp(0, n - 1));
      return at(frame, const Offset(16, 26), mix(s, 0xF5).isOdd, fade);
    case CritterWay.leaper:
      // Croaks on the bank, then hops off (its second motion) at the end.
      final hop = math.min(1.0, whole * 0.3);
      if (left < hop) {
        final n = k.motions[1].$2;
        final frame = k.frameOf(
          1,
          ((1 - left / hop) * n).floor().clamp(0, n - 1),
        );
        return at(frame, const Offset(16, 28), mix(s, 0xF6).isOdd, fade);
      }
      return at(loop(0, 200), const Offset(16, 28), mix(s, 0xF6).isOdd, fade);
    case CritterWay.wader:
      final m = (age / 2).floor().isEven ? 0 : 1;
      return at(loop(m, 220), const Offset(16, 27), mix(s, 0xF7).isOdd, fade);
    case CritterWay.stayer:
      // Its frames now and then (a blink, a stretch), else its first.
      final local = age % 2.5;
      final frame = local < 0.8 ? loop(0, 200) : k.frameOf(0, 0);
      // The bat hangs from its square's top; the owl sits on its crown.
      final y = k == Critter.bat ? 32 * k.pixel * 32 : 12.0;
      return at(frame, perch ?? Offset(16, y), false, fade);
    case CritterWay.dangler:
      // Down on its thread from the top of the square and back up.
      final drop = math.min(1.0, math.min(age, left) / 1.2);
      final y = 4 + drop * 10 + 32 * k.pixel * 32 * 0.5;
      return at(loop(0, 180), Offset(16, y), false, 1);
    case CritterWay.first:
      return critterAt(spot, age, left, perch);
  }
}

/// What a board remembers of its critters between its frames: which were
/// seen, when a piece startled each, when each was tapped, by its visit's
/// number. Kept per case and grid ([of]); forgotten when the board's
/// seconds start again.
class CritterStir {
  CritterStir._();

  static final Map<String, CritterStir> _boards = <String, CritterStir>{};

  /// The memory of grid [gridIndex] of the case [caseId].
  static CritterStir of(String caseId, int gridIndex) =>
      _boards.putIfAbsent('$caseId:$gridIndex', CritterStir._);

  /// Forgets every board (a test's start).
  static void reset() => _boards.clear();

  final Set<int> seen = <int>{};
  final Map<int, double> scared = <int, double>{};
  final Map<int, double> tapped = <int, double>{};
  double _last = 0;

  /// Moves the memory to [t]: earlier than the last time asked, the board
  /// came alive again, and all is forgotten.
  void at(double t) {
    if (t + 0.5 < _last) {
      seen.clear();
      scared.clear();
      tapped.clear();
    }
    _last = t;
  }
}

/// Where a critter is drawn: its drawing's box on the board, for the
/// critter [c] on the square [square] whose drawing is
/// [w] by [h] pixels, on squares of [cell] logical pixels. A frame on the
/// ground is lowered by its empty rows ([critterPlant]), so its lowest
/// pixels stand on its foot (APP-UX-077).
Rect critterBox(CritterAt c, Rect square, double cell, int w, int h) {
  final p = cell / gridArt;
  final foot = square.topLeft + c.foot * p;
  final unit = c.kind.pixel * cell;
  final plant = critterPlant(c, w, h);
  return Rect.fromLTWH(
    foot.dx - w * unit / 2,
    foot.dy - (h - plant) * unit,
    w * unit,
    h * unit,
  );
}

/// Where a walker's feet are on its square, in art pixels of 32 from its
/// top: the middle of the square, a little low (owner, 2026-12-14, R26-2:
/// "walk in the middle of the square"; 29, its foot on the square's bottom
/// edge, until then, where the wall in front of it drew over it).
const double walkerGround = 22;

/// The crawlers drawn from straight above, lying on the ground with their
/// whole body ([critterShadow]).
const Set<Critter> seenFromAbove = <Critter>{
  Critter.gecko,
  Critter.crab,
  Critter.ladybird,
  Critter.spider,
};

/// How dark a critter's shadow on the ground is at its middle, and a
/// sitting bird's (a faint one): owner, 2026-12-12, with the hovering bird
/// ("Bird seems to hover above that bush"): the critters on the ground
/// stand on it like the objects, which cast theirs (`shadowAlpha`,
/// board_objects.dart).
const double critterShadowAlpha = 0.3;
const double flierShadowAlpha = 0.12;

/// The box of the opaque pixels of the frame of [c] ([critterFeet]), its
/// drawing [w] by [h]: the whole drawing when the table has no such frame.
(int, int, int, int) critterFeetBox(CritterAt c, int w, int h) =>
    critterFeet[c.kind.drawing(c.frame)] ?? (0, 0, w, h);

/// Whether the frame of [c] is in the air (APP-UX-077, owner, 2026-12-18:
/// "no shadow for flyers"): the butterfly, the bee and the dragonfly
/// always; the sparrow but sitting (its first frame); a robin or a parrot
/// flying (its second motion); the ladybird's flight; the frog's hop off
/// the ground (lower than its hop's first frame by more than a pixel).
bool critterInAir(CritterAt c, int w, int h) {
  final k = c.kind;
  return switch (k) {
    Critter.butterfly || Critter.bee || Critter.dragonfly => true,
    Critter.sparrow => c.frame != 0,
    Critter.ladybird => k.motionOf(c.frame) == 1,
    _ when k.way == CritterWay.flier => k.motionOf(c.frame) == 1,
    _ when k.way == CritterWay.leaper =>
      _gap(c, w, h) > _gap(_first(c), w, h) + 1,
    _ => false,
  };
}

/// Whether [c] stands on the ground or on a perch and casts a shadow there
/// (APP-UX-077): the walkers, the frog, the snail and the sitting birds
/// (the sparrow, the robin, the parrot), but in the air ([critterInAir]).
/// The swimmers (their ripples), the waders (in the water), the stayers
/// (the owl on its crown, the bat hanging) and the hanging spider cast
/// none.
bool critterGrounded(CritterAt c, int w, int h) {
  final k = c.kind;
  final casts = switch (k.way) {
    CritterWay.walker || CritterWay.leaper || CritterWay.flier => true,
    CritterWay.first => k == Critter.snail || k == Critter.sparrow,
    _ => false,
  };
  return casts && !critterInAir(c, w, h);
}

int _gap(CritterAt c, int w, int h) => h - critterFeetBox(c, w, h).$4;

CritterAt _first(CritterAt c) => (
  kind: c.kind,
  square: c.square,
  frame: c.kind.startOf(c.kind.motionOf(c.frame)),
  foot: c.foot,
  flip: c.flip,
  alpha: c.alpha,
);

/// How many of its own pixels the frame of [c] is lowered by, so that its
/// lowest opaque pixels stand on its foot (APP-UX-077; until 2026-12-18 the
/// drawing's bottom edge stood there, and the empty rows under a frame's
/// feet, up to seven of the mouse's, left it floating over its shadow): a
/// frame on the ground by its own empty rows; the frog by its motion's
/// first frame's, so that its hop rises from the ground; one in the air or
/// with no shadow not at all.
int critterPlant(CritterAt c, int w, int h) {
  if (!critterGrounded(c, w, h)) {
    return c.kind.way == CritterWay.leaper ? _gap(_first(c), w, h) : 0;
  }
  return c.kind.way == CritterWay.leaper
      ? _gap(_first(c), w, h)
      : _gap(c, w, h);
}

/// The soft shadow of critter [c] on the square [square] (squares of
/// [cell] logical pixels), its drawing [w] by [h] pixels: the oval it lies
/// in and how dark it is at its middle; null for one with none
/// ([critterGrounded]). APP-UX-077 (owner, 2026-12-18, the mouse in the
/// Hall: "the mouse shadow is too far under the mouse so the mouse looks
/// like it's floating"): its middle on the bottom edge of the frame's
/// lowest opaque pixels, so its upper half lies under them and touches
/// them, and across the middle of its drawn body; a sitting bird's faint.
///
/// A crawler drawn from above ([seenFromAbove]: the gecko, the crab, the
/// ladybird) lies on the ground with its whole body: its shadow under the
/// middle of its body, a little low, as wide as most of it (owner,
/// 2026-12-14, input/cafe_window_lizard.png: "The lizard critter has its
/// shadow too far apart from it so it seems as if it's floating").
(Rect, double)? critterShadow(
  CritterAt c,
  Rect square,
  double cell,
  int w,
  int h,
) {
  if (!critterGrounded(c, w, h)) return null;
  final k = c.kind;
  final bird = k.way == CritterWay.flier || k == Critter.sparrow;
  final alpha = (bird ? flierShadowAlpha : critterShadowAlpha) * c.alpha;
  if (alpha <= 0) return null;
  final p = cell / gridArt;
  final unit = k.pixel * cell;
  final dest = critterBox(c, square, cell, w, h);
  final (l, t, r, b) = critterFeetBox(c, w, h);
  final mid = (l + r) / 2;
  final x = dest.left + (c.flip ? w - mid : mid) * unit;
  final above = seenFromAbove.contains(k);
  final width = math.max((r - l) * unit * (above ? 0.8 : 0.7), 4 * p);
  final height = math.max(width * (above ? 0.5 : 0.3), 1.5 * p);
  final y = above
      ? dest.top + (t + (b - t) * 0.58) * unit
      : dest.top + b * unit;
  return (
    Rect.fromCenter(center: Offset(x, y), width: width, height: height),
    alpha,
  );
}

/// The square of [c] that a critter's foot lies in, [foot] in art pixels
/// of 32 from the top left of [square] (a perch on a crown in the square
/// above): a foot on an edge of its square is in it. Null off the grid.
int? footSquareOf(CaseDef c, int square, Offset foot) {
  final x = c.cells[square];
  final grid = c.grids[x.grid];
  int step(double v) => v < 0
      ? (v / gridArt).floor()
      : v > gridArt
      ? ((v - 0.001) / gridArt).floor()
      : 0;
  final r = x.row + step(foot.dy);
  final k = x.col + step(foot.dx);
  if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return null;
  final at = grid.cellAt[r][k];
  return at < 0 ? null : at;
}

/// Where the perching critter of a visit (its number and its spot) lands:
/// `at` its foot in art pixels of 32 from its square's top left (null: its
/// own way, on the ground); `skip` true when it would land on an object with
/// no perch, and does not come (owner, 2026-12-13 morning; `perches.dart`).
typedef PerchFinder = ({bool skip, Offset? at}) Function(
  int visit,
  LifeSpot spot,
);

/// The critters of [plan] at [t] as they are drawn: each visit's number,
/// the critter and its drawing, once [stir] has been told what [blocked]
/// says now (a critter seen whose square is newly blocked is startled: it
/// scurries off; one never seen there does not come). A perching critter
/// on an object lands where [perch] says, or does not come.
///
/// Never on a placed person (owner, 2026-12-13: "critters should not
/// appear in squares which have characters placed in them"): besides its
/// own square, the square its resting foot lies in ([footSquare]: a perch
/// on a crown in the square above, a bat under the square's top) is asked
/// of [blocked] too. And at most one critter at a time on a grid (the
/// same ruling: "At most one critter at a time per grid"): the first
/// visit drawn at [t] is the only one.
List<(int, CritterAt, ui.Image)> critterFrames(
  LifePlan plan,
  double? t,
  ui.Image? Function(String key) drawing,
  bool Function(int square, Critter kind) blocked, [
  CritterStir? stir,
  PerchFinder? perch,
  int? Function(int square, Offset foot)? footSquare,
]) {
  if (t == null) return const <(int, CritterAt, ui.Image)>[];
  stir?.at(t);
  for (var n = 0; n < plan.visits.length; n++) {
    final (spot, from, to) = plan.visits[n];
    if (t < from || t >= to) continue;
    // On an object: on one of its perches, or not at all ([perch]).
    final landing = perch?.call(n, spot);
    if (landing != null && landing.skip) continue;
    // Where it rests: at the middle of its visit (a flier sits by then).
    final half = (to - from) / 2;
    final rest = critterNow(spot, half, half, perch: landing?.at);
    final under = footSquare?.call(spot.square, rest.foot);
    var scared = stir?.scared[n];
    if (blocked(spot.square, spot.kind) ||
        (under != null && under != spot.square && blocked(under, spot.kind))) {
      if (stir == null || !stir.seen.contains(n)) continue;
      scared ??= stir.scared[n] = t;
    }
    final tapped = stir?.tapped[n];
    final c = critterNow(
      spot,
      t - from,
      to - t,
      scared: scared == null ? null : t - scared,
      tapped: tapped == null ? null : t - tapped,
      perch: landing?.at,
    );
    if (c.alpha <= 0) continue;
    final image = drawing(c.kind.drawing(c.frame));
    if (image == null) continue;
    stir?.seen.add(n);
    return <(int, CritterAt, ui.Image)>[(n, c, image)];
  }
  return const <(int, CritterAt, ui.Image)>[];
}

/// The critters [frames] of case [c], each with the row its foot stands in
/// (a bird on a crown, the row above), top row first: the board draws each
/// after the walls and objects of its row, before those of the rows below
/// (owner, 2026-12-14, R26-2).
List<(int, CritterAt, ui.Image)> crittersByRow(
  CaseDef c,
  List<(int, CritterAt, ui.Image)> frames,
) => <(int, CritterAt, ui.Image)>[
  for (final (_, k, image) in frames)
    (c.cells[footSquareOf(c, k.square, k.foot) ?? k.square].row, k, image),
]..sort((a, b) => a.$1.compareTo(b.$1));

/// The critters of a board in the order it draws them ([crittersByRow]),
/// handed out row by row as the objects are drawn.
class CritterQueue {
  CritterQueue(this.critters);

  final List<(int, CritterAt, ui.Image)> critters;
  int _next = 0;

  /// Draws, by [draw], every critter not yet drawn whose row is above
  /// [row].
  void drawAbove(
    int row,
    void Function(int row, CritterAt critter, ui.Image image) draw,
  ) {
    while (_next < critters.length && critters[_next].$1 < row) {
      final (r, k, image) = critters[_next++];
      draw(r, k, image);
    }
  }
}
