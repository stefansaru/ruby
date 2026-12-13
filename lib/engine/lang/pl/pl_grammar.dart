/// Polish: the grammar every sentence leans on. Agreement of the past
/// tense, the three shapes a noun takes after a number, the noun types of
/// the tables, and the small words that follow gender.
library;

/// What a verb or an adjective agrees with: masculine, feminine or neuter
/// singular; plural of men or mixed company ("byli"); any other plural
/// ("były").
enum G { m, f, n, pv, pn }

/// The six cases the game uses (no vocative).
enum Case { nom, gen, dat, acc, ins, loc }

String _pick(G g, List<String> forms) => forms[g.index];

/// "był", "była", "było", "byli", "były".
String byl(G g) =>
    _pick(g, const <String>['był', 'była', 'było', 'byli', 'były']);

/// "miał", "miała", "miało", "mieli", "miały".
String mial(G g) =>
    _pick(g, const <String>['miał', 'miała', 'miało', 'mieli', 'miały']);

/// "widział", "widziała", "widziało", "widzieli", "widziały".
String widzial(G g) => _pick(g, const <String>[
  'widział',
  'widziała',
  'widziało',
  'widzieli',
  'widziały',
]);

/// "sam", "sama", "samo", "sami", "same": alone.
String sam(G g) =>
    _pick(g, const <String>['sam', 'sama', 'samo', 'sami', 'same']);

/// Which of the three shapes a noun takes after the number [n]:
/// 0 for one ("1 rząd"), 1 for a few ("2 rzędy", "23 rzędy"), 2 for many
/// ("5 rzędów", "12 rzędów", "0 rzędów").
int shapeOf(int n) {
  final a = n.abs();
  if (a == 1) return 0;
  final ones = a % 10;
  final tens = a % 100;
  if (ones >= 2 && ones <= 4 && (tens < 12 || tens > 14)) return 1;
  return 2;
}

/// [one], [few] or [many] for the number [n].
String byNumber(int n, String one, String few, String many) =>
    <String>[one, few, many][shapeOf(n)];

/// "rząd", "rzędy", "rzędów" (the nominative, which is also how a
/// distance is said: "2 rzędy wyżej").
String rzedy(int n) => byNumber(n, 'rząd', 'rzędy', 'rzędów');

/// "kolumna", "kolumny", "kolumn": as a subject ("2 kolumny zostają").
String kolumny(int n) => byNumber(n, 'kolumna', 'kolumny', 'kolumn');

/// "kolumnę", "kolumny", "kolumn": as a distance ("1 kolumnę na lewo").
String kolumnyAcc(int n) => byNumber(n, 'kolumnę', 'kolumny', 'kolumn');

/// "krok", "kroki", "kroków".
String kroki(int n) => byNumber(n, 'krok', 'kroki', 'kroków');

/// "pole", "pola", "pól".
String pola(int n) => byNumber(n, 'pole', 'pola', 'pól');

/// "z" or "ze" before [word] ("z Anną", "ze skarpetą", "ze śnieżną
/// kulą", "z szalikiem"): "ze" before s, z, ś, ź, ż, sz or rz followed by
/// another consonant.
String zPrep(String word) {
  final w = word.toLowerCase();
  const vowels = 'aąeęioóuy';
  var rest = '';
  if (w.startsWith('sz') || w.startsWith('rz')) {
    rest = w.substring(2);
  } else if (w.isNotEmpty && 'szśźż'.contains(w[0])) {
    rest = w.substring(1);
  } else {
    return 'z';
  }
  if (rest.isEmpty || rest[0] == ' ') return 'z';
  return vowels.contains(rest[0]) ? 'z' : 'ze';
}

/// A one-letter word (w, z, i, a, o, u) standing alone, perhaps closed by
/// a bold or link mark, and the space after it.
final RegExp _oneLetter = RegExp(
  r'(?<![\p{L}\p{N}])([aiouwzAIOUWZ])((?:\*\*|\]\])*) ',
  unicode: true,
);

/// [s] with every one-letter word tied to the next by a no-break space
/// (U+00A0): Polish typography leaves no "w", "z", "i", "a", "o" or "u"
/// at the end of a line (tutorial audit, Polish reader, 2026-12-03;
/// A6). Said of lessons, statements and hints.
String plTie(String s) =>
    s.replaceAllMapped(_oneLetter, (Match m) => '${m.group(1)}${m.group(2)} ');

/// A noun with its six cases and its gender: what the game is about (a
/// wallet, a mouse, a star).
class Noun {
  const Noun(
    this.g,
    this.nom,
    this.gen,
    this.dat,
    this.acc,
    this.ins,
    this.loc,
  );
  final G g;
  final String nom;
  final String gen;
  final String dat;
  final String acc;
  final String ins;
  final String loc;

  String of(Case c) => switch (c) {
    Case.nom => nom,
    Case.gen => gen,
    Case.dat => dat,
    Case.acc => acc,
    Case.ins => ins,
    Case.loc => loc,
  };
}

/// An object of the grid. [gen] after "obok" and after "nie"; [acc] after
/// "widział" and "miał"; [loc] after [prep] ("na krześle", "w łódce") for
/// an object somebody can be on. [g] is the gender, [G.pn] for a noun
/// that is only ever plural ("sanie", "sanki").
class Thing {
  const Thing(this.g, this.nom, this.gen, this.acc, [this.prep, this.loc]);
  final G g;
  final String nom;
  final String gen;
  final String acc;

  /// "na" or "w": only for an object somebody can be on.
  final String? prep;
  final String? loc;
}

/// An area. [prep] and [where] say "in" it: "w" + "kuchni", "na" +
/// "pokładzie", "przy" + "wejściu", "wśród" + "sosen", "u" + "krawca".
class Place {
  const Place(this.nom, this.prep, this.where);
  final String nom;
  final String prep;
  final String where;
}

/// Those who are counted, in the three shapes a number asks for.
/// [one] "osoba", [oneGen] "osoby" (after "żadnej innej"), [oneAcc]
/// "osobę" (after "jak"), [few] "osoby" (after 2, 3, 4), [many] "osób".
/// A [virile] noun (men) takes the genitive plural after 2, 3 and 4 too,
/// and the verb in the neuter: "było 2 innych mężczyzn".
class Counted {
  const Counted(
    this.g,
    this.one,
    this.oneGen,
    this.oneAcc,
    this.few,
    this.many, {
    this.virile = false,
  });
  final G g;
  final String one;
  final String oneGen;
  final String oneAcc;
  final String few;
  final String many;
  final bool virile;

  /// The noun after the number [n]: "osoba", "osoby", "osób".
  String after(int n) => switch (shapeOf(n)) {
    0 => one,
    1 => virile ? many : few,
    _ => many,
  };

  /// What the verb agrees with after the number [n]: the noun's own
  /// gender for 1, the plural for 2 to 4 ("2 osoby były"), the neuter
  /// singular for 5 and more and for men ("5 osób było", "2 mężczyzn
  /// było").
  G verb(int n) => switch (shapeOf(n)) {
    0 => g,
    1 => virile ? G.n : G.pn,
    _ => G.n,
  };

  /// "inny", "inna", "inne", "innych": "other" before the noun after [n].
  String other(int n) => switch (shapeOf(n)) {
    0 => g == G.m ? 'inny' : 'inna',
    1 => virile ? 'innych' : 'inne',
    _ => 'innych',
  };

  /// "jeden" or "jedna".
  String get jeden => g == G.m ? 'jeden' : 'jedna';

  /// "każdy" or "każda".
  String get kazdy => g == G.m ? 'każdy' : 'każda';

  /// "żaden" or "żadna".
  String get zaden => g == G.m ? 'żaden' : 'żadna';

  /// "żadnego innego" or "żadnej innej".
  String get zadnegoInnego => g == G.m ? 'żadnego innego' : 'żadnej innej';
}

const Counted osoba = Counted(G.f, 'osoba', 'osoby', 'osobę', 'osoby', 'osób');
const Counted kot = Counted(G.m, 'kot', 'kota', 'kota', 'koty', 'kotów');

/// Those counted with the cats when the mouse (or the kitten) is in the
/// silent place: the rules count it too and it is no cat, but it is a
/// "zwierzak" (2026-12-01, the owner's ruling that a counted mouse is not
/// called a cat; Portuguese and Romanian say "animal"). Declined as
/// "kot". Since 2026-12-03 the statement also says that it counts the
/// mouse: "Licząc też myszkę, dokładnie 3 zwierzaki były w holu."
/// (tutorial audit B1/B2, owner: "Cat cards say it").
const Counted zwierzak = Counted(
  G.m,
  'zwierzak',
  'zwierzaka',
  'zwierzaka',
  'zwierzaki',
  'zwierzaków',
);
const Counted postac = Counted(
  G.f,
  'postać',
  'postaci',
  'postać',
  'postacie',
  'postaci',
);
const Counted mezczyzna = Counted(
  G.m,
  'mężczyzna',
  'mężczyzny',
  'mężczyznę',
  'mężczyźni',
  'mężczyzn',
  virile: true,
);
const Counted kobieta = Counted(
  G.f,
  'kobieta',
  'kobiety',
  'kobietę',
  'kobiety',
  'kobiet',
);
// The males and the females of the cats' story: "kocur" and "kotka"
// (owner, 2026-12-03: softer words, tom / she-cat style; tutorial audit
// D3). From 2026-12-01 to 2026-12-03 they were "samiec" and "samica",
// chosen because a statement about the males then counted the mouse;
// since 2026-12-02 a statement about a sex never counts it (GEN-059), so
// "kocur" is true of everyone it counts. Before 2026-12-01 they were
// "kocur" and "kotka" too.
const Counted kocur = Counted(
  G.m,
  'kocur',
  'kocura',
  'kocura',
  'kocury',
  'kocurów',
);
const Counted kotka = Counted(G.f, 'kotka', 'kotki', 'kotkę', 'kotki', 'kotek');
// The males and the females of the Christmas cast: "postać męska" and
// "postać żeńska", the adjective after the noun as a category label
// (owner, 2026-12-13 midday: elves, reindeer and a penguin were "pan" and
// "pani" from 2026-12-01; ChatGPT and Gemini both chose these words and
// this order, docs/features/Translation.md). Feminine, as "postać":
// "każda postać męska", "żadnej innej postaci żeńskiej".
const Counted postacMeska = Counted(
  G.f,
  'postać męska',
  'postaci męskiej',
  'postać męską',
  'postacie męskie',
  'postaci męskich',
);
const Counted postacZenska = Counted(
  G.f,
  'postać żeńska',
  'postaci żeńskiej',
  'postać żeńską',
  'postacie żeńskie',
  'postaci żeńskich',
);

/// A look: "w kapeluszu", "bez kapelusza"; of several who each wear one,
/// "w kapeluszach", "bez kapeluszy"; [nom] on a card.
class Look {
  const Look(this.nom, this.inIt, this.without, this.inThem, this.withoutThem);
  final String nom;

  /// After "w": "kapeluszu", "okularach", "szaliku".
  final String inIt;

  /// After "bez": "kapelusza", "okularów", "szalika".
  final String without;

  /// After "w", of several: "kapeluszach", "okularach", "szalikach".
  final String inThem;

  /// After "bez", of several: "kapeluszy", "okularów", "szalików".
  final String withoutThem;
}

/// The masculine adjective [m] for a noun of gender [g]: "ciekawski",
/// "ciekawska", "ciekawskie"; "ostatni", "ostatnia", "ostatnie"; "stary",
/// "stara", "stare". A plural noun ("kajdanki") takes the same ending as
/// a neuter one. The story's line of the find says it ("Zagubiony rubin");
/// here since 2026-12-11, when the case titles that it was written for were
/// retired (GEN-033).
String adjectiveFor(String m, G g) {
  if (g == G.m) return m;
  final space = m.indexOf(' ');
  final word = space < 0 ? m : m.substring(0, space);
  final rest = space < 0 ? '' : m.substring(space);
  final fem = g == G.f;
  final String out;
  if (word.endsWith('ki') || word.endsWith('gi')) {
    final stem = word.substring(0, word.length - 1);
    out = fem ? '${stem}a' : '${stem}ie';
  } else if (word.endsWith('i')) {
    out = fem ? '${word}a' : '${word}e';
  } else {
    final stem = word.substring(0, word.length - 1);
    out = fem ? '${stem}a' : '${stem}e';
  }
  return '$out$rest';
}
