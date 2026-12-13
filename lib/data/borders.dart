/// The area classes of the borders (docs/Borders.md 2): every area of every
/// place maps to one class, named by the wall material of its building
/// indoors (the floor says nothing about the wall: a tiled kitchen and a
/// tiled shop have different walls) and by the ground outdoors. Place data,
/// read by the borders planner (`lib/widgets/border_plan.dart`) only; no
/// rule reads it.
///
/// *Why:* the owner, 2026-12-12: "we could create a table of connections
/// between area types or room types, and ensure at each combination we
/// have compatible type of wall." Ported from the draft's classifier of the
/// same day (output/scratch/more53/classify.py), 2026-12-13.
library;

import 'christmas.dart' show findSetting, floorOf;
import 'settings.dart' show AreaSpec, halfOpenRooms;

/// The 27 classes of docs/Borders.md 2, and the castle of the History
/// places to come (owner, round 9: "castle walls a class of their own").
enum AreaClass {
  // Indoors, a tall wall, by its material.
  house,
  brick,
  stone,
  log,
  plank,
  glass,
  car,
  ship,
  cave,
  castle,
  // Half open, a low edge.
  deck,
  yard,
  square,
  // Outdoors, by the ground.
  grass,
  meadow,
  soil,
  forest,
  sand,
  rock,
  water,
  snow,
  snowForest,
  ice,
  path,
  snowPath,
  street,
  platform,
  roof;

  /// A room with tall walls (blocks the view; drawn see-through).
  bool get isRoom => index <= AreaClass.castle.index;

  /// A half-open area that owns its low edge.
  bool get isHalfOpen =>
      this == AreaClass.deck ||
      this == AreaClass.yard ||
      this == AreaClass.square;
}

/// The wall material of a room class: the prefix of its pieces in
/// `assets/art/borders/` (`brick_face`, `brick_cap`...). Null outdoors.
String? wallMaterial(AreaClass k) => switch (k) {
  AreaClass.house => 'house',
  AreaClass.brick => 'brick',
  AreaClass.stone => 'stone',
  AreaClass.log => 'log',
  AreaClass.plank => 'plank',
  AreaClass.glass => 'glass',
  AreaClass.car => 'car',
  AreaClass.ship => 'ship',
  AreaClass.cave => 'cave',
  AreaClass.castle => 'castle',
  _ => null,
};

/// The places whose public buildings are brick (the hotel, school and
/// museum too: a choice for the owner, docs/Borders.md 2).
const Set<String> _brickPlaces = <String>{
  'city', 'paris', 'village', 'wintertown', 'wintercity', 'school', //
  'school_xmas', 'museum', 'hotel', 'hotel_vintage', 'rooftops',
};

/// The places of homes in plaster: the house, Grandma's, the flats and the
/// cat cafe.
const Set<String> _housePlaces = <String>{
  'home',
  'home_cat',
  'grandma',
  'flats',
  'catcafe',
};

/// The places whose rooms are log cabins and huts.
const Set<String> _logPlaces = <String>{
  'forest',
  'cabin',
  'ski',
  'frozenlake',
  'workshop',
  'stable',
  'camp',
};

/// The station's buildings, in dressed stone.
const Set<String> _stationRooms = <String>{
  'Ticket Hall', 'Waiting Room', 'Station Cafe', 'Parcels', 'Cloakroom', //
  'Station Hall',
};

/// A train's cars: their shells are drawn by the station (GEN-100).
const Set<String> _carRooms = <String>{
  'Engine',
  '1st Class',
  '2nd Class',
  'Buffet',
  'Sleeper',
  'Baggage Van',
};

/// The sheds, barns and kiosks in weatherboard planks.
const Set<String> _plankRooms = <String>{
  'Barn',
  'Stalls',
  'Hay Loft',
  'Sleigh Shed',
  'Potting Shed',
};

/// The kiosk cafes of the beach and the parks, in planks.
const Set<String> _kioskPlaces = <String>{'beach', 'park', 'winterpark'};

const Set<String> _decks = <String>{
  'Pier', 'Jetty', 'Deck', 'Bow', 'Porch', 'Sun Terrace', 'Roof Terrace', //
  'Balcony',
};
const Set<String> _yards = <String>{
  'Yard', 'Snowy Yard', 'Back Yard', 'Loading Bay', 'Courtyard', //
  'Rooftop Garden', 'Well Yard',
};
const Set<String> _squares = <String>{
  'Square',
  'Clock Square',
  'Market',
  'Christmas Market',
  'Terrace',
  'Plaza',
};

/// The places of the castle class (the History mode to come).
const Set<String> _castlePlaces = <String>{'castle'};

/// The places whose rooms indoors each stand in a building of their own:
/// two rooms side by side meet in a party wall, not an inner wall.
const Set<String> _separate = <String>{
  'city', 'paris', 'village', 'wintertown', 'wintercity', 'frozenlake', //
  'ski', 'rooftops',
};

/// Whether area [area] of the place [setting] is indoors, by the place
/// data (`AreaSpec.indoor`); null when the place does not list it.
bool? _indoor(String setting, String area) {
  final s = findSetting(setting);
  if (s == null) return null;
  for (final a in <AreaSpec>[...s.areas, ...s.awaitedAreas]) {
    if (a.name == area) return a.indoor;
  }
  return null;
}

/// The class of area [area] in the place [setting] (docs/Borders.md 2).
AreaClass areaClassOf(String setting, String area) {
  if (_carRooms.contains(area)) return AreaClass.car;
  if (_decks.contains(area)) return AreaClass.deck;
  if (_yards.contains(area)) return AreaClass.yard;
  if (_squares.contains(area)) return AreaClass.square;
  final floor = floorOf(area, setting);
  final indoor =
      (_indoor(setting, area) ?? false) && !halfOpenRooms.contains(area) ||
      area == 'Greenhouse';
  if (indoor) {
    if (area == 'Greenhouse') return AreaClass.glass;
    if (area == 'Cave' || area == 'Grotto') return AreaClass.cave;
    if (_castlePlaces.contains(setting)) return AreaClass.castle;
    if (_stationRooms.contains(area)) return AreaClass.stone;
    if (setting.startsWith('ship')) return AreaClass.ship;
    if (setting.startsWith('farm') && area == 'House') return AreaClass.house;
    if (_plankRooms.contains(area) ||
        area == 'Cafe' && _kioskPlaces.contains(setting)) {
      return AreaClass.plank;
    }
    if (_logPlaces.contains(setting)) return AreaClass.log;
    if (_housePlaces.contains(setting) ||
        setting == 'rooftops' && area == 'Attic') {
      return AreaClass.house;
    }
    if (_brickPlaces.contains(setting)) return AreaClass.brick;
    // A place the table does not know yet: plaster, the plainest wall.
    return AreaClass.house;
  }
  if (area.contains('Platform')) return AreaClass.platform;
  return switch (floor) {
    'grass' => AreaClass.grass,
    'meadow' => AreaClass.meadow,
    'soil' || 'straw' => AreaClass.soil,
    'forest' => AreaClass.forest,
    'sand' => AreaClass.sand,
    'rock' => AreaClass.rock,
    'water' => AreaClass.water,
    'snow' => AreaClass.snow,
    'snowy_forest' => AreaClass.snowForest,
    'ice' => AreaClass.ice,
    'path' => AreaClass.path,
    'snowy_path' => AreaClass.snowPath,
    'cobble' || 'concrete' => AreaClass.street,
    'roof_tiles' => AreaClass.roof,
    'stone' => AreaClass.square,
    'wood' || 'deck' => AreaClass.deck,
    _ => AreaClass.grass,
  };
}

/// The building area [area] of class [k] in [setting] stands in: two rooms
/// of one building meet in an inner wall, of two in a party wall
/// (docs/Borders.md 3). Each car of a train, each room of a place of
/// separate buildings, and the Sleigh Shed are buildings of their own.
String buildingOf(String setting, String area, AreaClass k) {
  final s = setting.replaceAll('_vintage', '').replaceAll('_cat', '');
  if (k == AreaClass.car ||
      _separate.contains(s) ||
      k == AreaClass.plank && area == 'Sleigh Shed') {
    return '$setting:$area';
  }
  return '$setting:${k.name}';
}
