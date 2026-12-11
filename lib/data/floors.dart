/// Which floor each area is drawn with (docs/Art.md section 2). One floor
/// per area name, whatever the setting; sixteen floors cover them all.
///
/// This is the only copy: the art prompt writer reads it from here, and a
/// test fails when an area of settings.dart is missing.
library;

const Map<String, String> floorOfArea = <String, String>{
  'Kitchen': 'tile',
  'Bedroom': 'carpet',
  'Bathroom': 'tile',
  'Living Room': 'wood',
  'Hall': 'wood',
  // The Hall's upstairs twin (night of 2026-12-10, GEN-090).
  'Landing': 'wood',
  'Garden': 'grass',
  'Garage': 'concrete',
  'Sand': 'sand',
  'Sea': 'water',
  'Pier': 'deck',
  'Cafe': 'wood',
  'Dunes': 'sand',
  'Rocks': 'rock',
  'Clearing': 'grass',
  'Pines': 'forest',
  'Lake': 'water',
  'Cabin': 'wood',
  'Path': 'path',
  'Cave': 'rock',
  'Street': 'cobble',
  'Shop': 'tile',
  'Square': 'stone',
  'Bank': 'carpet',
  'Park': 'grass',
  'Barn': 'wood',
  'Field': 'soil',
  // The trains' outside (night of 2026-12-10, GEN-092); the Snow Train's
  // platform is snowy by `placeFloorOfArea`.
  'Platform': 'stone',
  'Meadow': 'meadow',
  'Yard': 'path',
  'House': 'carpet',
  'Pond': 'water',
  // The open-air places' stream (GEN-094, 2026-12-11).
  'Stream': 'water',
  'Orchard': 'meadow',
  'Classroom': 'wood',
  'Library': 'carpet',
  'Gym': 'wood',
  'Canteen': 'tile',
  'Engine': 'metal',
  'First Class': 'carpet',
  'Second Class': 'wood',
  'Dining Car': 'tile',
  'Sleeper': 'carpet',
  'Luggage Car': 'metal',
  'Deck': 'deck',
  'Bridge': 'wood',
  'Galley': 'tile',
  'Hold': 'metal',
  'Bow': 'deck',
  'Fire Ring': 'path',
  'Tents': 'grass',
  'Woods': 'forest',
  'Lobby': 'stone',
  'Suite': 'carpet',
  'Attic': 'wood',
  'Bar': 'wood',
  'Pool': 'water',
  'Lawn': 'grass',
  'Playground': 'sand',
  'Rose Garden': 'meadow',
  'Gallery': 'wood',
  'Dino Room': 'stone',
  'Gift Shop': 'tile',
};

/// The floor of an area in one place where it differs from the area's
/// name elsewhere ([floorOfArea]), by the place's id. The Camp's Field is
/// grass: it holds tables, picnics and a volleyball net, and the Farm's
/// ploughed soil said crops (owner, 2026-12-02, on the map viewers'
/// report: "Fix all"; until then Settings.md called the shared soil
/// intended).
const Map<String, Map<String, String>> placeFloorOfArea =
    <String, Map<String, String>>{
      'camp': <String, String>{'Field': 'grass'},
      // The everyday train's outside (night of 2026-12-10, GEN-092): a paved
      // platform, a green wood, a sandy shore, a meadow.
      'train': <String, String>{
        'Platform': 'stone',
        'Pine Wood': 'forest',
        'Shore': 'sand',
        'Meadow': 'meadow',
      },
      // The Snow Train's field is snow (the everyday Field is soil).
      'snowtrain': <String, String>{'Field': 'snow', 'Platform': 'snowy_path'},
      // The places of 2026-12-02 (GEN-061, places spec section 3): Grandma's living room dressed for Christmas, a
      // playground under snow, the Cat Cafe's stone hall.
      // London's Bus Stop (waiting) is a plain path; Winter City's is
      // snowy (christmas.dart).
      'london': <String, String>{'Bus Stop': 'path'},
      'grandma': <String, String>{'Living Room': 'festive_carpet'},
      'winterpark': <String, String>{'Playground': 'snow'},
      'catcafe': <String, String>{'Hall': 'stone'},
    };
