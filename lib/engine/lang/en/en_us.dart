/// English (US): English (UK) with what an American says differently.
///
/// Only the differences are here; every sentence frame is en_gb's. Three
/// kinds of difference: spelling ("Parlor", "Cozy"), a different word for
/// the same thing ("trash can" for "bin", "sled" for "sledge"), and the
/// floors of a building, which are counted from one ("First Floor" is the
/// British "Ground Floor"). A word left British on purpose is a place's
/// own colour: the "Pub", the "Tube Station" and the "High Street" are in
/// London.
///
/// This is also the model for a second flavour of any language (Portuguese
/// of Portugal over Portuguese of Brazil): extend the first, override the
/// tables.
library;

import '../../model.dart';
import '../../story.dart';
import '../language.dart';
import '../words.dart';
import 'en_gb.dart';

/// Objects (`NameKind.object`).
const Map<String, String> usObjects = <String, String>{
  'bin': 'trash can',
  'sledge': 'sled',
  'postbox': 'mailbox',
  'phone box': 'phone booth',
  'sunbed': 'lounge chair',
  'drum kit': 'drum set',
  // 2026-12-01, one of the room audit's new objects.
  'paint pot': 'paint can',
  // Problem 80 (owner, 2026-12-04, "Rename the object").
  'kitchen worktop': 'countertop',
  // 2026-12-02 evening, one of the new kinds: what an American calls it.
  'rock pool': 'tide pool',
  // 2026-12-04, one of the train's new kinds: an American pushes a cart.
  'serving trolley': 'serving cart',
  // The new26 objects (2026-12-05).
  'shop counter': 'cash register',
  'vanity unit': 'vanity',
  'sweet jar shelf': 'candy jar rack',
};

/// Areas (`NameKind.area`).
const Map<String, String> usAreas = <String, String>{
  'Canteen': 'Cafeteria',
  'Car Park': 'Parking Lot',
  'Parlour': 'Parlor',
  'Flat 1': 'Apartment 1',
  'Flat 2': 'Apartment 2',
  'Bookshop': 'Bookstore',
  'Sweet Shop': 'Candy Store',
  'Toy Shop': 'Toy Store',
  'Luggage Car': 'Baggage Car',
  'Loading Bay': 'Loading Dock',
  'Laundry': 'Laundry Room',
  // Problem 80 (owner, 2026-12-04, "Approve all"): the British
  // Pavement (enAreas), and the Mail Room beside a mailbox.
  'Kiosk Corner': 'Sidewalk',
  'Mail Room': 'Sorting Room',
};

/// Grids (`NameKind.grid`). The British ground floor is the American
/// first floor, so both names move up by one.
const Map<String, String> usGrids = <String, String>{
  'Ground Floor': 'First Floor',
  'First Floor': 'Second Floor',
};

/// Places (`NameKind.place`): the Cats' "Apartment Building" stays
/// American where British English says "Block of Flats" (owner,
/// 2026-12-08).
const Map<String, String> usPlaces = <String, String>{
  'flats': 'Apartment Building',
};

/// Finds (`NameKind.find`).
const Map<String, String> usFinds = <String, String>{
  'wool': 'ball of yarn',
  // 2026-12-02, one of the ten cat finds.
  'sardine_tin': 'sardine can',
};

/// Title adjectives (`NameKind.titleAdjective`).
const Map<String, String> usTitleAdjectives = <String, String>{
  'Cosy': 'Cozy',
  'Favourite': 'Favorite',
  'Travelling': 'Traveling',
};

/// Title nouns (`NameKind.titleNoun`).
const Map<String, String> usTitleNouns = <String, String>{
  'Deckchair': 'Beach Chair',
  'Sunhat': 'Sun Hat',
  'Lifebelt': 'Life Preserver',
  'Pavement': 'Sidewalk',
  'Satchel': 'Book Bag',
  'Register': 'Attendance List',
  'Timetable': 'Schedule',
  'Carriage': 'Train Car',
  'Torch': 'Flashlight',
  'Rucksack': 'Backpack',
  'Flask': 'Thermos',
  'Guy Rope': 'Guy Line',
  'Billycan': 'Camp Pot',
  'Trolley': 'Service Cart',
  'Catalogue': 'Catalog',
  'Letterbox': 'Mailbox',
  'Neighbour': 'Neighbor',
  'Parcel': 'Package',
  'Washing Line': 'Clothesline',
};

/// The lesson lines that read differently: a "tick" is a "check mark", a
/// "red cross" a "red X", and one starts "over", not "again". Keyed by the
/// British line, as tool/write_lessons.py has it; a test fails when a key
/// is no longer a line of the lessons.
const Map<String, String> usLessons = <String, String>{
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Selecting, lifting, check marks and Xs, hints, start over',
  'In this lesson you make a mistake on purpose, take it back, ask for a '
          'hint and start again.':
      'In this lesson you make a mistake on purpose, take it back, ask for a '
      'hint and start over.',
  'The tick': 'The check mark',
  '{A} turns green: the right square. The green tick says the statement '
          'fits. The game then selects the next {one}.':
      '{A} turns green: the right square. The green check mark says the '
      'statement fits. The game then selects the next {one}.',
  'The red cross': 'The red X',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement '
          'has a tick. It is not in row 3, so that one has a red cross.':
      '{B} turns red: the wrong square. That square is in the Hills, so that statement '
      'has a check mark. It is not in row 3, so that one has a red X.',
  'Start again': 'Start over',
  'Crossed out all round': 'Crossed out all around',
  // 2026-12-04: the City lesson's blocking object is a bin, which an
  // American calls a trash can (usObjects), as the grid shows it.
  // "above, below, left and right of that square" (owner, 2026-12-06
  // (review walkthrough); "the four squares around" until then).
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, '
          'below, left and right of that square hold a bin, in the '
          '[[samearea|same area]]. Only one square has a bin above and a bin '
          'below.':
      '{C} had a trash can on **exactly 2 sides**: two of the four squares '
      'above, below, left and right of that square hold a trash can, in the '
      '[[samearea|same area]]. Only one square has a trash can above and a '
      'trash can below.',
  'A wall stops the view, unless it has a window or an open door there. Any object '
          'stops it too: from these two squares, a wall or a bin hides the '
          'fountain. {Ones} do not.':
      'A wall stops the view, unless it has a window or an open door there. Any object '
      'stops it too: from these two squares, a wall or a trash can hides the '
      'fountain. {Ones} do not.',
};

class WordingEnUs extends WordingEnGb {
  const WordingEnUs();

  @override
  Language get language => Language.enUs;

  Map<String, String>? _table(NameKind kind) => switch (kind) {
    NameKind.object => usObjects,
    NameKind.area => usAreas,
    NameKind.grid => usGrids,
    NameKind.find => usFinds,
    NameKind.titleAdjective => usTitleAdjectives,
    NameKind.titleNoun => usTitleNouns,
    NameKind.place => usPlaces,
    NameKind.trait || NameKind.lost || NameKind.opening => null,
  };

  @override
  String name(NameKind kind, String key, {String? place}) =>
      _table(kind)?[key] ?? super.name(kind, key, place: place);

  /// "Mrs." takes a full stop in American English. The letter on the grid
  /// is still M.
  @override
  String personName(Person person) =>
      person.name == 'Mrs Claus' ? 'Mrs. Claus' : person.name;

  @override
  String get restartButton => 'Start over';
  @override
  String get licensesLabel => 'Licenses';
  @override
  String get licencesSearchHint => 'Search licenses';

  /// "written around the grid": "round" is British (ChatGPT + Gemini review
  /// of en-US, 2026-12-06; the lessons already say "all around").
  @override
  String termText(String id, Mode mode) =>
      super.termText(id, mode).replaceAll(' round the ', ' around the ');

  /// The books (2026-12-08, APP-L10N-004): a "tick" is a "check mark" and
  /// a "cross" an "X", as in the lessons ([usLessons]); "color".
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.tip1 =>
      'Use a pencil. Write a letter on a square when you are sure, and a '
          'small X on a square nobody can be on.',
    BookLine.wordsNote =>
      'A tinted square with a check mark is a square the statement allows. '
          'A red X is a square that does not count. A letter in a circle is '
          'someone already placed.',
    _ => super.bookLine(line),
  };

  /// The book's "Row and column" says "around the grid", as [termText]
  /// does.
  @override
  String? plainTermText(String id, Mode mode) =>
      super.plainTermText(id, mode)?.replaceAll(' round the ', ' around the ');

  /// "English (US)" beside the British book's "English" (owner,
  /// 2026-12-08: "en-US may say 'English (US)'").
  @override
  String bookLanguage() => 'English (US)';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'page' : 'pages'}, full color';

  @override
  Iterable<String> get lessonSources => usLessons.keys;

  @override
  String lessonString(String english, [String? lessonId]) =>
      usLessons[english] ?? english;
}
