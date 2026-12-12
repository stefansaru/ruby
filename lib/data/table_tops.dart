/// The small things the view lays on a BLANK table or counter, chosen by the
/// room the table stands in.
///
/// The owner, 2026-12-10, evening (TODO 332, on `more4/hotel-7` and
/// `train-4`): "Objects such as the tables, kitchen counters, or similar,
/// should be drawn blank, so that we can add different objects on top of them
/// depending on which room we're in. I know this means generating more
/// objects." Ruled by multiple choice the same evening: the things on top
/// are drawn by the VIEW on a blank table, chosen by the room; no new kinds
/// (a table is still a table to the player and the rules).
///
/// Read by the view since 2026-12-11 (`BoardObjects._tops`): a table kind of
/// [tableKinds] with a blank drawing (`assets/art/objects/<name>_blank.png`,
/// `assets/art/wide/<name>_<way>_blank.png`; redrawn in the style of
/// docs/ArtStyle.md on 2026-12-11, docs/Art.md 12.67) is drawn blank with a
/// top on it (`assets/art/tops/<name>.png`, drawn at about half a square): the
/// kind's own tops first ([kindTops]: a counter carries its till), else the
/// room's ([tableTops]), else [defaultTops].
///
/// The rooms are every area of `settings.dart`, `cats.dart` and
/// `christmas.dart` that lists a table kind (54 on 2026-12-10; the places of
/// `more_settings.dart` are in no pack and not listed). The owner's examples
/// came first (Kitchen: a teapot, a bread basket, a fruit bowl; Library:
/// books, a candle, papers; Cafe: a cake, a teapot; Living Room: a vase, a
/// chess board; the workshop rooms: a toolbox; Bedroom: books, a candle); the
/// rest follow their sense. Nothing here is a lost thing of any mode (the
/// art rule of docs/Art.md: no ruby, key, crown, present or toy on a drawing).
library;

/// The tops drawn, by file name under `assets/art/tops/`: the twelve of
/// 2026-12-10, and five more of 2026-12-11 for the counters and the tables
/// people eat at (owner, 2026-12-11: "The counter should be generic ... to be
/// able to place any objects on it. In this case a cashier device, or a PoS
/// device for payment"; "leave the table empty and generate the plates to be
/// placed on top of the generic table").
const List<String> topNames = <String>[
  'cash_register',
  'pos_device',
  'plates_set',
  'bell',
  'screen',
  'teapot',
  'books',
  'cake',
  'vase',
  'fruit_bowl',
  'papers',
  'lantern',
  'bread_basket',
  'toolbox',
  'sewing_basket',
  'chess_board',
  'candle',
];

/// The object kinds that get a top: every kind with a blank drawing (the
/// seventeen of 2026-12-11).
const Set<String> tableKinds = <String>{
  'small table',
  'dining table',
  'school desk',
  'long table',
  'sales counter',
  'kitchen worktop',
  'work table',
  'long desk',
  'corner counter',
  'corner desk',
  'corner cafe counter',
  'shop counter',
  'service counter',
  'serving counter',
  'bank teller counter',
  'bar counter',
  'reception desk',
};

/// The tops a kind carries wherever it stands, before its room's: the
/// counters people pay at hold a till or a card terminal, the reception desk
/// its bell, a desk its screen (owner, 2026-12-11, above).
const Map<String, List<String>> kindTops = <String, List<String>>{
  'sales counter': <String>['pos_device', 'cash_register'],
  'shop counter': <String>['cash_register', 'pos_device'],
  'service counter': <String>['pos_device', 'papers'],
  'bank teller counter': <String>['screen', 'papers'],
  'reception desk': <String>['bell', 'screen'],
  'corner desk': <String>['screen', 'papers'],
  'long desk': <String>['screen', 'papers'],
};

/// Tops for a room with no line of its own.
const List<String> defaultTops = <String>['vase', 'candle'];

/// Room name -> the tops it may carry, the first preferred.
const Map<String, List<String>> tableTops = <String, List<String>>{
  // The station's (GEN-100, 2026-12-12).
  '1st Class': <String>['teapot', 'books'],
  'Attic': <String>['candle', 'books'],
  'Bakery': <String>['bread_basket', 'cake'],
  'Bank': <String>['papers'],
  'Bar': <String>['cake', 'teapot'],
  'Bathroom': <String>['candle', 'vase'],
  'Bedroom': <String>['books', 'candle'],
  'Bistro': <String>['plates_set', 'teapot', 'cake', 'vase'],
  'Bookshop': <String>['books', 'papers'],
  'Break Room': <String>['teapot', 'cake', 'chess_board'],
  'Bridge': <String>['papers', 'lantern'],
  'Buffet': <String>['plates_set', 'teapot', 'vase'],
  'Cabin': <String>['lantern', 'candle', 'books'],
  'Cafe': <String>['plates_set', 'cake', 'teapot'],
  'Cafe Room': <String>['cake', 'teapot'],
  'Canteen': <String>['plates_set', 'fruit_bowl', 'bread_basket'],
  'Chalet': <String>['teapot', 'candle'],
  'Chocolate Shop': <String>['cake'],
  'Christmas Market': <String>['lantern', 'bread_basket'],
  'Classroom': <String>['books', 'papers'],
  'Coffee House': <String>['teapot', 'cake'],
  'Department Store': <String>['papers'],
  'Dino Room': <String>['books', 'papers'],
  'Field': <String>['fruit_bowl', 'bread_basket'],
  'Fishing Hut': <String>['lantern', 'candle'],
  'Gallery': <String>['vase', 'candle'],
  'Galley': <String>['teapot', 'bread_basket', 'fruit_bowl'],
  'Garage': <String>['toolbox'],
  'Garden': <String>['teapot', 'vase'],
  'Gift Shop': <String>['vase', 'books'],
  'Greenhouse': <String>['vase'],
  'Hall': <String>['vase', 'candle'],
  'House': <String>['teapot', 'bread_basket', 'candle'],
  'Inn': <String>['candle', 'bread_basket', 'teapot'],
  'Kitchen': <String>['teapot', 'bread_basket', 'fruit_bowl'],
  'Library': <String>['books', 'candle', 'papers'],
  'Living Room': <String>['vase', 'chess_board'],
  'Lobby': <String>['vase', 'papers'],
  'Mail Room': <String>['papers'],
  'Market': <String>['fruit_bowl', 'bread_basket'],
  'Paint Room': <String>['toolbox', 'papers'],
  'Post Office': <String>['papers'],
  'Rental Hut': <String>['papers', 'toolbox'],
  'Shop': <String>['papers'],
  'Station Hall': <String>['papers'],
  'Station Cafe': <String>['cake', 'teapot'],
  'Suite': <String>['vase', 'books'],
  'Sun Terrace': <String>['teapot', 'cake'],
  'Tea Garden': <String>['teapot', 'cake'],
  'Terrace': <String>['teapot', 'vase'],
  'Town Hall': <String>['papers', 'candle'],
  'Toy Bench': <String>['toolbox', 'sewing_basket'],
  'Toy Shop': <String>['sewing_basket', 'books'],
  'Warming Hut': <String>['lantern', 'teapot'],
  'Wrapping Room': <String>['sewing_basket', 'papers'],
};
