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
  'cash_register_back',
  'screen_back',
  // The toy counter's teddy bears, cut from its drawing when it was drawn
  // blank (owner, 2026-12-13: "placement points for additional objects on
  // these counters"; assets/art/top_spots.json). A teddy is no lost thing
  // of any mode (the Christmas toys lost are the drum and the train).
  'teddy_bear',
  'teddy_bear_2',
];

/// The object kinds that get a top: every kind with a blank drawing (the
/// seventeen of 2026-12-11, and the toy counter since 2026-12-13).
const Set<String> tableKinds = <String>{
  'small table',
  'dining table',
  'school desk',
  'long table',
  'till counter',
  'kitchen worktop',
  'work table',
  'long desk',
  'kitchen corner counter',
  'corner desk',
  'corner cafe counter',
  'shop counter',
  'service desk',
  'canteen counter',
  'bank teller counter',
  'bar counter',
  'reception desk',
  'toy counter',
};

/// The tops a kind carries wherever it stands, before its room's: the
/// counters people pay at hold a till or a card terminal, the reception desk
/// its bell, a desk its screen (owner, 2026-12-11, above).
///
/// On a counter where staff stand (`behindKinds`, GEN-099) the till and the
/// screen face the staff at the back, the player seeing them from the
/// customer's side: `cash_register_back`, `screen_back`; the card terminal
/// faces the customer, on the counter's near edge (owner, 2026-12-12 22:18,
/// input/behind_1-3.png: "it's unclear what "behind the counter" means
/// because the objects on the counter are facing the opposite way").
const Map<String, List<String>> kindTops = <String, List<String>>{
  'till counter': <String>['pos_device', 'cash_register_back'],
  'shop counter': <String>['cash_register_back', 'pos_device'],
  'service desk': <String>['pos_device', 'papers'],
  'bank teller counter': <String>['screen_back', 'papers'],
  'reception desk': <String>['bell', 'screen_back'],
  'corner desk': <String>['screen', 'papers'],
  'long desk': <String>['screen', 'papers'],
  // Its teddies (the "teddy counter" in English), one of each a counter.
  'toy counter': <String>['teddy_bear', 'teddy_bear_2'],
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

/// The narrow tops, by file name under `assets/art/tops/`: small things for a
/// counter or desk whose top face is narrower than every top of its list
/// (a counter standing down the board), each at most 10 art pixels wide on a
/// canvas of one square (docs/ArtStyle.md 1.1, docs/Art.md 12.73).
///
/// The owner, 2026-12-12, ruling the emulator audit's question (299b470: on
/// Easy 70 every top was wider than its narrow face and drawn at about half
/// its pixel): "Small items for them". So the view, on a table standing down
/// the board (two squares or more in one column; a one-square table keeps its
/// own tops, its plates smaller where need be), where no top of the table's
/// list fits its face at its own size, picks from these instead,
/// drawn at the board's full pixel (one square, never scaled down): the
/// kind's first ([narrowKindTops]), else the room's ([narrowTops]), else
/// [defaultNarrowTops]. The lists follow the room's sense (the agent's choice
/// that night, the owner asleep): a kitchen worktop a cup, a mug, the coffees
/// (two cups: "no longer salt and pepper", owner 2026-12-12), a plant; a bar
/// a cup, a mug, a vase; a desk a phone, books, a mug; a reception a phone, a plant, a vase.
const List<String> narrowTopNames = <String>[
  'narrow_cup',
  'narrow_vase',
  'narrow_phone',
  'narrow_coffees',
  'narrow_plant',
  'narrow_candle',
  'narrow_mug',
  'narrow_books',
];

const List<String> _kitchenNarrow = <String>[
  'narrow_cup',
  'narrow_mug',
  'narrow_coffees',
  'narrow_plant',
];
const List<String> _barNarrow = <String>[
  'narrow_cup',
  'narrow_mug',
  'narrow_vase',
];
const List<String> _deskNarrow = <String>[
  'narrow_phone',
  'narrow_books',
  'narrow_mug',
];
const List<String> _receptionNarrow = <String>[
  'narrow_phone',
  'narrow_plant',
  'narrow_vase',
];
const List<String> _readingNarrow = <String>[
  'narrow_books',
  'narrow_candle',
  'narrow_mug',
];

/// The narrow tops a kind carries wherever it stands, before its room's.
const Map<String, List<String>> narrowKindTops = <String, List<String>>{
  'kitchen worktop': _kitchenNarrow,
  'bar counter': _barNarrow,
  'corner cafe counter': _barNarrow,
  'school desk': <String>['narrow_books', 'narrow_mug'],
  'long desk': _deskNarrow,
  'corner desk': _deskNarrow,
  'bank teller counter': _deskNarrow,
  'reception desk': _receptionNarrow,
  'service desk': _receptionNarrow,
};

/// Room name -> the narrow tops it may carry, the first preferred: the
/// kitchens, the bars and cafes, the reading rooms, the desks' rooms.
const Map<String, List<String>> narrowTops = <String, List<String>>{
  'Kitchen': _kitchenNarrow,
  'Galley': _kitchenNarrow,
  'Canteen': _kitchenNarrow,
  'House': _kitchenNarrow,
  'Bakery': _kitchenNarrow,
  'Bar': _barNarrow,
  'Bistro': _barNarrow,
  'Cafe': _barNarrow,
  'Cafe Room': _barNarrow,
  'Coffee House': _barNarrow,
  'Dining Car': _barNarrow,
  'Break Room': _barNarrow,
  'Tea Garden': _barNarrow,
  'Library': _readingNarrow,
  'Bedroom': _readingNarrow,
  'Attic': _readingNarrow,
  'Cabin': _readingNarrow,
  'Classroom': <String>['narrow_books', 'narrow_mug'],
  'Bookshop': <String>['narrow_books', 'narrow_plant'],
  'Bank': _deskNarrow,
  'Post Office': _deskNarrow,
  'Mail Room': _deskNarrow,
  'Town Hall': _deskNarrow,
  'Lobby': _receptionNarrow,
  'Hall': _receptionNarrow,
  'Station Hall': _receptionNarrow,
};

/// Narrow tops for a place with no line of its own.
const List<String> defaultNarrowTops = <String>[
  'narrow_cup',
  'narrow_vase',
  'narrow_plant',
];
