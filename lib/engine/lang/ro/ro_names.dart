/// Romanian: the names. Objects, areas, grids, places, looks, finds, lost
/// things, door and window.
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
/// - A grid's name is a label on its tab ("(Etaj)"); a sentence says where
///   in it with [roGridAt]: "la **etaj**" (2026-12-12; "pe grila **Etaj**"
///   until then).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../model.dart';
import '../base.dart';
import '../words.dart';

/// A noun: gender ('m', 'f' or 'n'), bare singular, singular with the
/// article. 'p' is a noun said only in the plural ("trepte", "treptele";
/// since 2026-12-06, the steps): "niște trepte", and after "nu" the bare
/// plural, "nu era lângă trepte". 'pm' is the same for a masculine plural
/// ("saci de cafea", owner, 2026-12-06 (review walkthrough)): "pe ei".
class RoNoun {
  const RoNoun(this.g, this.sg, this.def);
  final String g;
  final String sg;
  final String def;

  bool get fem => g == 'f';
  bool get plural => g == 'p' || g == 'pm';

  /// "un", "o" or "niște".
  String get un => plural ? 'niște' : (fem ? 'o' : 'un');

  /// "niciun" or "nicio": what stands for the article after "nu"; nothing
  /// for a plural ("nu avea trepte").
  String get niciun => plural ? '' : (fem ? 'nicio' : 'niciun');

  /// "el", "ea" or "ele": the object as a pronoun ("pe el").
  String get it => plural ? (g == 'pm' ? 'ei' : 'ele') : (fem ? 'ea' : 'el');
}

/// The genitive of a counter where staff stand (GEN-099), which "în
/// spatele" takes: the noun after "unei" or "unui" ("unei **tejghele de
/// bar**"), the definite form ("**tejghelei de bar**") and the definite
/// plural, for a rule line ("**tejghelelor de bar**"). The owner, 2026-12-11,
/// night, by multiple choice (batch 8): "în spatele tejghelei" everywhere,
/// statements and card ("după tejghea" until then). Agent draft (TODO 142).
const Map<String, (String, String, String)> roBehindGenitives =
    <String, (String, String, String)>{
      'till counter': (
        'tejghele de vânzare',
        'tejghelei de vânzare',
        'tejghelelor de vânzare',
      ),
      'bar counter': ('tejghele de bar', 'tejghelei de bar', 'tejghelelor de bar'),
      'coffee bar': (
        'tejghele cu espressor',
        'tejghelei cu espressor',
        'tejghelelor cu espressor',
      ),
      'shop counter': ('case de marcat', 'casei de marcat', 'caselor de marcat'),
      'reception desk': (
        'birou de recepție',
        'biroului de recepție',
        'birourilor de recepție',
      ),
      'bank teller counter': (
        'ghișeu de bancă',
        'ghișeului de bancă',
        'ghișeelor de bancă',
      ),
      'corner cafe counter': (
        'bar de colț',
        'barului de colț',
        'barurilor de colț',
      ),
    };

/// An area: the name on its tab, the preposition a sentence uses, the
/// words between the preposition and the bold name (often none), and the
/// name as the sentence has it: "în **bucătărie**", "în sala de
/// **ședințe**", "printre **pini**".
class RoArea {
  const RoArea(this.tab, this.prep, this.bold, [this.between = '', this.after = '']);
  final String tab;
  final String prep;
  final String bold;
  final String between;

  /// The words after the bold name, if any: "în **curtea** din spate"
  /// (since 2026-12-06: the bold word is the tab's word).
  final String after;

  /// The words after the preposition, without marks: "curtea din spate".
  String get words => <String>[
    if (between.isNotEmpty) between,
    bold,
    if (after.isNotEmpty) after,
  ].join(' ');

  /// "în **bucătărie**", with [prep] written by [say] (a link or the
  /// plain word) and the bold name by [mark] (a link to the area, owner,
  /// 2026-12-07, problem 111), or as it is.
  String phrase(
    String Function(String prep) say, [
    String Function(String name)? mark,
  ]) =>
      '${say(prep)} ${between.isEmpty ? '' : '$between '}'
      '**${mark == null ? bold : mark(bold)}**'
      '${after.isEmpty ? '' : ' $after'}';
}

/// What a case can be about: a noun, its genitive, the form after a
/// preposition that takes no article ("pentru portofel", but "pentru
/// ghemul de lână"), what happened to it ("pierdut"), agreed with it, and
/// what the one who shares its area did ("a găsit"; the detective's
/// "furat" and "a luat" until 2026-12-07, owner, problems 109 and 110).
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

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"): 'p'
/// for a feminine or neuter noun ("scaune", "scaunele"), 'pm' for a
/// masculine one ("porci", "porcii"); bare after a preposition when it
/// stands alone ("în afară de scaune"), with the article when words follow
/// it ("pe mesele lungi"). A mass noun keeps its singular.
const Map<String, RoNoun> roPlurals = <String, RoNoun>{
  'air mattress': RoNoun('p', 'saltele gonflabile', 'saltelele gonflabile'),
  'anchor winch': RoNoun('p', 'ancore', 'ancorele'),
  'armchair': RoNoun('p', 'fotolii', 'fotoliile'),
  'ball basket': RoNoun('p', 'coșuri de mingi', 'coșurile de mingi'),
  'bank teller counter': RoNoun('p', 'ghișee de bancă', 'ghișeele de bancă'),
  'bathtub': RoNoun('p', 'căzi', 'căzile'),
  'beach ball': RoNoun('p', 'mingi de plajă', 'mingile de plajă'),
  'beach grass': RoNoun('p', 'smocuri de iarbă de dune', 'smocurile de iarbă de dune'),
  'bed': RoNoun('p', 'paturi', 'paturile'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': RoNoun('p', 'bănci de grădină', 'băncile de grădină'),
  'bicycle': RoNoun('p', 'biciclete', 'bicicletele'),
  'bin': RoNoun('p', 'pubele', 'pubelele'),
  'blackboard': RoNoun('p', 'table', 'tablele'),
  'boat': RoNoun('p', 'bărci', 'bărcile'),
  'bookcase': RoNoun('p', 'biblioteci înalte', 'bibliotecile înalte'),
  'bookshelf': RoNoun('p', 'etajere mici de cărți', 'etajerele mici de cărți'),
  'bread oven': RoNoun('p', 'cuptoare de pâine', 'cuptoarele de pâine'),
  'bread rack': RoNoun('p', 'rafturi de pâine', 'rafturile de pâine'),
  'bunk berth': RoNoun('p', 'paturi suprapuse', 'paturile suprapuse'),
  'bus': RoNoun('p', 'autobuze', 'autobuzele'),
  'bush': RoNoun('p', 'tufișuri cu bobițe', 'tufișurile cu bobițe'),
  'canoe': RoNoun('p', 'canoe', 'canoele'),
  'car': RoNoun('p', 'mașini', 'mașinile'),
  'cardboard box': RoNoun('p', 'cutii de carton', 'cutiile de carton'),
  'cargo net': RoNoun('p', 'plase de marfă', 'plasele de marfă'),
  'cart': RoNoun('p', 'cărucioare', 'cărucioarele'),
  'chimney': RoNoun('p', 'hornuri', 'hornurile'),
  'clothes rack': RoNoun('p', 'cuiere', 'cuierele'),
  'corner bench': RoNoun('p', 'bănci de colț', 'băncile de colț'),
  'corner cafe counter': RoNoun('p', 'baruri de colț', 'barurile de colț'),
  'kitchen corner counter': RoNoun('p', 'tejghele de bucătărie', 'tejghelele de bucătărie'),
  'corner desk': RoNoun('p', 'birouri de colț', 'birourile de colț'),
  'corner sofa': RoNoun('p', 'colțare', 'colțarele'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': RoNoun(
    'p',
    'tejghele de vânzare',
    'tejghelele de vânzare',
  ),
  'cow': RoNoun('p', 'vaci', 'vacile'),
  'crate': RoNoun('p', 'lăzi', 'lăzile'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': RoNoun('p', 'pupitre', 'pupitrele'),
  'driver seat': RoNoun('p', 'scaune de mecanic', 'scaunele de mecanic'),
  'duck': RoNoun('p', 'rațe', 'rațele'),
  'flower bed': RoNoun('p', 'straturi de flori', 'straturile de flori'),
  'flower stall': RoNoun('p', 'tarabe cu flori', 'tarabele cu flori'),
  'food bowl': RoNoun('p', 'castroane', 'castroanele'),
  'fountain': RoNoun('p', 'fântâni', 'fântânile'),
  'haystack': RoNoun('p', 'clăi de fân', 'clăile de fân'),
  'hedge': RoNoun('p', 'garduri vii', 'gardurile vii'),
  'kiosk': RoNoun('p', 'chioșcuri', 'chioșcurile'),
  'kitchen worktop': RoNoun('p', 'blaturi', 'blaturile'),
  'ladder': RoNoun('p', 'scări', 'scările'),
  'street lamp': RoNoun('p', 'lămpi stradale', 'lămpile stradale'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': RoNoun('p', 'lampadare', 'lampadarele'),
  'plank bridge': RoNoun('p', 'punți', 'punțile'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "de parc": it reads as the stream's "pârâu" (GEN-069).
  'park bench': RoNoun('p', 'bănci cu șipci', 'băncile cu șipci'),
  'waterfall': RoNoun('p', 'cascade', 'cascadele'),
  'bamboo': RoNoun('p', 'tufe de bambus', 'tufele de bambus'),
  'long desk': RoNoun('p', 'birouri lungi', 'birourile lungi'),
  'fallen pillar': RoNoun('p', 'coloane căzute', 'coloanele căzute'),
  'lifeboat': RoNoun('p', 'bărci de salvare', 'bărcile de salvare'),
  'reading lamp': RoNoun('p', 'veioze', 'veiozele'),
  'candle': RoNoun('p', 'lumânări', 'lumânările'),
  'long bench': RoNoun('p', 'bănci lungi', 'băncile lungi'),
  'long sofa': RoNoun('p', 'canapele lungi', 'canapelele lungi'),
  'long table': RoNoun('p', 'mese lungi', 'mesele lungi'),
  'mat': RoNoun('p', 'saltele de gimnastică', 'saltelele de gimnastică'),
  'palm': RoNoun('pm', 'palmieri', 'palmierii'),
  'pastry case': RoNoun('p', 'vitrine cu prăjituri', 'vitrinele cu prăjituri'),
  'pig': RoNoun('pm', 'porci', 'porcii'),
  'plant': RoNoun('p', 'plante în ghivece', 'plantele în ghivece'),
  'planter': RoNoun('p', 'jardiniere', 'jardinierele'),
  'reeds': RoNoun('p', 'stufărișuri', 'stufărișurile'),
  'rock pool': RoNoun('p', 'ochiuri de apă', 'ochiurile de apă'),
  'flower bush': RoNoun('p', 'tufe cu flori', 'tufele cu flori'),
  'safe': RoNoun('p', 'seifuri', 'seifurile'),
  'scratching post': RoNoun('pm', 'stâlpi de zgâriat', 'stâlpii de zgâriat'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': RoNoun('p', 'banchete de tren', 'banchetele de tren'),
  'seat pair table': RoNoun('p', 'banchete cu măsuță', 'banchetele cu măsuță'),
  'seesaw': RoNoun('p', 'balansoare', 'balansoarele'),
  'service desk': RoNoun('p', 'ghișee', 'ghișeele'),
  'canteen counter': RoNoun('p', 'tejghele de servire', 'tejghelele de servire'),
  'shelf': RoNoun('p', 'rafturi', 'rafturile'),
  'ship wheel': RoNoun('p', 'timone', 'timonele'),
  'shop counter': RoNoun('p', 'case de marcat', 'casele de marcat'),
  'skylight': RoNoun('p', 'lucarne', 'lucarnele'),
  'sledge': RoNoun('p', 'săniuțe', 'săniuțele'),
  'ski chair': RoNoun('p', 'scaune de telescaun', 'scaunele de telescaun'),
  'pylon': RoNoun('p', 'stâlpi de telescaun', 'stâlpii de telescaun'),
  'sleigh': RoNoun('p', 'sănii', 'săniile'),
  'slide': RoNoun('p', 'tobogane', 'toboganele'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': RoNoun(
    'p',
    'canapele de două locuri',
    'canapelele de două locuri',
  ),
  'stool': RoNoun('p', 'taburete', 'taburetele'),
  'swim ring': RoNoun('pm', 'colaci de înot', 'colacii de înot'),
  'swing': RoNoun('p', 'leagăne', 'leagănele'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': RoNoun('p', 'mese mici', 'mesele mici'),
  'toboggan': RoNoun('p', 'sănii de lemn', 'săniile de lemn'),
  'tool bench': RoNoun('p', 'bancuri de scule', 'bancurile de scule'),
  'trough': RoNoun('p', 'troace', 'troacele'),
  'trunk': RoNoun('p', 'cufere', 'cuferele'),
  'umbrella': RoNoun('p', 'umbrele', 'umbrelele'),
  'vanity unit': RoNoun('p', 'dulapuri cu chiuvetă', 'dulapurile cu chiuvetă'),
  'volleyball net': RoNoun('p', 'fileuri de volei', 'fileurile de volei'),
  'wagon': RoNoun('p', 'căruțe', 'căruțele'),
  'wardrobe': RoNoun('p', 'șifoniere', 'șifonierele'),
  'washer': RoNoun('p', 'mașini de spălat', 'mașinile de spălat'),
  'washing line': RoNoun('p', 'frânghii de rufe', 'frânghiile de rufe'),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': RoNoun('p', 'mese de restaurant', 'mesele de restaurant'),
  'trunk stack': RoNoun('p', 'stive de cufere', 'stivele de cufere'),
  'bar counter': RoNoun('p', 'tejghele de bar', 'tejghelele de bar'),
  'pool table': RoNoun('p', 'mese de biliard', 'mesele de biliard'),
  'serving trolley': RoNoun('p', 'cărucioare de servire', 'cărucioarele de servire'),
  'coal heap': RoNoun('p', 'grămezi de cărbune', 'grămezile de cărbune'),
  'diving board': RoNoun('p', 'trambuline', 'trambulinele'),
  'lane rope': RoNoun('p', 'frânghii de culoar', 'frânghiile de culoar'),
  'reception desk': RoNoun('p', 'birouri de recepție', 'birourile de recepție'),
};

const Map<String, RoNoun> roObjects = <String, RoNoun>{
  'bed': RoNoun('n', 'pat', 'patul'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': RoNoun('n', 'covor rotund', 'covorul rotund'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': RoNoun('f', 'masă mică', 'masa mică'),
  'shelf': RoNoun('n', 'raft', 'raftul'),
  // "Potted plant" in every language (owner, 2026-12-03, problem 49: the
  // fir tree is a plant too).
  // owner, 2026-12-06 (review walkthrough): "în ghiveci" (was "de ghiveci").
  'plant': RoNoun('f', 'plantă în ghiveci', 'planta în ghiveci'),
  'tree': RoNoun('m', 'copac', 'copacul'),
  'car': RoNoun('f', 'mașină', 'mașina'),
  'long table': RoNoun('f', 'masă lungă', 'masa lungă'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': RoNoun('f', 'tejghea de vânzare', 'tejgheaua de vânzare'),
  // "de bucătărie", as the English gained "kitchen" (owner, 2026-12-12, the
  // gameplay audit C-34: three "colț" names in one case until then).
  'kitchen corner counter': RoNoun('f', 'tejghea de bucătărie', 'tejgheaua de bucătărie'),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, flower bush / berry bush; GEN-069). The owner's own Romanian words.
  // "bibliotecă înaltă": the owner's word (2026-12-07, problem 112: the
  // bookcase is drawn standing up; "bibliotecă lată" from 2026-12-06,
  // review walkthrough), the overlap with the schools' Library
  // "Bibliotecă" allowed (TODO 261).
  'bookcase': RoNoun('f', 'bibliotecă înaltă', 'biblioteca înaltă'),
  'hedge': RoNoun('n', 'gard viu', 'gardul viu'),
  'corner sofa': RoNoun('n', 'colțar', 'colțarul'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': RoNoun('f', 'canapea de două locuri', 'canapeaua de două locuri'),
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
  'flower bush': RoNoun('f', 'tufă cu flori', 'tufa cu flori'),
  'apple tree': RoNoun('m', 'măr', 'mărul'),
  'crate': RoNoun('f', 'ladă', 'lada'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("coș" in "coș de gunoi", beside the basket).
  'bin': RoNoun('f', 'pubelă', 'pubela'),
  'paint pot': RoNoun('f', 'cutie de vopsea', 'cutia de vopsea'),
  'towel': RoNoun('n', 'prosop', 'prosopul'),
  'boat': RoNoun('f', 'barcă', 'barca'),
  'sunbed': RoNoun('n', 'șezlong', 'șezlongul'),
  'umbrella': RoNoun('f', 'umbrelă', 'umbrela'),
  'palm': RoNoun('m', 'palmier', 'palmierul'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': RoNoun('m', 'bolovan mic', 'bolovanul mic'),
  'big rock': RoNoun('m', 'bolovan mare', 'bolovanul mare'),
  'canoe': RoNoun('f', 'canoe', 'canoea'),
  'raft': RoNoun('f', 'plută', 'pluta'),
  'volleyball net': RoNoun('n', 'fileu de volei', 'fileul de volei'),
  'surfboard': RoNoun('f', 'placă de surf', 'placa de surf'),
  'air mattress': RoNoun('f', 'saltea gonflabilă', 'salteaua gonflabilă'),
  'beach ball': RoNoun('f', 'minge de plajă', 'mingea de plajă'),
  'swim ring': RoNoun('m', 'colac de înot', 'colacul de înot'),
  'dune': RoNoun('f', 'dună', 'duna'),
  // owner, 2026-12-06 (review walkthrough): "bobițe" (was "boabe").
  'bush': RoNoun('n', 'tufiș cu bobițe', 'tufișul cu bobițe'),
  'log': RoNoun('m', 'buștean', 'bușteanul'),
  'footbridge': RoNoun('n', 'podeț', 'podețul'),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': RoNoun('f', 'punte', 'puntea'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "de parc": it reads as the stream's "pârâu" (GEN-069).
  'park bench': RoNoun('f', 'bancă cu șipci', 'banca cu șipci'),
  'waterfall': RoNoun('f', 'cascadă', 'cascada'),
  'bamboo': RoNoun('f', 'tufă de bambus', 'tufa de bambus'),
  'long desk': RoNoun('n', 'birou lung', 'biroul lung'),
  'fallen pillar': RoNoun('f', 'coloană căzută', 'coloana căzută'),
  'fallen tree': RoNoun('m', 'copac căzut', 'copacul căzut'),
  // One clump of reeds is one object: a singular noun.
  'reeds': RoNoun('n', 'stufăriș', 'stufărișul'),
  'pine tree': RoNoun('m', 'pin', 'pinul'),
  'duck': RoNoun('f', 'rață', 'rața'),
  'campfire': RoNoun('n', 'foc de tabără', 'focul de tabără'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': RoNoun('f', 'bancă de grădină', 'banca de grădină'),
  // A lamp post, as English "street lamp" (2026-12-06); "lampă" alone
  // until then reads as a lamp indoors. As "ceas stradal".
  'street lamp': RoNoun('f', 'lampă stradală', 'lampa stradală'),
  'display case': RoNoun('f', 'vitrină', 'vitrina'),
  'service desk': RoNoun('n', 'ghișeu', 'ghișeul'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("raft" in "raft mic de cărți").
  'bookshelf': RoNoun('f', 'etajeră mică de cărți', 'etajera mică de cărți'),
  // Problem 80 (owner, 2026-12-04, "Rename the object"): the Kitchen keeps
  // its name.
  'kitchen worktop': RoNoun('n', 'blat', 'blatul'),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': RoNoun('m', 'palet de marfă', 'paletul de marfă'),
  'cargo net': RoNoun('f', 'plasă de marfă', 'plasa de marfă'),
  'haystack': RoNoun('f', 'claie de fân', 'claia de fân'),
  'work table': RoNoun('f', 'masă de lucru', 'masa de lucru'),
  'rock pool': RoNoun('n', 'ochi de apă', 'ochiul de apă'),
  'beach grass': RoNoun('n', 'smoc de iarbă de dune', 'smocul de iarbă de dune'),
  'lane rope': RoNoun('f', 'frânghie de culoar', 'frânghia de culoar'),
  'ball basket': RoNoun('n', 'coș de mingi', 'coșul de mingi'),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': RoNoun('n', 'banc de scule', 'bancul de scule'),
  // "raft de jucării" (toy rack): the owner's word (2026-12-06, TODO 261:
  // "Toy rack" in every language), the overlap with the shelf "raft" allowed.
  'drying rack': RoNoun('n', 'raft de jucării', 'raftul de jucării'),
  // Gemini review + agent, 2026-12-06 (was "mal de zăpadă").
  'snow bank': RoNoun('n', 'morman de zăpadă', 'mormanul de zăpadă'),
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
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': RoNoun('n', 'pupitru', 'pupitrul'),
  // A thick gym mat is drawn, not a straw "rogojină" (problem 108,
  // 2026-12-05).
  'mat': RoNoun('f', 'saltea de gimnastică', 'salteaua de gimnastică'),
  'blackboard': RoNoun('f', 'tablă', 'tabla'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': RoNoun('f', 'banchetă de tren', 'bancheta de tren'),
  'trunk': RoNoun('n', 'cufăr', 'cufărul'),
  'suitcase': RoNoun('f', 'valiză', 'valiza'),
  'stove': RoNoun('f', 'sobă', 'soba'),
  'barrel': RoNoun('n', 'butoi', 'butoiul'),
  'lifeboat': RoNoun('f', 'barcă de salvare', 'barca de salvare'),
  // The Ship's deck things (owner, 2026-12-04: "frânghie" / "ancoră"); the
  // deck hatch, "trapă", in place of the rope since 2026-12-11 (agent
  // draft, TODO 142).
  'deck hatch': RoNoun('f', 'trapă', 'trapa'),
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
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). The small lamp on a side table is the
  // "veioză" (English "reading lamp"), which holds no other object's name
  // (GEN-069); the street lamp stays the "lampă stradală".
  'floor lamp': RoNoun('n', 'lampadar', 'lampadarul'),
  'reading lamp': RoNoun('f', 'veioză', 'veioza'),
  'candle': RoNoun('f', 'lumânare', 'lumânarea'),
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
  // owner, 2026-12-06 (review walkthrough): "pat suprapus" (was "cușetă").
  'bunk berth': RoNoun('n', 'pat suprapus', 'patul suprapus'),
  'seat pair table': RoNoun('f', 'banchetă cu măsuță', 'bancheta cu măsuță'),
  'luggage rack': RoNoun('n', 'raft de bagaje', 'raftul de bagaje'),
  'dining table': RoNoun('f', 'masă de restaurant', 'masa de restaurant'),
  'reception desk': RoNoun('n', 'birou de recepție', 'biroul de recepție'),
  'feed bin': RoNoun('f', 'ladă cu nutreț', 'lada cu nutreț'),
  'toboggan': RoNoun('f', 'sanie de lemn', 'sania de lemn'),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142).
  'trunk stack': RoNoun('f', 'stivă de cufere', 'stiva de cufere'),
  // owner, 2026-12-06 (review walkthrough): no "grămadă de".
  'mail sacks': RoNoun('pm', 'saci poștali', 'sacii poștali'),
  'bar counter': RoNoun('f', 'tejghea de bar', 'tejgheaua de bar'),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'shop counter': RoNoun('f', 'casă de marcat', 'casa de marcat'),
  'praline counter': RoNoun('f', 'tejghea cu praline', 'tejgheaua cu praline'),
  // A counter with the espresso machine on it, two squares long, not the
  // machine alone ("espressor" until problem 108, 2026-12-05).
  'coffee bar': RoNoun('f', 'tejghea cu espressor', 'tejgheaua cu espressor'),
  'toy counter': RoNoun('f', 'tejghea cu ursuleți', 'tejgheaua cu ursuleți'),
  // Gemini review + agent, 2026-12-06 (was "galantar cu prăjituri").
  'pastry case': RoNoun('f', 'vitrină cu prăjituri', 'vitrina cu prăjituri'),
  'canteen counter': RoNoun('f', 'tejghea de servire', 'tejgheaua de servire'),
  // "ghișeu de bancă": the owner's word (2026-12-06, TODO 261), the overlap
  // with the bench "bancă", the counter "ghișeu" and the Bank allowed.
  'bank teller counter': RoNoun('n', 'ghișeu de bancă', 'ghișeul de bancă'),
  'vanity unit': RoNoun('n', 'dulap cu chiuvetă', 'dulapul cu chiuvetă'),
  'larder shelves': RoNoun('f', 'etajeră cu borcane', 'etajera cu borcane'),
  'wrapping table': RoNoun('n', 'banc de ambalat', 'bancul de ambalat'),
  'corner cafe counter': RoNoun('n', 'bar de colț', 'barul de colț'),
  'chocolate fountain': RoNoun('f', 'fântână de ciocolată', 'fântâna de ciocolată'),
  'sweet jar shelf': RoNoun('f', 'etajeră cu bomboane', 'etajera cu bomboane'),
  // "saci de cafea": the owner's word (2026-12-06, TODO 261), the overlap
  // with Winter City's "Cafenea" allowed.
  'coffee sacks': RoNoun('pm', 'saci de cafea', 'sacii de cafea'),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "platou cu tort" until then).
  'cake stand': RoNoun('n', 'tort', 'tortul'),
  'toy shelf': RoNoun('f', 'etajeră cu ursuleți', 'etajera cu ursuleți'),
  'bread oven': RoNoun('n', 'cuptor de pâine', 'cuptorul de pâine'),
  'bread rack': RoNoun('n', 'raft de pâine', 'raftul de pâine'),
  'flower stall': RoNoun('f', 'tarabă cu flori', 'taraba cu flori'),
  'spice sacks': RoNoun('f', 'grămadă de saci cu condimente', 'grămada de saci cu condimente'),
  'safe': RoNoun('n', 'seif', 'seiful'),
  'ship wheel': RoNoun('f', 'timonă', 'timona'),
  'deckchair': RoNoun('n', 'fotoliu de plajă', 'fotoliul de plajă'),
  // "scaun pliant": the owner's word (2026-12-06, TODO 261), the overlap
  // with the chair "scaun" allowed.
  'camp chair': RoNoun('n', 'scaun pliant', 'scaunul pliant'),
  'saddle rack': RoNoun('n', 'suport de șa', 'suportul de șa'),
  'washstand': RoNoun('n', 'lavoar', 'lavoarul'),
  'serving trolley': RoNoun('n', 'cărucior de servire', 'căruciorul de servire'),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142).
  'control desk': RoNoun('n', 'pupitru de comandă', 'pupitrul de comandă'),
  'driver seat': RoNoun('n', 'scaun de mecanic', 'scaunul de mecanic'),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  'train nose': RoNoun('n', 'bot de tren', 'botul trenului'),
  'control console': RoNoun('f', 'consolă de comandă', 'consola de comandă'),
  // 2026-12-02, the new places' objects (draft, TODO 142).
  'barrier': RoNoun('f', 'barieră', 'bariera'),
  'basket': RoNoun('m', 'coș', 'coșul'),
  // A clock on a post in the Clock Square (owner, 2026-12-05, problem 103;
  // "ceas de perete", a wall clock, until then).
  'clock': RoNoun('n', 'ceas stradal', 'ceasul stradal'),
  'planter': RoNoun('f', 'jardinieră', 'jardiniera'),
  // Drawn as a chair lift (owner, 2026-12-04: "Approve all"); the area
  // "Ski Lift" is the Stație, so the name is free.
  'ski lift': RoNoun('n', 'telescaun', 'telescaunul'),
  // The lift of concept C (GEN-103, 2026-12-13; agent draft, TODO 142).
  'pylon': RoNoun('m', 'stâlp de telescaun', 'stâlpul de telescaun'),
  'ski chair': RoNoun('n', 'scaun de telescaun', 'scaunul de telescaun'),
  'ski rack': RoNoun('n', 'suport de schiuri', 'suportul de schiuri'),
  // Three stone steps are drawn: "trepte", a plural noun (owner's ruling of
  // 2026-12-06 on the name review: "scăriță" read as a small ladder, and
  // the ladder "scară" stands in the Flats too).
  'steps': RoNoun('p', 'trepte', 'treptele'),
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
// 2026-12-04, "Approve all"; the Bank is "Bancă" again since 2026-12-06, the
// owner's one exception, below): Movile, Crâng, Vagon-bufet, Popas,
// Grădină (the Rose Garden), Montaj, Pădure (Pine Wood, Pine Forest),
// Palier, Trotuar, Alei, Stație, Țărm, Hangar (Hambar since 2026-12-05,
// problem 101), Balcon and Pantă replaced
// names that read as an object of the same place ("Trandafiri" and "tufă
// de trandafiri", "Bancă" and "bancă"). Mare / bolovan mare and Fânar /
// fân are listed in test/lang/area_names_test.dart.
const Map<String, RoArea> roAreas = <String, RoArea>{
  // home
  'Kitchen': RoArea('Bucătărie', 'în', 'bucătărie'),
  'Bedroom': RoArea('Dormitor', 'în', 'dormitor'),
  'Bathroom': RoArea('Baie', 'în', 'baie'),
  'Living Room': RoArea('Living', 'în', 'living'),
  'Hall': RoArea('Hol', 'pe', 'hol'),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': RoArea('Palier', 'pe', 'palier'),
  'Garden': RoArea('Grădină', 'în', 'grădină'),
  'Garage': RoArea('Garaj', 'în', 'garaj'),
  // beach
  'Sand': RoArea('Nisip', 'pe', 'nisip'),
  'Sea': RoArea('Mare', 'în', 'mare'),
  'Pier': RoArea('Ponton', 'pe', 'ponton'),
  'Cafe': RoArea('Cafenea', 'în', 'cafenea'),
  'Dunes': RoArea('Movile', 'printre', 'movile'),
  // The shore of the Beach: flat slabs, no cliffs ("Stânci" until the
  // owner's ruling of 2026-12-06 on the name review; English "Shore").
  // The Frozen Lake's Shore is "Țărm" too, in another place.
  'Rocks': RoArea('Țărm', 'pe', 'țărm'),
  // forest
  'Clearing': RoArea('Poiană', 'în', 'poiană'),
  // owner, 2026-12-06 (review walkthrough).
  'Pines': RoArea('Conifere', 'printre', 'conifere'),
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
  // In a park a path is an "alee"; a "potecă" is in the woods. The park's
  // Pond is an "Iaz", as the farm's, since 2026-12-06 (owner's ruling on
  // the name review: one English word, one word, and the Pond kept apart
  // from the Lake, "Lac"); "Lac" until then.
  'park|Path': RoArea('Alee', 'pe', 'alee'),
  'Cave': RoArea('Peșteră', 'în', 'peșteră'),
  // city
  'Street': RoArea('Stradă', 'pe', 'stradă'),
  'Shop': RoArea('Magazin', 'în', 'magazin'),
  'Square': RoArea('Piață', 'în', 'piață'),
  // "Bancă", though the bench is "bancă" too (owner, 2026-12-06: "Please use
  // Bancă for Bank, this i know for sure even though it is the same as Bench
  // in Romanian"; both AI reviews asked for it). The one exception to the
  // rule of problem 80: "în bancă" and "lângă o bancă" tell them apart.
  'Bank': RoArea('Bancă', 'în', 'bancă'),
  'Park': RoArea('Parc', 'în', 'parc'),
  // farm
  'Barn': RoArea('Hambar', 'în', 'hambar'),
  'Field': RoArea('Câmp', 'pe', 'câmp'),
  'Yard': RoArea('Curte', 'în', 'curte'),
  'House': RoArea('Casă', 'în', 'casă'),
  'Pond': RoArea('Iaz', 'pe', 'iaz'),
  // The stream (GEN-094, 2026-12-11; agent draft).
  'Stream': RoArea('Pârâu', 'în', 'pârâu'),
  'Orchard': RoArea('Livadă', 'în', 'livadă'),
  // school
  'Classroom': RoArea('Clasă', 'în', 'clasă'),
  'Library': RoArea('Bibliotecă', 'în', 'bibliotecă'),
  // The whole name on the tab (owner, 2026-12-08, the walkthrough of the
  // open rows, row 3; "Sală sport", a cut tab, from 2026-12-06 until
  // then). The sentence unchanged.
  'Gym': RoArea('Sală de sport', 'în', 'sala de sport'),
  // The school's Hall is its assembly hall (owner's ruling of 2026-12-06
  // on the name review, by the drawing: rows of long benches in both
  // schools, the piano in the Christmas one), as Spanish "Salón" and
  // Portuguese "Salão"; "Hol" until then. One word for both schools.
  'school|Hall': RoArea('Sală festivă', 'în', 'sala festivă'),
  'school_xmas|Hall': RoArea('Sală festivă', 'în', 'sala festivă'),
  'Canteen': RoArea('Cantină', 'în', 'cantină'),
  // train
  'Engine': RoArea('Locomotivă', 'în', 'locomotivă'),
  // "în", as the Second Class (2026-12-12).
  'First Class': RoArea('Clasa întâi', 'în', 'clasa întâi'),
  // "în clasa a doua": "la" read as school year two (owner, 2026-12-12,
  // the gameplay audit C-36).
  'Second Class': RoArea('Clasa a doua', 'în', 'clasa a doua'),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  '1st Class': RoArea('Clasa întâi', 'la', 'clasa întâi'),
  '2nd Class': RoArea('Clasa a doua', 'la', 'clasa a doua'),
  'Buffet': RoArea('Vagon-bar', 'în', 'vagonul-bar'),
  'Baggage Van': RoArea('Furgon', 'în', 'furgon'),
  'Ticket Hall': RoArea('Casa de bilete', 'la', 'casa de bilete'),
  // An indefinite tab as "Sală festivă" (owner, 2026-12-12, the gameplay
  // audit C-37; "Sala de așteptare" until then).
  'Waiting Room': RoArea('Sală de așteptare', 'în', 'sala de așteptare'),
  'Station Cafe': RoArea('Bufetul gării', 'la', 'bufetul gării'),
  'Parcels': RoArea('Coletărie', 'la', 'coletărie'),
  'Cloakroom': RoArea('Garderobă', 'la', 'garderobă'),
  // "la peronul 2" (2026-12-12, an agent draft after the owner's "at
  // Platform 2"; "pe" until then).
  'Platform 1': RoArea('Peron 1', 'la', 'peronul 1'),
  'Platform 2': RoArea('Peron 2', 'la', 'peronul 2'),
  'Platform 3': RoArea('Peron 3', 'la', 'peronul 3'),
  'Forecourt': RoArea('Piața gării', 'în', 'piața gării'),
  'Dining Car': RoArea('Vagon-bufet', 'în', 'vagonul-bufet'),
  // owner, 2026-12-06 (review walkthrough): short tabs. The sentence says
  // the tab (owner, 2026-12-12, the gameplay audit C-29: "în vagonul de
  // dormit" until then, which a player could not find on the board).
  'Sleeper': RoArea('Cușete', 'în', 'cușete'),
  'Luggage Car': RoArea('Vagon bagaje', 'în', 'vagonul de bagaje'),
  // ship
  'Deck': RoArea('Punte', 'pe', 'punte'),
  'Bridge': RoArea('Timonerie', 'în', 'timonerie'),
  'Galley': RoArea('Cambuză', 'în', 'cambuză'),
  'Hold': RoArea('Cală', 'în', 'cală'),
  'Bow': RoArea('Provă', 'la', 'provă'),
  // camp
  'Fire Ring': RoArea('Vatră', 'la', 'vatră'),
  // owner, 2026-12-06 (review walkthrough).
  'Tents': RoArea('Camping', 'în', 'camping'),
  'Woods': RoArea('Pădure', 'în', 'pădure'),
  // hotel
  // owner, 2026-12-06 (review walkthrough).
  'Lobby': RoArea('Hol', 'pe', 'hol'),
  'Suite': RoArea('Apartament', 'în', 'apartament'),
  // "Pod" also reads as "bridge" (owner, 2026-12-05, problem 108).
  'Attic': RoArea('Mansardă', 'în', 'mansardă'),
  'Bar': RoArea('Bar', 'la', 'bar'),
  'Pool': RoArea('Piscină', 'în', 'piscină'),
  // park
  'Lawn': RoArea('Peluză', 'pe', 'peluză'),
  'Playground': RoArea('Loc de joacă', 'la', 'locul de joacă'),
  'Rose Garden': RoArea('Grădină', 'în', 'grădină'),
  // museum
  'Gallery': RoArea('Galerie', 'în', 'galerie'),
  'Dino Room': RoArea('Sală cu dinozauri', 'în', 'sala cu dinozauri'),
  'Gift Shop': RoArea('Magazin de suveniruri', 'în', 'magazinul de suveniruri'),
  // cabin
  'Parlour': RoArea('Salon', 'în', 'salon'),
  'Pantry': RoArea('Cămară', 'în', 'cămară'),
  'Porch': RoArea('Verandă', 'pe', 'verandă'),
  // Tab "Curte" (was "Curte înzăpezită"): ChatGPT + Gemini review, 2026-12-06;
  // "în curte" in sentences too: owner, 2026-12-06 (review walkthrough).
  'Snowy Yard': RoArea('Curte', 'în', 'curte'),
  // workshop
  // "Atelier de jucării" (owner, 2026-12-06, TODO 261; "Montaj" until then),
  // the overlap with the "raft de jucării" allowed.
  'Toy Bench': RoArea('Atelier de jucării', 'în', 'atelierul de jucării'),
  // Kept (owner, 2026-12-08, row 29: "Atelier de pictură" not taken).
  // An art room, not a paint shop (owner, 2026-12-12, the gameplay audit
  // C-32; "Vopsitorie" until then).
  'Paint Room': RoArea('Atelier de pictură', 'în', 'atelierul de pictură'),
  // The room's name, not its work (problem 123, 2026-12-07; "la
  // împachetare" until then).
  'Wrapping Room': RoArea('Cameră de împachetat', 'în', 'camera de împachetat'),
  'Store Room': RoArea('Magazie', 'în', 'magazie'),
  'Mail Room': RoArea('Cameră cu scrisori', 'în', 'camera cu scrisori'),
  'Break Room': RoArea('Cameră de odihnă', 'în', 'camera de odihnă'),
  'Loading Bay': RoArea('Rampă', 'pe', 'rampă'),
  // stable
  'Stalls': RoArea('Boxe', 'în', 'boxe'),
  'Hay Loft': RoArea('Fânar', 'în', 'fânar'),
  'Tack Room': RoArea('Șelărie', 'în', 'șelărie'),
  'Sleigh Shed': RoArea('Șopron', 'în', 'șopron'),
  'Paddock': RoArea('Țarc', 'în', 'țarc'),
  'Frozen Pond': RoArea('Iaz înghețat', 'pe', 'iazul înghețat'),
  'Frozen Stream': RoArea('Pârâu înghețat', 'pe', 'pârâul înghețat'),
  'Pine Wood': RoArea('Pădure', 'în', 'pădure'),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': RoArea('Peron', 'pe', 'peron'),
  'Meadow': RoArea('Pajiște', 'pe', 'pajiște'),
  // village
  'Market': RoArea('Târg', 'la', 'târg'),
  'Bakery': RoArea('Brutărie', 'în', 'brutărie'),
  'Post Office': RoArea('Poștă', 'la', 'poștă'),
  'Ice Rink': RoArea('Patinoar', 'pe', 'patinoar'),
  'Snowy Lane': RoArea('Uliță', 'pe', 'uliță'),
  'Inn': RoArea('Han', 'la', 'han'),
  // office
  'Open Office': RoArea('Birouri', 'la', 'birouri'),
  'Meeting Room': RoArea('Sală de ședințe', 'în', 'sala de ședințe'),
  'Server Room': RoArea('Cameră cu servere', 'în', 'camera cu servere'),
  'Reception': RoArea('Recepție', 'la', 'recepție'),
  'Lounge': RoArea('Salon', 'în', 'salon'),
  // A room with a copier, not a printing house ("Tipografie" until the
  // owner's ruling of 2026-12-06 on the name review).
  'Print Room': RoArea('Cameră de copiere', 'în', 'camera de copiere'),
  // police
  'Front Desk': RoArea('Ghișeu', 'la', 'ghișeu'),
  'Detectives': RoArea('Detectivi', 'la', 'detectivi'),
  'Cells': RoArea('Celule', 'în', 'celule'),
  'Interview Room': RoArea('Sală de audieri', 'în', 'sala de audieri'),
  'Evidence Room': RoArea('Cameră cu probe', 'în', 'camera cu probe'),
  'Car Park': RoArea('Parcare', 'în', 'parcare'),
  // arena
  'Stage': RoArea('Scenă', 'pe', 'scenă'),
  'Stands': RoArea('Tribune', 'în', 'tribune'),
  'Backstage': RoArea('Culise', 'în', 'culise'),
  'Practice Room': RoArea('Sală de antrenament', 'în', 'sala de antrenament'),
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
  // The flowers in the name (owner, 2026-12-08, the walkthrough of the open
  // rows, row 27; "Alei", "pe alei" until then). Shares "flori" with the
  // flower bed and the flower stall: approved overlaps in
  // test/lang/area_names_test.dart.
  'Flower Rows': RoArea('Alei cu flori', 'pe', 'aleile cu flori'),
  'Greenhouse': RoArea('Seră', 'în', 'seră'),
  // "în grădina cu lalele", not "printre lalele", which would say the very
  // square of the drawn flowers (owner, 2026-12-05, problem 88; GEN-076).
  'Tulip Beds': RoArea('Grădină cu lalele', 'în', 'grădina cu lalele'),
  'Tea Garden': RoArea('Ceainărie', 'în', 'ceainărie'),
  'Potting Shed': RoArea('Magazie', 'în', 'magazie'),
  'Canal Side': RoArea('Mal', 'pe', 'mal'),
  'Canal': RoArea('Canal', 'pe', 'canal'),
  // festival
  'Main Stage': RoArea('Scena mare', 'pe', 'scena mare'),
  'Crowd Field': RoArea('Public', 'printre', 'public', 'cei din'),
  'Food Court': RoArea('Gustări', 'în', 'gustări', 'zona de'),
  'Campsite': RoArea('Camping', 'în', 'camping'),
  'Chill-Out Tent': RoArea('Cort de relaxare', 'în', 'cortul de relaxare'),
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
  'Spice Lane': RoArea('Uliță cu mirodenii', 'pe', 'ulița cu mirodenii'),
  'Carpet Shop': RoArea('Prăvălie cu covoare', 'în', 'prăvălia cu covoare'),
  'Tea House': RoArea('Ceainărie', 'în', 'ceainărie'),
  'Lamp Shop': RoArea('Prăvălie cu lămpi', 'în', 'prăvălia cu lămpi'),
  'Old Gate': RoArea('Poarta veche', 'la', 'poarta veche'),
  // india
  'Main Road': RoArea('Drumul mare', 'pe', 'drumul mare'),
  'Tea Stall': RoArea('Tarabă cu ceai', 'la', 'taraba cu ceai'),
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
  // The tab says what the sentence says (owner, 2026-12-08, the walkthrough
  // of the open rows, row 6; "Târg festiv" from 2026-12-06 until then).
  // The sentence unchanged.
  'Christmas Market': RoArea('Târg de Crăciun', 'la', 'târgul de Crăciun'),
  'Town Hall': RoArea('Primărie', 'în', 'primărie'),
  // Tab "Piață" (was "Piața ceasului"): ChatGPT + Gemini review, 2026-12-06.
  // The sentence says the tab (owner, 2026-12-12, the gameplay audit C-30;
  // "în piața ceasului" until then).
  'Clock Square': RoArea('Piață', 'în', 'piață'),
  'Toy Shop': RoArea('Magazin de jucării', 'în', 'magazinul de jucării'),
  'Chocolate Shop': RoArea('Ciocolaterie', 'în', 'ciocolaterie'),
  'Snowy Park': RoArea('Parc', 'în', 'parc'),
  'Chapel': RoArea('Capelă', 'în', 'capelă'),
  // wintercity
  'Skating Rink': RoArea('Patinoar', 'pe', 'patinoar'),
  'Tram Stop': RoArea('Stație', 'în', 'stație'),
  'Department Store': RoArea('Magazin', 'în', 'magazin'),
  'Avenue': RoArea('Bulevard', 'pe', 'bulevard'),
  'Coffee House': RoArea('Cafenea', 'în', 'cafenea'),
  // The owner's own name: owner, 2026-12-06 (review walkthrough).
  'Rooftop Garden': RoArea('Terasa de pe acoperiș', 'pe', 'terasa', '', 'de pe acoperiș'),
  'Station Hall': RoArea('Gară', 'în', 'gară'),
  // ski
  // The groomed run (GEN-103, 2026-12-13), the Slope's word until then.
  'Piste': RoArea('Pârtie', 'pe', 'pârtie'),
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
  // "Magazie": owner, 2026-12-06 (review walkthrough); "Hambar" (problem
  // 101, 2026-12-05) until then, a grain barn.
  'Boat House': RoArea('Magazie', 'în', 'magazie'),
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
  // The bold word is the tab's: "în **curtea** din spate" (owner's ruling
  // of 2026-12-06 on the name review; "în curtea din **spate**" until then).
  // The sentence says the tab, "în **curte**" (owner, 2026-12-12, the
  // gameplay audit C-31; "în **curtea** din spate" until then).
  'Back Yard': RoArea('Curte', 'în', 'curte'),
  // "în cafenea", not "în sala de cafenea" (owner, 2026-12-07, problem
  // 126: "Era în cafenea, nu în sala de cafenea"; the tab already is the
  // whole name, so a prefix read as a room inside a café).
  'Cafe Room': RoArea('Cafenea', 'în', 'cafenea'),
  'Carol Hall': RoArea('Sală de colinde', 'în', 'sala de colinde'),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony everywhere").
  'Balcony': RoArea('Balcon', 'pe', 'balcon'),
  'Pine Forest': RoArea('Pădure', 'în', 'pădure'),
  // The tab is the room's whole name, indefinite as "Bucătărie" and
  // "Grădină", the sentence the same words, all bold, as the Print Room's
  // (owner, 2026-12-07, problem 123: "Let's use 'camera de somn' because it
  // makes more sense than 'somn'"; the same day, every tab cut that way, in
  // every language). Until then the tab was the last word alone ("Somn",
  // "Lectură", "Joacă", "Lalele", "Colinde"...) and only it was bold.
  'Reading Nook': RoArea('Colț de lectură', 'în', 'colțul de lectură'),
  'Nap Room': RoArea('Cameră de somn', 'în', 'camera de somn'),
  'Play Room': RoArea('Cameră de joacă', 'în', 'camera de joacă'),
  'Roofs': RoArea('Acoperișuri', 'pe', 'acoperișuri'),
  'Sledge Hill': RoArea('Pantă', 'pe', 'pantă'),
  // As their tabs in sentences too (Gemini; owner, 2026-12-06 (review
  // walkthrough)): "în grădină", "pe peluză", "pe potecă".
  'Snowy Garden': RoArea('Grădină', 'în', 'grădină'),
  'Snowy Lawn': RoArea('Peluză', 'pe', 'peluză'),
  'Snowy Path': RoArea('Potecă', 'pe', 'potecă'),
};

// ---------------------------------------------------------------------
// Grids and places
// ---------------------------------------------------------------------

/// A grid's name is a label: "(Etaj)". A sentence says [roGridAt].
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
  // owner, 2026-12-06 (review walkthrough); kept on 2026-12-08 (owner, row
  // 4: "Orașul de sus" not taken), and the English became "Old Town".
  'Uptown': 'Centrul vechi',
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

/// Where in a grid, as a sentence says it: the preposition and the words
/// after it, no "grila" (owner, 2026-12-12, the gameplay audit C-33: "Era
/// pe grila Vagoanele din față." and "pe coloana 4 de pe grila Parter" read
/// oddly; now "Era în **vagoanele din față**." and "pe coloana 4 de la
/// parter"). Keyed as [roGrids]; an agent draft (TODO 142).
const Map<String, (String, String)> roGridAt = <String, (String, String)>{
  'Downstairs': ('la', 'parter'),
  'Upstairs': ('la', 'etaj'),
  'North Beach': ('pe', 'plaja de nord'),
  'South Beach': ('pe', 'plaja de sud'),
  'East Woods': ('în', 'pădurea de est'),
  'West Woods': ('în', 'pădurea de vest'),
  'Old Town': ('în', 'orașul vechi'),
  'New Town': ('în', 'orașul nou'),
  'Farmyard': ('în', 'curtea fermei'),
  'Fields': ('pe', 'câmpuri'),
  'Ground Floor': ('la', 'parter'),
  'First Floor': ('la', 'etajul 1'),
  'Front Cars': ('în', 'vagoanele din față'),
  'Rear Cars': ('în', 'vagoanele din spate'),
  'Upper Deck': ('pe', 'puntea de sus'),
  'Lower Deck': ('pe', 'puntea de jos'),
  'Lakeside': ('pe', 'malul lacului'),
  'Hillside': ('pe', 'deal'),
  'North Park': ('în', 'parcul de nord'),
  'South Park': ('în', 'parcul de sud'),
  'Toy Floor': ('în', 'sala jucăriilor'),
  'Packing Floor': ('în', 'sala de împachetat'),
  'Stalls': ('în', 'boxe'),
  'Paddock': ('în', 'țarc'),
  'Upper Village': ('în', 'satul de sus'),
  'Lower Village': ('în', 'satul de jos'),
  'Arena Floor': ('pe', 'parterul arenei'),
  'Upper Level': ('la', 'nivelul de sus'),
  'Lower Floors': ('la', 'etajele de jos'),
  'Upper Floors': ('la', 'etajele de sus'),
  'Left Bank': ('pe', 'malul stâng'),
  'Right Bank': ('pe', 'malul drept'),
  'Old Market': ('în', 'piața veche'),
  'New Market': ('în', 'piața nouă'),
  'Main Field': ('pe', 'câmpul mare'),
  'Far Field': ('pe', 'câmpul din spate'),
  'East Oasis': ('în', 'oaza de est'),
  'West Oasis': ('în', 'oaza de vest'),
  'North Bank': ('pe', 'malul de nord'),
  'South Bank': ('pe', 'malul de sud'),
  'Old Bazaar': ('în', 'bazarul vechi'),
  'New Bazaar': ('în', 'bazarul nou'),
  'North Side': ('în', 'partea de nord'),
  'South Side': ('în', 'partea de sud'),
  'Uptown': ('în', 'centrul vechi'),
  'Downtown': ('în', 'centru'),
  'Upper Slope': ('pe', 'pârtia de sus'),
  'Lower Slope': ('pe', 'pârtia de jos'),
  'North Shore': ('pe', 'malul de nord'),
  'South Shore': ('pe', 'malul de sud'),
  'Cabin': ('în', 'cabană'),
  'Yard': ('în', 'curte'),
  'Street': ('pe', 'stradă'),
  'Roofs': ('pe', 'acoperișuri'),
};

/// "din", "de pe", "de la": the preposition [prep] of [roGridAt] after a
/// line ("coloana 4 de la parter").
String roGridFrom(String prep) => switch (prep) {
  'în' => 'din',
  'pe' => 'de pe',
  _ => 'de la',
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
  // owner, 2026-12-06 (review walkthrough): "Intersecție în Paris, nu Răscruce".
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Intersecție în Paris" until then).
  'paris': 'Paris',
  'flowers': 'Târg de flori',
  'festival': 'Festival',
  // The Desert Oasis, not the desert alone (owner's ruling of 2026-12-06
  // on the name review; a place in no pack yet).
  'desert': 'Oază în deșert',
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
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Tren cu aburi',
  'ship_vintage': 'Transatlantic',
  'hotel_vintage': 'Marele Hotel',
  'winterpark': 'Parc de iarnă',
  // owner, 2026-12-06 (review walkthrough).
  'school_xmas': 'Școală: Crăciun',
  'grandma': 'Casa bunicii',
  'home_cat': 'Acasă',
  'farm_cat': 'Fermă',
  'catcafe': 'Cafenea cu pisici',
  'rooftops': 'Acoperișuri',
};

// ---------------------------------------------------------------------
// What a case is about
// ---------------------------------------------------------------------

/// The everyday finds, by `Find.key`: ten lost things and ten cat
/// finds (owner, 2026-12-02). The fourteen added that day are an agent
/// draft no native speaker has read (TODO 142).
const Map<String, RoThing> roFinds = <String, RoThing>{
  'ruby': RoThing(RoNoun('n', 'rubin', 'rubinul'), 'rubinului', 'rubin', 'pierdut', 'a găsit'),
  'wallet': RoThing(RoNoun('n', 'portofel', 'portofelul'), 'portofelului', 'portofel', 'pierdut', 'a găsit'),
  'necklace': RoThing(RoNoun('n', 'colier', 'colierul'), 'colierului', 'colier', 'pierdut', 'a găsit'),
  'crown': RoThing(RoNoun('f', 'coroană', 'coroana'), 'coroanei', 'coroană', 'pierdută', 'a găsit'),
  'pocket_watch': RoThing(RoNoun('n', 'ceas de buzunar', 'ceasul de buzunar'), 'ceasului de buzunar', 'ceasul de buzunar', 'pierdut', 'a găsit'),
  'painting': RoThing(RoNoun('n', 'tablou', 'tabloul'), 'tabloului', 'tablou', 'pierdut', 'a găsit'),
  'gold_coin': RoThing(RoNoun('f', 'monedă de aur', 'moneda de aur'), 'monedei de aur', 'moneda de aur', 'pierdută', 'a găsit'),
  'diamond_ring': RoThing(RoNoun('n', 'inel cu diamant', 'inelul cu diamant'), 'inelului cu diamant', 'inelul cu diamant', 'pierdut', 'a găsit'),
  'key': RoThing(RoNoun('f', 'cheie', 'cheia'), 'cheii', 'cheie', 'pierdută', 'a găsit'),
  'piggy_bank': RoThing(RoNoun('f', 'pușculiță', 'pușculița'), 'pușculiței', 'pușculiță', 'pierdută', 'a găsit'),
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
  // owner, 2026-12-06 (review walkthrough): "de sanie", apart from the collar bell.
  'bell': RoThing(RoNoun('m', 'clopoțel de sanie', 'clopoțelul de sanie'), 'clopoțelului de sanie', 'clopoțelul de sanie', 'pierdut', 'a găsit'),
  // A mitten, not any glove, and a candy cane, not a lollipop "acadea"
  // (owner's ruling of 2026-12-06 on the name review; "mănușă" and
  // "acadea" until then). "cu deget mare" (was "cu un deget"): owner,
  // 2026-12-06 (review walkthrough). "de lână" (owner, 2026-12-08, the
  // walkthrough of the open rows, row 1: a wool mitten, which a child
  // knows; "cu deget mare" until then, "cu un deget" proposed). The title
  // word stays "Mănușă".
  'mitten': RoThing(RoNoun('f', 'mănușă de lână', 'mănușa de lână'), 'mănușii de lână', 'mănușă de lână', 'pierdută', 'a găsit'),
  'candy_cane': RoThing(RoNoun('n', 'bastonaș de zahăr', 'bastonașul de zahăr'), 'bastonașului de zahăr', 'bastonașul de zahăr', 'pierdut', 'a găsit'),
  'snow_globe': RoThing(RoNoun('n', 'glob de zăpadă', 'globul de zăpadă'), 'globului de zăpadă', 'globul de zăpadă', 'pierdut', 'a găsit'),
  'stocking': RoThing(RoNoun('m', 'ciorap', 'ciorapul'), 'ciorapului', 'ciorap', 'pierdut', 'a găsit'),
  'wreath': RoThing(RoNoun('f', 'coroniță', 'coronița'), 'coroniței', 'coroniță', 'pierdută', 'a găsit'),
  'toy_train': RoThing(RoNoun('n', 'trenuleț', 'trenulețul'), 'trenulețului', 'trenuleț', 'pierdut', 'a găsit'),
  'toy_drum': RoThing(RoNoun('f', 'tobiță', 'tobița'), 'tobiței', 'tobiță', 'pierdută', 'a găsit'),
};

/// The Christmas cast whose names are Romanian (owner, 2026-12-03). Their
/// genitives are in `RoUi.ofName`: "lui Moș Crăciun", "Doamnei Crăciun".
const Map<String, String> roCast = <String, String>{
  'Santa': 'Moș Crăciun',
  // owner, 2026-12-06 (review walkthrough): "Doamna Crăciun" (was "Mama Crăciun").
  'Mrs Claus': 'Doamna Crăciun',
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
  } ?? key;

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (!knows(kind, key)) return <String, String>{'name': key};
    switch (kind) {
      case NameKind.object:
        final n = roObjects[key]!;
        return <String, String>{
          'un/o': '${n.un} ${n.sg}',
          'după „nu”': n.niciun.isEmpty ? n.sg : '${n.niciun} ${n.sg}',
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
        final (prep, words) = roGridAt[key] ?? ('pe', 'grila $g');
        return <String, String>{
          'pe': '$prep $words',
          'de pe': '${roGridFrom(prep)} $words',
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
          if (t.did.isNotEmpty) 'ce a făcut cel care l-a găsit': '${t.did} ${t.noun.def}',
        };
      case NameKind.place:
        return <String, String>{'nume': roPlaces[key]!};
    }
  }

}
