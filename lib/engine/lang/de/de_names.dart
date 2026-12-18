/// German: the noun types, the tables of names, and the pieces every
/// German sentence is made of. Agent draft of 2026-12-07 (owner: "please
/// translate to German"); no native speaker has read it (TODO 142).
///
/// A German noun needs its gender and, inside a sentence, the case its
/// preposition asks for: "neben", "in", "auf", "an", "vor" and "mit" take
/// the dative where a statement says where someone WAS ("neben einem
/// **Tisch**", "im **Garten**"), a verb like "hatte" or "sehen" the
/// accusative ("hatte einen **Tisch** in seiner Zeile"). An adjective
/// before the noun ("großes Bücherregal") is declined with it: strong with
/// no article, weak after "der", mixed after "ein", "kein", "sein".
/// "in dem", "an dem", "von dem", "zu dem" are contracted ("im", "am",
/// "vom", "zum").
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';

// ---------------------------------------------------------------------
// The grammar
// ---------------------------------------------------------------------

/// The three cases a sentence of the game needs (no genitive is said of a
/// name: "von Anna", not "Annas").
enum DeCase { nom, acc, dat }

/// What stands before a noun: "der", "ein", "kein", or nothing (a plural
/// with "ein", a name alone).
enum DeDet { def, indef, neg, none }

const Map<DeCase, Map<String, String>>
_defArticle = <DeCase, Map<String, String>>{
  DeCase.nom: <String, String>{'m': 'der', 'f': 'die', 'n': 'das', 'p': 'die'},
  DeCase.acc: <String, String>{'m': 'den', 'f': 'die', 'n': 'das', 'p': 'die'},
  DeCase.dat: <String, String>{'m': 'dem', 'f': 'der', 'n': 'dem', 'p': 'den'},
};

const Map<DeCase, Map<String, String>>
_indefArticle = <DeCase, Map<String, String>>{
  DeCase.nom: <String, String>{'m': 'ein', 'f': 'eine', 'n': 'ein', 'p': ''},
  DeCase.acc: <String, String>{'m': 'einen', 'f': 'eine', 'n': 'ein', 'p': ''},
  DeCase.dat: <String, String>{
    'm': 'einem',
    'f': 'einer',
    'n': 'einem',
    'p': '',
  },
};

/// The ending of an adjective with no article (strong).
const Map<DeCase, Map<String, String>> _strong = <DeCase, Map<String, String>>{
  DeCase.nom: <String, String>{'m': 'er', 'f': 'e', 'n': 'es', 'p': 'e'},
  DeCase.acc: <String, String>{'m': 'en', 'f': 'e', 'n': 'es', 'p': 'e'},
  DeCase.dat: <String, String>{'m': 'em', 'f': 'er', 'n': 'em', 'p': 'en'},
};

/// The ending of an adjective after "der", "die", "das" (weak).
const Map<DeCase, Map<String, String>> _weak = <DeCase, Map<String, String>>{
  DeCase.nom: <String, String>{'m': 'e', 'f': 'e', 'n': 'e', 'p': 'en'},
  DeCase.acc: <String, String>{'m': 'en', 'f': 'e', 'n': 'e', 'p': 'en'},
  DeCase.dat: <String, String>{'m': 'en', 'f': 'en', 'n': 'en', 'p': 'en'},
};

/// The ending of an adjective after "ein", "kein", "sein" (mixed).
const Map<DeCase, Map<String, String>> _mixed = <DeCase, Map<String, String>>{
  DeCase.nom: <String, String>{'m': 'er', 'f': 'e', 'n': 'es', 'p': 'en'},
  DeCase.acc: <String, String>{'m': 'en', 'f': 'e', 'n': 'es', 'p': 'en'},
  DeCase.dat: <String, String>{'m': 'en', 'f': 'en', 'n': 'en', 'p': 'en'},
};

/// "der", "einem", "keine" for a noun of gender [g] ("m", "f", "n", "p")
/// in case [k]; "" for "ein" before a plural.
String deArticle(DeDet d, DeCase k, String g) => switch (d) {
  DeDet.def => _defArticle[k]![g]!,
  DeDet.indef => _indefArticle[k]![g]!,
  DeDet.neg =>
    g == 'p'
        ? (k == DeCase.dat ? 'keinen' : 'keine')
        : 'k${_indefArticle[k]![g]!}',
  DeDet.none => '',
};

/// [prep] and the article together: "im", "am", "vom", "zum", "zur", or
/// "in der", "auf dem" (the contractions every German child says).
String dePrepArticle(String prep, DeDet d, DeCase k, String g) {
  final art = deArticle(d, k, g);
  if (d == DeDet.def && k == DeCase.dat) {
    if (art == 'dem') {
      switch (prep) {
        case 'in':
          return 'im';
        case 'an':
          return 'am';
        case 'von':
          return 'vom';
        case 'zu':
          return 'zum';
        case 'bei':
          return 'beim';
      }
    }
    if (art == 'der' && prep == 'zu') return 'zur';
  }
  return art.isEmpty ? prep : '$prep $art';
}

/// A German noun: the noun itself with a capital ("Bücherregal"), its
/// gender ("m", "f", "n", or "p" for a noun said only in the plural), an
/// adjective stem before it ("groß" of "großes Bücherregal"), words after it
/// that never change (" mit Tisch"), and the dative plural when it is not
/// the noun with an "n" ("Postsäcke", "Postsäcken").
class DeNoun {
  const DeNoun(this.word, this.g, {this.adj = '', this.tail = '', this.dpl});
  final String word;
  final String g;
  final String adj;
  final String tail;
  final String? dpl;

  bool get plural => g == 'p';

  /// The noun in case [k]: only a plural changes, in the dative.
  String nounIn(DeCase k) {
    if (!plural || k != DeCase.dat) return word;
    if (dpl != null) return dpl!;
    return word.endsWith('n') || word.endsWith('s') ? word : '${word}n';
  }

  /// The words of the name in case [k] after [d], the article left out:
  /// "großen Bücherregal" after "dem", "großes Bücherregal" after "ein".
  String words(DeCase k, DeDet d) {
    final noun = '${nounIn(k)}$tail';
    if (adj.isEmpty) return noun;
    final table = switch (d) {
      DeDet.def => _weak,
      DeDet.none => _strong,
      DeDet.indef => plural ? _strong : _mixed,
      DeDet.neg => _mixed,
    };
    return '$adj${table[k]![g]!} $noun';
  }

  /// The name as it stands alone: "großes Bücherregal", "Stuhl".
  String get alone => words(DeCase.nom, DeDet.none);

  /// The article and the words: "einem großen Bücherregal", "der Küche".
  String said(DeCase k, DeDet d) {
    final art = deArticle(d, k, g);
    final w = words(k, d);
    return art.isEmpty ? w : '$art $w';
  }

  /// "er", "sie", "es" (a plural "sie").
  String get er => switch (g) {
    'm' => 'er',
    'f' || 'p' => 'sie',
    _ => 'es',
  };
}

/// An area: a noun with the preposition that says one is "in" it: "in"
/// (the default: "in der Küche", "im Garten"), "auf" ("auf der Terrasse",
/// "auf dem Deck"), "an" ("am Ufer"). [datWord] is the name after the
/// article in the dative when it is not [word]: an area named with an
/// adjective ("Erste Klasse", "in der Ersten Klasse").
class DeArea {
  const DeArea(this.word, this.g, [this.prep = 'in', this.datWord]);
  final String word;
  final String g;
  final String prep;
  final String? datWord;

  /// The name in the dative, after its article.
  String get dat => datWord ?? word;

  /// The preposition with the article: "in der", "im", "auf dem", "am".
  String get prepArticle => dePrepArticle(prep, DeDet.def, DeCase.dat, g);

  /// The preposition (or its contraction, "im") and what stands between
  /// it and the name: ("in", " der "), ("im", " "), ("auf", " dem ").
  (String, String) get inParts {
    final pa = prepArticle;
    final space = pa.indexOf(' ');
    if (space < 0) return (pa, ' ');
    return (pa.substring(0, space), '${pa.substring(space)} ');
  }

  /// "in der Küche", "im Garten", "auf der Terrasse".
  String get inWord => '$prepArticle $dat';

  /// "die Küche", "der Garten": the name with its article, as a subject.
  String get theWord => '${deArticle(DeDet.def, DeCase.nom, g)} $word';
}

/// What a case is about: its noun, and what happened to it, as an
/// adjective stem ("verloren", "versteckt": "der verlorene Rubin"). Who
/// found it "hat ... gefunden" in every story (owner, 2026-12-07: nothing
/// is stolen).
class DeFind {
  const DeFind(this.noun, this.what);
  final DeNoun noun;
  final String what;
}

const String _m = 'm';
const String _f = 'f';
const String _n = 'n';
const String _p = 'p';

// ---------------------------------------------------------------------
// The tables
// ---------------------------------------------------------------------

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"; agent
/// draft, TODO 142). A mass noun keeps its singular.
const Map<String, DeNoun> dePlurals = <String, DeNoun>{
  'air mattress': DeNoun('Luftmatratzen', _p),
  'anchor winch': DeNoun('Anker', _p),
  'armchair': DeNoun('Sessel', _p),
  'ball basket': DeNoun('Ballkörbe', _p),
  'bank teller counter': DeNoun('Kassenschalter', _p),
  'bathtub': DeNoun('Badewannen', _p),
  'beach ball': DeNoun('Wasserbälle', _p),
  'beach grass': DeNoun('Strandgrasbüschel', _n),
  'bed': DeNoun('Betten', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': DeNoun('Gartenbänke', _p),
  'bicycle': DeNoun('Fahrräder', _p),
  'bin': DeNoun('Mülleimer', _p),
  'blackboard': DeNoun('Tafeln', _p),
  'boat': DeNoun('Boote', _p),
  'bookcase': DeNoun('Bücherregale', _p, adj: 'groß'),
  'bookshelf': DeNoun('Bücherregale', _p, adj: 'klein'),
  'bread oven': DeNoun('Backöfen', _p),
  'bread rack': DeNoun('Brotregale', _p),
  'bunk berth': DeNoun('Etagenbetten', _p),
  'bus': DeNoun('Busse', _p),
  'bush': DeNoun('Beerensträucher', _p),
  'canoe': DeNoun('Kanus', _p),
  'car': DeNoun('Autos', _p),
  'cardboard box': DeNoun('Kartons', _p),
  'cargo net': DeNoun('Frachtnetze', _p),
  'cart': DeNoun('Handkarren', _p),
  'chimney': DeNoun('Schornsteine', _p),
  'rope coil': DeNoun('Seilrollen', _p),
  'life ring': DeNoun('Rettungsringe', _p),
  'ventilator': DeNoun('Schiffslüfter', _p),
  'wine rack': DeNoun('Weinregale', _p),
  'aerial': DeNoun('Fernsehantennen', _p),
  'satellite dish': DeNoun('Satellitenschüsseln', _p),
  'clothes rack': DeNoun('Kleiderständer', _p),
  'corner bench': DeNoun('Eckbänke', _p),
  'corner cafe counter': DeNoun('Eckbars', _p),
  'kitchen corner counter': DeNoun('Ecktheken', _p),
  'corner desk': DeNoun('Eckschreibtische', _p),
  'corner sofa': DeNoun('Ecksofas', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': DeNoun('Verkaufstheken', _p),
  'cow': DeNoun('Kühe', _p),
  'crate': DeNoun('Holzkisten', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': DeNoun('Schulpulte', _p),
  'driver seat': DeNoun('Fahrersitze', _p),
  'duck': DeNoun('Enten', _p),
  'flower bed': DeNoun('Blumenbeete', _p),
  'flower stall': DeNoun('Blumenstände', _p),
  'food bowl': DeNoun('Futternäpfe', _p),
  'fountain': DeNoun('Brunnen', _p),
  'haystack': DeNoun('Heuhaufen', _p),
  'hedge': DeNoun('Hecken', _p),
  'kiosk': DeNoun('Kioske', _p),
  'kitchen worktop': DeNoun('Arbeitsplatten', _p),
  'ladder': DeNoun('Leitern', _p),
  'street lamp': DeNoun('Straßenlaternen', _p),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': DeNoun(
    'Standlampen',
    _p,
  ), // not Stehlampe: GEN-060 reads "stehl"
  'plank bridge': DeNoun('Bohlenstege', _p),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts.
  'park bench': DeNoun('Parkbänke', _p),
  'waterfall': DeNoun('Wasserfälle', _p),
  'bamboo': DeNoun('Bambusstauden', _p),
  'long desk': DeNoun('Bürotische', _p),
  'fallen pillar': DeNoun('Säulen', _p, adj: 'umgestürzt'),
  'lifeboat': DeNoun('Rettungsboote', _p),
  'reading lamp': DeNoun('Tischlampen', _p),
  'candle': DeNoun('Kerzen', _p),
  'long bench': DeNoun('Bänke', _p, adj: 'lang'),
  'long sofa': DeNoun('Sofas', _p, adj: 'lang'),
  'long table': DeNoun('Tische', _p, adj: 'lang'),
  'mat': DeNoun('Turnmatten', _p),
  'palm': DeNoun('Palmen', _p),
  'pastry case': DeNoun('Kuchenvitrinen', _p),
  'pig': DeNoun('Schweine', _p),
  'plant': DeNoun('Topfpflanzen', _p),
  'planter': DeNoun('Pflanzkübel', _p),
  'reeds': DeNoun('Schilfbüschel', _p),
  'rock pool': DeNoun('Felsentümpel', _p),
  'flower bush': DeNoun('Blütensträucher', _p),
  'safe': DeNoun('Tresore', _p),
  'scratching post': DeNoun('Kratzpfosten', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': DeNoun('Zugsitze', _p),
  'seat pair table': DeNoun('Sitze', _p, tail: ' mit Tisch'),
  'seesaw': DeNoun('Wippen', _p),
  'service desk': DeNoun('Serviceschalter', _p),
  'canteen counter': DeNoun('Essensausgaben', _p),
  'shelf': DeNoun('Regale', _p),
  'ship wheel': DeNoun('Steuerräder', _p),
  'shop counter': DeNoun('Kassen', _p),
  'skylight': DeNoun('Dachfenster', _p),
  'sledge': DeNoun('Schlitten', _p),
  'ski chair': DeNoun('Liftsessel', _p),
  'pylon': DeNoun('Liftstützen', _p),
  'sleigh': DeNoun('Rentierschlitten', _p),
  'slide': DeNoun('Rutschen', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': DeNoun('Zweiersofas', _p),
  'stool': DeNoun('Hocker', _p),
  'swim ring': DeNoun('Schwimmringe', _p),
  'swing': DeNoun('Schaukeln', _p),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': DeNoun('Tische', _p, adj: 'klein'),
  'toboggan': DeNoun('Holzrodel', _p),
  'tool bench': DeNoun('Werkzeugbänke', _p),
  'trough': DeNoun('Tröge', _p),
  'trunk': DeNoun('Truhen', _p),
  'umbrella': DeNoun('Sonnenschirme', _p),
  'vanity unit': DeNoun('Waschtische', _p),
  'volleyball net': DeNoun('Volleyballnetze', _p),
  'wagon': DeNoun('Holzwagen', _p),
  'wardrobe': DeNoun('Kleiderschränke', _p),
  'washer': DeNoun('Waschmaschinen', _p),
  'washing line': DeNoun('Wäscheleinen', _p),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': DeNoun('Esstische', _p),
  'trunk stack': DeNoun('Truhenstapel', _p),
  'bar counter': DeNoun('Bartheken', _p),
  'pool table': DeNoun('Billardtische', _p),
  'serving trolley': DeNoun('Servierwagen', _p),
  'coal heap': DeNoun('Kohlenhaufen', _p),
  'diving board': DeNoun('Sprungbretter', _p),
  'lane rope': DeNoun('Schwimmleinen', _p),
  'reception desk': DeNoun('Empfangstheken', _p),
};

/// Objects (`NameKind.object`), keyed by the English (UK) key; the name
/// says what English shows (`enObjects`): "large bookcase", "toy rack",
/// "berry bush". German joins words where it can ("Ecksofa", "Eckbank",
/// "Esstisch"): one word is one thing, and no name holds another's word
/// (GEN-069).
const Map<String, DeNoun> deObjects = <String, DeNoun>{
  'bed': DeNoun('Bett', _n),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': DeNoun('Teppich', _m, adj: 'rund'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': DeNoun('Tisch', _m, adj: 'klein'),
  'shelf': DeNoun('Regal', _n),
  // A "potted plant" (owner, problem 49: a Christmas tree is a plant too).
  'plant': DeNoun('Topfpflanze', _f),
  'tree': DeNoun('Baum', _m),
  'car': DeNoun('Auto', _n),
  'long table': DeNoun('Tisch', _m, adj: 'lang'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': DeNoun('Verkaufstheke', _f),
  'kitchen corner counter': DeNoun('Ecktheke', _f),
  // "Tall" and "small" as English (owner, problems 73, 77, 112: the
  // bookcase is drawn standing up, in every language "tall"; "large",
  // "groß", since 2026-12-18, owner: "one is small and the other big").
  'bookcase': DeNoun('Bücherregal', _n, adj: 'groß'),
  'bookshelf': DeNoun('Bücherregal', _n, adj: 'klein'),
  'hedge': DeNoun('Hecke', _f),
  'corner sofa': DeNoun('Ecksofa', _n),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': DeNoun('Zweiersofa', _n),
  'long sofa': DeNoun('Sofa', _n, adj: 'lang'),
  'long bench': DeNoun('Bank', _f, adj: 'lang'),
  'fence': DeNoun('Zaun', _m),
  'wardrobe': DeNoun('Kleiderschrank', _m),
  // A long narrow rug is a "Läufer" in German: one word, not "langer
  // Teppich".
  'long rug': DeNoun('Läufer', _m),
  'picnic blanket': DeNoun('Picknickdecke', _f),
  'log pile': DeNoun('Holzstapel', _m),
  'ladder': DeNoun('Leiter', _f),
  'clothes rack': DeNoun('Kleiderständer', _m),
  'piano': DeNoun('Klavier', _n),
  'bathtub': DeNoun('Badewanne', _f),
  'corner desk': DeNoun('Eckschreibtisch', _m),
  'corner bench': DeNoun('Eckbank', _f),
  'flower bed': DeNoun('Blumenbeet', _n),
  'flower bush': DeNoun('Blütenstrauch', _m),
  'apple tree': DeNoun('Apfelbaum', _m),
  'crate': DeNoun('Holzkiste', _f),
  'bin': DeNoun('Mülleimer', _m),
  'paint pot': DeNoun('Farbtopf', _m),
  'towel': DeNoun('Handtuch', _n),
  'boat': DeNoun('Boot', _n),
  'sunbed': DeNoun('Sonnenliege', _f),
  'umbrella': DeNoun('Sonnenschirm', _m),
  'palm': DeNoun('Palme', _f),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': DeNoun('Felsen', _m, adj: 'klein'),
  'canoe': DeNoun('Kanu', _n),
  'raft': DeNoun('Floß', _n),
  'volleyball net': DeNoun('Volleyballnetz', _n),
  'surfboard': DeNoun('Surfbrett', _n),
  'air mattress': DeNoun('Luftmatratze', _f),
  // The German word for a beach ball.
  'beach ball': DeNoun('Wasserball', _m),
  'swim ring': DeNoun('Schwimmring', _m),
  'big rock': DeNoun('Felsbrocken', _m),
  'dune': DeNoun('Düne', _f),
  'bush': DeNoun('Beerenstrauch', _m),
  // A log one sits on, lying on the ground.
  'log': DeNoun('Baumstamm', _m),
  // Not "Steg": that is the Jetty of the Frozen Lake.
  'footbridge': DeNoun('Holzbrücke', _f),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': DeNoun('Bohlensteg', _m),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts.
  'park bench': DeNoun('Parkbank', _f),
  'waterfall': DeNoun('Wasserfall', _m),
  'bamboo': DeNoun('Bambusstaude', _f),
  'long desk': DeNoun('Bürotisch', _m),
  'fallen pillar': DeNoun('Säule', _f, adj: 'umgestürzt'),
  'fallen tree': DeNoun('Baum', _m, adj: 'umgestürzt'),
  // One clump of reeds is one object (AddingALanguage.md): a singular.
  'reeds': DeNoun('Schilfbüschel', _n),
  'pine tree': DeNoun('Kiefer', _f),
  'duck': DeNoun('Ente', _f),
  'campfire': DeNoun('Lagerfeuer', _n),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': DeNoun('Gartenbank', _f),
  // A lamp post, "street lamp" in English (owner, 2026-12-06).
  'street lamp': DeNoun('Straßenlaterne', _f),
  'display case': DeNoun('Vitrine', _f),
  // "Serviceschalter": "Schalter" beside the bank's "Kassenschalter" in one
  // case could be confused (owner, 2026-12-12, the gameplay audit C-42).
  'service desk': DeNoun('Serviceschalter', _m),
  'kitchen worktop': DeNoun('Arbeitsplatte', _f),
  'cargo pallet': DeNoun('Frachtpalette', _f),
  'cargo net': DeNoun('Frachtnetz', _n),
  'haystack': DeNoun('Heuhaufen', _m),
  'work table': DeNoun('Arbeitstisch', _m),
  'rock pool': DeNoun('Felsentümpel', _m),
  'beach grass': DeNoun('Strandgrasbüschel', _n),
  'lane rope': DeNoun('Schwimmleine', _f),
  'ball basket': DeNoun('Ballkorb', _m),
  // Not "Werkbank": that is the workshop's workbench.
  'tool bench': DeNoun('Werkzeugbank', _f),
  // The "toy rack" (owner, 2026-12-06, TODO 261); the id is the drawing's.
  'drying rack': DeNoun('Spielzeugregal', _n),
  'snow bank': DeNoun('Schneewall', _m),
  'food bowl': DeNoun('Futternapf', _m),
  'cat bed': DeNoun('Katzenkorb', _m),
  'scratching post': DeNoun('Kratzpfosten', _m),
  'cardboard box': DeNoun('Karton', _m),
  'cat tunnel': DeNoun('Katzentunnel', _m),
  'chimney': DeNoun('Schornstein', _m),
  'rope coil': DeNoun('Seilrolle', _f),
  'life ring': DeNoun('Rettungsring', _m),
  'ventilator': DeNoun('Schiffslüfter', _m),
  'aerial': DeNoun('Fernsehantenne', _f),
  'satellite dish': DeNoun('Satellitenschüssel', _f),
  'skylight': DeNoun('Dachfenster', _n),
  'ice sculpture': DeNoun('Eisskulptur', _f),
  'coal heap': DeNoun('Kohlenhaufen', _m),
  'stalagmites': DeNoun('Stalagmiten', _p),
  // The everyday word (ChatGPT review and agent, 2026-12-07).
  'cat tree': DeNoun('Kratzbaum', _m),
  // Where a cat sits by the window.
  // "Fenstersitz" (agent and Gemini, 2026-12-07): "Fensterbank" is also the windowsill.
  'window seat': DeNoun('Fenstersitz', _m),
  'washing line': DeNoun('Wäscheleine', _f),
  'bus': DeNoun('Bus', _m),
  'hay bale': DeNoun('Heuballen', _m),
  'tractor': DeNoun('Traktor', _m),
  'cow': DeNoun('Kuh', _f),
  'pig': DeNoun('Schwein', _n),
  'trough': DeNoun('Trog', _m),
  'wagon': DeNoun('Holzwagen', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': DeNoun('Schulpult', _n),
  // A thick gym mat, "gym mat" in English (owner, 2026-12-06).
  'mat': DeNoun('Turnmatte', _f),
  'blackboard': DeNoun('Tafel', _f),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': DeNoun('Zugsitz', _m),
  'trunk': DeNoun('Truhe', _f),
  'suitcase': DeNoun('Koffer', _m),
  'stove': DeNoun('Ofen', _m),
  'barrel': DeNoun('Fass', _n),
  'wine rack': DeNoun('Weinregal', _n),
  'lifeboat': DeNoun('Rettungsboot', _n),
  // The Ship's deck things, "hatch" (the deck hatch, in place of the coil
  // of rope since 2026-12-11) and "anchor" in English (problem 79).
  'deck hatch': DeNoun('Luke', _f),
  'anchor winch': DeNoun('Anker', _m),
  'tent': DeNoun('Zelt', _n),
  'pool table': DeNoun('Billardtisch', _m),
  'diving board': DeNoun('Sprungbrett', _n),
  'fountain': DeNoun('Brunnen', _m),
  'swing': DeNoun('Schaukel', _f),
  'slide': DeNoun('Rutsche', _f),
  'seesaw': DeNoun('Wippe', _f),
  'statue': DeNoun('Statue', _f),
  'vase': DeNoun('Vase', _f),
  'skeleton': DeNoun('Skelett', _n),
  'armchair': DeNoun('Sessel', _m),
  'fireplace': DeNoun('Kamin', _m),
  // The decorated tree, "Christmas tree" in English (owner, 2026-12-01).
  'fir tree': DeNoun('Weihnachtsbaum', _m),
  'snow pile': DeNoun('Schneehaufen', _m),
  'lantern': DeNoun('Laterne', _f),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). English shows the reading lamp as a "reading
  // lamp"; German's one word holds no other object's name (GEN-069).
  'floor lamp': DeNoun('Standlampe', _f), // agent draft, TODO 142
  'reading lamp': DeNoun('Tischlampe', _f),
  'candle': DeNoun('Kerze', _f),
  // Three sledges in some places: Santa's sleigh, a child's sledge and a
  // long wooden toboggan, three words (GEN-069).
  'sleigh': DeNoun('Rentierschlitten', _m),
  'sledge': DeNoun('Schlitten', _m),
  'toboggan': DeNoun('Holzrodel', _m),
  'workbench': DeNoun('Werkbank', _f),
  'stool': DeNoun('Hocker', _m),
  'sack': DeNoun('Sack', _m),
  'postbox': DeNoun('Briefkasten', _m),
  'ice hole': DeNoun('Eisloch', _n),
  'stall': DeNoun('Marktstand', _m),
  'screen': DeNoun('Bildschirm', _m),
  'server': DeNoun('Server', _m),
  'beanbag': DeNoun('Sitzsack', _m),
  'printer': DeNoun('Drucker', _m),
  'bunk': DeNoun('Pritsche', _f),
  // "bunk bed" and "seat with a table" in English (problems 52 and 60).
  'bunk berth': DeNoun('Etagenbett', _n),
  'seat pair table': DeNoun('Sitz', _m, tail: ' mit Tisch'),
  'luggage rack': DeNoun('Gepäckablage', _f),
  'dining table': DeNoun('Esstisch', _m),
  'reception desk': DeNoun('Empfangstheke', _f),
  'feed bin': DeNoun('Futterkiste', _f),
  // "pile of trunks", "mail bags" (owner, 2026-12-04).
  'trunk stack': DeNoun('Truhenstapel', _m),
  'mail sacks': DeNoun('Postsäcke', _p),
  'bar counter': DeNoun('Bartheke', _f),
  // The new26 objects, as English shows them (owner, 2026-12-05).
  'shop counter': DeNoun('Kasse', _f),
  'praline counter': DeNoun('Pralinentheke', _f),
  'coffee bar': DeNoun('Espressotheke', _f),
  'toy counter': DeNoun('Teddytheke', _f),
  'pastry case': DeNoun('Kuchenvitrine', _f),
  'canteen counter': DeNoun('Essensausgabe', _f),
  'bank teller counter': DeNoun('Kassenschalter', _m),
  'vanity unit': DeNoun('Waschtisch', _m),
  'larder shelves': DeNoun('Vorratsregal', _n),
  // "parcel bench": not "Packtisch", which reads as the Wrapping Room's.
  'wrapping table': DeNoun('Pakettisch', _m),
  // "corner bar": not "Ecktheke", the kitchen corner counter of the same café.
  'corner cafe counter': DeNoun('Eckbar', _f),
  'chocolate fountain': DeNoun('Schokobrunnen', _m),
  'sweet jar shelf': DeNoun('Bonbonregal', _n),
  'coffee sacks': DeNoun('Bohnensäcke', _p),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "Tortenständer" until then).
  'cake stand': DeNoun('Torte', _f),
  'toy shelf': DeNoun('Teddyregal', _n),
  'bread oven': DeNoun('Backofen', _m),
  'bread rack': DeNoun('Brotregal', _n),
  'flower stall': DeNoun('Blumenstand', _m),
  'spice sacks': DeNoun('Gewürzsäcke', _p),
  'safe': DeNoun('Tresor', _m),
  'ship wheel': DeNoun('Steuerrad', _n),
  'deckchair': DeNoun('Liegestuhl', _m),
  'camp chair': DeNoun('Klappstuhl', _m),
  'saddle rack': DeNoun('Sattelhalter', _m),
  // A basin on its own stand; the vanity unit is the "Waschtisch".
  'washstand': DeNoun('Waschgestell', _n),
  'serving trolley': DeNoun('Servierwagen', _m),
  'control desk': DeNoun('Steuerpult', _n),
  'driver seat': DeNoun('Fahrersitz', _m),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  'train nose': DeNoun('Zugfront', _f),
  'control console': DeNoun('Schalttafel', _f),
  'locker': DeNoun('Spind', _m),
  'trophy': DeNoun('Pokal', _m),
  'speaker': DeNoun('Lautsprecher', _m),
  'bicycle': DeNoun('Fahrrad', _n),
  'washer': DeNoun('Waschmaschine', _f),
  'kiosk': DeNoun('Kiosk', _m),
  'cart': DeNoun('Handkarren', _m),
  'drum kit': DeNoun('Schlagzeug', _n),
  'hammock': DeNoun('Hängematte', _f),
  'cactus': DeNoun('Kaktus', _m),
  // Not "Brunnen": that is the fountain.
  'well': DeNoun('Ziehbrunnen', _m),
  'camel': DeNoun('Kamel', _n),
  // Not "Spalte": that is the column of the grid.
  'pillar': DeNoun('Säule', _f),
  'rickshaw': DeNoun('Rikscha', _f),
  'mannequin': DeNoun('Schaufensterpuppe', _f),
  'phone box': DeNoun('Telefonzelle', _f),
  'barrier': DeNoun('Absperrung', _f),
  'basket': DeNoun('Korb', _m),
  // A clock on a post, "street clock" in English (owner, problem 103).
  'clock': DeNoun('Straßenuhr', _f),
  'planter': DeNoun('Pflanzkübel', _m),
  // Drawn as a chair lift (owner, 2026-12-04); not "Lift", the area.
  'ski lift': DeNoun('Sessellift', _m),
  // The lift of concept C (GEN-103, 2026-12-13; agent draft, TODO 142).
  'pylon': DeNoun('Liftstütze', _f),
  'ski chair': DeNoun('Liftsessel', _m),
  'ski rack': DeNoun('Skiständer', _m),
  // Not "Treppe": the Stairwell is the "Treppenhaus".
  'steps': DeNoun('Stufen', _p),
};

/// The objects one is "in" and not "on" (English `enInKinds`): only a cat
/// is ever on them, so only a Cats sentence says it ("in einem **Baum**").
const Set<String> deInKinds = <String>{
  'tree', 'apple tree', 'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  // The bathtub, for everyone (owner, 2026-12-07, problem 118,
  // "Everyone, every mode"; `inObjectKinds`).
  'bathtub',
  // "im Zelt" (owner, 2026-12-09, R08).
  'tent',
};

/// Areas (`NameKind.area`), each with its preposition, as English shows
/// them (`enAreas`: "Hills", "Shore", "Slope"). Written on a narrow tab:
/// the short word wins. "place|key" is the word of one place (a "Cabin"
/// is a hut in the forest and a cabin on the ship).
const Map<String, DeArea> deAreas = <String, DeArea>{
  'Kitchen': DeArea('Küche', _f),
  'Bedroom': DeArea('Schlafzimmer', _n),
  'Bathroom': DeArea('Bad', _n),
  'Living Room': DeArea('Wohnzimmer', _n),
  'Hall': DeArea('Diele', _f),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': DeArea('Treppenflur', _m),
  // The school's Hall is its assembly hall, as in every language (owner,
  // 2026-12-06, the drawing: long benches in rows).
  'school|Hall': DeArea('Aula', _f),
  'school_xmas|Hall': DeArea('Aula', _f),
  'museum|Hall': DeArea('Halle', _f),
  'Garden': DeArea('Garten', _m),
  'Garage': DeArea('Garage', _f),
  // "auf dem Sand" (2026-12-13, after the owner's English ruling of 09:30:
  // "im Sand" reads as buried in it; "im" until then).
  'Sand': DeArea('Sand', _m, 'auf'),
  'Sea': DeArea('Meer', _n, 'auf'),
  'Pier': DeArea('Seebrücke', _f, 'auf'),
  'Cafe': DeArea('Café', _n),
  // "Hills" in English (problem 80: the dune is an object of the beach).
  'Dunes': DeArea('Hügel', _p, 'auf', 'Hügeln'),
  // "Shore" in English (problem 80: the rocks are objects).
  'Rocks': DeArea('Küste', _f, 'an'),
  'Clearing': DeArea('Lichtung', _f, 'auf'),
  // "Evergreens" in English: the pine tree is an object.
  'Pines': DeArea('Nadelwald', _m),
  // "am" (owner, 2026-12-12, the gameplay audit C-46: asked of ChatGPT and
  // Gemini, both "am Teich / am See"; docs/features/Translation.md). "auf"
  // until then.
  'Lake': DeArea('See', _m, 'an'),
  'Cabin': DeArea('Hütte', _f),
  'ship|Cabin': DeArea('Kajüte', _f),
  'Path': DeArea('Weg', _m, 'auf'),
  'Cave': DeArea('Höhle', _f),
  'Street': DeArea('Straße', _f, 'auf'),
  'Shop': DeArea('Laden', _m),
  'Square': DeArea('Platz', _m, 'auf'),
  // Not "Bank": that is the bench, in the same city.
  'Bank': DeArea('Bankfiliale', _f),
  'Park': DeArea('Park', _m),
  'Barn': DeArea('Scheune', _f),
  'Field': DeArea('Acker', _m, 'auf'),
  'camp|Field': DeArea('Wiese', _f, 'auf'),
  'Yard': DeArea('Hof', _m, 'auf'),
  'school|Yard': DeArea('Schulhof', _m, 'auf'),
  'House': DeArea('Haus', _n),
  // "am" (owner, 2026-12-12, the gameplay audit C-46: asked of ChatGPT and
  // Gemini, both "am Teich / am See"; docs/features/Translation.md). "auf"
  // until then.
  'Pond': DeArea('Teich', _m, 'an'),
  // The stream (GEN-094, 2026-12-11; agent draft).
  'Stream': DeArea('Bach', _m),
  'Orchard': DeArea('Obstgarten', _m),
  'Classroom': DeArea('Klassenraum', _m),
  'Library': DeArea('Bibliothek', _f),
  'Gym': DeArea('Turnhalle', _f),
  'Canteen': DeArea('Kantine', _f),
  'Engine': DeArea('Lok', _f),
  'First Class': DeArea('1. Klasse', _f),
  'Second Class': DeArea('2. Klasse', _f),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  '1st Class': DeArea('1. Klasse', _f),
  '2nd Class': DeArea('2. Klasse', _f),
  'Buffet': DeArea('Bistrowagen', _m),
  'Baggage Van': DeArea('Packwagen', _m),
  'Ticket Hall': DeArea('Schalterhalle', _f),
  'Waiting Room': DeArea('Wartesaal', _m),
  'Station Cafe': DeArea('Bahnhofscafé', _n),
  'Parcels': DeArea('Paketannahme', _f),
  'Cloakroom': DeArea('Gepäckaufbewahrung', _f),
  'Platform 1': DeArea('Gleis 1', _n, 'an'),
  'Platform 2': DeArea('Gleis 2', _n, 'an'),
  'Platform 3': DeArea('Gleis 3', _n, 'an'),
  'Forecourt': DeArea('Bahnhofsvorplatz', _m, 'auf'),
  // "Restaurant" and "Baggage Car" in English.
  'Dining Car': DeArea('Speisewagen', _m),
  'Sleeper': DeArea('Schlafwagen', _m),
  'Luggage Car': DeArea('Gepäckwagen', _m),
  'Deck': DeArea('Deck', _n, 'auf'),
  'Bridge': DeArea('Brücke', _f, 'auf'),
  'Galley': DeArea('Kombüse', _f),
  'Hold': DeArea('Laderaum', _m),
  'Bow': DeArea('Bug', _m, 'an'),
  // "Fire Circle" in English.
  'Fire Ring': DeArea('Feuerstelle', _f, 'an'),
  // "Campsite" in English: not "Zeltplatz", the tent is an object.
  'Tents': DeArea('Campingplatz', _m, 'auf'),
  'Woods': DeArea('Wald', _m),
  'Lobby': DeArea('Lobby', _f),
  'Suite': DeArea('Suite', _f),
  'Attic': DeArea('Dachboden', _m, 'auf'),
  'Bar': DeArea('Bar', _f),
  'Pool': DeArea('Pool', _m),
  'Lawn': DeArea('Rasen', _m, 'auf'),
  'Playground': DeArea('Spielplatz', _m, 'auf'),
  // "Garden" in English: the flower bush is an object.
  'Rose Garden': DeArea('Garten', _m),
  'Gallery': DeArea('Galerie', _f),
  'Dino Room': DeArea('Dinosaal', _m),
  // Natural for a museum shop (ChatGPT, 2026-12-08, the German
  // walkthrough, A4; "Souvenirladen" until then).
  'Gift Shop': DeArea('Museumsshop', _m),
  'Cafe Room': DeArea('Gastraum', _m),
  'Reading Nook': DeArea('Leseecke', _f),
  'Nap Room': DeArea('Ruheraum', _m),
  'Play Room': DeArea('Spielzimmer', _n),
  // "Flower Paths" in English, which one is "on" (owner, 2026-12-06).
  'Flower Rows': DeArea('Blumenwege', _p, 'auf', 'Blumenwegen'),
  'Greenhouse': DeArea('Gewächshaus', _n),
  // "Tulip Garden", never "among the tulips" (GEN-076).
  'Tulip Beds': DeArea('Tulpengarten', _m),
  'Tea Garden': DeArea('Teegarten', _m),
  // "Tool Shed" in English.
  'Potting Shed': DeArea('Schuppen', _m),
  'Canal Side': DeArea('Kanalufer', _n, 'an'),
  'Canal': DeArea('Kanal', _m, 'auf'),
  'Boulevard': DeArea('Boulevard', _m, 'auf'),
  'Bakery': DeArea('Bäckerei', _f),
  'Bistro': DeArea('Bistro', _n),
  'Terrace': DeArea('Terrasse', _f, 'auf'),
  // "Pavement" in English: the kiosk is an object.
  'Kiosk Corner': DeArea('Gehweg', _m, 'auf'),
  'Plaza': DeArea('Platz', _m, 'auf'),
  'Bookshop': DeArea('Buchladen', _m),
  // Not "Treppe": the steps are an object of the building.
  'Stairwell': DeArea('Treppenhaus', _n),
  'Laundry': DeArea('Waschküche', _f),
  'Roof Terrace': DeArea('Dachterrasse', _f, 'auf'),
  'Courtyard': DeArea('Innenhof', _m),
  'Basement': DeArea('Keller', _m),
  'Wine Cellar': DeArea('Weinkeller', _m),
  // The Balcony, "on" it in every language (owner, problem 108).
  'Balcony': DeArea('Balkon', _m, 'auf'),
  'Alley': DeArea('Gasse', _f),
  'Roofs': DeArea('Dächer', _p, 'auf', 'Dächern'),
  // "Yard" in English.
  'Back Yard': DeArea('Hinterhof', _m),
  'Parlour': DeArea('Stube', _f),
  'Pantry': DeArea('Speisekammer', _f),
  'Porch': DeArea('Veranda', _f, 'auf'),
  'Snowy Yard': DeArea('Hof', _m, 'auf'),
  'school_xmas|Snowy Yard': DeArea('Schulhof', _m, 'auf'),
  // "Toy Workshop" in English (owner, 2026-12-06, TODO 261).
  'Toy Bench': DeArea('Werkstatt', _f),
  // "Art Room" in English.
  'Paint Room': DeArea('Malraum', _m),
  // Not "Packraum": the parcel bench is the "Pakettisch".
  'Wrapping Room': DeArea('Einpackraum', _m),
  'Store Room': DeArea('Lagerraum', _m),
  'Mail Room': DeArea('Poststelle', _f),
  'Break Room': DeArea('Pausenraum', _m),
  'Loading Bay': DeArea('Laderampe', _f, 'an'),
  // The stalls, not the whole stable (ChatGPT final + Gemini + agent,
  // 2026-12-07, open rows; "Stall" until then).
  'Stalls': DeArea('Stallboxen', _p),
  // "Loft" in English: the hay bale is an object.
  'Hay Loft': DeArea('Dachboden', _m, 'auf'),
  'Tack Room': DeArea('Sattelkammer', _f),
  // "Storehouse" in English: the sleigh is an object.
  'Sleigh Shed': DeArea('Speicher', _m),
  'Paddock': DeArea('Koppel', _f, 'auf'),
  'Frozen Pond': DeArea('Eisteich', _m, 'auf'),
  'Frozen Stream': DeArea('Eisbach', _m, 'auf'),
  // "Woods" in English.
  'Pine Wood': DeArea('Wald', _m),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': DeArea('Bahnsteig', _m, 'auf'),
  'Meadow': DeArea('Wiese', _f, 'auf'),
  'Pine Forest': DeArea('Wald', _m),
  'Market': DeArea('Markt', _m, 'auf'),
  'Post Office': DeArea('Postamt', _n),
  // "Skating Rink" in English.
  'Ice Rink': DeArea('Eisbahn', _f, 'auf'),
  'Skating Rink': DeArea('Eisbahn', _f, 'auf'),
  // "Lane" in English.
  'Snowy Lane': DeArea('Gasse', _f),
  'Inn': DeArea('Gasthaus', _n),
  'Christmas Market': DeArea('Adventsmarkt', _m, 'auf'),
  'Town Hall': DeArea('Rathaus', _n),
  // "Square" in English: the street clock is an object.
  'Clock Square': DeArea('Platz', _m, 'auf'),
  'Toy Shop': DeArea('Spielzeugladen', _m),
  // Not "Pralinenladen": the praline counter stands in it.
  'Chocolate Shop': DeArea('Chocolaterie', _f),
  'Snowy Park': DeArea('Park', _m),
  'Carol Hall': DeArea('Chorsaal', _m),
  'Bus Stop': DeArea('Haltestelle', _f, 'an'),
  'Department Store': DeArea('Kaufhaus', _n),
  'Avenue': DeArea('Allee', _f, 'auf'),
  'Coffee House': DeArea('Kaffeehaus', _n),
  'Rooftop Garden': DeArea('Dachgarten', _m),
  // The hall, not the whole station (ChatGPT final + Gemini, 2026-12-07,
  // open rows; "Bahnhof" until then).
  'Station Hall': DeArea('Bahnhofshalle', _f),
  // The ski resort's groomed run (GEN-103, 2026-12-13), the Slope's word
  // until then; its Car Park is the "Parkplatz" of the list.
  'Piste': DeArea('Piste', _f, 'auf'),
  'Chalet': DeArea('Chalet', _n),
  // Not "Skiverleih": the ski rack is an object.
  'Rental Hut': DeArea('Verleih', _m),
  'Sun Terrace': DeArea('Terrasse', _f, 'auf'),
  'Summit': DeArea('Gipfel', _m, 'auf'),
  // "Ice everywhere" (owner, 2026-12-06); the ice hole is cut in it.
  'Open Ice': DeArea('Eis', _n, 'auf'),
  'Fishing Hut': DeArea('Anglerhütte', _f),
  'Jetty': DeArea('Steg', _m, 'auf'),
  'Shore': DeArea('Ufer', _n, 'an'),
  // "Shed" in English (owner, problem 101).
  'Boat House': DeArea('Schuppen', _m),
  'Pine Point': DeArea('Kiefernlandzunge', _f, 'auf'),
  'Warming Hut': DeArea('Wärmehütte', _f),
  // "Garden", "Lawn", "Path", "Slope" in English.
  'Snowy Garden': DeArea('Garten', _m),
  'Snowy Lawn': DeArea('Wiese', _f, 'auf'),
  'Snowy Path': DeArea('Weg', _m, 'auf'),
  // Not "Rodelhang": the toboggan is the "Holzrodel".
  'Sledge Hill': DeArea('Hang', _m, 'an'),
  // Places in no pack yet (lib/data/more_settings.dart).
  'Spring': DeArea('Quelle', _f, 'an'),
  'Palm Grove': DeArea('Hain', _m),
  'Caravan Camp': DeArea('Karawanenlager', _n),
  'High Dunes': DeArea('Dünen', _p),
  'Well Yard': DeArea('Brunnenhof', _m, 'auf'),
  'Ruins': DeArea('Ruinen', _p),
  'Trading Tent': DeArea('Handelszelt', _n),
  'River': DeArea('Fluss', _m, 'auf'),
  'Riverbank': DeArea('Flussufer', _n, 'an'),
  'Temple': DeArea('Tempel', _m),
  'Tree House': DeArea('Baumhaus', _n),
  'Base Camp': DeArea('Basislager', _n),
  'Waterfall': DeArea('Wasserfall', _m, 'an'),
  'Thicket': DeArea('Dickicht', _n),
  'Spice Lane': DeArea('Gewürzgasse', _f),
  'Carpet Shop': DeArea('Teppichladen', _m),
  'Tea House': DeArea('Teehaus', _n),
  'Lamp Shop': DeArea('Lampenladen', _m),
  'Old Gate': DeArea('Altes Tor', _n, 'an', 'Alten Tor'),
  'Main Road': DeArea('Hauptstraße', _f, 'auf'),
  'Tea Stall': DeArea('Teestand', _m, 'an'),
  'Temple Steps': DeArea('Tempeltreppe', _f, 'auf'),
  'Sweet Shop': DeArea('Süßwarenladen', _m),
  'Tailor': DeArea('Schneiderei', _f),
  'Ghat': DeArea('Ghat', _m, 'an'),
  'High Street': DeArea('Hauptstraße', _f, 'auf'),
  'Pub': DeArea('Pub', _m),
  'Tea Room': DeArea('Teestube', _f),
  'Green': DeArea('Wiese', _f, 'auf'),
  'Tube Station': DeArea('U-Bahn-Station', _f),
  'Open Office': DeArea('Großraumbüro', _n),
  'Meeting Room': DeArea('Besprechungsraum', _m),
  'Server Room': DeArea('Serverraum', _m),
  'Reception': DeArea('Empfang', _m),
  'Lounge': DeArea('Lounge', _f),
  'Print Room': DeArea('Druckraum', _m),
  'Front Desk': DeArea('Wache', _f),
  'Detectives': DeArea('Ermittler', _p, 'bei', 'Ermittlern'),
  'Cells': DeArea('Zellen', _p),
  'Interview Room': DeArea('Gesprächsraum', _m),
  'Evidence Room': DeArea('Beweisraum', _m),
  'Car Park': DeArea('Parkplatz', _m, 'auf'),
  'Stage': DeArea('Bühne', _f, 'auf'),
  'Stands': DeArea('Tribüne', _f, 'auf'),
  'Backstage': DeArea('Backstage', _m),
  'Practice Room': DeArea('Trainingsraum', _m),
  'Snack Bar': DeArea('Imbiss', _m),
  'Entrance': DeArea('Eingang', _m),
  'Commentary Box': DeArea('Sprecherkabine', _f),
  'Main Stage': DeArea('Hauptbühne', _f, 'auf'),
  'Crowd Field': DeArea('Festwiese', _f, 'auf'),
  'Food Court': DeArea('Essensmeile', _f, 'auf'),
  'Campsite': DeArea('Campingplatz', _m, 'auf'),
  'Chill-Out Tent': DeArea('Ruhezelt', _n),
  'Ticket Gate': DeArea('Einlass', _m),
  // Areas of the lessons and the glossary's pictures.
  'Restaurant': DeArea('Restaurant', _n),
  'Road': DeArea('Landstraße', _f, 'auf'),
  'Station': DeArea('Bahnhof', _m),
  'Study': DeArea('Arbeitsraum', _m),
};

/// Grids (`NameKind.grid`): said after the word "Raster" ("auf dem Raster
/// **Obergeschoss**"), so a grid needs no gender. The British "First
/// Floor" is the German "Obergeschoss".
const Map<String, String> deGrids = <String, String>{
  'Downstairs': 'Erdgeschoss',
  'Upstairs': 'Obergeschoss',
  'North Beach': 'Nordstrand',
  'South Beach': 'Südstrand',
  'East Woods': 'Ostwald',
  'West Woods': 'Westwald',
  'Old Town': 'Altstadt',
  'New Town': 'Neustadt',
  'Farmyard': 'Hofplatz',
  'Fields': 'Äcker',
  'Ground Floor': 'Erdgeschoss',
  'First Floor': 'Obergeschoss',
  'Front Cars': 'Vordere Wagen',
  'Rear Cars': 'Hintere Wagen',
  'Upper Deck': 'Oberdeck',
  'Lower Deck': 'Unterdeck',
  // The shore and the slope themselves ("Seeseite", "Hangseite" named a
  // side facing them; ChatGPT review and agent, 2026-12-07, second round).
  'Lakeside': 'Seeufer',
  'Hillside': 'Hang',
  'North Park': 'Nordpark',
  'South Park': 'Südpark',
  'Toy Floor': 'Spielzeugetage',
  'Packing Floor': 'Pack-Etage',
  'Stalls': 'Stallboxen',
  'Paddock': 'Koppel',
  'Upper Village': 'Oberdorf',
  'Lower Village': 'Unterdorf',
  'Arena Floor': 'Arenaebene',
  'Upper Level': 'Oberrang',
  'Lower Floors': 'Untere Etagen',
  'Upper Floors': 'Obere Etagen',
  'Left Bank': 'Linkes Ufer',
  'Right Bank': 'Rechtes Ufer',
  'Old Market': 'Alter Markt',
  'New Market': 'Neuer Markt',
  'Main Field': 'Hauptwiese',
  'Far Field': 'Hintere Wiese',
  'East Oasis': 'Ostoase',
  'West Oasis': 'Westoase',
  'North Bank': 'Nordufer',
  'South Bank': 'Südufer',
  'Old Bazaar': 'Alter Basar',
  'New Bazaar': 'Neuer Basar',
  'North Side': 'Nordseite',
  'South Side': 'Südseite',
  // The English "Old Town" in every language (owner, 2026-12-08: "make sure
  // all languages translate the same"); "Oberstadt" until then.
  'Uptown': 'Altstadt',
  'Downtown': 'Innenstadt',
  'Upper Slope': 'Oberer Hang',
  'Lower Slope': 'Unterer Hang',
  'North Shore': 'Nordufer',
  'South Shore': 'Südufer',
  'Roofs': 'Dächer',
  'Street': 'Straße',
  'Cabin': 'Hütte',
  'Yard': 'Hof',
};

/// Places (`NameKind.place`), by the id a case header stores.
const Map<String, String> dePlaces = <String, String>{
  'home': 'Zuhause',
  'beach': 'Strand',
  'forest': 'Wald',
  'city': 'Stadt',
  'farm': 'Bauernhof',
  'school': 'Schule',
  'train': 'Zug',
  'ship': 'Schiff',
  'camp': 'Zeltlager',
  'hotel': 'Hotel',
  'park': 'Park',
  'museum': 'Museum',
  'cabin': 'Winterhütte',
  'workshop': 'Werkstatt',
  'stable': 'Rentierstall',
  'village': 'Dorf',
  'office': 'IT-Büro',
  'police': 'Polizeiwache',
  'arena': 'E-Sport-Arena',
  'festival': 'Musikfestival',
  'desert': 'Wüstenoase',
  'jungle': 'Dschungel',
  'cairo': 'Basar in Kairo',
  // Owner, 2026-12-08 (the German walkthrough, Q3): "Indische Straße"
  // read as a street's proper name.
  'india': 'Straße in Indien',
  'london': 'London',
  'wintertown': 'Winterstädtchen',
  'wintercity': 'Winterstadt',
  'ski': 'Skipiste',
  'frozenlake': 'Zugefrorener See',
  'snowtrain': 'Schneezug',
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Dampfzug',
  'ship_vintage': 'Ozeandampfer',
  'hotel_vintage': 'Grandhotel',
  'winterpark': 'Winterpark',
  'school_xmas': 'Weihnachtsschule',
  'grandma': 'Omas Haus',
  'home_cat': 'Zuhause',
  'farm_cat': 'Bauernhof',
  'flowers': 'Blumenmarkt',
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Pariser Kreuzung" until then).
  'paris': 'Paris',
  'flats': 'Wohnhaus',
  'catcafe': 'Katzencafé',
  'rooftops': 'Auf den Dächern',
};

/// Looks (`NameKind.trait`).
const Map<String, DeNoun> deTraits = <String, DeNoun>{
  'hat': DeNoun('Hut', _m),
  'glasses': DeNoun('Brille', _f),
  'scarf': DeNoun('Schal', _m),
};

/// Door and window (`NameKind.opening`).
const Map<String, DeNoun> deOpenings = <String, DeNoun>{
  'door': DeNoun('Tür', _f),
  'window': DeNoun('Fenster', _n),
};

/// What a case is about: the ten lost things of the detective (nothing is
/// stolen, owner, 2026-12-07), the ten cat finds, each with what happened
/// to it ("verloren", "versteckt", as English "lost", "hidden").
const Map<String, DeFind> deFinds = <String, DeFind>{
  'ruby': DeFind(DeNoun('Rubin', _m), 'verloren'),
  'wallet': DeFind(DeNoun('Geldbörse', _f), 'verloren'),
  'necklace': DeFind(DeNoun('Halskette', _f), 'verloren'),
  'crown': DeFind(DeNoun('Krone', _f), 'verloren'),
  'pocket_watch': DeFind(DeNoun('Taschenuhr', _f), 'verloren'),
  'painting': DeFind(DeNoun('Gemälde', _n), 'verloren'),
  'gold_coin': DeFind(DeNoun('Goldmünze', _f), 'verloren'),
  'diamond_ring': DeFind(DeNoun('Diamantring', _m), 'verloren'),
  'key': DeFind(DeNoun('Schlüssel', _m), 'verloren'),
  'piggy_bank': DeFind(DeNoun('Sparschwein', _n), 'verloren'),
  'mouse': DeFind(DeNoun('Maus', _f), 'versteckt'),
  'kitten': DeFind(DeNoun('Kätzchen', _n), 'verloren'),
  'fish': DeFind(DeNoun('Fisch', _m), 'versteckt'),
  'wool': DeFind(DeNoun('Wollknäuel', _n), 'verloren'),
  'toy_bird': DeFind(DeNoun('Spielzeugvogel', _m), 'versteckt'),
  'collar_bell': DeFind(DeNoun('Halsbandglöckchen', _n), 'verloren'),
  'feather_toy': DeFind(DeNoun('Federspielzeug', _n), 'versteckt'),
  'treat_bag': DeFind(DeNoun('Leckerlitüte', _f), 'versteckt'),
  'sardine_tin': DeFind(DeNoun('Sardinendose', _f), 'versteckt'),
  'sock': DeFind(DeNoun('Socke', _f), 'verloren'),
};

/// What is lost at Christmas (`NameKind.lost`).
const Map<String, DeFind> deLost = <String, DeFind>{
  'present': DeFind(DeNoun('Geschenk', _n), 'verloren'),
  'star': DeFind(DeNoun('Stern', _m), 'verloren'),
  // "Sleigh bell" (owner, 2026-12-03).
  'bell': DeFind(DeNoun('Schlittenglocke', _f), 'verloren'),
  'mitten': DeFind(DeNoun('Fäustling', _m), 'verloren'),
  'candy_cane': DeFind(DeNoun('Zuckerstange', _f), 'verloren'),
  'snow_globe': DeFind(DeNoun('Schneekugel', _f), 'verloren'),
  // Not "Socke": that is the cats' sock.
  'stocking': DeFind(DeNoun('Weihnachtsstrumpf', _m), 'verloren'),
  // A door wreath with a bow, as drawn.
  'wreath': DeFind(DeNoun('Türkranz', _m), 'verloren'),
  'toy_train': DeFind(DeNoun('Spielzeugzug', _m), 'verloren'),
  'toy_drum': DeFind(DeNoun('Spielzeugtrommel', _f), 'verloren'),
};

/// Santa and Mrs Claus in German (owner, 2026-12-03: "Local in every
/// language"); the discs keep S and M. "Weihnachtsmann" takes its article
/// in a sentence ("der **Weihnachtsmann**"); "Frau Weihnachtsmann" is said
/// as a name.
const Map<String, String> deCast = <String, String>{
  'Santa': 'Weihnachtsmann',
  'Mrs Claus': 'Frau Weihnachtsmann',
};

/// The name as a sentence says it in case [k]: "der Weihnachtsmann" with
/// its article, every other name as it is. [first] at the start of a
/// sentence ("Der").
String deNameArticle(String name, DeCase k, {bool first = false}) {
  if (name != 'Weihnachtsmann') return '';
  final art = deArticle(DeDet.def, k, _m);
  return '${first ? '${art[0].toUpperCase()}${art.substring(1)}' : art} ';
}

// ---------------------------------------------------------------------
// The pieces every German sentence is made of
// ---------------------------------------------------------------------

mixin DeCommon on WordingBase {
  /// The noun of object [kind] of case [c].
  DeNoun objectNoun(CaseDef c, int kind) {
    final key = c.kinds[kind].name;
    return deObjects[key] ?? DeNoun(key, _m);
  }

  /// The noun of object [kind] as a rule line names it: the plural of
  /// [dePlurals] when the case has two or more ([severalOf]; owner,
  /// 2026-12-07, problem 127): "außer den Topfpflanzen".
  DeNoun ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? dePlurals[c.kinds[kind].name] : null) ??
      objectNoun(c, kind);

  /// The noun of area [a] of case [c], as its place says it.
  DeArea areaNoun(CaseDef c, int a) {
    final key = c.areas[a].name;
    return placed(deAreas, key, c.setting) ?? DeArea(key, _m);
  }

  /// "Spalte 2, Zeile 3": the column first, as English (APP-GAM-014).
  @override
  String squareName(int col, int row) => 'Spalte ${col + 1}, Zeile ${row + 1}';

  /// The grid [g] of case [c]: "Obergeschoss".
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// What the case is about.
  DeFind findEntry(Find find) =>
      deLost[find.key] ??
      deFinds[find.key] ??
      DeFind(DeNoun(find.name, _m), 'verloren');

  /// True when the story is the cats' own (not a Christmas case).
  bool cats(CaseDef c, Mode mode) => mode == Mode.cat && c.lost == null;

  /// True when person [p] is the silent piece, said as a thing ("die
  /// Maus" as "der Rubin"; tutorial audit B1).
  bool isThing(CaseDef c, int p) => p == c.silent;

  /// The gender person [p] is spoken of in: "m" for a man, a tom cat, a
  /// boy; "f" for a woman; a thing's own noun's ("n" for "das Geschenk").
  String pieceGender(CaseDef c, int p, Mode mode) => isThing(c, p)
      ? findEntry(findOf(c, mode)).noun.g
      : (c.people[p].gender == Gender.male ? 'm' : 'f');

  /// "**Ben**", "der **Weihnachtsmann**", or "dem **Rubin**" for the
  /// silent piece, in case [k]. [first] at the start of a sentence.
  String piece(
    CaseDef c,
    int p,
    Mode mode, {
    DeCase k = DeCase.nom,
    bool first = false,
  }) {
    if (!isThing(c, p)) {
      final who = personName(c.people[p]);
      return '${deNameArticle(who, k, first: first)}**$who**';
    }
    final noun = findEntry(findOf(c, mode)).noun;
    final art = deArticle(DeDet.def, k, noun.g);
    return '${first ? capital(art) : art} **${noun.words(k, DeDet.def)}**';
  }

  /// "von **Ben**", "vom **Weihnachtsmann**", "vom **Rubin**", "von der
  /// **Maus**".
  String pieceVon(CaseDef c, int p, Mode mode) {
    if (!isThing(c, p)) {
      final who = personName(c.people[p]);
      return who == 'Weihnachtsmann' ? 'vom **$who**' : 'von **$who**';
    }
    final noun = findEntry(findOf(c, mode)).noun;
    return '${dePrepArticle('von', DeDet.def, DeCase.dat, noun.g)} '
        '**${noun.words(DeCase.dat, DeDet.def)}**';
  }

  /// "für **Cora**", "für den **Weihnachtsmann**", "für die **Maus**".
  String pieceFuer(CaseDef c, int p, Mode mode) =>
      'für ${piece(c, p, mode, k: DeCase.acc)}';

  /// The lost thing a Christmas case puts in the silent place has a name
  /// in the list of people ("Star"): it is said in German ("Stern").
  /// Santa and Mrs Claus are "Weihnachtsmann" and "Frau Weihnachtsmann"
  /// (owner, 2026-12-03); everybody else keeps their name and letter.
  @override
  String personName(Person person) {
    if (person.isSilent && person.id == lostId) {
      final key = person.name.toLowerCase().replaceAll(' ', '_');
      final found = deLost[key];
      if (found != null) return found.noun.alone;
    }
    return deCast[person.name] ?? catSaid(person.name);
  }
}

/// The names, from the tables.
mixin DeNames on WordingBase, DeCommon {
  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => deObjects.containsKey(key),
    NameKind.area => deAreas.containsKey(key),
    NameKind.place => dePlaces.containsKey(key),
    NameKind.grid => deGrids.containsKey(key),
    NameKind.trait => deTraits.containsKey(key),
    NameKind.find => deFinds.containsKey(key),
    NameKind.lost => deLost.containsKey(key),
    NameKind.opening => deOpenings.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    NameKind.object => deObjects[key]?.alone ?? key,
    NameKind.area => placed(deAreas, key, place)?.word ?? key,
    NameKind.place => dePlaces[key] ?? capital(key),
    NameKind.grid => deGrids[key] ?? key,
    NameKind.trait => deTraits[key]?.alone ?? key,
    NameKind.find => deFinds[key]?.noun.alone ?? key,
    NameKind.lost => deLost[key]?.noun.alone ?? key,
    NameKind.opening => deOpenings[key]?.alone ?? key,
  };

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    switch (kind) {
      case NameKind.object:
      case NameKind.opening:
        final n = (kind == NameKind.object ? deObjects : deOpenings)[key];
        if (n == null) return <String, String>{'Name': key};
        return <String, String>{
          'ein (Nom.)': n.said(DeCase.nom, DeDet.indef),
          'der (Nom.)': n.said(DeCase.nom, DeDet.def),
          'neben einem': 'neben ${n.said(DeCase.dat, DeDet.indef)}',
          'neben dem': 'neben ${n.said(DeCase.dat, DeDet.def)}',
          'auf einem': 'auf ${n.said(DeCase.dat, DeDet.indef)}',
          'einen (Akk.)': n.said(DeCase.acc, DeDet.indef),
          'keinen (Akk.)': n.said(DeCase.acc, DeDet.neg),
          'keinem (Dat.)': n.said(DeCase.dat, DeDet.neg),
        };
      case NameKind.area:
        final a = placed(deAreas, key, place);
        if (a == null) return <String, String>{'Name': key};
        return <String, String>{'in': a.inWord, 'der (Nom.)': a.theWord};
      case NameKind.grid:
        final g = name(kind, key);
        return <String, String>{
          'auf dem Raster': 'auf dem Raster $g',
          'im Raster': 'im Raster $g',
        };
      case NameKind.trait:
        final t = deTraits[key];
        if (t == null) return <String, String>{'Name': key};
        return <String, String>{
          'mit': 'mit ${t.said(DeCase.dat, DeDet.indef)}',
          'ohne': 'ohne ${t.word}',
        };
      case NameKind.find:
      case NameKind.lost:
        final f = (kind == NameKind.find ? deFinds : deLost)[key];
        if (f == null) return <String, String>{'Name': key};
        final n = f.noun;
        return <String, String>{
          'der (Nom.)': n.said(DeCase.nom, DeDet.def),
          'den (Akk.)': n.said(DeCase.acc, DeDet.def),
          'dem (Dat.)': n.said(DeCase.dat, DeDet.def),
          'Karte': capital(
            '${deArticle(DeDet.def, DeCase.nom, n.g)} ${f.what}'
            '${n.plural ? 'en' : 'e'} ${n.word}',
          ),
          'Pronomen': n.er,
        };
      case NameKind.place:
        return <String, String>{'Name': name(kind, key)};
    }
  }
}
