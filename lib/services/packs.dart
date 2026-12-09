import '../data/cases.dart';
import '../engine/tier.dart';
import '../engine/wording.dart' show Mode;

/// The cases behind each door of the main page (APP-UX-017), by level name
/// (`Tier.name`), easiest first: the one place a list, a random case made
/// ahead and a test ask which cases a mode has.
///
/// Each mode has its own packs (GEN-061): Detective the everyday ones, the
/// cats and Christmas theirs.
Map<String, List<String>> packsFor(Mode mode) => switch (mode) {
  Mode.detective => casePacks,
  Mode.cat => catPacks,
  Mode.christmas => christmasPacks,
};

/// The level of the case [text] played from [pack], told in [story]: the
/// level whose pack is [pack], looked for first in the story's own packs,
/// else the level of a pack holding [text]; null for a pack of no level (a
/// test's own, a book case). Moved here from the case screen on 2026-12-09
/// (the file passed 2000 lines).
({Tier tier, Mode mode})? levelOfPack(
  List<String> pack,
  String text,
  Mode story,
) {
  for (final byText in <bool>[false, true]) {
    for (final m in <Mode>[story, ...Mode.values.where((x) => x != story)]) {
      final packs = packsFor(m);
      for (final tier in tiersOf(m)) {
        final p = packs[tier.name]!;
        if (byText ? p.contains(text) : identical(p, pack)) {
          return (tier: tier, mode: story);
        }
      }
    }
  }
  return null;
}

/// The levels of [mode] that have cases, easiest first: the tabs of its
/// list after the Tutorial tab.
List<Tier> tiersOf(Mode mode) {
  final packs = packsFor(mode);
  return <Tier>[
    for (final tier in Tier.values)
      if (packs[tier.name]?.isNotEmpty ?? false) tier,
  ];
}
