/// Polish: the objects of the grid, door and window, the looks, and what
/// a case is about. The key is the English name the game stores.
///
/// An object: gender, nominative (on a tile and on its card), genitive
/// (after "obok" and after "nie": "obok stołu", "nie widział stołu"),
/// accusative ("widział stół", "miał stół w swoim rzędzie") and, for an
/// object somebody can be on, the preposition and the locative ("na
/// krześle", "w łódce"). Polish says "w" of what one sits inside (a car,
/// a boat, a tent, a hammock) and "na" of the rest; both are the game's
/// one "on".
library;

import 'pl_grammar.dart';

// The furniture tops a cat sits on (GEN-073, 2026-12-05) say where with
// "na" and the locative: "na stole" (agent draft, TODO 142).
const Map<String, Thing> plObjects = <String, Thing>{
  'bed': Thing(G.n, 'łóżko', 'łóżka', 'łóżko', 'na', 'łóżku'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': Thing(
    G.m,
    'okrągły dywan',
    'okrągłego dywanu',
    'okrągły dywan',
    'na',
    'okrągłym dywanie',
  ),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': Thing(
    G.m,
    'mały stół',
    'małego stołu',
    'mały stół',
    'na',
    'małym stole',
  ),
  'shelf': Thing(G.m, 'regał', 'regału', 'regał', 'na', 'regale'),
  // "Roślina doniczkowa", a potted plant, in every language (problem 49,
  // owner 2026-12-03: a fir tree is a plant too); until then "roślina".
  'plant': Thing(
    G.f,
    'roślina doniczkowa',
    'rośliny doniczkowej',
    'roślinę doniczkową',
    'na',
    'roślinie doniczkowej',
  ),
  'tree': Thing(G.n, 'drzewo', 'drzewa', 'drzewo', 'na', 'drzewie'),
  'car': Thing(G.n, 'auto', 'auta', 'auto', 'w', 'aucie'),
  'long table': Thing(
    G.m,
    'długi stół',
    'długiego stołu',
    'długi stół',
    'na',
    'długim stole',
  ),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': Thing(
    G.f,
    'lada sprzedażowa',
    'lady sprzedażowej',
    'ladę sprzedażową',
    'na',
    'ladzie sprzedażowej',
  ),
  'kitchen corner counter': Thing(
    G.f,
    'narożna lada',
    'narożnej lady',
    'narożną ladę',
    'na',
    'narożnej ladzie',
  ),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, flower bush / berry bush; GEN-069). Agent draft.
  // "Tall" since 2026-12-07 (owner, problem 112: the bookcase is drawn
  // standing up, "Every language"); "wide" until then. Agent draft.
  'bookcase': Thing(
    G.f,
    'wysoka biblioteczka',
    'wysokiej biblioteczki',
    'wysoką biblioteczkę',
    'na',
    'wysokiej biblioteczce',
  ),
  // Its own "on" form, not "na tym obiekcie" on its card (ChatGPT + Gemini
  // review, 2026-12-06).
  'hedge': Thing(G.m, 'żywopłot', 'żywopłotu', 'żywopłot', 'na', 'żywopłocie'),
  'corner sofa': Thing(
    G.m,
    'narożnik',
    'narożnika',
    'narożnik',
    'na',
    'narożniku',
  ),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': Thing(
    G.f,
    'kanapa dwuosobowa',
    'kanapy dwuosobowej',
    'kanapę dwuosobową',
    'na',
    'kanapie dwuosobowej',
  ),
  'long sofa': Thing(
    G.f,
    'długa kanapa',
    'długiej kanapy',
    'długą kanapę',
    'na',
    'długiej kanapie',
  ),
  'long bench': Thing(
    G.f,
    'długa ławka',
    'długiej ławki',
    'długą ławkę',
    'na',
    'długiej ławce',
  ),
  'fence': Thing(G.m, 'płot', 'płotu', 'płot', 'na', 'płocie'),
  'wardrobe': Thing(G.f, 'szafa', 'szafy', 'szafę', 'na', 'szafie'),
  'long rug': Thing(
    G.m,
    'długi dywan',
    'długiego dywanu',
    'długi dywan',
    'na',
    'długim dywanie',
  ),
  // ChatGPT + Gemini (second opinion), 2026-12-06: a picnic blanket, not
  // any blanket (until then "koc").
  'picnic blanket': Thing(
    G.m,
    'koc piknikowy',
    'koca piknikowego',
    'koc piknikowy',
    'na',
    'kocu piknikowym',
  ),
  'log pile': Thing(
    G.m,
    'stos drewna',
    'stosu drewna',
    'stos drewna',
    'na',
    'stosie drewna',
  ),
  'ladder': Thing(G.f, 'drabina', 'drabiny', 'drabinę', 'na', 'drabinie'),
  'clothes rack': Thing(
    G.m,
    'wieszak',
    'wieszaka',
    'wieszak',
    'na',
    'wieszaku',
  ),
  'piano': Thing(G.n, 'pianino', 'pianina', 'pianino', 'na', 'pianinie'),
  // "w wannie" (owner, 2026-12-07, problem 118: one is in the bath).
  'bathtub': Thing(G.f, 'wanna', 'wanny', 'wannę', 'w', 'wannie'),
  'corner desk': Thing(
    G.n,
    'narożne biurko',
    'narożnego biurka',
    'narożne biurko',
    'na',
    'narożnym biurku',
  ),
  'corner bench': Thing(
    G.f,
    'narożna ławka',
    'narożnej ławki',
    'narożną ławkę',
    'na',
    'narożnej ławce',
  ),
  'flower bed': Thing(G.m, 'klomb', 'klombu', 'klomb', 'na', 'klombie'),
  'flower bush': Thing(
    G.m,
    'krzew z kwiatami',
    'krzewu z kwiatami',
    'krzew z kwiatami',
    'na',
    'krzewie z kwiatami',
  ),
  'apple tree': Thing(G.f, 'jabłoń', 'jabłoni', 'jabłoń', 'na', 'jabłoni'),
  'crate': Thing(G.f, 'skrzynia', 'skrzyni', 'skrzynię', 'na', 'skrzyni'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("kosz" in "kosz na piłki").
  'bin': Thing(G.m, 'śmietnik', 'śmietnika', 'śmietnik', 'na', 'śmietniku'),
  'paint pot': Thing(
    G.f,
    'puszka farby',
    'puszki farby',
    'puszkę farby',
    'na',
    'puszce farby',
  ),
  'towel': Thing(G.m, 'ręcznik', 'ręcznika', 'ręcznik', 'na', 'ręczniku'),
  'boat': Thing(G.f, 'łódka', 'łódki', 'łódkę', 'w', 'łódce'),
  // The flat lounger; the striped folding deckchair is the "leżak" (owner's
  // ruling of 2026-12-06 on the name review: the two names were the other
  // way round until then).
  'sunbed': Thing(
    G.f,
    'leżanka plażowa',
    'leżanki plażowej',
    'leżankę plażową',
    'na',
    'leżance plażowej',
  ),
  'umbrella': Thing(G.m, 'parasol', 'parasola', 'parasol', 'na', 'parasolu'),
  'palm': Thing(G.f, 'palma', 'palmy', 'palmę', 'na', 'palmie'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': Thing(
    G.m,
    'mały kamień',
    'małego kamienia',
    'mały kamień',
    'na',
    'małym kamieniu',
  ),
  'canoe': Thing(G.m, 'kajak', 'kajaka', 'kajak', 'w', 'kajaku'),
  'raft': Thing(G.f, 'tratwa', 'tratwy', 'tratwę', 'na', 'tratwie'),
  // "siatka" alone is also a shopping bag or a fence (ChatGPT + Gemini
  // (second opinion), 2026-12-06; until then "siatka").
  'volleyball net': Thing(
    G.f,
    'siatka do siatkówki',
    'siatki do siatkówki',
    'siatkę do siatkówki',
    'na',
    'siatce do siatkówki',
  ),
  'surfboard': Thing(
    G.f,
    'deska surfingowa',
    'deski surfingowej',
    'deskę surfingową',
    'na',
    'desce surfingowej',
  ),
  // ChatGPT + Gemini (second opinion), 2026-12-06: an air mattress and a
  // beach ball, not any mattress or ball (until then "materac", "piłka").
  'air mattress': Thing(
    G.m,
    'dmuchany materac',
    'dmuchanego materaca',
    'dmuchany materac',
    'na',
    'dmuchanym materacu',
  ),
  'beach ball': Thing(
    G.f,
    'piłka plażowa',
    'piłki plażowej',
    'piłkę plażową',
    'na',
    'piłce plażowej',
  ),
  'swim ring': Thing(
    G.n,
    'dmuchane koło',
    'dmuchanego koła',
    'dmuchane koło',
    'na',
    'dmuchanym kole',
  ),
  'big rock': Thing(G.m, 'głaz', 'głazu', 'głaz', 'na', 'głazie'),
  'dune': Thing(G.f, 'wydma', 'wydmy', 'wydmę', 'na', 'wydmie'),
  'bush': Thing(
    G.m,
    'krzak z jagodami',
    'krzaka z jagodami',
    'krzak z jagodami',
    'na',
    'krzaku z jagodami',
  ),
  'log': Thing(G.f, 'kłoda', 'kłody', 'kłodę', 'na', 'kłodzie'),
  'footbridge': Thing(G.f, 'kładka', 'kładki', 'kładkę', 'na', 'kładce'),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': Thing(G.m, 'mostek', 'mostku', 'mostek', 'na', 'mostku'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts.
  'park bench': Thing(
    G.f,
    'ławka parkowa',
    'ławki parkowej',
    'ławkę parkową',
    'na',
    'ławce parkowej',
  ),
  'waterfall': Thing(
    G.m,
    'wodospad',
    'wodospadu',
    'wodospad',
    'na',
    'wodospadzie',
  ),
  'bamboo': Thing(G.m, 'bambus', 'bambusa', 'bambus', 'na', 'bambusie'),
  'long desk': Thing(
    G.n,
    'długie biurko',
    'długiego biurka',
    'długie biurko',
    'na',
    'długim biurku',
  ),
  'fallen pillar': Thing(
    G.f,
    'przewrócona kolumna',
    'przewróconej kolumny',
    'przewróconą kolumnę',
    'na',
    'przewróconej kolumnie',
  ),
  'fallen tree': Thing(
    G.n,
    'powalone drzewo',
    'powalonego drzewa',
    'powalone drzewo',
    'na',
    'powalonym drzewie',
  ),
  // One clump of reeds is one object: a singular in Polish.
  // Its own "on" form, one stands "w trzcinie" (ChatGPT + Gemini review,
  // 2026-12-06; the preposition: Gemini).
  'reeds': Thing(G.f, 'trzcina', 'trzciny', 'trzcinę', 'w', 'trzcinie'),
  'pine tree': Thing(G.f, 'sosna', 'sosny', 'sosnę', 'na', 'sośnie'),
  'duck': Thing(G.f, 'kaczka', 'kaczki', 'kaczkę', 'na', 'kaczce'),
  'campfire': Thing(G.n, 'ognisko', 'ogniska', 'ognisko', 'na', 'ognisku'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': Thing(
    G.f,
    'ławka ogrodowa',
    'ławki ogrodowej',
    'ławkę ogrodową',
    'na',
    'ławce ogrodowej',
  ),
  // A lamp post, as English "street lamp" (2026-12-06); "latarnia" is the
  // lantern's name, so "lampa uliczna", as "zegar uliczny".
  'street lamp': Thing(
    G.f,
    'lampa uliczna',
    'lampy ulicznej',
    'lampę uliczną',
    'na',
    'lampie ulicznej',
  ),
  'display case': Thing(G.f, 'gablota', 'gabloty', 'gablotę', 'na', 'gablocie'),
  'service desk': Thing(G.n, 'okienko', 'okienka', 'okienko', 'na', 'okienku'),
  'bookshelf': Thing(
    G.f,
    'mała półka na książki',
    'małej półki na książki',
    'małą półkę na książki',
    'na',
    'małej półce na książki',
  ),
  'kitchen worktop': Thing(
    G.m,
    'blat kuchenny',
    'blatu kuchennego',
    'blat kuchenny',
    'na',
    'blacie kuchennym',
  ),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': Thing(
    G.f,
    'paleta z ładunkiem',
    'palety z ładunkiem',
    'paletę z ładunkiem',
    'na',
    'palecie z ładunkiem',
  ),
  'cargo net': Thing(
    G.f,
    'siatka ładunkowa',
    'siatki ładunkowej',
    'siatkę ładunkową',
    'na',
    'siatce ładunkowej',
  ),
  'haystack': Thing(
    G.m,
    'stóg siana',
    'stogu siana',
    'stóg siana',
    'na',
    'stogu siana',
  ),
  'work table': Thing(
    G.m,
    'stół roboczy',
    'stołu roboczego',
    'stół roboczy',
    'na',
    'stole roboczym',
  ),
  'rock pool': Thing(
    G.n,
    'skalne jeziorko',
    'skalnego jeziorka',
    'skalne jeziorko',
    'na',
    'skalnym jeziorku',
  ),
  'beach grass': Thing(
    G.f,
    'trawa wydmowa',
    'trawy wydmowej',
    'trawę wydmową',
    'na',
    'trawie wydmowej',
  ),
  'lane rope': Thing(
    G.f,
    'lina torowa',
    'liny torowej',
    'linę torową',
    'na',
    'linie torowej',
  ),
  'ball basket': Thing(
    G.m,
    'kosz na piłki',
    'kosza na piłki',
    'kosz na piłki',
    'na',
    'koszu na piłki',
  ),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': Thing(
    G.m,
    'stół narzędziowy',
    'stołu narzędziowego',
    'stół narzędziowy',
    'na',
    'stole narzędziowym',
  ),
  'drying rack': Thing(
    G.m,
    'regał na zabawki',
    'regału na zabawki',
    'regał na zabawki',
    'na',
    'regale na zabawki',
  ),
  'snow bank': Thing(
    G.m,
    'wał śnieżny',
    'wału śnieżnego',
    'wał śnieżny',
    'na',
    'wale śnieżnym',
  ),
  'food bowl': Thing(G.f, 'miska', 'miski', 'miskę', 'na', 'misce'),
  'cat bed': Thing(
    G.n,
    'legowisko',
    'legowiska',
    'legowisko',
    'w',
    'legowisku',
  ),
  'scratching post': Thing(G.m, 'drapak', 'drapaka', 'drapak', 'na', 'drapaku'),
  'cardboard box': Thing(G.m, 'karton', 'kartonu', 'karton', 'w', 'kartonie'),
  'cat tunnel': Thing(
    G.m,
    'tunel dla kota',
    'tunelu dla kota',
    'tunel dla kota',
    'w',
    'tunelu dla kota',
  ),
  'chimney': Thing(G.m, 'komin', 'komina', 'komin', 'na', 'kominie'),
  // Problem 80 (2026-12-04): not "okno dachowe" beside the Dachy.
  'skylight': Thing(
    G.m,
    'świetlik',
    'świetlika',
    'świetlik',
    'na',
    'świetliku',
  ),
  // Drawn in every way they lie on 2026-12-03 (docs/Art.md 12.27), in
  // the packs since: agent drafts (TODO 142).
  'ice sculpture': Thing(
    G.f,
    'rzeźba lodowa',
    'rzeźby lodowej',
    'rzeźbę lodową',
    'na',
    'rzeźbie lodowej',
  ),
  'coal heap': Thing(
    G.f,
    'pryzma węgla',
    'pryzmy węgla',
    'pryzmę węgla',
    'na',
    'pryzmie węgla',
  ),
  'stalagmites': Thing(
    G.f,
    'grupa stalagmitów',
    'grupy stalagmitów',
    'grupę stalagmitów',
    'na',
    'grupie stalagmitów',
  ),
  'cat tree': Thing(
    G.n,
    'drzewko dla kota',
    'drzewka dla kota',
    'drzewko dla kota',
    'na',
    'drzewku dla kota',
  ),
  'window seat': Thing(
    G.f,
    'ławeczka przy oknie',
    'ławeczki przy oknie',
    'ławeczkę przy oknie',
    'na',
    'ławeczce przy oknie',
  ),
  'washing line': Thing(
    G.m,
    'sznur na pranie',
    'sznura na pranie',
    'sznur na pranie',
    'na',
    'sznurze na pranie',
  ),
  // The kinds DATA put in the packs on the evening of 2026-12-03 (the
  // train's own objects, problems 52 and 60; a reception desk, a feed
  // bin, a toboggan): agent drafts (TODO 142). The toboggan was "tobogan"
  // until 2026-12-06 (now "drewniane sanki", below).
  'bunk berth': Thing(
    G.n,
    'łóżko piętrowe',
    'łóżka piętrowego',
    'łóżko piętrowe',
    'na',
    'łóżku piętrowym',
  ),
  'seat pair table': Thing(
    G.n,
    'siedzenie ze stolikiem',
    'siedzenia ze stolikiem',
    'siedzenie ze stolikiem',
    'na',
    'siedzeniu ze stolikiem',
  ),
  'luggage rack': Thing(
    G.f,
    'półka na bagaż',
    'półki na bagaż',
    'półkę na bagaż',
    'na',
    'półce na bagaż',
  ),
  'dining table': Thing(
    G.m,
    'stół jadalny',
    'stołu jadalnego',
    'stół jadalny',
    'na',
    'stole jadalnym',
  ),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142). One can be on the mail sacks.
  'trunk stack': Thing(
    G.m,
    'stos kufrów',
    'stosu kufrów',
    'stos kufrów',
    'na',
    'stosie kufrów',
  ),
  'mail sacks': Thing(
    G.pn,
    'worki pocztowe',
    'worków pocztowych',
    'worki pocztowe',
    'na',
    'workach pocztowych',
  ),
  'bar counter': Thing(
    G.f,
    'lada barowa',
    'lady barowej',
    'ladę barową',
    'na',
    'ladzie barowej',
  ),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'shop counter': Thing(G.f, 'kasa', 'kasy', 'kasę', 'na', 'kasie'),
  'praline counter': Thing(
    G.f,
    'lada z pralinkami',
    'lady z pralinkami',
    'ladę z pralinkami',
    'na',
    'ladzie z pralinkami',
  ),
  // A counter with the espresso machine on it, two squares long, not
  // the machine alone ("ekspres do kawy" until problem 108, 2026-12-05).
  'coffee bar': Thing(
    G.f,
    'lada z ekspresem',
    'lady z ekspresem',
    'ladę z ekspresem',
    'na',
    'ladzie z ekspresem',
  ),
  'toy counter': Thing(
    G.f,
    'lada z pluszakami',
    'lady z pluszakami',
    'ladę z pluszakami',
    'na',
    'ladzie z pluszakami',
  ),
  'pastry case': Thing(
    G.f,
    'witryna z ciastami',
    'witryny z ciastami',
    'witrynę z ciastami',
    'na',
    'witrynie z ciastami',
  ),
  'canteen counter': Thing(
    G.f,
    'lada z jedzeniem',
    'lady z jedzeniem',
    'ladę z jedzeniem',
    'na',
    'ladzie z jedzeniem',
  ),
  'bank teller counter': Thing(
    G.n,
    'stanowisko kasjera',
    'stanowiska kasjera',
    'stanowisko kasjera',
    'na',
    'stanowisku kasjera',
  ),
  // A bathroom cabinet with a basin; "toaletka" is a dressing table
  // (ChatGPT review + agent, 2026-12-07).
  'vanity unit': Thing(
    G.f,
    'szafka z umywalką',
    'szafki z umywalką',
    'szafkę z umywalką',
    'na',
    'szafce z umywalką',
  ),
  'larder shelves': Thing(
    G.f,
    'półka ze słoikami',
    'półki ze słoikami',
    'półkę ze słoikami',
    'na',
    'półce ze słoikami',
  ),
  'wrapping table': Thing(
    G.m,
    'blat do pakowania',
    'blatu do pakowania',
    'blat do pakowania',
    'na',
    'blacie do pakowania',
  ),
  'corner cafe counter': Thing(
    G.m,
    'narożny bar',
    'narożnego baru',
    'narożny bar',
    'na',
    'narożnym barze',
  ),
  'chocolate fountain': Thing(
    G.f,
    'fontanna czekoladowa',
    'fontanny czekoladowej',
    'fontannę czekoladową',
    'na',
    'fontannie czekoladowej',
  ),
  // Short enough for its card's title (ChatGPT + Gemini review, 2026-12-06;
  // "półka ze słojami cukierków" until then).
  'sweet jar shelf': Thing(
    G.f,
    'półka z cukierkami',
    'półki z cukierkami',
    'półkę z cukierkami',
    'na',
    'półce z cukierkami',
  ),
  // The sacks, as the English, not a pile of them (ChatGPT + Gemini (second
  // opinion), 2026-12-06; until then "stos worków z kawą").
  'coffee sacks': Thing(
    G.pn,
    'worki z kawą',
    'worków z kawą',
    'worki z kawą',
    'na',
    'workach z kawą',
  ),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "patera z ciastem" until then).
  'cake stand': Thing(G.m, 'tort', 'tortu', 'tort', 'na', 'torcie'),
  'toy shelf': Thing(
    G.f,
    'półka z pluszakami',
    'półki z pluszakami',
    'półkę z pluszakami',
    'na',
    'półce z pluszakami',
  ),
  'bread oven': Thing(
    G.m,
    'piec chlebowy',
    'pieca chlebowego',
    'piec chlebowy',
    'na',
    'piecu chlebowym',
  ),
  'bread rack': Thing(
    G.m,
    'regał na chleb',
    'regału na chleb',
    'regał na chleb',
    'na',
    'regale na chleb',
  ),
  'flower stall': Thing(
    G.m,
    'stragan z bukietami',
    'straganu z bukietami',
    'stragan z bukietami',
    'na',
    'straganie z bukietami',
  ),
  'spice sacks': Thing(
    G.m,
    'stos worków z przyprawami',
    'stosu worków z przyprawami',
    'stos worków z przyprawami',
    'na',
    'stosie worków z przyprawami',
  ),
  'safe': Thing(G.m, 'sejf', 'sejfu', 'sejf', 'na', 'sejfie'),
  'ship wheel': Thing(
    G.n,
    'koło sterowe',
    'koła sterowego',
    'koło sterowe',
    'na',
    'kole sterowym',
  ),
  // The striped folding deckchair is what Polish calls a "leżak" (owner's
  // ruling of 2026-12-06 on the name review; "fotel plażowy" until then).
  'deckchair': Thing(G.m, 'leżak', 'leżaka', 'leżak', 'na', 'leżaku'),
  'camp chair': Thing(
    G.m,
    'fotel turystyczny',
    'fotela turystycznego',
    'fotel turystyczny',
    'na',
    'fotelu turystycznym',
  ),
  'saddle rack': Thing(
    G.m,
    'stojak na siodła',
    'stojaka na siodła',
    'stojak na siodła',
    'na',
    'stojaku na siodła',
  ),
  'washstand': Thing(
    G.m,
    'stolik z miednicą',
    'stolika z miednicą',
    'stolik z miednicą',
    'na',
    'stoliku z miednicą',
  ),
  'serving trolley': Thing(
    G.m,
    'wózek kelnerski',
    'wózka kelnerskiego',
    'wózek kelnerski',
    'na',
    'wózku kelnerskim',
  ),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142).
  // One can be on the driver's seat.
  'control desk': Thing(
    G.m,
    'pulpit sterowniczy',
    'pulpitu sterowniczego',
    'pulpit sterowniczy',
    'na',
    'pulpicie sterowniczym',
  ),
  'driver seat': Thing(
    G.m,
    'fotel maszynisty',
    'fotela maszynisty',
    'fotel maszynisty',
    'na',
    'fotelu maszynisty',
  ),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  'train nose': Thing(
    G.n,
    'czoło pociągu',
    'czoła pociągu',
    'czoło pociągu',
    'na',
    'czole pociągu',
  ),
  'control console': Thing(
    G.f,
    'konsola sterownicza',
    'konsoli sterowniczej',
    'konsolę sterowniczą',
    'na',
    'konsoli sterowniczej',
  ),
  'reception desk': Thing(
    G.f,
    'lada recepcyjna',
    'lady recepcyjnej',
    'ladę recepcyjną',
    'na',
    'ladzie recepcyjnej',
  ),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name
  // alike ("skrzynia" in "skrzynia z paszą") and both proposed this one.
  'feed bin': Thing(
    G.m,
    'pojemnik na paszę',
    'pojemnika na paszę',
    'pojemnik na paszę',
    'na',
    'pojemniku na paszę',
  ),
  // A wooden toboggan: a Polish child reads "tobogan" as a slide, and the
  // Winter Park has the slide too (owner's ruling of 2026-12-06 on the
  // name review). "drewniane sanki" holds the sledge's "sanki": the pair
  // waits with the other alike pairs of GEN-069, as the review says.
  'toboggan': Thing(
    G.pn,
    'drewniane sanki',
    'drewnianych sanek',
    'drewniane sanki',
    'na',
    'drewnianych sankach',
  ),
  'bus': Thing(G.m, 'autobus', 'autobusu', 'autobus', 'w', 'autobusie'),
  'hay bale': Thing(
    G.f,
    'bela siana',
    'beli siana',
    'belę siana',
    'na',
    'beli siana',
  ),
  'tractor': Thing(G.m, 'traktor', 'traktora', 'traktor', 'na', 'traktorze'),
  'cow': Thing(G.f, 'krowa', 'krowy', 'krowę', 'na', 'krowie'),
  'pig': Thing(G.f, 'świnka', 'świnki', 'świnkę', 'na', 'śwince'),
  'trough': Thing(G.n, 'koryto', 'koryta', 'koryto', 'na', 'korycie'),
  'wagon': Thing(G.m, 'wóz', 'wozu', 'wóz', 'na', 'wozie'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': Thing(
    G.n,
    'biurko szkolne',
    'biurka szkolnego',
    'biurko szkolne',
    'na',
    'biurku szkolnym',
  ),
  // A thick gym mat, English "gym mat" since 2026-12-06 (owner); "mata"
  // alone is any mat.
  'mat': Thing(
    G.m,
    'materac gimnastyczny',
    'materaca gimnastycznego',
    'materac gimnastyczny',
    'na',
    'materacu gimnastycznym',
  ),
  'blackboard': Thing(G.f, 'tablica', 'tablicy', 'tablicę', 'na', 'tablicy'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': Thing(
    G.n,
    'siedzenie kolejowe',
    'siedzenia kolejowego',
    'siedzenie kolejowe',
    'na',
    'siedzeniu kolejowym',
  ),
  'trunk': Thing(G.m, 'kufer', 'kufra', 'kufer', 'na', 'kufrze'),
  'suitcase': Thing(G.f, 'walizka', 'walizki', 'walizkę', 'na', 'walizce'),
  'stove': Thing(G.m, 'piecyk', 'piecyka', 'piecyk', 'na', 'piecyku'),
  'barrel': Thing(G.f, 'beczka', 'beczki', 'beczkę', 'na', 'beczce'),
  'lifeboat': Thing(G.f, 'szalupa', 'szalupy', 'szalupę', 'w', 'szalupie'),
  // The Ship's deck things (2026-12-04): agent draft (TODO 142).
  'deck hatch': Thing(G.m, 'luk', 'luku', 'luk', 'na', 'luku'),
  'anchor winch': Thing(G.f, 'kotwica', 'kotwicy', 'kotwicę', 'na', 'kotwicy'),
  'tent': Thing(G.m, 'namiot', 'namiotu', 'namiot', 'w', 'namiocie'),
  'pool table': Thing(
    G.m,
    'stół bilardowy',
    'stołu bilardowego',
    'stół bilardowy',
    'na',
    'stole bilardowym',
  ),
  'diving board': Thing(
    G.f,
    'trampolina',
    'trampoliny',
    'trampolinę',
    'na',
    'trampolinie',
  ),
  'fountain': Thing(G.f, 'fontanna', 'fontanny', 'fontannę', 'na', 'fontannie'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("huśtawka" in "huśtawka wagowa").
  'swing': Thing(
    G.f,
    'huśtawka wisząca',
    'huśtawki wiszącej',
    'huśtawkę wiszącą',
    'na',
    'huśtawce wiszącej',
  ),
  'slide': Thing(
    G.f,
    'zjeżdżalnia',
    'zjeżdżalni',
    'zjeżdżalnię',
    'na',
    'zjeżdżalni',
  ),
  'seesaw': Thing(
    G.f,
    'huśtawka wagowa',
    'huśtawki wagowej',
    'huśtawkę wagową',
    'na',
    'huśtawce wagowej',
  ),
  'statue': Thing(G.m, 'posąg', 'posągu', 'posąg', 'na', 'posągu'),
  'vase': Thing(G.m, 'wazon', 'wazonu', 'wazon', 'na', 'wazonie'),
  'skeleton': Thing(
    G.m,
    'szkielet',
    'szkieletu',
    'szkielet',
    'na',
    'szkielecie',
  ),
  'armchair': Thing(G.m, 'fotel', 'fotela', 'fotel', 'na', 'fotelu'),
  'fireplace': Thing(G.m, 'kominek', 'kominka', 'kominek', 'na', 'kominku'),
  // The decorated tree of the Christmas places.
  'fir tree': Thing(G.f, 'choinka', 'choinki', 'choinkę', 'na', 'choince'),
  'snow pile': Thing(G.f, 'zaspa', 'zaspy', 'zaspę', 'na', 'zaspie'),
  'lantern': Thing(G.f, 'latarnia', 'latarni', 'latarnię', 'na', 'latarni'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). The street lamp is the "lampa uliczna"; the
  // small lamp on a side table is a "lampka nocna" (English "reading
  // lamp"), so no name holds another's (GEN-069).
  'floor lamp': Thing(
    G.f,
    'lampa stojąca',
    'lampy stojącej',
    'lampę stojącą',
    'na',
    'lampie stojącej',
  ),
  'reading lamp': Thing(
    G.f,
    'lampka nocna',
    'lampki nocnej',
    'lampkę nocną',
    'na',
    'lampce nocnej',
  ),
  'candle': Thing(G.f, 'świeca', 'świecy', 'świecę', 'na', 'świecy'),
  // "sanie" and "sanki" are only ever plural.
  'sleigh': Thing(G.pn, 'sanie', 'sań', 'sanie', 'w', 'saniach'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("sanki" in "drewniane sanki").
  'sledge': Thing(
    G.pn,
    'sanki z płozami',
    'sanek z płozami',
    'sanki z płozami',
    'na',
    'sankach z płozami',
  ),
  'workbench': Thing(
    G.m,
    'stół warsztatowy',
    'stołu warsztatowego',
    'stół warsztatowy',
    'na',
    'stole warsztatowym',
  ),
  'stool': Thing(G.m, 'stołek', 'stołka', 'stołek', 'na', 'stołku'),
  'sack': Thing(G.m, 'worek', 'worka', 'worek', 'na', 'worku'),
  'postbox': Thing(
    G.f,
    'skrzynka pocztowa',
    'skrzynki pocztowej',
    'skrzynkę pocztową',
    'na',
    'skrzynce pocztowej',
  ),
  'ice hole': Thing(
    G.m,
    'przerębel',
    'przerębla',
    'przerębel',
    'na',
    'przeręblu',
  ),
  'stall': Thing(G.m, 'stragan', 'straganu', 'stragan', 'na', 'straganie'),
  'screen': Thing(G.m, 'ekran', 'ekranu', 'ekran', 'na', 'ekranie'),
  'server': Thing(G.m, 'serwer', 'serwera', 'serwer', 'na', 'serwerze'),
  'beanbag': Thing(G.f, 'pufa', 'pufy', 'pufę', 'na', 'pufie'),
  'printer': Thing(G.f, 'drukarka', 'drukarki', 'drukarkę', 'na', 'drukarce'),
  'bunk': Thing(G.f, 'prycza', 'pryczy', 'pryczę', 'na', 'pryczy'),
  'locker': Thing(G.f, 'szafka', 'szafki', 'szafkę', 'na', 'szafce'),
  'trophy': Thing(G.m, 'puchar', 'pucharu', 'puchar', 'na', 'pucharze'),
  'speaker': Thing(G.m, 'głośnik', 'głośnika', 'głośnik', 'na', 'głośniku'),
  'bicycle': Thing(G.m, 'rower', 'roweru', 'rower', 'na', 'rowerze'),
  'washer': Thing(G.f, 'pralka', 'pralki', 'pralkę', 'na', 'pralce'),
  'kiosk': Thing(G.m, 'kiosk', 'kiosku', 'kiosk', 'na', 'kiosku'),
  'cart': Thing(G.m, 'wózek', 'wózka', 'wózek', 'na', 'wózku'),
  'drum kit': Thing(G.f, 'perkusja', 'perkusji', 'perkusję', 'na', 'perkusji'),
  'hammock': Thing(G.m, 'hamak', 'hamaka', 'hamak', 'w', 'hamaku'),
  'cactus': Thing(G.m, 'kaktus', 'kaktusa', 'kaktus', 'na', 'kaktusie'),
  'well': Thing(G.f, 'studnia', 'studni', 'studnię', 'na', 'studni'),
  // An animal: the accusative is the genitive ("widział wielbłąda").
  'camel': Thing(
    G.m,
    'wielbłąd',
    'wielbłąda',
    'wielbłąda',
    'na',
    'wielbłądzie',
  ),
  // Not "kolumna": that word is the grid's column.
  'pillar': Thing(G.m, 'filar', 'filaru', 'filar', 'na', 'filarze'),
  'rickshaw': Thing(G.f, 'riksza', 'rikszy', 'rikszę', 'w', 'rikszy'),
  'mannequin': Thing(G.m, 'manekin', 'manekina', 'manekin', 'na', 'manekinie'),
  'phone box': Thing(
    G.f,
    'budka telefoniczna',
    'budki telefonicznej',
    'budkę telefoniczną',
    'na',
    'budce telefonicznej',
  ),
  // 2026-12-02, the new places' objects (draft, TODO 142). Only the steps
  // can be stood on.
  'barrier': Thing(G.f, 'barierka', 'barierki', 'barierkę', 'na', 'barierce'),
  // Not "kosz": that is the bin.
  'basket': Thing(G.m, 'koszyk', 'koszyka', 'koszyk', 'w', 'koszyku'),
  // The clock on a post, English "street clock" (owner's ruling of
  // 2026-12-06 on the name review; "zegar" until then).
  'clock': Thing(
    G.m,
    'zegar uliczny',
    'zegara ulicznego',
    'zegar uliczny',
    'na',
    'zegarze ulicznym',
  ),
  'planter': Thing(G.f, 'donica', 'donicy', 'donicę', 'na', 'donicy'),
  // Not "wyciąg": that is the area "Ski Lift".
  // Drawn as a chair lift (owner, 2026-12-04).
  'ski lift': Thing(
    G.m,
    'wyciąg krzesełkowy',
    'wyciągu krzesełkowego',
    'wyciąg krzesełkowy',
    'na',
    'wyciągu krzesełkowym',
  ),
  // The lift of concept C (GEN-103, 2026-12-13; agent draft, TODO 142).
  'pylon': Thing(
    G.m,
    'słup wyciągu',
    'słupa wyciągu',
    'słup wyciągu',
    'na',
    'słupie wyciągu',
  ),
  'ski chair': Thing(
    G.n,
    'krzesełko wyciągu',
    'krzesełka wyciągu',
    'krzesełko wyciągu',
    'na',
    'krzesełku wyciągu',
  ),
  'ski rack': Thing(
    G.m,
    'stojak na narty',
    'stojaka na narty',
    'stojak na narty',
    'na',
    'stojaku na narty',
  ),
  'steps': Thing(G.pn, 'schodki', 'schodków', 'schodki', 'na', 'schodkach'),
};

/// The counters where staff stand, after "za" (the instrumental): "za
/// **ladą sprzedażową**" (GEN-099; owner, 2026-12-11, "behind the
/// counter"; agent draft, TODO 142).
const Map<String, String> plBehind = <String, String>{
  'shop counter': 'kasą',
  'till counter': 'ladą sprzedażową',
  'service desk': 'okienkiem',
  'bar counter': 'ladą barową',
  'bank teller counter': 'stanowiskiem kasjera',
  'reception desk': 'ladą recepcyjną',
  'coffee bar': 'ladą z ekspresem',
  'corner cafe counter': 'narożnym barem',
  'praline counter': 'ladą z pralinkami',
  'toy counter': 'ladą z pluszakami',
};

/// Door and window: the name, and the form after "przed". "drzwi" is
/// only ever plural.
const Map<String, (String nom, String ins)> plOpenings =
    <String, (String, String)>{
      'door': ('drzwi', 'drzwiami'),
      'window': ('okno', 'oknem'),
    };

/// What somebody can wear.
const Map<String, Look> plLooks = <String, Look>{
  'hat': Look('kapelusz', 'kapeluszu', 'kapelusza', 'kapeluszach', 'kapeluszy'),
  'glasses': Look('okulary', 'okularach', 'okularów', 'okularach', 'okularów'),
  'scarf': Look('szalik', 'szaliku', 'szalika', 'szalikach', 'szalików'),
};

/// What an everyday case is about: the ten lost things of the detective
/// and the ten finds of the cats (owner, 2026-12-02; GEN-059). The new
/// nouns of 2026-12-02 are an agent's draft that no native speaker has
/// read (TODO 142).
const Map<String, Noun> plFinds = <String, Noun>{
  'ruby': Noun(
    G.m,
    'rubin',
    'rubinu',
    'rubinowi',
    'rubin',
    'rubinem',
    'rubinie',
  ),
  'crown': Noun(
    G.f,
    'korona',
    'korony',
    'koronie',
    'koronę',
    'koroną',
    'koronie',
  ),
  'pocket_watch': Noun(
    G.m,
    'zegarek kieszonkowy',
    'zegarka kieszonkowego',
    'zegarkowi kieszonkowemu',
    'zegarek kieszonkowy',
    'zegarkiem kieszonkowym',
    'zegarku kieszonkowym',
  ),
  'painting': Noun(
    G.m,
    'obraz',
    'obrazu',
    'obrazowi',
    'obraz',
    'obrazem',
    'obrazie',
  ),
  'gold_coin': Noun(
    G.f,
    'złota moneta',
    'złotej monety',
    'złotej monecie',
    'złotą monetę',
    'złotą monetą',
    'złotej monecie',
  ),
  'diamond_ring': Noun(
    G.m,
    'pierścionek z brylantem',
    'pierścionka z brylantem',
    'pierścionkowi z brylantem',
    'pierścionek z brylantem',
    'pierścionkiem z brylantem',
    'pierścionku z brylantem',
  ),
  // One old key (owner, 2026-12-02).
  'key': Noun(G.m, 'klucz', 'klucza', 'kluczowi', 'klucz', 'kluczem', 'kluczu'),
  'piggy_bank': Noun(
    G.f,
    'skarbonka',
    'skarbonki',
    'skarbonce',
    'skarbonkę',
    'skarbonką',
    'skarbonce',
  ),
  'toy_bird': Noun(
    G.m,
    'zabawkowy ptaszek',
    'zabawkowego ptaszka',
    'zabawkowemu ptaszkowi',
    'zabawkowego ptaszka',
    'zabawkowym ptaszkiem',
    'zabawkowym ptaszku',
  ),
  'collar_bell': Noun(
    G.m,
    'dzwoneczek od obroży',
    'dzwoneczka od obroży',
    'dzwoneczkowi od obroży',
    'dzwoneczek od obroży',
    'dzwoneczkiem od obroży',
    'dzwoneczku od obroży',
  ),
  'feather_toy': Noun(
    G.f,
    'zabawka z piórkami',
    'zabawki z piórkami',
    'zabawce z piórkami',
    'zabawkę z piórkami',
    'zabawką z piórkami',
    'zabawce z piórkami',
  ),
  'treat_bag': Noun(
    G.f,
    'torebka smakołyków',
    'torebki smakołyków',
    'torebce smakołyków',
    'torebkę smakołyków',
    'torebką smakołyków',
    'torebce smakołyków',
  ),
  'sardine_tin': Noun(
    G.f,
    'puszka sardynek',
    'puszki sardynek',
    'puszce sardynek',
    'puszkę sardynek',
    'puszką sardynek',
    'puszce sardynek',
  ),
  'sock': Noun(
    G.f,
    'skarpetka',
    'skarpetki',
    'skarpetce',
    'skarpetkę',
    'skarpetką',
    'skarpetce',
  ),
  'wallet': Noun(
    G.m,
    'portfel',
    'portfela',
    'portfelowi',
    'portfel',
    'portfelem',
    'portfelu',
  ),
  'necklace': Noun(
    G.m,
    'naszyjnik',
    'naszyjnika',
    'naszyjnikowi',
    'naszyjnik',
    'naszyjnikiem',
    'naszyjniku',
  ),
  'mouse': Noun(
    G.f,
    'myszka',
    'myszki',
    'myszce',
    'myszkę',
    'myszką',
    'myszce',
  ),
  // Not "kotek": its genitive, "kotka", is also the word for a she-cat.
  'kitten': Noun(
    G.m,
    'kociak',
    'kociaka',
    'kociakowi',
    'kociaka',
    'kociakiem',
    'kociaku',
  ),
  'fish': Noun(G.f, 'rybka', 'rybki', 'rybce', 'rybkę', 'rybką', 'rybce'),
  'wool': Noun(
    G.m,
    'kłębek wełny',
    'kłębka wełny',
    'kłębkowi wełny',
    'kłębek wełny',
    'kłębkiem wełny',
    'kłębku wełny',
  ),
};

/// What is lost at Christmas.
const Map<String, Noun> plLost = <String, Noun>{
  'present': Noun(
    G.m,
    'prezent',
    'prezentu',
    'prezentowi',
    'prezent',
    'prezentem',
    'prezencie',
  ),
  'star': Noun(
    G.f,
    'gwiazdka',
    'gwiazdki',
    'gwiazdce',
    'gwiazdkę',
    'gwiazdką',
    'gwiazdce',
  ),
  // The sleigh bell, as the English and the cats' "dzwoneczek od obroży"
  // (ChatGPT review + agent, 2026-12-07; "dzwoneczek" until then). The
  // title word stays (titles are on no screen).
  'bell': Noun(
    G.m,
    'dzwoneczek od sań',
    'dzwoneczka od sań',
    'dzwoneczkowi od sań',
    'dzwoneczek od sań',
    'dzwoneczkiem od sań',
    'dzwoneczku od sań',
  ),
  // A mitten, not any glove (owner's ruling of 2026-12-06 on the name
  // review; "rękawiczka" until then).
  'mitten': Noun(
    G.f,
    'rękawiczka z jednym palcem',
    'rękawiczki z jednym palcem',
    'rękawiczce z jednym palcem',
    'rękawiczkę z jednym palcem',
    'rękawiczką z jednym palcem',
    'rękawiczce z jednym palcem',
  ),
  'candy_cane': Noun(
    G.f,
    'cukrowa laska',
    'cukrowej laski',
    'cukrowej lasce',
    'cukrową laskę',
    'cukrową laską',
    'cukrowej lasce',
  ),
  // "Kula śnieżna", the snow globe; "śnieżna kula" reads as a snowball
  // (ChatGPT + Gemini review, 2026-12-06). The title word stays (titles are on
  // no screen).
  'snow_globe': Noun(
    G.f,
    'kula śnieżna',
    'kuli śnieżnej',
    'kuli śnieżnej',
    'kulę śnieżną',
    'kulą śnieżną',
    'kuli śnieżnej',
  ),
  // A Christmas stocking, not the cats' sock (ChatGPT + Gemini (second
  // opinion), 2026-12-06; until then "skarpeta").
  'stocking': Noun(
    G.f,
    'świąteczna skarpeta',
    'świątecznej skarpety',
    'świątecznej skarpecie',
    'świąteczną skarpetę',
    'świąteczną skarpetą',
    'świątecznej skarpecie',
  ),
  'wreath': Noun(
    G.m,
    'wieniec',
    'wieńca',
    'wieńcowi',
    'wieniec',
    'wieńcem',
    'wieńcu',
  ),
  'toy_train': Noun(
    G.f,
    'ciuchcia',
    'ciuchci',
    'ciuchci',
    'ciuchcię',
    'ciuchcią',
    'ciuchci',
  ),
  'toy_drum': Noun(
    G.m,
    'bębenek',
    'bębenka',
    'bębenkowi',
    'bębenek',
    'bębenkiem',
    'bębenku',
  ),
};
