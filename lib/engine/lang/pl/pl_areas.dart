/// Polish: the areas, the places and the grids. The key is the English
/// name the game stores.
///
/// An area: its name as the tab on the wall shows it (short: the tab is
/// narrow), and how a sentence says "in" it: the preposition and the form
/// it governs ("w kuchni", "na pokładzie", "przy wejściu", "wśród sosen",
/// "u krawca", "za kulisami"). In a sentence an area is written small, as
/// Polish writes any common noun: "Była w **kuchni**."
///
/// Words kept out of these names on purpose, because the game uses them
/// for something else: "pole" (a square), "rząd" (a row), "kolumna" (a
/// column), "róg" (a corner), "krawędź" (the edge), "plansza" (a grid).
/// So a field is "łąka", the flower paths are "alejki" (since 2026-12-06;
/// "kwiaty" until then), a camp site is a "kemping".
///
/// An area that is another thing in one place has a second entry keyed
/// "place|Area" (`WordingBase.placed`, 2026-12-01): the ship's "Cabin" is
/// a "kajuta", the school's "Yard" a "boisko". The entry without a place
/// is the general word.
library;

import 'pl_grammar.dart';

const Map<String, Place> plAreas = <String, Place>{
  // home
  'Kitchen': Place('Kuchnia', 'w', 'kuchni'),
  'Bedroom': Place('Sypialnia', 'w', 'sypialni'),
  'Bathroom': Place('Łazienka', 'w', 'łazience'),
  'Living Room': Place('Salon', 'w', 'salonie'),
  'Hall': Place('Hol', 'w', 'holu'),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': Place('Podest', 'na', 'podeście'),
  'Garden': Place('Ogród', 'w', 'ogrodzie'),
  'Garage': Place('Garaż', 'w', 'garażu'),
  // beach
  'Sand': Place('Piasek', 'na', 'piasku'),
  'Sea': Place('Morze', 'w', 'morzu'),
  'Pier': Place('Molo', 'na', 'molo'),
  'Cafe': Place('Kawiarnia', 'w', 'kawiarni'),
  // Problem 80 (2026-12-04): no area shares a word with an object of its
  // place (agent draft, TODO 142).
  'Dunes': Place('Pagórki', 'na', 'pagórkach'),
  'Rocks': Place('Brzeg', 'na', 'brzegu'),
  // forest
  'Clearing': Place('Polana', 'na', 'polanie'),
  'Pines': Place('Bór', 'w', 'borze'),
  'Lake': Place('Jezioro', 'na', 'jeziorze'),
  // A hut in the forest ("chata"), a room on the ship ("kajuta"). Until
  // 2026-12-01 both were "kwatera", the one word not wrong in either.
  'Cabin': Place('Chata', 'w', 'chacie'),
  'ship|Cabin': Place('Kajuta', 'w', 'kajucie'),
  'Path': Place('Ścieżka', 'na', 'ścieżce'),
  'Cave': Place('Jaskinia', 'w', 'jaskini'),
  // city
  'Street': Place('Ulica', 'na', 'ulicy'),
  'Shop': Place('Sklep', 'w', 'sklepie'),
  'Square': Place('Plac', 'na', 'placu'),
  'Bank': Place('Bank', 'w', 'banku'),
  'Park': Place('Park', 'w', 'parku'),
  // farm
  'Barn': Place('Stodoła', 'w', 'stodole'),
  'Field': Place('Łąka', 'na', 'łące'),
  'Yard': Place('Podwórko', 'na', 'podwórku'),
  'House': Place('Dom', 'w', 'domu'),
  'Pond': Place('Staw', 'na', 'stawie'),
  // The stream (GEN-094, 2026-12-11; agent draft).
  'Stream': Place('Strumień', 'w', 'strumieniu'),
  'Orchard': Place('Sad', 'w', 'sadzie'),
  // school
  'Classroom': Place('Klasa', 'w', 'klasie'),
  'Library': Place('Biblioteka', 'w', 'bibliotece'),
  'Gym': Place('Sala sportowa', 'w', 'sali sportowej'),
  'Canteen': Place('Stołówka', 'w', 'stołówce'),
  // The school's Hall is its assembly hall (owner's ruling of 2026-12-06
  // on the name review, by the drawing: rows of long benches in both
  // schools, the piano in the Christmas one), as Spanish "Salón"; "Hol"
  // until then. One word for both schools.
  'school|Hall': Place('Aula', 'w', 'auli'),
  'school_xmas|Hall': Place('Aula', 'w', 'auli'),
  // The farm's yard is a "podwórko". The school's is drawn with benches,
  // trees, a hedge and a flower bed on a sandy path: a schoolyard, not a
  // pitch (2026-12-07, open rows; "Boisko" until then).
  'school|Yard': Place('Dziedziniec', 'na', 'dziedzińcu'),
  // train
  'Engine': Place('Lokomotywa', 'w', 'lokomotywie'),
  'First Class': Place('Klasa 1', 'w', 'klasie 1'),
  'Second Class': Place('Klasa 2', 'w', 'klasie 2'),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  '1st Class': Place('Klasa 1', 'w', 'klasie 1'),
  '2nd Class': Place('Klasa 2', 'w', 'klasie 2'),
  'Buffet': Place('Wagon barowy', 'w', 'wagonie barowym'),
  'Baggage Van': Place('Furgon', 'w', 'furgonie'),
  'Ticket Hall': Place('Kasy biletowe', 'przy', 'kasach biletowych'),
  'Waiting Room': Place('Poczekalnia', 'w', 'poczekalni'),
  'Station Cafe': Place('Kawiarnia dworcowa', 'w', 'kawiarni dworcowej'),
  'Parcels': Place('Punkt paczek', 'w', 'punkcie paczek'),
  'Cloakroom': Place('Szatnia', 'w', 'szatni'),
  'Platform 1': Place('Peron 1', 'na', 'peronie 1'),
  'Platform 2': Place('Peron 2', 'na', 'peronie 2'),
  'Platform 3': Place('Peron 3', 'na', 'peronie 3'),
  'Forecourt': Place('Plac dworcowy', 'na', 'placu dworcowym'),
  // As English "Restaurant", and short enough for the tab (ChatGPT + Gemini
  // review, 2026-12-06; "Wagon z bufetem" until then).
  'Dining Car': Place('Restauracja', 'w', 'restauracji'),
  'Sleeper': Place('Wagon sypialny', 'w', 'wagonie sypialnym'),
  'Luggage Car': Place('Wagon bagażowy', 'w', 'wagonie bagażowym'),
  // ship
  'Deck': Place('Pokład', 'na', 'pokładzie'),
  'Bridge': Place('Mostek', 'na', 'mostku'),
  'Galley': Place('Kambuz', 'w', 'kambuzie'),
  'Hold': Place('Ładownia', 'w', 'ładowni'),
  'Bow': Place('Dziób', 'na', 'dziobie'),
  // camp
  'Fire Ring': Place('Palenisko', 'przy', 'palenisku'),
  'Tents': Place('Obozowisko', 'na', 'obozowisku'),
  'Woods': Place('Las', 'w', 'lesie'),
  // hotel
  'Lobby': Place('Hol', 'w', 'holu'),
  'Suite': Place('Apartament', 'w', 'apartamencie'),
  'Attic': Place('Strych', 'na', 'strychu'),
  'Bar': Place('Bar', 'w', 'barze'),
  'Pool': Place('Basen', 'w', 'basenie'),
  // park
  'Lawn': Place('Trawnik', 'na', 'trawniku'),
  'Playground': Place('Plac zabaw', 'na', 'placu zabaw'),
  'Rose Garden': Place('Ogród', 'w', 'ogrodzie'),
  // museum
  'Gallery': Place('Galeria', 'w', 'galerii'),
  // A room, not "among the dinosaurs" (owner's ruling of 2026-12-06 on the
  // name review; GEN-076: an area is not said as standing among things).
  'Dino Room': Place('Sala dinozaurów', 'w', 'sali dinozaurów'),
  'Gift Shop': Place('Sklepik', 'w', 'sklepiku'),
  // cabin
  'Parlour': Place('Salonik', 'w', 'saloniku'),
  'Pantry': Place('Spiżarnia', 'w', 'spiżarni'),
  'Porch': Place('Ganek', 'na', 'ganku'),
  // As English "Yard"; the Christmas school's is the school's "Dziedziniec" ("Boisko" until
  // the open rows of 2026-12-07)
  // (ChatGPT + Gemini review, 2026-12-06 + agent; "Śnieżne podwórko" until
  // then).
  'Snowy Yard': Place('Podwórko', 'na', 'podwórku'),
  'school_xmas|Snowy Yard': Place('Dziedziniec', 'na', 'dziedzińcu'),
  // workshop
  'Toy Bench': Place('Pracownia', 'w', 'pracowni'),
  'Paint Room': Place('Malarnia', 'w', 'malarni'),
  'Wrapping Room': Place('Pakowalnia', 'w', 'pakowalni'),
  'Store Room': Place('Magazyn', 'w', 'magazynie'),
  'Mail Room': Place('Sortownia', 'w', 'sortowni'),
  'Break Room': Place('Świetlica', 'w', 'świetlicy'),
  'Loading Bay': Place('Rampa', 'na', 'rampie'),
  // stable
  'Stalls': Place('Boksy', 'w', 'boksach'),
  'Hay Loft': Place('Stryszek', 'na', 'stryszku'),
  'Tack Room': Place('Siodlarnia', 'w', 'siodlarni'),
  'Sleigh Shed': Place('Wozownia', 'w', 'wozowni'),
  'Paddock': Place('Wybieg', 'na', 'wybiegu'),
  'Frozen Pond': Place('Zamarznięty staw', 'na', 'zamarzniętym stawie'),
  'Frozen Stream': Place(
    'Zamarznięty strumień',
    'na',
    'zamarzniętym strumieniu',
  ),
  'Pine Wood': Place('Bór', 'w', 'borze'),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': Place('Peron', 'na', 'peronie'),
  'Meadow': Place('Łąka', 'na', 'łące'),
  // village
  'Market': Place('Targ', 'na', 'targu'),
  'Bakery': Place('Piekarnia', 'w', 'piekarni'),
  'Post Office': Place('Poczta', 'na', 'poczcie'),
  'Ice Rink': Place('Lodowisko', 'na', 'lodowisku'),
  'Snowy Lane': Place('Uliczka', 'na', 'uliczce'),
  'Inn': Place('Gospoda', 'w', 'gospodzie'),
  // office
  // Not the place's own name "Biuro" (owner's ruling of 2026-12-06 on the
  // name review; a place in no pack yet).
  'Open Office': Place('Sala biurowa', 'w', 'sali biurowej'),
  'Meeting Room': Place('Sala narad', 'w', 'sali narad'),
  'Server Room': Place('Serwerownia', 'w', 'serwerowni'),
  'Reception': Place('Recepcja', 'w', 'recepcji'),
  'Lounge': Place('Salonik', 'w', 'saloniku'),
  'Print Room': Place('Drukarnia', 'w', 'drukarni'),
  // police
  'Front Desk': Place('Dyżurka', 'w', 'dyżurce'),
  'Detectives': Place('Detektywi', 'u', 'detektywów'),
  'Cells': Place('Cele', 'w', 'celach'),
  'Interview Room': Place('Pokój przesłuchań', 'w', 'pokoju przesłuchań'),
  'Evidence Room': Place('Magazyn dowodów', 'w', 'magazynie dowodów'),
  'Car Park': Place('Parking', 'na', 'parkingu'),
  // arena
  'Stage': Place('Scena', 'na', 'scenie'),
  'Stands': Place('Trybuny', 'na', 'trybunach'),
  'Backstage': Place('Kulisy', 'za', 'kulisami'),
  'Practice Room': Place('Sala ćwiczeń', 'w', 'sali ćwiczeń'),
  'Snack Bar': Place('Bufet', 'w', 'bufecie'),
  'Entrance': Place('Wejście', 'przy', 'wejściu'),
  'Commentary Box': Place('Kabina', 'w', 'kabinie'),
  // flats
  // "Klatka schodowa" (all four, open rows of 2026-12-07: "Podest" is only
  // the landing). Undone that day for cat titles of 46 to 48 letters
  // (GEN-033); applied with the packs made again (owner, 2026-12-08:
  // "Apply all, remake packs"). Shares "schod" with the steps "schodki":
  // an approved overlap in test/lang/area_names_test.dart.
  'Stairwell': Place('Klatka schodowa', 'na', 'klatce schodowej'),
  'Flat 1': Place('Mieszkanie 1', 'w', 'mieszkaniu 1'),
  'Flat 2': Place('Mieszkanie 2', 'w', 'mieszkaniu 2'),
  'Laundry': Place('Pralnia', 'w', 'pralni'),
  // A roof terrace, not the roof (owner's ruling of 2026-12-06 on the name
  // review; "Dach" until then).
  'Roof Terrace': Place('Taras', 'na', 'tarasie'),
  'Courtyard': Place('Dziedziniec', 'na', 'dziedzińcu'),
  'Basement': Place('Piwnica', 'w', 'piwnicy'),
  'Wine Cellar': Place('Piwniczka na wino', 'w', 'piwniczce na wino'),
  // paris
  'Boulevard': Place('Bulwar', 'na', 'bulwarze'),
  'Bistro': Place('Bistro', 'w', 'bistro'),
  'Terrace': Place('Taras', 'na', 'tarasie'),
  // A pavement, as in English: "Skwer" is a small green square, read
  // beside the Plaza's "Plac" (problem 108, 2026-12-05).
  'Kiosk Corner': Place('Chodnik', 'na', 'chodniku'),
  'Plaza': Place('Plac', 'na', 'placu'),
  'Bookshop': Place('Księgarnia', 'w', 'księgarni'),
  // flowers
  // The market's paths, English "Flower Paths" (owner's ruling of
  // 2026-12-06 on the name review; "wśród kwiatów", among the flowers,
  // until then: GEN-076).
  'Flower Rows': Place('Alejki', 'na', 'alejkach'),
  'Greenhouse': Place('Szklarnia', 'w', 'szklarni'),
  'Tulip Beds': Place(
    'Ogród tulipanów',
    'w',
    'ogrodzie tulipanów',
  ), // GEN-076, 2026-12-05
  'Tea Garden': Place('Herbaciarnia', 'w', 'herbaciarni'),
  'Potting Shed': Place('Szopa', 'w', 'szopie'),
  'Canal Side': Place('Nabrzeże', 'na', 'nabrzeżu'),
  'Canal': Place('Kanał', 'na', 'kanale'),
  // festival
  'Main Stage': Place('Scena', 'na', 'scenie'),
  'Crowd Field': Place('Widownia', 'na', 'widowni'),
  'Food Court': Place('Bufet', 'w', 'bufecie'),
  'Campsite': Place('Kemping', 'na', 'kempingu'),
  'Chill-Out Tent': Place('Strefa relaksu', 'w', 'strefie relaksu'),
  'Ticket Gate': Place('Bramki', 'przy', 'bramkach'),
  // desert
  'Spring': Place('Źródło', 'przy', 'źródle'),
  'Palm Grove': Place('Gaj', 'w', 'gaju'),
  'Caravan Camp': Place('Obóz', 'w', 'obozie'),
  'High Dunes': Place('Wydmy', 'na', 'wydmach'),
  'Well Yard': Place('Podwórze', 'na', 'podwórzu'),
  'Ruins': Place('Ruiny', 'w', 'ruinach'),
  'Trading Tent': Place('Kupcy', 'u', 'kupców'),
  // jungle
  'River': Place('Rzeka', 'na', 'rzece'),
  'Riverbank': Place('Brzeg rzeki', 'na', 'brzegu rzeki'),
  'Temple': Place('Świątynia', 'w', 'świątyni'),
  'Tree House': Place('Domek na drzewie', 'w', 'domku na drzewie'),
  'Base Camp': Place('Obóz', 'w', 'obozie'),
  'Waterfall': Place('Wodospad', 'przy', 'wodospadzie'),
  'Thicket': Place('Gąszcz', 'w', 'gąszczu'),
  // cairo
  'Spice Lane': Place('Uliczka przypraw', 'na', 'uliczce przypraw'),
  'Carpet Shop': Place('Sklep z dywanami', 'w', 'sklepie z dywanami'),
  'Tea House': Place('Herbaciarnia', 'w', 'herbaciarni'),
  'Lamp Shop': Place('Sklep z lampami', 'w', 'sklepie z lampami'),
  'Old Gate': Place('Stara brama', 'przy', 'starej bramie'),
  // india
  'Main Road': Place('Główna droga', 'na', 'głównej drodze'),
  'Tea Stall': Place('Herbaciarnia', 'w', 'herbaciarni'),
  'Temple Steps': Place('Schody świątyni', 'na', 'schodach świątyni'),
  'Sweet Shop': Place('Cukiernia', 'w', 'cukierni'),
  'Tailor': Place('Krawiec', 'u', 'krawca'),
  'Ghat': Place('Ghat', 'na', 'ghacie'),
  // london
  'High Street': Place('Główna ulica', 'na', 'głównej ulicy'),
  'Bus Stop': Place('Przystanek', 'na', 'przystanku'),
  'Pub': Place('Pub', 'w', 'pubie'),
  'Tea Room': Place('Herbaciarnia', 'w', 'herbaciarni'),
  'Green': Place('Skwer', 'na', 'skwerze'),
  'Tube Station': Place('Metro', 'w', 'metrze'),
  // wintertown
  'Christmas Market': Place('Jarmark', 'na', 'jarmarku'),
  'Town Hall': Place('Ratusz', 'w', 'ratuszu'),
  'Clock Square': Place('Rynek', 'na', 'rynku'),
  'Toy Shop': Place('Sklep z zabawkami', 'w', 'sklepie z zabawkami'),
  'Chocolate Shop': Place('Czekoladziarnia', 'w', 'czekoladziarni'),
  'Snowy Park': Place('Śnieżny park', 'w', 'śnieżnym parku'),
  'Chapel': Place('Kaplica', 'w', 'kaplicy'),
  // wintercity
  'Skating Rink': Place('Lodowisko', 'na', 'lodowisku'),
  'Tram Stop': Place('Przystanek', 'na', 'przystanku'),
  'Department Store': Place('Dom towarowy', 'w', 'domu towarowym'),
  'Avenue': Place('Aleja', 'w', 'alei'),
  'Coffee House': Place('Kawiarnia', 'w', 'kawiarni'),
  'Rooftop Garden': Place('Ogród na dachu', 'w', 'ogrodzie na dachu'),
  // The hall, not the whole station (ChatGPT + Gemini (second opinion),
  // 2026-12-06; until then "Dworzec", "na dworcu").
  'Station Hall': Place('Hala dworca', 'w', 'hali dworca'),
  // ski
  // The groomed run (GEN-103, 2026-12-13), in the Slope's place.
  'Piste': Place('Trasa', 'na', 'trasie'),
  'Chalet': Place('Schronisko', 'w', 'schronisku'),
  'Rental Hut': Place('Wypożyczalnia', 'w', 'wypożyczalni'),
  'Sun Terrace': Place('Taras', 'na', 'tarasie'),
  'Fir Forest': Place('Las', 'w', 'lesie'),
  'Summit': Place('Szczyt', 'na', 'szczycie'),
  // frozenlake
  'Open Ice': Place('Lód', 'na', 'lodzie'),
  'Fishing Hut': Place('Chatka rybaka', 'w', 'chatce rybaka'),
  'Jetty': Place('Pomost', 'na', 'pomoście'),
  'Shore': Place('Brzeg', 'na', 'brzegu'),
  // "Szopa", a shed (owner, 2026-12-05, problem 101, approved).
  'Boat House': Place('Szopa', 'w', 'szopie'),
  'Pine Point': Place('Sosnowy cypel', 'na', 'sosnowym cyplu'),
  // "Ogrzewalnia" is also a winter shelter for the homeless (ChatGPT + Gemini
  // review, 2026-12-06; the words: Gemini).
  'Warming Hut': Place('Ciepły domek', 'w', 'ciepłym domku'),
  // the lessons and the glossary's pictures
  'Study': Place('Gabinet', 'w', 'gabinecie'),
  'Road': Place('Droga', 'na', 'drodze'),
  'Station': Place('Stacja', 'na', 'stacji'),
  'Restaurant': Place('Restauracja', 'w', 'restauracji'),
  'Shed': Place('Szopa', 'w', 'szopie'),
  // 2026-12-02, the rooms of the new places (draft, TODO 142).
  'Alley': Place('Zaułek', 'w', 'zaułku'),
  'Back Yard': Place('Podwórze', 'na', 'podwórzu'),
  'Cafe Room': Place('Sala kawiarni', 'w', 'sali kawiarni'),
  'Carol Hall': Place('Sala kolęd', 'w', 'sali kolęd'),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony everywhere").
  'Balcony': Place('Balkon', 'na', 'balkonie'),
  'Pine Forest': Place('Bór', 'w', 'borze'),
  // Short enough for the tab (ChatGPT + Gemini review, 2026-12-06; the word:
  // Gemini).
  'Reading Nook': Place('Czytelnia', 'w', 'czytelni'),
  // Shorter for the tab (ChatGPT + Gemini (second opinion), 2026-12-06;
  // until then "Pokój drzemki").
  'Nap Room': Place('Sala drzemek', 'w', 'sali drzemek'),
  'Play Room': Place('Pokój zabaw', 'w', 'pokoju zabaw'),
  'Roofs': Place('Dachy', 'na', 'dachach'),
  // As the English tabs "Slope", "Garden", "Lawn", "Path", and short
  // enough for a tab (ChatGPT + Gemini review, 2026-12-06; until then "Górka
  // saneczkowa", "Zaśnieżony ogród", "Zaśnieżony trawnik", "Zaśnieżona
  // ścieżka").
  'Sledge Hill': Place('Górka', 'na', 'górce'),
  'Snowy Garden': Place('Ogród', 'w', 'ogrodzie'),
  'Snowy Lawn': Place('Trawnik', 'na', 'trawniku'),
  'Snowy Path': Place('Ścieżka', 'na', 'ścieżce'),
};

/// The places, as the list of cases names them. The key is the id of the
/// setting.
const Map<String, String> plPlaces = <String, String>{
  'home': 'Dom',
  'beach': 'Plaża',
  'forest': 'Las',
  'city': 'Miasto',
  'farm': 'Farma',
  'school': 'Szkoła',
  'train': 'Pociąg',
  'ship': 'Statek',
  'camp': 'Biwak',
  'hotel': 'Hotel',
  'park': 'Park',
  'museum': 'Muzeum',
  'cabin': 'Chata',
  'workshop': 'Warsztat',
  'stable': 'Stajnia',
  'village': 'Wioska',
  'office': 'Biuro',
  'police': 'Komisariat',
  'arena': 'Arena',
  'flats': 'Blok',
  'paris': 'Paryż',
  'flowers': 'Targ kwiatów',
  'festival': 'Festiwal',
  // The Desert Oasis, not the desert alone (owner's ruling of 2026-12-06
  // on the name review; a place in no pack yet).
  'desert': 'Oaza na pustyni',
  'jungle': 'Dżungla',
  'cairo': 'Kair',
  'india': 'Indie',
  'london': 'Londyn',
  'wintertown': 'Zimowe miasteczko',
  'wintercity': 'Zimowe miasto',
  // The slope, not the skis ("Narty" until problem 108, 2026-12-05).
  'ski': 'Stok narciarski',
  'frozenlake': 'Zamarznięte jezioro',
  // 2026-12-02, the places of the three modes (draft, TODO 142).
  'snowtrain': 'Śnieżny pociąg',
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Pociąg parowy',
  'ship_vintage': 'Transatlantyk',
  'hotel_vintage': 'Wielki Hotel',
  'winterpark': 'Zimowy park',
  'school_xmas': 'Szkoła w święta',
  'grandma': 'Dom babci',
  'home_cat': 'Dom',
  'farm_cat': 'Farma',
  'catcafe': 'Kocia kawiarnia',
  'rooftops': 'Dachy',
};

/// The grids of a case with two. A name stands above its grid and, in a
/// sentence, after "na planszy", so it is only ever in the nominative:
/// "Był na planszy **Piętro**."
const Map<String, String> plGrids = <String, String>{
  'Downstairs': 'Parter',
  'Upstairs': 'Piętro',
  'North Beach': 'Plaża północna',
  'South Beach': 'Plaża południowa',
  'East Woods': 'Las wschodni',
  'West Woods': 'Las zachodni',
  'Old Town': 'Stare Miasto',
  'New Town': 'Nowe Miasto',
  'Farmyard': 'Zagroda',
  'Fields': 'Łąki',
  // The British floors: the ground floor and the one above it.
  'Ground Floor': 'Parter',
  'First Floor': 'Piętro',
  'Front Cars': 'Przednie wagony',
  'Rear Cars': 'Tylne wagony',
  'Upper Deck': 'Górny pokład',
  'Lower Deck': 'Dolny pokład',
  'Lakeside': 'Brzeg jeziora',
  // The side of a hill, not the hill (ChatGPT review + agent, 2026-12-07;
  // "Wzgórze" until then).
  'Hillside': 'Zbocze',
  'North Park': 'Park północny',
  'South Park': 'Park południowy',
  'Toy Floor': 'Hala zabawek',
  'Packing Floor': 'Hala pakowania',
  'Stalls': 'Boksy',
  'Paddock': 'Wybieg',
  'Upper Village': 'Górna wioska',
  'Lower Village': 'Dolna wioska',
  'Arena Floor': 'Płyta areny',
  'Upper Level': 'Górny poziom',
  'Lower Floors': 'Dolne piętra',
  'Upper Floors': 'Górne piętra',
  'Left Bank': 'Lewy brzeg',
  'Right Bank': 'Prawy brzeg',
  'Old Market': 'Stary targ',
  'New Market': 'Nowy targ',
  'Main Field': 'Główna łąka',
  'Far Field': 'Dalsza łąka',
  'East Oasis': 'Oaza wschodnia',
  'West Oasis': 'Oaza zachodnia',
  'North Bank': 'Północny brzeg',
  'South Bank': 'Południowy brzeg',
  'Old Bazaar': 'Stary bazar',
  'New Bazaar': 'Nowy bazar',
  'North Side': 'Strona północna',
  'South Side': 'Strona południowa',
  // The English "Old Town" in every language (owner, 2026-12-08: "make sure
  // all languages translate the same"); "Górne miasto" until then.
  'Uptown': 'Stare Miasto',
  'Downtown': 'Dolne miasto',
  'Upper Slope': 'Górny stok',
  'Lower Slope': 'Dolny stok',
  'North Shore': 'Północny brzeg',
  'South Shore': 'Południowy brzeg',
  // the lessons
  'Cabin': 'Chata',
  'Yard': 'Podwórko',
  // 2026-12-02 (draft, TODO 142).
  'Street': 'Ulica',
  'Roofs': 'Dachy',
};
