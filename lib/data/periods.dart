/// The period of every place: which folder of drawings its board looks in
/// first (docs/Art.md 12.65).
///
/// The owner, 2026-12-11, by multiple choice (TODO.md): the art comes in
/// three periods, each a FOLDER of its own under `assets/art/`
/// (`assets/art/vintage/objects/car.png` overrides the shared
/// `assets/art/objects/car.png`); what no period changes is drawn once, in
/// the shared folders; a place has ONE fixed period; a kind keeps one name
/// in every period, only its picture follows the period.
///
/// A separate file and not a field of `SettingDef`, so that the places'
/// own data is not touched by it. Read by the VIEW only (`Art`): the
/// generator never reads a period, so the packs do not depend on it.
library;

/// The three periods of the art.
enum Period {
  /// The 2010s and 2020s: the everyday places of Detective and Cats.
  today,

  /// Timeless, as in a picture book: the Christmas places.
  storybook,

  /// About 1900 to 1970: the old drawings, kept for the historic places.
  /// Since 2026-12-11 the Steam Train, the Ocean Liner and the Grand Hotel
  /// (vintage.dart).
  vintage,
}

/// The period of each place, by its id: every place of `allSettings`
/// (the Detective places, the cats' own, the Christmas places and the
/// places of `more_settings.dart` that are in no pack yet). A test checks
/// that a place added anywhere is added here.
const Map<String, Period> placePeriods = <String, Period>{
  // Detective (settings.dart).
  'home': Period.today,
  'beach': Period.today,
  'forest': Period.today,
  'city': Period.today,
  'farm': Period.today,
  'school': Period.today,
  'train': Period.today,
  'ship': Period.today,
  'camp': Period.today,
  'hotel': Period.today,
  'park': Period.today,
  'museum': Period.today,
  // The Vintage copies of the Train, the Ship and the Hotel (vintage.dart;
  // owner, 2026-12-11, by multiple choice), in Detective and Cats.
  'train_vintage': Period.vintage,
  'ship_vintage': Period.vintage,
  'hotel_vintage': Period.vintage,
  // The cats' own places (cats.dart).
  'home_cat': Period.today,
  'farm_cat': Period.today,
  'flowers': Period.today,
  'paris': Period.today,
  'flats': Period.today,
  'catcafe': Period.today,
  'rooftops': Period.today,
  // Christmas (christmas.dart): timeless.
  'cabin': Period.storybook,
  'workshop': Period.storybook,
  'stable': Period.storybook,
  'village': Period.storybook,
  'wintertown': Period.storybook,
  'wintercity': Period.storybook,
  'ski': Period.storybook,
  'frozenlake': Period.storybook,
  'grandma': Period.storybook,
  'snowtrain': Period.storybook,
  'winterpark': Period.storybook,
  'school_xmas': Period.storybook,
  // The places in no pack yet (more_settings.dart).
  'office': Period.today,
  'police': Period.today,
  'arena': Period.today,
  'festival': Period.today,
  'desert': Period.today,
  'jungle': Period.today,
  'cairo': Period.today,
  'india': Period.today,
  'london': Period.today,
};

/// The period of the place [settingId]: its own from [placePeriods];
/// [Period.today] for an id no place has (a picture of the glossary, a
/// hand-written case), the everyday look of the game.
Period periodOf(String settingId) => placePeriods[settingId] ?? Period.today;
