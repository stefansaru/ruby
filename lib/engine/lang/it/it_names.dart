/// Italian: the noun type and the tables of names (objects, areas, grids,
/// places, looks, finds, lost things, door and window). Agent draft of 2026-12-07 (owner: "please
/// translate to German and Italian"); no native speaker has read it (TODO
/// 142).
///
/// The key of every table is the English name exactly as the game stores
/// it. An area's name is written with a capital, in a sentence too: it is
/// the label on the area's tab ("Era nella **Cucina**."). An object's name
/// is a common noun, in lower case.
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';

const String _vowels = 'aeiouàèéìòùh';

/// True when the article before [word] elides: it starts with a vowel or
/// an h ("l'albero", "l'hotel").
bool itVowel(String word) =>
    word.isNotEmpty && _vowels.contains(word[0].toLowerCase());

/// True when [word] takes "lo", "gli", "uno": s and a consonant, z, gn,
/// ps, pn, x, y ("lo scaffale", "lo zaino", "gli gnomi").
bool itLo(String word) {
  final w = word.toLowerCase();
  if (w.isEmpty) return false;
  // "lo chalet": the French "ch" is said "sc" (ChatGPT review, 2026-12-07).
  if (w.startsWith('gn') ||
      w.startsWith('ps') ||
      w.startsWith('pn') ||
      w.startsWith('chalet')) {
    return true;
  }
  if ('zxy'.contains(w[0])) return true;
  return w.length > 1 && w[0] == 's' && !_vowels.contains(w[1]);
}

/// The definite article ready to stand before [word]: "il ", "lo ", "l'",
/// "la ", "i ", "gli ", "le ".
String itArt(String word, {required bool fem, required bool plural}) {
  if (plural) {
    if (fem) return 'le ';
    return itVowel(word) || itLo(word) ? 'gli ' : 'i ';
  }
  if (itVowel(word)) return "l'";
  if (fem) return 'la ';
  return itLo(word) ? 'lo ' : 'il ';
}

/// Preposition [prep] ("di", "a", "da", "in", "su") joined to article
/// [art] as Italian always joins them: "della ", "all'", "nei ", "sugli ".
String itJoin(String prep, String art) {
  // "tra i Sempreverdi", "tra le Rovine": only these five join their
  // article ("trai" and "tralle" until the ChatGPT review of 2026-12-07,
  // second round).
  const joins = <String>{'di', 'a', 'da', 'in', 'su'};
  if (!joins.contains(prep)) return '$prep $art';
  final stem = switch (prep) {
    'di' => 'de',
    'in' => 'ne',
    _ => prep,
  };
  return switch (art) {
    'il ' => '${stem}l ',
    'lo ' => '${stem}llo ',
    "l'" => "${stem}ll'",
    'la ' => '${stem}lla ',
    'i ' => '${stem}i ',
    'gli ' => '${stem}gli ',
    'le ' => '${stem}lle ',
    _ => '$prep $art',
  };
}

/// An Italian noun: its word, gender and number. An area also keeps the
/// preposition it takes ("in": "nella Cucina"; "su": "sul Ponte"; "a":
/// "al Bar") and whether it takes no article ("in Prima classe").
class ItNoun {
  /// Masculine singular: "il divano", "lo scaffale", "l'albero".
  const ItNoun.m(this.word, {this.prep = 'in', this.bare = false})
    : fem = false,
      plural = false;

  /// Feminine singular: "la sedia", "l'altalena".
  const ItNoun.f(this.word, {this.prep = 'in', this.bare = false})
    : fem = true,
      plural = false;

  /// Masculine plural: "i gradini", "gli scogli".
  const ItNoun.mp(this.word, {this.prep = 'in', this.bare = false})
    : fem = false,
      plural = true;

  /// Feminine plural: "le stalagmiti".
  const ItNoun.fp(this.word, {this.prep = 'in', this.bare = false})
    : fem = true,
      plural = true;

  final String word;
  final bool fem;
  final bool plural;

  /// The preposition of an area: "in", "su" or "a".
  final String prep;

  /// An area named without an article: "in Prima classe".
  final bool bare;

  /// "il ", "lo ", "l'", "la ", "i ", "gli ", "le ".
  String get art => itArt(word, fem: fem, plural: plural);

  /// "la sedia", "l'albero"; the word alone for a [bare] one.
  String get the => bare ? word : '$art$word';

  /// What stands before the word after preposition [p]: "nella ", "sull'",
  /// "dei "; "in " for a [bare] one.
  String pre(String p) => bare ? '$p ' : itJoin(p, art);

  /// "nella sedia", "sull'albero", "del divano".
  String withPre(String p) => '${pre(p)}$word';

  /// What stands before the word for "a" or "some": "un ", "uno ", "una ",
  /// "un'", "dei ", "degli ", "delle ".
  String get un {
    if (plural) {
      if (fem) return 'delle ';
      return itVowel(word) || itLo(word) ? 'degli ' : 'dei ';
    }
    if (fem) return itVowel(word) ? "un'" : 'una ';
    return itLo(word) ? 'uno ' : 'un ';
  }

  /// "una sedia", "uno scaffale", "un'altalena".
  String get withUn => '$un$word';

  /// "nessun ", "nessuno ", "nessuna ", "nessun'": said of one only.
  String get nessun {
    if (fem) return itVowel(word) ? "nessun'" : 'nessuna ';
    return itLo(word) ? 'nessuno ' : 'nessun ';
  }

  /// "o", "a", "i", "e": the ending of a word that agrees with it.
  String get o => plural ? (fem ? 'e' : 'i') : (fem ? 'a' : 'o');

  /// "lo", "la", "li", "le": the pronoun that stands for it.
  String get lo => plural ? (fem ? 'le' : 'li') : (fem ? 'la' : 'lo');

  /// The prefix of this area's own preposition: "nella ", "sul ", "al ".
  String get inPre => pre(prep);
}

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"; agent
/// draft, TODO 142).
const Map<String, ItNoun> itPlurals = <String, ItNoun>{
  'air mattress': ItNoun.mp('materassini'),
  'anchor winch': ItNoun.fp('ancore'),
  'armchair': ItNoun.fp('poltrone'),
  'ball basket': ItNoun.mp('carrelli dei palloni'),
  'bank teller counter': ItNoun.mp('banchi del cassiere'),
  'bathtub': ItNoun.fp('vasche'),
  'beach ball': ItNoun.mp('palloni da spiaggia'),
  'beach grass': ItNoun.mp("ciuffi d'erba"),
  'bed': ItNoun.mp('letti'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': ItNoun.fp('panchine da giardino'),
  'bicycle': ItNoun.fp('biciclette'),
  'bin': ItNoun.fp('pattumiere'),
  'blackboard': ItNoun.fp('lavagne'),
  'boat': ItNoun.fp('barche'),
  'bookcase': ItNoun.fp('librerie grandi'),
  'bookshelf': ItNoun.fp('librerie piccole'),
  'bread oven': ItNoun.mp('forni per il pane'),
  'bread rack': ItNoun.fp('rastrelliere del pane'),
  'bunk berth': ItNoun.fp('cuccette'),
  'bus': ItNoun.mp('autobus'),
  'bush': ItNoun.mp('cespugli di bacche'),
  'canoe': ItNoun.fp('canoe'),
  'car': ItNoun.fp('macchine'),
  'cardboard box': ItNoun.fp('scatole di cartone'),
  'cargo net': ItNoun.fp('reti da carico'),
  'cart': ItNoun.mp('carretti'),
  'chimney': ItNoun.mp('comignoli'),
  'rope coil': ItNoun.mp('rotoli di cima'),
  'life ring': ItNoun.mp('salvagenti'),
  'ventilator': ItNoun.fp('maniche a vento'),
  'wine rack': ItNoun.mp('portabottiglie'),
  'aerial': ItNoun.fp('antenne TV'),
  'satellite dish': ItNoun.fp('parabole'),
  'clothes rack': ItNoun.mp('appendiabiti'),
  'corner bench': ItNoun.fp('panchine ad angolo'),
  'corner cafe counter': ItNoun.mp('banchi ad angolo'),
  'kitchen corner counter': ItNoun.mp('banconi ad angolo'),
  'corner desk': ItNoun.fp('scrivanie ad angolo'),
  'corner sofa': ItNoun.mp('divani ad angolo'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': ItNoun.mp('banconi di vendita'),
  'cow': ItNoun.fp('mucche'),
  'crate': ItNoun.fp('casse di legno'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': ItNoun.mp('banchi di scuola'),
  'driver seat': ItNoun.mp('sedili del macchinista'),
  'duck': ItNoun.fp('anatre'),
  'flower bed': ItNoun.fp('aiuole'),
  'flower stall': ItNoun.fp('bancarelle dei mazzi di fiori'),
  'food bowl': ItNoun.fp('ciotole'),
  'fountain': ItNoun.fp('fontane'),
  'haystack': ItNoun.mp('pagliai'),
  'hedge': ItNoun.fp('siepi'),
  'kiosk': ItNoun.fp('edicole'),
  'kitchen worktop': ItNoun.mp('ripiani'),
  'ladder': ItNoun.fp('scale a pioli'),
  'street lamp': ItNoun.mp('lampioni'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': ItNoun.fp('lampade a stelo'),
  'plank bridge': ItNoun.fp('passerelle'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "del parco": the Playground is a "Parco giochi".
  'park bench': ItNoun.fp('panche a doghe'),
  'waterfall': ItNoun.fp('cascate'),
  'bamboo': ItNoun.mp('bambù'),
  'long desk': ItNoun.fp('scrivanie lunghe'),
  'fallen pillar': ItNoun.fp('colonne cadute'),
  'lifeboat': ItNoun.fp('scialuppe'),
  'reading lamp': ItNoun.fp('lampade da comodino'),
  'candle': ItNoun.fp('candele'),
  'long bench': ItNoun.fp('panchine lunghe'),
  'long sofa': ItNoun.mp('divani lunghi'),
  'long table': ItNoun.mp('tavoli lunghi'),
  'mat': ItNoun.mp('materassi da ginnastica'),
  'palm': ItNoun.fp('palme'),
  'pastry case': ItNoun.fp('vetrine dei dolci'),
  'pig': ItNoun.mp('maiali'),
  'plant': ItNoun.fp('piante in vaso'),
  'planter': ItNoun.fp('fioriere'),
  'reeds': ItNoun.mp('canneti'),
  'rock pool': ItNoun.fp('pozze tra le rocce'),
  'flower bush': ItNoun.mp('cespugli fioriti'),
  'safe': ItNoun.fp('casseforti'),
  'scratching post': ItNoun.mp('tiragraffi'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ItNoun.mp('sedili del treno'),
  'seat pair table': ItNoun.mp('sedili con tavolino'),
  'seesaw': ItNoun.mp('dondoli'),
  'service desk': ItNoun.mp('sportelli'),
  'canteen counter': ItNoun.mp('banchi di servizio'),
  'shelf': ItNoun.mp('scaffali'),
  'ship wheel': ItNoun.mp('timoni'),
  'shop counter': ItNoun.fp('casse'),
  'skylight': ItNoun.mp('lucernari'),
  'sledge': ItNoun.mp('slittini'),
  'ski chair': ItNoun.mp('seggiolini'),
  'pylon': ItNoun.mp('piloni'),
  'sleigh': ItNoun.fp('slitte'),
  'slide': ItNoun.mp('scivoli'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': ItNoun.mp('divani a due posti'),
  'stool': ItNoun.mp('sgabelli'),
  'swim ring': ItNoun.mp('salvagenti'),
  'swing': ItNoun.fp('altalene'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': ItNoun.mp('tavoli piccoli'),
  'toboggan': ItNoun.mp('toboga'),
  'tool bench': ItNoun.mp('banchi degli attrezzi'),
  'trough': ItNoun.mp('abbeveratoi'),
  'trunk': ItNoun.mp('bauli'),
  'umbrella': ItNoun.mp('ombrelloni'),
  'vanity unit': ItNoun.mp('mobili del lavabo'),
  'volleyball net': ItNoun.fp('reti da pallavolo'),
  'wagon': ItNoun.mp('carri'),
  'wardrobe': ItNoun.mp('armadi'),
  'washer': ItNoun.fp('lavatrici'),
  'washing line': ItNoun.mp('fili da bucato'),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': ItNoun.mp('tavoli da pranzo'),
  'trunk stack': ItNoun.fp('pile di bauli'),
  'bar counter': ItNoun.mp('banchi delle bibite'),
  'pool table': ItNoun.mp('biliardi'),
  'serving trolley': ItNoun.mp('carrelli di servizio'),
  'coal heap': ItNoun.mp('mucchi di carbone'),
  'diving board': ItNoun.mp('trampolini'),
  'lane rope': ItNoun.fp('file di galleggianti'),
  'reception desk': ItNoun.mp('banchi della reception'),
};

/// Objects (`NameKind.object`). Short where a short word exists: with no
/// drawing the name is written on the square. No name holds another's
/// words where the two stand in one place (GEN-069), and none shares a
/// word with an area of its place (problem 80).
const Map<String, ItNoun> itObjects = <String, ItNoun>{
  'air mattress': ItNoun.m('materassino'),
  'apple tree': ItNoun.m('melo'),
  'armchair': ItNoun.f('poltrona'),
  'barrel': ItNoun.f('botte'),
  'wine rack': ItNoun.m('portabottiglie'),
  'bathtub': ItNoun.f('vasca'),
  'beach ball': ItNoun.m('pallone da spiaggia'),
  'beanbag': ItNoun.m('pouf'),
  'bed': ItNoun.m('letto'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': ItNoun.f('panchina da giardino'),
  'bicycle': ItNoun.f('bicicletta'),
  // A boulder: its own word, not "big rock" (GEN-069).
  'big rock': ItNoun.m('masso'),
  'bin': ItNoun.f('pattumiera'),
  'blackboard': ItNoun.f('lavagna'),
  'boat': ItNoun.f('barca'),
  // No name inside another (owner, 2026-12-04, problems 73 and 77). "Tall"
  // (owner, 2026-12-07, problem 112: the bookcase is drawn standing up,
  // "Every language").
  // Large since 2026-12-18 (owner: "a person looking at the map could tell that one is small and the other big"); "grande".
  'bookcase': ItNoun.f('libreria grande'),
  'bookshelf': ItNoun.f('libreria piccola'),
  // Not "letto a castello": it would hold the bed's "letto" (GEN-069).
  'bunk': ItNoun.f('branda'),
  'bus': ItNoun.m('autobus'),
  'bush': ItNoun.m('cespuglio di bacche'),
  'cactus': ItNoun.m('cactus'),
  'camel': ItNoun.m('cammello'),
  'campfire': ItNoun.m('falò'),
  'canoe': ItNoun.f('canoa'),
  'car': ItNoun.f('macchina'),
  'cart': ItNoun.m('carretto'),
  'clothes rack': ItNoun.m('appendiabiti'),
  'corner bench': ItNoun.f('panchina ad angolo'),
  'kitchen corner counter': ItNoun.m('bancone ad angolo'),
  'corner desk': ItNoun.f('scrivania ad angolo'),
  'corner sofa': ItNoun.m('divano ad angolo'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': ItNoun.m('bancone di vendita'),
  'cow': ItNoun.f('mucca'),
  'crate': ItNoun.f('cassa di legno'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': ItNoun.m('banco di scuola'),
  'display case': ItNoun.f('vetrina'),
  'service desk': ItNoun.m('sportello'),
  // English "worktop": "cucina" is the Kitchen's name (problem 80).
  'kitchen worktop': ItNoun.m('ripiano'),
  'cargo pallet': ItNoun.f('pedana da carico'),
  'cargo net': ItNoun.f('rete da carico'),
  'haystack': ItNoun.m('pagliaio'),
  'work table': ItNoun.m('tavolo da lavoro'),
  'rock pool': ItNoun.f('pozza tra le rocce'),
  'beach grass': ItNoun.m("ciuffo d'erba"),
  'lane rope': ItNoun.f('fila di galleggianti'),
  'ball basket': ItNoun.m('carrello dei palloni'),
  'tool bench': ItNoun.m('banco degli attrezzi'),
  // The toy rack (owner, 2026-12-06, TODO 261; the id keeps the drawing's
  // name).
  'drying rack': ItNoun.f('rastrelliera dei giocattoli'),
  'snow bank': ItNoun.m('cumulo di neve'),
  'food bowl': ItNoun.f('ciotola'),
  'cat bed': ItNoun.f('cuccia'),
  'scratching post': ItNoun.m('tiragraffi'),
  'cardboard box': ItNoun.f('scatola di cartone'),
  'cat tunnel': ItNoun.m('tunnel per gatti'),
  'chimney': ItNoun.m('comignolo'),
  'rope coil': ItNoun.m('rotolo di cima'),
  'life ring': ItNoun.m('salvagente'),
  'ventilator': ItNoun.f('manica a vento'),
  'aerial': ItNoun.f('antenna TV'),
  'satellite dish': ItNoun.f('parabola'),
  'skylight': ItNoun.m('lucernario'),
  'ice sculpture': ItNoun.f('scultura di ghiaccio'),
  'coal heap': ItNoun.m('mucchio di carbone'),
  'stalagmites': ItNoun.fp('stalagmiti'),
  'cat tree': ItNoun.m('albero per gatti'),
  'window seat': ItNoun.f('panca alla finestra'),
  'washing line': ItNoun.m('filo da bucato'),
  'bunk berth': ItNoun.f('cuccetta'),
  'seat pair table': ItNoun.m('sedile con tavolino'),
  'luggage rack': ItNoun.m('portabagagli'),
  'dining table': ItNoun.m('tavolo da pranzo'),
  'reception desk': ItNoun.m('banco della reception'),
  'feed bin': ItNoun.f('cassa del mangime'),
  'toboggan': ItNoun.m('toboga'),
  'trunk stack': ItNoun.f('pila di bauli'),
  'mail sacks': ItNoun.mp('sacchi delle lettere'),
  'bar counter': ItNoun.m('banco delle bibite'),
  // The objects of input/new26 (owner's room audit, 2026-12-05): English
  // shows most by another name (`enObjects`); these say the same.
  'shop counter': ItNoun.f('cassa'),
  'praline counter': ItNoun.m('banco dei cioccolatini'),
  'coffee bar': ItNoun.m("banco dell'espresso"),
  'toy counter': ItNoun.m('banco dei peluche'),
  'pastry case': ItNoun.f('vetrina dei dolci'),
  'canteen counter': ItNoun.m('banco di servizio'),
  'bank teller counter': ItNoun.m('banco del cassiere'),
  'vanity unit': ItNoun.m('mobile del lavabo'),
  // ChatGPT's alternative, plural (2026-12-08, the Italian walkthrough,
  // IT20; "mensola delle conserve" until then).
  'larder shelves': ItNoun.fp('mensole per le provviste'),
  'wrapping table': ItNoun.m('banco per incartare'),
  'corner cafe counter': ItNoun.m('banco ad angolo'),
  'chocolate fountain': ItNoun.f('fontana di cacao'),
  'sweet jar shelf': ItNoun.f('mensola dei barattoli'),
  'coffee sacks': ItNoun.mp('sacchi di caffè'),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "alzata per torte" until then).
  'cake stand': ItNoun.f('torta'),
  'toy shelf': ItNoun.f('mensola dei peluche'),
  'bread oven': ItNoun.m('forno per il pane'),
  'bread rack': ItNoun.f('rastrelliera del pane'),
  // "mazzi" alone can be decks of cards (2026-12-07, open rows).
  'flower stall': ItNoun.f('bancarella dei mazzi di fiori'),
  'spice sacks': ItNoun.mp('sacchi di spezie'),
  'safe': ItNoun.f('cassaforte'),
  'ship wheel': ItNoun.m('timone'),
  'deckchair': ItNoun.f('sdraio'),
  'camp chair': ItNoun.f('seggiola pieghevole'),
  'saddle rack': ItNoun.m('portaselle'),
  'washstand': ItNoun.m('lavabo su piedistallo'),
  'serving trolley': ItNoun.m('carrello di servizio'),
  'control desk': ItNoun.m('banco di comando'),
  'driver seat': ItNoun.m('sedile del macchinista'),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  'train nose': ItNoun.m('muso del treno'),
  'control console': ItNoun.f('console di comando'),
  'diving board': ItNoun.m('trampolino'),
  'drum kit': ItNoun.f('batteria'),
  'duck': ItNoun.f('anatra'),
  'dune': ItNoun.f('duna'),
  'fallen tree': ItNoun.m('albero caduto'),
  'fence': ItNoun.m('recinto'),
  // The decorated tree of the Christmas places (English: "Christmas tree").
  'fir tree': ItNoun.m('albero di Natale'),
  'fireplace': ItNoun.m('camino'),
  'flower bed': ItNoun.f('aiuola'),
  'footbridge': ItNoun.m('ponticello'),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': ItNoun.f('passerella'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "del parco": the Playground is a "Parco giochi".
  'park bench': ItNoun.f('panca a doghe'),
  'waterfall': ItNoun.f('cascata'),
  'bamboo': ItNoun.m('bambù'),
  'long desk': ItNoun.f('scrivania lunga'),
  'fallen pillar': ItNoun.f('colonna caduta'),
  'fountain': ItNoun.f('fontana'),
  'hammock': ItNoun.f('amaca'),
  'hay bale': ItNoun.f('balla di fieno'),
  'hedge': ItNoun.f('siepe'),
  'ice hole': ItNoun.m('buco nel ghiaccio'),
  'kiosk': ItNoun.f('edicola'),
  'ladder': ItNoun.f('scala a pioli'),
  // A lamp post, English "street lamp" since 2026-12-06 (owner).
  'street lamp': ItNoun.m('lampione'),
  'lantern': ItNoun.f('lanterna'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 265). Not "lampada da tavolo", which would hold the
  // "tavolo" (GEN-069), and not "lampada da lettura" (English "reading
  // lamp"), whose "lettura" the area test takes for the Sleeper's "letto":
  // the bedside "lampada da comodino".
  'floor lamp': ItNoun.f('lampada a stelo'),
  'reading lamp': ItNoun.f('lampada da comodino'),
  'candle': ItNoun.f('candela'),
  'lifeboat': ItNoun.f('scialuppa'),
  // The Ship's deck things (owner, 2026-12-04, problem 79): "hatch" and
  // "anchor" in English. The deck hatch in place of the coil of rope
  // ("corda") since 2026-12-11: agent draft (TODO 142).
  'deck hatch': ItNoun.m('boccaporto'),
  'anchor winch': ItNoun.f('ancora'),
  'locker': ItNoun.m('armadietto'),
  'log': ItNoun.m('ceppo'),
  'log pile': ItNoun.f('catasta di legna'),
  'long bench': ItNoun.f('panchina lunga'),
  'long rug': ItNoun.m('tappeto lungo'),
  'long sofa': ItNoun.m('divano lungo'),
  'long table': ItNoun.m('tavolo lungo'),
  'mannequin': ItNoun.m('manichino'),
  // A thick gym mat, English "gym mat" since 2026-12-06 (owner).
  // ChatGPT's alternative (2026-12-08, the Italian walkthrough, IT21;
  // "materasso da ginnastica" until then).
  'mat': ItNoun.m('materassino da ginnastica'),
  'paint pot': ItNoun.m('barattolo di vernice'),
  'palm': ItNoun.f('palma'),
  'phone box': ItNoun.f('cabina telefonica'),
  'piano': ItNoun.m('pianoforte'),
  'picnic blanket': ItNoun.f('coperta da picnic'),
  'pig': ItNoun.m('maiale'),
  'pillar': ItNoun.f('colonna'),
  'pine tree': ItNoun.m('pino'),
  // "pianta in vaso" (owner, 2026-12-03, problem 49: the fir tree is a
  // plant too; the same in every language).
  'plant': ItNoun.f('pianta in vaso'),
  // English "billiard table": "piscina" is the Pool's name (problem 80).
  'pool table': ItNoun.m('biliardo'),
  'postbox': ItNoun.f('cassetta delle lettere'),
  'printer': ItNoun.f('stampante'),
  'raft': ItNoun.f('zattera'),
  // One clump of them is one object: a reed bed, singular.
  'reeds': ItNoun.m('canneto'),
  'rickshaw': ItNoun.m('risciò'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': ItNoun.f('piccola roccia'),
  'flower bush': ItNoun.m('cespuglio fiorito'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': ItNoun.m('tappeto rotondo'),
  'sack': ItNoun.m('sacco'),
  'screen': ItNoun.m('schermo'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ItNoun.m('sedile del treno'),
  'seesaw': ItNoun.m('dondolo'),
  'server': ItNoun.m('server'),
  'shelf': ItNoun.m('scaffale'),
  'skeleton': ItNoun.m('scheletro'),
  'sledge': ItNoun.m('slittino'),
  'sleigh': ItNoun.f('slitta'),
  'slide': ItNoun.m('scivolo'),
  'snow pile': ItNoun.m('mucchio di neve'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': ItNoun.m('divano a due posti'),
  'speaker': ItNoun.f('cassa acustica'),
  'stall': ItNoun.f('bancarella'),
  'statue': ItNoun.f('statua'),
  'stool': ItNoun.m('sgabello'),
  'stove': ItNoun.f('stufa'),
  'suitcase': ItNoun.f('valigia'),
  'sunbed': ItNoun.m('lettino'),
  'surfboard': ItNoun.f('tavola da surf'),
  'swim ring': ItNoun.m('salvagente'),
  'swing': ItNoun.f('altalena'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': ItNoun.m('tavolo piccolo'),
  'tent': ItNoun.f('tenda'),
  'towel': ItNoun.m('asciugamano'),
  'tractor': ItNoun.m('trattore'),
  'tree': ItNoun.m('albero'),
  'trophy': ItNoun.m('trofeo'),
  'trough': ItNoun.m('abbeveratoio'),
  'trunk': ItNoun.m('baule'),
  'umbrella': ItNoun.m('ombrellone'),
  'vase': ItNoun.m('vaso di fiori'),
  'volleyball net': ItNoun.f('rete da pallavolo'),
  'wagon': ItNoun.m('carro'),
  'wardrobe': ItNoun.m('armadio'),
  'washer': ItNoun.f('lavatrice'),
  'well': ItNoun.m('pozzo'),
  'workbench': ItNoun.m('banco da lavoro'),
  'barrier': ItNoun.f('sbarra'),
  'basket': ItNoun.m('cestino'),
  // The clock on a post, English "street clock" (owner, 2026-12-06).
  'clock': ItNoun.m('orologio da strada'),
  'planter': ItNoun.f('fioriera'),
  // Drawn as a chair lift (owner, 2026-12-04).
  'ski lift': ItNoun.f('seggiovia'),
  // The lift of concept C (GEN-103, 2026-12-13; agent draft, TODO 142).
  'pylon': ItNoun.m('pilone'),
  'ski chair': ItNoun.m('seggiolino'),
  'ski rack': ItNoun.f('rastrelliera per sci'),
  'steps': ItNoun.mp('gradini'),
};

/// Areas (`NameKind.area`): the label on the tab, with a capital, and the
/// preposition each takes: "nella **Cucina**", "sul **Ponte**", "al
/// **Bar**". English says "on" for the areas of `enOnAreas`; Italian says
/// "su" where a child would ("sulla Terrazza", "sul Prato", "sugli
/// Scogli") and "in" for the rest.
///
/// A key that is two things in two places has an entry per place, keyed
/// "place|key" (`WordingBase.placed`): a "Cabin" is a "Capanna" in the
/// forest and a "Cabina" on the ship; a "Hall" is the "Ingresso" of a
/// home, the "Aula magna" of a school and the "Atrio" of a museum.
const Map<String, ItNoun> itAreas = <String, ItNoun>{
  'Attic': ItNoun.f('Soffitta'),
  'Avenue': ItNoun.m('Viale'),
  'Backstage': ItNoun.mp('Camerini'),
  'Bakery': ItNoun.f('Panetteria'),
  'Bank': ItNoun.f('Banca'),
  'Bar': ItNoun.m('Bar', prep: 'a'),
  'Barn': ItNoun.m('Granaio'),
  'Base Camp': ItNoun.m('Campo base'),
  'Bathroom': ItNoun.m('Bagno'),
  // Not "Camera da letto": it would hold the bed's "letto" (problem 80).
  'Bedroom': ItNoun.f('Camera'),
  'Bistro': ItNoun.m('Bistrot'),
  // A shed (owner, 2026-12-05, problem 101).
  'Boat House': ItNoun.f('Rimessa'),
  'Bookshop': ItNoun.m('Negozio di libri'),
  'Boulevard': ItNoun.m('Corso'),
  'Bow': ItNoun.f('Prua', prep: 'su'),
  'Break Room': ItNoun.f('Sala relax'),
  'Bridge': ItNoun.f('Plancia', bare: true),
  'Bus Stop': ItNoun.f('Fermata', prep: 'a'),
  'Cabin': ItNoun.f('Capanna'),
  'ship|Cabin': ItNoun.f('Cabina'),
  'Cafe': ItNoun.m('Caffè', prep: 'a'),
  'Campsite': ItNoun.m('Campeggio'),
  'Canal': ItNoun.m('Canale'),
  'Canal Side': ItNoun.f('Riva', prep: 'su'),
  'Canteen': ItNoun.f('Mensa'),
  'Car Park': ItNoun.m('Parcheggio'),
  'Caravan Camp': ItNoun.m('Accampamento'),
  'Carpet Shop': ItNoun.m('Negozio di tappeti'),
  'Cave': ItNoun.f('Grotta'),
  'Basement': ItNoun.m('Seminterrato'),
  'Wine Cellar': ItNoun.f('Cantina dei vini'),
  'Cells': ItNoun.fp('Celle'),
  'Chalet': ItNoun.m('Chalet'),
  'Chapel': ItNoun.f('Cappella'),
  'Chill-Out Tent': ItNoun.m('Tendone relax'),
  'Chocolate Shop': ItNoun.f('Cioccolateria'),
  'Christmas Market': ItNoun.m('Mercatino'),
  'Classroom': ItNoun.f('Aula'),
  'Clearing': ItNoun.f('Radura'),
  'Clock Square': ItNoun.f('Piazza'),
  'Coffee House': ItNoun.f('Caffetteria'),
  'Commentary Box': ItNoun.f('Cabina di regia'),
  'Courtyard': ItNoun.m('Cortile'),
  'Crowd Field': ItNoun.m('Pratone', prep: 'su'),
  'Deck': ItNoun.m('Ponte', prep: 'su'),
  'Department Store': ItNoun.m('Grande magazzino'),
  'Detectives': ItNoun.m('Ufficio investigativo'),
  // The car's usual name, beside the Sleeper "Vagone letto" (owner, 2026-12-08, the Italian walkthrough,
  // Q7; "al Ristorante" until then).
  'Dining Car': ItNoun.m('Vagone ristorante'),
  'Dino Room': ItNoun.f('Sala dinosauri'),
  // Problem 80: English "Hills".
  'Dunes': ItNoun.fp('Colline', prep: 'su'),
  'Engine': ItNoun.f('Locomotiva'),
  'Entrance': ItNoun.m('Ingresso'),
  'Evidence Room': ItNoun.f('Sala delle prove'),
  'Field': ItNoun.m('Campo'),
  'Fir Forest': ItNoun.f('Abetaia'),
  // English "Fire Circle".
  // The room's whole name (owner, 2026-12-07, problem 123, every tab cut
  // that way, in every language): "Cerchio" and the Mail Room's "Posta"
  // ("alla Posta") until then.
  'Fire Ring': ItNoun.m('Cerchio del fuoco'),
  'First Class': ItNoun.f('1ª classe', bare: true),
  'Fishing Hut': ItNoun.m('Capanno'),
  'Flat 1': ItNoun.m('Appartamento 1'),
  'Flat 2': ItNoun.m('Appartamento 2'),
  // The market's cobbled paths, English "Flower Paths" (owner,
  // 2026-12-06); one is "on" them. "fioriti" keeps the flowers (Gemini +
  // ChatGPT final, 2026-12-07, open rows; "Vialetti" until then).
  'Flower Rows': ItNoun.mp('Vialetti fioriti', prep: 'su'),
  'Food Court': ItNoun.f('Area ristoro'),
  'Front Desk': ItNoun.f('Reception', prep: 'a'),
  'Frozen Pond': ItNoun.m('Laghetto', prep: 'su'),
  // The streams (GEN-094, 2026-12-11; agent drafts).
  // "gelato", not "ghiacciato": the ice hole is a "buca nel ghiaccio"
  // (GEN-069, one word an area and an object of a place do not share).
  'Frozen Stream': ItNoun.m('Ruscello gelato', prep: 'su'),
  'Gallery': ItNoun.f('Galleria'),
  'Galley': ItNoun.f('Cambusa'),
  'Garage': ItNoun.m('Garage'),
  'Garden': ItNoun.m('Giardino'),
  'Ghat': ItNoun.m('Ghat', prep: 'su'),
  'Gift Shop': ItNoun.m('Negozio'),
  'Green': ItNoun.m('Prato', prep: 'su'),
  'Greenhouse': ItNoun.f('Serra'),
  'Gym': ItNoun.f('Palestra'),
  'Hall': ItNoun.m('Ingresso'),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  // "sul Pianerottolo" (owner, 2026-12-12, the gameplay audit C-47).
  'Landing': ItNoun.m('Pianerottolo', prep: 'su'),
  // The assembly hall of both schools (owner, 2026-12-06: long benches in
  // rows, the piano in the Christmas one).
  'school|Hall': ItNoun.f('Aula magna'),
  'school_xmas|Hall': ItNoun.f('Aula magna'),
  'museum|Hall': ItNoun.m('Atrio'),
  // English "Loft".
  'Hay Loft': ItNoun.m('Soppalco'),
  'High Dunes': ItNoun.fp('Dune alte', prep: 'su'),
  'High Street': ItNoun.f('Via principale'),
  'Hold': ItNoun.f('Stiva'),
  'House': ItNoun.f('Casa'),
  // English "Skating Rink".
  'Ice Rink': ItNoun.f('Pista', prep: 'su'),
  'Inn': ItNoun.f('Locanda'),
  'Interview Room': ItNoun.f('Sala interrogatori'),
  'Pine Point': ItNoun.f('Punta dei pini', prep: 'su'),
  'Jetty': ItNoun.m('Pontile', prep: 'su'),
  // English "Pavement" (problem 80); not "edicola", the kiosk.
  'Kiosk Corner': ItNoun.m('Marciapiede', prep: 'su'),
  'Kitchen': ItNoun.f('Cucina'),
  'Lake': ItNoun.m('Lago'),
  'Lamp Shop': ItNoun.m('Negozio di lampade'),
  'Laundry': ItNoun.f('Lavanderia'),
  'Lawn': ItNoun.m('Prato', prep: 'su'),
  'Library': ItNoun.f('Biblioteca'),
  'Living Room': ItNoun.m('Salotto'),
  // "sulla Banchina" (owner, 2026-12-12, the gameplay audit C-48).
  'Loading Bay': ItNoun.f('Banchina', prep: 'su'),
  'Lobby': ItNoun.m('Atrio'),
  'Lounge': ItNoun.m('Soggiorno'),
  'Luggage Car': ItNoun.m('Bagagliaio'),
  'Mail Room': ItNoun.f('Sala della posta'),
  'Main Road': ItNoun.f('Strada maestra'),
  'Main Stage': ItNoun.m('Palco grande', prep: 'su'),
  'Market': ItNoun.m('Mercato', prep: 'a'),
  'Meeting Room': ItNoun.f('Sala riunioni'),
  'Old Gate': ItNoun.m('Portone vecchio'),
  // The frozen lake's open ice (owner, 2026-12-06: "Ice everywhere").
  'Open Ice': ItNoun.m('Ghiaccio', prep: 'su'),
  'Open Office': ItNoun.m('Open space'),
  'Orchard': ItNoun.m('Frutteto'),
  'Paddock': ItNoun.m('Pascolo'),
  // English "Art Room".
  'Paint Room': ItNoun.f("Sala d'arte"),
  'Palm Grove': ItNoun.m('Palmeto'),
  'Pantry': ItNoun.f('Dispensa'),
  'Park': ItNoun.m('Parco'),
  'Parlour': ItNoun.m('Salottino'),
  'Path': ItNoun.m('Sentiero', prep: 'su'),
  'Pier': ItNoun.m('Molo', prep: 'su'),
  // English "Woods".
  'Pine Wood': ItNoun.m('Bosco'),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': ItNoun.m('Binario', prep: 'su'),
  // "Pascolo", not "Prato": the latter shares its stem with "tavolo da
  // pranzo" for the test that keeps area and object names apart.
  'Meadow': ItNoun.m('Pascolo'),
  // English "Evergreens".
  'Pines': ItNoun.mp('Sempreverdi', prep: 'tra'),
  'Playground': ItNoun.m('Parco giochi'),
  'Plaza': ItNoun.f('Piazza'),
  'Pond': ItNoun.m('Stagno'),
  'Stream': ItNoun.m('Ruscello'),
  'Pool': ItNoun.f('Piscina'),
  'Porch': ItNoun.m('Portico'),
  'Post Office': ItNoun.f('Posta', prep: 'a'),
  // English "Tool Shed".
  'Potting Shed': ItNoun.m('Capanno'),
  'Practice Room': ItNoun.f('Sala prove'),
  'Print Room': ItNoun.f('Sala stampa'),
  'Pub': ItNoun.m('Pub', prep: 'a'),
  'Reception': ItNoun.f('Reception', prep: 'a'),
  'Rental Hut': ItNoun.m('Noleggio', prep: 'a'),
  'Restaurant': ItNoun.m('Ristorante', prep: 'a'),
  'River': ItNoun.m('Fiume'),
  'Riverbank': ItNoun.f('Sponda', prep: 'su'),
  'Road': ItNoun.f('Strada'),
  // English "Shore".
  'Rocks': ItNoun.f('Riva', prep: 'su'),
  // R33 (2026-12-09): "Tetto" read as the roof itself.
  'Roof Terrace': ItNoun.f('Terrazza sul tetto', prep: 'su'),
  'Rooftop Garden': ItNoun.m('Giardino pensile'),
  // English "Garden".
  'Rose Garden': ItNoun.m('Giardino'),
  'Ruins': ItNoun.fp('Rovine', prep: 'tra'),
  'Sand': ItNoun.f('Sabbia', prep: 'su'),
  'Sea': ItNoun.m('Mare'),
  'Second Class': ItNoun.f('2ª classe', bare: true),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  '1st Class': ItNoun.f('1ª classe', bare: true),
  '2nd Class': ItNoun.f('2ª classe', bare: true),
  'Buffet': ItNoun.m('Vagone bar'),
  'Baggage Van': ItNoun.m('Vagone bagagli'),
  'Ticket Hall': ItNoun.f('Biglietteria'),
  'Waiting Room': ItNoun.f("Sala d'attesa"),
  'Station Cafe': ItNoun.m('Bar della stazione'),
  'Parcels': ItNoun.m('Ufficio pacchi'),
  'Cloakroom': ItNoun.m('Guardaroba'),
  // "al Binario 2" (2026-12-12, an agent draft after the owner's "at
  // Platform 2"; "sul" until then).
  'Platform 1': ItNoun.m('Binario 1', prep: 'a'),
  'Platform 2': ItNoun.m('Binario 2', prep: 'a'),
  'Platform 3': ItNoun.m('Binario 3', prep: 'a'),
  'Forecourt': ItNoun.m('Piazzale', prep: 'su'),
  'Server Room': ItNoun.f('Sala server'),
  'Shed': ItNoun.m('Capanno'),
  'Shop': ItNoun.m('Negozio'),
  'Shore': ItNoun.f('Riva', prep: 'su'),
  'Skating Rink': ItNoun.f('Pista', prep: 'su'),
  'Sleeper': ItNoun.m('Vagone letto'),
  // English "Storehouse".
  'Sleigh Shed': ItNoun.m('Magazzino'),
  // The ski resort's groomed run (GEN-103, 2026-12-13), in the Slope's
  // place.
  'Piste': ItNoun.f('Pista', prep: 'su'),
  'Snack Bar': ItNoun.m('Chiosco', prep: 'a'),
  'Snowy Lane': ItNoun.m('Vicolo'),
  'Snowy Park': ItNoun.m('Parco'),
  'Snowy Yard': ItNoun.m('Cortile'),
  'Spice Lane': ItNoun.f('Via delle spezie'),
  'Spring': ItNoun.f('Sorgente', prep: 'a'),
  'Square': ItNoun.f('Piazza'),
  'Stage': ItNoun.m('Palco', prep: 'su'),
  // R33 (2026-12-09): "Pianerottolo" is a landing, not the stairwell.
  'Stairwell': ItNoun.m('Vano scale'),
  // The stalls, not the whole stable (2026-12-07, open rows; "Scuderia"
  // until then).
  'Stalls': ItNoun.mp('Stalli'),
  'Stands': ItNoun.fp('Tribune', prep: 'su'),
  'Station': ItNoun.f('Stazione'),
  'Station Hall': ItNoun.f('Stazione'),
  'Store Room': ItNoun.m('Ripostiglio'),
  // "in Strada", the idiom, as "in Plancia" (owner, 2026-12-12, the
  // gameplay audit C-50; "nella Strada" until then).
  'Street': ItNoun.f('Strada', bare: true),
  'Study': ItNoun.m('Studio'),
  'Suite': ItNoun.f('Suite'),
  'Summit': ItNoun.f('Vetta', prep: 'su'),
  'Sun Terrace': ItNoun.m('Solarium'),
  'Sweet Shop': ItNoun.f('Confetteria'),
  'Tack Room': ItNoun.f('Selleria'),
  'Tailor': ItNoun.f('Sartoria'),
  'Tea Garden': ItNoun.m('Giardino del tè'),
  'Tea House': ItNoun.f('Casa del tè'),
  'Tea Room': ItNoun.f('Sala da tè'),
  'Tea Stall': ItNoun.m('Banco del tè', prep: 'a'),
  'Temple': ItNoun.m('Tempio'),
  'Temple Steps': ItNoun.f('Scalinata', prep: 'su'),
  // English "Campsite"; one is "on" it.
  'Tents': ItNoun.f('Tendopoli'),
  'Terrace': ItNoun.f('Terrazza', prep: 'su'),
  'Thicket': ItNoun.f('Boscaglia'),
  'Ticket Gate': ItNoun.m('Varco', prep: 'a'),
  'Town Hall': ItNoun.m('Municipio'),
  // English "Toy Workshop".
  'Toy Bench': ItNoun.m('Laboratorio'),
  // owner, 2026-12-08, the Italian walkthrough, Q5: what an Italian says;
  // "Negozio giochi" until then).
  'Toy Shop': ItNoun.m('Negozio di giocattoli'),
  'Trading Tent': ItNoun.m('Tendone'),
  'Tram Stop': ItNoun.f('Fermata del tram', prep: 'a'),
  'Tree House': ItNoun.f("Casa sull'albero"),
  'Tube Station': ItNoun.f('Metropolitana'),
  // "in the Tulip Garden", never "among the tulips" (GEN-076, 2026-12-05).
  'Tulip Beds': ItNoun.m('Giardino dei tulipani'),
  'Warming Hut': ItNoun.m('Rifugio'),
  'Waterfall': ItNoun.f('Cascata'),
  'Well Yard': ItNoun.m('Cortile del pozzo'),
  'Woods': ItNoun.m('Bosco'),
  'Wrapping Room': ItNoun.f('Sala pacchi'),
  'Yard': ItNoun.m('Cortile'),
  'Alley': ItNoun.m('Vicolo'),
  'Back Yard': ItNoun.m('Cortiletto'),
  'Cafe Room': ItNoun.f('Sala caffè'),
  'Carol Hall': ItNoun.f('Sala dei canti'),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony
  // everywhere").
  'Balcony': ItNoun.m('Balcone', prep: 'su'),
  'Pine Forest': ItNoun.m('Bosco'),
  'Reading Nook': ItNoun.m('Cantuccio'),
  // "Sala del riposo" (the coordinator under the owner's permission,
  // 2026-12-08, a tester's question: "nanna" is baby talk); "Sala nanna"
  // until then.
  'Nap Room': ItNoun.f('Sala del riposo'),
  'Play Room': ItNoun.f('Sala giochi'),
  'Roofs': ItNoun.mp('Tetti', prep: 'su'),
  // English "Slope".
  'Sledge Hill': ItNoun.m('Pendio', prep: 'su'),
  'Snowy Garden': ItNoun.m('Giardino'),
  'Snowy Lawn': ItNoun.m('Prato', prep: 'su'),
  'Snowy Path': ItNoun.m('Sentiero', prep: 'su'),
};

/// Grids (`NameKind.grid`): the label above a grid when a case has two.
/// In a sentence it follows "griglia": "nella griglia **Piano di sopra**".
/// "Ground Floor" and "First Floor" are the British ones: "Piano terra"
/// and "Primo piano".
const Map<String, String> itGrids = <String, String>{
  'Downstairs': 'Piano di sotto',
  'Upstairs': 'Piano di sopra',
  'North Beach': 'Spiaggia nord',
  'South Beach': 'Spiaggia sud',
  'East Woods': 'Bosco est',
  'West Woods': 'Bosco ovest',
  'Old Town': 'Città vecchia',
  'New Town': 'Città nuova',
  'Farmyard': 'Aia',
  'Fields': 'Campi',
  'Ground Floor': 'Piano terra',
  'First Floor': 'Primo piano',
  'Front Cars': 'Vagoni di testa',
  'Rear Cars': 'Vagoni di coda',
  'Upper Deck': 'Ponte superiore',
  'Lower Deck': 'Ponte inferiore',
  'Lakeside': 'Riva del lago',
  'Hillside': 'Collina',
  'North Park': 'Parco nord',
  'South Park': 'Parco sud',
  'Toy Floor': 'Piano dei giocattoli',
  'Packing Floor': 'Piano imballaggi',
  'Stalls': 'Stalli',
  'Paddock': 'Pascolo',
  'Upper Village': 'Paese alto',
  'Lower Village': 'Paese basso',
  'Arena Floor': 'Campo centrale',
  'Upper Level': 'Livello superiore',
  'Lower Floors': 'Piani bassi',
  'Upper Floors': 'Piani alti',
  'Left Bank': 'Riva sinistra',
  'Right Bank': 'Riva destra',
  'Old Market': 'Mercato vecchio',
  'New Market': 'Mercato nuovo',
  'Main Field': 'Campo principale',
  'Far Field': 'Campo lontano',
  'East Oasis': 'Oasi est',
  'West Oasis': 'Oasi ovest',
  'North Bank': 'Sponda nord',
  'South Bank': 'Sponda sud',
  'Old Bazaar': 'Bazar vecchio',
  'New Bazaar': 'Bazar nuovo',
  'North Side': 'Lato nord',
  'South Side': 'Lato sud',
  // The English "Old Town" in every language (owner, 2026-12-08: "make sure
  // all languages translate the same"); "Quartiere alto" until then.
  'Uptown': 'Centro storico',
  'Downtown': 'Centro',
  'Upper Slope': 'Pista alta',
  'Lower Slope': 'Pista bassa',
  'North Shore': 'Riva nord',
  'South Shore': 'Riva sud',
  'Cabin': 'Baita',
  'Yard': 'Cortile',
  'Street': 'Strada',
  'Roofs': 'Tetti',
};

/// Places (`NameKind.place`): the id of a setting, as the line under a
/// case in the list says it.
const Map<String, String> itPlaces = <String, String>{
  'home': 'Casa',
  'beach': 'Spiaggia',
  'forest': 'Foresta',
  'city': 'Città',
  'farm': 'Fattoria',
  'school': 'Scuola',
  'train': 'Treno',
  'ship': 'Nave',
  'camp': 'Campo estivo',
  'hotel': 'Albergo',
  'park': 'Parco',
  'museum': 'Museo',
  'cabin': 'Baita',
  'workshop': 'Laboratorio di Babbo Natale',
  // The reindeer stable, not a riding school (2026-12-08, the Italian
  // walkthrough, IT10; "Maneggio" until then).
  'stable': 'Stalla',
  'village': 'Villaggio',
  'office': 'Ufficio',
  'police': 'Commissariato',
  'arena': 'Arena di e-sport',
  'flats': 'Condominio',
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Incrocio di Parigi" until then).
  'paris': 'Parigi',
  'flowers': 'Mercato di fiori',
  'festival': 'Festival musicale',
  'desert': 'Oasi nel deserto',
  'jungle': 'Giungla',
  'cairo': 'Bazar del Cairo',
  'india': "Strada dell'India",
  'london': 'Londra',
  'wintertown': 'Paese invernale',
  'wintercity': 'Città invernale',
  'ski': 'Pista da sci',
  'frozenlake': 'Lago ghiacciato',
  'snowtrain': 'Treno della neve',
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Treno a vapore',
  'ship_vintage': 'Transatlantico',
  'hotel_vintage': 'Grande Albergo',
  'winterpark': 'Parco invernale',
  // An ordinary school at Christmas, not a kind of school (ChatGPT review,
  // 2026-12-07, second round).
  'school_xmas': 'Natale a scuola',
  'grandma': 'Casa della nonna',
  'home_cat': 'Casa',
  'farm_cat': 'Fattoria',
  'catcafe': 'Caffè dei gatti',
  'rooftops': 'Tetti',
};

/// What somebody can wear (`NameKind.trait`): "con il **cappello**",
/// "senza **occhiali**", "portavano la **sciarpa**".
const Map<String, ItNoun> itTraits = <String, ItNoun>{
  'hat': ItNoun.m('cappello'),
  'glasses': ItNoun.mp('occhiali'),
  'scarf': ItNoun.f('sciarpa'),
};

/// Door and window (`NameKind.opening`).
const Map<String, ItNoun> itOpenings = <String, ItNoun>{
  'door': ItNoun.f('porta'),
  'window': ItNoun.f('finestra'),
};

/// What a case is about: its noun and the stem of what happened to it
/// ("pers" + o/a: lost; "nascost" + o/a: hidden). Whoever shared its area
/// found it, "ha trovato", in every story: nothing is stolen (owner,
/// 2026-12-07, problems 109 and 110; GEN-060).
class ItFind {
  const ItFind(this.noun, this.stem);
  final ItNoun noun;
  final String stem;

  /// "perso", "persa", "nascosto".
  String get what => '$stem${noun.o}';

  /// "ha trovato il portafoglio", "ha trovato il topo".
  String get didIt => 'ha trovato ${noun.the}';
}

/// The finds of the everyday stories (`NameKind.find`): ten lost things
/// and ten finds of the cats (GEN-059).
const Map<String, ItFind> itFinds = <String, ItFind>{
  'ruby': ItFind(ItNoun.m('rubino'), 'pers'),
  'wallet': ItFind(ItNoun.m('portafoglio'), 'pers'),
  'necklace': ItFind(ItNoun.f('collana'), 'pers'),
  'crown': ItFind(ItNoun.f('corona'), 'pers'),
  'pocket_watch': ItFind(ItNoun.m('orologio da taschino'), 'pers'),
  'painting': ItFind(ItNoun.m('quadro'), 'pers'),
  'gold_coin': ItFind(ItNoun.f("moneta d'oro"), 'pers'),
  'diamond_ring': ItFind(ItNoun.m('anello con diamante'), 'pers'),
  'key': ItFind(ItNoun.f('chiave'), 'pers'),
  'piggy_bank': ItFind(ItNoun.m('salvadanaio'), 'pers'),
  'mouse': ItFind(ItNoun.m('topo'), 'nascost'),
  'kitten': ItFind(ItNoun.m('gattino'), 'pers'),
  'fish': ItFind(ItNoun.m('pesce'), 'nascost'),
  'wool': ItFind(ItNoun.m('gomitolo di lana'), 'pers'),
  'toy_bird': ItFind(ItNoun.m('uccellino giocattolo'), 'nascost'),
  'collar_bell': ItFind(ItNoun.m('campanellino da collare'), 'pers'),
  'feather_toy': ItFind(ItNoun.m('gioco con le piume'), 'nascost'),
  'treat_bag': ItFind(ItNoun.m('sacchetto di premietti'), 'nascost'),
  'sardine_tin': ItFind(ItNoun.f('scatoletta di sardine'), 'nascost'),
  'sock': ItFind(ItNoun.m('calzino'), 'pers'),
};

/// What is lost at Christmas (`NameKind.lost`).
const Map<String, ItFind> itLost = <String, ItFind>{
  'present': ItFind(ItNoun.m('regalo'), 'pers'),
  'star': ItFind(ItNoun.f('stella'), 'pers'),
  'bell': ItFind(ItNoun.m('campanello da slitta'), 'pers'),
  'mitten': ItFind(ItNoun.f('muffola'), 'pers'),
  'candy_cane': ItFind(ItNoun.m('bastoncino di zucchero'), 'pers'),
  'snow_globe': ItFind(ItNoun.f('sfera di neve'), 'pers'),
  'stocking': ItFind(ItNoun.f('calza di Natale'), 'pers'),
  'wreath': ItFind(ItNoun.f('ghirlanda'), 'pers'),
  'toy_train': ItFind(ItNoun.m('trenino'), 'pers'),
  'toy_drum': ItFind(ItNoun.m('tamburo giocattolo'), 'pers'),
};

/// The names, in Italian, and the small pieces every sentence is made of.
mixin ItNames on WordingBase {
  /// The noun of object [key]; the key itself as a masculine noun when
  /// the table has none (a test finds a missing entry).
  ItNoun objectNoun(String key) => itObjects[key] ?? ItNoun.m(key);

  /// The noun of area [key] as it is said in [place] (a setting's id).
  ItNoun areaNoun(String key, [String? place]) =>
      placed(itAreas, key, place) ?? ItNoun.m(key);

  ItFind findWords(Find find) =>
      itLost[find.key] ??
      itFinds[find.key] ??
      ItFind(ItNoun.m(find.key), 'pers');

  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => itObjects.containsKey(key),
    NameKind.area => itAreas.containsKey(key),
    NameKind.place => itPlaces.containsKey(key),
    NameKind.grid => itGrids.containsKey(key),
    NameKind.trait => itTraits.containsKey(key),
    NameKind.find => itFinds.containsKey(key),
    NameKind.lost => itLost.containsKey(key),
    NameKind.opening => itOpenings.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    NameKind.object => itObjects[key]?.word ?? key,
    NameKind.area => placed(itAreas, key, place)?.word ?? key,
    NameKind.place => itPlaces[key] ?? key,
    NameKind.grid => itGrids[key] ?? key,
    NameKind.trait => itTraits[key]?.word ?? key,
    NameKind.find => itFinds[key]?.noun.word ?? key,
    NameKind.lost => itLost[key]?.noun.word ?? key,
    NameKind.opening => itOpenings[key]?.word ?? key,
  };

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (!knows(kind, key)) return <String, String>{'nome': key};
    switch (kind) {
      case NameKind.object:
      case NameKind.opening:
        final n = kind == NameKind.object ? itObjects[key]! : itOpenings[key]!;
        return <String, String>{
          'un': n.withUn,
          'negato': n.plural ? n.withUn : '${n.nessun}${n.word}',
          'il': n.the,
          'su': n.withPre('su'),
          'a': n.withPre('a'),
          'di': n.withPre('di'),
          'in': n.withPre('in'),
        };
      case NameKind.area:
        final n = placed(itAreas, key, place)!;
        return <String, String>{
          'dove': n.withPre(n.prep),
          'il': n.the,
          'di': n.withPre('di'),
        };
      case NameKind.grid:
        final g = itGrids[key]!;
        return <String, String>{
          'in': 'nella griglia $g',
          'di': 'della griglia $g',
        };
      case NameKind.trait:
        final n = itTraits[key]!;
        return <String, String>{
          'con': 'con ${n.the}',
          'senza': 'senza ${n.word}',
          'portare': 'portavano ${n.the}',
        };
      case NameKind.find:
      case NameKind.lost:
        final f = kind == NameKind.find ? itFinds[key]! : itLost[key]!;
        return <String, String>{
          'il': f.noun.the,
          'di': f.noun.withPre('di'),
          'scheda': capital(f.noun.word),
          'cosa gli è successo': '${f.noun.the} ${f.what}',
          'chi era con lui': f.didIt,
          'pronome': 'metti${f.noun.lo}',
        };
      case NameKind.place:
        return <String, String>{'nome': itPlaces[key]!};
    }
  }

  /// What is lost at Christmas goes by its own name in the list of
  /// people ("Stella"). Santa and Mrs Claus are Babbo Natale and Mamma
  /// Natale (owner, 2026-12-03, every language); their disc letters stay S
  /// and M (the letter is the person's id). Nobody else's name changes.
  @override
  String personName(Person person) {
    if (person.name == 'Santa') return 'Babbo Natale';
    if (person.name == 'Mrs Claus') return 'Mamma Natale';
    if (!person.isLost) return catSaid(person.name);
    final key = person.name.toLowerCase().replaceAll(' ', '_');
    final lost = itLost[key];
    return lost == null ? person.name : capital(lost.noun.word);
  }
}
