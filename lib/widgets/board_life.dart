/// The life of the board (owner, 2026-12-11, docs/ArtStyle.md section 11;
/// docs/features/BoardLife.md): what moves on a board while a case is
/// played, apart from the motions of APP-UX-020. Floats bob, flames
/// flicker, calm waves drift on the water, train cars bob, ice glints, lamps breathe, smoke rises, small
/// creatures visit the plants outdoors, and now and then rain or snow falls
/// on the areas in the open.
///
/// Everything here is a plain function of the case and of the seconds
/// since the board came alive ([BoardClock]), seeded by the case's id, so a
/// case always has the same weather and a test reads the same frame twice.
/// Null seconds is the still board: the phone's reduced motion (APP-UX-020,
/// the game's Motion switch), or a board that is not on the case screen. A
/// still board shows no weather, no creature, no bob, no flicker.
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/scheduler.dart';

import '../data/christmas.dart' show floorOf;
import '../data/settings.dart' show lightKinds;
import '../data/table_tops.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/wording.dart' show Mode;
import 'board_objects.dart' show shadowInk;
import 'critters.dart';
import 'grid_light.dart';
import 'perches.dart' show landsOn;
import 'ski_lift_paint.dart' show hangKinds;
import 'station_paint.dart' show StationPlan;

export 'critters.dart';

/// Whether a board may come alive at all. The app turns it on when it
/// starts (`main`); a test that does not leaves every board still, so that
/// no endless motion keeps `pumpAndSettle` waiting (the convention of the
/// tests: motion off unless a test asks for it).
abstract final class BoardLife {
  static final ValueNotifier<bool> allowed = ValueNotifier<bool>(false);
}

/// The art grid of the style guide: 32 art pixels a square
/// (docs/ArtStyle.md section 1). The board's life is drawn on it.
const int gridArt = 32;

/// A hash of [s] that is the same on every phone and every run (FNV-1a):
/// `String.hashCode` is not promised to be.
int stableHash(String s) {
  var h = 0x811c9dc5;
  for (final u in s.codeUnits) {
    h ^= u;
    h = (h * 0x01000193) & 0xFFFFFFFF;
  }
  return h;
}

/// Mixes two numbers into a third, evenly spread (a 32-bit finaliser).
int mix(int a, int b) {
  var h = (a ^ ((b + 0x9E3779B1) * 0x85EBCA6B)) & 0xFFFFFFFF;
  h ^= h >> 16;
  h = (h * 0x85EBCA6B) & 0xFFFFFFFF;
  h ^= h >> 13;
  h = (h * 0xC2B2AE35) & 0xFFFFFFFF;
  h ^= h >> 16;
  return h;
}

/// [h] as a share from 0 (included) to 1 (excluded).
double unitOf(int h) => (h & 0xFFFFFF) / 0x1000000;

/// What floats and bobs on water (docs/ArtStyle.md 11, owner 2026-12-11:
/// "things like boats, canoes, ducks, as well as other floating things").
const Set<String> floatKinds = <String>{
  'boat',
  'canoe',
  'rowing boat',
  'pedal boat',
  'raft',
  'duck',
  'swim ring',
  'air mattress',
  'lifeboat',
  // Everything else a pack lays on water (owner, 2026-12-13,
  // input/morning_surfboard.png: "The surfboard and other floating objects
  // should bob like the boat when on the water").
  'surfboard',
  'beach ball',
};

/// What lies flat on the floor, or is a mound of the ground itself: no
/// shadow (docs/ArtStyle.md 10).
const Set<String> flatKinds = <String>{
  'round rug',
  'long rug',
  'mat',
  'picnic blanket',
  'towel',
  'air mattress',
  'ice hole',
  'plank bridge',
  'lane rope',
  'skylight',
  'rock pool',
  'cargo net',
  'footbridge',
  // Drawn from straight above like a rug (the agent's, 2026-12-11: its
  // shadow read as a blot beside it).
  'deck hatch',
  // The mounds of the ground itself (owner, 2026-12-14: "The dune should
  // have no shadow underneath"; the snow's like it).
  'dune',
  'snow bank',
  'snow pile',
};

/// What has a flame or a light that flickers (a palette swap of its own
/// pixels, or its light's glow: `lightFrames`), and whose light on the
/// floor flickers with it. Every light kind ([lightKinds]) since 2026-12-14
/// (owner, input/18.jpeg: "every lamp flickers"; the black lantern at R2C1
/// and R4C4 did not: it had four flame pixels, and the street lamps, the
/// floor and reading lamps and the fir tree were not in the list). A test
/// holds every light kind here.
const Set<String> fireKinds = <String>{
  'fireplace',
  'campfire',
  'candle',
  'lantern',
  'stove',
  'bread oven',
  'street lamp',
  'floor lamp',
  'reading lamp',
  'fir tree',
};

/// What plays its moving water in frames (docs/ArtStyle.md 11): drawn
/// frames where they exist (`<name>_f1.png`...), else, for the waterfall,
/// its water scrolled down by code (`fallFrames`, owner 2026-12-11: "In
/// Case 86 Easy we should have an animation for the waterfall").
const Set<String> fallKinds = <String>{'waterfall', 'fountain'};

/// Where a sparrow sits: the crown of a tree or a hedge.
const Set<String> crownKinds = <String>{
  'tree',
  'apple tree',
  'pine tree',
  'fir tree',
  'palm',
  'hedge',
  'bush',
};

/// Where a butterfly or a bee visits: a flowering plant.
const Set<String> flowerKinds = <String>{
  'flower bush',
  'flower bed',
  'flower stall',
};

/// Where a snail creeps: along the foot of a hedge, a fence or a plant.
const Set<String> snailKinds = <String>{
  'hedge',
  'fence',
  'plant',
  'planter',
  'bush',
  'flower bush',
  'flower bed',
};

/// The floors a snail may cross anywhere outdoors, not only at a plant
/// (owner, the second phone review of 2026-12-11: "snail could appear
/// anywhere on the grass outdoors").
const Set<String> grassFloors = <String>{'grass', 'meadow', 'forest'};

/// The hard floors outdoors a snail comes out on after a shower (same
/// review: "on rock / concrete / pavement outdoors too after it rains").
///
/// Only while the shower lasts and a moment after it, while the floors are
/// still dark with it ([rainSnailStays]); a plant on such a floor gets no
/// snail in the dry (the emulator audit of 2026-12-12: a snail on the
/// gravel path in dry weather, Easy 26).
const Set<String> hardFloors = <String>{
  'rock',
  'concrete',
  'stone',
  'path',
  'gravel',
  'paving',
  'cobble',
};

/// How long the snail of a shower stays after it, in seconds: from 1 to
/// this, fading over its last second, so it is gone by the time the floors
/// have dried (they lighten over 3 s, [WeatherPlan.darkAt]). 25 to 40 s
/// from the second phone review of 2026-12-11 until the emulator audit of
/// 2026-12-12, which saw it on a dry path.
const double rainSnailStays = 3;

/// How long a float takes to bob up and down once, in seconds, on
/// average: each float takes from 0.8 to 1.2 times this ([bobPeriodOf]).
const double bobPeriod = 2.4;

/// How long the float whose first square is [square] takes to bob up and
/// down once, in seconds: a pace of its own, seeded by that square (owner,
/// 2026-12-13: "Objects in the water should not bob synchronous"; until
/// then every float took [bobPeriod], only its phase its own).
double bobPeriodOf(int square) =>
    bobPeriod * (0.8 + 0.4 * unitOf(mix(square, 0xB0C)));

/// How far a float is lifted at [t] seconds, in art pixels: -1, 0 or 1, a
/// sine of its own pace ([bobPeriodOf]) and its own phase, both seeded by
/// its first square [square]. Still: 0.
int bobAt(int square, double? t) {
  if (t == null) return 0;
  final phase = unitOf(mix(square, 0xB0B)) * 2 * math.pi;
  return math.sin(2 * math.pi * t / bobPeriodOf(square) + phase).round();
}

/// Whether every square directly below [squares] of [c] (their lowest row)
/// is on the floor [floor]: a reflection is drawn only then, none on the
/// board's last row and none over land or a shore (owner, 2026-12-14,
/// input/boat_reflection.png: "Boat should have no reflection if adjacent
/// squares underneath it are not water or outside the grid").
bool floorBelow(CaseDef c, Iterable<int> squares, String floor) {
  final low = squares.map((int i) => c.cells[i].row).reduce(math.max);
  for (final i in squares) {
    if (c.cells[i].row != low) continue;
    final n = c.neighbor(i, Side.south);
    if (n < 0) return false;
    if (floorOf(c.areas[c.cells[n].area].name, c.setting) != floor) {
      return false;
    }
  }
  return true;
}

/// Whether a person on square [square] of [c] swims: on a water floor with
/// no object under them (owner, 2026-12-13: "people in the water bob up and
/// down slowly, as floating, with small circular ripples around the head");
/// one on a float rides it ([floatBob]).
bool swims(CaseDef c, int square) {
  final x = c.cells[square];
  return x.kind < 0 && floorOf(c.areas[x.area].name, c.setting) == 'water';
}

/// How long a swimmer takes to bob up and down once, in seconds, on
/// average: slower than a float ([bobPeriod]), each from 0.8 to 1.2 times
/// this, seeded by the square (each out of step).
const double swimBobPeriod = 3.6;

/// How far a swimmer on [square] is lifted at [t] seconds, in art pixels:
/// -1, 0 or 1, on a pace and phase of its own. Still: 0.
int swimBobAt(int square, double? t) {
  if (t == null) return 0;
  final period = swimBobPeriod * (0.8 + 0.4 * unitOf(mix(square, 0x5B1)));
  final phase = unitOf(mix(square, 0x5B2)) * 2 * math.pi;
  return math.sin(2 * math.pi * t / period + phase).round();
}

/// How long one ring of a swimmer's ripples takes to spread and fade, in
/// seconds; it is drawn in [rippleFrames] steps (pixel art moves in steps).
const double ripplePeriod = 2.4;
const int rippleFrames = 4;

/// The ripples round a swimmer on [square] at [t]: each ring's spread (0 at
/// the head, 1 at its widest) and its opacity, two rings half a period
/// apart, in steps of [rippleFrames]; one faint still ring on a still board
/// (motion off, APP-UX-020).
List<(double, double)> ripplesAt(int square, double? t) {
  if (t == null) return const <(double, double)>[(0.5, 0.35)];
  final phase = unitOf(mix(square, 0x5B3));
  return <(double, double)>[
    for (final offset in <double>[0, 0.5])
      () {
        final u = (t / ripplePeriod + phase + offset) % 1;
        final step = (u * rippleFrames).floor() / (rippleFrames - 1);
        return (step, 0.6 * (1 - step) + 0.15);
      }(),
  ];
}

/// The ripples round a swimmer of [radius] on [square] (index [index]) at
/// [t] ([ripplesAt]): flat rings on the water at the line of its chin,
/// under the head, one art pixel ([p]) thick, in steps, a little wider
/// than the head at most, on the [water] only, never over a bank or the
/// land beside.
void paintRipples(
  Canvas canvas,
  Rect square,
  double radius,
  int index,
  double? t,
  Path water,
  double p,
) {
  final at = Offset(square.center.dx, square.center.dy + radius * 0.62);
  canvas
    ..save()
    ..clipPath(water);
  for (final (spread, alpha) in ripplesAt(index, t)) {
    final w = radius * (1.0 + 0.35 * spread) * 2;
    canvas.drawOval(
      Rect.fromCenter(center: at, width: w, height: w * 0.32),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = p
        ..color = Color.fromRGBO(255, 255, 255, alpha),
    );
  }
  canvas.restore();
}

/// How far the object [group] of [c] is lifted at [t], in art pixels: a
/// float ([floatKinds]) on water bobs ([bobAt], by its first square), 0
/// anything else or still. A person on one of its squares rides with it,
/// in step with that float only (owner, 2026-12-13: "People standing on
/// them should bob too together with the object").
int floatBob(CaseDef c, List<int> group, double? t) {
  if (t == null || group.isEmpty) return 0;
  final first = c.cells[group.first];
  // A ski chair hangs from the lift's cable and bobs wherever it is, each
  // on its own pace and phase (GEN-103; owner, 2026-12-13: "slightly
  // bobbing up and down like the trains"), whoever sits on it with it.
  if (first.kind >= 0 && hangKinds.contains(c.kinds[first.kind].name)) {
    return bobAt(group.first, t);
  }
  if (first.kind < 0 || !floatKinds.contains(c.kinds[first.kind].name)) {
    return 0;
  }
  if (floorOf(c.areas[first.area].name, c.setting) != 'water') return 0;
  return bobAt(group.first, t);
}

/// How long a train car takes to bob up and down once, in seconds: slower
/// than a float's bob ([bobPeriod]; owner, 2026-12-12, on the cars two
/// wide: "bob the cars slightly up and down, less intense as the boat/duck
/// water bobbing"), as a train standing in a station with its engine
/// running. A sway across the track, 5 s and 0.4 of an art pixel, from
/// 2026-12-11 until the trains became stations (docs/History.md).
const double trainBobPeriod = 3.6;

/// How far a car bobs at most, in device pixels: one, less than the art
/// pixel a float bobs ([bobAt]), on every screen (APP-UX-020: whole device
/// pixels).
const int trainBobReach = 1;

/// How far one car's bob lags the car before it, in radians: a little out
/// of step, as the cars of a train are.
const double trainBobLag = 0.9;

/// The cars of a station's train on grid [gridIndex] of [c] (GEN-100), by
/// area index (the engine too), each with its place along the train from
/// 0. Empty on any other place.
Map<int, int> trainCars(CaseDef c, int gridIndex) {
  final station = StationPlan.of(c, gridIndex);
  if (station == null) return const <int, int>{};
  final at = <int, int>{};
  for (final i in station.carCells) {
    final x = c.cells[i];
    final along = station.down ? x.row : x.col;
    final was = at[x.area];
    if (was == null || along < was) at[x.area] = along;
  }
  final order = at.keys.toList()
    ..sort((int a, int b) => at[a]!.compareTo(at[b]!));
  return <int, int>{for (var n = 0; n < order.length; n++) order[n]: n};
}

/// How far car number [car] of a train is lifted at [t], in device pixels:
/// -1, 0 or 1, a sine of [trainBobPeriod], each car [trainBobLag] behind
/// the one before. Still: 0.
int trainBobAt(int car, double? t) => t == null
    ? 0
    : (trainBobReach *
              math.sin(2 * math.pi * t / trainBobPeriod - car * trainBobLag))
          .round();

/// The bob of every car of grid [gridIndex] of [c] at [t], by area, in
/// logical pixels on a screen of [dpr] device pixels to one: straight up
/// and down whichever way the track runs. Empty when still or not a train:
/// the platforms beside the cars, and everything on them, never bob.
Map<int, Offset> trainBobOf(
  CaseDef c,
  int gridIndex,
  double? t, {
  double dpr = 1,
}) {
  if (t == null) return const <int, Offset>{};
  final cars = trainCars(c, gridIndex);
  if (cars.isEmpty) return const <int, Offset>{};
  return <int, Offset>{
    for (final MapEntry(key: area, value: n) in cars.entries)
      area: Offset(0, -trainBobAt(n, t) / dpr),
  };
}

/// Which of the three states of a flame shows at [t] on [square]: the
/// same uneven, always changing steps as its drawn frames ([flameFrameAt]).
/// Still: the first, the drawing as it is.
int flickerAt(int square, double? t) => flameFrameAt(square, 3, t);

/// The tick of a flame's frames, in seconds: a frame lasts two to six
/// ticks (80 to 240 ms), never one (40 ms flicks were too quick to see).
const double flameTick = 0.04;

/// Which of [count] frames of a flame shows at [t] on [square]: a new one
/// at every even tick of [flameTick] the hash picks (about one in two) and
/// at least every sixth, so a frame stays 80 to 240 ms, unevenly; and
/// always another frame than the last, picked at random among the others
/// (the emulator audit of 2026-12-12: "the candle flicker is subtle";
/// until then a frame stayed 40 to 200 ms and was the same frame again one
/// time in three, so many changes did not show). Still: the first.
int flameFrameAt(int square, int count, double? t) {
  if (t == null || count <= 1) return 0;
  bool starts(int n) =>
      n % 6 == 0 || (n.isEven && mix(square, n * 17 + 3).isEven);
  var now = (t / flameTick).floor();
  while (!starts(now)) {
    now--;
  }
  // Each start since the board came alive a step to another frame, walked
  // from where this flame was last asked (the board's seconds only go on;
  // asked for an earlier moment, from the start).
  final key = square * 64 + count;
  var (from, frame) = _flames[key] ?? (0, mix(square, 0xF1A) % count);
  if (from > now) (from, frame) = (0, mix(square, 0xF1A) % count);
  for (var n = from + 2; n <= now; n += 2) {
    if (!starts(n)) continue;
    frame = (frame + 1 + mix(square, n * 29 + 0xF1B) % (count - 1)) % count;
  }
  _flames[key] = (now, frame);
  return frame;
}

/// Where each flame's frames were last worked out ([flameFrameAt]): its
/// start tick and frame, by square and frame count. A cache only: the
/// frame is the same whatever was asked before.
final Map<int, (int, int)> _flames = <int, (int, int)>{};

/// How far a flame's light wanders from its steady light, below and above
/// ([flameLightAt]): 0.84 to 1.10 since the emulator audit of 2026-12-12
/// ("make the light's flicker a little stronger, still cosy"; 0.90 to 1.06
/// from the second phone review of 2026-12-11).
const double flameLow = 0.84;
const double flameHigh = 1.10;

/// How bright a flame's light is at [t] on [square] (a candle, a fire, a
/// lantern: [fireKinds]), as a share of its steady light: a smooth wander
/// between [flameLow] and [flameHigh], a new level every 30 to 210 ms at
/// random, eased from the last (owner, the second phone review of
/// 2026-12-11: "flicker effect on the light"). Never a blink: it glides.
/// Still: 1.
double flameLightAt(int square, double? t) {
  if (t == null) return 1;
  // Uneven steps: tick n of 30 ms starts a new level where its hash says
  // so, and at least every seventh tick.
  const tick = 0.03;
  bool starts(int n) => n % 7 == 0 || mix(square, n * 31 + 7) % 4 == 0;
  int back(int n) {
    var at = n;
    while (!starts(at)) {
      at--;
    }
    return at;
  }

  final k = (t / tick).floor();
  final from = back(k);
  var to = k + 1;
  while (!starts(to)) {
    to++;
  }
  double level(int n) =>
      flameLow + (flameHigh - flameLow) * unitOf(mix(square, n * 13 + 0xF7));
  final a = level(back(from - 1));
  final b = level(from);
  final u = ((t - from * tick) / ((to - from) * tick)).clamp(0.0, 1.0);
  return a + (b - a) * u * u * (3 - 2 * u);
}

/// The flicker of every flame's light of [c] at [t] ([flameLightAt]), by
/// the light's object, for the shade's painter (`paintShade`); null when
/// still, every light then steady.
double Function(List<int> group)? flamesOf(CaseDef c, double? t) {
  if (t == null) return null;
  return (List<int> group) {
    final kind = c.cells[group.first].kind;
    if (kind < 0 || !fireKinds.contains(c.kinds[kind].name)) return 1;
    return flameLightAt(group.first, t);
  };
}

/// The lamps' glow at [t]: it breathes by 3% either way over 3 s. Still: 1.
double breathAt(double? t) =>
    t == null ? 1 : 1 + 0.03 * math.sin(2 * math.pi * t / 3);

/// The ice glint on [square] at [t]: how far the 3-pixel diagonal has
/// crossed (0 to 1), or null when there is none. Once every 6 to 9 s, for
/// 400 ms.
double? glintAt(int square, double? t) {
  if (t == null) return null;
  final period = 6 + 3 * unitOf(mix(square, 0x61));
  final local = (t + unitOf(mix(square, 0x62)) * period) % period;
  return local < 0.4 ? local / 0.4 : null;
}

/// The seesaw's kind: its tilt frames play only while someone stands on
/// it, and its riders rise and fall with them (owner, 2026-12-12: "persons
/// standing on seesaws should bob up and down together with the seesaw").
const String seesawKind = 'seesaw';

/// How far the left end (lying across) or the far end (standing down) of a
/// seesaw rises in each of its eight tilt frames, in art pixels of the grid
/// of 64 (sprites/pixellab/anim/seesaw_ends.json, the same for its four
/// drawings): level, between, that end down, between, level, between, that
/// end up, between. The other end moves against it.
const List<int> seesawEndLift = <int>[0, -2, -5, -2, 0, 2, 5, 2];

/// The tops that give light, glowing and flickering as a candle does
/// (owner, 2026-12-12, review 2: "make sure this emits light effect too
/// with a small animation"): the lantern and the candles.
const Set<String> lightTops = <String>{'lantern', 'candle', 'narrow_candle'};

/// How long a frame of the drawn scenes lasts, in milliseconds, by kind
/// (docs/features/BoardLife.md, section 14; PixelLab drew most at 150): a
/// gentle sway for the plants, a quicker flutter for cloth, a slow swing.
/// A kind not here plays at 200.
const Map<String, int> frameMs = <String, int>{
  'fountain': 160,
  'chocolate fountain': 160,
  'waterfall': 150,
  'swing': 180,
  'reeds': 220,
  'beach grass': 220,
  'flower bed': 220,
  'flower stall': 220,
  'palm': 240,
  'tent': 170,
  'umbrella': 160,
  'deckchair': 170,
  'washing line': 170,
  'stall': 170,
  'kiosk': 180,
  'clock': 250,
  'ship wheel': 200,
  'washer': 120,
  'wrapping table': 200,
  'ski lift': 220,
  'seesaw': 300,
  'steam': 180,
};

/// The kinds whose frames play once now and then, every 4 to 8 s, rather
/// than round and round: a tail's swish, a duck's dip, a pom-pom's swing,
/// a diving board's spring (their frame, in milliseconds).
const Map<String, int> frameEvents = <String, int>{
  'duck': 120,
  'cat bed': 180,
  'cat tree': 180,
  'cow': 150,
  'pig': 150,
  'diving board': 120,
};

/// Which drawn frame of [count] (`<name>_f1.png`, `_f2`...) shows at [t] on
/// [square], by the timings for [kind]: a flame ([fireKinds]: the candle's
/// `candle_f1`...) at random, 80 to 240 ms a frame, unevenly, never the
/// same frame twice running ([flameFrameAt]; owner, the second phone review
/// of 2026-12-11: "the flame should have 2-3 frames that change randomly
/// and look like fire"); the kinds of [frameEvents] once through every 4
/// to 8 s (a duck of two frames dips 600 ms); any other in order, looping,
/// at its [frameMs] (a fountain 160 ms a frame, a waterfall 150; 200 for a
/// kind not listed). Still: the first.
int drawnFrameAt(String kind, int square, int count, double? t) {
  if (t == null || count <= 1) return 0;
  if (fireKinds.contains(kind)) return flameFrameAt(square, count, t);
  final event = frameEvents[kind];
  if (event != null) {
    final period = 4 + 4 * unitOf(mix(square, 0xCA));
    final local = (t + unitOf(mix(square, 0xCB)) * period) % period;
    // A two-frame dip holds its second frame 600 ms.
    final at = count == 2
        ? (local < 0.6 ? 1 : 0)
        : (local * 1000 / event).floor();
    return at < count ? at : 0;
  }
  return (t * 1000 / (frameMs[kind] ?? 200)).floor() % count;
}

/// The weather of a case (owner, 2026-12-11, by multiple choice: "by
/// mode, now and then"; docs/ArtStyle.md 11).
enum Weather { none, rain, snow }

/// When it rains or snows on one case: the spells, from its id.
@immutable
class WeatherPlan {
  const WeatherPlan(this.kind, this.spells);

  /// Christmas: gentle snow in about two cases of three, from the case's
  /// start, in spells of 20 to 40 s with 10 to 20 s of calm. Detective and
  /// Cats: one case in five, a light shower (light snow on a wintry place:
  /// a floor of snow or ice), in spells of 6 to 12 s, 40 to 90 s apart, the
  /// first after 8 to 30 s (the agent's, so that a short case may see it).
  /// Two hours of spells: longer than any sitting.
  factory WeatherPlan.of(CaseDef c, Mode mode) {
    final seed = stableHash('${c.id}:weather');
    final christmas = mode == Mode.christmas;
    final falls = christmas ? seed % 3 != 2 : seed % 5 == 0;
    if (!falls) return const WeatherPlan(Weather.none, <(double, double)>[]);
    final wintry = c.areas.any((AreaDef a) {
      final floor = floorOf(a.name, c.setting) ?? '';
      return floor == 'ice' || floor.contains('snow');
    });
    final kind = christmas || wintry ? Weather.snow : Weather.rain;
    final spells = <(double, double)>[];
    var at = christmas ? 0.0 : 8 + 22 * unitOf(mix(seed, 1));
    for (var n = 0; at < 7200; n++) {
      final r = unitOf(mix(seed, 100 + n));
      final q = unitOf(mix(seed, 5000 + n));
      final long = christmas ? 20 + 20 * r : 6 + 6 * r;
      spells.add((at, at + long));
      at += long + (christmas ? 10 + 10 * q : 40 + 50 * q);
    }
    return WeatherPlan(kind, spells);
  }

  final Weather kind;

  /// From and to, in seconds since the board came alive.
  final List<(double, double)> spells;

  /// The spell at [t], or the last one before it; null before the first.
  (double, double)? _spellAt(double t) {
    (double, double)? last;
    for (final s in spells) {
      if (s.$1 > t) break;
      last = s;
    }
    return last;
  }

  /// Whether rain or snow is falling at [t].
  bool fallingAt(double? t) {
    if (t == null || kind == Weather.none) return false;
    final s = _spellAt(t);
    return s != null && t < s.$2;
  }

  /// How dark the floors in the open are, 0 to 1 of the rain's 10%: in over
  /// 1 s, out over 3 s after the spell.
  double darkAt(double? t) {
    if (t == null || kind != Weather.rain) return 0;
    return _ramp(t, 1, 3);
  }

  /// How much of the light dusting of snow lies, 0 to 1 of its 4%: grows
  /// over the first 8 s of a fall and melts over 8 s after.
  double dustAt(double? t) {
    if (t == null || kind != Weather.snow) return 0;
    return _ramp(t, 8, 8);
  }

  double _ramp(double t, double rise, double fall) {
    final s = _spellAt(t);
    if (s == null) return 0;
    final (from, to) = s;
    if (t < to) return math.min(1.0, (t - from) / rise);
    final top = math.min(1.0, (to - from) / rise);
    return math.max(0.0, top * (1 - (t - to) / fall));
  }
}

/// The squares (by index) of grid [gridIndex] of [c] in the open air
/// ([Shade.open]): where the weather falls and the creatures come. None for
/// a place the data does not know.
List<int> openSquares(CaseDef c, int gridIndex, [Map<int, Shade>? levels]) {
  final shade = levels ?? shadeLevels(c);
  if (shade.isEmpty) return const <int>[];
  return <int>[
    for (final x in c.cells)
      if (x.grid == gridIndex && shade[x.area] == Shade.open) x.index,
  ];
}

/// A place a creature may come: a square of a plant outdoors.
typedef LifeSpot = ({Critter kind, int square, int area});

/// One creature on the board at a moment: its frame, where its foot is
/// (the bottom middle of its 32-pixel canvas) in art pixels from the top
/// left of its square, whether it is mirrored and how opaque it is.
typedef CritterAt = ({
  Critter kind,
  int square,
  int frame,
  Offset foot,
  bool flip,
  double alpha,
});

/// When and where the creatures come on one grid of one case: one at a
/// time, a new one every 20 to 40 s, staying a few seconds (owner,
/// 2026-12-12; [critterVisits]), among the sparrows, butterflies, bees and
/// snails at their plants outdoors (the snail not on sand) and the place's
/// own critters (`critterPlaces`) in its mode; and a snail on a hard floor
/// in a shower. Three slots of visits of 8 to 20 s until 2026-12-12.
@immutable
class LifePlan {
  const LifePlan(this.visits);

  factory LifePlan.of(
    CaseDef c,
    int gridIndex, [
    WeatherPlan? weather,
    Mode mode = Mode.detective,
  ]) {
    final levels = shadeLevels(c);
    if (levels.isEmpty) return const LifePlan(<(LifeSpot, double, double)>[]);
    final byArea = <int, List<LifeSpot>>{};
    final seed = stableHash('${c.id}:life:$gridIndex');
    // The squares in the open of each area, for the snails on the ground.
    final open = <int, List<int>>{};
    for (final x in c.cells) {
      if (x.grid == gridIndex && levels[x.area] == Shade.open) {
        (open[x.area] ??= <int>[]).add(x.index);
      }
    }
    String? floorAt(int area) => floorOf(c.areas[area].name, c.setting);
    // A snail only on a free square: never on a plant or any object (the
    // emulator audit of 2026-12-12: a snail on a blueberry bush), nor just
    // above one (owner, 2026-12-12: "Bird seems to hover above that bush";
    // [critterRoom]).
    bool free(int square) => critterRoom(c, square);
    // A snail anywhere on the grass outdoors (owner, the second phone
    // review of 2026-12-11: "snail could appear anywhere on the grass
    // outdoors"): three free squares of each grassy area, by the case's
    // hash, so that the plants keep most of the visits.
    for (final MapEntry(key: area, value: all) in open.entries) {
      if (!grassFloors.contains(floorAt(area))) continue;
      final squares = all.where(free).toList();
      if (squares.isEmpty) continue;
      final picked = <int>{
        for (var n = 0; n < 3; n++)
          squares[mix(seed, area * 10 + n) % squares.length],
      };
      for (final i in picked) {
        (byArea[area] ??= <LifeSpot>[]).add((
          kind: Critter.snail,
          square: i,
          area: area,
        ));
      }
    }
    for (final group in objectsOf(c)) {
      final first = c.cells[group.first];
      if (first.grid != gridIndex || levels[first.area] != Shade.open) continue;
      final kind = c.kinds[first.kind].name;
      final floor = floorOf(c.areas[first.area].name, c.setting);
      // No snail on sand, nor in the dry on a hard floor (the emulator
      // audit of 2026-12-12: one on the gravel path by its bush).
      final dry = floor == 'sand' || hardFloors.contains(floor);
      for (final i in group) {
        void add(Critter k, [int? at]) => (byArea[first.area] ??= <LifeSpot>[])
            .add((kind: k, square: at ?? i, area: first.area));
        // Only where the object's drawings have perches, once the art is
        // there (owner, 2026-12-13 morning: "Should define bird landing
        // point coordinates on objects"; perches.dart).
        if (landsOn(Critter.sparrow, kind)) add(Critter.sparrow);
        if (landsOn(Critter.butterfly, kind)) {
          add(Critter.butterfly);
          add(Critter.bee);
        }
        // The snail at the plant's foot, beside it: on the free square of
        // its area to its right, left or below, in the open (never over the
        // plant's drawing, the same audit).
        if (snailKinds.contains(kind) && !dry) {
          final beside = _besideOf(c, gridIndex, i, first.area, levels);
          if (beside != null) add(Critter.snail, beside);
        }
      }
    }
    final areas = byArea.keys.toList()..sort();
    final visits = <(LifeSpot, double, double)>[];
    // In a shower, a snail on a free square of the stone, the concrete,
    // the gravel or the paving outdoors (owner, same review: "snail could
    // appear on rock / concrete / pavement outdoors too after it rains"):
    // one a spell, from 2 to 5 s into it until 1 to [rainSnailStays] s
    // after it, while the floors are still wet.
    if (weather != null && weather.kind == Weather.rain) {
      final hard = <int>[
        for (final MapEntry(key: area, value: squares) in open.entries)
          if (hardFloors.contains(floorAt(area))) ...squares.where(free),
      ];
      for (var n = 0; hard.isNotEmpty && n < weather.spells.length; n++) {
        final (from, to) = weather.spells[n];
        final h = mix(seed, 900000 + n);
        final square = hard[h % hard.length];
        visits.add((
          (kind: Critter.snail, square: square, area: c.cells[square].area),
          from + 2 + 3 * unitOf(mix(h, 1)),
          to + 1 + (rainSnailStays - 1) * unitOf(mix(h, 2)),
        ));
      }
    }
    // The critters, now and then (owner, 2026-12-12; critters.dart): the
    // four first creatures at their plants and floors, the place's own
    // critters in their areas, one at a time; none while a shower's snail
    // is out (it keeps its time, tied to the shower).
    final critters = critterVisits(
      critterLines(c, gridIndex, mode, <LifeSpot>[
        for (final a in areas) ...byArea[a]!,
      ]),
      seed,
      weather: weather,
      open: (int square) => levels[c.cells[square].area] == Shade.open,
    );
    return LifePlan(oneAtATime(visits, critters));
  }

  /// [first], then each of [then] that meets none of the visits kept,
  /// by their start: at most one critter at a time on a grid (owner,
  /// 2026-12-13: "At most one critter at a time per grid"; a shower's
  /// snail came over the critters' visits until then: it keeps its time
  /// and the critters' visits that meet it are left out).
  static List<(LifeSpot, double, double)> oneAtATime(
    List<(LifeSpot, double, double)> first,
    List<(LifeSpot, double, double)> then,
  ) {
    final kept = <(LifeSpot, double, double)>[];
    bool meets((LifeSpot, double, double) v) =>
        kept.any((k) => v.$2 < k.$3 && k.$2 < v.$3);
    for (final v in <(LifeSpot, double, double)>[...first, ...then]) {
      if (!meets(v)) kept.add(v);
    }
    return kept..sort((a, b) => a.$2.compareTo(b.$2));
  }

  /// Each visit: where, from and to (seconds).
  final List<(LifeSpot, double, double)> visits;

  bool get isEmpty => visits.isEmpty;

  /// The creatures on the board at [t] (none when still).
  List<CritterAt> at(double? t) {
    if (t == null) return const <CritterAt>[];
    return <CritterAt>[
      for (final (spot, from, to) in visits)
        if (t >= from && t < to) critterNow(spot, t - from, to - t),
    ];
  }
}

/// The free square beside the plant on [square] where its snail creeps:
/// the square of [area] to its right, else to its left, else below it,
/// that holds no object, has none below it ([critterRoom]) and lies in the
/// open; null when there is none.
int? _besideOf(
  CaseDef c,
  int gridIndex,
  int square,
  int area,
  Map<int, Shade> levels,
) {
  final grid = c.grids[gridIndex];
  final x = c.cells[square];
  for (final (dr, dk) in const <(int, int)>[(0, 1), (0, -1), (1, 0)]) {
    final r = x.row + dr;
    final k = x.col + dk;
    if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) continue;
    final at = grid.cellAt[r][k];
    if (at < 0) continue;
    final y = c.cells[at];
    if (y.area == area && critterRoom(c, at) && levels[y.area] == Shade.open) {
      return at;
    }
  }
  return null;
}

/// How long a sparrow takes to fly in or off, in seconds, and how far it
/// flies in that time, in art pixels: 1.2 s and 30 since the emulator audit
/// of 2026-12-12 ("no flying bird seen"; 0.6 s and 18 until then, gone
/// before the eye found it).
const double flightTime = 1.2;
const double flightReach = 30;

/// A creature at [age] seconds into its visit with [left] seconds to go;
/// on an object, landed on [perch] (its foot in art pixels of 32 from its
/// square's top left; owner, 2026-12-13 morning).
CritterAt critterAt(LifeSpot spot, double age, double left, [Offset? perch]) {
  final s = spot.square;
  // Arriving and leaving: the flyers come down from above and go off up
  // and to the side, flapping; the snail fades in and out.
  final away = math.max(0.0, math.max(0.6 - age, 0.6 - left)) / 0.6;
  switch (spot.kind) {
    case Critter.sparrow:
      final x = perch?.dx ?? 16.0 + mix(s, 0x5A) % 9 - 4;
      final sit = perch?.dy ?? 4.0;
      final flying = math.max(flightTime - age, flightTime - left);
      if (flying > 0) {
        // Gliding in and slowing to land, or speeding up as it leaves.
        final u = flying / flightTime;
        final off = u * u * flightReach;
        final flap = 1 + (age * 16).floor() % 5;
        // Each visit flies in from one side and off to one side, by its
        // square and its length (the same through the visit).
        final visit = mix(s, ((age + left) * 1000).round());
        final arriving = age < left;
        final fromRight = (arriving ? visit : visit >> 3).isEven;
        // The drawing faces right: flying left it is mirrored, so it
        // always faces the way it flies (owner, the second phone review of
        // 2026-12-11: "bird should not fly backwards"). Arriving from the
        // right it flies left; leaving to the right it flies right.
        final side = fromRight ? 1.0 : -1.0;
        return _at(
          spot,
          flap,
          Offset(x + side * off, sit - off),
          arriving == fromRight,
          1,
        );
      }
      final hop = 6 + 6 * unitOf(mix(s, (age / 12).floor()));
      final local = age % hop;
      if (local < 0.4) {
        const flaps = <int>[1, 2, 3, 4];
        return _at(
          spot,
          flaps[(local / 0.1).floor()],
          Offset(x, sit),
          false,
          1,
        );
      }
      // On a perch it stays exactly there (owner, 2026-12-13 morning).
      final up = local < 0.7 && perch == null;
      return _at(spot, 0, Offset(x, up ? sit - 1 : sit), false, 1);
    case Critter.butterfly:
      if (perch != null) {
        // Landed on its flower: there, its wings opening and closing
        // slowly; in from above and off up.
        final frame = (age / 0.25).floor() % 4;
        return _at(spot, frame, perch - Offset(0, away * 24), false, 1);
      }
      final x = 16 + 5.5 * math.sin(2 * math.pi * age / 4);
      final y = 12 + 3 * math.sin(4 * math.pi * age / 4) - away * 24;
      final frame = (age / 0.06).floor() % 4;
      return _at(spot, frame, Offset(x, y), false, 1);
    case Critter.bee when perch != null:
      // On its flower, buzzing; in from above and off up.
      final tick = (age / 0.09).floor();
      final right = mix(s, 0xBE).isOdd;
      return _at(spot, tick % 4, perch - Offset(0, away * 24), right, 1);
    case Critter.bee:
      final side = mix(s, 0xBE).isEven ? -1 : 1;
      final tick = (age / 0.09).floor();
      final jx = mix(s, tick) % 3 - 1;
      final jy = mix(s, tick + 7) % 3 - 1;
      final x = 16.0 + side * 8 + jx;
      final y = 14.0 + jy - away * 24;
      return _at(spot, tick % 4, Offset(x, y), side > 0, 1);
    case Critter.snail:
      final steps = (age / 0.8).floor();
      const room = 14;
      final turn = (steps ~/ room).isOdd;
      final along = steps % room;
      final x = 9.0 + (turn ? room - along : along);
      final fade = math.min(1.0, math.min(age, left));
      // Its body stretches and draws up as it creeps.
      final crawl = (age / 0.3).floor() % 9;
      return _at(spot, crawl, Offset(x, 31), turn, fade);
    default:
      // The PixelLab critters move by their way ([critterNow]).
      return _at(spot, 0, const Offset(16, 29), false, 1);
  }
}

CritterAt _at(LifeSpot s, int frame, Offset foot, bool flip, double alpha) => (
  kind: s.kind,
  square: s.square,
  frame: frame,
  foot: foot,
  flip: flip,
  alpha: alpha,
);

/// What on one case moves at all, and so how often its board is drawn
/// again: 40 ms while weather, a creature, a flame or falling water may
/// move (their frames are 80 to 200 ms), 100 ms for the slow ones (a bob,
/// the waves, a glint, a breath, smoke, a train's bob), never for a board with nothing that moves. The
/// shortest step keeps the repaints of a still-looking board to what its
/// life needs (performance: a board of 12 x 12 on a low-end phone).
Duration? lifeStep(CaseDef c, Mode mode) {
  if (WeatherPlan.of(c, mode).kind != Weather.none) {
    return const Duration(milliseconds: 40);
  }
  var slow = false;
  final kinds = <String>{
    for (final x in c.cells)
      if (x.kind >= 0) c.kinds[x.kind].name,
  };
  if (kinds.any(fireKinds.contains) ||
      kinds.any(fallKinds.contains) ||
      kinds.any(frameMs.containsKey) ||
      kinds.any(frameEvents.containsKey) ||
      _animatedTops(c)) {
    return const Duration(milliseconds: 40);
  }
  for (var g = 0; g < c.grids.length; g++) {
    if (!LifePlan.of(c, g, WeatherPlan.of(c, mode), mode).isEmpty) {
      return const Duration(milliseconds: 40);
    }
  }
  final floors = <String?>{for (final a in c.areas) floorOf(a.name, c.setting)};
  if (floors.contains('water') || floors.contains('ice')) slow = true;
  if (kinds.any(lightKinds.contains) || kinds.contains('chimney')) slow = true;
  if (kinds.any(floatKinds.contains) || kinds.any(hangKinds.contains)) {
    slow = true;
  }
  for (var g = 0; g < c.grids.length; g++) {
    if (trainCars(c, g).isNotEmpty) slow = true;
  }
  return slow ? const Duration(milliseconds: 100) : null;
}

/// Whether a table of [c] may carry a top with drawn frames (a lantern, a
/// candle, the coffees: `table_tops.dart`), which plays them.
bool _animatedTops(CaseDef c) {
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind].name;
    if (!tableKinds.contains(kind)) continue;
    final room = c.areas[first.area].name;
    final names = <String>[
      ...kindTops[kind] ?? tableTops[room] ?? defaultTops,
      ...narrowKindTops[kind] ?? narrowTops[room] ?? defaultNarrowTops,
    ];
    if (names.any(animatedTops.contains)) return true;
  }
  return false;
}

/// The tops drawn with frames (owner, 2026-12-12): the lights' flame and
/// the coffees' steam.
const Set<String> animatedTops = <String>{...lightTops, 'narrow_coffees'};

/// The seconds since a board came alive, told to its painter only when a
/// new frame of its life is due ([step]): the clock of [BoardLife]. Never
/// started with reduced motion (APP-UX-020) or when [BoardLife.allowed] is
/// off.
class BoardClock extends ChangeNotifier implements ValueListenable<double> {
  BoardClock(TickerProvider vsync, this.step) {
    _ticker = vsync.createTicker(_tick);
  }

  /// How often the board is drawn again.
  final Duration step;
  late final Ticker _ticker;
  double _value = 0;
  int _frame = -1;

  @override
  double get value => _value;

  bool get running => _ticker.isActive;

  void start() {
    if (!_ticker.isActive) _ticker.start();
  }

  void _tick(Duration elapsed) {
    final frame = elapsed.inMicroseconds ~/ step.inMicroseconds;
    if (frame == _frame) return;
    _frame = frame;
    _value = elapsed.inMicroseconds / 1e6;
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}

/// Adds to [out], for `Canvas.drawRawPoints`, the middle of the art pixel
/// ([x], [y]) (art pixels of [p] from the top left of [square]).
void _points(List<double> out, Rect square, double p, double x, double y) {
  out
    ..add(square.left + (x + 0.5) * p)
    ..add(square.top + (y + 0.5) * p);
}

void _drawPixels(
  Canvas canvas,
  List<double> points,
  double size,
  Color colour,
) {
  if (points.isEmpty) return;
  canvas.drawRawPoints(
    ui.PointMode.points,
    Float32List.fromList(points),
    Paint()
      ..color = colour
      ..strokeWidth = size
      ..strokeCap = StrokeCap.square,
  );
}

/// What the weather does to the floors in the open at [t]: darker by up to
/// 10% in rain, with puddle glints (a 2 x 1 pixel of `#dff6fb` lit for one
/// 80 ms frame, about one every 1.2 s a square); a light dusting of snow
/// (single white pixels at fixed places, up to 4% of the floor). Drawn over
/// the floors, under the grid lines and everything on them.
void paintWeatherFloors(
  Canvas canvas,
  WeatherPlan plan,
  double? t,
  List<int> open,
  Rect Function(int index) rectOf,
  double cell,
) {
  if (t == null || open.isEmpty || plan.kind == Weather.none) return;
  final p = cell / gridArt;
  final dark = plan.darkAt(t);
  if (dark > 0) {
    final shade = Paint()..color = Color.fromRGBO(0, 0, 0, 0.10 * dark);
    for (final s in open) {
      canvas.drawRect(rectOf(s), shade);
    }
  }
  final glints = <double>[];
  if (plan.kind == Weather.rain && plan.fallingAt(t)) {
    final frame = (t / 0.08).floor();
    for (final s in open) {
      final h = mix(s, frame);
      if (h % 15 != 0) continue;
      final r = rectOf(s);
      final x = (mix(h, 1) % 30).toDouble();
      final y = (mix(h, 2) % 31).toDouble();
      _points(glints, r, p, x, y);
      _points(glints, r, p, x + 1, y);
    }
  }
  _drawPixels(canvas, glints, p, const Color(0xFFDFF6FB));
  final dust = plan.dustAt(t);
  if (dust > 0) {
    // 4% of a square's 1024 pixels.
    final n = (41 * dust).round();
    final flakes = <double>[];
    for (final s in open) {
      final r = rectOf(s);
      for (var i = 0; i < n; i++) {
        final h = mix(s * 64 + i, 0xD5);
        _points(flakes, r, p, (h % 32).toDouble(), ((h >> 8) % 32).toDouble());
      }
    }
    _drawPixels(canvas, flakes, p, const Color(0xFFFFFFFF));
  }
}

/// The rain or snow falling at [t] over the squares in the open, clipped to
/// them: rain 8 streaks a square (a 1-pixel line leaning one pixel right
/// over 3 down, `#aee6f5` at 70%), 6 art pixels a frame of 80 ms; snow 5
/// flakes a square (1 x 1, or 2 x 2 for three in ten, white at 86%), one
/// pixel a frame of 100 ms, swaying 1.5 pixels on a 2 s sine. On the art
/// pixel of the board, from fixed hashed starts.
void paintWeather(
  Canvas canvas,
  WeatherPlan plan,
  double? t,
  List<int> open,
  Path openPath,
  Rect Function(int index) rectOf,
  double cell,
) {
  if (!plan.fallingAt(t) || open.isEmpty) return;
  final p = cell / gridArt;
  canvas
    ..save()
    ..clipPath(openPath);
  if (plan.kind == Weather.rain) {
    final frame = (t! / 0.08).floor();
    final streaks = <double>[];
    for (final s in open) {
      final r = rectOf(s);
      for (var i = 0; i < 8; i++) {
        final h = mix(s * 8 + i, 0xA1);
        final x = (h % 32).toDouble();
        final y = ((((h >> 8) % 32) + frame * 6) % 32).toDouble();
        _points(streaks, r, p, x, y);
        _points(streaks, r, p, x, y + 1);
        _points(streaks, r, p, x + 1, y + 2);
        _points(streaks, r, p, x + 1, y + 3);
      }
    }
    _drawPixels(canvas, streaks, p, const Color(0xB3AEE6F5));
  } else {
    final frame = (t! / 0.1).floor();
    final small = <double>[];
    final large = <double>[];
    for (final s in open) {
      final r = rectOf(s);
      for (var i = 0; i < 5; i++) {
        final h = mix(s * 5 + i, 0x5E);
        final phase = unitOf(mix(h, 1)) * 2 * math.pi;
        final sway = (1.5 * math.sin(math.pi * t + phase)).round();
        final x = ((h % 32) + sway).toDouble();
        final y = ((((h >> 8) % 32) + frame) % 32).toDouble();
        if (h % 10 < 3) {
          _points(large, r, p, x + 0.5, y + 0.5);
        } else {
          _points(small, r, p, x, y);
        }
      }
    }
    _drawPixels(canvas, small, p, const Color(0xDBFFFFFF));
    _drawPixels(canvas, large, p * 2, const Color(0xDBFFFFFF));
  }
  canvas.restore();
}

/// The glint crossing an ice square at [t] (a 3-pixel diagonal of white),
/// on every square of [ice].
void paintGlints(
  Canvas canvas,
  double? t,
  Iterable<int> ice,
  Rect Function(int index) rectOf,
  double cell,
) {
  if (t == null) return;
  final p = cell / gridArt;
  final points = <double>[];
  for (final s in ice) {
    final g = glintAt(s, t);
    if (g == null) continue;
    final r = rectOf(s);
    final d = (g * 26).floor() + 2.0;
    for (var i = 0; i < 3; i++) {
      _points(points, r, p, d + i, d + i);
    }
  }
  _drawPixels(canvas, points, p, const Color(0xFFFFFFFF));
}

/// The smoke of a chimney (or a fire outdoors) on [box] at [t]: 2 x 2 grey
/// puffs that rise 8 art pixels from the top of the drawing and fade, one
/// every 1.5 s, each living 2 s.
void paintSmoke(Canvas canvas, double? t, int square, Rect box, double cell) {
  if (t == null) return;
  final p = cell / gridArt;
  final phase = unitOf(mix(square, 0x5C)) * 1.5;
  final newest = ((t + phase) / 1.5).floor();
  for (var n = newest - 1; n <= newest; n++) {
    final age = t + phase - n * 1.5;
    if (age < 0 || age >= 2) continue;
    final x = box.center.dx + (mix(square, n) % 3 - 1) * p;
    final y = box.top + p * (1 - 4 * age);
    canvas.drawRect(
      Rect.fromLTWH(x - p, y - p, 2 * p, 2 * p),
      Paint()..color = Color.fromRGBO(0xC2, 0xBC, 0xBF, 0.7 * (1 - age / 2)),
    );
  }
}

/// The creatures of [plan] at [t], each from its drawing under
/// `assets/art/life/` ([drawing] null: not drawn, not shown), on the board's
/// art pixel, each at its own size ([Critter.pixel]); never on a square
/// [blocked] says no to (a head stands there, or a hint's mark): one seen
/// there before scurries off ([stir], [critterFrames]); one on an object on
/// its perch ([perch]).
void paintLife(
  Canvas canvas,
  LifePlan plan,
  double? t,
  ui.Image? Function(String key) drawing,
  Rect Function(int index) rectOf,
  double cell,
  bool Function(int square, Critter kind) blocked, [
  CritterStir? stir,
  PerchFinder? perch,
  int? Function(int square, Offset foot)? footSquare,
]) {
  for (final (_, c, image) in critterFrames(
    plan,
    t,
    drawing,
    blocked,
    stir,
    perch,
    footSquare,
  )) {
    paintCritter(canvas, c, image, rectOf, cell);
  }
}

/// Draws one critter [c] from [image], its soft shadow first, on the
/// square [rectOf] gives (R26-2: the board draws each between the rows,
/// in depth order, `CaseGrid`).
void paintCritter(
  Canvas canvas,
  CritterAt c,
  ui.Image image,
  Rect Function(int index) rectOf,
  double cell,
) {
  // Its soft shadow first, under its feet ([critterShadow]): an oval,
  // darker in its inner half.
  final shadow = critterShadow(
    c,
    rectOf(c.square),
    cell,
    image.width,
    image.height,
  );
  if (shadow != null) {
    final (oval, alpha) = shadow;
    final ink = Paint()..color = shadowInk.withValues(alpha: alpha / 2);
    canvas
      ..drawOval(oval, ink)
      ..drawOval(
        Rect.fromCenter(
          center: oval.center,
          width: oval.width * 0.6,
          height: oval.height * 0.6,
        ),
        ink,
      );
  }
  final dest = critterBox(c, rectOf(c.square), cell, image.width, image.height);
  canvas.save();
  if (c.flip) {
    canvas
      ..translate(dest.center.dx, 0)
      ..scale(-1, 1)
      ..translate(-dest.center.dx, 0);
  }
  canvas
    ..drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      dest,
      Paint()
        ..filterQuality = ui.FilterQuality.none
        ..color = Color.fromRGBO(0, 0, 0, c.alpha),
    )
    ..restore();
}
