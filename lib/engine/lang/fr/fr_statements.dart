/// French: the statements and the case rules.
///
/// One fixed sentence per clue type, built from the same clue object the
/// engine checks (`Clue.holds`), as English does in en/en_statements.dart.
///
/// How the French is put together:
///
/// - [FrStatements.phrase] says ONE fact about ONE square, for a subject
///   it is not told ("était dans la **Cuisine**"). It can say it for one or
///   for several ("étaient"), as an infinitive ("être", after "le seul à"),
///   denied with "ne ... pas", or denied "bare" ("n'était"), which is what
///   follows "Aucun homme" and "Personne".
/// - No past participle and no adjective follows the subject in a phrase
///   ("était dans", "était sur", "avait", "voyait"), so only "seul/seule"
///   and "le seul/la seule" agree with the speaker.
/// - "Everyone ... was not" is said "Aucun ... n'était", and "Everyone
///   except her was not" is "Personne sauf elle n'était": in French "tous
///   ... ne ... pas" reads as "not all", which is another meaning.
/// - Cats are "chats", "matous" and "chattes" (owner, 2026-12-03; until
///   then "mâles" and "femelles"), and the Christmas cast
///   "personnages", "garçons" and "filles", never "personnes", "hommes"
///   and "femmes" (owner, 2026-12-01, for every language; owner,
///   2026-12-08: characters, "amis" until then). The mouse is said
///   as a thing, like the ruby: "En comptant la souris, ..." (owner,
///   2026-12-03; until then those counted were "animaux").
/// - [FrStatements.phrase] with `now` says a fact of "cette case", in the
///   present ("est dans la **Cuisine**", "n'a **pas** de chaise"): the
///   wrong-square line (tutorial audit B6, 2026-12-03).
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import 'fr_names.dart';

/// The vehicles the Christmas rule keeps one "sur", as the sledge: "jamais
/// sur la luge ni sur la luge en bois" (owner, 2026-12-12, the gameplay
/// audit C-41: "ni dans la luge en bois" until then).
const Set<String> frOnVehicles = <String>{'toboggan'};

/// The objects one is "dans" and not "sur": "dans un **arbre**" (owner,
/// 2026-12-04, GEN-070; English `enInKinds`). Only a cat can be on them,
/// so only a Cats sentence says it. Agent draft (TODO 142).
const Set<String> frInKinds = <String>{
  'tree', 'apple tree', 'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  // The bathtub, for everyone (owner, 2026-12-07, problem 118,
  // "Everyone, every mode"; `inObjectKinds`).
  'bathtub',
  // « dans la tente » (owner, 2026-12-09, R08).
  'tent',
};

/// How a phrase is denied.
enum FrNeg {
  /// Not denied: "était".
  none,

  /// "n'était **pas**".
  pas,

  /// "n'était": after "Aucun homme", "Personne".
  bare,
}

mixin FrStatements on WordingBase, FrCommon {
  // ---- verbs ----------------------------------------------------------

  /// "était", "n'étaient **pas**", "ne **pas** être": [verb] is "être" or
  /// "avoir". [now]: "est", "a", said of a square.
  String _verb(
    String verb,
    FrNeg neg,
    bool plural,
    bool infinitive, {
    bool now = false,
  }) {
    final isBe = verb == 'être';
    if (infinitive) {
      return neg == FrNeg.none ? verb : 'ne **pas** $verb';
    }
    final v = now
        ? (isBe ? 'est' : 'a')
        : isBe
        ? (plural ? 'étaient' : 'était')
        : (plural ? 'avaient' : 'avait');
    return switch (neg) {
      FrNeg.none => v,
      FrNeg.pas => "n'$v **pas**",
      FrNeg.bare => "n'$v",
    };
  }

  /// "**voyait**", "ne **voyait** **pas**", "ne **pas** **voir**", with the
  /// verb linked to the glossary.
  String _see(FrNeg neg, bool plural, bool infinitive) {
    final v =
        '**${term('see', infinitive ? 'voir' : (plural ? 'voyaient' : 'voyait'))}**';
    if (infinitive) return neg == FrNeg.none ? v : 'ne **pas** $v';
    return switch (neg) {
      FrNeg.none => v,
      FrNeg.pas => 'ne $v **pas**',
      FrNeg.bare => 'ne $v',
    };
  }

  // ---- objects --------------------------------------------------------

  /// "**chaise**" linked to the object's card.
  String _markedObject(CaseDef c, int kind) =>
      '**${objectMark(c.kinds[kind], objectNoun(c, kind).word)}**';

  /// "une **chaise**", "des **roseaux**"; "le **tapis**", "l'**arbre**"
  /// when the case has only one (GEN-074; owner, 2026-12-05; agent draft,
  /// TODO 142).
  String aObject(CaseDef c, int kind) => onlyOne(c, kind)
      ? '${objectNoun(c, kind).le}${_markedObject(c, kind)}'
      : '${objectNoun(c, kind).un} ${_markedObject(c, kind)}';

  /// After a negation that is not "avoir": "de **chaise**", but "le
  /// **tapis**" when it is the only one ("ne voyait pas la fontaine").
  String notObject(CaseDef c, int kind) =>
      onlyOne(c, kind) ? aObject(c, kind) : deObject(c, kind);

  /// "de **chaise**", "d'**arbre**": after a negation.
  String deObject(CaseDef c, int kind) =>
      '${objectNoun(c, kind).de}${_markedObject(c, kind)}';

  /// "d'une **chaise**", "d'un **arbre**", "de **roseaux**": after "à
  /// côté".
  String besideObject(CaseDef c, int kind) {
    final n = objectNoun(c, kind);
    // "du **tapis**": the only one (GEN-074).
    if (onlyOne(c, kind)) return '${n.du}${_markedObject(c, kind)}';
    return n.plural
        ? '${n.de}${_markedObject(c, kind)}'
        : "d'${aObject(c, kind)}";
  }

  /// "dans la **Cuisine**", "au **Café**", with the preposition linked to
  /// the glossary. The name is a link to the area (owner, 2026-12-07,
  /// problem 111: "Everywhere tappable").
  String inArea(CaseDef c, int a) {
    final area = areaNoun(c, a);
    final (prep, between) = area.inParts;
    return '${term('in', prep)}$between**${areaMark(a, area.word)}**';
  }

  /// The same without the preposition's link, for the lines that are not
  /// statements; the name still links its area.
  String inAreaPlain(CaseDef c, int a) {
    final area = areaNoun(c, a);
    final (prep, between) = area.inParts;
    return '$prep$between**${areaMark(a, area.word)}**';
  }

  /// "un **chapeau**", "des **lunettes**": what somebody wears.
  String worn(String trait) {
    final n = frTraits[trait] ?? FrNoun(trait, 'm');
    return '${n.un} **${n.word}**';
  }

  /// "sans **chapeau**".
  String notWorn(String trait) =>
      '**${(frTraits[trait] ?? FrNoun(trait, 'm')).word}**';

  // ---- one fact about one square ---------------------------------------

  /// A verb phrase for [t]: "était dans la **Cuisine**". [poss] is "sa" or
  /// "leur" (zone, ligne, colonne and grille are all feminine). [now] says
  /// it of "cette case", in the present: "n'est **pas** dans la ligne 3",
  /// "n'a **pas** de chaise" (tutorial audit B6, owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t, {
    FrNeg neg = FrNeg.none,
    bool plural = false,
    bool infinitive = false,
    String poss = 'sa',
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final be = _verb('être', neg, plural, infinitive, now: now);
    final have = _verb('avoir', neg, plural, infinitive, now: now);
    final denied = neg != FrNeg.none;
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' de $poss ${term('twogrids', 'grille')}'
        : '';
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(
          c,
          inner,
          neg: denied ? FrNeg.none : FrNeg.pas,
          plural: plural,
          infinitive: infinitive,
          poss: poss,
          now: now,
          mode: mode,
        );
      case InArea(:final Set<int> areas):
        final places = <String>[for (final int a in areas) inArea(c, a)];
        // "Not in A or B" is "ni dans A ni dans B": with "pas ... ou" the
        // sentence could be read as "not in one of the two".
        if (neg == FrNeg.pas && places.length > 1) {
          final v = infinitive
              ? "n'être"
              : _verb('être', FrNeg.bare, plural, false, now: now);
          return '$v ${places.map((String p) => '**ni** $p').join(' ')}';
        }
        return '$be ${joined(places, 'ou')}';
      case OnKind(:final int kind):
        // Of a square: "contient une **chaise**", "ne contient **pas** de
        // chaise" (ChatGPT + Gemini review, 2026-12-06: "cette case a une
        // chaise" was English; until then "a", "n'a pas").
        if (now) {
          final holds = switch (neg) {
            FrNeg.none => 'contient',
            FrNeg.pas => 'ne contient **pas**',
            FrNeg.bare => 'ne contient',
          };
          return '$holds ${denied ? deObject(c, kind) : aObject(c, kind)}';
        }
        // "derrière le **comptoir**": a counter where staff stand
        // (GEN-099; agent draft, TODO 142).
        final on = c.kinds[kind].behind
            ? 'derrière'
            : (frInKinds.contains(c.kinds[kind].name) ||
                  insideVehicle(c, kind, mode))
            ? 'dans'
            : 'sur';
        return '$be ${term(onTerm(c, kind), on)} ${aObject(c, kind)}';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          return '$be ${term('beside', 'à côté')} ${besideObject(c, kind)}';
        }
        final sides = term('sides', exactly == 1 ? 'côté' : 'côtés');
        return '$have ${denied ? notObject(c, kind) : aObject(c, kind)} '
            'sur exactement **$exactly** $sides';
      case FrontOf(:final bool door):
        final n = frOpenings[door ? 'door' : 'window']!;
        return '$be ${term('front', 'devant')} ${n.un} **${n.word}**';
      case InRow(:final row):
        return '$be dans la **${term('rowcol', 'ligne ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        return '$be dans la **${term('rowcol', 'colonne ${col + 1}')}**'
            '$ofGrid';
      case InGrid(:final grid):
        return '$be sur la ${term('twogrids', 'grille')} **${gridName(c, grid)}**';
      case OnBorder():
        return '$be au **${term('edge', 'bord')}** de la '
            '${term('grid', 'grille')}';
      case GridCorner():
        return '$be dans un **${term('corner', 'coin')}** de la '
            '${term('grid', 'grille')}';
      case AreaCorner():
        return '$be dans un **${term('areacorner', 'coin')}** de $poss '
            '${term('area', 'zone')}';
      case Sees(:final int kind):
        // Of a square it is said from the square ([oneSees]); "a **vue**
        // sur" is left for a caller that has no other way.
        if (now) {
          return '$have **${term('see', 'vue')}** sur ${aObject(c, kind)}';
        }
        return '${_see(neg, plural, infinitive)} '
            '${denied ? notObject(c, kind) : aObject(c, kind)}';
      case LineHas(kind: final int k, :final bool row):
        // One can be on a rug: the rug someone is on is not counted
        // (GEN-047), and the sentence says so (owner, 2026-12-03, problem
        // 54): "Il avait un tapis dans sa colonne, mais n'était pas
        // dessus." Not of a square, and not of an object that blocks.
        final line = term('line', row ? 'ligne' : 'colonne');
        final on = c.kinds[k].behind
            ? 'derrière'
            : (frInKinds.contains(c.kinds[k].name) || insideVehicle(c, k, mode))
            ? 'dedans'
            : 'dessus';
        final notOn = !denied && !now && c.canBeOnKind(k)
            ? (infinitive
                  ? ' sans être $on'
                  : ", mais ${_verb('être', FrNeg.pas, plural, false)} "
                        '$on')
            : '';
        return '$have ${denied ? deObject(c, k) : aObject(c, k)} '
            'dans $poss **$line**$notOn';
    }
  }

  /// [t] without its "not"s, and whether an odd number of them was taken
  /// off.
  (CellTest, bool) _unwrap(CellTest t) {
    var inner = t;
    var denied = false;
    while (inner is Not) {
      inner = inner.inner;
      denied = !denied;
    }
    return (inner, denied);
  }

  /// The object and the count of a denied "on exactly N sides", or null:
  /// [t] said with [denied] ("ne ... pas" put before it) denies the count.
  /// Such a line says "Le nombre de côtés où elle avait une **table**
  /// n'était **pas** exactement de **1**": "n'avait **pas** de table sur
  /// exactement 1 côté" read as "no table" (ChatGPT + Gemini (second
  /// opinion), 2026-12-06; the statement, the wrong-square line and the
  /// hint's square).
  (int, int)? notExactSides(CellTest t, {bool denied = false}) {
    final (CellTest inner, bool odd) = _unwrap(t);
    if (odd == denied) return null;
    if (inner case BesideKind(:final int kind, exactly: final int n)) {
      return (kind, n);
    }
    return null;
  }

  /// The object of a "sees" test and whether [t], said with [denied],
  /// denies it; null for any other test. A square's view is said from it,
  /// "Depuis la case ..., on **voit** la **table**" (2026-12-07, open
  /// rows, all four; "La case ... a **vue** sur la table" until then).
  (int, bool)? seesOf(CellTest t, {bool denied = false}) {
    final (CellTest inner, bool odd) = _unwrap(t);
    if (inner case Sees(:final int kind)) return (kind, odd != denied);
    return null;
  }

  /// "on **voit** la **table**", "on ne **voit** **pas** de **table**".
  String oneSees(CaseDef c, int kind, bool denied) => denied
      ? "on ne **${term('see', 'voit')}** **pas** ${notObject(c, kind)}"
      : "on **${term('see', 'voit')}** ${aObject(c, kind)}";

  // ---- who a statement counts -------------------------------------------
  //
  // Owner, 2026-12-01: people are "personnes", "hommes" and "femmes"; the
  // cats "chats", "matous" and "chattes" (owner, 2026-12-03: softer than
  // "mâles" and "femelles"); the Christmas cast "personnages" (owner,
  // 2026-12-08: characters; "amis" until then), "garçons" and "filles".
  // The mouse (or the kitten) in the silent place is counted by its own
  // clause, "En comptant la souris, ...", like the ruby (owner,
  // 2026-12-03, "Cat cards say it"; until then those counted with a mouse
  // were "animaux").

  /// Who those counted are, in the story: (singular, plural, feminine).
  (String, String, bool) folk(CaseDef c, Mode mode, Find find) {
    if (c.lost != null) return ('personnage', 'personnages', false);
    if (cats(c, mode)) return ('chat', 'chats', false);
    return ('personne', 'personnes', true);
  }

  /// "homme", "matou", "garçon" and their plurals; [fem] for the women.
  String gendered(
    CaseDef c,
    Mode mode, {
    required bool fem,
    required bool many,
  }) {
    final xmas = c.lost != null;
    final cat = cats(c, mode);
    final (one, ones) = fem
        ? (xmas
              ? ('fille', 'filles')
              : cat
              ? ('chatte', 'chattes')
              : ('femme', 'femmes'))
        : (xmas
              ? ('garçon', 'garçons')
              : cat
              ? ('matou', 'matous')
              : ('homme', 'hommes'));
    return many ? ones : one;
  }

  /// "personne", "hommes", "chat avec un **chapeau**": who a statement
  /// counts, with the gender of the word.
  (String, bool fem) who(
    Selector s,
    int count,
    CaseDef c,
    Mode mode,
    Find find,
  ) {
    final many = count > 1;
    if (s.gender != null) {
      final fem = s.gender == Gender.female;
      return (gendered(c, mode, fem: fem, many: many), fem);
    }
    final (one, ones, fem) = folk(c, mode, find);
    final base = many ? ones : one;
    if (s.trait == null) return (base, fem);
    // "qui portait des **lunettes**", not "avec des lunettes", which can
    // read as the speaker's own glasses (2026-12-07, open rows: ChatGPT
    // final + Gemini + agent). Every trait is worn: hat, glasses, scarf.
    return (
      '$base ${s.negate ? 'sans ${notWorn(s.trait!)}' : 'qui ${many ? 'portaient' : 'portait'} ${worn(s.trait!)}'}',
      fem,
    );
  }

  /// The start of a statement about a group, and whether its verb is
  /// plural: "Tous les **hommes**", "**Tout le monde**", "Toutes les
  /// personnes **avec** un **chapeau**".
  (String, bool plural) everyone(Selector s, CaseDef c, Mode mode, Find find) {
    if (s.gender != null) {
      final fem = s.gender == Gender.female;
      return (
        '${fem ? 'Toutes' : 'Tous'} les '
            '**${term('general', gendered(c, mode, fem: fem, many: true))}**',
        true,
      );
    }
    if (s.trait == null) {
      return ('**${term('general', 'Tout le monde')}**', false);
    }
    final (_, ones, fem) = folk(c, mode, find);
    return (
      '${fem ? 'Toutes' : 'Tous'} les $ones '
          '**${term('general', s.negate ? 'sans' : 'avec')}** '
          '${s.negate ? notWorn(s.trait!) : worn(s.trait!)}',
      true,
    );
  }

  /// The start of a statement that is true of nobody in a group: "Aucun
  /// **homme**", "**Personne**", "Aucune personne **qui portait** un
  /// **chapeau**".
  ///
  /// "**Aucun**" in bold: it carries the English "not" (ChatGPT + Gemini
  /// (second opinion), 2026-12-06; plain until then).
  String nobody(Selector s, CaseDef c, Mode mode, Find find) {
    if (s.gender != null) {
      final fem = s.gender == Gender.female;
      return '**${fem ? 'Aucune' : 'Aucun'}** '
          '**${term('general', gendered(c, mode, fem: fem, many: false))}**';
    }
    if (s.trait == null) return '**${term('general', 'Personne')}**';
    final (one, _, fem) = folk(c, mode, find);
    // "qui portait", as [who] says it: "Nobody wearing a scarf" (owner,
    // 2026-12-08, the en-US book review; "avec" until then).
    return '**${fem ? 'Aucune' : 'Aucun'}** $one '
        '**${term('general', s.negate ? 'sans' : 'qui portait')}** '
        '${s.negate ? notWorn(s.trait!) : worn(s.trait!)}';
  }

  // ---- the statements ---------------------------------------------------

  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      frTypo(finish(sentence(c, clue, mode, about)));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // The noun of what is in the silent place: a thing to every sentence,
    // the mouse too since 2026-12-03 (tutorial audit B1, owner: "Cat cards
    // say it"; until then a mouse was called by its name, "Vera").
    final thing = findEntry(find).noun;
    // "le portefeuille", "l'étoile", "la souris".
    final theThing = thing.theWord;
    // A find whose noun is a plural would say "n'y étaient pas".
    final etait = thing.plural ? 'étaient' : 'était';
    bool isIt(int p) => p == c.silent;
    // "le **Père Noël**", "que la **Mère Noël**": the article in a sentence
    // (owner, 2026-12-06 (review walkthrough), [frNameArticle]).
    String named(int p) {
      if (isIt(p)) return '${thing.le}**${thing.word}**';
      final n = personName(c.people[p]);
      return '${frNameArticle(n)}**$n**';
    }

    String deNamed(int p) {
      if (isIt(p)) return '${thing.du}**${thing.word}**';
      final n = personName(c.people[p]);
      return '${frDeName(n)}**$n**';
    }

    String queNamed(int p) {
      if (isIt(p)) return 'que ${named(p)}';
      final n = personName(c.people[p]);
      final art = frNameArticle(n);
      return '${frQue('$art$n')}$art**$n**';
    }

    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final he = male ? 'Il' : 'Elle';
    final him = male ? 'lui' : 'elle';
    final alone = male ? 'seul' : 'seule';
    String rows(int n) => '$n ${n == 1 ? 'ligne' : 'lignes'}';
    String cols(int n) => '$n ${n == 1 ? 'colonne' : 'colonnes'}';
    switch (clue) {
      case Is(:final CellTest test):
        // ChatGPT + Gemini (second opinion), 2026-12-06: the count denied.
        if (notExactSides(test) case (final int k, final int n)) {
          return 'Le nombre de ${term('sides', 'côtés')} où '
              '${he.toLowerCase()} avait ${aObject(c, k)} '
              "n'était **pas** exactement de **$n**.";
        }
        return '$he ${phrase(c, test, mode: mode)}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        switch (kind) {
          case RelKind.direction:
            // One word for each way; "au-dessus et à droite" is a term of
            // its own ("both").
            final both = a != 0 && b != 0;
            final vWord = a == -1 ? 'au-dessus' : 'en dessous';
            final hWord = b == -1 ? 'à gauche' : 'à droite';
            if (b == 0) {
              return '$he était dans une ligne '
                  '**${term('above', vWord)}** ${deNamed(other)}.';
            }
            if (a == 0) {
              return '$he était dans une colonne '
                  '**${term('left', hWord)}** ${deNamed(other)}.';
            }
            return '$he était **${term(both ? 'both' : 'above', vWord)}** '
                'et **$hWord** ${deNamed(other)}.';
          case RelKind.offset:
            final r = a == null
                ? ''
                : '**${term('exactly', '${rows(a.abs())} ${a < 0 ? 'au-dessus' : 'en dessous'}')}**';
            final k = b == null
                ? ''
                : '**${term('exactly', '${cols(b.abs())} ${b < 0 ? 'à gauche' : 'à droite'}')}**';
            if (b == null) return '$he était exactement $r ${deNamed(other)}.';
            if (a == null) return '$he était exactement $k ${deNamed(other)}.';
            return '$he était exactement $r et $k ${deNamed(other)}.';
          case RelKind.diagonal:
            return '$he était sur la même '
                '**${term('diagonal', 'diagonale')}** ${queNamed(other)}.';
          case RelKind.sameArea:
            return '$he était dans la **${term('samearea', 'même zone')}** '
                '${queNamed(other)}.';
          case RelKind.notSameArea:
            return "$he n'était **pas** dans la "
                '${term('samearea', 'même zone')} ${queNamed(other)}.';
          case RelKind.sameGrid:
            return '$he était sur la **${term('twogrids', 'même grille')}** '
                '${queNamed(other)}.';
          case RelKind.samePosition:
            return '$he était à la '
                '**${term('position', 'même position')}** '
                '${queNamed(other)}, sur une autre '
                '${term('twogrids', 'grille')}.';
          case RelKind.distance:
            return '$he était à exactement '
                '**${term('steps', '${a!} pas')}** ${deNamed(other)} '
                '(lignes plus colonnes).';
        }
      case Alone():
        final only = '**${term('alone', alone)}**';
        return "$he était $only dans sa ${term('area', 'zone')} ; $theThing n'y $etait pas.";
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent)
            ? '.'
            : " ; $theThing n'y $etait pas.";
        return '$he était **${term('alonewith', '$alone avec')}** '
            '${joined(others.map(named).toList(), 'et')} dans sa ${term('area', 'zone')}$gone';
      case Others(who: final Selector sel, :final int count):
        // Only "other people" counts the thing: it is no man and no woman.
        if (sel.gender == null && sel.trait == null) {
          return count == 0
              ? "$he n'était avec "
                    "**${term('others', "personne d'autre")}** dans sa ${term('area', 'zone')} ; "
                    "$theThing n'y $etait pas."
              : 'En comptant $theThing, ${he.toLowerCase()} était avec '
                    'exactement **$count** '
                    '${term('others', count == 1 ? 'autre' : 'autres')} '
                    'dans sa ${term('area', 'zone')}.';
        }
        final (String noun, bool fem) = who(sel, count, c, mode, find);
        // A woman is not "another man": when the speaker is not of the
        // kind that is counted, French leaves "autre" out ("Elle était
        // avec exactement 1 homme"), and the count is the same.
        final apart = sel.gender != null && (sel.gender == Gender.male) != male;
        final with_ = apart ? term('others', 'avec') : 'avec';
        String other(String word) => apart ? '' : '${term('others', word)} ';
        // The area first (owner, 2026-12-08, ChatGPT): "... qui portaient
        // une écharpe dans sa zone" read as where the scarf was worn.
        final lower = he.toLowerCase();
        if (count == 0) {
          return "Dans sa ${term('area', 'zone')}, $lower n'était $with_ "
              "**${fem ? 'aucune' : 'aucun'}** ${other('autre')}$noun.";
        }
        return "Dans sa ${term('area', 'zone')}, $lower était $with_ "
            'exactement **$count** '
            '${other(count == 1 ? 'autre' : 'autres')}$noun.';
      case OnlyOne(:final CellTest test):
        final only =
            '$he était **${term('only', male ? 'le seul' : 'la seule')}** à '
            '${phrase(c, test, infinitive: true, mode: mode)}';
        final (CellTest inner, bool denied) = _unwrap(test);
        return '$only ; $theThing '
            '${phrase(c, inner, neg: denied ? FrNeg.none : FrNeg.pas, plural: thing.plural, poss: thing.plural ? 'leur' : 'sa', mode: mode)}.';
      case AllOthers(:final CellTest test):
        final (CellTest inner, bool denied) = _unwrap(test);
        // Two sentences, the thing in the second (ChatGPT + Gemini (second
        // opinion), 2026-12-06; until then "Tous sauf lui, et aussi le
        // rubis, étaient ..." and "..., et le rubis non plus."). "n'y
        // était pas" only of a place; of anything else "Le rubis non plus."
        // (agent: "y" would stand for no place).
        final theThingFirst = capital(theThing);
        if (denied) {
          final also = inner is InArea
              ? "$theThingFirst n'y $etait **pas** non plus."
              : '$theThingFirst non plus.';
          return '**${term('except', 'Personne sauf')}** $him '
              '${phrase(c, inner, neg: FrNeg.bare, mode: mode)}. $also';
        }
        return '**${term('except', 'Tous sauf')}** $him '
            '${phrase(c, inner, plural: true, poss: 'leur', mode: mode)}. '
            '$theThingFirst aussi.';
      case Count(:final CellTest test, :final int count)
          when count == 0 && test is! Not:
        // "Personne n'était dans le canoë, et le portefeuille n'y était pas
        // non plus." (owner, 2026-12-08, the en-US book review, in every
        // language; "En comptant le portefeuille, il y en avait exactement
        // 0 dans le canoë." until then). "n'y était pas" only of a place;
        // beside, seeing and a line's object: "Le portefeuille non plus."
        // « Aucun chat » for the cats (owner, 2026-12-09, R29).
        final none =
            "**${term('general', mode == Mode.cat && c.lost == null ? 'Aucun chat' : 'Personne')}** "
            '${phrase(c, test, neg: FrNeg.bare, mode: mode)}';
        final place = switch (test) {
          BesideKind() || Sees() || LineHas() => false,
          _ => true,
        };
        return place
            ? "$none, et $theThing n'y $etait pas non plus."
            : '$none. ${capital(theThing)} non plus.';
      case Count(:final CellTest test, :final int count):
        final many = count > 1;
        // "il y en avait exactement 2 dans la Cuisine", not a bare number
        // as the subject ("exactement 0 était"; ChatGPT + Gemini review,
        // 2026-12-06).
        final exactly =
            'il y en avait ${term('general', 'exactement')} **$count**';
        if (test case InArea(:final Set<int> areas)) {
          final places = <String>[for (final int a in areas) inArea(c, a)];
          return 'En comptant $theThing, $exactly ${joined(places, 'ou')}.';
        }
        // A test on "être" drops "qui" and its verb: "il y en avait
        // exactement **0** sur le **long banc**"; one on "avoir" or "voir"
        // keeps them, "qui avaient", "qui voyaient" (2026-12-07, open rows,
        // all four; "exactement 0 qui était sur le long banc" until then).
        final p = phrase(
          c,
          test,
          plural: many,
          poss: many ? 'leur' : 'sa',
          mode: mode,
        );
        final rest = p.startsWith('étaient ')
            ? p.substring('étaient '.length)
            : p.startsWith('était ')
            ? p.substring('était '.length)
            : 'qui $p';
        return 'En comptant $theThing, $exactly $rest.';
      case More(:final int more, :final int fewer):
        final there = inAreaPlain(c, more);
        final than = inAreaPlain(c, fewer);
        // "il y en avait plus": "plus de monde" said more people, wrong when
        // the ruby or the mouse is counted (2026-12-07, open rows: agent,
        // Gemini, ChatGPT final; "Il y avait plus de monde" from the French
        // reader of 2026-12-03 until then).
        // Two sentences, what is counted and then the comparison (owner,
        // 2026-12-08, the en-US book review, in every language; "En
        // comptant le rubis, il y en avait plus dans X que dans Y." until
        // then).
        final (_, ones, _) = folk(c, mode, find);
        return 'Comptez les $ones et $theThing. Le total était '
            '**${term('general', 'plus grand')}** $there '
            '${frQue(than)}$than.';
      case Group(who: final Selector sel, :final CellTest test):
        final (CellTest inner, bool denied) = _unwrap(test);
        if (denied) {
          return '${nobody(sel, c, mode, find)} '
              '${phrase(c, inner, neg: FrNeg.bare, mode: mode)}.';
        }
        final (String all, bool plural) = everyone(sel, c, mode, find);
        return '$all '
            '${phrase(c, inner, plural: plural, poss: plural ? 'leur' : 'sa', mode: mode)}.';
      case Negated(:final Clue inner):
        // The false statement in “ ”: a capital after ":" opens a quote, and
        // a hint already puts the whole line in « » (ChatGPT + Gemini (second
        // opinion), 2026-12-06; bare until then).
        return "C'est **faux** : “${sentence(c, inner, mode, about)}”";
    }
  }

  // ---- case rules ---------------------------------------------------------

  /// The no-touching rule: "Aucune personne n'était sur une case voisine
  /// de celle d'une autre, **même pas en diagonale**, et le rubis n'était
  /// voisin de personne." (owner, 2026-12-08, the en-US book review,
  /// "Clearer, game and books": the cast named, and the find, which the
  /// rule binds too; "Aucun n'était sur une case voisine de celle d'un
  /// autre, même pas en diagonale." until then). Said by the hint too.
  String noTouchLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final (one, _, fem) = folk(c, mode, find);
    final thing = findEntry(find).noun;
    final etait = thing.plural ? 'étaient' : 'était';
    final voisin =
        '${thing.fem ? 'voisine' : 'voisin'}${thing.plural ? 's' : ''}';
    return "${fem ? 'Aucune' : 'Aucun'} $one n'était sur une case voisine "
        "de celle ${fem ? "d'une autre" : "d'un autre"}, "
        "**même pas en diagonale**, et ${thing.theWord} n'$etait $voisin "
        'de personne.';
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1
            ? ' de la grille ${gridName(c, g)}'
            : '';
        final n = (grid.rows - grid.cols).abs();
        final stay = n == 1 ? 'reste vide' : 'restent vides';
        if (grid.rows > grid.cols) {
          out.add('**$n** ${n == 1 ? 'ligne' : 'lignes'}$where $stay.');
        } else if (grid.cols > grid.rows) {
          out.add('**$n** ${n == 1 ? 'colonne' : 'colonnes'}$where $stay.');
        }
      }
    }
    if (c.noTouch) {
      // "voisine de celle d'un autre": a square is next to a square, as the
      // glossary says (ChatGPT + Gemini (second opinion), 2026-12-06;
      // "voisine d'un autre" until then).
      out.add(noTouchLine(c, mode));
    }
    // Which statements, and that the others are true (owner, 2026-12-08,
    // the en-US book review, "Clearer, game and books"; "Exactement
    // **une** déclaration est **fausse**." until then).
    if (c.liar) {
      final (_, ones, _) = folk(c, mode, findOf(c, mode));
      out.add(
        'Exactement **une** des déclarations sur les cartes des $ones est '
        '**fausse** ; toutes les autres sont vraies.',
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
    // since problem 102; a rule that bars nothing here says nothing. Agent
    // draft (TODO 142).
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return out.map(frTypo).toList();
  }

  /// "la table", "l'étagère": object [k] with its article.
  String _theObject(CaseDef c, int k) => ruleNoun(c, k).theWord;

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073 as amended,
  /// problem 102; TODO 142): "Les chats peuvent aussi s'asseoir sur la
  /// table, l'étagère et l'armoire."
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    // Each object named is a link to its card (owner, 2026-12-07, problem
    // 111: "Everywhere tappable"); the words read the same.
    String named(int k) => objectIn(c, k, _theObject(c, k));
    return frTypo(switch (form) {
      ClimbForm.every => "Les chats peuvent s'asseoir sur tous les objets.",
      // « partout » (owner, 2026-12-09, R17: the cows are no object).
      ClimbForm.except =>
        "Les chats peuvent s'asseoir partout, sauf "
            '${frInKinds.contains(c.kinds[kinds.single].name) ? 'dans' : 'sur'} '
            '${named(kinds.single)}.',
      // "sur le lave-linge, dans les cartons, sur les armoires et les
      // étagères": "dans" for the kinds a cat is in ([frInKinds]), as the
      // statements and the English ("in the cardboard boxes"); the
      // preposition said again only when it changes (exploratory play,
      // 2026-12-07: "sur les cartons" where a statement says "dans le
      // carton"). Agent draft (TODO 142).
      ClimbForm.list => () {
        String prep(int k) =>
            frInKinds.contains(c.kinds[k].name) ? 'dans' : 'sur';
        final items = <String>[
          for (var i = 0; i < kinds.length; i++)
            if (i == 0 || prep(kinds[i]) != prep(kinds[i - 1]))
              '${prep(kinds[i])} ${named(kinds[i])}'
            else
              named(kinds[i]),
        ];
        return "Les chats peuvent aussi s'asseoir ${joined(items, 'et')}.";
      }(),
    });
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-071 as amended,
  /// problem 102, "Shorter list"; TODO 142): "Les rennes ne vont que sur
  /// l'Étang gelé et dans l'Enclos, jamais dans le traîneau.", "Les rennes
  /// ne vont ni dans la Sellerie ni dans la Remise."
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, inAreaPlain(c, a)),
    ];
    // The objects it keeps them off, each with its own word: "sur la
    // chaise", "dans le traîneau" (problems 105 and 106).
    final kinds = <String>[
      for (final k in line.kinds)
        objectIn(
          c,
          k,
          '${!frOnVehicles.contains(c.kinds[k].name) && (frInKinds.contains(c.kinds[k].name) || insideVehicle(c, k, Mode.christmas)) ? 'dans' : 'sur'} ${_theObject(c, k)}',
        ),
    ];
    final never = kinds.isEmpty ? '' : ', jamais ${kinds.join(' ni ')}';
    String say(String who, {required bool one}) {
      final go = one ? 'va' : 'vont';
      if (areas.isEmpty) return '$who ne $go jamais ${kinds.join(' ni ')}.';
      if (line.only) {
        // "que" elides before a vowel: "qu'au Marché de Noël".
        final where = joined(areas, 'et');
        final que = 'aeiouéèêàâîôûh'.contains(unmarked(where)[0])
            ? "qu'"
            : 'que ';
        return '$who ne $go $que$where$never.';
      }
      return areas.length == 1
          ? '$who ne $go pas ${areas.single}$never.'
          : '$who ne $go ni ${areas.join(' ni ')}$never.';
    }

    return frTypo(switch (rule.rule) {
      BarredRule.animals => say('Les rennes', one: false),
      // "La Mère Noël ne va ..." with her article (owner, 2026-12-06
      // (review walkthrough), [frNameArticle]).
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(_sentenceName(c, p), one: true),
      ].join(' '),
    });
  }

  /// Person [p] at the start of a sentence: "Frosty", "Le Père Noël".
  String _sentenceName(CaseDef c, int p) {
    final n = personName(c.people[p]);
    return '${frNameArticle(n, first: true)}$n';
  }

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) =>
      frTypo(switch (rule.rule) {
        BarredRule.animals => 'Aucun renne ne peut être ici.',
        BarredRule.outdoors => <String>[
          for (final p in rule.people)
            '${_sentenceName(c, p)} ne peut pas être ici.',
        ].join(' '),
      });
}
