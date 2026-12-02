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

/// The levels of [mode] that have cases, easiest first: the tabs of its
/// list after the Tutorial tab.
List<Tier> tiersOf(Mode mode) {
  final packs = packsFor(mode);
  return <Tier>[
    for (final tier in Tier.values)
      if (packs[tier.name]?.isNotEmpty ?? false) tier,
  ];
}
