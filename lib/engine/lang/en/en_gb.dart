/// English (UK): the language the game is written in, and the reference
/// every other language is set beside.
///
/// The cases store their names in British English, so here a name is its
/// own key: nothing is looked up. The sentences are in the mixins:
///
///   en_statements.dart  statements, case rules
///   en_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   en_ui.dart          menus, buttons, notices, lesson placeholders
///   en_glossary.dart    the glossary's titles and explanations
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../language.dart';
import '../words.dart';
import 'en_glossary.dart';
import 'en_statements.dart';
import 'en_story.dart';
import 'en_ui.dart';

/// How a sentence says the everyday find with [key]: "ball of wool" for
/// "wool". The English words are the finds' own ([Find.name]).
String enFind(String key) {
  for (final find in <Find>[...detectiveFinds, ...catFinds]) {
    if (find.key == key) return find.name;
  }
  return key;
}

/// Objects (`NameKind.object`) that are not called by their key. The key
/// stays in every case text, data list and file name (`fir_tree.png`).
///
/// "fir tree" is shown as "Christmas tree" since 2026-12-01 (owner): with a
/// "pine tree" in the game a pine and a fir are the same thing to a child,
/// and the drawing is a decorated tree.
///
/// "plant" is a "potted plant" since 2026-12-03 (owner, problem 49: the fir
/// tree is a plant too; the same in every language).
const Map<String, String> enObjects = <String, String>{
  'fir tree': 'Christmas tree',
  'plant': 'potted plant',
  // The train's own kinds (2026-12-03, problems 52 and 60), as a player
  // says them: a sleeper's bunk is a "bunk bed", and a pair of seats at a
  // little table one "seat with a table" (singular, so "on a seat with a
  // table" reads). Proposed copy.
  'bunk berth': 'bunk bed',
  'seat pair table': 'seat with a table',
  // The train's second objects (owner, 2026-12-04, by multiple choice:
  // "pile of trunks" / "mail bags"). "mail bags" is a plural
  // ([enPlurals]): "some mail bags".
  'trunk stack': 'pile of trunks',
  'mail sacks': 'mail bags',
  // The modern Engine (owner, 2026-12-04, problem 66: "a train driver
  // chair"); "control desk" and "control console" are their ids. Proposed
  // copy.
  'driver seat': "driver's seat",
};

/// Places (`NameKind.place`) whose name is not their id with a capital:
/// the id is one word ("frozenlake", "school_xmas"), the name as the list
/// shows it (2026-12-02: the list said "Grandma" for Grandma's House).
const Map<String, String> enPlaces = <String, String>{
  'wintertown': 'Winter Town',
  'wintercity': 'Winter City',
  'ski': 'Ski Slope',
  'frozenlake': 'Frozen Lake',
  'snowtrain': 'Snow Train',
  'winterpark': 'Winter Park',
  'school_xmas': 'School at Christmas',
  'grandma': "Grandma's House",
  'home_cat': 'Home',
  'farm_cat': 'Farm',
  'flowers': 'Flower Market',
  'paris': 'Paris Crossroads',
  'flats': 'Apartment Building',
  'catcafe': 'Cat Cafe',
  'office': 'IT Office',
  'police': 'Police Station',
  'arena': 'E-sports Arena',
  'festival': 'Music Festival',
  'desert': 'Desert Oasis',
  'cairo': 'Cairo Bazaar',
  'india': 'Indian Street',
};

/// The names, in English: the key is the name, but for [enObjects] and
/// [enPlaces].
mixin EnNames on WordingBase, EnCommon {
  @override
  bool knows(NameKind kind, String key) => true;

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    // A case header stores the id of its place: "home".
    NameKind.place => enPlaces[key] ?? capital(key),
    NameKind.find => enFind(key),
    NameKind.lost => lostName(key),
    NameKind.object => enObjects[key] ?? key,
    _ => key,
  };

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    final noun = name(kind, key, place: place);
    return switch (kind) {
      NameKind.object || NameKind.opening => <String, String>{
        'a': '${article(noun)} $noun',
        'no': 'no $noun',
      },
      NameKind.area => <String, String>{'in': 'in the $noun'},
      NameKind.grid => <String, String>{
        'on': 'on the $noun grid',
        'of': 'of the $noun',
      },
      NameKind.trait => <String, String>{
        'with': 'with ${noun.endsWith('s') ? noun : '${article(noun)} $noun'}',
      },
      NameKind.find || NameKind.lost => <String, String>{
        'the': 'the $noun',
        'card': capital(noun),
      },
      NameKind.place ||
      NameKind.titleNoun ||
      NameKind.titleAdjective => <String, String>{'name': noun},
    };
  }

  @override
  String titleFrom(String adjective, String noun) =>
      'The ${name(NameKind.titleAdjective, adjective)} '
      '${name(NameKind.titleNoun, noun)}';

  @override
  String titleIn(String title, String area) =>
      '$title ${enOnAreas.contains(area) ? 'on' : 'in'} the '
      '${name(NameKind.area, area)}';
}

class WordingEnGb extends WordingBase
    with EnCommon, EnNames, EnStatements, EnStory, EnHints, EnUi, EnGlossary {
  const WordingEnGb();

  @override
  Language get language => Language.enGb;

  @override
  bool get ready => true;
}
