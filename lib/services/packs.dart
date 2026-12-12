import '../data/cases.dart';
import '../engine/case_text.dart' show CaseHeader, readHeader;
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

/// Where the case [id] stands in the lists of the doors: its number in its
/// level's list and that level, or null for a case of no list (a lesson, a
/// case made on request, a test's own). A book case is found too, as the
/// level list it stands in (GEN-085), so that a case is named "Case 26 ·
/// Easy" however it was opened (owner, 2026-12-11: "remove these titles,
/// and just use the Case number and the difficulty level and the App
/// Code"; APP-UX-039).
({int number, Tier tier})? casePlace(String id) => _places[id];

final Map<String, ({int number, Tier tier})> _places =
    <String, ({int number, Tier tier})>{
      for (final mode in Mode.values)
        for (final tier in tiersOf(mode))
          for (final (i, text) in packsFor(mode)[tier.name]!.indexed)
            if (_idOf(text) case final String id)
              id: (number: i + 1, tier: tier),
    };

/// The id on the first line of a case's [text].
String? _idOf(String text) {
  final start = text.trimLeft();
  final end = start.indexOf('\n');
  final first = (end < 0 ? start : start.substring(0, end)).trim();
  return first.startsWith('case ') ? first.substring(5).trim() : null;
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

/// The headers of [pack]'s cases, read once per pack (the lists' filter,
/// APP-UX-040, reads every case of a level each time it changes).
List<CaseHeader> headersOf(List<String> pack) =>
    _headers[pack] ??= <CaseHeader>[for (final text in pack) readHeader(text)];

final Expando<List<CaseHeader>> _headers = Expando<List<CaseHeader>>();

/// Where a case of [mode]'s lists stands: its level's pack and its index
/// there, found by its [id]; null when no list of [mode] holds it (a case
/// gone from the packs since it was played; the Recent door, APP-UX-042).
({List<String> pack, int index, Tier tier})? findInPacks(Mode mode, String id) {
  final packs = packsFor(mode);
  for (final tier in tiersOf(mode)) {
    final pack = packs[tier.name]!;
    final headers = headersOf(pack);
    for (final (i, h) in headers.indexed) {
      if (h.id == id) return (pack: pack, index: i, tier: tier);
    }
  }
  return null;
}
