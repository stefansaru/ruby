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
///   en_book.dart        the printed books' own words (2026-12-08)
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../language.dart';
import '../words.dart';
import 'en_book.dart';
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
  // No object name inside another (owner, 2026-12-04, problems 73 and 77:
  // "I think bookshelf and bookcase are ambiguous. Maybe use "small
  // bookshelf" and "wide bookcase" or similar"; a statement about a "bush"
  // was read as the flower bush). The plain bush is drawn with red berries.
  // "tall bookcase" since 2026-12-07 (owner, problem 112: the bookcase is
  // drawn standing up, so its name says "tall", in every language); "wide
  // bookcase" until then. "large bookcase" since 2026-12-18 (owner: "a person
  // looking at the map could tell that one is small and the other big").
  'bookshelf': 'small bookshelf',
  'bookcase': 'large bookcase',
  // The Paint Room's rack of painted toys (owner, 2026-12-06, TODO 261:
  // "Toy rack" instead of "Drying rack"); the id keeps the drawing's name.
  'drying rack': 'toy rack',
  'bush': 'berry bush',
  // The Ship's deck things (owner, 2026-12-04, problem 79): an anchor
  // winch read as "anchor", the id keeping the drawing's name; and the deck
  // hatch, read as "hatch", in place of the coil of rope ("rope") since
  // 2026-12-11 (owner: "Maybe we can draw something else instead?").
  'deck hatch': 'hatch',
  'anchor winch': 'anchor',
  // Problem 80 (owner, 2026-12-04, "Rename the object"; "Approve all"): no
  // object shares a word with an area of its place. The kitchen worktop
  // stood in the Kitchen, the pool table at the Pool; the ski lift is
  // drawn as a chair lift (owner: "the ski-lift object becomes a chair
  // lift in every language").
  'kitchen worktop': 'worktop',
  'pool table': 'billiard table',
  'ski lift': 'chairlift',
  // The new26 objects (owner, 2026-12-05, "Approve renames"): no name
  // shares a word with an area of its place or holds another object's
  // name (problems 73 and 80); the ids keep the drawings' names.
  'corner cafe counter': 'corner bar',
  'bank teller counter': "cashier's desk",
  'shop counter': 'cash desk',
  'flower stall': 'bouquet stall',
  // "espresso counter" since 2026-12-06 (owner, on the name review of
  // that day: the drawing is a two-square counter with the machine on it;
  // "espresso bar" until then).
  'coffee bar': 'espresso counter',
  'coffee sacks': 'bean sacks',
  'chocolate fountain': 'cocoa fountain',
  'toy counter': 'teddy counter',
  'toy shelf': 'teddy rack', // owner, 2026-12-05: "teddy rack"
  'wrapping table': 'parcel bench',
  'camp chair': 'folding seat',
  'sweet jar shelf': 'sweet jar rack',
  // The cake one sees on its raised stand (owner, 2026-12-08: "can't we
  // use simply cake/tort in every language?"; "cake stand" until then).
  'cake stand': 'cake',
  // A clock on a post in the Clock Square, not on a wall (owner,
  // 2026-12-05, problem 103, approved).
  'clock': 'street clock',
  // The English name says what is drawn (owner, 2026-12-06, on the name
  // review of that day; the ids stay): the mat is a thick blue gym mat
  // (school Gyms only), and the lamp a lamp post, drawn as a street lamp
  // in both its looks and standing only outdoors (Street, Square, Park,
  // Boulevard, Canal Side, and the Car Park and streets of places in no
  // pack yet).
  'mat': 'gym mat',
  // The lamp's key is "street lamp" itself since 2026-12-11 (owner: "rename
  // 'bench' to 'somethingsomething_bench' ... in order to avoid having vague
  // objects"), as the garden bench, small table, till counter, two-seat
  // sofa, school desk, round rug, train seat and small rock.
  // The lamps indoors (TODO 328, night of 2026-12-10; docs/Art.md 12.58)
  // show their keys: the kind the owner asked for as "a table lamp" is
  // named "reading lamp" (2026-12-11) so that its name holds no other
  // object's name, nearly every place having a "table" (GEN-069).
  // Proposed copy.
  // "stairs" (owner, 2026-12-12, the gameplay audit C-05): "steps" was
  // also the distance word ("9 steps from Hugo") in a case with the
  // object. The id stays "steps", as the art's and every case's.
  'steps': 'stairs',
};

/// Areas (`NameKind.area`) whose name is not their key (problem 80;
/// owner, 2026-12-04, "Approve all", the list in
/// output/translation/area_renames_final_2026-12-04.md): no area shares a
/// word with an object of its place ("in the Rose Garden" and "beside a
/// flower bush"). The key stays what cases, floors and the other languages
/// store; every key here belongs to one place of the packs.
const Map<String, String> enAreas = <String, String>{
  'Dunes': 'Hills',
  'Rocks': 'Shore',
  'Sledge Hill': 'Slope',
  'Snowy Yard': 'Yard',
  'Snowy Garden': 'Garden',
  'Snowy Lane': 'Lane',
  'Snowy Lawn': 'Lawn',
  'Snowy Path': 'Path',
  'Snowy Park': 'Park',
  'Fire Ring': 'Fire Circle',
  'Tents': 'Campsite',
  'Potting Shed': 'Tool Shed',
  // "in the Tulip Garden", not "among the tulips": the area is named as the
  // garden the drawn flower beds stand in (owner, 2026-12-05, problems 88
  // and 89; GEN-076). "Tulips" from 2026-12-04 until then.
  'Tulip Beds': 'Tulip Garden',
  'Pines': 'Evergreens',
  'Boat House': 'Shed',
  // 'Open Ice' shows its key again since 2026-12-06 (owner: "Ice
  // everywhere"; "Lake" from 2026-12-04 until then). Its ice hole is a
  // listed overlap in test/lang/area_names_test.dart.
  'Rose Garden': 'Garden',
  'Kiosk Corner': 'Pavement',
  'Pine Forest': 'Woods',
  'Dining Car': 'Restaurant',
  'Luggage Car': 'Baggage Car',
  'Hay Loft': 'Loft',
  'Pine Wood': 'Woods',
  'Sleigh Shed': 'Storehouse',
  'Ice Rink': 'Skating Rink',
  'Clock Square': 'Square',
  'Paint Room': 'Art Room',
  // "Toy Workshop" with the "toy rack" (owner, 2026-12-06, TODO 261: the
  // overlap allowed; "Toy Room" until then).
  'Toy Bench': 'Toy Workshop',
  // The Flower Market's cobbled paths between the stalls (owner,
  // 2026-12-06, on the name review of that day); one is "on" them.
  'Flower Rows': 'Flower Paths',
  // "in the Parcels Office" (owner, 2026-12-12, the gameplay audit C-11:
  // "the Parcels" is no place noun).
  'Parcels': 'Parcels Office',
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
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Steam Train',
  'ship_vintage': 'Ocean Liner',
  'hotel_vintage': 'Grand Hotel',
  'winterpark': 'Winter Park',
  'school_xmas': 'School at Christmas',
  'grandma': "Grandma's House",
  'home_cat': 'Home',
  'farm_cat': 'Farm',
  'flowers': 'Flower Market',
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Paris Crossroads" until then).
  'paris': 'Paris',
  // "Block of Flats" in British English (owner, 2026-12-08: the British
  // word; "Apartment Building" until then, which en-US keeps).
  'flats': 'Block of Flats',
  'catcafe': 'Cat Cafe',
  'office': 'IT Office',
  'police': 'Police Station',
  'arena': 'E-sports Arena',
  'festival': 'Music Festival',
  'desert': 'Desert Oasis',
  'cairo': 'Cairo Bazaar',
  'india': 'Indian Street',
};

/// Grids (`NameKind.grid`) whose name is not their key. Winter City's
/// upper grid is the "Old Town" (owner, 2026-12-08: the Romanian "Centrul
/// vechi" kept and every language made to say the same; "Uptown" until
/// then). Its partner stays "Downtown".
const Map<String, String> enGrids = <String, String>{'Uptown': 'Old Town'};

/// The names, in English: the key is the name, but for [enObjects],
/// [enAreas], [enPlaces] and [enGrids].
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
    NameKind.area => enAreas[key] ?? key,
    NameKind.grid => enGrids[key] ?? key,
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
      // "at Platform 2" (owner, 2026-12-12), "on the Deck", "in the Attic".
      NameKind.area => <String, String>{
        'in': '${enAreaPrep(key)} ${enAreaThe(key)}$noun',
      },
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
      NameKind.place => <String, String>{'name': noun},
    };
  }
}

class WordingEnGb extends WordingBase
    with
        EnCommon,
        EnNames,
        EnStatements,
        EnStory,
        EnHints,
        EnUi,
        EnGlossary,
        EnBook {
  const WordingEnGb();

  @override
  Language get language => Language.enGb;

  @override
  bool get ready => true;
}
