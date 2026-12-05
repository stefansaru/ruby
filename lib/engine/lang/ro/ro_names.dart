/// Romanian: the names. Objects, areas, grids, places, looks, finds, lost
/// things, door and window. The title words are in ro_titles.dart.
///
/// What Romanian grammar asks of a name, and how it is stored:
///
/// - A noun has a gender: masculine, feminine or neuter (a neuter noun
///   behaves as a masculine one in the singular: "un scaun", and as a
///   feminine one in the plural). [RoNoun] keeps the gender, the bare
///   singular ("scaun") and the singular with its article, which is glued
///   to the end of the word ("scaunul", "masa").
/// - After most prepositions a noun stands WITHOUT its article unless
///   something follows it: "în bucătărie", "pe punte", but "în sala de
///   sport". An area therefore keeps its own preposition and the exact
///   words that follow it ([RoArea]); the name on the tab is the bare
///   noun with a capital ("Bucătărie").
/// - A grid's name is a label and stands unchanged after the word
///   "grila": "pe grila **Etaj**".
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../model.dart';
import '../base.dart';
import '../words.dart';
import 'ro_titles.dart';

/// A noun: gender ('m', 'f' or 'n'), bare singular, singular with the
/// article.
class RoNoun {
  const RoNoun(this.g, this.sg, this.def);
  final String g;
  final String sg;
  final String def;

  bool get fem => g == 'f';

  /// "un" or "o".
  String get un => fem ? 'o' : 'un';

  /// "niciun" or "nicio": what stands for the article after "nu".
  String get niciun => fem ? 'nicio' : 'niciun';
}

/// An area: the name on its tab, the preposition a sentence uses, the
/// words between the preposition and the bold name (often none), and the
/// name as the sentence has it: "în **bucătărie**", "în sala de
/// **ședințe**", "printre **pini**".
class RoArea {
  const RoArea(this.tab, this.prep, this.bold, [this.between = '']);
  final String tab;
  final String prep;
  final String bold;
  final String between;

  /// "în **bucătărie**", with [prep] written by [say] (a link or the
  /// plain word).
  String phrase(String Function(String prep) say) =>
      '${say(prep)} ${between.isEmpty ? '' : '$between '}**$bold**';
}

/// What a case can be about: a noun, its genitive, the form after a
/// preposition that takes no article ("pentru portofel", but "pentru
/// ghemul de lână"), what happened to it ("furat"), agreed with it, and
/// what the one who shares its area did ("a luat").
class RoThing {
  const RoThing(this.noun, this.gen, this.bare, this.what, this.did);
  final RoNoun noun;
  final String gen;
  final String bare;
  final String what;
  final String did;
}

// ---------------------------------------------------------------------
// Objects
// ---------------------------------------------------------------------

const Map<String, RoNoun> roObjects = <String, RoNoun>{
  'chair': RoNoun('n', 'scaun', 'scaunul'),
  'bed': RoNoun('n', 'pat', 'patul'),
  'rug': RoNoun('n', 'covor', 'covorul'),
  'table': RoNoun('f', 'masă', 'masa'),
  'shelf': RoNoun('n', 'raft', 'raftul'),
  // "Potted plant" in every language (owner, 2026-12-03, problem 49: the
  // fir tree is a plant too).
  'plant': RoNoun('f', 'plantă de ghiveci', 'planta de ghiveci'),
  'tree': RoNoun('m', 'copac', 'copacul'),
  'car': RoNoun('f', 'mașină', 'mașina'),
  'long table': RoNoun('f', 'masă lungă', 'masa lungă'),
  'counter': RoNoun('f', 'tejghea', 'tejgheaua'),
  'corner counter': RoNoun('f', 'tejghea de colț', 'tejgheaua de colț'),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, rose bush / berry bush; GEN-069). The owner's own Romanian words.
  'bookcase': RoNoun('n', 'dulap lat cu cărți', 'dulapul lat cu cărți'),
  'hedge': RoNoun('n', 'gard viu', 'gardul viu'),
  'corner sofa': RoNoun('n', 'colțar', 'colțarul'),
  'sofa': RoNoun('f', 'canapea', 'canapeaua'),
  'long sofa': RoNoun('f', 'canapea lungă', 'canapeaua lungă'),
  'long bench': RoNoun('f', 'bancă lungă', 'banca lungă'),
  'fence': RoNoun('n', 'gard', 'gardul'),
  'wardrobe': RoNoun('n', 'șifonier', 'șifonierul'),
  'long rug': RoNoun('n', 'covor lung', 'covorul lung'),
  'picnic blanket': RoNoun('f', 'pătură de picnic', 'pătura de picnic'),
  'log pile': RoNoun('f', 'stivă de lemne', 'stiva de lemne'),
  'ladder': RoNoun('f', 'scară', 'scara'),
  'clothes rack': RoNoun('n', 'cuier', 'cuierul'),
  'piano': RoNoun('n', 'pian', 'pianul'),
  'bathtub': RoNoun('f', 'cadă', 'cada'),
  'corner desk': RoNoun('n', 'birou de colț', 'biroul de colț'),
  'corner bench': RoNoun('f', 'bancă de colț', 'banca de colț'),
  'flower bed': RoNoun('n', 'strat de flori', 'stratul de flori'),
  'rose bush': RoNoun('f', 'tufă de trandafiri', 'tufa de trandafiri'),
  'apple tree': RoNoun('m', 'măr', 'mărul'),
  'crate': RoNoun('f', 'ladă', 'lada'),
  'bin': RoNoun('n', 'coș de gunoi', 'coșul de gunoi'),
  'paint pot': RoNoun('f', 'cutie de vopsea', 'cutia de vopsea'),
  'towel': RoNoun('n', 'prosop', 'prosopul'),
  'boat': RoNoun('f', 'barcă', 'barca'),
  'sunbed': RoNoun('n', 'șezlong', 'șezlongul'),
  'umbrella': RoNoun('f', 'umbrelă', 'umbrela'),
  'palm': RoNoun('m', 'palmier', 'palmierul'),
  'rock': RoNoun('m', 'bolovan', 'bolovanul'),
  'big rock': RoNoun('m', 'bolovan mare', 'bolovanul mare'),
  'canoe': RoNoun('f', 'canoe', 'canoea'),
  'raft': RoNoun('f', 'plută', 'pluta'),
  'volleyball net': RoNoun('n', 'fileu de volei', 'fileul de volei'),
  'surfboard': RoNoun('f', 'placă de surf', 'placa de surf'),
  'air mattress': RoNoun('f', 'saltea gonflabilă', 'salteaua gonflabilă'),
  'beach ball': RoNoun('f', 'minge de plajă', 'mingea de plajă'),
  'swim ring': RoNoun('m', 'colac de înot', 'colacul de înot'),
  'dune': RoNoun('f', 'dună', 'duna'),
  'bush': RoNoun('n', 'tufiș cu boabe', 'tufișul cu boabe'),
  'log': RoNoun('m', 'buștean', 'bușteanul'),
  'footbridge': RoNoun('n', 'podeț', 'podețul'),
  'fallen tree': RoNoun('m', 'copac căzut', 'copacul căzut'),
  // One clump of reeds is one object: a singular noun.
  'reeds': RoNoun('n', 'stufăriș', 'stufărișul'),
  'pine tree': RoNoun('m', 'pin', 'pinul'),
  'duck': RoNoun('f', 'rață', 'rața'),
  'campfire': RoNoun('n', 'foc de tabără', 'focul de tabără'),
  'bench': RoNoun('f', 'bancă', 'banca'),
  'lamp': RoNoun('f', 'lampă', 'lampa'),
  'display case': RoNoun('f', 'vitrină', 'vitrina'),
  'service counter': RoNoun('n', 'ghișeu', 'ghișeul'),
  'bookshelf': RoNoun('n', 'raft mic de cărți', 'raftul mic de cărți'),
  // Problem 80 (owner, 2026-12-04, "Rename the object"): the Kitchen keeps
  // its name.
  'kitchen worktop': RoNoun('n', 'blat', 'blatul'),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': RoNoun('m', 'palet de marfă', 'paletul de marfă'),
  'cargo net': RoNoun('f', 'plasă de marfă', 'plasa de marfă'),
  'haystack': RoNoun('f', 'claie de fân', 'claia de fân'),
  'work table': RoNoun('f', 'masă de lucru', 'masa de lucru'),
  'rock pool': RoNoun('n', 'ochi de apă', 'ochiul de apă'),
  'beach grass': RoNoun('f', 'iarbă de dune', 'iarba de dune'),
  'lane rope': RoNoun('f', 'frânghie de culoar', 'frânghia de culoar'),
  'ball basket': RoNoun('n', 'coș de mingi', 'coșul de mingi'),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': RoNoun('n', 'banc de scule', 'bancul de scule'),
  'drying rack': RoNoun('n', 'uscător de jucării', 'uscătorul de jucării'),
  'snow bank': RoNoun('n', 'mal de zăpadă', 'malul de zăpadă'),
  'food bowl': RoNoun('n', 'castron', 'castronul'),
  'cat bed': RoNoun('n', 'culcuș de pisică', 'culcușul de pisică'),
  'scratching post': RoNoun('m', 'stâlp de zgâriat', 'stâlpul de zgâriat'),
  'cardboard box': RoNoun('f', 'cutie de carton', 'cutia de carton'),
  'cat tunnel': RoNoun('n', 'tunel pentru pisici', 'tunelul pentru pisici'),
  'chimney': RoNoun('n', 'horn', 'hornul'),
  'skylight': RoNoun('f', 'lucarnă', 'lucarna'),
  // Drawn in every way they lie on 2026-12-03 (docs/Art.md 12.27), in
  // the packs since: agent drafts (TODO 142).
  'ice sculpture': RoNoun('f', 'sculptură de gheață', 'sculptura de gheață'),
  'coal heap': RoNoun('f', 'grămadă de cărbune', 'grămada de cărbune'),
  'stalagmites': RoNoun('n', 'grup de stalagmite', 'grupul de stalagmite'),
  'cat tree': RoNoun('m', 'copac pentru pisici', 'copacul pentru pisici'),
  'window seat': RoNoun('f', 'banchetă la fereastră', 'bancheta la fereastră'),
  'washing line': RoNoun('f', 'frânghie de rufe', 'frânghia de rufe'),
  'bus': RoNoun('n', 'autobuz', 'autobuzul'),
  'hay bale': RoNoun('n', 'balot de fân', 'balotul de fân'),
  'tractor': RoNoun('n', 'tractor', 'tractorul'),
  'cow': RoNoun('f', 'vacă', 'vaca'),
  'pig': RoNoun('m', 'porc', 'porcul'),
  'trough': RoNoun('f', 'troacă', 'troaca'),
  'wagon': RoNoun('f', 'căruță', 'căruța'),
  'desk': RoNoun('n', 'birou', 'biroul'),
  'mat': RoNoun('f', 'rogojină', 'rogojina'),
  'blackboard': RoNoun('f', 'tablă', 'tabla'),
  'seat': RoNoun('f', 'banchetă', 'bancheta'),
  'trunk': RoNoun('n', 'cufăr', 'cufărul'),
  'suitcase': RoNoun('f', 'valiză', 'valiza'),
  'stove': RoNoun('f', 'sobă', 'soba'),
  'barrel': RoNoun('n', 'butoi', 'butoiul'),
  'lifeboat': RoNoun('f', 'barcă de salvare', 'barca de salvare'),
  // The Ship's deck things (owner, 2026-12-04: "frânghie" / "ancoră").
  'rope coil': RoNoun('f', 'frânghie', 'frânghia'),
  'anchor winch': RoNoun('f', 'ancoră', 'ancora'),
  'tent': RoNoun('n', 'cort', 'cortul'),
  'pool table': RoNoun('f', 'masă de biliard', 'masa de biliard'),
  'diving board': RoNoun('f', 'trambulină', 'trambulina'),
  'fountain': RoNoun('f', 'fântână', 'fântâna'),
  'swing': RoNoun('n', 'leagăn', 'leagănul'),
  'slide': RoNoun('n', 'tobogan', 'toboganul'),
  'seesaw': RoNoun('n', 'balansoar', 'balansoarul'),
  'statue': RoNoun('f', 'statuie', 'statuia'),
  'vase': RoNoun('f', 'vază', 'vaza'),
  'skeleton': RoNoun('n', 'schelet', 'scheletul'),
  'armchair': RoNoun('n', 'fotoliu', 'fotoliul'),
  'fireplace': RoNoun('n', 'șemineu', 'șemineul'),
  // Shown as a Christmas tree; "brad" is the tree of Christmas.
  'fir tree': RoNoun('m', 'brad', 'bradul'),
  'snow pile': RoNoun('n', 'troian', 'troianul'),
  'lantern': RoNoun('n', 'felinar', 'felinarul'),
  'sleigh': RoNoun('f', 'sanie', 'sania'),
  'sledge': RoNoun('f', 'săniuță', 'săniuța'),
  'workbench': RoNoun('n', 'banc de lucru', 'bancul de lucru'),
  'stool': RoNoun('n', 'taburet', 'taburetul'),
  'sack': RoNoun('m', 'sac', 'sacul'),
  'postbox': RoNoun('f', 'cutie poștală', 'cutia poștală'),
  'ice hole': RoNoun('f', 'copcă', 'copca'),
  'stall': RoNoun('f', 'tarabă', 'taraba'),
  'screen': RoNoun('n', 'ecran', 'ecranul'),
  'server': RoNoun('n', 'server', 'serverul'),
  'beanbag': RoNoun('n', 'puf', 'puful'),
  'printer': RoNoun('f', 'imprimantă', 'imprimanta'),
  'bunk': RoNoun('n', 'pat suprapus', 'patul suprapus'),
  'locker': RoNoun('n', 'dulăpior', 'dulăpiorul'),
  'trophy': RoNoun('n', 'trofeu', 'trofeul'),
  'speaker': RoNoun('f', 'boxă', 'boxa'),
  'bicycle': RoNoun('f', 'bicicletă', 'bicicleta'),
  'washer': RoNoun('f', 'mașină de spălat', 'mașina de spălat'),
  'kiosk': RoNoun('n', 'chioșc', 'chioșcul'),
  'cart': RoNoun('n', 'cărucior', 'căruciorul'),
  'drum kit': RoNoun('n', 'set de tobe', 'setul de tobe'),
  'hammock': RoNoun('n', 'hamac', 'hamacul'),
  'cactus': RoNoun('m', 'cactus', 'cactusul'),
  'well': RoNoun('n', 'puț', 'puțul'),
  'camel': RoNoun('f', 'cămilă', 'cămila'),
  'pillar': RoNoun('m', 'stâlp', 'stâlpul'),
  'rickshaw': RoNoun('f', 'ricșă', 'ricșa'),
  'mannequin': RoNoun('n', 'manechin', 'manechinul'),
  'phone box': RoNoun('f', 'cabină telefonică', 'cabina telefonică'),
  // 2026-12-03, DATA's new kinds (draft, TODO 142). Not "pat suprapus"
  // (the bunk), "sanie" (the sleigh) or "săniuță" (the sledge): no two
  // objects read the same.
  'bunk berth': RoNoun('f', 'cușetă', 'cușeta'),
  'seat pair table': RoNoun('f', 'banchetă cu măsuță', 'bancheta cu măsuță'),
  'luggage rack': RoNoun('n', 'raft de bagaje', 'raftul de bagaje'),
  'dining table': RoNoun('f', 'masă de restaurant', 'masa de restaurant'),
  'reception desk': RoNoun('n', 'birou de recepție', 'biroul de recepție'),
  'feed bin': RoNoun('f', 'ladă cu nutreț', 'lada cu nutreț'),
  'toboggan': RoNoun('f', 'sanie de lemn', 'sania de lemn'),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142).
  'trunk stack': RoNoun('f', 'stivă de cufere', 'stiva de cufere'),
  'mail sacks': RoNoun('f', 'grămadă de saci poștali', 'grămada de saci poștali'),
  'bar counter': RoNoun('f', 'tejghea de bar', 'tejgheaua de bar'),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'shop counter': RoNoun('f', 'casă de marcat', 'casa de marcat'),
  'praline counter': RoNoun('f', 'tejghea cu praline', 'tejgheaua cu praline'),
  'coffee bar': RoNoun('n', 'espressor', 'espressorul'),
  'toy counter': RoNoun('f', 'tejghea cu ursuleți', 'tejgheaua cu ursuleți'),
  'pastry case': RoNoun('n', 'galantar cu prăjituri', 'galantarul cu prăjituri'),
  'serving counter': RoNoun('f', 'tejghea de servire', 'tejgheaua de servire'),
  'bank teller counter': RoNoun('f', 'casierie', 'casieria'),
  'vanity unit': RoNoun('n', 'dulap cu chiuvetă', 'dulapul cu chiuvetă'),
  'larder shelves': RoNoun('f', 'etajeră cu borcane', 'etajera cu borcane'),
  'wrapping table': RoNoun('n', 'banc de ambalat', 'bancul de ambalat'),
  'corner cafe counter': RoNoun('n', 'bar de colț', 'barul de colț'),
  'chocolate fountain': RoNoun('f', 'fântână de ciocolată', 'fântâna de ciocolată'),
  'sweet jar shelf': RoNoun('f', 'etajeră cu bomboane', 'etajera cu bomboane'),
  'coffee sacks': RoNoun('f', 'grămadă de saci cu boabe', 'grămada de saci cu boabe'),
  'cake stand': RoNoun('n', 'platou cu tort', 'platoul cu tort'),
  'toy shelf': RoNoun('f', 'etajeră cu ursuleți', 'etajera cu ursuleți'),
  'bread oven': RoNoun('n', 'cuptor de pâine', 'cuptorul de pâine'),
  'bread rack': RoNoun('n', 'raft de pâine', 'raftul de pâine'),
  'flower stall': RoNoun('f', 'tarabă cu flori', 'taraba cu flori'),
  'spice sacks': RoNoun('f', 'grămadă de saci cu condimente', 'grămada de saci cu condimente'),
  'safe': RoNoun('n', 'seif', 'seiful'),
  'ship wheel': RoNoun('f', 'timonă', 'timona'),
  'deckchair': RoNoun('n', 'fotoliu de plajă', 'fotoliul de plajă'),
  'camp chair': RoNoun('n', 'fotoliu pliant', 'fotoliul pliant'),
  'saddle rack': RoNoun('n', 'suport de șa', 'suportul de șa'),
  'washstand': RoNoun('n', 'lavoar', 'lavoarul'),
  'serving trolley': RoNoun('n', 'cărucior de servire', 'căruciorul de servire'),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142).
  'control desk': RoNoun('n', 'pupitru de comandă', 'pupitrul de comandă'),
  'driver seat': RoNoun('n', 'scaun de mecanic', 'scaunul de mecanic'),
  'control console': RoNoun('f', 'consolă de comandă', 'consola de comandă'),
  // 2026-12-02, the new places' objects (draft, TODO 142).
  'barrier': RoNoun('f', 'barieră', 'bariera'),
  'basket': RoNoun('m', 'coș', 'coșul'),
  'clock': RoNoun('n', 'ceas de perete', 'ceasul de perete'),
  'planter': RoNoun('f', 'jardinieră', 'jardiniera'),
  // Drawn as a chair lift (owner, 2026-12-04: "Approve all"); the area
  // "Ski Lift" is the Stație, so the name is free.
  'ski lift': RoNoun('n', 'telescaun', 'telescaunul'),
  'ski rack': RoNoun('n', 'suport de schiuri', 'suportul de schiuri'),
  // A singular noun: the table has no plural ("scăriță", a short stair).
  'steps': RoNoun('f', 'scăriță', 'scărița'),
};

/// Door and window, with the genitive "în fața" asks for.
const Map<String, (RoNoun, String genA, String genNo)> roOpenings =
    <String, (RoNoun, String, String)>{
  'door': (RoNoun('f', 'ușă', 'ușa'), 'unei **uși**', 'niciunei **uși**'),
  'window': (
    RoNoun('f', 'fereastră', 'fereastra'),
    'unei **ferestre**',
    'niciunei **ferestre**',
  ),
};

/// What somebody wears. After "cu" and "fără" the noun takes no article.
const Map<String, String> roTraits = <String, String>{
  'hat': 'pălărie',
  'glasses': 'ochelari',
  'scarf': 'fular',
};

// ---------------------------------------------------------------------
// Areas
// ---------------------------------------------------------------------

// No area shares a word with an object of its place (problem 80; owner,
// 2026-12-04, "Approve all"): Movile, Crâng, Agenție, Vagon-bufet, Popas,
// Grădină (the Rose Garden), Montaj, Pădure (Pine Wood, Pine Forest),
// Palier, Trotuar, Alei, Stație, Țărm, Hangar, Balcon and Pantă replaced
// names that read as an object of the same place ("Trandafiri" and "tufă
// de trandafiri", "Bancă" and "bancă"). Mare / bolovan mare and Fânar /
// fân are listed in test/lang/area_names_test.dart.
const Map<String, RoArea> roAreas = <String, RoArea>{
  // home
  'Kitchen': RoArea('Bucătărie', 'în', 'bucătărie'),
  'Bedroom': RoArea('Dormitor', 'în', 'dormitor'),
  'Bathroom': RoArea('Baie', 'în', 'baie'),
  'Living Room': RoArea('Living', 'în', 'living'),
  'Hall': RoArea('Hol', 'în', 'hol'),
  'Garden': RoArea('Grădină', 'în', 'grădină'),
  'Garage': RoArea('Garaj', 'în', 'garaj'),
  // beach
  'Sand': RoArea('Nisip', 'pe', 'nisip'),
  'Sea': RoArea('Mare', 'în', 'mare'),
  'Pier': RoArea('Ponton', 'pe', 'ponton'),
  'Cafe': RoArea('Cafenea', 'în', 'cafenea'),
  'Dunes': RoArea('Movile', 'printre', 'movile'),
  'Rocks': RoArea('Stânci', 'pe', 'stânci'),
  // forest
  'Clearing': RoArea('Poiană', 'în', 'poiană'),
  'Pines': RoArea('Crâng', 'în', 'crâng'),
  'Lake': RoArea('Lac', 'pe', 'lac'),
  // The forest's hut and the ship's cabin share this one key, and no
  // Romanian word is both ("cabană", "cabină"): both have a bed, so both
  // are a "dormitor". Reported to the owner.
  // A "Cabin" is a hut in the forest and a room on the ship: each place
  // has its own word (keys "place|Area", WordingBase.placed; 2026-12-01).
  // The general word is the hut's.
  'Cabin': RoArea('Cabană', 'în', 'cabană'),
  'forest|Cabin': RoArea('Cabană', 'în', 'cabană'),
  'ship|Cabin': RoArea('Cabină', 'în', 'cabină'),
  'Path': RoArea('Potecă', 'pe', 'potecă'),
  // In a park a path is an "alee" and a pond a "lac"; a "potecă" is in
  // the woods and an "iaz" on a farm.
  'park|Path': RoArea('Alee', 'pe', 'alee'),
  'park|Pond': RoArea('Lac', 'pe', 'lac'),
  'Cave': RoArea('Peșteră', 'în', 'peșteră'),
  // city
  'Street': RoArea('Stradă', 'pe', 'stradă'),
  'Shop': RoArea('Magazin', 'în', 'magazin'),
  'Square': RoArea('Piață', 'în', 'piață'),
  'Bank': RoArea('Agenție', 'în', 'agenție'),
  'Park': RoArea('Parc', 'în', 'parc'),
  // farm
  'Barn': RoArea('Hambar', 'în', 'hambar'),
  'Field': RoArea('Câmp', 'pe', 'câmp'),
  'Yard': RoArea('Curte', 'în', 'curte'),
  'House': RoArea('Casă', 'în', 'casă'),
  'Pond': RoArea('Iaz', 'pe', 'iaz'),
  'Orchard': RoArea('Livadă', 'în', 'livadă'),
  // school
  'Classroom': RoArea('Clasă', 'în', 'clasă'),
  'Library': RoArea('Bibliotecă', 'în', 'bibliotecă'),
  'Gym': RoArea('Sală de sport', 'în', 'sala de sport'),
  'Canteen': RoArea('Cantină', 'în', 'cantină'),
  // train
  'Engine': RoArea('Locomotivă', 'în', 'locomotivă'),
  'First Class': RoArea('Clasa întâi', 'la', 'clasa întâi'),
  'Second Class': RoArea('Clasa a doua', 'la', 'clasa a doua'),
  'Dining Car': RoArea('Vagon-bufet', 'în', 'vagonul-bufet'),
  'Sleeper': RoArea('Vagon de dormit', 'în', 'vagonul de dormit'),
  'Luggage Car': RoArea('Vagon de bagaje', 'în', 'vagonul de bagaje'),
  // ship
  'Deck': RoArea('Punte', 'pe', 'punte'),
  'Bridge': RoArea('Timonerie', 'în', 'timonerie'),
  'Galley': RoArea('Cambuză', 'în', 'cambuză'),
  'Hold': RoArea('Cală', 'în', 'cală'),
  'Bow': RoArea('Provă', 'la', 'provă'),
  // camp
  'Fire Ring': RoArea('Vatră', 'la', 'vatră'),
  'Tents': RoArea('Popas', 'la', 'popas'),
  'Woods': RoArea('Pădure', 'în', 'pădure'),
  // hotel
  'Lobby': RoArea('Foaier', 'în', 'foaier'),
  'Suite': RoArea('Apartament', 'în', 'apartament'),
  'Attic': RoArea('Pod', 'în', 'pod'),
  'Bar': RoArea('Bar', 'la', 'bar'),
  'Pool': RoArea('Piscină', 'în', 'piscină'),
  // park
  'Lawn': RoArea('Peluză', 'pe', 'peluză'),
  'Playground': RoArea('Loc de joacă', 'la', 'locul de joacă'),
  'Rose Garden': RoArea('Grădină', 'în', 'grădină'),
  // museum
  'Gallery': RoArea('Galerie', 'în', 'galerie'),
  'Dino Room': RoArea('Dinozauri', 'în', 'dinozauri', 'sala cu'),
  'Gift Shop': RoArea('Suveniruri', 'în', 'suveniruri', 'magazinul de'),
  // cabin
  'Parlour': RoArea('Salon', 'în', 'salon'),
  'Pantry': RoArea('Cămară', 'în', 'cămară'),
  'Porch': RoArea('Verandă', 'pe', 'verandă'),
  'Snowy Yard': RoArea('Curte înzăpezită', 'în', 'curtea înzăpezită'),
  // workshop
  'Toy Bench': RoArea('Montaj', 'la', 'montaj'),
  'Paint Room': RoArea('Vopsitorie', 'în', 'vopsitorie'),
  'Wrapping Room': RoArea('Împachetare', 'la', 'împachetare'),
  'Store Room': RoArea('Magazie', 'în', 'magazie'),
  'Mail Room': RoArea('Scrisori', 'în', 'scrisori', 'camera cu'),
  'Break Room': RoArea('Odihnă', 'în', 'odihnă', 'camera de'),
  'Loading Bay': RoArea('Rampă', 'pe', 'rampă'),
  // stable
  'Stalls': RoArea('Boxe', 'în', 'boxe'),
  'Hay Loft': RoArea('Fânar', 'în', 'fânar'),
  'Tack Room': RoArea('Șelărie', 'în', 'șelărie'),
  'Sleigh Shed': RoArea('Șopron', 'în', 'șopron'),
  'Paddock': RoArea('Țarc', 'în', 'țarc'),
  'Frozen Pond': RoArea('Iaz înghețat', 'pe', 'iazul înghețat'),
  'Pine Wood': RoArea('Pădure', 'în', 'pădure'),
  // village
  'Market': RoArea('Târg', 'la', 'târg'),
  'Bakery': RoArea('Brutărie', 'în', 'brutărie'),
  'Post Office': RoArea('Poștă', 'la', 'poștă'),
  'Ice Rink': RoArea('Patinoar', 'pe', 'patinoar'),
  'Snowy Lane': RoArea('Uliță', 'pe', 'uliță'),
  'Inn': RoArea('Han', 'la', 'han'),
  // office
  'Open Office': RoArea('Birouri', 'la', 'birouri'),
  'Meeting Room': RoArea('Ședințe', 'în', 'ședințe', 'sala de'),
  'Server Room': RoArea('Servere', 'în', 'servere', 'camera cu'),
  'Reception': RoArea('Recepție', 'la', 'recepție'),
  'Lounge': RoArea('Salon', 'în', 'salon'),
  'Print Room': RoArea('Tipografie', 'în', 'tipografie'),
  // police
  'Front Desk': RoArea('Ghișeu', 'la', 'ghișeu'),
  'Detectives': RoArea('Detectivi', 'la', 'detectivi'),
  'Cells': RoArea('Celule', 'în', 'celule'),
  'Interview Room': RoArea('Audieri', 'în', 'audieri', 'sala de'),
  'Evidence Room': RoArea('Probe', 'în', 'probe', 'camera cu'),
  'Car Park': RoArea('Parcare', 'în', 'parcare'),
  // arena
  'Stage': RoArea('Scenă', 'pe', 'scenă'),
  'Stands': RoArea('Tribune', 'în', 'tribune'),
  'Backstage': RoArea('Culise', 'în', 'culise'),
  'Practice Room': RoArea('Antrenament', 'în', 'antrenament', 'sala de'),
  'Snack Bar': RoArea('Bufet', 'la', 'bufet'),
  'Entrance': RoArea('Intrare', 'la', 'intrare'),
  'Commentary Box': RoArea('Comentatori', 'la', 'comentatori'),
  // flats
  'Stairwell': RoArea('Palier', 'pe', 'palier'),
  'Flat 1': RoArea('Apartamentul 1', 'în', 'apartamentul 1'),
  'Flat 2': RoArea('Apartamentul 2', 'în', 'apartamentul 2'),
  'Laundry': RoArea('Spălătorie', 'în', 'spălătorie'),
  'Roof Terrace': RoArea('Terasă', 'pe', 'terasă'),
  'Courtyard': RoArea('Curte', 'în', 'curte'),
  'Cellar': RoArea('Pivniță', 'în', 'pivniță'),
  // paris
  'Boulevard': RoArea('Bulevard', 'pe', 'bulevard'),
  'Bistro': RoArea('Bistro', 'în', 'bistro'),
  'Terrace': RoArea('Terasă', 'pe', 'terasă'),
  'Kiosk Corner': RoArea('Trotuar', 'pe', 'trotuar'),
  'Plaza': RoArea('Piațetă', 'în', 'piațetă'),
  'Bookshop': RoArea('Librărie', 'în', 'librărie'),
  // flowers
  'Flower Rows': RoArea('Alei', 'pe', 'alei'),
  'Greenhouse': RoArea('Seră', 'în', 'seră'),
  // "în grădina cu lalele", not "printre lalele", which would say the very
  // square of the drawn flowers (owner, 2026-12-05, problem 88; GEN-076).
  'Tulip Beds': RoArea('Lalele', 'în', 'lalele', 'grădina cu'),
  'Tea Garden': RoArea('Ceainărie', 'în', 'ceainărie'),
  'Potting Shed': RoArea('Magazie', 'în', 'magazie'),
  'Canal Side': RoArea('Mal', 'pe', 'mal'),
  'Canal': RoArea('Canal', 'pe', 'canal'),
  // festival
  'Main Stage': RoArea('Scena mare', 'pe', 'scena mare'),
  'Crowd Field': RoArea('Public', 'în', 'public'),
  'Food Court': RoArea('Gustări', 'la', 'gustări'),
  'Campsite': RoArea('Camping', 'în', 'camping'),
  'Chill-Out Tent': RoArea('Relaxare', 'în', 'relaxare', 'cortul de'),
  'Ticket Gate': RoArea('Bilete', 'la', 'bilete'),
  // desert
  'Spring': RoArea('Izvor', 'la', 'izvor'),
  'Palm Grove': RoArea('Palmieri', 'printre', 'palmieri'),
  'Caravan Camp': RoArea('Caravană', 'la', 'caravană'),
  'High Dunes': RoArea('Dune înalte', 'pe', 'dunele înalte'),
  'Well Yard': RoArea('Curte', 'în', 'curte'),
  'Ruins': RoArea('Ruine', 'printre', 'ruine'),
  'Trading Tent': RoArea('Negustori', 'la', 'negustori'),
  // jungle
  'River': RoArea('Râu', 'pe', 'râu'),
  'Riverbank': RoArea('Mal', 'pe', 'mal'),
  'Temple': RoArea('Templu', 'în', 'templu'),
  'Tree House': RoArea('Casă în copac', 'în', 'casa din copac'),
  'Base Camp': RoArea('Tabără', 'în', 'tabără'),
  'Waterfall': RoArea('Cascadă', 'la', 'cascadă'),
  'Thicket': RoArea('Desiș', 'în', 'desiș'),
  // cairo
  'Spice Lane': RoArea('Mirodenii', 'pe', 'mirodenii', 'ulița cu'),
  'Carpet Shop': RoArea('Covoare', 'în', 'covoare', 'prăvălia cu'),
  'Tea House': RoArea('Ceainărie', 'în', 'ceainărie'),
  'Lamp Shop': RoArea('Lămpi', 'în', 'lămpi', 'prăvălia cu'),
  'Old Gate': RoArea('Poarta veche', 'la', 'poarta veche'),
  // india
  'Main Road': RoArea('Drumul mare', 'pe', 'drumul mare'),
  'Tea Stall': RoArea('Ceai', 'la', 'ceai', 'taraba cu'),
  'Temple Steps': RoArea('Trepte', 'pe', 'trepte'),
  'Sweet Shop': RoArea('Cofetărie', 'în', 'cofetărie'),
  'Tailor': RoArea('Croitorie', 'în', 'croitorie'),
  'Ghat': RoArea('Chei', 'pe', 'chei'),
  // london
  'High Street': RoArea('Strada mare', 'pe', 'strada mare'),
  'Bus Stop': RoArea('Stație', 'în', 'stație'),
  'Pub': RoArea('Pub', 'în', 'pub'),
  'Tea Room': RoArea('Ceainărie', 'în', 'ceainărie'),
  'Green': RoArea('Pajiște', 'pe', 'pajiște'),
  'Tube Station': RoArea('Metrou', 'la', 'metrou'),
  // wintertown
  'Christmas Market': RoArea('Târg de Crăciun', 'la', 'târgul de Crăciun'),
  'Town Hall': RoArea('Primărie', 'în', 'primărie'),
  'Clock Square': RoArea('Piața ceasului', 'în', 'piața ceasului'),
  'Toy Shop': RoArea('Jucării', 'în', 'jucării', 'magazinul de'),
  'Chocolate Shop': RoArea('Ciocolaterie', 'în', 'ciocolaterie'),
  'Snowy Park': RoArea('Parc', 'în', 'parc'),
  'Chapel': RoArea('Capelă', 'în', 'capelă'),
  // wintercity
  'Skating Rink': RoArea('Patinoar', 'pe', 'patinoar'),
  'Tram Stop': RoArea('Stație', 'în', 'stație'),
  'Department Store': RoArea('Magazin', 'în', 'magazin'),
  'Avenue': RoArea('Bulevard', 'pe', 'bulevard'),
  'Coffee House': RoArea('Cafenea', 'în', 'cafenea'),
  'Rooftop Garden': RoArea('Grădină', 'în', 'grădină'),
  'Station Hall': RoArea('Gară', 'în', 'gară'),
  // ski
  'Slope': RoArea('Pârtie', 'pe', 'pârtie'),
  'Ski Lift': RoArea('Stație', 'la', 'stație'),
  'Chalet': RoArea('Cabană', 'în', 'cabană'),
  'Rental Hut': RoArea('Închirieri', 'la', 'închirieri'),
  'Sun Terrace': RoArea('Terasă', 'pe', 'terasă'),
  'Fir Forest': RoArea('Brazi', 'printre', 'brazi'),
  'Summit': RoArea('Vârf', 'pe', 'vârf'),
  // frozenlake
  'Open Ice': RoArea('Gheață', 'pe', 'gheață'),
  'Fishing Hut': RoArea('Colibă', 'în', 'colibă'),
  'Jetty': RoArea('Debarcader', 'pe', 'debarcader'),
  'Shore': RoArea('Țărm', 'pe', 'țărm'),
  'Boat House': RoArea('Hangar', 'în', 'hangar'),
  'Island': RoArea('Insulă', 'pe', 'insulă'),
  'Warming Hut': RoArea('Refugiu', 'în', 'refugiu'),
  // the lessons and the glossary's pictures
  'Study': RoArea('Birou', 'în', 'birou'),
  'Road': RoArea('Drum', 'pe', 'drum'),
  'Station': RoArea('Gară', 'în', 'gară'),
  'Restaurant': RoArea('Restaurant', 'în', 'restaurant'),
  'Shed': RoArea('Șopron', 'în', 'șopron'),
  // 2026-12-02, the rooms of the new places (draft, TODO 142).
  'Alley': RoArea('Ulicioară', 'pe', 'ulicioară'),
  'Back Yard': RoArea('Curte', 'în', 'spate', 'curtea din'),
  'Cafe Room': RoArea('Cafenea', 'în', 'cafenea', 'sala de'),
  'Carol Hall': RoArea('Colinde', 'în', 'colinde', 'sala de'),
  'Fire Escape': RoArea('Balcon', 'pe', 'balcon'),
  'Pine Forest': RoArea('Pădure', 'în', 'pădure'),
  'Reading Nook': RoArea('Lectură', 'în', 'lectură', 'colțul de'),
  'Nap Room': RoArea('Somn', 'în', 'somn', 'camera de'),
  'Play Room': RoArea('Joacă', 'în', 'joacă', 'camera de'),
  'Roofs': RoArea('Acoperișuri', 'pe', 'acoperișuri'),
  'Sledge Hill': RoArea('Pantă', 'pe', 'pantă'),
  'Snowy Garden': RoArea('Grădină', 'în', 'grădina înzăpezită'),
  'Snowy Lawn': RoArea('Peluză', 'pe', 'peluza înzăpezită'),
  'Snowy Path': RoArea('Potecă', 'pe', 'poteca înzăpezită'),
};

// ---------------------------------------------------------------------
// Grids and places
// ---------------------------------------------------------------------

/// A grid's name is a label: "pe grila **Etaj**", "(Etaj)".
const Map<String, String> roGrids = <String, String>{
  'Downstairs': 'Parter',
  'Upstairs': 'Etaj',
  'North Beach': 'Plaja de nord',
  'South Beach': 'Plaja de sud',
  'East Woods': 'Pădurea de est',
  'West Woods': 'Pădurea de vest',
  'Old Town': 'Orașul vechi',
  'New Town': 'Orașul nou',
  'Farmyard': 'Curtea fermei',
  'Fields': 'Câmpuri',
  // The British floors: the ground floor and the one above it.
  'Ground Floor': 'Parter',
  'First Floor': 'Etajul 1',
  'Front Cars': 'Vagoanele din față',
  'Rear Cars': 'Vagoanele din spate',
  'Upper Deck': 'Puntea de sus',
  'Lower Deck': 'Puntea de jos',
  'Lakeside': 'Malul lacului',
  'Hillside': 'Dealul',
  'North Park': 'Parcul de nord',
  'South Park': 'Parcul de sud',
  'Toy Floor': 'Sala jucăriilor',
  'Packing Floor': 'Sala de împachetat',
  'Stalls': 'Boxe',
  'Paddock': 'Țarc',
  'Upper Village': 'Satul de sus',
  'Lower Village': 'Satul de jos',
  'Arena Floor': 'Parterul arenei',
  'Upper Level': 'Nivelul de sus',
  'Lower Floors': 'Etajele de jos',
  'Upper Floors': 'Etajele de sus',
  'Left Bank': 'Malul stâng',
  'Right Bank': 'Malul drept',
  'Old Market': 'Piața veche',
  'New Market': 'Piața nouă',
  'Main Field': 'Câmpul mare',
  'Far Field': 'Câmpul din spate',
  'East Oasis': 'Oaza de est',
  'West Oasis': 'Oaza de vest',
  'North Bank': 'Malul de nord',
  'South Bank': 'Malul de sud',
  'Old Bazaar': 'Bazarul vechi',
  'New Bazaar': 'Bazarul nou',
  'North Side': 'Partea de nord',
  'South Side': 'Partea de sud',
  'Uptown': 'Orașul de sus',
  'Downtown': 'Centru',
  'Upper Slope': 'Pârtia de sus',
  'Lower Slope': 'Pârtia de jos',
  'North Shore': 'Malul de nord',
  'South Shore': 'Malul de sud',
  'Cabin': 'Cabană',
  'Yard': 'Curte',
  'Street': 'Strada',
  'Roofs': 'Acoperișuri',
};

/// The places, as the list of cases names them.
const Map<String, String> roPlaces = <String, String>{
  'home': 'Acasă',
  'beach': 'Plajă',
  'forest': 'Pădure',
  'city': 'Oraș',
  'farm': 'Fermă',
  'school': 'Școală',
  'train': 'Tren',
  'ship': 'Vapor',
  'camp': 'Tabără',
  'hotel': 'Hotel',
  'park': 'Parc',
  'museum': 'Muzeu',
  'cabin': 'Cabană',
  'workshop': 'Atelier',
  'stable': 'Grajd',
  'village': 'Sat',
  'office': 'Birou',
  'police': 'Poliție',
  'arena': 'Arenă',
  'flats': 'Bloc',
  'paris': 'Paris',
  'flowers': 'Târg de flori',
  'festival': 'Festival',
  'desert': 'Deșert',
  'jungle': 'Junglă',
  'cairo': 'Cairo',
  'india': 'India',
  'london': 'Londra',
  'wintertown': 'Orășel de iarnă',
  'wintercity': 'Oraș de iarnă',
  'ski': 'Pârtie de schi',
  'frozenlake': 'Lac înghețat',
  // 2026-12-02, the places of the three modes (draft, TODO 142).
  'snowtrain': 'Trenul zăpezii',
  'winterpark': 'Parc de iarnă',
  'school_xmas': 'Școala de Crăciun',
  'grandma': 'Casa bunicii',
  'home_cat': 'Acasă',
  'farm_cat': 'Fermă',
  'catcafe': 'Cafenea cu pisici',
  'rooftops': 'Acoperișuri',
};

// ---------------------------------------------------------------------
// What a case is about
// ---------------------------------------------------------------------

/// The everyday finds, by `Find.key`: ten stolen things and ten cat
/// finds (owner, 2026-12-02). The fourteen added that day are an agent
/// draft no native speaker has read (TODO 142).
const Map<String, RoThing> roFinds = <String, RoThing>{
  'ruby': RoThing(RoNoun('n', 'rubin', 'rubinul'), 'rubinului', 'rubin', 'furat', 'a luat'),
  'wallet': RoThing(RoNoun('n', 'portofel', 'portofelul'), 'portofelului', 'portofel', 'furat', 'a luat'),
  'necklace': RoThing(RoNoun('n', 'colier', 'colierul'), 'colierului', 'colier', 'furat', 'a luat'),
  'crown': RoThing(RoNoun('f', 'coroană', 'coroana'), 'coroanei', 'coroană', 'furată', 'a luat'),
  'pocket_watch': RoThing(RoNoun('n', 'ceas de buzunar', 'ceasul de buzunar'), 'ceasului de buzunar', 'ceasul de buzunar', 'furat', 'a luat'),
  'painting': RoThing(RoNoun('n', 'tablou', 'tabloul'), 'tabloului', 'tablou', 'furat', 'a luat'),
  'gold_coin': RoThing(RoNoun('f', 'monedă de aur', 'moneda de aur'), 'monedei de aur', 'moneda de aur', 'furată', 'a luat'),
  'diamond_ring': RoThing(RoNoun('n', 'inel cu diamant', 'inelul cu diamant'), 'inelului cu diamant', 'inelul cu diamant', 'furat', 'a luat'),
  'key': RoThing(RoNoun('f', 'cheie', 'cheia'), 'cheii', 'cheie', 'furată', 'a luat'),
  'piggy_bank': RoThing(RoNoun('f', 'pușculiță', 'pușculița'), 'pușculiței', 'pușculiță', 'furată', 'a luat'),
  'mouse': RoThing(RoNoun('m', 'șoricel', 'șoricelul'), 'șoricelului', 'șoricel', 'ascuns', 'a găsit'),
  'kitten': RoThing(RoNoun('m', 'pisoi', 'pisoiul'), 'pisoiului', 'pisoi', 'pierdut', 'a găsit'),
  'fish': RoThing(RoNoun('m', 'pește', 'peștele'), 'peștelui', 'pește', 'ascuns', 'a găsit'),
  'wool': RoThing(RoNoun('n', 'ghem de lână', 'ghemul de lână'), 'ghemului de lână', 'ghemul de lână', 'pierdut', 'a găsit'),
  'toy_bird': RoThing(RoNoun('f', 'pasăre de jucărie', 'pasărea de jucărie'), 'păsării de jucărie', 'pasărea de jucărie', 'ascunsă', 'a găsit'),
  'collar_bell': RoThing(RoNoun('n', 'clopoțel de zgardă', 'clopoțelul de zgardă'), 'clopoțelului de zgardă', 'clopoțelul de zgardă', 'pierdut', 'a găsit'),
  'feather_toy': RoThing(RoNoun('f', 'jucărie cu pene', 'jucăria cu pene'), 'jucăriei cu pene', 'jucăria cu pene', 'ascunsă', 'a găsit'),
  'treat_bag': RoThing(RoNoun('f', 'punguță cu recompense', 'punguța cu recompense'), 'punguței cu recompense', 'punguța cu recompense', 'ascunsă', 'a găsit'),
  'sardine_tin': RoThing(RoNoun('f', 'conservă de sardine', 'conserva de sardine'), 'conservei de sardine', 'conserva de sardine', 'ascunsă', 'a găsit'),
  'sock': RoThing(RoNoun('f', 'șosetă', 'șoseta'), 'șosetei', 'șosetă', 'pierdută', 'a găsit'),
};

/// What is lost at Christmas, by the word of the case text.
const Map<String, RoThing> roLost = <String, RoThing>{
  'present': RoThing(RoNoun('n', 'cadou', 'cadoul'), 'cadoului', 'cadou', 'pierdut', 'a găsit'),
  'star': RoThing(RoNoun('f', 'stea', 'steaua'), 'stelei', 'stea', 'pierdută', 'a găsit'),
  'bell': RoThing(RoNoun('m', 'clopoțel', 'clopoțelul'), 'clopoțelului', 'clopoțel', 'pierdut', 'a găsit'),
  'mitten': RoThing(RoNoun('f', 'mănușă', 'mănușa'), 'mănușii', 'mănușă', 'pierdută', 'a găsit'),
  'candy_cane': RoThing(RoNoun('f', 'acadea', 'acadeaua'), 'acadelei', 'acadea', 'pierdută', 'a găsit'),
  'snow_globe': RoThing(RoNoun('n', 'glob de zăpadă', 'globul de zăpadă'), 'globului de zăpadă', 'globul de zăpadă', 'pierdut', 'a găsit'),
  'stocking': RoThing(RoNoun('m', 'ciorap', 'ciorapul'), 'ciorapului', 'ciorap', 'pierdut', 'a găsit'),
  'wreath': RoThing(RoNoun('f', 'coroniță', 'coronița'), 'coroniței', 'coroniță', 'pierdută', 'a găsit'),
  'toy_train': RoThing(RoNoun('n', 'trenuleț', 'trenulețul'), 'trenulețului', 'trenuleț', 'pierdut', 'a găsit'),
  'toy_drum': RoThing(RoNoun('f', 'tobiță', 'tobița'), 'tobiței', 'tobiță', 'pierdută', 'a găsit'),
};

/// The Christmas cast whose names are Romanian (owner, 2026-12-03). Their
/// genitives are in `RoUi.ofName`: "lui Moș Crăciun", "Mamei Crăciun".
const Map<String, String> roCast = <String, String>{
  'Santa': 'Moș Crăciun',
  'Mrs Claus': 'Mama Crăciun',
};

// ---------------------------------------------------------------------
// The mixin
// ---------------------------------------------------------------------

mixin RoNames on WordingBase {
  /// [s] with a small first letter.
  String small(String s) => s.isEmpty ? s : s[0].toLowerCase() + s.substring(1);

  /// Santa and Mrs Claus by their Romanian names (owner, 2026-12-03:
  /// local in every language). `Person.name` stays English, since the
  /// heads are found by it, and the discs keep S and M.
  @override
  String personName(Person person) => roCast[person.name] ?? person.name;

  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => roObjects.containsKey(key),
    NameKind.area => roAreas.containsKey(key),
    NameKind.place => roPlaces.containsKey(key),
    NameKind.grid => roGrids.containsKey(key),
    NameKind.trait => roTraits.containsKey(key),
    NameKind.find => roFinds.containsKey(key),
    NameKind.lost => roLost.containsKey(key),
    NameKind.opening => roOpenings.containsKey(key),
    NameKind.titleNoun => roTitleNouns.containsKey(key),
    NameKind.titleAdjective => roTitleAdjectives.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    NameKind.object => roObjects[key]?.sg,
    NameKind.area => placed(roAreas, key, place)?.tab,
    NameKind.place => roPlaces[key],
    NameKind.grid => roGrids[key],
    NameKind.trait => roTraits[key],
    NameKind.find => roFinds[key]?.noun.sg,
    NameKind.lost => roLost[key]?.noun.sg,
    NameKind.opening => roOpenings[key]?.$1.sg,
    NameKind.titleNoun => roTitleNouns[key]?.sg,
    NameKind.titleAdjective => roTitleAdjectives[key]?.m,
  } ?? key;

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (!knows(kind, key)) return <String, String>{'name': key};
    switch (kind) {
      case NameKind.object:
        final n = roObjects[key]!;
        return <String, String>{
          'un/o': '${n.un} ${n.sg}',
          'după „nu”': '${n.niciun} ${n.sg}',
          'articulat': n.def,
        };
      case NameKind.opening:
        final o = roOpenings[key]!;
        return <String, String>{
          'în fața': 'în fața ${o.$2}',
          'după „nu”': 'în fața ${o.$3}',
          'articulat': o.$1.def,
        };
      case NameKind.area:
        final a = placed(roAreas, key, place)!;
        return <String, String>{
          'etichetă': a.tab,
          'în propoziție': a.phrase((String p) => p),
        };
      case NameKind.grid:
        final g = roGrids[key]!;
        return <String, String>{
          'pe': 'pe grila $g',
          'de pe': 'de pe grila $g',
          'căsuță': '($g)',
        };
      case NameKind.trait:
        final t = roTraits[key]!;
        return <String, String>{'cu': 'cu $t', 'fără': 'fără $t'};
      case NameKind.find || NameKind.lost:
        final t = (kind == NameKind.find ? roFinds : roLost)[key]!;
        return <String, String>{
          'articulat': t.noun.def,
          'al cui': t.gen,
          'după „pentru”, „de”': t.bare,
          'cartonaș': capital(t.noun.sg),
          if (t.what.isNotEmpty) 'titlul cartonașului': '${capital(t.noun.def)} ${t.what}',
          if (t.did.isNotEmpty) 'ce a făcut vinovatul': '${t.did} ${t.noun.def}',
        };
      case NameKind.place:
        return <String, String>{'nume': roPlaces[key]!};
      case NameKind.titleNoun:
        final n = roTitleNouns[key]!;
        return <String, String>{
          'nearticulat': n.sg,
          'articulat': n.def,
          'gen': n.g,
          'titlu': titleFrom('Curious', key),
          'titlu cu „ultimul”': titleFrom('Last', key),
        };
      case NameKind.titleAdjective:
        final a = roTitleAdjectives[key]!;
        return <String, String>{
          'cu „fotoliu” (n.)': a.title(roTitleNouns['Armchair']!, small),
          'cu „stea” (f.)': a.title(roTitleNouns['Star']!, small),
          'cu „ciorap” (m.)': a.title(roTitleNouns['Stocking']!, small),
        };
    }
  }

  @override
  String titleFrom(String adjective, String noun) {
    final a = roTitleAdjectives[adjective];
    final n = roTitleNouns[noun];
    if (a == null || n == null) return 'The $adjective $noun';
    return a.title(n, small);
  }
  /// "Rubinul ciudat în brutărie" (GEN-033; draft, TODO 142).
  @override
  String titleIn(String title, String area) {
    final a = roAreas[area];
    if (a == null) return '$title ($area)';
    final between = a.between.isEmpty ? '' : '${a.between} ';
    return '$title ${a.prep} $between${a.bold}';
  }

}
