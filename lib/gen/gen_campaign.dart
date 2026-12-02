/// The shipped case packs as a list of slots. Each slot is a pinned seed
/// and a configuration, so the packs can be rebuilt byte for byte.
library;

import 'dart:math';

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/settings.dart';
import '../data/title_words.dart' show catTitleAdjectives;
import '../engine/model.dart' show lostThings, randomIdPrefix;
import '../engine/story.dart' show Mode, catFinds;
import 'gen_config.dart';
import 'gen_scene.dart' show christmasTitleCount, titleCount;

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

const Map<Tier, List<_Shape>> _plan = <Tier, List<_Shape>>{
  Tier.tutorial: <_Shape>[
    _Shape(100, <(int, int)>[(4, 4)]),
  ],
  Tier.easy: <_Shape>[
    _Shape(50, <(int, int)>[(5, 5)]),
    _Shape(50, <(int, int)>[(6, 6)]),
  ],
  Tier.normal: <_Shape>[
    _Shape(50, <(int, int)>[(6, 6)]),
    _Shape(50, <(int, int)>[(7, 7)]),
  ],
  Tier.hard: <_Shape>[
    _Shape(25, <(int, int)>[(7, 7)], traits: true),
    _Shape(25, <(int, int)>[(8, 8)], traits: true),
    _Shape(17, <(int, int)>[(4, 4), (4, 4)]),
    _Shape(17, <(int, int)>[(6, 8)], traits: true),
    _Shape(16, <(int, int)>[(8, 8)], irregular: true),
  ],
  Tier.expert: <_Shape>[
    // A hundred since 2026-12-01 (owner), in the proportions of the 36
    // there were (12, 8, 8, 8).
    _Shape(34, <(int, int)>[(8, 8)], traits: true),
    _Shape(22, <(int, int)>[(9, 9)], traits: true),
    _Shape(22, <(int, int)>[(7, 7)], liar: true),
    _Shape(22, <(int, int)>[(8, 8)], noTouch: true),
  ],
  // "Very hard" (owner, 2026-11-27): the three largest sizes the generator
  // makes in reasonable time, a third each; a hundred since 2026-12-01
  // (owner), sixty before. 13 to 15 are to follow (TODO 104).
  Tier.huge: <_Shape>[
    _Shape(34, <(int, int)>[(10, 10)], traits: true),
    _Shape(33, <(int, int)>[(11, 11)], traits: true),
    _Shape(33, <(int, int)>[(12, 12)], traits: true),
  ],
};

/// Title indexes each tier may use per setting; the rest are for
/// [randomConfig].
const int _titlesPerTier = 10;

/// How many times the settings have all had a turn before slot [number].
/// A tier larger than its share of titles would repeat one: refuse it.
int titleRound(int number) {
  final round = (number - 1) ~/ settings.length;
  if (round >= _titlesPerTier) {
    throw StateError(
      'a tier holds at most ${_titlesPerTier * settings.length} cases '
      'before titles repeat',
    );
  }
  return round;
}

/// A fresh case of [tier] made on request (GEN-037): a shape from the
/// tier's plan, a setting and a title drawn from [seed]. Same seed, same
/// config. The id is not a shipped id, so it never gets a solved tick.
GenConfig randomConfig(Tier tier, int seed) {
  final rnd = Random(seed);
  final shapes = _plan[tier]!;
  final shape = shapes[rnd.nextInt(shapes.length)];
  final reserved = Tier.values.length * _titlesPerTier;
  return GenConfig(
    id: '$randomIdPrefix${tier.name}-$seed',
    tier: tier,
    setting: settings[rnd.nextInt(settings.length)].id,
    grids: shape.grids,
    seed: seed,
    titleIndex: reserved + rnd.nextInt(titleCount - reserved),
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
  );
}

/// The slots of the very hard pack whose own seed does not give a case in
/// reasonable time, and how far their seed is moved on (found with
/// `tool/try_slot.dart` under a time limit, 2026-11-27; found again on
/// 2026-11-29, when the statement mix and the door rule changed every draw,
/// and three times on 2026-12-01: when landmarks and long objects did, for
/// the hundred slots after someone on an object stopped being beside it
/// (GEN-047), that evening, when every area gained long objects and
/// people scarves, and once more late that day, when rooms began to show
/// what they are named after (GEN-048) and fences to turn corners, and
/// once more that night, when nobody on an object was any longer said to be
/// beside one of its kind (GEN-049) and the counters and shelves moved.
/// The last full search gave each seed 40 seconds with eight at work at
/// once (`output/progress/huge_reseed_p20_2026-12-01.txt`). Later that
/// night the diving board was fixed at the pool's edge (GEN-050), which
/// changes only Hotel scenes: the three Hotel slots after the one where
/// the build stopped (70, 82, 94) were searched again the same way
/// (`output/progress/huge_reseed_g50_2026-12-01.txt`); 70 moved from 2 to
/// 5, 94 from 0 to 4, 82 stays. Searched again in full on 2026-12-02, when the
/// misfits of the emulator sweep left their rooms and a pier came to touch
/// water (GEN-051), the same way (`output/progress/huge_reseed_misfit_2026-12-02.txt`,
/// 571 s), and in full once more the same day, when every misfit left its
/// room (`huge_reseed_misfit2_2026-12-02.txt`, 460 s), and in full again that
/// evening, after the map viewers' report (GEN-053 to GEN-058,
/// `huge_reseed_mapsense_2026-12-02.txt`, 710 s, six at once), and in full
/// once more late that day for the ruby round (the silent piece a thing,
/// GEN-059; the extras rules, GEN-062 and GEN-063; the one free square of
/// the logic solver; `huge_reseed_ruby_2026-12-02.txt`, 633 s, six at
/// once): 31 of the 100 slots are moved on. *Why pinned
/// here:* on grids this large one unlucky scene can keep the checks busy
/// for an hour, and a pack must rebuild the same on every machine, so a
/// time limit cannot be part of the build itself.
const Map<int, int> _hugeReseed = <int, int>{
  21: 1,
  26: 1,
  36: 1,
  40: 1,
  51: 1,
  57: 1,
  58: 1,
  59: 2,
  67: 1,
  68: 4,
  69: 2,
  71: 2,
  72: 1,
  73: 2,
  75: 2,
  76: 1,
  78: 2,
  81: 1,
  82: 3,
  86: 1,
  87: 2,
  88: 4,
  89: 3,
  90: 2,
  91: 1,
  92: 7,
  93: 1,
  94: 2,
  95: 3,
  97: 1,
  99: 1,
};

/// Every slot of [tier], in pack order. Settings rotate so each pack
/// visits every place.
List<GenConfig> campaign(Tier tier) {
  final out = <GenConfig>[];
  for (final shape in _plan[tier]!) {
    for (var i = 0; i < shape.count; i++) {
      final number = out.length + 1;
      out.add(
        _slot(
          tier,
          shape,
          number,
          tier == Tier.huge ? _hugeReseed[number] ?? 0 : 0,
        ),
      );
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
  // Unique within the slot's setting: the settings take turns.
  titleIndex: tier.index * _titlesPerTier + titleRound(number),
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

/// The slots of the Christmas pack whose own seed does not give a case in
/// reasonable time, by case id, and how far their seed is moved on: the
/// same remedy as [_hugeReseed], for the same reason. Only "Very hard"
/// slots need it: searched again that night of 2026-12-01 like the everyday
/// ones (GEN-049 and the counters and shelves; 40 seconds a seed, eight at
/// work at once, `output/progress/christmas_reseed_p20_2026-12-01.txt`),
/// and in full again on 2026-12-02 when the misfits left their rooms and the
/// Christmas Kitchen, Pantry and Workshop changed (GEN-029,
/// `christmas_reseed_misfit_2026-12-02.txt`, 438 s), and once more the same
/// day when every misfit left its room (`christmas_reseed_misfit2_2026-12-02.txt`,
/// 249 s), and in full again that evening after the map viewers' report
/// (`christmas_reseed_mapsense_2026-12-02.txt`, 478 s), and in full once
/// more late that day for the ruby round, over the twelve places of
/// GEN-061 (`christmas_reseed_ruby_2026-12-02.txt`, 389 s): 25 of the
/// hundred are moved on.
const Map<String, int> _christmasReseed = <String, int>{
  'christmas-huge-001': 1,
  'christmas-huge-026': 2,
  'christmas-huge-040': 2,
  'christmas-huge-042': 1,
  'christmas-huge-053': 2,
  'christmas-huge-054': 3,
  'christmas-huge-056': 1,
  'christmas-huge-057': 1,
  'christmas-huge-064': 1,
  'christmas-huge-068': 1,
  'christmas-huge-069': 2,
  'christmas-huge-071': 2,
  'christmas-huge-072': 2,
  'christmas-huge-074': 1,
  'christmas-huge-075': 4,
  'christmas-huge-077': 1,
  'christmas-huge-078': 2,
  'christmas-huge-080': 4,
  'christmas-huge-085': 1,
  'christmas-huge-086': 1,
  'christmas-huge-087': 3,
  'christmas-huge-089': 1,
  'christmas-huge-091': 2,
  'christmas-huge-094': 1,
  'christmas-huge-100': 1,
};

/// A fresh Christmas case of [tier] made on request, as [randomConfig]
/// makes an everyday one: the shape, the place, what is lost and the title
/// are drawn from [seed].
GenConfig randomChristmasConfig(Tier tier, int seed) {
  final shapes = _christmasShapes(tier);
  final rnd = Random(seed);
  final shape = shapes[rnd.nextInt(shapes.length)];
  return GenConfig(
    id: '$randomIdPrefix$christmasPack-${tier.name}-$seed',
    tier: tier,
    setting: christmasSettings[rnd.nextInt(christmasSettings.length)].id,
    grids: shape.grids,
    seed: seed,
    titleIndex: rnd.nextInt(christmasTitleCount),
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    lost: lostThings[rnd.nextInt(lostThings.length)],
  );
}

/// Every slot of the Christmas pack, in pack order. The places take turns,
/// and so do the things that get lost, one step out of line with the
/// places so that every place loses every thing. Each run of as many slots
/// as there are things loses each thing once under one adjective, which
/// makes every title of the pack different.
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
        if (slot ~/ things >= christmasTitleCount) {
          throw StateError(
            'the Christmas pack holds at most '
            '${christmasTitleCount * things} cases before titles repeat',
          );
        }
        out.add(
          GenConfig(
            id: id,
            tier: tier,
            setting: christmasSettings[slot % christmasSettings.length].id,
            grids: shape.grids,
            seed:
                900000 +
                tier.index * 100000 +
                number * 7919 +
                (_christmasReseed[id] ?? 0),
            titleIndex: slot ~/ things,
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
/// moved on by [reseed] instead of what the table says: what
/// `tool/try_slot.dart` tries.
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
    seed: cfg.seed - (_christmasReseed[id] ?? 0) + reseed,
    titleIndex: cfg.titleIndex,
    irregular: cfg.irregular,
    liar: cfg.liar,
    noTouch: cfg.noTouch,
    traits: cfg.traits,
    lost: cfg.lost,
  );
}

/// Whether a case of the shape [grids] can be drawn in [place] at all: in a
/// case of two grids each grid takes some of the place's rooms, and a room
/// named for one grid stands only there (GEN-057). The Cat Cafe has only
/// the Reading Nook and the Hall upstairs while the Play Room and the Nap
/// Room wait for their drawings (GEN-064), and a grid of four by four wants
/// three rooms. The same sums as `drawScene`, for a grid without its
/// corners cut.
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

/// The slots of the Cats pack whose own seed does not give a case in
/// reasonable time, by case id, and how far their seed is moved on: the
/// same remedy as [_hugeReseed], for the same reason, found the same way
/// on 2026-12-02 (`output/progress/cat_reseed_ruby_2026-12-02.txt`, 441 s,
/// six at once, 40 seconds a seed): 24 of the hundred are moved on.
const Map<String, int> _catReseed = <String, int>{
  'cat-huge-019': 1,
  'cat-huge-037': 1,
  'cat-huge-038': 1,
  'cat-huge-040': 1,
  'cat-huge-045': 1,
  'cat-huge-048': 1,
  'cat-huge-056': 1,
  'cat-huge-063': 2,
  'cat-huge-068': 1,
  'cat-huge-070': 1,
  'cat-huge-073': 1,
  'cat-huge-077': 1,
  'cat-huge-079': 1,
  'cat-huge-082': 2,
  'cat-huge-083': 1,
  'cat-huge-084': 1,
  'cat-huge-085': 2,
  'cat-huge-087': 2,
  'cat-huge-088': 4,
  'cat-huge-091': 1,
  'cat-huge-094': 1,
  'cat-huge-097': 3,
  'cat-huge-098': 5,
  'cat-huge-099': 4,
};

/// Slot [number] (from 1) of the Cats level [tier], its seed moved on by
/// [reseed] (GEN-061). The Cats levels have the shapes of the Detective
/// levels of the same name (owner, 2026-12-02: "each with its own cases",
/// "levels as today"). The twelve cat places take turns as the Detective
/// ones do; the ten finds take theirs by the case's number (`findOf`), and
/// the title names the find, with an adjective that moves on every ten
/// cases, so that no two titles of the pack are the same.
GenConfig _catSlot(Tier tier, _Shape shape, int number, int reseed) {
  final id = '$catPack-${tier.name}-${number.toString().padLeft(3, '0')}';
  final turn = (tier.index * 100 + number - 1) ~/ catFinds.length;
  if (turn >= catTitleAdjectives.length) {
    throw StateError(
      'the Cats pack holds at most '
      '${catTitleAdjectives.length * catFinds.length} cases before titles '
      'repeat',
    );
  }
  return GenConfig(
    id: id,
    tier: tier,
    setting: _holding(catSettings, (number - 1) % catSettings.length, shape),
    grids: shape.grids,
    // Slots are 7919 apart, as in the other packs, and the pack's seeds
    // start where no other pack's do.
    seed: 2000000 + tier.index * 100000 + number * 7919 + reseed,
    titleIndex: turn,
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
          final id =
              '$catPack-${tier.name}-${number.toString().padLeft(3, '0')}';
          out.add(_catSlot(tier, shape, number, _catReseed[id] ?? 0));
        }
      }
      return out;
    }(),
];

/// Slot [number] (from 1) of the Cats level [tier] with its seed moved on
/// by [reseed] instead of what the table says: what `tool/try_slot.dart`
/// tries.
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
/// the cat places and a title drawn from [seed]. Its find is the one its
/// id gives (`findOf` reads the id's last number, which is [seed]), and
/// the title names it.
GenConfig randomCatConfig(Tier tier, int seed) {
  final rnd = Random(seed);
  final shapes = _plan[tier]!;
  final shape = shapes[rnd.nextInt(shapes.length)];
  return GenConfig(
    id: '$randomIdPrefix$catPack-${tier.name}-$seed',
    tier: tier,
    setting: _holding(catSettings, rnd.nextInt(catSettings.length), shape),
    grids: shape.grids,
    seed: seed,
    titleIndex: rnd.nextInt(catTitleAdjectives.length),
    irregular: shape.irregular,
    liar: shape.liar,
    noTouch: shape.noTouch,
    traits: shape.traits,
    find: catFinds[(seed - 1).abs() % catFinds.length].name,
  );
}

/// A fresh case of [tier] for the door of [mode] (GEN-037, GEN-061).
GenConfig randomConfigFor(Mode mode, Tier tier, int seed) => switch (mode) {
  Mode.detective => randomConfig(tier, seed),
  Mode.cat => randomCatConfig(tier, seed),
  Mode.christmas => randomChristmasConfig(tier, seed),
};
