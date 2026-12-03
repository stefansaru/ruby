/// What to generate: one [GenConfig] describes one case slot.
library;

import '../data/christmas.dart';
import '../engine/model.dart' show lostThings;
import '../engine/tier.dart';

export '../engine/tier.dart';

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
  /// the stolen thing its id gives (`detectiveFindOfId`, GEN-033).
  final String? find;

  /// How many scenes to try before giving up on this slot.
  final int attempts;

  /// One person per row and column: each grid holds as many people as its
  /// shorter side.
  int get people => grids.fold(
    0,
    (int sum, (int, int) g) => sum + (g.$1 < g.$2 ? g.$1 : g.$2),
  );
}
