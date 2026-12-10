/// What to generate: one [GenConfig] describes one case slot.
library;

import '../data/christmas.dart';
import '../data/layout.dart';
import '../engine/model.dart' show lostThings;
import '../engine/tier.dart';

export '../engine/tier.dart';

/// How many squares the exact solver may try for one draw before the draw
/// is given up (GEN-067). Measured on 2026-12-03 over the 80 000 draws of
/// all eight packs (`tool/profile_gen.dart`, with the seeds moved on by
/// hand as they then were): half the draws tried 150 squares or fewer, 99
/// in a hundred under 25 000, the most 2.2 million (a Christmas Very hard
/// draw, about ten seconds on the desktop). A budget of 300 000 was tried
/// first: it gave up one Very hard draw in a hundred, most of which would
/// have made a case, and the Very hard pack took more draws and more time.
/// So the budget is no tool for speed, only a bound: four million, above
/// every draw measured, about twenty seconds on the desktop at the most.
const int drawSearchBudget = 4000000;

class GenConfig {
  GenConfig({
    required this.id,
    required this.tier,
    required this.setting,
    required this.grids,
    required this.seed,
    this.titleIndex = 0,
    this.irregular = false,
    this.liar = false,
    this.noTouch = false,
    this.traits = false,
    this.lost,
    this.find,
    this.attempts = 1500,
    this.searchBudget = drawSearchBudget,
    this.layout,
  }) {
    if (id.isEmpty) throw ArgumentError.value(id, 'id', 'must not be empty');
    if (find != null && lost != null) {
      throw ArgumentError.value(
        find,
        'find',
        'a Christmas case is named after what is lost',
      );
    }
    if (findSetting(setting) == null) {
      throw ArgumentError.value(setting, 'setting', 'unknown setting');
    }
    if (lost != null) {
      if (!lostThings.contains(lost)) {
        throw ArgumentError.value(lost, 'lost', 'not a thing that gets lost');
      }
      // The cast is fixed, and there are only so many of them.
      if (people - 1 > christmasCast.length) {
        throw ArgumentError.value(people, 'grids', 'more than the cast');
      }
    }
    if (grids.isEmpty || grids.length > 2) {
      throw ArgumentError.value(grids, 'grids', 'one or two grids');
    }
    for (final (int rows, int cols) in grids) {
      if (rows < 3 || cols < 3 || rows > 15 || cols > 15) {
        throw ArgumentError.value(grids, 'grids', 'sides are 3 to 15');
      }
    }
    if (people < 3 || people > 15) {
      throw ArgumentError.value(people, 'grids', 'must hold 3 to 15 people');
    }
    if (titleIndex < 0) {
      throw ArgumentError.value(
        titleIndex,
        'titleIndex',
        'must not be negative',
      );
    }
    if (searchBudget < 1) {
      throw ArgumentError.value(
        searchBudget,
        'searchBudget',
        'must be positive',
      );
    }
    if (attempts < 1) {
      throw ArgumentError.value(attempts, 'attempts', 'must be positive');
    }
    if (liar && tier != Tier.expert) {
      throw ArgumentError.value(liar, 'liar', 'liar cases are expert only');
    }
  }

  final String id;
  final Tier tier;
  final String setting;

  /// (rows, columns) of each grid.
  final List<(int, int)> grids;
  final int seed;

  /// Which of the adjectives that fit the find the title takes
  /// (`findTitle`, GEN-033); distinct within a level.
  final int titleIndex;

  /// Cut squares out of the corners.
  final bool irregular;
  final bool liar;
  final bool noTouch;

  /// Give people looks that clues can refer to: a hat, glasses, a scarf,
  /// in every mode (`allLooks`).
  final bool traits;

  /// A Christmas case: what is lost. The suspects are then the Christmas
  /// cast (GEN-042).

  final String? lost;

  /// A Cats case: the English name of its find ("ball of wool"), which its
  /// title names (GEN-061). The find itself is the case's by its number
  /// (`findOf`); this only says it in the title. Null for a Christmas case
  /// (its title names [lost]) and for a Detective one, whose title names
  /// the lost thing its id gives (`detectiveFindOfId`, GEN-033).
  final String? find;

  /// A case of Cats mode: only a Cats case names its find in [find]. It
  /// takes the cat table and keeps its cats out of the water (GEN-070).
  bool get cats => find != null;

  /// How many scenes to try before giving up on this slot.
  final int attempts;

  /// How many squares the exact solver may try for one draw, over every
  /// search of it, before the draw is given up (GEN-067).
  final int searchBudget;

  /// The arrangement to draw the scene by, in place of the setting's own
  /// (`SettingDef.layout`, GEN-089): null takes the setting's. Set by the
  /// picture tests that show the owner a plan before its place is switched
  /// to it; the packs never set it.
  final Layout? layout;

  /// This slot with another seed or budget; everything else the same.
  GenConfig copyWith({int? seed, int? searchBudget, int? attempts}) =>
      GenConfig(
        layout: layout,
        id: id,
        tier: tier,
        setting: setting,
        grids: grids,
        seed: seed ?? this.seed,
        titleIndex: titleIndex,
        irregular: irregular,
        liar: liar,
        noTouch: noTouch,
        traits: traits,
        lost: lost,
        find: find,
        attempts: attempts ?? this.attempts,
        searchBudget: searchBudget ?? this.searchBudget,
      );

  /// One person per row and column: each grid holds as many people as its
  /// shorter side.
  int get people => grids.fold(
    0,
    (int sum, (int, int) g) => sum + (g.$1 < g.$2 ? g.$1 : g.$2),
  );
}

/// Told where a generation spends its work, phase by phase (2026-12-03,
/// for `tool/profile_gen.dart`, which keeps the clocks: the generator has
/// none, GEN-016). Opt-in: `generateCase` reports nothing unless it is
/// handed one, and nothing it is told decides anything.
abstract class GenProfile {
  /// Runs [run] as part of [phase] and returns what it returns.
  T time<T>(String phase, T Function() run);

  /// The squares the exact solver tried while choosing the statements of
  /// one draw ([GenConfig.searchBudget]).
  void searched(int squares) {}
}
