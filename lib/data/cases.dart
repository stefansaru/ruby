/// The shipped case packs by tier name, easiest first. The packs themselves
/// are generated files (`cases_<tier>.dart`); this index is hand-written.
library;

import 'cases_christmas.dart';
import 'cases_easy.dart';
import 'cases_expert.dart';
import 'cases_hard.dart';
import 'cases_huge.dart';
import 'cases_normal.dart';
import 'cases_tutorial.dart';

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

/// The Christmas pack by level, easiest first. A Christmas case says its
/// level in its id ("christmas-easy-003").
final Map<String, List<String>> christmasPacks = <String, List<String>>{
  for (final String tier in const <String>[
    'tutorial',
    'easy',
    'normal',
    'hard',
    'expert',
    'huge',
  ])
    tier: <String>[
      for (final String text in christmasCases)
        if (text.trimLeft().startsWith('case christmas-$tier-')) text,
    ],
};
