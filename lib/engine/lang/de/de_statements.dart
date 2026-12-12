/// German: the statements and the case rules. Agent draft of 2026-12-07
/// (TODO 142).
///
/// One fixed sentence per clue type, built from the same clue object the
/// engine checks (`Clue.holds`), as English does in en/en_statements.dart.
///
/// How the German is put together:
///
/// - [DeStatements.phrase] says ONE fact about ONE square for a subject it
///   is not told, in parts ([DePhrase]): the finite verb ("war", "hatte",
///   "konnte"), the rest ("in der **Küche**", "einen **Brunnen** sehen")
///   and, for "in his row, but was not on it", a second clause. German puts
///   the verb second in a main clause ("Er **war** in der Küche"), after
///   the subject when something else comes first ("Zählt man den Rubin
///   mit, **waren** genau 2 in der Küche") and last in a relative clause ("die
///   einzige Person, die in der Küche **war**"); the parts let each
///   sentence put it where it goes.
/// - Prepositions of place take the dative ("neben einem **Tisch**", "im
///   **Garten**"), "hatte" and "sehen" the accusative ("hatte einen
///   **Tisch**", "konnte einen **Brunnen** sehen").
/// - A denial says "kein" where English says "not a" ("war auf **keinem**
///   Stuhl"), and "nicht" before the one object of its kind ("war **nicht**
///   auf dem Stuhl") or a place ("war **nicht** in der Küche").
/// - "Everyone ... was not" is "**Niemand** war ..." and "Every man ... was
///   not" is "**Kein** **Mann** war ...": "Alle ... nicht" reads as "not
///   all", which is another meaning.
/// - Cats are "Katzen", "Kater" and "Katzendamen" (the soft tom / she-cat
///   words, owner, 2026-12-03), the Christmas cast "Figuren" (owner,
///   2026-12-08; "Freunde" until then), "Jungen" and "Mädchen", never
///   "Personen", "Männer" and "Frauen" (owner, 2026-12-01, every
///   language). The mouse is a thing like the ruby: "Zählt
///   man die Maus mit, ..." (owner, 2026-12-03; "Die Maus mitgezählt, ..."
///   until the open rows of 2026-12-07: the clause tells a child what to
///   do, ChatGPT final + Gemini + agent).
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import 'de_names.dart';

/// A verb phrase in parts: the finite verb, what follows it, and an
/// optional second clause ("war aber **nicht** darauf").
class DePhrase {
  const DePhrase(this.verb, this.rest, {this.butVerb = '', this.butRest = ''});
  final String verb;
  final String rest;
  final String butVerb;
  final String butRest;

  /// Main-clause order, after its subject: "war in der **Küche**", "hatte
  /// einen **Teppich** in seiner **Spalte**, war aber **nicht** darauf".
  String get main {
    final head = rest.isEmpty ? verb : '$verb $rest';
    return butVerb.isEmpty ? head : '$head, $butVerb aber $butRest';
  }

  /// The verb before its subject: "waren genau **2** in der Küche" for
  /// [subject] "genau **2**".
  String inverted(String subject) {
    final head = rest.isEmpty ? '$verb $subject' : '$verb $subject $rest';
    return butVerb.isEmpty ? head : '$head, $butVerb aber $butRest';
  }

  /// Relative-clause order, the verb last: "in der **Küche** war", "einen
  /// **Teppich** in ihrer **Spalte** hatte, aber **nicht** darauf war".
  String get sub {
    final head = rest.isEmpty ? verb : '$rest $verb';
    return butVerb.isEmpty ? head : '$head, aber $butRest $butVerb';
  }
}

/// The words for those a statement counts: nominative singular, dative
/// singular, nominative plural, dative plural, and gender.
class DeFolk {
  const DeFolk(this.one, this.oneDat, this.many, this.manyDat, this.g);
  final String one;
  final String oneDat;
  final String many;
  final String manyDat;
  final String g;
}

const DeFolk dePerson = DeFolk('Person', 'Person', 'Personen', 'Personen', 'f');
const DeFolk deCat = DeFolk('Katze', 'Katze', 'Katzen', 'Katzen', 'f');

/// The Christmas cast, one feminine noun for boys and girls alike (owner,
/// 2026-12-08: characters; "Freund"/"Freundin" until then).
const DeFolk deCharacter = DeFolk('Figur', 'Figur', 'Figuren', 'Figuren', 'f');
const DeFolk deMan = DeFolk('Mann', 'Mann', 'Männer', 'Männern', 'm');
const DeFolk deWoman = DeFolk('Frau', 'Frau', 'Frauen', 'Frauen', 'f');
const DeFolk deTom = DeFolk('Kater', 'Kater', 'Kater', 'Katern', 'm');
const DeFolk deSheCat = DeFolk(
  'Katzendame',
  'Katzendame',
  'Katzendamen',
  'Katzendamen',
  'f',
);
const DeFolk deBoy = DeFolk('Junge', 'Jungen', 'Jungen', 'Jungen', 'm');
const DeFolk deGirl = DeFolk('Mädchen', 'Mädchen', 'Mädchen', 'Mädchen', 'n');

/// "sein" or "ihr" declined: [g] is whose (the owner), [ending] the
/// ending of the word after it ("er" for "seiner Zeile").
String dePoss(String g, String ending) =>
    '${g == 'f' || g == 'p' ? 'ihr' : 'sein'}$ending';

mixin DeStatements on WordingBase, DeCommon {
  // ---- objects --------------------------------------------------------

  /// "einem **Stuhl**", "den **Teppich**" (the only one of its kind,
  /// GEN-074), "**keinem** **Stuhl**" ([neg] and not the only one), in
  /// case [k]; the name linked to its card.
  String aObject(CaseDef c, int kind, DeCase k, {bool neg = false}) {
    final n = objectNoun(c, kind);
    final d = onlyOne(c, kind)
        ? DeDet.def
        : neg
        ? DeDet.neg
        : DeDet.indef;
    final art = deArticle(d, k, n.g);
    final marked = '**${objectMark(c.kinds[kind], n.words(k, d))}**';
    if (art.isEmpty) return marked;
    return d == DeDet.neg ? '**$art** $marked' : '$art $marked';
  }

  /// [prep] and object [kind] in the dative: "auf einem **Stuhl**", "im
  /// **Auto**", "auf **keinem** **Stuhl**".
  String atObject(CaseDef c, int kind, String prep, {bool neg = false}) {
    final n = objectNoun(c, kind);
    if (onlyOne(c, kind)) {
      // A linked preposition is contracted inside its link: "[[on|im]]
      // **Bus**", not "in dem" (ChatGPT review and agent, 2026-12-07,
      // second round).
      final m = RegExp(r'^\[\[([^|\]]+)\|([^\]]+)\]\]$').firstMatch(prep);
      final art = m == null
          ? dePrepArticle(prep, DeDet.def, DeCase.dat, n.g)
          : term(
              m.group(1)!,
              dePrepArticle(m.group(2)!, DeDet.def, DeCase.dat, n.g),
            );
      return '$art '
          '**${objectMark(c.kinds[kind], n.words(DeCase.dat, DeDet.def))}**';
    }
    return '$prep ${aObject(c, kind, DeCase.dat, neg: neg)}';
  }

  /// True when someone is IN object [kind] and not on it: a tree, a box
  /// for a cat ([deInKinds]); a vehicle for a person (GEN-078), but the
  /// toboggan, which one sits ON in German ("auf dem Holzrodel"; ChatGPT
  /// review and agent, 2026-12-07).
  bool isIn(CaseDef c, int kind, Mode mode) =>
      deInKinds.contains(c.kinds[kind].name) ||
      (insideVehicle(c, kind, mode) && c.kinds[kind].name != 'toboggan');

  /// "auf", "in", or "hinter" a counter where staff stand (GEN-099; agent
  /// draft, TODO 142: "hinter dem Verkaufstresen"), with the dative.
  String objectPrep(CaseDef c, int kind, Mode mode) => c.kinds[kind].behind
      ? 'hinter'
      : isIn(c, kind, mode)
      ? 'in'
      : 'auf';

  /// "in der **Küche**", "im **Garten**", "auf der **Terrasse**", with the
  /// preposition linked to the glossary and the name to its area (owner,
  /// 2026-12-07, problem 111).
  String inArea(CaseDef c, int a) {
    final area = areaNoun(c, a);
    final (prep, between) = area.inParts;
    return '${term('in', prep)}$between**${areaMark(a, area.dat)}**';
  }

  /// The same without the preposition's link, for the lines that are not
  /// statements; the name still links its area.
  String inAreaPlain(CaseDef c, int a) {
    final area = areaNoun(c, a);
    return '${area.prepArticle} **${areaMark(a, area.dat)}**';
  }

  /// "**Hut**", "**Brille**": what somebody wears, after "mit" with no
  /// article, as German says it ("mit Brille"; ChatGPT review and agent,
  /// 2026-12-07; "mit einer Brille" until then).
  String worn(String trait) =>
      '**${(deTraits[trait] ?? DeNoun(trait, 'm')).word}**';

  /// "**Hut**", after "ohne".
  String notWorn(String trait) =>
      '**${(deTraits[trait] ?? DeNoun(trait, 'm')).word}**';

  // ---- one fact about one square ---------------------------------------

  /// A verb phrase for [t] in parts ([DePhrase]). [owner] is the gender of
  /// whoever "sein"/"ihr" stands for ("m", "f", "n", "p"); [plural] makes
  /// the verb plural; [neg] denies it. [now] says it of a square, in the
  /// present: "liegt **nicht** in Zeile 3" (the wrong-square line, tutorial
  /// audit B6, owner 2026-12-03); what stands on a square, what one sees
  /// from it and what its row holds are said by `DeHints.squareClause`.
  DePhrase phrase(
    CaseDef c,
    CellTest t, {
    bool neg = false,
    bool plural = false,
    String owner = 'm',
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final be = now ? 'liegt' : (plural ? 'waren' : 'war');
    final have = now ? 'hat' : (plural ? 'hatten' : 'hatte');
    final could = plural ? 'konnten' : 'konnte';
    final not = neg ? '**nicht** ' : '';
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' ${dePoss(owner, 'es')} ${term('twogrids', 'Rasters')}'
        : '';
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(
          c,
          inner,
          neg: !neg,
          plural: plural,
          owner: owner,
          now: now,
          mode: mode,
        );
      case InArea(:final Set<int> areas):
        final places = <String>[for (final int a in areas) inArea(c, a)];
        // "Not in A or B" is "weder in A noch in B": "nicht in A oder B"
        // could be read as "not in one of the two".
        if (neg && places.length > 1) {
          return DePhrase(be, '**weder** ${places.join(' **noch** ')}');
        }
        return DePhrase(be, '$not${joined(places, 'oder')}');
      case OnKind(:final int kind):
        final prep = term(onTerm(c, kind), objectPrep(c, kind, mode));
        if (neg && onlyOne(c, kind)) {
          return DePhrase(be, '**nicht** ${atObject(c, kind, prep)}');
        }
        return DePhrase(be, atObject(c, kind, prep, neg: neg));
      case BesideKind(:final int kind, :final int? exactly):
        final beside = now ? 'liegt' : be;
        if (exactly == null) {
          final prep = term('beside', 'neben');
          if (neg && onlyOne(c, kind)) {
            return DePhrase(beside, '**nicht** ${atObject(c, kind, prep)}');
          }
          return DePhrase(beside, atObject(c, kind, prep, neg: neg));
        }
        // "hatte auf genau **2** Seiten einen **Tisch**"; denied, the count
        // is denied: "hatte **nicht** auf genau 2 Seiten einen Tisch".
        final sides = term('sides', exactly == 1 ? 'Seite' : 'Seiten');
        // Of a square, it "grenzt an" the object: "das Feld ... grenzt auf
        // genau **1** Seite an den **Tisch**" ("hat ... den Tisch" was
        // stiff; ChatGPT review and agent, 2026-12-07, second round).
        if (now) {
          return DePhrase(
            'grenzt',
            '${not}auf genau **$exactly** $sides an '
                '${aObject(c, kind, DeCase.acc)}',
          );
        }
        return DePhrase(
          have,
          '${not}auf genau **$exactly** $sides ${aObject(c, kind, DeCase.acc)}',
        );
      case FrontOf(:final bool door):
        final n = deOpenings[door ? 'door' : 'window']!;
        final d = neg ? DeDet.neg : DeDet.indef;
        final art = deArticle(d, DeCase.dat, n.g);
        return DePhrase(
          be,
          '${term('front', 'vor')} ${neg ? '**$art**' : art} **${n.word}**',
        );
      case InRow(:final row):
        return DePhrase(
          be,
          '${not}in **${term('rowcol', 'Zeile ${row + 1}')}**$ofGrid',
        );
      case InCol(:final col):
        return DePhrase(
          be,
          '${not}in **${term('rowcol', 'Spalte ${col + 1}')}**$ofGrid',
        );
      case InGrid(:final grid):
        return DePhrase(
          be,
          '${not}auf dem ${term('twogrids', 'Raster')} **${gridName(c, grid)}**',
        );
      case OnBorder():
        return DePhrase(
          be,
          '${not}am **${term('edge', 'Rand')}** des '
          '${term('grid', 'Rasters')}',
        );
      case GridCorner():
        return DePhrase(
          be,
          '${neg ? 'in **keiner**' : 'in einer'} **${term('corner', 'Ecke')}** '
          'des ${term('grid', 'Rasters')}',
        );
      case AreaCorner():
        return DePhrase(
          be,
          '${neg ? 'in **keiner**' : 'in einer'} '
          '**${term('areacorner', 'Ecke')}** ${dePoss(owner, 'es')} '
          '${term('area', 'Bereichs')}',
        );
      case Sees(:final int kind):
        final see = '**${term('see', 'sehen')}**';
        if (neg && onlyOne(c, kind)) {
          return DePhrase(
            could,
            '${aObject(c, kind, DeCase.acc)} **nicht** $see',
          );
        }
        return DePhrase(
          could,
          '${aObject(c, kind, DeCase.acc, neg: neg)} $see',
        );
      case LineHas(kind: final int k, :final bool row):
        // "hatte einen Tisch in seiner Zeile". One can be on a rug: the rug
        // someone is on is not counted (GEN-047), and the sentence says so
        // (owner, 2026-12-03, problem 54): "Er hatte einen Teppich in
        // seiner Spalte, war aber **nicht** darauf."
        final line =
            '${dePoss(owner, 'er')} **${term('line', row ? 'Zeile' : 'Spalte')}**';
        if (neg) {
          if (onlyOne(c, k)) {
            return DePhrase(
              have,
              '${aObject(c, k, DeCase.acc)} **nicht** in $line',
            );
          }
          return DePhrase(
            have,
            '${aObject(c, k, DeCase.acc, neg: true)} in $line',
          );
        }
        final onIt = c.canBeOnKind(k) && !now;
        return DePhrase(
          have,
          '${aObject(c, k, DeCase.acc)} in $line',
          butVerb: onIt ? (plural ? 'waren' : 'war') : '',
          butRest: onIt
              ? '**nicht** ${switch (objectPrep(c, k, mode)) {
                  'hinter' => 'dahinter',
                  'in' => 'darin',
                  _ => 'darauf',
                }}'
              : '',
        );
    }
  }

  /// [t] without its "not"s, and whether an odd number of them was taken
  /// off.
  (CellTest, bool) unwrap(CellTest t) {
    var inner = t;
    var denied = false;
    while (inner is Not) {
      inner = inner.inner;
      denied = !denied;
    }
    return (inner, denied);
  }

  // ---- who a statement counts -------------------------------------------
  //
  // Owner, 2026-12-01: people are "Personen", "Männer" and "Frauen"; the
  // cats "Katzen", "Kater" and "Katzendamen" (owner, 2026-12-03: soft
  // words, tom / she-cat); the Christmas cast "Figuren" (owner, 2026-12-08;
  // "Freunde" until then), "Jungen" and "Mädchen". The mouse in the silent
  // place is counted by its own clause,
  // "Zählt man die Maus mit, ..." (owner, 2026-12-03; the wording of the
  // open rows of 2026-12-07).

  /// Who those counted are, in the story.
  DeFolk folk(CaseDef c, Mode mode) => c.lost != null
      ? deCharacter
      : cats(c, mode)
      ? deCat
      : dePerson;

  /// "Mann", "Kater", "Junge" ([fem]: "Frau", "Katzendame", "Mädchen").
  DeFolk gendered(CaseDef c, Mode mode, {required bool fem}) {
    if (c.lost != null) return fem ? deGirl : deBoy;
    if (cats(c, mode)) return fem ? deSheCat : deTom;
    return fem ? deWoman : deMan;
  }

  /// The folk of selector [s]: by he or she, or everyone.
  DeFolk folkOf(Selector s, CaseDef c, Mode mode) => s.gender != null
      ? gendered(c, mode, fem: s.gender == Gender.female)
      : folk(c, mode);

  /// " mit einem **Hut**", " ohne **Hut**", or nothing: the look of [s].
  String look(Selector s, {bool linked = false}) {
    if (s.trait == null) return '';
    final word = s.negate ? 'ohne' : 'mit';
    final w = linked ? '**${term('general', word)}**' : word;
    return ' $w ${s.negate ? notWorn(s.trait!) : worn(s.trait!)}';
  }

  /// The start of a statement about a group, whether its verb is plural,
  /// and the gender "sein"/"ihr" stands for: "**Alle**", "Jeder
  /// **Mann**", "**Alle** **mit** einem **Hut**".
  (String, bool, String) everyone(Selector s, CaseDef c, Mode mode) {
    if (s.gender != null) {
      final f = folkOf(s, c, mode);
      final each = switch (f.g) {
        'm' => 'Jeder',
        'f' => 'Jede',
        _ => 'Jedes',
      };
      return ('$each **${term('general', f.one)}**', false, f.g);
    }
    if (s.trait == null) return ('**${term('general', 'Alle')}**', true, 'p');
    return ('Alle${look(s, linked: true)}', true, 'p');
  }

  /// The start of a statement that is true of nobody in a group: "**Niemand**",
  /// "**Kein** **Mann**", "**Niemand** **mit** einem **Hut**"; and the
  /// gender "sein"/"ihr" stands for.
  (String, String) nobody(Selector s, CaseDef c, Mode mode) {
    if (s.gender != null) {
      final f = folkOf(s, c, mode);
      final none = f.g == 'f' ? 'Keine' : 'Kein';
      return ('**$none** **${term('general', f.one)}**', f.g);
    }
    if (s.trait == null) return ('**${term('general', 'Niemand')}**', 'm');
    return ('**Niemand**${look(s, linked: true)}', 'm');
  }

  // ---- the statements ---------------------------------------------------

  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // The noun of what is in the silent place: a thing to every sentence,
    // the mouse too since 2026-12-03 (tutorial audit B1).
    final thing = findEntry(find).noun;
    // "der Rubin", "den Rubin", "die Maus".
    String theThing(DeCase k) =>
        '${deArticle(DeDet.def, k, thing.g)} ${thing.word}';
    final wasThing = thing.plural ? 'waren' : 'war';
    String named(int p, DeCase k) {
      if (p == c.silent) {
        return '${deArticle(DeDet.def, k, thing.g)} **${thing.word}**';
      }
      final n = personName(c.people[p]);
      return '${deNameArticle(n, k)}**$n**';
    }

    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final he = male ? 'Er' : 'Sie';
    final him = male ? 'ihm' : 'ihr';
    final g = male ? 'm' : 'f';
    final alone = '**${term('alone', 'allein')}**';
    // "in seinem Bereich": the word opens the card of an area.
    final inHisArea = 'in ${dePoss(g, 'em')} ${term('area', 'Bereich')}';
    final gone = '; ${theThing(DeCase.nom)} $wasThing nicht dort.';
    String rows(int n) => '$n ${n == 1 ? 'Zeile' : 'Zeilen'}';
    String cols(int n) => '$n ${n == 1 ? 'Spalte' : 'Spalten'}';
    switch (clue) {
      case Is(:final CellTest test):
        return '$he ${phrase(c, test, owner: g, mode: mode).main}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        final o = named(other, DeCase.nom);
        switch (kind) {
          case RelKind.direction:
            // "weiter oben": any higher row; "weiter oben und weiter
            // rechts" is a term of its own ("both").
            final v = a == -1 ? 'weiter oben' : 'weiter unten';
            final h = b == -1 ? 'weiter links' : 'weiter rechts';
            if (b == 0) {
              return '$he war in einer Zeile **${term('above', v)}** als $o.';
            }
            if (a == 0) {
              return '$he war in einer Spalte **${term('left', h)}** als $o.';
            }
            return '$he war **${term('both', v)}** und **$h** als $o.';
          case RelKind.offset:
            final r = a == null
                ? ''
                : '${rows(a.abs())} ${a < 0 ? 'weiter oben' : 'weiter unten'}';
            final k = b == null
                ? ''
                : '${cols(b.abs())} ${b < 0 ? 'weiter links' : 'weiter rechts'}';
            if (b == null) {
              return '$he war genau **${term('exactly', r)}** als $o.';
            }
            if (a == null) {
              return '$he war genau **${term('exactly', k)}** als $o.';
            }
            return '$he war genau **${term('exactly', r)}** und **$k** als $o.';
          case RelKind.diagonal:
            return '$he war auf derselben '
                '**${term('diagonal', 'Diagonale')}** wie $o.';
          case RelKind.sameArea:
            return '$he war im **${term('samearea', 'selben Bereich')}** '
                'wie $o.';
          case RelKind.notSameArea:
            return '$he war **nicht** im '
                '${term('samearea', 'selben Bereich')} wie $o.';
          case RelKind.sameGrid:
            return '$he war auf **${term('twogrids', 'demselben Raster')}** '
                'wie $o.';
          case RelKind.samePosition:
            return '$he war an der '
                '**${term('position', 'gleichen Stelle')}** wie $o, aber auf '
                'einem anderen ${term('twogrids', 'Raster')}.';
          case RelKind.distance:
            final n = a!;
            return '$he war genau '
                '**${term('steps', '$n ${n == 1 ? 'Schritt' : 'Schritte'}')}** '
                '${pieceVon(c, other, mode)} entfernt (Zeilen plus Spalten).';
        }
      case Alone():
        return '$he war $alone $inHisArea$gone';
      case AloneWith(:final List<int> others):
        final end = others.contains(c.silent) ? '.' : gone;
        return '$he war **${term('alonewith', 'allein mit')}** '
            '${joined(<String>[for (final p in others) named(p, DeCase.dat)], 'und')} '
            '$inHisArea$end';
      case Others(who: final Selector sel, :final int count):
        // Only "others" of everyone counts the thing: it is no man and no
        // woman (GEN-059).
        // "Außer ihm ...": the speaker is left out in so many words
        // (ChatGPT review and agent, 2026-12-07; "Er war mit genau 1
        // anderen ..." until then).
        if (sel.gender == null && sel.trait == null) {
          if (count == 0) {
            return 'Außer $him war **${term('others', 'niemand')}** '
                '$inHisArea$gone';
          }
          return 'Zählt man ${theThing(DeCase.acc)} mit, '
              '${count == 1 ? 'war' : 'waren'} außer $him genau **$count** '
              '${term('others', count == 1 ? 'anderer' : 'andere')} '
              '$inHisArea.';
        }
        final f = folkOf(sel, c, mode);
        // A woman is no "other man": when the speaker is not of the kind
        // counted, German leaves "andere" out ("Außer ihr war genau 1 Mann
        // in ihrem Bereich"), as French does; the count is the same.
        final apart = sel.gender != null && (sel.gender == Gender.male) != male;
        // The link holds the whole "Außer ihr" (ChatGPT review and agent,
        // 2026-12-07, second round).
        final except = apart ? term('others', 'Außer $him') : 'Außer $him';
        String other(bool many) {
          if (apart) return '';
          final word = many
              ? 'andere'
              : switch (f.g) {
                  'm' => 'anderer',
                  'n' => 'anderes',
                  _ => 'andere',
                };
          return '${term('others', word)} ';
        }

        final trait = look(sel);
        if (count == 0) {
          final none = f.g == 'f' ? 'keine' : 'kein';
          return '$except war **$none** ${other(false)}${f.one}$trait '
              '$inHisArea.';
        }
        final one = count == 1;
        return '$except ${one ? 'war' : 'waren'} genau **$count** '
            '${other(!one)}${one ? f.one : f.many}$trait $inHisArea.';
      case OnlyOne(:final CellTest test):
        // "die einzige Person, die ...": the relative clause and its "ihr"
        // agree with the word, not with the speaker.
        final f = folk(c, mode);
        final art = deArticle(DeDet.def, DeCase.nom, f.g);
        final only =
            '$he war $art **${term('only', 'einzige')}** ${f.one}, $art '
            '${phrase(c, test, owner: f.g, mode: mode).sub}';
        final (CellTest inner, bool denied) = unwrap(test);
        final not = phrase(
          c,
          inner,
          neg: !denied,
          plural: thing.plural,
          owner: thing.g,
          mode: mode,
        );
        return '$only; ${theThing(DeCase.nom)} ${not.main}.';
      case AllOthers(:final CellTest test):
        final (CellTest inner, bool denied) = unwrap(test);
        if (denied) {
          return '**${term('except', 'Niemand außer')}** $him '
              '${phrase(c, inner, mode: mode).main}, auch '
              '${theThing(DeCase.nom)} nicht.';
        }
        return '**${term('except', 'Alle außer')}** $him, auch '
            '${theThing(DeCase.nom)}, '
            '${phrase(c, inner, plural: true, owner: 'p', mode: mode).main}.';
      case Count(:final CellTest test, :final int count)
          when count == 0 && test is! Not:
        // "Niemand war im Kanu, und auch der Rubin war nicht dort." (owner,
        // 2026-12-08, the en-US book review; "Zählt man den Rubin mit, war
        // genau 0 im Kanu." until then). A test that is no place ends as
        // the denied "außer" does: "auch der Rubin nicht".
        // "Keine Katze" for the cats (owner, 2026-12-09, R29).
        final none =
            '**${term('general', mode == Mode.cat && c.lost == null ? 'Keine Katze' : 'Niemand')}** '
            '${phrase(c, test, mode: mode).main}';
        final place = test is! Sees && test is! LineHas && test is! BesideKind;
        return place
            ? '$none, und auch ${theThing(DeCase.nom)} $wasThing nicht dort.'
            : '$none, auch ${theThing(DeCase.nom)} nicht.';
      case Count(:final CellTest test, :final int count):
        final one = count == 1;
        final p = phrase(
          c,
          test,
          plural: !one,
          owner: one ? 'm' : 'p',
          mode: mode,
        );
        return 'Zählt man ${theThing(DeCase.acc)} mit, '
            '${p.inverted('${term('general', 'genau')} **$count**')}.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review; "Zählt
        // man den Rubin mit, waren mehr im Garten als in der Lobby." until
        // then): what is counted, then the comparison.
        return 'Zähle die ${folk(c, mode).many} und '
            '${theThing(DeCase.acc)}. Die Gesamtzahl ${inAreaPlain(c, more)} '
            'war **${term('general', 'größer')}** als '
            '${inAreaPlain(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        final (CellTest inner, bool denied) = unwrap(test);
        if (denied) {
          final (String none, String owner) = nobody(sel, c, mode);
          return '$none ${phrase(c, inner, owner: owner, mode: mode).main}.';
        }
        final (String all, bool plural, String owner) = everyone(sel, c, mode);
        return '$all '
            '${phrase(c, inner, plural: plural, owner: owner, mode: mode).main}.';
      case Negated(:final Clue inner):
        return 'Das ist **falsch**: ${sentence(c, inner, mode, about)}';
    }
  }

  // ---- case rules ---------------------------------------------------------

  /// The no-touching rule of [c]: "Keine zwei Personen waren auf
  /// benachbarten Feldern, **auch nicht diagonal**, und auch der Rubin
  /// hatte niemanden auf einem benachbarten Feld." (owner, 2026-12-08, the
  /// en-US book review, "Clearer, game and books": the rule binds the find
  /// too, and now says so; "Nie standen zwei auf benachbarten Feldern, auch
  /// nicht diagonal." until then). "benachbart", never "neben", the word
  /// of "beside".
  String noTouchLine(CaseDef c, Mode mode) {
    final thing = findEntry(findOf(c, mode)).noun;
    final the = deArticle(DeDet.def, DeCase.nom, thing.g);
    return 'Keine zwei ${folk(c, mode).many} waren auf benachbarten Feldern, '
        '**auch nicht diagonal**, und auch $the ${thing.word} '
        '${thing.plural ? 'hatten' : 'hatte'} niemanden auf einem '
        'benachbarten Feld.';
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1 ? ' im Raster ${gridName(c, g)}' : '';
        // "1 Spalte bleibt leer", "2 Spalten bleiben leer".
        String empty(int n, String one, String many) => n == 1
            ? '**1** $one$where bleibt leer.'
            : '**$n** $many$where bleiben leer.';
        if (grid.rows > grid.cols) {
          out.add(empty(grid.rows - grid.cols, 'Zeile', 'Zeilen'));
        } else if (grid.cols > grid.rows) {
          out.add(empty(grid.cols - grid.rows, 'Spalte', 'Spalten'));
        }
      }
    }
    if (c.noTouch) out.add(noTouchLine(c, mode));
    // Owner, 2026-12-08 (the en-US book review, "Clearer, game and
    // books"): which statements, and that the others are true. "Genau
    // **eine** Aussage ist **falsch**." until then.
    if (c.liar) {
      out.add(
        'Genau **eine** Aussage auf den Karten der ${folk(c, mode).many} '
        'ist **falsch**; alle anderen sind wahr.',
      );
    }
    // A cat may sit on furniture that blocks a person (GEN-073), the case's
    // own objects named (problem 102).
    if (mode == Mode.cat) {
      final climb = catsClimbLine(c);
      if (climb.isNotEmpty) out.add(climb);
    }
    // The closed water of a Cats case (GEN-070), plain (problem 86).
    // Also with a bathtub on the grid, with the bath (GEN-081, 2026-12-08).
    if (mode == Mode.cat && catsWaterSaid(c)) {
      out.add(catsWaterLine(c));
    }
    // Who is kept out of which areas (GEN-071), named (problem 102).
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return out;
  }

  /// "auf dem **Tisch**", "im **Karton**": object [k] where one sits, in
  /// the dative with its article, linked to its card and not bold (a rule
  /// line, as the owner's approved English has it). In the plural when
  /// the case has two or more ([ruleNoun], problem 127): "auf den
  /// **Tischen**".
  String _onThe(CaseDef c, int k, String prep) {
    final n = ruleNoun(c, k);
    return '${dePrepArticle(prep, DeDet.def, DeCase.dat, n.g)} '
        '${objectMark(c.kinds[k], n.words(DeCase.dat, DeDet.def))}';
  }

  /// "auf dem Tisch und im Karton": the preposition said with each, as
  /// German does.
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    String at(int k) => _onThe(c, k, isIn(c, k, Mode.cat) ? 'in' : 'auf');
    return switch (form) {
      ClimbForm.every => 'Katzen können auf jedem Gegenstand sitzen.',
      // "überall" (owner, 2026-12-09, R17: the pigs are no object).
      ClimbForm.except =>
        'Katzen können überall sitzen, außer ${at(kinds.single)}.',
      ClimbForm.list =>
        'Katzen können auch '
            '${joined(<String>[for (final k in kinds) at(k)], 'und')} sitzen.',
    };
  }

  /// The vehicles one rides on top of, "auf" in the barred line where the
  /// statements say "in" (as the owner's English: "never on the sleigh").
  static const Set<String> onVehicles = <String>{'sleigh', 'toboggan'};

  /// "Rentiere sind nur auf dem Eisteich und auf der Koppel, nie auf dem
  /// Rentierschlitten.", "Rentiere sind nie in der Sattelkammer oder im
  /// Speicher.", "Frosty ist nie in der Küche." Where someone IS, in the
  /// dative, as every statement says it (the English "don't go in").
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    final areas = <String>[
      for (final a in line.areas)
        '${areaNoun(c, a).prepArticle} ${areaMark(a, areaNoun(c, a).dat)}',
    ];
    final kinds = <String>[
      for (final k in line.kinds)
        _onThe(
          c,
          k,
          !onVehicles.contains(c.kinds[k].name) && isIn(c, k, Mode.christmas)
              ? 'in'
              : 'auf',
        ),
    ];
    final never = kinds.isEmpty ? '' : ', nie ${joined(kinds, 'oder')}';
    String say(String who, {required bool one}) {
      final be = one ? 'ist' : 'sind';
      final stay = one ? 'bleibt' : 'bleiben';
      if (areas.isEmpty) return '$who $be nie ${joined(kinds, 'oder')}.';
      if (line.only) return '$who $stay nur ${joined(areas, 'und')}$never.';
      // "nie in der Bäckerei, im Postamt oder im Gasthaus und nie im
      // Holzwagen oder auf der Eckbank" (owner, 2026-12-12, the gameplay
      // audit C-43: the areas and the objects each one list; "... oder im
      // Gasthaus oder im Holzwagen oder auf der Eckbank" until then).
      return '$who $be nie ${joined(areas, 'oder')}'
          '${kinds.isEmpty ? '' : ' und nie ${joined(kinds, 'oder')}'}.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('Rentiere', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(_sentenceName(c, p), one: true),
      ].join(' '),
    };
  }

  /// Person [p] at the start of a sentence: "Frosty", "Der
  /// Weihnachtsmann".
  String _sentenceName(CaseDef c, int p) {
    final n = personName(c.people[p]);
    return '${deNameArticle(n, DeCase.nom, first: true)}$n';
  }

  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    // "darf": a rule, not a doubt ("kann nicht hier sein" reads as "that
    // cannot be"; ChatGPT review and agent, 2026-12-07, second round).
    BarredRule.animals => 'Hier darf kein Rentier sein.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${_sentenceName(c, p)} darf hier nicht sein.',
    ].join(' '),
  };
}
