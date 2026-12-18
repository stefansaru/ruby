// Problem 80 (owner, 2026-12-04: "sometimes there is an ambiguity between
// the area name and the main object in that area e.g. Chiosc/Chioscuri,
// Trandafiri"; ruling "Rename areas + a test"): in every language no area
// of a place shares a content word, or its plural or stem, with the name of
// an object that place can hold. A statement says "in the Kiosk Corner" and
// "beside a kiosk"; when the two names share a word a player can read one
// for the other.
//
// Every pair found is in one of three lists (owner, 2026-12-04, "Three
// kinds", after the review in output/translation/area_review_2026-12-04.md):
// `waitingForTheOwner` (not ruled on yet; empty since the renames of
// 2026-12-04, owner: "Approve all"),
// `approvedOverlaps` (related but clear, with a reason) and `differentWords`
// (a false match, with a reason). The last two name one language, place,
// area and object each, never a word for the whole game ("never ignore a
// word globally: snow, kitchen, bank"). A pair leaves its list when its
// names change; a new pair fails the test until it is put in one.
//
// RUBY_AREA_PAIRS=<file> writes every pair found, with the names, per
// language (the list for the owner is made from it).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/lang/base.dart' show plainLetters;
import 'package:ruby/engine/lang/lang.dart';

import '../support/languages.dart';

/// The places of the packs: Detective, the cats' own, Christmas.
final List<SettingDef> packPlaces = <SettingDef>[
  ...settings,
  ...catPlaces,
  ...christmasSettings,
];

/// Words that carry no meaning of their own, per language code (the
/// articles, the prepositions and "and").
const Map<String, Set<String>> _small = <String, Set<String>>{
  'en': <String>{
    'the',
    'a',
    'an',
    'of',
    'and',
    'with',
    'in',
    'on',
    'for',
    'to',
  },
  'es': <String>{
    'el',
    'la',
    'los',
    'las',
    'de',
    'del',
    'con',
    'en',
    'al',
    'para',
    'y',
    'un',
    'una',
    'a',
  },
  'fr': <String>{
    'le',
    'la',
    'les',
    'l',
    'de',
    'du',
    'des',
    'd',
    'à',
    'au',
    'aux',
    'en',
    'pour',
    'et',
    'avec',
    'un',
    'une',
    'sur',
  },
  // German (2026-12-07): the articles, the prepositions and "und".
  'de': <String>{
    'der', 'die', 'das', 'den', 'dem', 'des', 'ein', 'eine', 'mit', 'und', //
    'von', 'vom', 'im', 'am', 'in', 'an', 'auf', 'für', 'zum', 'zur',
  },
  // Italian (2026-12-07): the articles, the prepositions joined to them and
  // "e".
  'it': <String>{
    'il', 'lo', 'la', 'i', 'gli', 'le', 'l', 'un', 'uno', 'una', 'di', //
    'del', 'dello', 'della', 'dei', 'degli', 'delle', 'd', 'a', 'ad',
    'al', 'alla', 'ai', 'da', 'in', 'nel', 'nella', 'su', 'sul', 'sulla',
    'con', 'per', 'tra', 'e',
  },
  'pl': <String>{'z', 'ze', 'w', 'we', 'na', 'do', 'i', 'o', 'dla', 'pod'},
  'pt': <String>{
    'o',
    'a',
    'os',
    'as',
    'de',
    'do',
    'da',
    'dos',
    'das',
    'com',
    'em',
    'no',
    'na',
    'nos',
    'nas',
    'para',
    'e',
    'um',
    'uma',
  },
  'ro': <String>{
    'de',
    'cu',
    'la',
    'din',
    'pe',
    'și',
    'în',
    'a',
    'al',
    'ale',
    'pentru',
    'o',
    'un',
  },
};

/// The content words of [name] in language [code]: lower case, split on
/// anything that is not a letter or a digit, the small words left out.
List<String> contentWords(String name, String code) {
  final small = _small[code.split('-').first] ?? const <String>{};
  return name
      .toLowerCase()
      .split(RegExp(r'[^\p{L}\p{N}]+', unicode: true))
      .where((String w) => w.isNotEmpty && !small.contains(w))
      .toList();
}

/// Whether [a] and [b] are one word, or one word in two forms: the same,
/// or, read without their accents, the same first three letters or more
/// with short endings ("kiosk" and "kiosku", "chioșc" and "chioșcuri",
/// "pini" and "pin", "bărci" and "barcă", "flor" and "flores"). Three
/// letters, not four, since 2026-12-04 (owner: "Yes, widen the test and
/// fix"): "Pini" and "pin" were missed. Two short words that only begin
/// alike ("stop" and "stool") are listed as [differentWords].
bool sameWord(String a, String b) {
  final x = _plain(a);
  final y = _plain(b);
  if (x == y) return true;
  var p = 0;
  while (p < x.length && p < y.length && x[p] == y[p]) {
    p++;
  }
  final shorter = x.length < y.length ? x.length : y.length;
  final longer = x.length < y.length ? y.length : x.length;
  return p >= 3 && shorter - p <= 2 && longer - p <= 3;
}

/// [w] without its accents: "bărci" is "barci".
String _plain(String w) =>
    <String>[for (final c in w.split('')) plainLetters[c] ?? c].join();

/// The pairs of [w] (language [code]) whose area and object share a word:
/// "place|Area / object", each with the shared words.
Map<String, String> areaObjectPairs(Wording w, String code) {
  final found = <String, String>{};
  for (final place in packPlaces) {
    for (final area in place.areas) {
      final shown = w.name(NameKind.area, area.name, place: place.id);
      final aw = contentWords(shown, code);
      for (final kind in place.kinds) {
        final object = w.name(NameKind.object, kind.name);
        final ow = contentWords(object, code);
        final shared = <String>[
          for (final x in aw)
            if (ow.any((String y) => sameWord(x, y))) x,
        ];
        if (shared.isEmpty) continue;
        found['${place.id}|${area.name} / ${kind.name}'] =
            '"$shown" / "$object" (${shared.join(', ')})';
      }
    }
  }
  return found;
}

/// The [pair] ("place|Area / object") under the place's base when the
/// place is a copy in another period (GEN-095), else itself.
String _asBase(String pair) {
  final bar = pair.indexOf('|');
  final base = baseOf(pair.substring(0, bar));
  return base == null ? pair : '$base${pair.substring(bar)}';
}

/// Pairs nobody has looked at yet, per language. Empty since the renames of
/// 2026-12-04 (owner: "Approve all") and of the new26 objects on 2026-12-05
/// ("Approve renames"); a new pair goes here only while the owner has not
/// ruled on it.
const Map<String, Set<String>> waitingForTheOwner = <String, Set<String>>{};

/// The names of the owner's rulings of 2026-12-06 (the name review): the
/// Open Ice is "Ice everywhere" and its ice hole is cut in that ice; the
/// lamp is a street lamp ("street lamp", "lampa uliczna", "lampă
/// stradală", "candeeiro de rua") and stands in the Street. Related, not
/// one taken for the other: a statement puts somebody in an area or beside
/// an object, never the one for the other.
const String _iceHole =
    'the ice hole is cut in the open ice (owner, 2026-12-06: "Ice '
    'everywhere")';
const String _streetLamp =
    'a street lamp stands in the street; a lamp is not an area (owner, '
    '2026-12-06: "street lamp")';
const String _gymMat =
    'the gym holds the gym mat (owner, 2026-12-06: "gym mat")';
const String _toyRack =
    'owner, 2026-12-06 (TODO 261): "Toy Workshop" / "Atelier de jucării" with '
    'the toy rack, the overlap allowed';

const String _readingCorner =
    'problem 123, 2026-12-07: the Reading Nook is a "Colț de lectură", a '
    'corner, as the corner furniture is "de colț"; a room and a shape';

/// The garden bench (owner, 2026-12-11: "rename 'bench' to
/// 'somethingsomething_bench' e.g. 'garden_bench' in order to avoid having
/// vague objects"): a garden bench stands in a garden; "in the Garden" and
/// "beside a garden bench" put somebody in the area or beside the object,
/// never the one for the other.
const String _gardenBench =
    'a garden bench stands in a garden (owner, 2026-12-11: "garden_bench")';

/// The places where an area is a garden and the garden bench may stand
/// (2026-12-11), per language as each names its areas.
const Map<String, String> _gardenBenches = <String, String>{
  'catcafe|Garden / garden bench': _gardenBench,
  'flowers|Tea Garden / garden bench': _gardenBench,
  'flowers|Tulip Beds / garden bench': _gardenBench,
  'museum|Garden / garden bench': _gardenBench,
  'park|Rose Garden / garden bench': _gardenBench,
  'wintercity|Rooftop Garden / garden bench': _gardenBench,
};

const Map<String, String> _namesOf20261206 = <String, String>{
  'city|Street / street lamp': _streetLamp,
  'frozenlake|Open Ice / ice hole': _iceHole,
};

/// Related but clear (kind B; owner, 2026-12-04: "Three kinds"): the area
/// and the object share a word because one belongs to the other, and a
/// player does not take one for the other. Per language, place, area and
/// object, each with its reason; never a word for the whole game.
/// The mail room and its mail sacks and postbox (Portuguese, open rows of
/// 2026-12-07).
const String _mailRoom =
    'mail sacks and the postbox belong to the mail room, as English Mail '
    'Room / mail sacks and the Post Office / postbox (open rows, '
    '2026-12-07)';

/// The counters of Set A (owner, 2026-12-12: "corner counter -> kitchen
/// corner counter", "serving counter -> canteen counter"): the names the
/// owner chose say the room they belong to, as the Bar's bar counter.
const String _kitchenCorner =
    'the owner named it so: a kitchen holds its kitchen corner counter '
    '(Set A, 2026-12-12)';
const String _canteenCounter =
    'the owner named it so: a canteen serves at its canteen counter '
    '(Set A, 2026-12-12)';
const Map<String, String> _kitchenCorners = <String, String>{
  'cabin|Kitchen / kitchen corner counter': _kitchenCorner,
  'camp|Kitchen / kitchen corner counter': _kitchenCorner,
  'catcafe|Kitchen / kitchen corner counter': _kitchenCorner,
  'grandma|Kitchen / kitchen corner counter': _kitchenCorner,
  'home_cat|Kitchen / kitchen corner counter': _kitchenCorner,
  'home|Kitchen / kitchen corner counter': _kitchenCorner,
  'hotel|Kitchen / kitchen corner counter': _kitchenCorner,
};

/// The frozen lake's land running into the ice, with its pines (owner,
/// 2026-12-14: "Island" renamed "Pine Point" in every language).
const String _pinePoint =
    'owner, 2026-12-14: the point is named for its pines, a pine tree on it';

const String _wineCellar =
    'owner, 2026-12-14 (R26-6): the Wine Cellar holds its wine rack';
const String _notOneWord =
    'two words that only begin alike (wine, window; sous-sol, soleil)';

const Map<String, Map<String, String>>
approvedOverlaps = <String, Map<String, String>>{
  'en-GB': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'flats|Wine Cellar / wine rack': _wineCellar,
    'flats|Wine Cellar / window seat': _notOneWord,
    ..._gardenBenches,
    ..._kitchenCorners,
    'school|Canteen / canteen counter': _canteenCounter,
    'school_xmas|Canteen / canteen counter': _canteenCounter,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'workshop|Mail Room / mail sacks':
        'mail sacks belong to the mail room (room audit, 2026-12-05)',
    'flowers|Flower Rows / flower bed':
        'the Flower Paths between the stalls; a flower bed is a planted bed',
    ..._namesOf20261206,
    'school|Gym / mat': _gymMat,
    'school_xmas|Gym / mat': _gymMat,
    'paris|Bookshop / bookshelf': 'a shop of books holds a small bookshelf',
    'village|Post Office / postbox': 'the postbox belongs to the post office',
    'wintercity|Bus Stop / bus':
        'the bus stands at the bus stop; no shelter is drawn',
    'wintertown|Christmas Market / fir tree':
        'Christmas is the season, not a thing',
    'workshop|Toy Bench / drying rack': _toyRack,
  },
  'en-US': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'flats|Wine Cellar / wine rack': _wineCellar,
    'flats|Wine Cellar / window seat': _notOneWord,
    ..._gardenBenches,
    ..._kitchenCorners,
    // en-US "Cafeteria / cafeteria counter" (owner, 2026-12-12, the
    // gameplay audit C-14).
    'school|Canteen / canteen counter': _canteenCounter,
    'school_xmas|Canteen / canteen counter': _canteenCounter,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'flowers|Flower Rows / flower bed':
        'the Flower Paths between the stalls; a flower bed is a planted bed',
    ..._namesOf20261206,
    'school|Gym / mat': _gymMat,
    'school_xmas|Gym / mat': _gymMat,
    'wintercity|Bus Stop / bus':
        'the bus stands at the bus stop; no shelter is drawn',
    'wintertown|Christmas Market / fir tree':
        'Christmas is the season, not a thing',
    'workshop|Toy Bench / drying rack': _toyRack,
  },
  // Italian (2026-12-07, agent draft, TODO 142).
  'it': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    ..._gardenBenches,
    'frozenlake|Open Ice / ice hole':
        'the hole is cut in that ice: "sul Ghiaccio" and "accanto al buco nel '
        'ghiaccio" put somebody in the area or beside the hole, never one for '
        'the other (as en, es, pt)',
    // "Vialetti fioriti" and "bancarella dei mazzi di fiori" (open rows,
    // 2026-12-07): the paths keep their flowers, as English lists Flower
    // Rows / flower bed.
    'flowers|Flower Rows / planter':
        'the flowered paths between the stalls; a planter is a box of '
        'flowers: "sui Vialetti fioriti" and "accanto alla fioriera" never '
        'one for the other (open rows, 2026-12-07)',
    'flowers|Flower Rows / flower stall':
        'the flowered paths between the stalls; the flower stall sells '
        'bunches on them, as English Flower Rows / flower bed (open rows, '
        '2026-12-07)',
  },
  'pl': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'flats|Wine Cellar / wine rack': _wineCellar,
    'catcafe|Garden / garden bench': _gardenBench,
    'flowers|Tulip Beds / garden bench': _gardenBench,
    'museum|Garden / garden bench': _gardenBench,
    'park|Rose Garden / garden bench': _gardenBench,
    'wintercity|Rooftop Garden / garden bench': _gardenBench,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'city|Street / street lamp': _streetLamp,
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'flats|Laundry / washer':
        'a laundry holds a washer; a drying room would be wrong',
    'village|Post Office / postbox': 'the postbox belongs to the post office',
    // "Klatka schodowa" (open rows of 2026-12-07; owner, 2026-12-08: "Apply
    // all, remake packs").
    'flats|Stairwell / steps':
        'a stairwell holds steps; "na klatce schodowej" and "na schodkach" '
        'tell them apart, as the Post Office / postbox (owner, 2026-12-08)',
  },
  'pt-BR': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    ..._gardenBenches,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'frozenlake|Open Ice / ice hole': _iceHole,
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'cabin|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'camp|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'catcafe|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'grandma|Bathroom / bathtub': 'bathroom and bathtub; a lavabo has no bath',
    'grandma|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'home_cat|Bathroom / bathtub': 'bathroom and bathtub; a lavabo has no bath',
    'home_cat|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'home|Bathroom / bathtub': 'bathroom and bathtub; a lavabo has no bath',
    'home|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'hotel|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'ship|Galley / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'village|Post Office / postbox': 'the postbox belongs to the post office',
    // "Sala do Correio" and "Feira de Natal" (open rows, 2026-12-07; "Sala
    // das Cartas", "carta" being the game's card, and "Feira" until then).
    'workshop|Mail Room / mail sacks': _mailRoom,
    'workshop|Mail Room / postbox': _mailRoom,
    'wintertown|Christmas Market / fir tree':
        'Christmas is the season, not a thing (as English; open rows, '
        '2026-12-07)',
  },
  'pt-PT': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    ..._gardenBenches,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    // "Lagoa Gelada" (owner, 2026-12-06, review walkthrough: "Accept all"):
    // the hole is cut in that ice, as Open Ice / ice hole.
    'stable|Frozen Pond / ice hole': _iceHole,
    'winterpark|Frozen Pond / ice hole': _iceHole,
    ..._namesOf20261206,
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'cabin|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'camp|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'catcafe|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'grandma|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'home_cat|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'home|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'hotel|Kitchen / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'ship|Galley / kitchen worktop': 'kitchen and kitchen worktop; "bancada" alone is the tool bench (GEN-069)',
    'village|Post Office / postbox': 'the postbox belongs to the post office',
    // Brazil's "Sala do Correio", which Portugal reads too (open rows,
    // 2026-12-07).
    'workshop|Mail Room / mail sacks': _mailRoom,
    'workshop|Mail Room / postbox': _mailRoom,
  },
  'ro': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'catcafe|Garden / garden bench': _gardenBench,
    // "tejghea de bucătărie", as the English gained "kitchen" (owner,
    // 2026-12-12, the gameplay audit C-34).
    ..._kitchenCorners,
    'flowers|Tulip Beds / garden bench': _gardenBench,
    'museum|Garden / garden bench': _gardenBench,
    'park|Rose Garden / garden bench': _gardenBench,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'city|Street / street lamp': _streetLamp,
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'stable|Hay Loft / hay bale':
        'the hay loft holds the hay: fânar and fân, a room and a thing',
    'stable|Hay Loft / haystack':
        'the hay loft holds the hay: fânar and fân, a room and a thing',
    'village|Post Office / postbox': 'the postbox belongs to the post office',
    // The owner's own names, the overlap allowed (2026-12-06, TODO 261).
    'city|Bank / bank teller counter':
        'owner, 2026-12-06: "ghișeu de bancă" in the Bancă',
    // "bibliotecă înaltă" since 2026-12-07 (owner, problem 112: drawn tall);
    // "bibliotecă mare" since 2026-12-18 (owner: one small, the other big).
    'school_xmas|Library / bookcase':
        'owner, 2026-12-18: "bibliotecă mare" in the Bibliotecă',
    'school|Library / bookcase':
        'owner, 2026-12-18: "bibliotecă mare" in the Bibliotecă',
    'wintercity|Coffee House / coffee sacks':
        'owner, 2026-12-06: "saci de cafea" in the Cafenea',
    'workshop|Toy Bench / drying rack': _toyRack,
    // The tab the room's whole name since problem 123 (owner, 2026-12-07):
    // a nook is a corner, "colț", as the corner furniture's; "în colțul de
    // lectură" and "pe banca de colț" tell them apart.
    'catcafe|Reading Nook / corner bench': _readingCorner,
    'catcafe|Reading Nook / corner cafe counter': _readingCorner,
    // "Alei cu flori" (owner, 2026-12-08, row 27): the paths keep their
    // flowers, as English lists Flower Rows / flower bed.
    'flowers|Flower Rows / flower bed':
        'the flowered paths between the stalls; a flower bed is a planted '
        'bed: "pe aleile cu flori" and "lângă stratul de flori" never one for '
        'the other (owner, 2026-12-08)',
    'flowers|Flower Rows / flower stall':
        'the flowered paths between the stalls; the flower stall sells on '
        'them: "pe aleile cu flori" and "lângă taraba cu flori" (owner, '
        '2026-12-08)',
  },
  'es': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'catcafe|Garden / garden bench': _gardenBench,
    'flowers|Tea Garden / garden bench': _gardenBench,
    'flowers|Tulip Beds / garden bench': _gardenBench,
    'museum|Garden / garden bench': _gardenBench,
    'park|Rose Garden / garden bench': _gardenBench,
    'stable|Tack Room / saddle rack':
        'the tack room holds the saddle rack: "Monturas" and "soporte de '
        'monturas" (owner, 2026-12-06, review walkthrough: "Accept all")',
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'frozenlake|Open Ice / ice hole': _iceHole,
    'flowers|Tulip Beds / planter':
        'the garden holds the planters; the area is named as the garden '
        '(GEN-076, 2026-12-05; agent draft, TODO 142)',
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'workshop|Mail Room / mail sacks':
        'mail sacks belong to the mail room (room audit, 2026-12-05)',
    'flowers|Tea Garden / planter':
        'a tea garden holds planters: jardín and jardinera',
    'grandma|Bathroom / bathtub':
        'bathroom and bathtub: baño and bañera, a room and a thing',
    'home_cat|Bathroom / bathtub':
        'bathroom and bathtub: baño and bañera, a room and a thing',
    'home|Bathroom / bathtub':
        'bathroom and bathtub: baño and bañera, a room and a thing',
  },
  'fr': <String, String>{
    'frozenlake|Pine Point / pine tree': _pinePoint,
    'flats|Basement / sunbed': _notOneWord,
    'catcafe|Garden / garden bench': _gardenBench,
    'flowers|Tea Garden / garden bench': _gardenBench,
    'flowers|Tulip Beds / garden bench': _gardenBench,
    'museum|Garden / garden bench': _gardenBench,
    'wintercity|Rooftop Garden / garden bench': _gardenBench,
    'hotel|Bar / bar counter':
        'a bar has a bar counter (room audit, owner 2026-12-05)',
    'village|Post Office / mail sacks':
        'mail sacks belong to the post office (room audit, 2026-12-05)',
    'stable|Tack Room / saddle rack':
        'the tack room holds the saddle rack: sellerie and porte-selles, a '
        'room and a thing (ChatGPT + Gemini review, 2026-12-06)',
  },
};

/// False matches (kind C; owner, 2026-12-04): the stem rule takes two
/// words for one ("mare", sea, and "mare", big). Per language, place, area
/// and object, each with its reason; never a word for the whole game
/// (until 2026-12-04 four look-alikes were left out everywhere). Most are
/// two short words that begin alike ("stop" and "stool"), found since the
/// test also reads stems of three letters (owner, 2026-12-04).
const Map<String, Map<String, String>>
differentWords = <String, Map<String, String>>{
  // German (agent draft, 2026-12-07).
  'de': <String, String>{
    'flowers|Canal / canoe': '"Kanal" and "Kanu": two words',
  },
  'en-GB': <String, String>{
    'catcafe|Play Room / plant': '"play" and "plant": two words',
    'flowers|Canal / canoe': '"canal" and "canoe": two words',
    'flowers|Canal Side / canoe': '"canal" and "canoe": two words',
    'paris|Plaza / plant': '"plaza" and "plant": two words',
    // The ski chair (GEN-103, 2026-12-13) beside the Chalet.
    'ski|Chalet / ski chair': '"chalet" and "chair": two words',
    'wintercity|Bus Stop / stool': '"stop" and "stool": two words',
    'wintercity|Bus Stop / stove': '"stop" and "stove": two words',
    'wintercity|Department Store / stool': '"store" and "stool": two words',
    'wintercity|Department Store / stove': '"store" and "stove": two words',
    'workshop|Store Room / stool': '"store" and "stool": two words',
  },
  'en-US': <String, String>{
    'catcafe|Play Room / plant': '"play" and "plant": two words',
    'flowers|Canal / canoe': '"canal" and "canoe": two words',
    'flowers|Canal Side / canoe': '"canal" and "canoe": two words',
    'paris|Plaza / plant': '"plaza" and "plant": two words',
    // The ski chair (GEN-103, 2026-12-13) beside the Chalet.
    'ski|Chalet / ski chair': '"chalet" and "chair": two words',
    'wintercity|Bus Stop / stool': '"stop" and "stool": two words',
    'wintercity|Bus Stop / stove': '"stop" and "stove": two words',
    'wintercity|Department Store / stool': '"store" and "stool": two words',
    'wintercity|Department Store / stove': '"store" and "stove": two words',
    'wintertown|Toy Shop / stool': '"store" and "stool": two words',
    'workshop|Store Room / stool': '"store" and "stool": two words',
  },
  'fr': <String, String>{
    'wintercity|Department Store / coffee sacks':
        '"grand" and "grains": two words',
    'city|Bank / garden bench': '"banque" and "banc": two words',
    'city|Bank / corner bench': '"banque" and "banc": two words',
    'city|Bank / long bench': '"banque" and "banc": two words',
    'farm_cat|Field / cat bed': '"champ" and "chat": two words',
    'flowers|Canal / canoe': '"canal" and "canoë": two words',
    'flowers|Canal / duck': 'canal (canal) and canard (duck): two words',
    'forest|Cave / big rock': '"grotte" and "gros": two words',
    'paris|Plaza / plant': '"place" and "plante": two words',
  },
  // Italian (2026-12-07, agent draft, TODO 142).
  'it': <String, String>{
    // R33 (2026-12-09): the stairwell is the "Vano scale".
    'flats|Stairwell / ladder':
        '"scale" (stairs) and "scala a pioli" (a ladder): the area is never '
        'said "scala", the ladder never without "a pioli"',
    'city|Bank / bank teller counter': '"banca" and "banco": two words',
    'city|Bank / corner cafe counter': '"banca" and "banco": two words',
    'city|Bank / till counter': '"banca" and "bancone": two words',
    'workshop|Mail Room / two-seat sofa':
        '"posta" (mail) and "posti" (seats): two words',
    'farm_cat|House / crate': '"casa" (house) and "cassa" (crate): two words',
    'farm|House / crate': '"casa" (house) and "cassa" (crate): two words',
    'flowers|Canal / canoe': '"canale" and "canoa": two words',
    'snowtrain|Sleeper / mail sacks':
        '"letto" (bed) and "lettere" (letters): two words',
    'train|Sleeper / mail sacks':
        '"letto" (bed) and "lettere" (letters): two words',
  },
  'pl': <String, String>{
    'catcafe|Nap Room / tree': 'drzemki (naps) and drzewo (tree): two words',
    'frozenlake|Open Ice / boat': 'lód (ice) and łódka (boat): two words',
  },
  'pt-BR': <String, String>{
    'beach|Sea / rock pool': '"mar" and "maré": two words',
    'farm_cat|Field / bed': '"campo" and "cama": two words',
    'farm_cat|Yard / duck': '"pátio" and "pato": two words',
    'farm|Field / bed': '"campo" and "cama": two words',
    'farm|Yard / duck': '"pátio" and "pato": two words',
    'flowers|Canal / canoe': '"canal" and "canoa": two words',
    'flowers|Canal / corner bench': '"canal" and "canto": two words',
    'flowers|Canal Side / canoe': '"canal" and "canoa": two words',
    'flowers|Canal Side / corner bench': '"canal" and "canto": two words',
    'frozenlake|Jetty / fallen tree': '"cais" and "caída": two words',
    'school_xmas|Canteen / corner bench':
        'cantina (canteen) and canto (corner): two words',
    'school_xmas|Canteen / corner desk':
        'cantina (canteen) and canto (corner): two words',
    'school|Canteen / corner bench':
        'cantina (canteen) and canto (corner): two words',
    'school|Canteen / corner desk':
        'cantina (canteen) and canto (corner): two words',
  },
  'pt-PT': <String, String>{
    'beach|Sea / rock pool': '"mar" and "maré": two words',
    // "Cais" (owner, 2026-12-12, the gameplay audit C-55).
    'snowtrain|Platform 1 / cardboard box': '"cais" and "caixa": two words',
    'snowtrain|Platform 2 / cardboard box': '"cais" and "caixa": two words',
    'snowtrain|Platform 3 / cardboard box': '"cais" and "caixa": two words',
    'train|Platform 1 / cardboard box': '"cais" and "caixa": two words',
    'train|Platform 2 / cardboard box': '"cais" and "caixa": two words',
    'train|Platform 3 / cardboard box': '"cais" and "caixa": two words',
    'farm_cat|Field / bed': '"campo" and "cama": two words',
    'farm_cat|Yard / duck': '"pátio" and "pato": two words',
    'farm|Field / bed': '"campo" and "cama": two words',
    'farm|Yard / duck': '"pátio" and "pato": two words',
    'flowers|Canal / canoe': '"canal" and "canoa": two words',
    'flowers|Canal / corner bench': '"canal" and "canto": two words',
    'flowers|Canal Side / canoe': '"canal" and "canoa": two words',
    'flowers|Canal Side / corner bench': '"canal" and "canto": two words',
    'frozenlake|Jetty / fallen tree': '"cais" and "caída": two words',
    'grandma|Bathroom / corner bench': '"banho" and "banco": two words',
    'grandma|Bathroom / long bench': '"banho" and "banco": two words',
    'home_cat|Bathroom / corner bench': '"banho" and "banco": two words',
    'home_cat|Bathroom / long bench': '"banho" and "banco": two words',
    'home_cat|Bathroom / window seat': '"banho" and "banco": two words',
    'home|Bathroom / corner bench': '"banho" and "banco": two words',
    'home|Bathroom / long bench': '"banho" and "banco": two words',
    'museum|Garden / vase': '"jardim" and "jarra": two words',
    'school_xmas|Canteen / corner bench':
        'cantina (canteen) and canto (corner): two words',
    'school_xmas|Canteen / corner desk':
        'cantina (canteen) and canto (corner): two words',
    'school|Canteen / corner bench':
        'cantina (canteen) and canto (corner): two words',
    'school|Canteen / corner desk':
        'cantina (canteen) and canto (corner): two words',
  },
  'ro': <String, String>{
    // The one real clash allowed, by the owner's word (2026-12-06: "Please
    // use Bancă for Bank, this i know for sure even though it is the same as
    // Bench in Romanian"): "în bancă" and "lângă o bancă" tell them apart.
    'city|Bank / garden bench': 'owner, 2026-12-06: Bancă for the Bank',
    'city|Bank / corner bench': 'owner, 2026-12-06: Bancă for the Bank',
    'city|Bank / long bench': 'owner, 2026-12-06: Bancă for the Bank',
    'beach|Sea / big rock':
        'mare (sea) and mare (big, in bolovan mare): two words',
    'city|Street / flower bed':
        'stradă (street) and strat (bed of flowers): two words',
    'flowers|Canal / canoe': '"canal" and "canoe": two words',
    'frozenlake|Fishing Hut / corner bench': '"colibă" and "colț": two words',
    'grandma|Garage / fence': '"garaj" and "gard": two words',
    'grandma|Garage / hedge': '"garaj" and "gard": two words',
    // The gym mat, "saltea de gimnastică" since problem 108 (2026-12-05).
    'school|Gym / mat': '"sală" (hall) and "saltea" (mattress): two words',
    'school_xmas|Gym / mat': '"sală" (hall) and "saltea" (mattress): two words',
    // The school's Hall, "Sală festivă" since the name review (2026-12-06).
    'school|Hall / mat': '"sală" (hall) and "saltea" (mattress): two words',
    'school_xmas|Hall / mat':
        '"sală" (hall) and "saltea" (mattress): two words',
    'home_cat|Garage / fence': '"garaj" and "gard": two words',
    'home_cat|Garage / hedge': '"garaj" and "gard": two words',
    'home|Garage / fence': '"garaj" and "gard": two words',
    'home|Garage / hedge': '"garaj" and "gard": two words',
    'village|Market / stall': '"târg" and "tarabă": two words',
    'village|Square / piano': '"piață" and "pian": two words',
    'wintercity|Station Hall / fence': '"gară" and "gard": two words',
    'wintercity|Station Hall / hedge': '"gară" and "gard": two words',
    'wintertown|Christmas Market / stall': '"târg" and "tarabă": two words',
    'wintertown|Clock Square / piano': '"piața" and "pian": two words',
  },
  'es': <String, String>{
    'camp|Field / tent':
        'campo (field) and campaña (campaign, in tienda de campaña): two words',
    'farm_cat|Field / bed': '"campo" and "cama": two words',
    'farm_cat|Field / cat bed': '"campo" and "cama": two words',
    // The sleigh "trineo grande" since the AI cross-review of 2026-12-12
    // (TODO 235).
    'wintercity|Department Store / sleigh':
        '"gran" (a department store) and "grande" (big): a shop and a size',
    'farm_cat|Yard / duck': '"patio" and "pato": two words',
    'farm|Field / bed': '"campo" and "cama": two words',
    'farm|Yard / duck': '"patio" and "pato": two words',
    'flowers|Canal / canoe': '"canal" and "canoa": two words',
    'forest|Path / bed': '"camino" and "cama": two words',
    'grandma|Bathroom / corner bench': '"baño" and "banco": two words',
    'grandma|Bathroom / long bench': '"baño" and "banco": two words',
    'grandma|Bathroom / tool bench': '"baño" and "banco": two words',
    'grandma|Kitchen / car': '"cocina" and "coche": two words',
    'home_cat|Bathroom / corner bench': '"baño" and "banco": two words',
    'home_cat|Bathroom / long bench': '"baño" and "banco": two words',
    'home_cat|Bathroom / tool bench': '"baño" and "banco": two words',
    'home_cat|Bathroom / window seat': '"baño" and "banco": two words',
    'home_cat|Kitchen / car': '"cocina" and "coche": two words',
    'home|Bathroom / corner bench': '"baño" and "banco": two words',
    'home|Bathroom / long bench': '"baño" and "banco": two words',
    'home|Bathroom / tool bench': '"baño" and "banco": two words',
    'home|Kitchen / car': '"cocina" and "coche": two words',
    'paris|Plaza / plant': '"plaza" and "planta": two words',
  },
};

void main() {
  tearDown(dropTestWordings);

  test('the check sees a word shared in two forms', () {
    expect(sameWord('chioșc', 'chioșcuri'), isTrue);
    expect(sameWord('trandafiri', 'trandafir'), isTrue);
    expect(sameWord('flores', 'flor'), isTrue);
    expect(sameWord('kiosk', 'kiosk'), isTrue);
    expect(sameWord('pini', 'pin'), isTrue);
    expect(sameWord('bărci', 'barcă'), isTrue);
    expect(sameWord('sala', 'mesa'), isFalse);
    expect(sameWord('casa', 'casetería'), isFalse);
    expect(contentWords('Rincón del quiosco', 'es'), <String>[
      'rincón',
      'quiosco',
    ]);
  });

  test('a pair stands in one list at most, and every reason is written', () {
    for (final language in languagesToTest()) {
      final code = language.code;
      final waiting = waitingForTheOwner[code] ?? const <String>{};
      final approved = approvedOverlaps[code] ?? const <String, String>{};
      final different = differentWords[code] ?? const <String, String>{};
      expect(
        waiting.intersection(approved.keys.toSet()),
        isEmpty,
        reason: '$code: waiting and approved',
      );
      expect(
        waiting.intersection(different.keys.toSet()),
        isEmpty,
        reason: '$code: waiting and different',
      );
      expect(
        approved.keys.toSet().intersection(different.keys.toSet()),
        isEmpty,
        reason: '$code: approved and different',
      );
      for (final e in <MapEntry<String, String>>[
        ...approved.entries,
        ...different.entries,
      ]) {
        expect(e.value.trim(), isNotEmpty, reason: '$code ${e.key}');
      }
    }
  });

  final dump = Platform.environment['RUBY_AREA_PAIRS'];
  if (dump != null) {
    test('the pairs, written for the owner', () {
      final b = StringBuffer();
      for (final language in languagesToTest()) {
        final w = speak(language);
        final pairs = areaObjectPairs(w, language.code);
        final keys = pairs.keys.toList()..sort();
        b.writeln('## ${language.code} (${keys.length})');
        for (final k in keys) {
          b.writeln('$k\t${pairs[k]}');
        }
      }
      File(dump).writeAsStringSync(b.toString());
    });
  }

  for (final language in languagesToTest()) {
    test('[${language.code}] no area shares a word with an object of its '
        'place', () {
      final code = language.code;
      final w = speak(language);
      final pairs = areaObjectPairs(w, code);
      final listed = <String>{
        ...?waitingForTheOwner[code],
        ...?approvedOverlaps[code]?.keys,
        ...?differentWords[code]?.keys,
      };
      // A copy in another period has its base's rulings (GEN-095,
      // 2026-12-11): the Grand Hotel's Bar and bar counter are the Hotel's.
      final fresh = <String>[
        for (final p in pairs.keys)
          if (!listed.contains(p) && !listed.contains(_asBase(p))) p,
      ]..sort();
      expect(
        fresh,
        isEmpty,
        reason:
            '$code: an area and an object of its place share a word; rename '
            'one, or list the pair as an approved overlap or as different '
            'words:\n${fresh.map((String p) => '$p: ${pairs[p]}').join('\n')}',
      );
      expect(
        listed.difference(<String>{...pairs.keys, ...pairs.keys.map(_asBase)}),
        isEmpty,
        reason: '$code: no longer alike; take it off its list',
      );
    });
  }
}
