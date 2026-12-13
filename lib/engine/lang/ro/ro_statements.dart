/// Romanian: the statements and the case rules.
///
/// How the sentences are built (see the terminology table in ro.dart):
///
/// - Romanian leaves the pronoun out: "Era în **bucătărie**." is "He was"
///   and "She was" alike. The speaker's gender shows only where a word
///   agrees: "singur" / "singură", "doar el" / "doar ea".
/// - A denied statement says "**Nu** era ..." and its noun takes "niciun"
///   or "nicio" in place of "un" or "o": "**Nu** era lângă nicio
///   **masă**."
/// - "Above" and its kin are comparisons, "mai sus decât **Cora**", so
///   that a name never needs a genitive. No "pe un rând" in front: "Era
///   **mai sus** decât **Ben**." (owner, 2026-12-03, problem 59: "pe un
///   rând mai sus" read as "exactly one row up").
/// - Counted nouns follow a number written in digits, with "de" from 20
///   on: "exact **2** persoane", "exact **20** de persoane".
/// - Who a statement counts depends on the story: people ("persoană",
///   "bărbat", "femeie"); with the cats "motan" and "pisică femelă" by sex (owner, 2026-12-03; "mascul" and "femelă" until then; "pisică femelă" since owner, 2026-12-06 (review walkthrough)), and "pisici" for cats counted by a look ("pisici" may mean any cat, owner 2026-12-03);
///   the characters at Christmas ("personaj", "băiat", "fată"). Owner's
///   ruling of 2026-12-01 (owner, 2026-12-08: personaj; prieten until
///   then). The silent piece is a thing to every sentence, the
///   mouse and the kitten too (owner, 2026-12-03, "Cat cards say it":
///   until then a mouse was counted among "animale" and called by the
///   silent piece's name). A sentence that counts the thing with everyone
///   says so: "Dacă numărăm și **șoricelul**, exact **3** ..." (owner,
///   2026-12-08, the walkthrough of the open rows: "Dacă numărăm" says
///   that the player counts; "Numărând și" until then).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'ro_names.dart';

/// The objects one is "în" and not "pe": "într-un **copac**" (owner,
/// 2026-12-04, GEN-070; English `enInKinds`). Only a cat can be on the
/// first six, so only a Cats sentence says them. Agent draft (TODO 142).
/// The bathtub is one for everyone since the owner's ruling of 2026-12-07
/// (problem 118, "Everyone, every mode": "oamenii ar trebui să poată fi în
/// cadă"): "Era în cadă.".
const Set<String> roInKinds = <String>{
  'tree', 'apple tree', 'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  'bathtub',
  // "Era în cort." (owner, 2026-12-09, R08).
  'tent',
};

/// The vehicles one is "pe" and not "în" in Romanian, a person and a
/// Christmas character too: "pe sanie", "pe sania de lemn" (owner,
/// 2026-12-07, problem 119: "please write 'pe' instead of 'în' sanie").
/// One sits on a sledge, not inside it; GEN-078's "in a vehicle" holds for
/// the others.
const Set<String> roOnVehicles = <String>{'sleigh', 'toboggan'};

/// Who a statement counts: the noun in the singular and the plural, and
/// whether it is feminine.
class RoWho {
  const RoWho(this.one, this.many, {required this.fem, this.tail = ''});
  final String one;
  final String many;
  final bool fem;

  /// " cu **pălărie**": what follows the noun.
  final String tail;
}

mixin RoCommon on WordingBase, RoNames {
  /// [s] with a capital first letter, the marks in front of it passed
  /// over: "**nu** era" gives "**Nu** era".
  String upFirst(String s) {
    var i = 0;
    while (i < s.length) {
      if (s.startsWith('**', i)) {
        i += 2;
      } else if (s.startsWith('[[', i)) {
        // A link has its words after the bar; with no bar, it is text
        // (until 2026-12-01 this went round for ever).
        final bar = s.indexOf('|', i);
        if (bar < 0) break;
        i = bar + 1;
      } else {
        break;
      }
    }
    if (i >= s.length) return s;
    return s.substring(0, i) + s[i].toUpperCase() + s.substring(i + 1);
  }

  /// True from 20 on (but for 101 to 119 and their like): the number
  /// takes "de" before its noun, "20 de persoane".
  bool takesDe(int n) => n >= 20 && (n % 100 == 0 || n % 100 >= 20);

  /// "**2** persoane", "**1** persoană", "**20** de persoane".
  String counted(int n, String one, String many, {bool bold = true}) {
    final number = bold ? '**$n**' : '$n';
    return n == 1 ? '$number $one' : '$number ${takesDe(n) ? 'de ' : ''}$many';
  }

  bool christmas(CaseDef c) => c.lost != null;

  /// True when one on object [kind] of [c], told in [mode], is "în" it and
  /// not "pe" it: the [roInKinds], and a vehicle for a person or a
  /// Christmas character (GEN-078) but the sledges of [roOnVehicles].
  bool roIn(CaseDef c, int kind, Mode mode) =>
      roInKinds.contains(c.kinds[kind].name) ||
      (insideVehicle(c, kind, mode) &&
          !roOnVehicles.contains(c.kinds[kind].name));
  bool cats(CaseDef c, Mode mode) => mode == Mode.cat && c.lost == null;

  /// "pe", "în", or "în spatele" a counter where staff stand (GEN-099;
  /// owner, 2026-12-11, night, batch 8: "în spatele tejghelei"
  /// everywhere; "după tejghea" until then). "Pe" and "în" take the
  /// accusative, "în spatele" the genitive ([roBehind], [behindObject], [prepIt]).
  String roOnPrep(CaseDef c, int kind, Mode mode) => c.kinds[kind].behind
      ? 'în spatele'
      : roIn(c, kind, mode)
      ? 'în'
      : 'pe';

  /// Whether object [kind] of [c] is one a person stands behind, said "în
  /// spatele" with the genitive (GEN-099), in a case that writes it so.
  bool roBehind(CaseDef c, int kind) =>
      c.kinds[kind].behind && roBehindGenitives.containsKey(c.kinds[kind].name);

  /// The genitive after "în spatele" of object [kind] of [c]: "**tejghelei
  /// de bar**" for the one of its kind, "unei **tejghele de bar**",
  /// "niciunei **tejghele de bar**" with [none]; unui and niciunui for a
  /// neuter.
  String behindObject(CaseDef c, int kind, {bool none = false}) {
    final n = objectNoun(c, kind);
    final g = roBehindGenitives[c.kinds[kind].name]!;
    if (onlyOne(c, kind)) return '**${objectMark(c.kinds[kind], g.$2)}**';
    final article = n.fem
        ? (none ? 'niciunei' : 'unei')
        : (none ? 'niciunui' : 'unui');
    return '$article **${objectMark(c.kinds[kind], g.$1)}**';
  }

  /// "pe el", "în ea", "în spatele ei": [prep] (from [roOnPrep]) and the
  /// pronoun of [n] in the case it takes.
  String prepIt(String prep, RoNoun n) => prep == 'în spatele'
      ? 'în spatele ${switch (n.it) {
          'ea' => 'ei',
          'el' => 'lui',
          _ => 'lor',
        }}'
      : '$prep ${n.it}';

  RoNoun objectNoun(CaseDef c, int kind) {
    final key = c.kinds[kind].name;
    return roObjects[key] ?? RoNoun('n', key, key);
  }

  /// Object [kind] as a rule line names it: the plural of [roPlurals]
  /// when the case has two or more ([severalOf]; owner, 2026-12-07,
  /// problem 127): "în afară de plantele în ghivece", "niciodată pe
  /// scaune".
  RoNoun ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? roPlurals[c.kinds[kind].name] : null) ??
      objectNoun(c, kind);

  /// "un **scaun**", "o **masă**"; [none] after "nu": "niciun **scaun**",
  /// "nicio **masă**". The name leads to the object's card.
  ///
  /// When the case has only one object of [kind] (GEN-074; owner,
  /// 2026-12-05, problem 92: "In romanian "pe un covor" should be "pe
  /// covor""), the object itself, and [none] says nothing more: after a
  /// preposition ([prep]: "pe", "lângă", "spre") the bare noun, "pe
  /// **covor**", "lângă **masă**", but the articled one when words follow
  /// it, "lângă **masa lungă**"; as the object of a verb ([prep] false:
  /// "are", "avea", "vedea") the articled noun, "putea vedea **fântâna**".
  /// [have] for "are" and "avea": denied, they keep "niciun", as the
  /// English keeps "has **no** rug".
  String anObject(CaseDef c, int kind, {bool none = false, bool prep = true, bool have = false}) {
    final n = objectNoun(c, kind);
    if (onlyOne(c, kind) && !(have && none)) return '**${objectMark(c.kinds[kind], theObject(n, prep: prep))}**';
    final article = none ? n.niciun : n.un;
    return '${article.isEmpty ? '' : '$article '}**${objectMark(c.kinds[kind], n.sg)}**';
  }

  /// "un scaun", "o trapă": [n] with its indefinite article, plain.
  String roAn(RoNoun n) => n.un.isEmpty ? n.sg : '${n.un} ${n.sg}';

  /// The one object [n] of its kind (GEN-074): after a preposition the
  /// bare noun when it stands alone ("pe covor"), the articled noun when
  /// words follow it ("pe masa lungă") and as the object of a verb
  /// ("are covorul").
  String theObject(RoNoun n, {bool prep = true}) =>
      prep && !n.sg.contains(' ') ? n.sg : n.def;

  RoArea areaOf(CaseDef c, int a) {
    final key = c.areas[a].name;
    return placed(roAreas, key, c.setting) ?? RoArea(key, 'în', key);
  }

  /// "în **bucătărie**", the preposition a link to the term "in", the name
  /// a link to the area (owner, 2026-12-07, problem 111: "Everywhere
  /// tappable").
  String inArea(CaseDef c, int a) => areaOf(c, a).phrase(
    (String p) => term('in', p),
    (String name) => areaMark(a, name),
  );

  /// "în **bucătărie**" with no link on the preposition; the name links
  /// its area.
  String inAreaPlain(CaseDef c, int a) => areaOf(c, a).phrase(
    (String p) => p,
    (String name) => areaMark(a, name),
  );

  /// True when [t], its "not"s taken off, is about seeing: a square then
  /// says "de aici se vede" (owner, 2026-12-06 (review walkthrough)).
  bool seesTest(CellTest t) {
    var x = t;
    while (x is Not) {
      x = x.inner;
    }
    return x is Sees;
  }

  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// " de la parter", " din vagoanele din față": where a line of grid [g]
  /// is, after the line (owner, 2026-12-12, the gameplay audit C-33; "de pe
  /// grila Parter" until then).
  String gridFrom(CaseDef c, int g) {
    final (prep, words) = gridAt(c, g);
    return ' ${roGridFrom(prep)} $words';
  }

  /// The preposition and the words of grid [g] ([roGridAt]); a grid no
  /// table has is "pe grila" and its name as written.
  (String, String) gridAt(CaseDef c, int g) =>
      roGridAt[c.grids[g].label] ?? ('pe', 'grila ${gridName(c, g)}');

  @override
  String squareName(int col, int row) => 'coloana ${col + 1}, rândul ${row + 1}';

  /// What the case is about, when it is a thing.
  RoThing thingOf(Find find) =>
      (findKind(find) == NameKind.lost ? roLost : roFinds)[find.key] ??
      RoThing(RoNoun('n', find.key, find.key), find.key, find.key, '', '');

  /// True when [p] is the silent piece of [c]: a thing in every story, the
  /// mouse and the kitten too since 2026-12-03 (tutorial audit B1).
  bool isThing(CaseDef c, int p, Mode mode) => p == c.silent;

  /// "**Ben**", or "**portofelul**" for a silent piece that is a thing.
  /// [first] at the start of a sentence: "**Portofelul**". [bare] after a
  /// preposition that takes no article: "pentru **portofel**".
  String piece(CaseDef c, int p, Mode mode, {bool first = false, bool bare = false}) {
    if (!isThing(c, p, mode)) return '**${personName(c.people[p])}**';
    final t = thingOf(findOf(c, mode));
    final said = bare ? t.bare : t.noun.def;
    return '**${first ? capital(said) : said}**';
  }

  /// Who a statement counts, in the story of [c] told in [mode]. The cats
  /// are "motan" and "pisică" by sex (owner, 2026-12-03: softer words
  /// than "mascul" and "femelă"). A look counts "pisici" too, which may
  /// mean any cat: "exact **1** pisică cu **pălărie**", "Toate pisicile cu
  /// **pălărie**" (owner, 2026-12-03: "Pisici plural is acceptable to
  /// sometimes mean any cat"; for part of that day a look named no noun).
  /// Until that day the cats were "animale" while a mouse was in the
  /// silent place.
  RoWho whoOf(CaseDef c, Mode mode, Selector s) {
    final xmas = christmas(c);
    final cat = cats(c, mode);
    if (s.gender == Gender.male) {
      if (xmas) return const RoWho('băiat', 'băieți', fem: false);
      return cat
          ? const RoWho('motan', 'motani', fem: false)
          : const RoWho('bărbat', 'bărbați', fem: false);
    }
    if (s.gender == Gender.female) {
      if (xmas) return const RoWho('fată', 'fete', fem: true);
      // "pisică femelă" where only the females count; "pisică" stays for
      // any cat (owner, 2026-12-06 (review walkthrough)).
      return cat
          ? const RoWho('pisică femelă', 'pisici femele', fem: true)
          : const RoWho('femeie', 'femei', fem: true);
    }
    final tail = s.trait == null
        ? ''
        : ' ${s.negate ? 'fără' : 'cu'} **${name(NameKind.trait, s.trait!)}**';
    // Neuter "personaj": "niciun personaj", "2 personaje".
    if (xmas) return RoWho('personaj', 'personaje', fem: false, tail: tail);
    if (cat) return RoWho('pisică', 'pisici', fem: true, tail: tail);
    return RoWho('persoană', 'persoane', fem: true, tail: tail);
  }
}

mixin RoStatements on WordingBase, RoNames, RoCommon {
  /// A verb phrase for [t]: "era în **bucătărie**". [plural] makes it
  /// "erau" and the owner "lor"; [neg] denies it. [now] says it of a
  /// square in the present, for "această căsuță" as the subject: "este pe
  /// **rândul 3**", "**nu** are niciun **scaun**" (tutorial audit B6,
  /// owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t, {
    bool neg = false,
    bool plural = false,
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final was = now ? 'este' : (plural ? 'erau' : 'era');
    final be = neg ? '**nu** $was' : was;
    final had = '${neg ? '**nu** ' : ''}${now ? 'are' : (plural ? 'aveau' : 'avea')}';
    final two = c.grids.length > 1;
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(c, inner, neg: !neg, plural: plural, now: now, mode: mode);
      case InArea(:final Set<int> areas):
        // Denied of several areas: "nu era nici în ..., nici în ...".
        if (neg && areas.length > 1) {
          return '$be ${<String>[for (final int a in areas) 'nici ${inArea(c, a)}'].join(', ')}';
        }
        return '$be ${joined(<String>[for (final int a in areas) inArea(c, a)], 'sau')}';
      case OnKind(:final int kind):
        // Of a square: "are un **scaun**", "**nu** are niciun **scaun**".
        if (now) return '$had ${anObject(c, kind, none: neg, prep: false, have: true)}';
        if (roIn(c, kind, mode)) {
          // "în" and "un" make "într-un", "o" "într-o"; "în niciun".
          final n = objectNoun(c, kind);
          final noun = '**${objectMark(c.kinds[kind], onlyOne(c, kind) ? theObject(n) : n.sg)}**';
          if (onlyOne(c, kind)) return '$be ${term('on', 'în')} $noun';
          if (neg) return '$be ${term('on', 'în')} ${n.plural ? '' : '${n.niciun} '}$noun';
          if (n.plural) return '$be ${term('on', 'în')} $noun';
          final into = n.un == 'o' ? 'într-o' : 'într-un';
          return '$be ${term('on', into)} $noun';
        }
        return '$be ${term(onTerm(c, kind), roOnPrep(c, kind, mode))} '
            '${roBehind(c, kind) ? behindObject(c, kind, none: neg) : anObject(c, kind, none: neg)}';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          return '$be ${term('beside', 'lângă')} ${anObject(c, kind, none: neg)}';
        }
        // "avea o masă pe exact 2 dintre laturile căsuței sale", which
        // counts sides, not tables ("câte o masă pe exact 2 laturi" until
        // owner, 2026-12-06 (review walkthrough)); "pe exact 1 latură" kept.
        final n = objectNoun(c, kind);
        final a = onlyOne(c, kind)
            ? anObject(c, kind, prep: false)
            : n.plural
            ? '**${objectMark(c.kinds[kind], n.sg)}**'
            : '${n.un} **${objectMark(c.kinds[kind], n.sg)}**';
        if (exactly == 1) return '$had $a pe exact **1** ${term('sides', 'latură')}';
        final whose = now ? 'sale' : (plural ? 'căsuțelor lor' : 'căsuței sale');
        return '$had $a pe exact **$exactly** dintre ${term('sides', 'laturile')} $whose';
      case FrontOf(:final bool door):
        final o = roOpenings[door ? 'door' : 'window']!;
        return '$be ${term('front', 'în fața')} ${neg ? o.$3 : o.$2}';
      case InRow(:final row):
        return '$be pe **${term('rowcol', 'rândul ${row + 1}')}**'
            '${two ? ' al ${term('twogrids', 'grilei')} ${plural ? 'lor' : 'sale'}' : ''}';
      case InCol(:final col):
        return '$be pe **${term('rowcol', 'coloana ${col + 1}')}**'
            '${two ? ' a ${term('twogrids', 'grilei')} ${plural ? 'lor' : 'sale'}' : ''}';
      case InGrid(:final grid):
        // "Era la **parter**", "Era în **vagoanele din față**" (owner,
        // 2026-12-12, the gameplay audit C-33; "Era pe grila **Parter**"
        // until then). The preposition links the glossary's two grids.
        final (prep, words) = gridAt(c, grid);
        return '$be ${term('twogrids', prep)} **$words**';
      case OnBorder():
        return '$be pe **${term('edge', 'marginea')}** ${term('grid', 'grilei')}';
      case GridCorner():
        return '$be ${neg ? 'în niciun' : 'într-un'} **${term('corner', 'colț')}** al ${term('grid', 'grilei')}';
      case AreaCorner():
        return '$be ${neg ? 'în niciun' : 'într-un'} **${term('areacorner', 'colț')}** '
            'al ${term('area', 'zonei')} ${plural ? 'lor' : 'sale'}';
      case Sees(:final int kind):
        // Of a square: "**nu** se **vede** nicio **fântână**", after "de
        // aici" or "de pe căsuța ..." ([seesTest]; "are vedere spre" until
        // owner, 2026-12-06 (review walkthrough)).
        if (now) {
          final verb = objectNoun(c, kind).plural ? 'văd' : 'vede';
          return '${neg ? '**nu** ' : ''}se **${term('see', verb)}** '
              '${anObject(c, kind, none: neg, prep: false)}';
        }
        return '${neg ? '**nu** ' : ''}${plural ? 'puteau' : 'putea'} '
            '**${term('see', 'vedea')}** ${anObject(c, kind, none: neg, prep: false)}';
      case LineHas(kind: final int k, :final bool row):
        final line = row
            ? '**${term('line', 'rândul')}** ${plural ? 'lor' : 'său'}'
            : '**${term('line', 'coloana')}** ${plural ? 'lor' : 'sa'}';
        // One can be on a rug: the rug someone is on is not counted
        // (GEN-047), and the sentence says so (owner, 2026-12-03, problem
        // 54): "Avea un covor pe coloana sa, dar nu era pe el."
        final n = objectNoun(c, k);
        final notOn = !neg && !now && c.canBeOnKind(k)
            ? ', dar **nu** ${plural ? 'erau' : 'era'} '
                  '${prepIt(roOnPrep(c, k, mode), n)}'
            : '';
        return '$had ${anObject(c, k, none: neg, prep: false, have: true)} pe $line$notOn';
    }
  }

  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    final xmas = christmas(c);
    final cat = cats(c, mode);
    // The thing in the silent place: "rubinul", "șoricelul" (the mouse is
    // a thing to the wording since 2026-12-03, tutorial audit B1: until
    // then it was called by the silent piece's name, and a statement that
    // counted it said "animale").
    final thing = thingOf(find);
    const wasThere = 'era';
    String named(int p, {bool bare = false}) => p == c.silent
        ? '**${bare ? thing.bare : thing.noun.def}**'
        : '**${personName(c.people[p])}**';
    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final el = male ? 'el' : 'ea';
    final singur = male ? 'singur' : 'singură';
    // The same test with its "not" taken off, and whether it had one.
    (CellTest, bool) bare(CellTest t) {
      var neg = false;
      var inner = t;
      while (inner is Not) {
        inner = inner.inner;
        neg = !neg;
      }
      return (inner, neg);
    }

    switch (clue) {
      case Is(:final CellTest test):
        return '${upFirst(phrase(c, test, mode: mode))}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        final o = named(other);
        switch (kind) {
          case RelKind.direction:
            final both = a != 0 && b != 0;
            final v = '**${term(both ? 'both' : 'above', a == -1 ? 'mai sus' : 'mai jos')}**';
            final h = both
                ? '**${b == -1 ? 'mai la stânga' : 'mai la dreapta'}**'
                : '**${term('left', b == -1 ? 'mai la stânga' : 'mai la dreapta')}**';
            // "Era mai sus decât Ben.", with no "pe un rând" (owner,
            // 2026-12-03, problem 59).
            if (b == 0) return 'Era $v decât $o.';
            if (a == 0) return 'Era $h decât $o.';
            return 'Era $v și $h decât $o.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${counted(a.abs(), 'rând', 'rânduri', bold: false)} ${a < 0 ? 'mai sus' : 'mai jos'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${counted(b.abs(), 'coloană', 'coloane', bold: false)} ${b < 0 ? 'mai la stânga' : 'mai la dreapta'}')}**';
            if (b == null) return 'Era cu exact $rows decât $o.';
            if (a == null) return 'Era cu exact $cols decât $o.';
            return 'Era cu exact $rows și $cols decât $o.';
          case RelKind.diagonal:
            return 'Era pe aceeași **${term('diagonal', 'diagonală')}** cu $o.';
          case RelKind.sameArea:
            return 'Era în **${term('samearea', 'aceeași zonă')}** cu $o.';
          case RelKind.notSameArea:
            return '**Nu** era în ${term('samearea', 'aceeași zonă')} cu $o.';
          case RelKind.sameGrid:
            return 'Era pe **${term('twogrids', 'aceeași grilă')}** cu $o.';
          case RelKind.samePosition:
            return 'Era în **${term('position', 'aceeași poziție')}** ca $o, '
                "pe altă ${term('twogrids', 'grilă')}.";
          case RelKind.distance:
            return 'Era la exact **${term('steps', counted(a!, 'pas', 'pași', bold: false))}** '
                // The parenthesis after the Steps card (owner, 2026-12-06 (review walkthrough)).
                'de ${named(other, bare: true)} (rânduri în sus sau în jos plus '
                'coloane la stânga sau la dreapta).';
        }
      case Alone():
        final alone = '**${term('alone', singur)}**';
        return 'Era $alone în ${term('area', 'zona')} sa; nici ${thing.noun.def} nu $wasThere acolo.';
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent)
            ? '.'
            : '; nici ${thing.noun.def} nu $wasThere acolo.';
        return 'Era **${term('alonewith', '$singur cu')}** '
            '${joined(others.map(named).toList(), 'și')} în ${term('area', 'zona')} sa$gone';
      case Others(who: final Selector sel, :final int count):
        final was = term('others', count == 1 || count == 0 ? 'mai era' : 'mai erau');
        // Only "anyone" counts the thing: it is no man and no woman.
        if (sel.gender == null && sel.trait == null) {
          return count == 0
              // The link and the bold round the whole "mai era nimeni" (ChatGPT and
              // Gemini, 2026-12-07: "nimeni" alone was bold but not tappable).
              ? 'În ${term('area', 'zona')} sa nu **${term('others', 'mai era nimeni')}**; nici ${thing.noun.def} nu $wasThere acolo.'
              : 'Dacă numărăm și ${thing.noun.def}, în ${term('area', 'zona')} sa $was exact **$count**.';
        }
        // The owner's words, a Romanian speaker (2026-12-13, overriding the
        // midday "Își împărțea zona cu ..." that ChatGPT and Gemini had
        // agreed): "Era în aceeași zonă cu încă o pisică." / "... cu încă 2
        // motani." / "Nu mai era nicio altă pisică în zona ei." / "Nu mai
        // era niciun alt motan în zona sa." The cats counted are "motan"
        // only when every one is a tom, else "pisică": never "pisică
        // femelă" here. The other modes take the same sentence with their
        // own nouns. The area is "ei" for a female speaker, "sa" otherwise.
        final who = cat && sel.gender == Gender.female
            ? RoWho('pisică', 'pisici', fem: true, tail: whoOf(c, mode, sel).tail)
            : whoOf(c, mode, sel);
        final her = s != null && !male ? 'ei' : 'sa';
        if (count == 0) {
          final none = who.fem ? 'nicio altă' : 'niciun alt';
          return '${term('others', 'Nu mai era')} **$none** ${who.one}${who.tail} '
              'în ${term('area', 'zona')} $her.';
        }
        final more = count == 1
            ? '**${who.fem ? 'o' : 'un'}** ${who.one}'
            : counted(count, who.one, who.many);
        return 'Era în aceeași ${term('area', 'zonă')} cu '
            '${term('others', 'încă')} $more${who.tail}.';
      case OnlyOne(:final CellTest test):
        final only = '**${term('only', 'Doar')}** $el ${phrase(c, test, mode: mode)}';
        final (CellTest inner, bool neg) = bare(test);
        return '$only; ${thing.noun.def} '
            '${phrase(c, inner, neg: !neg, mode: mode)}.';
      case AllOthers(:final CellTest test):
        final (CellTest inner, bool neg) = bare(test);
        // One area: "acolo" (owner, 2026-12-06 (review walkthrough)); any other test is said
        // again of the thing.
        final oneArea = inner is InArea && inner.areas.length == 1 ? inner : null;
        if (neg) {
          // "Dintre ceilalți, nimeni **nu** era în **bucătărie**. Nici
          // rubinul nu era acolo." (owner, 2026-12-06 (review walkthrough); "Nimeni în afară
          // de el, nici rubinul, nu era ..." until then). "Pisici" may mean
          // any cat (owner, 2026-12-03).
          final (others, nobody) = cat
              ? ('Dintre celelalte pisici', 'niciuna')
              : (xmas ? ('Dintre celelalte personaje', 'niciunul') : ('Dintre ceilalți', 'nimeni'));
          final nor = oneArea != null
              ? 'nu $wasThere acolo'
              : phrase(c, inner, neg: true, mode: mode).replaceFirst('**nu**', 'nu');
          return '**${term('except', others)}**, $nobody '
              '${phrase(c, inner, neg: true, mode: mode)}. '
              'Nici ${thing.noun.def} $nor.';
        }
        // "În **bucătărie** erau **toți în afară de el**. Acolo era și
        // rubinul." (owner, 2026-12-06 (review walkthrough); "Toți în afară de el, și rubinul la
        // fel, erau ..." until then).
        final all = cat
            ? 'toate pisicile în afară de $el'
            : (xmas ? 'toate personajele în afară de $el' : 'toți în afară de $el');
        if (oneArea != null) {
          return '${upFirst(inArea(c, oneArea.areas.single))} erau '
              '**${term('except', all)}**. Acolo $wasThere și ${thing.noun.def}.';
        }
        return '**${term('except', capital(all))}** '
            '${phrase(c, test, plural: true, mode: mode)}. Și ${thing.noun.def} '
            '${phrase(c, test, mode: mode)}.';
      case Count(:final CellTest test, :final int count):
        // Nought: "**Nimeni** nu era în canoe, și nici portofelul nu era
        // acolo." (owner, 2026-12-08, the en-US book review, as the English
        // "No one was in the canoe, and the wallet wasn't there either.";
        // "Dacă numărăm și portofelul, niciunul nu era ..." from 2026-12-06
        // until then). A test that is no place ends "și nici portofelul".
        // A denied test keeps the counting form.
        if (count == 0 && test is! Not) {
          final there = switch (test) {
            Sees() || LineHas() || BesideKind() => '',
            _ => ' nu $wasThere acolo',
          };
          // "Nicio pisică" for the cats (owner, 2026-12-09, R29).
          final none = cats(c, mode) ? 'Nicio pisică' : 'Nimeni';
          return '**${term('general', none)}** '
              '${phrase(c, test, neg: true, mode: mode)}, și nici '
              '${thing.noun.def}$there.';
        }
        // "niciunul nu era ..." (owner, 2026-12-06 (review walkthrough);
        // "exact **0** erau" until then).
        if (count == 0) {
          return 'Dacă numărăm și ${thing.noun.def}, **${term('general', 'niciunul')}** '
              '${phrase(c, test, neg: true, mode: mode)}.';
        }
        final they = 'Dacă numărăm și ${thing.noun.def}, ${term('general', 'exact')} **$count**';
        return '$they ${phrase(c, test, plural: count != 1, mode: mode)}.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review: "Count
        // the people and the piggy bank. The total in the Pool was greater
        // than the total in the Bar."; "Dacă numărăm și pușculița, în
        // piscină erau mai mulți decât în bar." until then).
        final all = xmas ? 'personajele' : (cat ? 'pisicile' : 'persoanele');
        return 'Numără $all și ${thing.noun.def}. '
            '${upFirst(inAreaPlain(c, more))}, totalul era '
            '**${term('general', 'mai mare')}** decât '
            '${inAreaPlain(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        final (CellTest inner, bool neg) = bare(test);
        final who = whoOf(c, mode, sel);
        final generic = sel.gender == null && sel.trait == null;
        // "Everyone" counts the thing in the silent place too (a fish, the
        // mouse, the lost star), which is no cat and no character: then
        // nobody is named. A look or a sex names the cats and the
        // characters ("Toate
        // pisicile cu **pălărie**": "pisici" may mean any cat, owner
        // 2026-12-03).
        final noun = !generic && (cat || xmas);
        // "cu **pălărie**" with the "cu" as the link.
        String tail() => ' **${term('general', sel.negate ? 'fără' : 'cu')}** '
            '**${name(NameKind.trait, sel.trait!)}**';
        if (neg) {
          // "Niciun bărbat nu era ...": nobody of the group.
          final no = who.fem ? 'Nicio' : 'Niciun';
          final String nobody;
          if (sel.gender != null) {
            nobody = '$no **${term('general', who.one)}**';
          } else if (generic) {
            nobody = noun
                ? '**${term('general', '$no ${who.one}')}**'
                : '**${term('general', 'Nimeni')}**';
          } else {
            nobody = '$no ${who.one}${tail()}';
          }
          return '$nobody ${phrase(c, inner, neg: true, mode: mode)}.';
        }
        if (sel.gender != null) {
          return 'Fiecare **${term('general', who.one)}** ${phrase(c, test, mode: mode)}.';
        }
        if (generic) {
          return '**${term('general', 'Toți')}** '
              '${phrase(c, test, plural: true, mode: mode)}.';
        }
        final all = cat
            ? 'Toate pisicile'
            : (xmas ? 'Toate personajele' : 'Toți cei');
        return '$all${tail()} '
            '${phrase(c, test, plural: true, mode: mode)}.';
      case Negated(:final Clue inner):
        return 'Este **fals**: ${sentence(c, inner, mode, about)}';
    }
  }

  /// The no-touching rule: "Nicio persoană nu era pe o căsuță vecină cu
  /// cea a altei persoane, **nici măcar pe diagonală**, iar rubinul nu era
  /// pe o căsuță vecină cu cea a cuiva." (owner, 2026-12-08, the en-US
  /// book review, "Clearer, game and books": the cast named, and the find
  /// bound in words; "Nimeni nu era pe o căsuță vecină cu cea a altcuiva,
  /// nici măcar pe diagonală." until then). The hints say it too.
  String noTouchLine(CaseDef c, Mode mode) {
    // "a vreunei pisici", "a vreunui personaj" for the find (AI
    // cross-review, 2026-12-12: "a cuiva" under "nu" and of cats).
    final (no, other, any) = christmas(c)
        ? ('Niciun personaj', 'altui personaj', 'vreunui personaj')
        : (cats(c, mode)
              ? ('Nicio pisică', 'altei pisici', 'vreunei pisici')
              : ('Nicio persoană', 'altei persoane', 'cuiva'));
    return '$no nu era pe o căsuță vecină cu cea a $other, '
        '**nici măcar pe diagonală**, iar '
        '${thingOf(findOf(c, mode)).noun.def} nu era pe o căsuță vecină cu '
        'cea a $any.';
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1 ? gridFrom(c, g) : '';
        if (grid.rows > grid.cols) {
          final n = grid.rows - grid.cols;
          out.add(
            n == 1
                ? '**1** rând$where rămâne gol.'
                : '${counted(n, 'rând', 'rânduri')}$where rămân goale.',
          );
        } else if (grid.cols > grid.rows) {
          final n = grid.cols - grid.rows;
          out.add(
            n == 1
                ? '**1** coloană$where rămâne goală.'
                : '${counted(n, 'coloană', 'coloane')}$where rămân goale.',
          );
        }
      }
    }
    // "Nimeni ... cu altcineva" in every story ([mode] is not used): the
    // rule holds for the silent piece too, a mouse or a thing, and the
    // hints, the glossary and lesson 12 say the same words.
    // "vecină cu cea a altcuiva": two squares are neighbours, not a square
    // and a person (ChatGPT review + agent, 2026-12-07; "vecină cu
    // altcineva" until then).
    if (c.noTouch) out.add(noTouchLine(c, mode));
    // Which statements, and that the others are true (owner, 2026-12-08,
    // the en-US book review, "Clearer, game and books"; "Exact **o**
    // afirmație este **falsă**." until then).
    if (c.liar) {
      final whose = christmas(c)
          ? 'personajelor'
          : (cats(c, mode) ? 'pisicilor' : 'persoanelor');
      out.add(
        'Exact **o** afirmație de pe cartonașele $whose este **falsă**; '
        'toate celelalte sunt adevărate.',
      );
    }
    // The closed water of a Cats case (GEN-070; owner, 2026-12-04,
    // "Approve all"); plain, "Cats don't go in the water.", since
    // 2026-12-05 (owner, problem 86). Agent draft (TODO 142).
    // A cat may sit on furniture that blocks a person (GEN-073, 2026-12-05).
    // Since 2026-12-05 (problem 102) it names the case's own objects.
    if (mode == Mode.cat) {
      final climb = catsClimbLine(c);
      if (climb.isNotEmpty) out.add(climb);
    }
    // Also with a bathtub on the grid, with the bath (GEN-081, 2026-12-08).
    if (mode == Mode.cat && catsWaterSaid(c)) {
      out.add(catsWaterLine(c));
    }
    // Who is kept out of which areas (GEN-071; owner, 2026-12-05), named
    // since problem 102; a rule that bars nothing here says nothing.
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return out;
  }

  /// The cats' sitting line of [c] (GEN-102; owner, 2026-12-12, input/10:
  /// "Cats can sit on every object except the planter and the bicycle.").
  /// Empty when every object allows a cat. Agent draft (TODO 142).
  @override
  String catsClimbLine(CaseDef c) {
    final kinds = catsNoSitKinds(c);
    if (kinds.isEmpty) return '';
    return 'Pisicile pot sta pe orice obiect, în afară de '
        '${joined(<String>[for (final k in kinds) objectMark(c.kinds[k], theObject(ruleNoun(c, k)))], 'și')}.';
  }

  /// "în iazul înghețat", "în țarc": area [a] after its own preposition,
  /// in lower case as in every other sentence (owner, 2026-12-06 (review walkthrough): "Lower
  /// case", after both AI reviews: "Renii nu intră în bucătărie."). With a
  /// capital, the owner's form of 2026-12-05 (problem 102), until then.
  String _inAreaNamed(CaseDef c, int a) {
    final area = areaOf(c, a);
    return '${area.prep} ${area.words}';
  }

  /// "pe scaun", "în mașină", "pe sanie": object [k] as a Christmas
  /// sentence says one is on it ([roIn]).
  String _onKind(CaseDef c, int k) =>
      '${roIn(c, k, Mode.christmas) ? 'în' : 'pe'} '
      '${theObject(ruleNoun(c, k))}';

  /// Approved by the owner on 2026-12-05 (GEN-071; problem 102, "Shorter
  /// list"): "Renii stau doar în iazul înghețat și în țarc, niciodată pe
  /// sanie.", "Renii nu intră în șelărie sau în șopron." (lower case since
  /// owner, 2026-12-06 (review walkthrough)). Until that day
  /// the line was general ("Renii nu intră în case, magazine sau săli.").
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, _inAreaNamed(c, a)),
    ];
    // The objects it keeps them off, each with its own preposition: "pe
    // scaun", "în mașină", "pe sanie" (problems 105, 106 and 119).
    final kinds = <String>[
      for (final k in line.kinds) objectIn(c, k, _onKind(c, k)),
    ];
    final never = kinds.isEmpty ? '' : ', niciodată ${joined(kinds, 'sau')}';
    String say(String who, {required bool one}) {
      if (areas.isEmpty) {
        return '$who nu ${one ? 'stă' : 'stau'} niciodată ${joined(kinds, 'sau')}.';
      }
      if (line.only) {
        return '$who ${one ? 'stă' : 'stau'} doar ${joined(areas, 'și')}$never.';
      }
      // The object with its own verb (owner, 2026-12-08, the walkthrough of
      // the open rows, row 24: "Frosty nu intră în bucătărie și nu stă
      // niciodată pe sanie."; ", niciodată pe sanie" until then, which
      // read as if Frosty did not go onto the sleigh either). The "doar"
      // frame keeps its comma.
      if (kinds.isNotEmpty) {
        return '$who nu intră ${joined(areas, 'sau')} și nu '
            '${one ? 'stă' : 'stau'} niciodată ${joined(kinds, 'sau')}.';
      }
      return '$who nu intră ${joined(areas, 'sau')}.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('Renii', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(personName(c.people[p]), one: true),
      ].join(' '),
    };
  }

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    BarredRule.animals => 'Niciun ren nu poate fi aici.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${personName(c.people[p])} nu poate fi aici.',
    ].join(' '),
  };
}
