/// French: the noun types, the small pieces every sentence is made of, and
/// the tables of names (objects, areas, grids, places, looks, finds, lost
/// things, door and window, title words).
///
/// A table is keyed by the English name exactly as the game stores it.
/// Text is written here with a plain apostrophe and a plain space before
/// ":", ";", "?" and "!"; [frTypo] turns them into the typographic
/// apostrophe and a no-break space on the way out.
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';

// ---------------------------------------------------------------------
// Typography and elision
// ---------------------------------------------------------------------

/// French typography: the apostrophe is the typographic one; a narrow
/// no-break space (U+202F) stands before ":", ";", "?" and "!", and a
/// no-break space (U+00A0) inside the guillemets; a number is tied to the
/// word before it ("ligne 3", "exactement **2**") and to the word after
/// it ("3 pas"); "Rez-de-chaussée" takes no-break hyphens (U+2011).
///
/// 2026-12-03 (tutorial audit A6, findings_fr.md): the French reader saw
/// "la ligne / 1." and "à 3 / pas." split over two lines, the space before
/// ":" drawn as wide as two, and "(Rez-de- / chaussée)" broken on a card.
/// None of the four fonts has U+202F or U+2011 (checked on the files,
/// 2026-12-03): the phone draws those two from its own font. Until
/// 2026-12-03 a plain no-break space stood before ":" for that reason; to
/// be seen on a phone (TODO 142).
String frTypo(String s) => s
    .replaceAll("'", '’')
    .replaceAll(' :', '\u202F:')
    .replaceAll(' ;', '\u202F;')
    .replaceAll(' ?', '\u202F?')
    .replaceAll(' !', '\u202F!')
    .replaceAll('« ', '«\u00A0')
    .replaceAll(' »', '\u00A0»')
    .replaceAll('ez-de-chauss', 'ez\u2011de\u2011chauss')
    .replaceAll(_beforeNumber, '\u00A0')
    .replaceAll(_afterNumber, '\u00A0');

/// A space before a number, bold or not: "ligne 3", "exactement **2**";
/// before an area's name too, which is a link since 2026-12-07 (problem
/// 111): "en **[[area:3|2e classe]]**".
final RegExp _beforeNumber = RegExp(r' (?=(\*\*)?(\[\[area:\d+\|)?\d)');

/// A space between a number and the word after it: "3 pas", "**2**
/// autres".
final RegExp _afterNumber = RegExp(r'(?<=\d(\*\*)?) (?=[a-zA-Zà-ÿœ])');

const String _vowels = 'aeiouàâäéèêëîïôöùûüœæ';

/// True when "le", "la", "de" and "que" lose their vowel before [word]:
/// it starts with a vowel or with a mute h. [aspirated] says the h is
/// sounded ("le hall", "la haie").
bool frElides(String word, {bool aspirated = false}) {
  if (word.isEmpty) return false;
  final c = word[0].toLowerCase();
  if (c == 'h') return !aspirated;
  return _vowels.contains(c);
}

/// "de " or "d'" before [word].
String frDe(String word, {bool aspirated = false}) =>
    frElides(word, aspirated: aspirated) ? "d'" : 'de ';

/// The Christmas cast said in French (owner, 2026-12-03): the name each
/// is called by in a French home, tied by a no-break space so that it is
/// never split over two lines.
const Map<String, String> frCast = <String, String>{
  'Santa': 'Père Noël',
  'Mrs Claus': 'Mère Noël',
};

/// "de " before a name, "d'" before one with a vowel; "du Père Noël" and
/// "de la Mère Noël", who are said with their article after "de"
/// (2026-12-03).
String frDeName(String name) => name.startsWith('Père')
    ? 'du '
    : name.startsWith('Mère')
    ? 'de la '
    : frDe(name);

/// The article a name takes in a sentence: "le " before "Père Noël", "la "
/// before "Mère Noël", nothing before any other name; [first] at the start
/// of a sentence ("Le ", "La "). Statements, hints, rule lines, the solved
/// line and the lessons' Christmas telling say "le Père Noël a trouvé le
/// cadeau", "que la Mère Noël"; the card and the disc keep the bare name,
/// and "de" contracts through [frDeName] ("du Père Noël"). Owner,
/// 2026-12-06 (review walkthrough; TODO 256 (a)); until then the name
/// stood bare in sentences ("Père Noël a trouvé le cadeau").
String frNameArticle(String name, {bool first = false}) {
  final a = name.startsWith('Père')
      ? 'le '
      : name.startsWith('Mère')
      ? 'la '
      : '';
  return first && a.isNotEmpty ? '${a[0].toUpperCase()}${a.substring(1)}' : a;
}

/// "que " or "qu'" before [word].
String frQue(String word, {bool aspirated = false}) =>
    frElides(word, aspirated: aspirated) ? "qu'" : 'que ';

// ---------------------------------------------------------------------
// The noun types
// ---------------------------------------------------------------------

const String _m = 'm';
const String _f = 'f';
const String _mp = 'mp';
const String _fp = 'fp';

/// A French noun: the word, its gender and number ("m", "f", "mp", "fp"),
/// and whether an initial h is sounded.
class FrNoun {
  const FrNoun(this.word, this.g, {this.h = false});
  final String word;
  final String g;

  /// An aspirated h: no elision ("le hall", "de haie").
  final bool h;

  bool get plural => g.length == 2;
  bool get fem => g[0] == 'f';
  bool get elides => frElides(word, aspirated: h);

  /// "un", "une", "des".
  String get un => plural ? 'des' : (fem ? 'une' : 'un');

  /// "le ", "la ", "l'", "les ": ready to stand before the word.
  String get le => plural
      ? 'les '
      : elides
      ? "l'"
      : fem
      ? 'la '
      : 'le ';

  /// "du ", "de la ", "de l'", "des ".
  String get du => plural
      ? 'des '
      : elides
      ? "de l'"
      : fem
      ? 'de la '
      : 'du ';

  /// "au ", "à la ", "à l'", "aux ".
  String get au => plural
      ? 'aux '
      : elides
      ? "à l'"
      : fem
      ? 'à la '
      : 'au ';

  /// "de " or "d'": after a negation ("pas de chaise", "pas d'arbre").
  String get de => frDe(word, aspirated: h);

  /// "une chaise", "des roseaux".
  String get aWord => '$un $word';

  /// "la chaise", "l'arbre".
  String get theWord => '$le$word';
}

/// An area: a noun with the preposition that says "in" it: "dans" (the
/// default), "sur", "à", "sous", "en" (no article), "chez".
class FrArea extends FrNoun {
  const FrArea(super.word, super.g, [this.prep = 'dans', bool h = false])
    : super(h: h);
  final String prep;

  /// The preposition as the glossary links it, and what stands between it
  /// and the name: ("dans", " la "), ("au", " "), ("à", " l'"), ("en", " ").
  (String, String) get inParts {
    if (prep == 'en') return ('en', ' ');
    if (prep == 'à') {
      if (plural) return ('aux', ' ');
      if (elides) return ('à', " l'");
      return fem ? ('à', ' la ') : ('au', ' ');
    }
    return (prep, ' $le');
  }

  /// "dans la Cuisine", "au Café", "en 1re classe".
  String get inWord => '${inParts.$1}${inParts.$2}$word';
}

/// A title adjective: masculine, feminine, and whether it stands before
/// the noun ("Le Vieux Fauteuil") or after it ("Le Fauteuil curieux").
/// [inv] never changes ("de minuit", "surprise").
class FrAdj {
  const FrAdj(this.m, [String? f, this.before = false])
    : f = f ?? m,
      inv = false;
  const FrAdj.inv(this.m) : f = m, before = false, inv = true;
  final String m;
  final String f;
  final bool before;
  final bool inv;

  String _plural(String s) => s.endsWith('s') || s.endsWith('x') ? s : '${s}s';

  /// The form that agrees with [noun]; [vowel] is true when the word that
  /// follows starts with a vowel sound ("vieil arbre").
  String agree(FrNoun noun, {bool vowel = false}) {
    if (inv) return m;
    if (noun.fem) return noun.plural ? _plural(f) : f;
    if (noun.plural) return _plural(m);
    if (m == 'vieux' && vowel) return 'vieil';
    return m;
  }
}

/// What a case is about: its noun, what happened to it (agreed: "perdu",
/// "cachée") and what the one in its area did ("a trouvé"; the detective's
/// "volé" and "a pris" until 2026-12-07, owner, problems 109 and 110).
class FrFind {
  const FrFind(this.noun, this.what, this.did);
  final FrNoun noun;
  final String what;
  final String did;
}

// ---------------------------------------------------------------------
// The tables
// ---------------------------------------------------------------------

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"; agent
/// draft, TODO 142).
const Map<String, FrNoun> frPlurals = <String, FrNoun>{
  'air mattress': FrNoun('matelas gonflables', _mp),
  'anchor winch': FrNoun('ancres', _fp),
  'armchair': FrNoun('fauteuils', _mp),
  'ball basket': FrNoun('chariots à ballons', _mp),
  'bank teller counter': FrNoun('postes du caissier', _mp),
  'bathtub': FrNoun('baignoires', _fp),
  'beach ball': FrNoun('ballons de plage', _mp),
  'beach grass': FrNoun("touffes d'herbe", _fp),
  'bed': FrNoun('lits', _mp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': FrNoun('bancs de jardin', _mp),
  'bicycle': FrNoun('vélos', _mp),
  'bin': FrNoun('poubelles', _fp),
  'blackboard': FrNoun('tableaux noirs', _mp),
  'boat': FrNoun('barques', _fp),
  'bookcase': FrNoun('bibliothèques hautes', _fp),
  'bookshelf': FrNoun('petites bibliothèques', _fp),
  'bread oven': FrNoun('fours à pain', _mp),
  'bread rack': FrNoun('étagères à pain', _fp),
  'bunk berth': FrNoun('lits superposés', _mp),
  'bus': FrNoun('bus', _mp),
  'bush': FrNoun('buissons à baies', _mp),
  'canoe': FrNoun('canoës', _mp),
  'car': FrNoun('voitures', _fp),
  'cardboard box': FrNoun('cartons', _mp),
  'cargo net': FrNoun('filets de chargement', _mp),
  'cart': FrNoun('charrettes', _fp),
  'chair': FrNoun('chaises', _fp),
  'chimney': FrNoun('conduits de cheminée', _mp),
  'clothes rack': FrNoun('portants à vêtements', _mp),
  'corner bench': FrNoun("bancs d'angle", _mp),
  'corner cafe counter': FrNoun("bars d'angle", _mp),
  'corner counter': FrNoun("comptoirs d'angle", _mp),
  'corner desk': FrNoun("bureaux d'angle", _mp),
  'corner sofa': FrNoun("canapés d'angle", _mp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'sales counter': FrNoun('comptoirs de vente', _mp),
  'cow': FrNoun('vaches', _fp),
  'crate': FrNoun('caisses en bois', _fp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': FrNoun('pupitres', _mp),
  'driver seat': FrNoun('sièges du conducteur', _mp),
  'duck': FrNoun('canards', _mp),
  'flower bed': FrNoun('parterres de fleurs', _mp),
  'flower stall': FrNoun('étals de fleurs', _mp),
  'food bowl': FrNoun('gamelles', _fp),
  'fountain': FrNoun('fontaines', _fp),
  'haystack': FrNoun('meules de foin', _fp),
  'hedge': FrNoun('haies', _fp, h: true),
  'kiosk': FrNoun('kiosques', _mp),
  'kitchen worktop': FrNoun('plans de travail', _mp),
  'ladder': FrNoun('échelles', _fp),
  'street lamp': FrNoun('lampadaires', _mp),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': FrNoun('lampes sur pied', _fp),
  'plank bridge': FrNoun('petits ponts', _mp),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts.
  'park bench': FrNoun('bancs publics', _mp),
  'waterfall': FrNoun('cascades', _fp),
  'bamboo': FrNoun('bambous', _mp),
  'long desk': FrNoun('longs bureaux', _mp),
  'fallen pillar': FrNoun('colonnes tombées', _fp),
  'lifeboat': FrNoun('canots', _mp),
  'reading lamp': FrNoun('lampes de lecture', _fp),
  'candle': FrNoun('bougies', _fp),
  'long bench': FrNoun('longs bancs', _mp),
  'long sofa': FrNoun('longs canapés', _mp),
  'long table': FrNoun('longues tables', _fp),
  'mat': FrNoun('matelas de gym', _mp),
  'palm': FrNoun('palmiers', _mp),
  'pastry case': FrNoun('vitrines à pâtisseries', _fp),
  'pig': FrNoun('cochons', _mp),
  'plant': FrNoun('plantes en pot', _fp),
  'planter': FrNoun('jardinières', _fp),
  'rock pool': FrNoun('mares rocheuses', _fp),
  'rose bush': FrNoun('rosiers', _mp),
  'safe': FrNoun('coffres-forts', _mp),
  'scratching post': FrNoun('griffoirs', _mp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': FrNoun('sièges de train', _mp),
  'seat pair table': FrNoun('sièges à tablette', _mp),
  'seesaw': FrNoun('bascules', _fp),
  'service counter': FrNoun('guichets', _mp),
  'serving counter': FrNoun('comptoirs de service', _mp),
  'shelf': FrNoun('étagères', _fp),
  'ship wheel': FrNoun('barres à roue', _fp),
  'shop counter': FrNoun('comptoirs-caisses', _mp),
  'skylight': FrNoun('lucarnes', _fp),
  'sledge': FrNoun('luges', _fp),
  'sleigh': FrNoun('traîneaux', _mp),
  'slide': FrNoun('toboggans', _mp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': FrNoun('canapés deux places', _mp),
  'stool': FrNoun('tabourets', _mp),
  'swim ring': FrNoun('bouées', _fp),
  'swing': FrNoun('balançoires', _fp),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': FrNoun('petites tables', _fp),
  'toboggan': FrNoun('luges en bois', _fp),
  'tool bench': FrNoun('bancs à outils', _mp),
  'trough': FrNoun('abreuvoirs', _mp),
  'trunk': FrNoun('malles', _fp),
  'umbrella': FrNoun('parasols', _mp),
  'vanity unit': FrNoun('meubles-lavabos', _mp),
  'volleyball net': FrNoun('filets de volley', _mp),
  'wagon': FrNoun('chariots', _mp),
  'wardrobe': FrNoun('armoires', _fp),
  'washer': FrNoun('lave-linge', _mp),
  'washing line': FrNoun('cordes à linge', _fp),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': FrNoun('tables à manger', _fp),
  'trunk stack': FrNoun('piles de malles', _fp),
  'bar counter': FrNoun('comptoirs de bar', _mp),
  'pool table': FrNoun('billards', _mp),
  'serving trolley': FrNoun('dessertes roulantes', _fp),
  'coal heap': FrNoun('tas de charbon', _mp),
  'diving board': FrNoun('plongeoirs', _mp),
  'lane rope': FrNoun("lignes d'eau", _fp),
  'reception desk': FrNoun("comptoirs d'accueil", _mp),
};

/// Objects (`NameKind.object`). Short where it can be: with no drawing an
/// object's name is written on its square.
const Map<String, FrNoun> frObjects = <String, FrNoun>{
  'chair': FrNoun('chaise', _f),
  'bed': FrNoun('lit', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': FrNoun('tapis rond', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': FrNoun('petite table', _f),
  'shelf': FrNoun('étagère', _f),
  // "Plante en pot" since 2026-12-03 (problem 49, owner: a fir tree is a
  // plant too).
  'plant': FrNoun('plante en pot', _f),
  'tree': FrNoun('arbre', _m),
  'car': FrNoun('voiture', _f),
  'long table': FrNoun('longue table', _f),
  // agent draft 2026-12-11 (owner: no vague object names)
  'sales counter': FrNoun('comptoir de vente', _m),
  'corner counter': FrNoun("comptoir d'angle", _m),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, rose bush / berry bush; GEN-069). Agent draft.
  // "Tall" since 2026-12-07 (owner, problem 112: the bookcase is drawn
  // standing up, "Every language"); "wide" until then. Agent draft.
  'bookcase': FrNoun('bibliothèque haute', _f),
  'hedge': FrNoun('haie', _f, h: true),
  'corner sofa': FrNoun("canapé d'angle", _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': FrNoun('canapé deux places', _m),
  'long sofa': FrNoun('long canapé', _m),
  'long bench': FrNoun('long banc', _m),
  'fence': FrNoun('clôture', _f),
  'wardrobe': FrNoun('armoire', _f),
  'long rug': FrNoun('long tapis', _m),
  'picnic blanket': FrNoun('couverture', _f),
  'log pile': FrNoun('tas de bois', _m),
  'ladder': FrNoun('échelle', _f),
  // ChatGPT + Gemini (second opinion), 2026-12-06: "portant" alone is
  // unclear to a child ("portant" until then).
  'clothes rack': FrNoun('portant à vêtements', _m),
  'piano': FrNoun('piano', _m),
  'bathtub': FrNoun('baignoire', _f),
  'corner desk': FrNoun("bureau d'angle", _m),
  'corner bench': FrNoun("banc d'angle", _m),
  // ChatGPT + Gemini (second opinion), 2026-12-06 ("parterre" until then).
  'flower bed': FrNoun('parterre de fleurs', _m),
  'rose bush': FrNoun('rosier', _m),
  'apple tree': FrNoun('pommier', _m),
  // Not "caisse" alone: that is also the shop counter, a cash desk (Gemini
  // review + agent, 2026-12-06).
  'crate': FrNoun('caisse en bois', _f),
  'bin': FrNoun('poubelle', _f),
  'paint pot': FrNoun('pot de peinture', _m),
  'towel': FrNoun('serviette', _f),
  'boat': FrNoun('barque', _f),
  // A flat lounger is a "bain de soleil"; the "transat" is the striped
  // folding deckchair, which is drawn as the deckchair (problem 108,
  // 2026-12-05: the two names were the other way round).
  'sunbed': FrNoun('bain de soleil', _m),
  'umbrella': FrNoun('parasol', _m),
  'palm': FrNoun('palmier', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': FrNoun('petit rocher', _m),
  'canoe': FrNoun('canoë', _m),
  'raft': FrNoun('radeau', _m),
  'volleyball net': FrNoun('filet de volley', _m),
  'surfboard': FrNoun('planche de surf', _f),
  'air mattress': FrNoun('matelas gonflable', _m),
  'beach ball': FrNoun('ballon de plage', _m),
  'swim ring': FrNoun('bouée', _f),
  'big rock': FrNoun('gros rocher', _m),
  'dune': FrNoun('dune', _f),
  'bush': FrNoun('buisson à baies', _m),
  // A log lying on the ground that one sits on, not a piece of firewood
  // "bûche" (owner's ruling of 2026-12-06 on the name review).
  'log': FrNoun('rondin', _m),
  'footbridge': FrNoun('passerelle', _f),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': FrNoun('petit pont', _m),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts.
  'park bench': FrNoun('banc public', _m),
  'waterfall': FrNoun('cascade', _f),
  'bamboo': FrNoun('bambou', _m),
  'long desk': FrNoun('long bureau', _m),
  'fallen pillar': FrNoun('colonne tombée', _f),
  'fallen tree': FrNoun('arbre couché', _m),
  // One clump of reeds is one object; French says it in the plural too.
  'reeds': FrNoun('roseaux', _mp),
  'pine tree': FrNoun('pin', _m),
  'duck': FrNoun('canard', _m),
  'campfire': FrNoun('feu de camp', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': FrNoun('banc de jardin', _m),
  'street lamp': FrNoun('lampadaire', _m),
  'display case': FrNoun('vitrine', _f),
  'service counter': FrNoun('guichet', _m),
  'bookshelf': FrNoun('petite bibliothèque', _f),
  'kitchen worktop': FrNoun('plan de travail', _m),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  // ChatGPT + Gemini (second opinion), 2026-12-06: simpler words, and 16
  // letters ("palette de marchandises", 23, and "filet de cargaison" until
  // then).
  'cargo pallet': FrNoun('palette de colis', _f),
  'cargo net': FrNoun('filet de chargement', _m),
  'haystack': FrNoun('meule de foin', _f),
  'work table': FrNoun('table de travail', _f),
  'rock pool': FrNoun('mare rocheuse', _f),
  // "oyat" is a word few children know (ChatGPT + Gemini review,
  // 2026-12-06); not "herbe des dunes": the dune stands on the same beach.
  'beach grass': FrNoun("touffe d'herbe", _f),
  'lane rope': FrNoun("ligne d'eau", _f),
  'ball basket': FrNoun('chariot à ballons', _m),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': FrNoun('banc à outils', _m),
  'drying rack': FrNoun('étagère à jouets', _f),
  'snow bank': FrNoun('congère', _f),
  'food bowl': FrNoun('gamelle', _f),
  'cat bed': FrNoun('panier pour chat', _m),
  'scratching post': FrNoun('griffoir', _m),
  'cardboard box': FrNoun('carton', _m),
  'cat tunnel': FrNoun('tunnel pour chat', _m),
  'chimney': FrNoun('conduit de cheminée', _m),
  'skylight': FrNoun('lucarne', _f),
  // Drawn in every way they lie on 2026-12-03 (docs/Art.md 12.27), in
  // the packs since: agent drafts (TODO 142).
  'ice sculpture': FrNoun('sculpture de glace', _f),
  'coal heap': FrNoun('tas de charbon', _m),
  'stalagmites': FrNoun('stalagmites', _fp),
  'cat tree': FrNoun('arbre à chat', _m),
  'window seat': FrNoun('banquette de fenêtre', _f),
  'washing line': FrNoun('corde à linge', _f),
  'bus': FrNoun('bus', _m),
  'hay bale': FrNoun('botte de foin', _f),
  'tractor': FrNoun('tracteur', _m),
  'cow': FrNoun('vache', _f),
  'pig': FrNoun('cochon', _m),
  'trough': FrNoun('abreuvoir', _m),
  'wagon': FrNoun('chariot', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': FrNoun('pupitre', _m),
  // A thick gym mat is drawn, not a woven straw "natte" (problem 108,
  // 2026-12-05); "tapis" is the rug's word.
  'mat': FrNoun('matelas de gym', _m),
  'blackboard': FrNoun('tableau noir', _m),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': FrNoun('siège de train', _m),
  'trunk': FrNoun('malle', _f),
  'suitcase': FrNoun('valise', _f),
  'stove': FrNoun('poêle', _m),
  'barrel': FrNoun('tonneau', _m),
  'lifeboat': FrNoun('canot', _m),
  // The Ship's deck things (2026-12-04): agent draft (TODO 142).
  'rope coil': FrNoun('corde', _f),
  'anchor winch': FrNoun('ancre', _f),
  'tent': FrNoun('tente', _f),
  'pool table': FrNoun('billard', _m),
  'diving board': FrNoun('plongeoir', _m),
  'fountain': FrNoun('fontaine', _f),
  'swing': FrNoun('balançoire', _f),
  'slide': FrNoun('toboggan', _m),
  'seesaw': FrNoun('bascule', _f),
  'statue': FrNoun('statue', _f),
  'vase': FrNoun('vase', _m),
  'skeleton': FrNoun('squelette', _m),
  'armchair': FrNoun('fauteuil', _m),
  'fireplace': FrNoun('cheminée', _f),
  // The drawing is a decorated tree; "sapin" and "pin" are two plain
  // words in French, so no "de Noël" is needed to tell them apart.
  'fir tree': FrNoun('sapin', _m),
  'snow pile': FrNoun('tas de neige', _m),
  'lantern': FrNoun('lanterne', _f),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). Not "lampadaire", the street lamp's name in
  // the City and in Paris, and not "lampe de table", which would hold the
  // "table" (GEN-069): a "lampe de lecture", as English "reading lamp".
  'floor lamp': FrNoun('lampe sur pied', _f),
  'reading lamp': FrNoun('lampe de lecture', _f),
  'candle': FrNoun('bougie', _f),
  'sleigh': FrNoun('traîneau', _m),
  'sledge': FrNoun('luge', _f),
  'workbench': FrNoun('établi', _m),
  'stool': FrNoun('tabouret', _m),
  'sack': FrNoun('sac', _m),
  'postbox': FrNoun('boîte aux lettres', _f),
  'ice hole': FrNoun('trou de pêche', _m),
  'stall': FrNoun('étal', _m),
  'screen': FrNoun('écran', _m),
  'server': FrNoun('serveur', _m),
  'beanbag': FrNoun('pouf', _m),
  'printer': FrNoun('imprimante', _f),
  'bunk': FrNoun('couchette', _f),
  // The kinds DATA put in the packs on the evening of 2026-12-03: agent
  // drafts (TODO 142). The snow toboggan is "luge en bois": "toboggan" is
  // the playground slide's word and "luge" the sledge's.
  'bunk berth': FrNoun('lit superposé', _m),
  'seat pair table': FrNoun('siège à tablette', _m),
  'luggage rack': FrNoun('porte-bagages', _m),
  // ChatGPT + Gemini (second opinion), 2026-12-06: everyday French
  // ("table de repas" until then).
  'dining table': FrNoun('table à manger', _f),
  'reception desk': FrNoun("comptoir d'accueil", _m),
  'feed bin': FrNoun('coffre à grain', _m),
  'toboggan': FrNoun('luge en bois', _f),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142). "Desserte roulante", not "chariot", which is
  // the wagon.
  'trunk stack': FrNoun('pile de malles', _f),
  'mail sacks': FrNoun('sacs postaux', _mp),
  'bar counter': FrNoun('comptoir de bar', _m),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  // « comptoir-caisse » (R34, 2026-12-09: « caisse » alone read as the
  // crate, « caisse en bois »).
  'shop counter': FrNoun('comptoir-caisse', _m),
  'praline counter': FrNoun('comptoir à pralines', _m),
  'coffee bar': FrNoun('comptoir à expresso', _m),
  'toy counter': FrNoun('comptoir à peluches', _m),
  // A glass case, 21 letters (ChatGPT + Gemini review, 2026-12-06;
  // "présentoir à pâtisseries", 24, until then).
  'pastry case': FrNoun('vitrine à pâtisseries', _f),
  'serving counter': FrNoun('comptoir de service', _m),
  'bank teller counter': FrNoun('poste du caissier', _m),
  'vanity unit': FrNoun('meuble-lavabo', _m),
  'larder shelves': FrNoun('rayonnage à conserves', _m),
  'wrapping table': FrNoun('comptoir à paquets', _m),
  'corner cafe counter': FrNoun("bar d'angle", _m),
  // The usual name (ChatGPT + Gemini review, 2026-12-06).
  'chocolate fountain': FrNoun('fontaine à chocolat', _f),
  'sweet jar shelf': FrNoun('présentoir à bonbons', _m),
  'coffee sacks': FrNoun('sacs de grains', _mp),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "présentoir à gâteaux" until
  // then).
  'cake stand': FrNoun('gâteau', _m),
  'toy shelf': FrNoun('présentoir à peluches', _m),
  'bread oven': FrNoun('four à pain', _m),
  'bread rack': FrNoun('étagère à pain', _f),
  'flower stall': FrNoun('étal de fleurs', _m),
  'spice sacks': FrNoun("sacs d'épices", _mp),
  'safe': FrNoun('coffre-fort', _m),
  'ship wheel': FrNoun('barre à roue', _f),
  // The striped folding deckchair (problem 108, 2026-12-05; was
  // "fauteuil de plage", while the sunbed was the "transat").
  'deckchair': FrNoun('transat', _m),
  'camp chair': FrNoun('fauteuil pliant', _m),
  // Saddles, not harnesses (ChatGPT + Gemini review, 2026-12-06).
  'saddle rack': FrNoun('porte-selles', _m),
  'washstand': FrNoun('cuvette sur pied', _f),
  'serving trolley': FrNoun('desserte roulante', _f),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142).
  'control desk': FrNoun('pupitre de commande', _m),
  'driver seat': FrNoun('siège du conducteur', _m),
  'control console': FrNoun('console de conduite', _f),
  'locker': FrNoun('casier', _m),
  'trophy': FrNoun('trophée', _m),
  'speaker': FrNoun('enceinte', _f),
  'bicycle': FrNoun('vélo', _m),
  'washer': FrNoun('lave-linge', _m),
  'kiosk': FrNoun('kiosque', _m),
  'cart': FrNoun('charrette', _f),
  'drum kit': FrNoun('batterie', _f),
  'hammock': FrNoun('hamac', _m, h: true),
  'cactus': FrNoun('cactus', _m),
  'well': FrNoun('puits', _m),
  'camel': FrNoun('chameau', _m),
  // Not "colonne": that word is the column of the grid.
  'pillar': FrNoun('pilier', _m),
  'rickshaw': FrNoun('pousse-pousse', _m),
  'mannequin': FrNoun('mannequin', _m),
  'phone box': FrNoun('cabine téléphonique', _f),
  // 2026-12-02, the new places' objects (draft, TODO 142).
  'barrier': FrNoun('barrière', _f),
  'basket': FrNoun('panier', _m),
  // The clock on a post, English "street clock" (owner's ruling of
  // 2026-12-06 on the name review; "horloge" until then).
  'clock': FrNoun('horloge publique', _f),
  'planter': FrNoun('jardinière', _f),
  // Not "télésiège": that is the area "Ski Lift".
  // Drawn as a chair lift (owner, 2026-12-04).
  'ski lift': FrNoun('télésiège', _m),
  // ChatGPT + Gemini (second opinion), 2026-12-06 ("râtelier à skis" until
  // then).
  'ski rack': FrNoun('porte-skis', _m),
  'steps': FrNoun('marches', _fp),
};

/// Areas (`NameKind.area`), each with its preposition. Written on a narrow
/// tab: the short word wins.
const Map<String, FrArea> frAreas = <String, FrArea>{
  'Kitchen': FrArea('Cuisine', _f),
  'Bedroom': FrArea('Chambre', _f),
  'Bathroom': FrArea('Salle de bain', _f),
  'Living Room': FrArea('Salon', _m),
  // "Entrée" since 2026-12-03 (owner): the Lobby keeps "Hall", and two
  // areas no longer read the same.
  'Hall': FrArea('Entrée', _f),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': FrArea('Palier', _m),
  // The school's Hall is its assembly hall (owner's ruling of 2026-12-06
  // on the name review, by the drawing: rows of long benches in both
  // schools, the piano in the Christmas one), as Spanish "Salón";
  // "Auditorium", the review's word where "Salle polyvalente" (17
  // letters) is too long for the tab. "Entrée" until then.
  'school|Hall': FrArea('Auditorium', _m, 'à'),
  'school_xmas|Hall': FrArea('Auditorium', _m, 'à'),
  'Garden': FrArea('Jardin', _m),
  'Garage': FrArea('Garage', _m),
  'Sand': FrArea('Sable', _m, 'sur'),
  'Sea': FrArea('Mer', _f),
  'Pier': FrArea('Jetée', _f, 'sur'),
  'Cafe': FrArea('Café', _m, 'à'),
  // Problem 80 (2026-12-04): no area shares a word with an object of its
  // place (agent draft, TODO 142).
  'Dunes': FrArea('Collines', _fp),
  'Rocks': FrArea('Rivage', _m, 'sur'),
  'Clearing': FrArea('Clairière', _f),
  'Pines': FrArea('Bosquet', _m),
  'Lake': FrArea('Lac', _m, 'à'),
  // One key, two things: a hut in the forest ("Cabane", the general
  // word) and a room on the ship ("Cabine"). An area is asked for with
  // its place since 2026-12-01, so each has its own word.
  'Cabin': FrArea('Cabane', _f),
  'ship|Cabin': FrArea('Cabine', _f),
  // A forest has a "sentier"; a town's park has an "allée".
  'Path': FrArea('Sentier', _m, 'sur'),
  'park|Path': FrArea('Allée', _f),
  'Cave': FrArea('Grotte', _f),
  'Street': FrArea('Rue', _f),
  'Shop': FrArea('Magasin', _m),
  'Square': FrArea('Place', _f, 'sur'),
  'Bank': FrArea('Banque', _f, 'à'),
  'Park': FrArea('Parc', _m, 'à'),
  'Barn': FrArea('Grange', _f),
  'Field': FrArea('Champ', _m),
  'Yard': FrArea('Cour', _f),
  'House': FrArea('Maison', _f),
  'Pond': FrArea('Étang', _m, 'à'),
  // The stream (GEN-094, 2026-12-11; agent draft).
  'Stream': FrArea('Ruisseau', _m),
  'Orchard': FrArea('Verger', _m),
  'Classroom': FrArea('Classe', _f),
  // Not "Bibliothèque": the school also has the objects "bibliothèque
  // large" and "petite bibliothèque" (the bookcase and the bookshelf).
  'Library': FrArea('Médiathèque', _f, 'à'),
  'Gym': FrArea('Gymnase', _m, 'à'),
  'Canteen': FrArea('Cantine', _f, 'à'),
  'Engine': FrArea('Locomotive', _f),
  'First Class': FrArea('1re classe', _f, 'en'),
  'Second Class': FrArea('2e classe', _f, 'en'),
  'Dining Car': FrArea('Restaurant', _m, 'à'),
  'Sleeper': FrArea('Couchettes', _fp),
  'Luggage Car': FrArea('Fourgon', _m),
  'Deck': FrArea('Pont', _m, 'sur'),
  'Bridge': FrArea('Passerelle', _f, 'sur'),
  'Galley': FrArea('Cuisine', _f),
  'Hold': FrArea('Cale', _f),
  'Bow': FrArea('Proue', _f, 'à'),
  // Not "Feu de camp": that is the object. "Foyer", the place of the fire,
  // since 2026-12-06 (owner's ruling on the name review: "Clairière", a
  // clearing, is not a fire circle). The review's first word, "Coin du
  // feu", shares "feu" with the campfire, and "au coin du feu" also says
  // "by the fire": a statement about the area would read as one about the
  // object; the review's own fallback was "Foyer".
  'Fire Ring': FrArea('Foyer', _m, 'à'),
  'Tents': FrArea('Campement', _m, 'à'),
  'Woods': FrArea('Forêt', _f),
  'Lobby': FrArea('Hall', _m, 'dans', true),
  'Suite': FrArea('Suite', _f),
  'Attic': FrArea('Grenier', _m),
  'Bar': FrArea('Bar', _m, 'à'),
  'Pool': FrArea('Piscine', _f, 'à'),
  'Lawn': FrArea('Pelouse', _f, 'sur'),
  'Playground': FrArea('Aire de jeux', _f, 'sur'),
  'Rose Garden': FrArea('Roseraie', _f),
  'Gallery': FrArea('Galerie', _f),
  // 11 letters for a tab of about 12, still a room (ChatGPT + Gemini review,
  // 2026-12-06; "Salle des dinos", 15, until then).
  'Dino Room': FrArea('Salle dinos', _f),
  'Gift Shop': FrArea('Boutique', _f, 'à'),
  'Parlour': FrArea('Salon', _m),
  'Pantry': FrArea('Cellier', _m),
  'Porch': FrArea('Porche', _m, 'sous'),
  // The Snowy areas say what the English tab says ("Yard", "Lane"...), and
  // fit the tab (ChatGPT + Gemini review, 2026-12-06; "Cour enneigée",
  // "Ruelle enneigée"... until then).
  'Snowy Yard': FrArea('Cour', _f),
  'Toy Bench': FrArea('Fabrique', _f, 'à'),
  'Paint Room': FrArea("Salle d'art", _f),
  // The room's whole name, not its work (owner, 2026-12-07, problem 123,
  // every tab cut that way, in every language): "Emballage" and
  // "Courrier" until then.
  'Wrapping Room': FrArea("Salle d'emballage", _f),
  'Store Room': FrArea('Réserve', _f),
  'Mail Room': FrArea('Salle du courrier', _f),
  'Break Room': FrArea('Coin pause', _m, 'à'),
  'Loading Bay': FrArea('Quai', _m, 'sur'),
  'Stalls': FrArea('Stalles', _fp),
  'Hay Loft': FrArea('Grenier', _m),
  'Tack Room': FrArea('Sellerie', _f),
  'Sleigh Shed': FrArea('Remise', _f),
  'Paddock': FrArea('Enclos', _m),
  'Frozen Pond': FrArea('Étang gelé', _m, 'sur'),
  'Frozen Stream': FrArea('Ruisseau gelé', _m, 'sur'),
  'Pine Wood': FrArea('Forêt', _f),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': FrArea('Quai', _m, 'sur'),
  'Meadow': FrArea('Pré', _m),
  'Market': FrArea('Marché', _m, 'à'),
  'Bakery': FrArea('Boulangerie', _f, 'à'),
  'Post Office': FrArea('Poste', _f, 'à'),
  'Ice Rink': FrArea('Patinoire', _f, 'à'),
  'Snowy Lane': FrArea('Ruelle', _f), // ChatGPT + Gemini review, 2026-12-06
  'Inn': FrArea('Auberge', _f, 'à'),
  // Not "Bureaux": the office has the object "bureau" (a desk).
  'Open Office': FrArea('Grande salle', _f),
  'Meeting Room': FrArea('Réunion', _f, 'en'),
  'Server Room': FrArea('Salle serveur', _f),
  'Reception': FrArea('Réception', _f, 'à'),
  'Lounge': FrArea('Salon', _m),
  'Print Room': FrArea('Imprimerie', _f, 'à'),
  'Front Desk': FrArea('Accueil', _m, 'à'),
  'Detectives': FrArea('Inspecteurs', _mp, 'chez'),
  'Cells': FrArea('Cellules', _fp),
  'Interview Room': FrArea('Interrogatoire', _m, 'à'),
  'Evidence Room': FrArea('Preuves', _fp, 'à'),
  'Car Park': FrArea('Parking', _m, 'sur'),
  'Stage': FrArea('Scène', _f, 'sur'),
  'Stands': FrArea('Gradins', _mp),
  'Backstage': FrArea('Coulisses', _fp),
  'Practice Room': FrArea('Entraînement', _m, 'à'),
  'Snack Bar': FrArea('Snack', _m, 'à'),
  // "Sas d'entrée" since 2026-12-03: "Entrée" is the Hall's (owner).
  'Entrance': FrArea("Sas d'entrée", _m),
  'Commentary Box': FrArea('Cabine', _f),
  'Stairwell': FrArea('Escalier', _m),
  'Flat 1': FrArea('Appartement 1', _m),
  'Flat 2': FrArea('Appartement 2', _m),
  'Laundry': FrArea('Buanderie', _f),
  // A roof terrace, not the roof (owner's ruling of 2026-12-06 on the name
  // review; "Toit" until then).
  'Roof Terrace': FrArea('Toit-terrasse', _m, 'sur'),
  'Courtyard': FrArea('Cour', _f),
  'Cellar': FrArea('Cave', _f),
  'Boulevard': FrArea('Boulevard', _m, 'sur'),
  'Bistro': FrArea('Bistrot', _m, 'à'),
  'Terrace': FrArea('Terrasse', _f, 'sur'),
  'Kiosk Corner': FrArea('Trottoir', _m, 'sur'),
  'Plaza': FrArea('Place', _f, 'sur'),
  'Bookshop': FrArea('Librairie', _f, 'à'),
  'Flower Rows': FrArea('Allées', _fp),
  'Greenhouse': FrArea('Serre', _f),
  'Tulip Beds': FrArea('Jardin de tulipes', _m), // GEN-076, 2026-12-05
  'Tea Garden': FrArea('Jardin de thé', _m),
  'Potting Shed': FrArea('Cabanon', _m),
  // Not "Bord du canal": "bord" is the edge of the grid.
  'Canal Side': FrArea('Quai', _m, 'sur'),
  'Canal': FrArea('Canal', _m, 'sur'),
  'Main Stage': FrArea('Grande scène', _f, 'sur'),
  'Crowd Field': FrArea('Public', _m),
  'Food Court': FrArea('Coin repas', _m, 'à'),
  'Campsite': FrArea('Camping', _m, 'à'),
  'Chill-Out Tent': FrArea('Coin détente', _m, 'à'),
  'Ticket Gate': FrArea('Billetterie', _f, 'à'),
  'Spring': FrArea('Source', _f, 'à'),
  'Palm Grove': FrArea('Palmeraie', _f),
  'Caravan Camp': FrArea('Campement', _m, 'à'),
  'High Dunes': FrArea('Grandes dunes', _fp),
  'Well Yard': FrArea('Cour du puits', _f),
  'Ruins': FrArea('Ruines', _fp),
  'Trading Tent': FrArea('Tente marchande', _f, 'sous'),
  'River': FrArea('Rivière', _f, 'sur'),
  'Riverbank': FrArea('Berge', _f, 'sur'),
  'Temple': FrArea('Temple', _m),
  'Tree House': FrArea('Cabane perchée', _f),
  'Base Camp': FrArea('Camp de base', _m, 'à'),
  'Waterfall': FrArea('Cascade', _f, 'à'),
  'Thicket': FrArea('Fourré', _m),
  'Spice Lane': FrArea('Rue des épices', _f),
  'Carpet Shop': FrArea('Souk aux tapis', _m, 'à'),
  'Tea House': FrArea('Salon de thé', _m, 'à'),
  'Lamp Shop': FrArea('Souk aux lampes', _m, 'à'),
  // Not "Vieille porte": "porte" is the door a statement speaks of.
  'Old Gate': FrArea('Vieux portail', _m, 'à'),
  'Main Road': FrArea('Grande route', _f, 'sur'),
  'Tea Stall': FrArea('Stand de thé', _m, 'à'),
  'Temple Steps': FrArea('Marches', _fp, 'sur'),
  'Sweet Shop': FrArea('Confiserie', _f, 'à'),
  'Tailor': FrArea('Tailleur', _m, 'chez'),
  'Ghat': FrArea('Ghat', _m, 'sur'),
  'High Street': FrArea('Grand-rue', _f),
  // "Arrêt de bus" (ChatGPT + Gemini (second opinion), 2026-12-06) is not
  // taken: it holds the word of the bus that stands in the same place
  // (test/lang/area_names_test.dart).
  'Bus Stop': FrArea('Arrêt', _m, 'à'),
  'Pub': FrArea('Pub', _m, 'à'),
  'Tea Room': FrArea('Salon de thé', _m, 'à'),
  'Green': FrArea('Pré', _m),
  'Tube Station': FrArea('Métro', _m),
  'Christmas Market': FrArea('Marché de Noël', _m, 'à'),
  'Town Hall': FrArea('Mairie', _f, 'à'),
  'Clock Square': FrArea('Place', _f, 'sur'),
  // "aux Jouets" read as a shop's aisle; "Magasin de jouets" (17) is too
  // long for the tab (ChatGPT + Gemini review, 2026-12-06; "Jouets" until
  // then).
  'Toy Shop': FrArea('Boutique', _f, 'à'),
  'Chocolate Shop': FrArea('Chocolaterie', _f, 'à'),
  'Snowy Park': FrArea('Parc', _m, 'à'), // ChatGPT + Gemini review, 2026-12-06
  'Chapel': FrArea('Chapelle', _f),
  'Skating Rink': FrArea('Patinoire', _f, 'à'),
  'Tram Stop': FrArea('Arrêt de tram', _m, 'à'),
  'Department Store': FrArea('Grand magasin', _m),
  'Avenue': FrArea('Avenue', _f, 'sur'),
  'Coffee House': FrArea('Café', _m, 'à'),
  'Rooftop Garden': FrArea('Toit-jardin', _m, 'sur'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: the hall, not the whole
  // station; 12 letters ("Gare" until then).
  'Station Hall': FrArea('Hall de gare', _m, 'dans', true),
  'Slope': FrArea('Piste', _f, 'sur'),
  'Ski Lift': FrArea('Départ', _m, 'à'),
  'Chalet': FrArea('Chalet', _m),
  'Rental Hut': FrArea('Location', _f, 'à'),
  'Sun Terrace': FrArea('Terrasse', _f, 'sur'),
  'Fir Forest': FrArea('Sapinière', _f),
  'Summit': FrArea('Sommet', _m, 'à'),
  'Open Ice': FrArea('Glace', _f, 'sur'),
  'Fishing Hut': FrArea('Cabane', _f),
  'Jetty': FrArea('Ponton', _m, 'sur'),
  'Shore': FrArea('Rivage', _m, 'sur'),
  // "Remise", a shed (owner, 2026-12-05, problem 101, approved).
  'Boat House': FrArea('Remise', _f),
  'Island': FrArea('Île', _f, 'sur'),
  'Warming Hut': FrArea('Refuge', _m),
  'Study': FrArea('Bureau', _m),
  'Road': FrArea('Route', _f, 'sur'),
  'Station': FrArea('Gare', _f),
  'Restaurant': FrArea('Restaurant', _m, 'à'),
  'Shed': FrArea('Abri', _m),
  // 2026-12-02, the rooms of the new places (draft, TODO 142).
  'Alley': FrArea('Ruelle', _f),
  'Back Yard': FrArea('Arrière-cour', _f),
  'Cafe Room': FrArea('Salle du café', _f),
  // Shorter for the tab, still a hall (ChatGPT + Gemini review, 2026-12-06;
  // "Salle des chants", 16, until then; 14, to see on a phone).
  'Carol Hall': FrArea('Salle de chant', _f),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony everywhere").
  'Balcony': FrArea('Balcon', _m, 'sur'),
  'Pine Forest': FrArea('Forêt', _f),
  'Reading Nook': FrArea('Coin lecture', _m),
  // As "Coin lecture" (ChatGPT + Gemini review, 2026-12-06; "Salle de
  // sieste", 15, until then).
  'Nap Room': FrArea('Coin sieste', _m),
  'Play Room': FrArea('Salle de jeux', _f),
  'Roofs': FrArea('Toits', _mp, 'sur'),
  'Sledge Hill': FrArea('Pente', _f, 'sur'),
  // The three below: ChatGPT + Gemini review, 2026-12-06 (as Snowy Yard).
  'Snowy Garden': FrArea('Jardin', _m),
  'Snowy Lawn': FrArea('Pelouse', _f, 'sur'),
  'Snowy Path': FrArea('Chemin', _m, 'sur'),
};

/// Grids (`NameKind.grid`): always said after the word "grille" ("sur la
/// grille Étage"), so a grid needs no gender and no preposition. The
/// British "Ground Floor" is the French "rez-de-chaussée" and "First
/// Floor" the "1er étage".
const Map<String, String> frGrids = <String, String>{
  'Downstairs': 'Rez-de-chaussée',
  'Upstairs': 'Étage',
  'North Beach': 'Plage nord',
  'South Beach': 'Plage sud',
  // ChatGPT + Gemini (second opinion), 2026-12-06: idiomatic French ("Bois
  // est", "Bois ouest" until then).
  'East Woods': "Bois de l'est",
  'West Woods': "Bois de l'ouest",
  'Old Town': 'Vieille ville',
  'New Town': 'Ville nouvelle',
  'Farmyard': 'Cour de ferme',
  'Fields': 'Champs',
  'Ground Floor': 'Rez-de-chaussée',
  'First Floor': '1er étage',
  'Front Cars': 'Wagons avant',
  'Rear Cars': 'Wagons arrière',
  'Upper Deck': 'Pont supérieur',
  'Lower Deck': 'Pont inférieur',
  'Lakeside': 'Côté lac',
  'Hillside': 'Côté colline',
  'North Park': 'Parc nord',
  'South Park': 'Parc sud',
  'Toy Floor': 'Étage des jouets',
  'Packing Floor': 'Étage des colis',
  'Stalls': 'Stalles',
  'Paddock': 'Enclos',
  'Upper Village': 'Haut du village',
  'Lower Village': 'Bas du village',
  'Arena Floor': 'Niveau arène',
  'Upper Level': 'Niveau supérieur',
  'Lower Floors': 'Étages du bas',
  'Upper Floors': 'Étages du haut',
  'Left Bank': 'Rive gauche',
  'Right Bank': 'Rive droite',
  'Old Market': 'Vieux marché',
  'New Market': 'Nouveau marché',
  'Main Field': 'Champ principal',
  'Far Field': 'Champ du fond',
  'East Oasis': 'Oasis est',
  'West Oasis': 'Oasis ouest',
  'North Bank': 'Rive nord',
  'South Bank': 'Rive sud',
  'Old Bazaar': 'Vieux bazar',
  'New Bazaar': 'Nouveau bazar',
  'North Side': 'Côté nord',
  'South Side': 'Côté sud',
  // The English "Old Town" in every language (owner, 2026-12-08: "make sure
  // all languages translate the same"); "Ville haute" until then.
  'Uptown': 'Vieille ville',
  'Downtown': 'Centre-ville',
  'Upper Slope': 'Haut de la piste',
  'Lower Slope': 'Bas de la piste',
  'North Shore': 'Rive nord',
  'South Shore': 'Rive sud',
  'Cabin': 'Cabane',
  'Yard': 'Cour',
  'Street': 'Rue',
  'Roofs': 'Toits',
};

/// Places (`NameKind.place`), by the id a case header stores.
const Map<String, String> frPlaces = <String, String>{
  'home': 'Maison',
  'beach': 'Plage',
  'forest': 'Forêt',
  'city': 'Ville',
  'farm': 'Ferme',
  'school': 'École',
  'train': 'Train',
  'ship': 'Navire',
  'camp': 'Camp',
  'hotel': 'Hôtel',
  'park': 'Parc',
  'museum': 'Musée',
  'cabin': 'Chalet',
  'workshop': 'Atelier',
  'stable': 'Écurie',
  'village': 'Village',
  'office': 'Bureaux',
  'police': 'Commissariat',
  'arena': 'Arène e-sport',
  'flats': 'Immeuble',
  // 13 letters for about 16, and not the name of a supermarket chain
  // (ChatGPT + Gemini review, 2026-12-06; "Carrefour de Paris" until then).
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Rues de Paris" until then).
  'paris': 'Paris',
  'flowers': 'Marché aux fleurs',
  'festival': 'Festival de musique',
  'desert': 'Oasis du désert',
  'jungle': 'Jungle',
  'cairo': 'Bazar du Caire',
  'india': 'Rue indienne',
  'london': 'Londres',
  'wintertown': 'Bourg en hiver',
  'wintercity': 'Ville en hiver',
  'ski': 'Piste de ski',
  'frozenlake': 'Lac gelé',
  // 2026-12-02, the places of the three modes (draft, TODO 142).
  'snowtrain': 'Train des neiges',
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Train à vapeur',
  'ship_vintage': 'Paquebot',
  'hotel_vintage': 'Grand Hôtel',
  'winterpark': "Parc d'hiver",
  'school_xmas': 'École à Noël',
  'grandma': 'Chez Mamie',
  'home_cat': 'Maison',
  'farm_cat': 'Ferme',
  'catcafe': 'Bar à chats',
  'rooftops': 'Toits',
};

/// Looks (`NameKind.trait`).
const Map<String, FrNoun> frTraits = <String, FrNoun>{
  'hat': FrNoun('chapeau', _m),
  'glasses': FrNoun('lunettes', _fp),
  'scarf': FrNoun('écharpe', _f),
};

/// Door and window (`NameKind.opening`).
const Map<String, FrNoun> frOpenings = <String, FrNoun>{
  'door': FrNoun('porte', _f),
  'window': FrNoun('fenêtre', _f),
};

/// What a case is about (`NameKind.find` and `NameKind.lost`). The ten
/// lost things of the detective (stolen until 2026-12-07) and the ten cat finds of 2026-12-02 (GEN-059); a draft
/// no native speaker has read (TODO 142).
const Map<String, FrFind> frFinds = <String, FrFind>{
  'ruby': FrFind(FrNoun('rubis', _m), 'perdu', 'a trouvé'),
  'wallet': FrFind(FrNoun('portefeuille', _m), 'perdu', 'a trouvé'),
  'necklace': FrFind(FrNoun('collier', _m), 'perdu', 'a trouvé'),
  'crown': FrFind(FrNoun('couronne', _f), 'perdue', 'a trouvé'),
  'pocket_watch': FrFind(FrNoun('montre à gousset', _f), 'perdue', 'a trouvé'),
  'painting': FrFind(FrNoun('tableau', _m), 'perdu', 'a trouvé'),
  'gold_coin': FrFind(FrNoun("pièce d'or", _f), 'perdue', 'a trouvé'),
  'diamond_ring': FrFind(FrNoun('bague en diamant', _f), 'perdue', 'a trouvé'),
  'key': FrFind(FrNoun('clé', _f), 'perdue', 'a trouvé'),
  'piggy_bank': FrFind(FrNoun('tirelire', _f), 'perdue', 'a trouvé'),
  'mouse': FrFind(FrNoun('souris', _f), 'cachée', 'a trouvé'),
  'kitten': FrFind(FrNoun('chaton', _m), 'perdu', 'a trouvé'),
  'fish': FrFind(FrNoun('poisson', _m), 'caché', 'a trouvé'),
  'wool': FrFind(FrNoun('pelote de laine', _f), 'perdue', 'a trouvé'),
  'toy_bird': FrFind(FrNoun('oiseau en peluche', _m), 'caché', 'a trouvé'),
  'collar_bell': FrFind(
    FrNoun('clochette de collier', _f),
    'perdue',
    'a trouvé',
  ),
  'feather_toy': FrFind(FrNoun('jouet à plumes', _m), 'caché', 'a trouvé'),
  'treat_bag': FrFind(FrNoun('sachet de friandises', _m), 'caché', 'a trouvé'),
  'sardine_tin': FrFind(FrNoun('boîte de sardines', _f), 'cachée', 'a trouvé'),
  'sock': FrFind(FrNoun('chaussette', _f), 'perdue', 'a trouvé'),
};

const Map<String, FrFind> frLost = <String, FrFind>{
  'present': FrFind(FrNoun('cadeau', _m), 'perdu', 'a trouvé'),
  'star': FrFind(FrNoun('étoile', _f), 'perdue', 'a trouvé'),
  'bell': FrFind(FrNoun('grelot', _m), 'perdu', 'a trouvé'),
  'mitten': FrFind(FrNoun('moufle', _f), 'perdue', 'a trouvé'),
  'candy_cane': FrFind(FrNoun("sucre d'orge", _m), 'perdu', 'a trouvé'),
  'snow_globe': FrFind(FrNoun('boule à neige', _f), 'perdue', 'a trouvé'),
  // "de Noël" since 2026-12-06 (owner's ruling on the name review): the
  // cats' sock is a "chaussette" and the detective's crown a "couronne".
  'stocking': FrFind(FrNoun('chaussette de Noël', _f), 'perdue', 'a trouvé'),
  'wreath': FrFind(FrNoun('couronne de Noël', _f), 'perdue', 'a trouvé'),
  'toy_train': FrFind(FrNoun('petit train', _m), 'perdu', 'a trouvé'),
  'toy_drum': FrFind(FrNoun('petit tambour', _m), 'perdu', 'a trouvé'),
};

/// Title adjectives (`NameKind.titleAdjective`), of the everyday titles
/// and of the Christmas ones.
const Map<String, FrAdj> frTitleAdjectives = <String, FrAdj>{
  'Missing': FrAdj('disparu', 'disparue'),
  'Quiet': FrAdj('tranquille'),
  'Broken': FrAdj('cassé', 'cassée'),
  'Last': FrAdj('dernier', 'dernière', true),
  'Lost': FrAdj('perdu', 'perdue'),
  'Hidden': FrAdj('caché', 'cachée'),
  'Second': FrAdj('deuxième', 'deuxième', true),
  'Borrowed': FrAdj('emprunté', 'empruntée'),
  'Wrong': FrAdj('mauvais', 'mauvaise', true),
  'Spare': FrAdj.inv('de rechange'),
  'Forgotten': FrAdj('oublié', 'oubliée'),
  'Secret': FrAdj('secret', 'secrète'),
  'Old': FrAdj('vieux', 'vieille', true),
  'Silent': FrAdj('silencieux', 'silencieuse'),
  'Odd': FrAdj('bizarre'),
  'Crooked': FrAdj('tordu', 'tordue'),
  'Curious': FrAdj('curieux', 'curieuse'),
  'Unlucky': FrAdj('malchanceux', 'malchanceuse'),
  'Vanishing': FrAdj('envolé', 'envolée'),
  'Midnight': FrAdj.inv('de minuit'),
  'Final': FrAdj('ultime', 'ultime', true),
  'Third': FrAdj('troisième', 'troisième', true),
  'Mysterious': FrAdj('mystérieux', 'mystérieuse'),
  'Wandering': FrAdj('vagabond', 'vagabonde'),
  'Runaway': FrAdj.inv('en fuite'),
  'Little': FrAdj('petit', 'petite', true),
  'Golden': FrAdj('doré', 'dorée'),
  'Icy': FrAdj('glacé', 'glacée'),
  'Snowy': FrAdj('enneigé', 'enneigée'),
  'Silver': FrAdj('argenté', 'argentée'),
  'Tiny': FrAdj('minuscule'),
  'Sleepy': FrAdj('endormi', 'endormie'),
  'Shy': FrAdj('timide'),
  'Merry': FrAdj('joyeux', 'joyeuse'),
  'Wintry': FrAdj('hivernal', 'hivernale'),
  'Sparkling': FrAdj('étincelant', 'étincelante'),
  'Stray': FrAdj('égaré', 'égarée'),
  'Starlit': FrAdj('étoilé', 'étoilée'),
  'Twinkling': FrAdj('scintillant', 'scintillante'),
  'Jolly': FrAdj('rieur', 'rieuse'),
  'Shiny': FrAdj('brillant', 'brillante'),
  'Glittering': FrAdj('pailleté', 'pailletée'),
  'Cosy': FrAdj('douillet', 'douillette'),
  'Magic': FrAdj('magique'),
  'Festive': FrAdj('festif', 'festive'),
  'Precious': FrAdj('précieux', 'précieuse'),
  'Favourite': FrAdj('préféré', 'préférée'),
  'Wonderful': FrAdj('merveilleux', 'merveilleuse'),
  'Surprise': FrAdj.inv('surprise'),
  'Lucky': FrAdj.inv('porte-bonheur'),
  'Brave': FrAdj('courageux', 'courageuse'),
  'Gentle': FrAdj('doux', 'douce'),
  'Bright': FrAdj('lumineux', 'lumineuse'),
  'Shimmering': FrAdj('chatoyant', 'chatoyante'),
  'Dusty': FrAdj('poussiéreux', 'poussiéreuse'),
  'Smallest': FrAdj('tout petit', 'toute petite', true),
  'Special': FrAdj('spécial', 'spéciale'),
  'Cheerful': FrAdj('gai', 'gaie'),
  'Moonlit': FrAdj.inv('au clair de lune'),
  'Travelling': FrAdj('voyageur', 'voyageuse'),
  'Frozen': FrAdj('gelé', 'gelée'),
  'Painted': FrAdj('peint', 'peinte'),
  'Enchanted': FrAdj('enchanté', 'enchantée'),
  'Dazzling': FrAdj('éblouissant', 'éblouissante'),
  'Treasured': FrAdj('chéri', 'chérie'),
  'Homemade': FrAdj('fait maison', 'faite maison'),
  'Splendid': FrAdj('splendide'),
  'Charming': FrAdj('charmant', 'charmante'),
  'Beloved': FrAdj('bien-aimé', 'bien-aimée'),
  'Peculiar': FrAdj('étrange'),
};

/// Title nouns (`NameKind.titleNoun`): each place's own twelve, and the
/// ten lost things of Christmas.
const Map<String, FrNoun> frTitleNouns = <String, FrNoun>{
  // Home
  'Teacup': FrNoun('Tasse', _f),
  'Key': FrNoun('Clé', _f),
  'Slipper': FrNoun('Pantoufle', _f),
  'Doorbell': FrNoun('Sonnette', _f),
  'Curtain': FrNoun('Rideau', _m),
  'Saucepan': FrNoun('Casserole', _f),
  'Cushion': FrNoun('Coussin', _m),
  'Doormat': FrNoun('Paillasson', _m),
  'Armchair': FrNoun('Fauteuil', _m),
  'Teapot': FrNoun('Théière', _f),
  'Photograph': FrNoun('Photo', _f),
  'Blanket': FrNoun('Couverture', _f),
  // Beach
  'Sandcastle': FrNoun('Château de sable', _m),
  'Seashell': FrNoun('Coquillage', _m),
  'Sunhat': FrNoun('Chapeau de soleil', _m),
  'Lighthouse': FrNoun('Phare', _m),
  'Tide': FrNoun('Marée', _f),
  'Deckchair': FrNoun('Transat', _m),
  'Lifebelt': FrNoun('Bouée', _f),
  'Flip-Flop': FrNoun('Tong', _f),
  'Bucket': FrNoun('Seau', _m),
  'Crab': FrNoun('Crabe', _m),
  'Postcard': FrNoun('Carte postale', _f),
  'Parasol': FrNoun('Parasol', _m),
  // Forest
  'Acorn': FrNoun('Gland', _m),
  'Mushroom': FrNoun('Champignon', _m),
  'Owl': FrNoun('Hibou', _m, h: true),
  'Trail': FrNoun('Sentier', _m),
  'Fern': FrNoun('Fougère', _f),
  'Pinecone': FrNoun('Pomme de pin', _f),
  'Moss': FrNoun('Mousse', _f),
  'Birdhouse': FrNoun('Nichoir', _m),
  'Hollow': FrNoun('Terrier', _m),
  'Footprint': FrNoun('Empreinte', _f),
  'Axe': FrNoun('Hache', _f, h: true),
  'Birdsong': FrNoun("Chant d'oiseau", _m),
  // City
  'Taxi': FrNoun('Taxi', _m),
  'Newspaper': FrNoun('Journal', _m),
  'Tram': FrNoun('Tramway', _m),
  'Alley': FrNoun('Ruelle', _f),
  'Rooftop': FrNoun('Toit', _m),
  'Briefcase': FrNoun('Mallette', _f),
  'Pigeon': FrNoun('Pigeon', _m),
  'Signpost': FrNoun('Panneau', _m),
  'Receipt': FrNoun('Ticket de caisse', _m),
  'Umbrella': FrNoun('Parapluie', _m),
  'Pavement': FrNoun('Trottoir', _m),
  'Clocktower': FrNoun('Horloge', _f),
  // Farm
  'Scarecrow': FrNoun('Épouvantail', _m),
  'Pitchfork': FrNoun('Fourche', _f),
  'Rooster': FrNoun('Coq', _m),
  'Haystack': FrNoun('Meule de foin', _f),
  'Milk Pail': FrNoun('Seau à lait', _m),
  'Horseshoe': FrNoun('Fer à cheval', _m),
  'Wheelbarrow': FrNoun('Brouette', _f),
  'Fence': FrNoun('Clôture', _f),
  'Egg Basket': FrNoun("Panier d'œufs", _m),
  'Weathervane': FrNoun('Girouette', _f),
  'Gate': FrNoun('Portail', _m),
  'Harvest': FrNoun('Récolte', _f),
  // School
  'Blackboard': FrNoun('Tableau noir', _m),
  'Satchel': FrNoun('Cartable', _m),
  'Ruler': FrNoun('Règle', _f),
  'Homework': FrNoun('Devoir', _m),
  'Bell': FrNoun('Cloche', _f),
  'Notebook': FrNoun('Cahier', _m),
  'Chalk': FrNoun('Craie', _f),
  'Report Card': FrNoun('Bulletin', _m),
  'Lunchbox': FrNoun('Boîte à goûter', _f),
  'Pencil': FrNoun('Crayon', _m),
  'Register': FrNoun("Cahier d'appel", _m),
  'Eraser': FrNoun('Gomme', _f),
  // Train
  'Ticket': FrNoun('Billet', _m),
  'Luggage': FrNoun('Bagage', _m),
  'Whistle': FrNoun('Sifflet', _m),
  'Timetable': FrNoun('Horaire', _m),
  'Platform': FrNoun('Quai', _m),
  'Lantern': FrNoun('Lanterne', _f),
  'Carriage': FrNoun('Wagon', _m),
  'Compartment': FrNoun('Compartiment', _m),
  'Signal': FrNoun('Signal', _m),
  'Tunnel': FrNoun('Tunnel', _m),
  'Berth': FrNoun('Couchette', _f),
  'Luggage Rack': FrNoun('Porte-bagages', _m),
  // Ship
  'Anchor': FrNoun('Ancre', _f),
  'Porthole': FrNoun('Hublot', _m, h: true),
  'Compass': FrNoun('Boussole', _f),
  'Logbook': FrNoun('Journal de bord', _m),
  'Lifebuoy': FrNoun('Bouée de sauvetage', _f),
  'Rope': FrNoun('Corde', _f),
  'Gangway': FrNoun('Passerelle', _f),
  'Chart': FrNoun('Carte marine', _f),
  'Hammock': FrNoun('Hamac', _m, h: true),
  'Spyglass': FrNoun('Longue-vue', _f),
  'Sail': FrNoun('Voile', _f),
  'Cargo': FrNoun('Cargaison', _f),
  // Camp
  'Marshmallow': FrNoun('Guimauve', _f),
  'Sleeping Bag': FrNoun('Sac de couchage', _m),
  'Torch': FrNoun('Lampe de poche', _f),
  'Rucksack': FrNoun('Sac à dos', _m),
  'Tent Peg': FrNoun('Piquet de tente', _m),
  'Kettle': FrNoun('Bouilloire', _f),
  'Flask': FrNoun('Gourde', _f),
  'Songbook': FrNoun('Chansonnier', _m),
  'Paddle': FrNoun('Pagaie', _f),
  'Guy Rope': FrNoun('Hauban', _m, h: true),
  'Firewood': FrNoun('Fagot', _m),
  'Billycan': FrNoun('Gamelle', _f),
  // Hotel
  'Room Key': FrNoun('Clé de chambre', _f),
  'Luggage Cart': FrNoun('Chariot à bagages', _m),
  'Suite': FrNoun('Suite', _f),
  'Guestbook': FrNoun("Livre d'or", _m),
  'Trolley': FrNoun('Desserte', _f),
  'Towel': FrNoun('Serviette', _f),
  'Minibar': FrNoun('Minibar', _m),
  'Revolving Door': FrNoun('Porte tambour', _f),
  'Elevator': FrNoun('Ascenseur', _m),
  'Wake-Up Call': FrNoun('Réveil', _m),
  'Pillow': FrNoun('Oreiller', _m),
  'Reservation': FrNoun('Réservation', _f),
  // Park
  'Picnic': FrNoun('Pique-nique', _m),
  'Kite': FrNoun('Cerf-volant', _m),
  'Duck': FrNoun('Canard', _m),
  'Bandstand': FrNoun('Kiosque à musique', _m),
  'Ice Cream': FrNoun('Glace', _f),
  'Squirrel': FrNoun('Écureuil', _m),
  'Frisbee': FrNoun('Frisbee', _m),
  'Watering Can': FrNoun('Arrosoir', _m),
  'Birdbath': FrNoun("Bain d'oiseaux", _m),
  'Sundial': FrNoun('Cadran solaire', _m),
  'Carousel': FrNoun('Manège', _m),
  'Balloon': FrNoun('Ballon', _m),
  // Museum
  'Painting': FrNoun('Tableau', _m),
  'Fossil': FrNoun('Fossile', _m),
  'Mummy': FrNoun('Momie', _f),
  'Catalogue': FrNoun('Catalogue', _m),
  'Exhibit': FrNoun('Pièce de musée', _f),
  'Audio Guide': FrNoun('Audioguide', _m),
  'Portrait': FrNoun('Portrait', _m),
  'Relic': FrNoun('Relique', _f),
  'Display Case': FrNoun('Vitrine', _f),
  'Ticket Stub': FrNoun("Ticket d'entrée", _m),
  'Mask': FrNoun('Masque', _m),
  'Sculpture': FrNoun('Sculpture', _f),
  // IT Office
  'Password': FrNoun('Mot de passe', _m),
  'Laptop': FrNoun('Ordinateur', _m),
  'Stapler': FrNoun('Agrafeuse', _f),
  'Coffee Mug': FrNoun('Tasse à café', _f),
  'Deadline': FrNoun('Date limite', _f),
  'Spreadsheet': FrNoun('Tableur', _m),
  'Keycard': FrNoun('Badge', _m),
  'Sticky Note': FrNoun('Post-it', _m),
  'Printout': FrNoun('Feuille imprimée', _f),
  'Headset': FrNoun('Casque', _m),
  'Backup': FrNoun('Sauvegarde', _f),
  'Memo': FrNoun('Mémo', _m),
  // Police Station
  'Badge': FrNoun('Insigne', _m),
  'Fingerprint': FrNoun('Empreinte digitale', _f),
  'Handcuffs': FrNoun('Menottes', _fp),
  'Alibi': FrNoun('Alibi', _m),
  'Case File': FrNoun('Dossier', _m),
  'Siren': FrNoun('Sirène', _f),
  'Mugshot': FrNoun("Photo d'identité", _f),
  'Witness': FrNoun('Témoin', _m),
  'Statement': FrNoun('Déposition', _f),
  'Patrol': FrNoun('Patrouille', _f),
  'Evidence Bag': FrNoun('Sachet de preuves', _m),
  'Magnifier': FrNoun('Loupe', _f),
  // E-sports Arena
  'Joystick': FrNoun('Joystick', _m),
  'High Score': FrNoun('Record', _m),
  'Controller': FrNoun('Manette', _f),
  'Final Round': FrNoun('Finale', _f),
  'Team Jersey': FrNoun('Maillot', _m),
  'Scoreboard': FrNoun('Tableau des scores', _m),
  'Power-Up': FrNoun('Bonus', _m),
  'Replay': FrNoun('Ralenti', _m),
  'Keyboard': FrNoun('Clavier', _m),
  'Champion': FrNoun('Champion', _m),
  'Wildcard': FrNoun('Joker', _m),
  'Medal': FrNoun('Médaille', _f),
  // Apartment Building
  'Letterbox': FrNoun('Boîte aux lettres', _f),
  'Staircase': FrNoun('Escalier', _m),
  'Landlord': FrNoun('Propriétaire', _m),
  'Balcony': FrNoun('Balcon', _m),
  'Lift': FrNoun('Monte-charge', _m),
  'Doorstep': FrNoun('Seuil', _m),
  'Neighbour': FrNoun('Voisin', _m),
  'Parcel': FrNoun('Colis', _m),
  'Buzzer': FrNoun('Interphone', _m),
  'Washing Line': FrNoun('Corde à linge', _f),
  'Skylight': FrNoun('Lucarne', _f),
  'Tenant': FrNoun('Locataire', _m),
  // Paris Crossroads
  'Croissant': FrNoun('Croissant', _m),
  'Baguette': FrNoun('Baguette', _f),
  'Beret': FrNoun('Béret', _m),
  'Accordion': FrNoun('Accordéon', _m),
  'Macaron': FrNoun('Macaron', _m),
  'Poodle': FrNoun('Caniche', _m),
  'Eclair': FrNoun('Éclair', _m),
  'Metro Ticket': FrNoun('Ticket de métro', _m),
  'Easel': FrNoun('Chevalet', _m),
  'Crepe': FrNoun('Crêpe', _f),
  'Waiter': FrNoun('Serveur', _m),
  'Menu': FrNoun('Menu', _m),
  // Flower Market
  'Tulip': FrNoun('Tulipe', _f),
  'Bouquet': FrNoun('Bouquet', _m),
  'Rose': FrNoun('Rose', _f),
  'Daisy': FrNoun('Pâquerette', _f),
  'Sunflower': FrNoun('Tournesol', _m),
  'Seed Packet': FrNoun('Sachet de graines', _m),
  'Wreath': FrNoun('Couronne', _f),
  'Flowerpot': FrNoun('Pot de fleurs', _m),
  'Orchid': FrNoun('Orchidée', _f),
  'Petal': FrNoun('Pétale', _m),
  'Ribbon': FrNoun('Ruban', _m),
  'Bumblebee': FrNoun('Bourdon', _m),
  // Music Festival
  'Guitar': FrNoun('Guitare', _f),
  'Wristband': FrNoun("Bracelet d'entrée", _m),
  'Encore': FrNoun('Rappel', _m),
  'Microphone': FrNoun('Micro', _m),
  'Drumstick': FrNoun('Baguette de tambour', _f),
  'Setlist': FrNoun('Programme', _m),
  'Poster': FrNoun('Affiche', _f),
  'Glow Stick': FrNoun('Bâton lumineux', _m),
  'Tambourine': FrNoun('Tambourin', _m),
  'Headliner': FrNoun("Tête d'affiche", _f),
  'Amplifier': FrNoun('Ampli', _m),
  'Banjo': FrNoun('Banjo', _m),
  // Desert Oasis
  'Mirage': FrNoun('Mirage', _m),
  'Caravan': FrNoun('Caravane', _f),
  'Waterskin': FrNoun('Outre', _f),
  'Sandstorm': FrNoun('Tempête de sable', _f),
  'Scorpion': FrNoun('Scorpion', _m),
  'Date Palm': FrNoun('Dattier', _m),
  'Turban': FrNoun('Turban', _m),
  'Oasis': FrNoun('Oasis', _f),
  'Camel Bell': FrNoun('Clochette', _f),
  'Dune': FrNoun('Dune', _f),
  'Lizard': FrNoun('Lézard', _m),
  'Star Map': FrNoun('Carte du ciel', _f),
  // Jungle
  'Parrot': FrNoun('Perroquet', _m),
  'Vine': FrNoun('Liane', _f),
  'Toucan': FrNoun('Toucan', _m),
  'Idol': FrNoun('Idole', _f),
  'Monkey': FrNoun('Singe', _m),
  'Banana': FrNoun('Banane', _f),
  'Tree Frog': FrNoun('Rainette', _f),
  'Butterfly': FrNoun('Papillon', _m),
  'Coconut': FrNoun('Noix de coco', _f),
  'Explorer': FrNoun('Explorateur', _m),
  'Treasure Map': FrNoun('Carte au trésor', _f),
  'Jaguar': FrNoun('Jaguar', _m),
  // Cairo Bazaar
  'Spice Jar': FrNoun("Pot d'épices", _m),
  'Carpet': FrNoun('Tapis', _m),
  'Scarab': FrNoun('Scarabée', _m),
  'Papyrus': FrNoun('Papyrus', _m),
  'Pyramid': FrNoun('Pyramide', _f),
  'Tea Glass': FrNoun('Verre à thé', _m),
  'Brass Lamp': FrNoun('Lampe en cuivre', _f),
  'Felucca': FrNoun('Felouque', _f),
  'Sphinx': FrNoun('Sphinx', _m),
  'Mint Tea': FrNoun('Thé à la menthe', _m),
  'Perfume Bottle': FrNoun('Flacon de parfum', _m),
  'Backgammon': FrNoun('Backgammon', _m),
  // Indian Street
  'Bangle': FrNoun('Bracelet', _m),
  'Marigold': FrNoun("Œillet d'Inde", _m),
  'Sari': FrNoun('Sari', _m),
  'Chai': FrNoun('Chaï', _m),
  'Sitar': FrNoun('Sitar', _m),
  'Mango': FrNoun('Mangue', _f),
  'Samosa': FrNoun('Samosa', _m),
  'Elephant': FrNoun('Éléphant', _m),
  'Peacock': FrNoun('Paon', _m),
  'Tiffin': FrNoun('Boîte à repas', _f),
  'Garland': FrNoun('Guirlande', _f),
  'Spice Box': FrNoun('Boîte à épices', _f),
  // London
  'Bowler Hat': FrNoun('Chapeau melon', _m),
  'Double-Decker': FrNoun('Bus à étage', _m),
  'Crumpet': FrNoun('Crumpet', _m),
  'Raincoat': FrNoun('Imperméable', _m),
  'Pocket Watch': FrNoun('Montre', _f),
  'Guardsman': FrNoun('Garde royal', _m),
  'Telephone': FrNoun('Téléphone', _m),
  'Scone': FrNoun('Scone', _m),
  'Monocle': FrNoun('Monocle', _m),
  'Cab': FrNoun('Taxi londonien', _m),
  'Walking Stick': FrNoun('Canne', _f),
  'Marmalade': FrNoun('Marmelade', _f),
  // What is lost at Christmas ("Wreath" is the Flower Market's too).
  'Present': FrNoun('Cadeau', _m),
  'Star': FrNoun('Étoile', _f),
  'Sleigh Bell': FrNoun('Grelot', _m),
  'Mitten': FrNoun('Moufle', _f),
  'Candy Cane': FrNoun("Sucre d'orge", _m),
  'Snow Globe': FrNoun('Boule à neige', _f),
  'Stocking': FrNoun('Chaussette', _f),
  // "Petit train" in a sentence; a title has its own adjective ("Le
  // Petit Train", "Le Train doré").
  'Toy Train': FrNoun('Train', _m),
  'Toy Drum': FrNoun('Tambour', _m),
  // What is lost: a Detective title names it since 2026-12-03 ("The
  // Sparkling Ruby"; GEN-033; agent drafts, TODO 142). Key, Pocket
  // Watch and Painting are above.
  'Ruby': FrNoun('Rubis', _m),
  'Wallet': FrNoun('Portefeuille', _m),
  'Necklace': FrNoun('Collier', _m),
  'Crown': FrNoun('Couronne', _f),
  'Gold Coin': FrNoun("Pièce d'or", _f),
  'Diamond Ring': FrNoun('Bague', _f),
  'Piggy Bank': FrNoun('Tirelire', _f),
  // What the cats find: a Cats title names it ("The Sleepy Mouse";
  // 2026-12-02, draft, TODO 142). Short, as a title has its own adjective.
  'Mouse': FrNoun('Souris', _f),
  'Kitten': FrNoun('Chaton', _m),
  'Fish': FrNoun('Poisson', _m),
  'Ball of Wool': FrNoun('Pelote', _f),
  'Toy Bird': FrNoun('Oiseau-jouet', _m),
  'Collar Bell': FrNoun('Clochette', _f),
  'Feather Toy': FrNoun('Jouet à plumes', _m),
  'Cat Treat Bag': FrNoun('Friandise', _f),
  'Sardine Tin': FrNoun('Boîte de sardines', _f),
  'Sock': FrNoun('Chaussette', _f),
};

// ---------------------------------------------------------------------
// The pieces every French sentence is made of
// ---------------------------------------------------------------------

mixin FrCommon on WordingBase {
  /// The noun of object [kind] of case [c].
  FrNoun objectNoun(CaseDef c, int kind) {
    final key = c.kinds[kind].name;
    return frObjects[key] ?? FrNoun(key, _m);
  }

  /// The noun of object [kind] as a rule line names it: the plural of
  /// [frPlurals] when the case has two or more ([severalOf]; owner,
  /// 2026-12-07, problem 127): "sauf les plantes en pot".
  FrNoun ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? frPlurals[c.kinds[kind].name] : null) ??
      objectNoun(c, kind);

  /// The noun of area [a] of case [c].
  FrArea areaNoun(CaseDef c, int a) {
    final key = c.areas[a].name;
    return placed(frAreas, key, c.setting) ?? FrArea(key, _m);
  }

  /// "colonne 2, ligne 3": the column first, as in English (APP-GAM-014).
  /// It stands after "la case" in a sentence and alone on a card. Each
  /// number is tied to its word (2026-12-03, as [frTypo] does): a lesson
  /// puts the square into its line after the typography.
  @override
  String squareName(int col, int row) => 'colonne ${col + 1}, ligne ${row + 1}';

  /// The grid [g] of case [c]: "Étage".
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// What the case is about, as a noun: "portefeuille", "pelote de laine".
  FrFind findEntry(Find find) =>
      frLost[find.key] ??
      frFinds[find.key] ??
      FrFind(FrNoun(find.name, _m), 'perdu', 'a trouvé');

  /// True when the story is the cats' own (not a Christmas case).
  bool cats(CaseDef c, Mode mode) => mode == Mode.cat && c.lost == null;

  /// Who the rule against touching speaks of: "Aucun" ([first] at the
  /// start of a sentence). The rule binds the silent piece too, and a
  /// mouse is no cat and a ruby no person, so it names nobody (2026-12-02,
  /// as the English; until then "Personne" in the detective's story).
  String nobodyNear(CaseDef c, Mode mode, {bool first = true}) =>
      first ? 'Aucun' : 'aucun';

  /// True when person [p] is the silent piece, said as a thing: "la
  /// souris" as "le rubis" (tutorial audit B1, owner 2026-12-03; until
  /// then the mouse and the kitten were called by the silent piece's
  /// name, "Vera").
  bool isThing(CaseDef c, int p, Mode mode) => p == c.silent;

  /// True when the piece is spoken of in the feminine: a woman, a female
  /// cat, or a thing whose noun is feminine.
  bool pieceFem(CaseDef c, int p, Mode mode) => isThing(c, p, mode)
      ? findEntry(findOf(c, mode)).noun.fem
      : c.people[p].gender == Gender.female;

  /// "**Ben**", or "le **portefeuille**" for a silent piece that is a
  /// thing. [first] at the start of a sentence: "Le **portefeuille**".
  /// "le **Père Noël**", "La **Mère Noël**" with their article (owner,
  /// 2026-12-06 (review walkthrough), [frNameArticle]).
  String piece(CaseDef c, int p, Mode mode, {bool first = false}) {
    if (!isThing(c, p, mode)) {
      final who = personName(c.people[p]);
      return '${frNameArticle(who, first: first)}**$who**';
    }
    final noun = findEntry(findOf(c, mode)).noun;
    final le = first ? capital(noun.le) : noun.le;
    return '$le**${noun.word}**';
  }

  /// "de **Ben**", "d'**Anna**", "du **portefeuille**".
  String pieceDe(CaseDef c, int p, Mode mode) {
    if (!isThing(c, p, mode)) {
      final who = personName(c.people[p]);
      return '${frDeName(who)}**$who**';
    }
    final noun = findEntry(findOf(c, mode)).noun;
    return '${noun.du}**${noun.word}**';
  }

  /// The lost thing a Christmas case puts in the silent place has a name
  /// in the list of people ("Star"): it is said in French ("Étoile").
  /// Everybody else keeps their name, and so their letter.
  ///
  /// Santa and Mrs Claus are "Père Noël" and "Mère Noël", each tied by a
  /// no-break space (owner, 2026-12-03, decisions.md; until then they kept
  /// their English names). [Person.name] stays English: the heads are
  /// found by it, and the disc letters (S, M) are the person's id.
  @override
  String personName(Person person) {
    if (person.isSilent && person.id == lostId) {
      final key = person.name.toLowerCase().replaceAll(' ', '_');
      final found = frLost[key];
      if (found != null) return frTypo(capital(found.noun.word));
    }
    return frCast[person.name] ?? person.name;
  }
}

/// The names, from the tables.
mixin FrNames on WordingBase, FrCommon {
  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => frObjects.containsKey(key),
    NameKind.area => frAreas.containsKey(key),
    NameKind.place => frPlaces.containsKey(key),
    NameKind.grid => frGrids.containsKey(key),
    NameKind.trait => frTraits.containsKey(key),
    NameKind.find => frFinds.containsKey(key),
    NameKind.lost => frLost.containsKey(key),
    NameKind.opening => frOpenings.containsKey(key),
    NameKind.titleNoun => frTitleNouns.containsKey(key),
    NameKind.titleAdjective => frTitleAdjectives.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) =>
      frTypo(switch (kind) {
        NameKind.object => frObjects[key]?.word ?? key,
        NameKind.area => placed(frAreas, key, place)?.word ?? key,
        NameKind.place => frPlaces[key] ?? capital(key),
        NameKind.grid => frGrids[key] ?? key,
        NameKind.trait => frTraits[key]?.word ?? key,
        NameKind.find => frFinds[key]?.noun.word ?? key,
        NameKind.lost => frLost[key]?.noun.word ?? key,
        NameKind.opening => frOpenings[key]?.word ?? key,
        NameKind.titleNoun => frTitleNouns[key]?.word ?? key,
        NameKind.titleAdjective => frTitleAdjectives[key]?.m ?? key,
      });

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    final out = _forms(kind, key, place);
    return <String, String>{
      for (final e in out.entries) e.key: frTypo(e.value),
    };
  }

  Map<String, String> _forms(NameKind kind, String key, String? place) {
    switch (kind) {
      case NameKind.object:
      case NameKind.opening:
        final n = (kind == NameKind.object ? frObjects : frOpenings)[key];
        if (n == null) return <String, String>{'nom': key};
        return <String, String>{
          'un': n.aWord,
          'le': n.theWord,
          'à côté de': n.plural
              ? 'à côté de ${n.word}'
              : 'à côté ${frDe(n.un)}${n.aWord}',
          'pas de': 'pas ${n.de}${n.word}',
        };
      case NameKind.area:
        final a = placed(frAreas, key, place);
        if (a == null) return <String, String>{'nom': key};
        return <String, String>{
          'dans': a.inWord,
          'le': a.theWord,
          'de': '${a.du}${a.word}',
          'que dans': '${frQue(a.inWord)}${a.inWord}',
        };
      case NameKind.grid:
        final g = name(kind, key);
        return <String, String>{
          'sur': 'sur la grille $g',
          'de': 'de la grille $g',
        };
      case NameKind.trait:
        final t = frTraits[key];
        if (t == null) return <String, String>{'nom': key};
        return <String, String>{
          'avec': 'avec ${t.aWord}',
          'sans': 'sans ${t.word}',
        };
      case NameKind.find:
      case NameKind.lost:
        final f = (kind == NameKind.find ? frFinds : frLost)[key];
        if (f == null) return <String, String>{'nom': key};
        final n = f.noun;
        return <String, String>{
          'le': n.theWord,
          'du': '${n.du}${n.word}',
          'carte': capital(n.word),
          if (f.what.isNotEmpty) 'ce qui est arrivé': '${n.theWord} ${f.what}',
          if (f.did.isNotEmpty)
            "ce qu'a fait le coupable": '${f.did} ${n.theWord}',
          'pronom': n.fem ? 'la' : 'le',
        };
      case NameKind.place:
        return <String, String>{'nom': name(kind, key)};
      case NameKind.titleNoun:
        final n = frTitleNouns[key];
        if (n == null) return <String, String>{'nom': key};
        return <String, String>{
          'adjectif après': titleFrom('Curious', key),
          'adjectif avant': titleFrom('Old', key),
        };
      case NameKind.titleAdjective:
        final a = frTitleAdjectives[key];
        if (a == null) return <String, String>{'nom': key};
        return <String, String>{
          'masculin': titleFrom(key, 'Armchair'),
          'féminin': titleFrom(key, 'Key'),
          'devant une voyelle': titleFrom(key, 'Scarecrow'),
        };
    }
  }

  /// "Le Fauteuil curieux", "La Dernière Clé", "Le Vieil Épouvantail",
  /// "L'Étoile perdue", "Les Menottes cassées". The article and the first
  /// noun take a capital, and so does an adjective that stands before the
  /// noun, as French titles are written.
  @override
  String titleFrom(String adjective, String noun) {
    final n = frTitleNouns[noun];
    final a = frTitleAdjectives[adjective];
    if (n == null || a == null) return 'The $adjective $noun';
    final String rest;
    if (a.before) {
      final adj = a.agree(n, vowel: n.elides);
      rest =
          '${adj.split(' ').map(capital).join(' ')} '
          '${n.word}';
    } else {
      rest = '${n.word} ${a.agree(n)}';
    }
    final first = a.before ? a.agree(n, vowel: n.elides) : n.word;
    final elides = frElides(first, aspirated: !a.before && n.h);
    final article = n.plural
        ? 'Les '
        : elides
        ? "L'"
        : n.fem
        ? 'La '
        : 'Le ';
    return frTypo('$article$rest');
  }

  /// "Le Rubis étrange dans la Boulangerie" (GEN-033; draft, TODO 142).
  @override
  String titleIn(String title, String area) {
    final a = frAreas[area];
    // Through frTypo: "dans l’Entrée", not a straight apostrophe (Gemini
    // review + agent, 2026-12-06).
    return a == null ? '$title ($area)' : frTypo('$title ${a.inWord}');
  }
}
