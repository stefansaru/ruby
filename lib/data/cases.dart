/// The shipped case packs by tier name, easiest first. The packs themselves
/// are generated files (`cases_<tier>.dart`); this index is hand-written.
library;

import 'cases_cat.dart';
import 'cases_christmas.dart';
import 'cases_easy.dart';
import 'cases_expert.dart';
import 'cases_hard.dart';
import 'cases_huge.dart';
import 'cases_normal.dart';
import 'cases_tutorial.dart';

/// The Detective packs by level (GEN-061).
const Map<String, List<String>> casePacks = <String, List<String>>{
  'tutorial': tutorialCases,
  'easy': easyCases,
  'normal': normalCases,
  'hard': hardCases,
  'expert': expertCases,
  'huge': hugeCases,
};

/// The Christmas pack (docs/features/Modes.md): its own places and cast,
/// shown only in Christmas mode, easiest first. Not a tier's pack, so it
/// is not in [casePacks].
const List<String> christmasPackCases = christmasCases;

/// The level names, easiest first (`Tier.name`; the data may not import
/// the engine).
const List<String> _levels = <String>[
  'tutorial',
  'easy',
  'normal',
  'hard',
  'expert',
  'huge',
];

/// The level of every book case of the packs by its id (GEN-085): a book
/// case in a pack ("book-cat-03-11") does not say its level in its id, so
/// each generated pack lists its own.
const Map<String, String> bookLevels = <String, String>{
  ...tutorialBookLevels,
  ...easyBookLevels,
  ...normalBookLevels,
  ...hardBookLevels,
  ...expertBookLevels,
  ...hugeBookLevels,
  ...christmasBookLevels,
  ...catBookLevels,
};

/// The level of [text], a case of a pack: from its id when the id says it
/// ("christmas-easy-003", "cat-huge-041"), from the pack's list for a book
/// case ("book-cat-03-11", GEN-085); null for anything else.
String? _levelOf(String prefix, String text) {
  final first = text.trimLeft().split('\n').first.trim();
  if (!first.startsWith('case ')) return null;
  final id = first.substring('case '.length).trim();
  if (id.startsWith('book-$prefix-')) return bookLevels[id];
  for (final tier in _levels) {
    if (id.startsWith('$prefix-$tier-')) return tier;
  }
  return null;
}

/// The cases of [pack] split by level, in the pack's order.
Map<String, List<String>> _byLevel(String prefix, List<String> pack) =>
    <String, List<String>>{
      for (final String tier in _levels)
        tier: <String>[
          for (final String text in pack)
            if (_levelOf(prefix, text) == tier) text,
        ],
    };

/// The Christmas pack by level, easiest first. A Christmas case says its
/// level in its id ("christmas-easy-003").
final Map<String, List<String>> christmasPacks = _byLevel(
  'christmas',
  christmasCases,
);

/// The Cats pack (GEN-061; owner, 2026-12-02: three modes, "each with its
/// own cases"): its own twelve places and ten finds, six levels of a
/// hundred. Not a tier's pack, so it is not in [casePacks].
const List<String> catPackCases = catCases;

/// The Cats pack by level, easiest first ("cat-easy-003").
final Map<String, List<String>> catPacks = _byLevel('cat', catCases);
