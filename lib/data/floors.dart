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
  // The stations' platforms (GEN-100, 2026-12-12), paved; the Snow
  // Train's snowy by `placeFloorOfArea`.
  'Platform 1': 'stone',
  'Platform 2': 'stone',
  'Platform 3': 'stone',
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
  // The cars and the building of a station (GEN-100, 2026-12-12).
  'Engine': 'metal',
  '1st Class': 'carpet',
  '2nd Class': 'wood',
  'Buffet': 'tile',
  'Sleeper': 'carpet',
  'Baggage Van': 'metal',
  'Ticket Hall': 'stone',
  'Waiting Room': 'wood',
  'Station Cafe': 'tile',
  'Parcels': 'wood',
  'Cloakroom': 'wood',
  'Forecourt': 'cobble',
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
      // The Snow Train's station under snow (GEN-100, 2026-12-12): its
      // platforms and forecourt snowy paths, its lawn snow.
      'snowtrain': <String, String>{
        'Platform 1': 'snowy_path',
        'Platform 2': 'snowy_path',
        'Platform 3': 'snowy_path',
        'Forecourt': 'snowy_path',
        'Garden': 'snow',
      },
      // The places of 2026-12-02 (GEN-061, places spec section 3): Grandma's living room dressed for Christmas, a
      // playground under snow, the Cat Cafe's stone hall.
      // London's Bus Stop (waiting) is a plain path; Winter City's is
      // snowy (christmas.dart).
      'london': <String, String>{'Bus Stop': 'path'},
      'grandma': <String, String>{'Living Room': 'festive_carpet'},
      'winterpark': <String, String>{'Playground': 'snow'},
      'catcafe': <String, String>{'Hall': 'stone'},
      // The ski resort's Car Park, asphalt under snow (GEN-103; owner,
      // 2026-12-13: the Base Station renamed); the waiting places' Car
      // Park is concrete.
      'ski': <String, String>{'Car Park': 'snowy_asphalt'},
    };
