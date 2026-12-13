/// The shipped case packs as a list of slots. Each slot is a pinned seed
/// and a configuration, so the packs can be rebuilt byte for byte.
library;

import 'dart:math';

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/model.dart' show lostThings, randomIdPrefix;
import '../engine/story.dart' show Mode, catFinds;
import 'gen_config.dart';

/// One kind of case inside a tier and how many of it to make.
class _Shape {
  const _Shape(
    this.count,
    this.grids, {
    this.irregular = false,
    this.liar = false,
    this.noTouch = false,
    this.traits = false,
  });
  final int count;
  final List<(int, int)> grids;
  final bool irregular;
  final bool liar;
  final bool noTouch;
  final bool traits;
}

// Two hundred a level since 2026-12-09 (owner: "in the game let's increase
// the count to 200 per difficulty level"; all six levels, all three modes),
// a hundred from 2026-12-01 until then, in the same proportions of shapes.
// The printed books' slots stand among them (TODO 284, GEN-085).
const Map<Tier, List<_Shape>> _plan = <Tier, List<_Shape>>{
  Tier.tutorial: <_Shape>[
    _Shape(200, <(int, int)>[(4, 4)]),
  ],
  Tier.easy: <_Shape>[
    _Shape(100, <(int, int)>[(5, 5)]),
    _Shape(100, <(int, int)>[(6, 6)]),
  ],
  Tier.normal: <_Shape>[
    _Shape(100, <(int, int)>[(6, 6)]),
    _Shape(100, <(int, int)>[(7, 7)]),
  ],
  Tier.hard: <_Shape>[
    _Shape(50, <(int, int)>[(7, 7)], traits: true),
    _Shape(50, <(int, int)>[(8, 8)], traits: true),
    _Shape(34, <(int, int)>[(4, 4), (4, 4)]),
    _Shape(34, <(int, int)>[(6, 8)], traits: true),
    _Shape(32, <(int, int)>[(8, 8)], irregular: true),
  ],
  Tier.expert: <_Shape>[
    // A hundred since 2026-12-01 (owner), in the proportions of the 36
    // there were (12, 8, 8, 8); doubled on 2026-12-09.
    _Shape(68, <(int, int)>[(8, 8)], traits: true),
    _Shape(44, <(int, int)>[(9, 9)], traits: true),
    _Shape(44, <(int, int)>[(7, 7)], liar: true),
    _Shape(44, <(int, int)>[(8, 8)], noTouch: true),
  ],
  // "Very hard" (owner, 2026-11-27): the three largest sizes the generator
  // makes in reasonable time, a third each; a hundred since 2026-12-01
  // (owner), sixty before; two hundred since 2026-12-09. 13 to 15 are to
  // follow (TODO 104).
  Tier.huge: <_Shape>[
    _Shape(68, <(int, int)>[(10, 10)], traits: true),
    _Shape(66, <(int, int)>[(11, 11)], traits: true),
    _Shape(66, <(int, int)>[(12, 12)], traits: true),
  ],
};

/// The range of the draw a case made on request took for its title until
/// 2026-12-11, when the titles were retired (owner, batch 6: "retire the
/// case titles"; GEN-033): the draw stays, so that a seed draws the same
/// place, shape and lost thing as before.
const int _retiredTitleDraw = 120;

/// A fresh case of [tier] made on request (GEN-037): a shape from the
/// tier's plan and a setting drawn from [seed]. Same seed, same config.
/// The id is not a shipped id, so it never gets a solved tick.
GenConfig randomConfig(Tier tier, int seed) {
  final rnd = Random(seed);
  final shapes = _plan[tier]!;
  final shape = shapes[rnd.nextInt(shapes.length)];
  final setting = settings[rnd.nextInt(settings.length)].id;
  // The draw the title took until 2026-12-11 (GEN-033, retired), kept so
  // that a seed still draws the place and the shape it drew before.
  rnd.nextInt(_retiredTitleDraw);
  return GenConfig(
    id: '$randomIdPrefix${tier.name}-$seed',
    tier: tier,
    setting: setting,
    grids: shape.grids,
    seed: seed,
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
  );
}

/// No slot has a moved seed (2026-12-03, GEN-067). Until then the Very
/// hard slots of each mode carried a table of seeds moved on by hand,
/// searched with `tool/try_slot.dart` under a time limit whenever a rule
/// changed (`_hugeReseed`, `_christmasReseed`, `_catReseed`; the history is
/// in docs/History.md). Every draw is now bounded by a count of squares
/// tried (`GenConfig.searchBudget`), so a slot never stalls on one unlucky
/// scene and its own seed always serves.

/// Every slot of [tier], in pack order. Settings rotate so each pack
/// visits every place.
List<GenConfig> campaign(Tier tier) {
  final out = <GenConfig>[];
  for (final shape in _plan[tier]!) {
    for (var i = 0; i < shape.count; i++) {
      final number = out.length + 1;
      out.add(_slot(tier, shape, number, 0));
    }
  }
  return out;
}

/// Slot [number] of [tier] (from 1) with its seed moved on by [reseed]:
/// what `tool/try_slot.dart` tries when a slot's own seed takes too long.
GenConfig campaignSlot(Tier tier, int number, {required int reseed}) {
  // Slot 0 or below used to come back as a slot of the first shape.
  if (number < 1) throw RangeError.range(number, 1, null, 'number');
  var first = 1;
  for (final shape in _plan[tier]!) {
    if (number < first + shape.count) {
      return _slot(tier, shape, number, reseed);
    }
    first += shape.count;
  }
  throw RangeError.range(number, 1, first - 1, 'number');
}

GenConfig _slot(Tier tier, _Shape shape, int number, int reseed) => GenConfig(
  id: '${tier.name}-${number.toString().padLeft(3, '0')}',
  tier: tier,
  setting: settings[(number - 1) % settings.length].id,
  grids: shape.grids,
  // Slots are 7919 apart, so a slot moved on a little meets no other.
  seed: tier.index * 100000 + number * 7919 + reseed,
  irregular: shape.irregular,
  liar: shape.liar,
  noTouch: shape.noTouch,
  traits: shape.traits,
);

/// The name of the Christmas pack: its file, its variable, its case ids.
const String christmasPack = 'christmas';

/// The levels the Christmas pack has, easiest first: all six since the
/// evening of 2026-12-01, when the cast grew to twelve (owner). A grid of
/// side n holds n pieces, what is lost and n - 1 of the cast, so twelve
/// by twelve, the largest "Very hard" grid, takes eleven of the twelve.
const List<Tier> christmasTiers = Tier.values;

/// The shapes of a Christmas level: those of the everyday level of the
/// same name, a hundred cases each (owner ruling 2026-12-01: "the same
/// levels"). Where the everyday shape gives people looks, the cast is
/// given looks in the same way (GEN-042).
List<_Shape> _christmasShapes(Tier tier) {
  if (!christmasTiers.contains(tier)) {
    throw ArgumentError.value(tier, 'tier', 'no Christmas cases of it');
  }
  return _plan[tier]!;
}

/// How many of the Christmas cast some room of [s] is open to (GEN-071):
/// twelve in a place with a room outdoors. The Snow Train was open to
/// seven from the night of 2026-12-05 (owner, problem 105: no reindeer in
/// the train; every room indoors, none for animals) until the night of
/// 2026-12-10, when its platform, wood, shore and field came (GEN-092) and
/// Frosty and the reindeer could stand outside the cars again; since
/// 2026-12-12 the station's platforms and yard (GEN-100) let them.
int christmasCastRoom(SettingDef s) =>
    christmasCast.where((CastMember m) => s.areas.any(m.mayBeIn)).length;

/// The pieces of a case on [grids]: one per row of each, as
/// [GenConfig.people] counts them.
int _pieces(List<(int, int)> grids) =>
    grids.fold(0, (int sum, (int, int) g) => sum + (g.$1 < g.$2 ? g.$1 : g.$2));

/// The Christmas place for a case of [people] pieces whose turn falls to
/// place [turn]: that place when its rooms are open to the [people] - 1 of
/// the cast the case takes, else the next one that is (GEN-071 as amended
/// on the night of 2026-12-05: a Very hard grid of twelve takes eleven of
/// the cast, more than the seven a Snow Train is open to).
SettingDef christmasPlaceFor(int turn, int people) {
  final n = christmasSettings.length;
  for (var i = 0; i < n; i++) {
    final s = christmasSettings[(turn + i) % n];
    if (christmasCastRoom(s) >= people - 1) return s;
  }
  throw StateError('no Christmas place holds a cast of ${people - 1}');
}

/// A fresh Christmas case of [tier] made on request, as [randomConfig]
/// makes an everyday one: the shape, the place and what is lost are drawn
/// from [seed].
GenConfig randomChristmasConfig(Tier tier, int seed) {
  final shapes = _christmasShapes(tier);
  final rnd = Random(seed);
  final shape = shapes[rnd.nextInt(shapes.length)];
  final setting = christmasPlaceFor(
    rnd.nextInt(christmasSettings.length),
    _pieces(shape.grids),
  ).id;
  // The draw the title took until 2026-12-11 (GEN-033, retired), kept so
  // that a seed still draws the place and the shape it drew before.
  rnd.nextInt(_retiredTitleDraw);
  return GenConfig(
    id: '$randomIdPrefix$christmasPack-${tier.name}-$seed',
    tier: tier,
    setting: setting,
    grids: shape.grids,
    seed: seed,
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    lost: lostThings[rnd.nextInt(lostThings.length)],
  );
}

/// Every slot of the Christmas pack, in pack order. The places take turns,
/// and so do the things that get lost, one step out of line with the
/// places so that every place loses every thing.
List<GenConfig> christmasCampaign() {
  final out = <GenConfig>[];
  final things = lostThings.length;
  for (final tier in christmasTiers) {
    var number = 0;
    for (final shape in _christmasShapes(tier)) {
      for (var i = 0; i < shape.count; i++) {
        final slot = out.length;
        // Numbered within the level, as the tier packs are.
        number++;
        final id =
            '$christmasPack-${tier.name}-'
            '${number.toString().padLeft(3, '0')}';
        out.add(
          GenConfig(
            id: id,
            tier: tier,
            setting: christmasPlaceFor(
              slot % christmasSettings.length,
              _pieces(shape.grids),
            ).id,
            grids: shape.grids,
            seed: 900000 + tier.index * 100000 + number * 7919,
            irregular: shape.irregular,
            liar: shape.liar,
            noTouch: shape.noTouch,
            traits: shape.traits,
            lost: lostThings[(slot + slot ~/ things) % things],
          ),
        );
      }
    }
  }
  return out;
}

/// Slot [number] (from 1) of the Christmas level [tier] with its seed
/// moved on by [reseed]: what `tool/try_slot.dart` tries.
GenConfig christmasSlot(Tier tier, int number, {required int reseed}) {
  final id = '$christmasPack-${tier.name}-${number.toString().padLeft(3, '0')}';
  final cfg = christmasCampaign().firstWhere(
    (GenConfig c) => c.id == id,
    orElse: () => throw RangeError.value(
      number,
      'number',
      'the Christmas ${tier.name} level has no such slot',
    ),
  );
  return GenConfig(
    id: cfg.id,
    tier: cfg.tier,
    setting: cfg.setting,
    grids: cfg.grids,
    seed: cfg.seed + reseed,
    irregular: cfg.irregular,
    liar: cfg.liar,
    noTouch: cfg.noTouch,
    traits: cfg.traits,
    lost: cfg.lost,
  );
}

/// Whether a case of the shape [grids] can be drawn in [place] at all: in a
/// case of two grids each grid takes some of the place's rooms, and a room
/// named for one grid stands only there (GEN-057). Until 2026-12-03 the
/// Cat Cafe had only the Reading Nook and the Hall upstairs while the Play
/// Room and the Nap Room waited for their drawings (GEN-064), and a grid of
/// four by four wants three rooms; with the Nap Room every place of every
/// mode holds two grids, and this stays for a room that waits. The same
/// sums as `drawScene`, for a grid without its corners cut.
bool holdsShape(SettingDef place, List<(int, int)> grids) {
  if (grids.length < 2) return true;
  final rooms = place.areas.length;
  final first = max(
    2,
    min(rooms ~/ 2, sqrt(grids[0].$1 * grids[0].$2).round() - 1),
  );
  final second = max(
    2,
    min(rooms - first, sqrt(grids[1].$1 * grids[1].$2).round() - 1),
  );
  int on(int g) =>
      place.areas.where((AreaSpec a) => a.grid == null || a.grid == g).length;
  return first + second <= rooms && on(0) >= first && on(1) >= second;
}

/// The id of the place of [places] whose turn it is, [turn], or of the
/// next one after it that can hold the slot's [shape] ([holdsShape]).
String _holding(List<SettingDef> places, int turn, _Shape shape) {
  for (var i = 0; i < places.length; i++) {
    final place = places[(turn + i) % places.length];
    if (holdsShape(place, shape.grids)) return place.id;
  }
  throw StateError('no place holds ${shape.grids}');
}

/// The name of the Cats pack: its file, its variable, its case ids
/// ("cat-easy-003"; GEN-061).
const String catPack = 'cat';

/// Slot [number] (from 1) of the Cats level [tier], its seed moved on by
/// [reseed] (GEN-061). The Cats levels have the shapes of the Detective
/// levels of the same name (owner, 2026-12-02: "each with its own cases",
/// "levels as today"). The twelve cat places take turns as the Detective
/// ones do; the ten finds take theirs by the case's number (`findOf`).
GenConfig _catSlot(Tier tier, _Shape shape, int number, int reseed) {
  final id = '$catPack-${tier.name}-${number.toString().padLeft(3, '0')}';
  return GenConfig(
    id: id,
    tier: tier,
    setting: _holding(catSettings, (number - 1) % catSettings.length, shape),
    grids: shape.grids,
    // Slots are 7919 apart, as in the other packs, and the pack's seeds
    // start where no other pack's do.
    seed: 2000000 + tier.index * 100000 + number * 7919 + reseed,
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    find: catFinds[(number - 1) % catFinds.length].name,
  );
}

/// Every slot of the Cats pack, in pack order: the six levels, easiest
/// first, a hundred each (GEN-061).
List<GenConfig> catCampaign() => <GenConfig>[
  for (final tier in Tier.values)
    ...() {
      final out = <GenConfig>[];
      for (final shape in _plan[tier]!) {
        for (var i = 0; i < shape.count; i++) {
          final number = out.length + 1;
          out.add(_catSlot(tier, shape, number, 0));
        }
      }
      return out;
    }(),
];

/// Slot [number] (from 1) of the Cats level [tier] with its seed moved on
/// by [reseed]: what `tool/try_slot.dart` tries.
GenConfig catSlot(Tier tier, int number, {required int reseed}) {
  if (number < 1) throw RangeError.range(number, 1, null, 'number');
  var first = 1;
  for (final shape in _plan[tier]!) {
    if (number < first + shape.count) {
      return _catSlot(tier, shape, number, reseed);
    }
    first += shape.count;
  }
  throw RangeError.range(number, 1, first - 1, 'number');
}

/// A fresh Cats case of [tier] made on request (GEN-037): a shape, one of
/// the cat places drawn from [seed]. Its find is the one its id gives
/// (`findOf` reads the id's last number, which is [seed]).
GenConfig randomCatConfig(Tier tier, int seed) {
  final rnd = Random(seed);
  final shapes = _plan[tier]!;
  final shape = shapes[rnd.nextInt(shapes.length)];
  final setting = _holding(catSettings, rnd.nextInt(catSettings.length), shape);
  // The draw the title took until 2026-12-11 (GEN-033, retired), kept so
  // that a seed still draws the place and the shape it drew before.
  rnd.nextInt(_retiredTitleDraw);
  return GenConfig(
    id: '$randomIdPrefix$catPack-${tier.name}-$seed',
    tier: tier,
    setting: setting,
    grids: shape.grids,
    seed: seed,
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    find: catFinds[(seed - 1).abs() % catFinds.length].name,
  );
}

/// A fresh case of [tier] for the door of [mode] (GEN-037, GEN-061).
///
/// With [places] (setting ids) or [sizes] (the grids as a list row says
/// them, [shapeName]: "6x6", "4x4 + 4x4") the case is drawn among them
/// (owner, 2026-12-14: "Generate a random case" follows the filter of the
/// mode's list; GEN-105): its place one of [places] that can hold the
/// shape, its shape one of the level's own shapes named in [sizes]. A
/// field that leaves nothing in this level or this mode (a size another
/// level has, a place of another mode) is let go, as an empty one is.
/// Without either, the draw of before, seed for seed.
GenConfig randomConfigFor(
  Mode mode,
  Tier tier,
  int seed, {
  Set<String> places = const <String>{},
  Set<String> sizes = const <String>{},
}) {
  if (places.isEmpty && sizes.isEmpty) {
    return switch (mode) {
      Mode.detective => randomConfig(tier, seed),
      Mode.cat => randomCatConfig(tier, seed),
      Mode.christmas => randomChristmasConfig(tier, seed),
    };
  }
  final rnd = Random(seed);
  final all = _plan[tier]!;
  final named = all.where((s) => sizes.contains(shapeName(s.grids))).toList();
  final shapes = named.isEmpty ? all : named;
  final modePlaces = switch (mode) {
    Mode.detective => settings,
    Mode.cat => catSettings,
    Mode.christmas => christmasSettings,
  };
  bool holds(SettingDef p, _Shape s) =>
      holdsShape(p, s.grids) &&
      (mode != Mode.christmas || christmasCastRoom(p) >= _pieces(s.grids) - 1);
  List<(_Shape, SettingDef)> pairs(Iterable<SettingDef> among) =>
      <(_Shape, SettingDef)>[
        for (final s in shapes)
          for (final p in among)
            if (holds(p, s)) (s, p),
      ];
  var choice = pairs(modePlaces.where((p) => places.contains(p.id)));
  if (choice.isEmpty) choice = pairs(modePlaces);
  final (shape, place) = choice[rnd.nextInt(choice.length)];
  final prefix = switch (mode) {
    Mode.detective => '',
    Mode.cat => '$catPack-',
    Mode.christmas => '$christmasPack-',
  };
  return GenConfig(
    id: '$randomIdPrefix$prefix${tier.name}-$seed',
    tier: tier,
    setting: place.id,
    grids: shape.grids,
    seed: seed,
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    find: mode == Mode.cat
        ? catFinds[(seed - 1).abs() % catFinds.length].name
        : null,
    lost: mode == Mode.christmas
        ? lostThings[rnd.nextInt(lostThings.length)]
        : null,
  );
}

/// The grids of a case as a list row and the filter say them: "6x8",
/// "4x4 + 4x4" (rows by columns; `CaseFilter.sizeOf`).
String shapeName(List<(int, int)> grids) =>
    grids.map(((int, int) g) => '${g.$1}x${g.$2}').join(' + ');
