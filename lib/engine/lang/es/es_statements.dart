/// Spanish: the statements and the case rules. Mirrors
/// en/en_statements.dart: one fixed sentence per clue type, built from
/// the clue object the engine checks.
///
/// How Spanish differs from the English frames:
///
/// - No subject pronoun: "Estaba en la **Cocina**." The card shows who
///   speaks. Gender shows only where Spanish marks it: "solo" / "sola",
///   "él" / "ella", "el único" / "la única".
/// - The past is the imperfect throughout ("estaba", "tenía", "podía
///   ver", "había"): where somebody was while it happened.
/// - A denied fact about an object takes "ningún" / "ninguna": "No
///   estaba junto a ninguna **mesa**."
/// - "Every man was not in the Kitchen" is said the Spanish way, with no
///   room for doubt: "Ningún hombre estaba en la Cocina."; and "Everyone
///   except her was not ..." is "Nadie excepto ella estaba ...".
/// - Who is counted is named by the story (owner, 2026-12-01): personas,
///   hombres, mujeres; gatos, gatos machos, gatas (owner, 2026-12-03,
///   D3: "machos" and "hembras" read like a zoo); at Christmas personajes,
///   chicos, chicas (owner, 2026-12-08: characters; amigos until then).
///   "El único que" / "la única que" has no noun with the cats: "la única
///   gata" would be the only one among the females. At Christmas the noun
///   is masculine for everyone: "el único personaje que".
/// - The silent piece is a thing to every sentence, the mouse and the
///   kitten too (tutorial audit B1, owner 2026-12-03: "Cat cards say
///   it"): "el **ratón**", never the silent piece's name, and a statement
///   that counts anyone says "Contando el ratón, ..." as it does for the
///   ruby. Until then a cat sentence about anyone had no noun
///   ("Exactamente 3 estaban ...").
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'es_names.dart';

/// The objects one is "en" and not "sobre": "en un **árbol**" (owner,
/// 2026-12-04, GEN-070; English `enInKinds`). Only a cat can be on them,
/// so only a Cats sentence says it. Agent draft (TODO 142).
const Set<String> esInKinds = <String>{
  'tree', 'apple tree', 'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  // The bathtub, for everyone (owner, 2026-12-07, problem 118,
  // "Everyone, every mode"; `inObjectKinds`).
  'bathtub',
  // "en la tienda de campaña" (owner, 2026-12-09, R08).
  'tent',
};

/// Which story a sentence is told in: it decides who is counted.
enum EsCast { people, cats, christmas }

/// The pieces every Spanish sentence is made of.
mixin EsCommon on WordingBase, EsNames {
  /// "columna 2, fila 3": the column first (APP-GAM-014). In a sentence
  /// it follows "la": "está en la columna 2, fila 3".
  @override
  String squareName(int col, int row) => 'columna ${col + 1}, fila ${row + 1}';

  EsCast castOf(CaseDef c, Mode mode) => c.lost != null
      ? EsCast.christmas
      : (mode == Mode.cat ? EsCast.cats : EsCast.people);

  /// [s] with a capital first letter, whatever marks stand before it:
  /// "**no** estaba" becomes "**No** estaba".
  String cap(String s) {
    var i = 0;
    while (i < s.length) {
      if (s.startsWith('**', i)) {
        i += 2;
      } else if (s.startsWith('[[', i)) {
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

  /// [s] without its closing full stop, to stand inside «»: "«Estaba en
  /// la **Cocina**»." (ChatGPT + Gemini (second opinion), 2026-12-06).
  String unstop(String s) => s.endsWith('.') ? s.substring(0, s.length - 1) : s;

  /// Statement [s] quoted after a colon: "«Estaba en la **Cocina**».", a
  /// quote inside it in “” (ChatGPT + Gemini (second opinion), 2026-12-06).
  String quoted(String s) =>
      '«${unstop(s).replaceAll('«', '“').replaceAll('»', '”')}».';

  /// The no-touch rule without its ending, as a hint repeats it. "Nadie"
  /// in every story: the rule binds the silent piece too (the mouse, the
  /// lost star), so it names neither cats nor characters.
  String noTouching(EsCast cast) =>
      'Nadie estaba en una casilla contigua a la de otro';

  /// "las personas", "los gatos", "los personajes": the cast of [cast]
  /// with its article.
  String castWithLos(EsCast cast) => switch (cast) {
    EsCast.people => 'las personas',
    EsCast.cats => 'los gatos',
    EsCast.christmas => 'los personajes',
  };

  /// The no-touching rule of [c], as the rule line and its hint say it:
  /// "No había dos personas en casillas contiguas, **ni siquiera en
  /// diagonal**, y el rubí no estaba en una casilla contigua a la de
  /// nadie." (owner, 2026-12-08, the en-US book review, "Clearer, game and
  /// books": the cast named and the find said; "Nadie estaba en una
  /// casilla contigua a la de otro, ni siquiera en diagonal." until then).
  String noTouchLine(CaseDef c, Mode mode) {
    final ones = castWithLos(castOf(c, mode)).split(' ').last;
    final thing = findWords(findOf(c, mode)).noun.withEl;
    return 'No había dos $ones en casillas contiguas, '
        '**ni siquiera en diagonal**, y $thing no estaba en una casilla '
        'contigua a la de nadie.';
  }

  EsNoun objectOf(CaseDef c, int kind) => objectNoun(c.kinds[kind].name);

  /// Object [kind] as a rule line names it: the plural of [esPlurals]
  /// when the case has two or more ([severalOf]; owner, 2026-12-07,
  /// problem 127): "excepto las plantas en maceta".
  EsNoun ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? esPlurals[c.kinds[kind].name] : null) ??
      objectOf(c, kind);

  /// "una **silla**" with the chair linked to its card; denied, "ninguna
  /// **silla**". A plural name has no "ningunos": it keeps "unos" after a
  /// preposition ("no estaba junto a unos **juncos**") and stands [bare]
  /// after a verb ("no podía ver **juncos**").
  ///
  /// "la **silla**" when the case has only one, denied or not (GEN-074;
  /// owner, 2026-12-05; agent draft, TODO 142); [a] after "a", joined to
  /// the article: "junto al **coche**". [have] after "tener": denied, it
  /// keeps "ninguna", as the English keeps "has **no** rug". [plain]
  /// leaves the bold off the object (its link stays): "No tenía ninguna
  /// silla en su **columna**", as the English "She had **no** chair in
  /// her **column**." (2026-12-07, open rows: the English bolds the object
  /// of these two denied frames, "had no" and "this square has no", not).
  String aObject(
    CaseDef c,
    int kind, {
    bool denied = false,
    bool bare = false,
    bool a = false,
    bool have = false,
    bool plain = false,
  }) {
    final n = objectOf(c, kind);
    final link = objectMark(c.kinds[kind], n.word);
    final marked = plain ? link : '**$link**';
    if (onlyOne(c, kind) && !(have && denied)) {
      return '${a ? n.al : n.el} $marked';
    }
    final to = a ? 'a ' : '';
    if (!denied) return '$to${n.un} $marked';
    if (n.plural) return bare ? marked : '$to${n.un} $marked';
    return '$to${n.ningun} $marked';
  }

  /// "de" before [phrase], "del" for "el" ("detrás del **mostrador**").
  String esDe(String phrase) =>
      phrase.startsWith('el ') ? 'del ${phrase.substring(3)}' : 'de $phrase';

  /// "en la **Cocina**", "en el **Aula**", "en **Primera clase**".
  /// [linked] marks "en" as the glossary's word "in". The name is a link
  /// to the area (owner, 2026-12-07, problem 111: "Everywhere tappable").
  String inArea(CaseDef c, int a, {bool linked = false}) {
    final n = areaNoun(c.areas[a].name, c.setting);
    final en = linked ? term('in', 'en') : 'en';
    final word = '**${areaMark(a, n.word)}**';
    return n.bare ? '$en $word' : '$en ${n.el} $word';
  }

  /// "Planta alta": the label of grid [g].
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// "con **sombrero**", "sin **gafas**".
  String worn(String trait, {required bool without}) =>
      '${without ? 'sin' : 'con'} **${name(NameKind.trait, trait)}**';

  /// "**Ben**", or "la **cartera**", "el **ratón**" for the silent piece
  /// (the mouse too since 2026-12-03, tutorial audit B1). [first] at the
  /// start of a sentence: "La **cartera**". [de] after "de": "de
  /// **Ben**", "del **collar**". [a] as the one something is done to: "a
  /// **Ben**", "la **cartera**", "al **ratón**".
  String piece(
    CaseDef c,
    int p,
    Mode mode, {
    bool first = false,
    bool de = false,
    bool a = false,
  }) {
    if (p != c.silent) {
      final who = '**${personName(c.people[p])}**';
      return de ? 'de $who' : (a ? 'a $who' : who);
    }
    final f = findWords(findOf(c, mode));
    final n = f.noun;
    if (a && f.animal) return '${n.al} **${n.word}**';
    final art = de ? n.del : n.el;
    return '${first ? capital(art) : art} **${n.word}**';
  }
}

mixin EsStatements on WordingBase, EsNames, EsCommon {
  /// A verb phrase for [t], for a subject it is not told: "estaba en la
  /// **Cocina**". [plural] for "estaban"; [neg] denies it. [now] says it
  /// of a square, in the present ("está en la **Cocina**", "**no**
  /// tiene ninguna **silla**"): the subject is "esta casilla" (tutorial
  /// audit B6, owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t, {
    bool neg = false,
    bool plural = false,
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final n = plural ? 'n' : '';
    final no = neg ? '**no** ' : '';
    final was = '$no${now ? 'está' : 'estaba'}$n';
    final had = '$no${now ? 'tiene' : 'tenía'}$n';
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' de su ${term('twogrids', 'tablero')}'
        : '';
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(
          c,
          inner,
          neg: !neg,
          plural: plural,
          now: now,
          mode: mode,
        );
      case InArea(:final Set<int> areas):
        // "en la Cocina", "en la Cocina o en el Pasillo"; denied, "no
        // estaba en la Cocina ni en el Pasillo".
        return '$was ${<String>[for (final int a in areas) inArea(c, a, linked: true)].join(neg ? ' ni ' : ' o ')}';
      case OnKind(:final int kind):
        // Of a square: "tiene una **silla**", "**no** tiene ninguna
        // silla" (the denied object plain, 2026-12-07, open rows).
        if (now) {
          return '$had ${aObject(c, kind, denied: neg, bare: true, have: true, plain: neg)}';
        }
        // "detrás del **mostrador**": a counter where staff stand
        // (GEN-099; agent draft, TODO 142).
        if (c.kinds[kind].behind) {
          return '$was ${term('behind', 'detrás')} '
              '${esDe(aObject(c, kind, denied: neg))}';
        }
        final on =
            (esInKinds.contains(c.kinds[kind].name) ||
                insideVehicle(c, kind, mode))
            ? 'en'
            : 'sobre';
        return '$was ${term('on', on)} ${aObject(c, kind, denied: neg)}';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          return '$was ${term('beside', 'junto')} '
              '${aObject(c, kind, denied: neg, a: true)}';
        }
        // "tenía una mesa en exactamente 2 lados".
        final sides = term('sides', exactly == 1 ? 'lado' : 'lados');
        return '$had ${aObject(c, kind)} en exactamente **$exactly** $sides';
      case FrontOf(:final bool door):
        final o = esOpenings[door ? 'door' : 'window']!;
        return '$was ${term('front', 'delante de')} '
            '${neg ? o.ningun : o.un} **${o.word}**';
      case InRow(:final row):
        return '$was en la **${term('rowcol', 'fila ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        return '$was en la **${term('rowcol', 'columna ${col + 1}')}**'
            '$ofGrid';
      case InGrid(:final grid):
        return '$was en el ${term('twogrids', 'tablero')} '
            '**${gridName(c, grid)}**';
      case OnBorder():
        return '$was en el **${term('edge', 'borde')}** del '
            '${term('grid', 'tablero')}';
      case GridCorner():
        return '$was en una **${term('corner', 'esquina')}** del '
            '${term('grid', 'tablero')}';
      case AreaCorner():
        return '$was en una **${term('areacorner', 'esquina')}** de su '
            '${term('area', 'zona')}';
      case Sees(:final int kind):
        // Of a square: "**no** tiene **vista** a ninguna **fuente**".
        if (now) {
          return '$had **${term('see', 'vista')}** '
              '${aObject(c, kind, denied: neg, a: true)}';
        }
        return '${no}podía$n **${term('see', 'ver')}** '
            '${aObject(c, kind, denied: neg, bare: true)}';
      case LineHas(kind: final int k, :final bool row):
        // "tenía una mesa en su fila"; "no tenía ninguna mesa en su fila".
        // One can be on a rug: the rug someone is on is not counted
        // (GEN-047), and the sentence says so (owner, 2026-12-03, problem
        // 54): "Tenía una alfombra en su columna, **sin** estar sobre
        // ella." ("sin estar", not "pero no estaba": it reads right
        // after "Ningún hombre" and "Nadie excepto él" too.)
        final line = term('line', row ? 'fila' : 'columna');
        // "dentro de" / "sobre" (cross-review 2026-12-12; "encima de" from R40, 2026-12-09: "sin estar en ella"
        // read as the row or the column).
        final notOn = c.canBeOnKind(k) && !neg && !now
            ? ', **sin** estar '
                  '${c.kinds[k].behind
                      ? 'detrás de'
                      : (esInKinds.contains(c.kinds[k].name) || insideVehicle(c, k, mode))
                      ? 'dentro de'
                      : 'sobre'} '
                  '${_ello(objectOf(c, k))}'
            : '';
        return '$had ${aObject(c, k, denied: neg, bare: true, have: true, plain: neg)} '
            'en su **$line**$notOn';
    }
  }

  /// The object and the count of a denied "on exactly N sides", or null:
  /// [t] said with [denied] (a "no" put before it) denies the count. Such
  /// a line says "El número de lados con una **mesa** **no** era
  /// exactamente **1**": "**No** tenía una mesa en exactamente 1 lado"
  /// read as "no table" (ChatGPT final + Gemini + agent, 2026-12-07, open
  /// rows; the statement, the wrong-square line and the hint's square, as
  /// French since 2026-12-06).
  (int, int)? notExactSides(CellTest t, {bool denied = false}) {
    var inner = t;
    var odd = false;
    while (inner is Not) {
      inner = inner.inner;
      odd = !odd;
    }
    if (odd == denied) return null;
    if (inner case BesideKind(:final int kind, exactly: final int n)) {
      return (kind, n);
    }
    return null;
  }

  /// "El número de lados con una **mesa** **no** era exactamente **1**":
  /// the denied count of sides; [now] in the present, of a square.
  String notExactly(CaseDef c, int kind, int n, {bool now = false}) =>
      'el número de ${term('sides', 'lados')} con ${aObject(c, kind)} '
      '**no** ${now ? 'es' : 'era'} exactamente **$n**';

  /// "él", "ella", "ellos", "ellas": the pronoun of noun [n].
  String _ello(EsNoun n) =>
      n.plural ? (n.fem ? 'ellas' : 'ellos') : (n.fem ? 'ella' : 'él');

  /// Who a statement counts, by the story: the noun for one and for
  /// several, and whether it is feminine ("ninguna persona", "ningún
  /// gato"). For anyone at all: "persona", "gato", "personaje". A statement
  /// that counts the mouse too says "Contando el ratón" and no noun.
  (String one, String many, bool fem) counted(Selector s, EsCast cast) {
    if (s.gender == Gender.male) {
      return switch (cast) {
        EsCast.people => ('hombre', 'hombres', false),
        EsCast.cats => ('gato macho', 'gatos machos', false),
        EsCast.christmas => ('chico', 'chicos', false),
      };
    }
    if (s.gender == Gender.female) {
      return switch (cast) {
        EsCast.people => ('mujer', 'mujeres', true),
        EsCast.cats => ('gata', 'gatas', true),
        EsCast.christmas => ('chica', 'chicas', true),
      };
    }
    return switch (cast) {
      EsCast.people => ('persona', 'personas', true),
      EsCast.cats => ('gato', 'gatos', false),
      EsCast.christmas => ('personaje', 'personajes', false),
    };
  }

  /// "**Todos**", "Todos los **hombres**", "**Todos** los que llevaban
  /// **sombrero**": the start of a statement about a group.
  String everyone(Selector s, EsCast cast) {
    if (s.gender != null) {
      final (_, many, fem) = counted(s, cast);
      return '${fem ? 'Todas las' : 'Todos los'} '
          '**${term('general', many)}**';
    }
    final all = '**${term('general', 'Todos')}**';
    if (s.trait == null) return all;
    return '$all los que ${s.negate ? '**no** ' : ''}llevaban '
        '**${name(NameKind.trait, s.trait!)}**';
  }

  /// "**Nadie**", "Ningún **hombre**", "**Ninguno** de los que llevaban
  /// **sombrero**": the start of a statement that is true of none of a
  /// group.
  String nobody(Selector s, EsCast cast) {
    if (s.gender != null) {
      final (one, _, fem) = counted(s, cast);
      // The negation bold too (ChatGPT + Gemini (second opinion),
      // 2026-12-06; "Ningún **hombre**" until then).
      return '**${fem ? 'Ninguna' : 'Ningún'}** **${term('general', one)}**';
    }
    if (s.trait == null) return '**${term('general', 'Nadie')}**';
    return '**${term('general', 'Ninguno')}** de los que '
        '${s.negate ? '**no** ' : ''}llevaban '
        '**${name(NameKind.trait, s.trait!)}**';
  }

  /// The sentence shown to the player for [clue], in the story of [mode].
  ///
  /// The silent piece is a thing (a wallet, a star, the mouse since
  /// 2026-12-03): every statement that counts it says so, as English
  /// does, because `Clue.holds` counts it.
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    final cast = castOf(c, mode);
    // "la cartera", "el ratón": the silent piece is a thing to every
    // sentence (GEN-059; the mouse too since 2026-12-03).
    final thingNoun = findWords(find).noun;
    final thing = thingNoun.withEl;
    const was = 'estaba';
    // "**Ben**", "la **cartera**"; after "de": "de **Ben**", "del
    // **collar**".
    String named(int p, {bool de = false}) {
      if (p == c.silent) {
        return '${de ? thingNoun.del : thingNoun.el} **${thingNoun.word}**';
      }
      final who = '**${personName(c.people[p])}**';
      return de ? 'de $who' : who;
    }

    final s = clue.subject;
    final female = s != null && c.people[s].gender == Gender.female;
    // "su zona": the word opens the card of an area (2026-12-02).
    final zona = term('area', 'zona');
    final el = female ? 'ella' : 'él';
    String unit(int n, String one, String many) => '$n ${n == 1 ? one : many}';
    switch (clue) {
      case Is(:final CellTest test):
        if (notExactSides(test) case (final int k, final int n)) {
          return '${cap(notExactly(c, k, n))}.';
        }
        return '${cap(phrase(c, test, mode: mode))}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        final o = named(other);
        switch (kind) {
          case RelKind.direction:
            // "más arriba" is any higher row: a comparison, not "just
            // above". Both at once is a term of its own ("both").
            final both = a != 0 && b != 0;
            final v =
                '**${term(both ? 'both' : 'above', a == -1 ? 'más arriba' : 'más abajo')}**';
            final side = b == -1 ? 'más a la izquierda' : 'más a la derecha';
            final h = both ? '**$side**' : '**${term('left', side)}**';
            if (b == 0) return 'Estaba en una fila $v que $o.';
            if (a == 0) return 'Estaba en una columna $h que $o.';
            return 'Estaba $v y $h que $o.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${unit(a.abs(), 'fila', 'filas')} ${a < 0 ? 'más arriba' : 'más abajo'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${unit(b.abs(), 'columna', 'columnas')} ${b < 0 ? 'más a la izquierda' : 'más a la derecha'}')}**';
            if (b == null) return 'Estaba exactamente $rows que $o.';
            if (a == null) return 'Estaba exactamente $cols que $o.';
            return 'Estaba exactamente $rows y $cols que $o.';
          case RelKind.diagonal:
            return 'Estaba en la misma **${term('diagonal', 'diagonal')}** '
                'que $o.';
          case RelKind.sameArea:
            return 'Estaba en la **${term('samearea', 'misma zona')}** '
                'que $o.';
          case RelKind.notSameArea:
            return '**No** estaba en la ${term('samearea', 'misma zona')} '
                'que $o.';
          case RelKind.sameGrid:
            return 'Estaba en el **${term('twogrids', 'mismo tablero')}** '
                'que $o.';
          case RelKind.samePosition:
            return 'Estaba en la '
                '**${term('position', 'misma posición')}** que $o, pero en '
                'otro ${term('twogrids', 'tablero')}.';
          case RelKind.distance:
            return 'Estaba exactamente a '
                '**${term('steps', unit(a!, 'paso', 'pasos'))}** '
                '${named(other, de: true)} (filas más columnas).';
        }
      case Alone():
        final alone = '**${term('alone', female ? 'sola' : 'solo')}**';
        return 'Estaba $alone en su $zona; $thing no $was allí.';
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent) ? '.' : '; $thing no $was allí.';
        return 'Estaba **${term('alonewith', 'a solas con')}** '
            '${joined(others.map(named).toList(), 'y')} en su $zona$gone';
      case Others(who: final Selector sel, :final int count):
        final more = term('others', 'más');
        // Only "anyone at all" counts the thing: it is no man and no
        // woman.
        if (sel.gender == null && sel.trait == null) {
          return count == 0
              ? 'En su $zona no había **nadie $more**; $thing tampoco '
                    '$was allí.'
              : 'Contando $thing, en su $zona había exactamente **$count** '
                    '$more.';
        }
        final (one, many, fem) = counted(sel, cast);
        final wears = sel.trait == null
            ? ''
            : ' ${worn(sel.trait!, without: sel.negate)}';
        if (count == 0) {
          return 'En su $zona no había **${fem ? 'ninguna' : 'ningún'}** '
              '$one $more$wears.';
        }
        final noun = count == 1 ? one : many;
        return 'En su $zona había exactamente **$count** $noun $more$wears.';
      case OnlyOne(:final CellTest test):
        final unique = '**${term('only', female ? 'única' : 'único')}**';
        final only = switch (cast) {
          EsCast.people =>
            'Era la **${term('only', 'única')}** persona que '
                '${phrase(c, test, mode: mode)}',
          // "de todos los gatos": the only one of all, males too (review,
          // 2026-12-04). The group in front, out of the relative clause
          // (ChatGPT + Gemini (second opinion), 2026-12-06; the Christmas
          // frame alike): "Era la única de todos los gatos que estaba ..."
          // until then.
          EsCast.cats =>
            'De todos los gatos, era ${female ? 'la' : 'el'} $unique que '
                '${phrase(c, test, mode: mode)}',
          // "el único personaje" for him and her alike (owner, 2026-12-08:
          // characters; "De todos los amigos, era la única que ..." until
          // then).
          EsCast.christmas =>
            'Era el **${term('only', 'único')}** personaje que '
                '${phrase(c, test, mode: mode)}',
        };
        return '$only; $thing ${phrase(c, test, neg: true, mode: mode)}.';
      case AllOthers(:final CellTest test):
        // "Everyone except her was not in the Kitchen" is "Nobody except
        // her was in the Kitchen".
        if (test case Not(:final CellTest inner)) {
          return '**${term('except', 'Nadie excepto')}** $el '
              '${phrase(c, inner, mode: mode)}, y $thing **tampoco**.';
        }
        // "El rubí y **todos excepto** él estaban en la **Cocina**": the
        // thing first, so the speaker is plainly the one exception
        // (ChatGPT + Gemini (second opinion), 2026-12-06; "**Todos
        // excepto** él, y también el rubí, estaban ..." until then).
        return '${cap(thing)} y **${term('except', 'todos excepto')}** $el '
            '${phrase(c, test, plural: true, mode: mode)}.';
      case Count(:final CellTest test, :final int count):
        // "Exactly 0 people were ..." is "Nobody was ...".
        if (count == 0 && test is! Not) {
          // "Ningún gato" for the cats (owner, 2026-12-09, R29).
          final none = cast == EsCast.cats ? 'Ningún gato' : 'Nadie';
          return '**${term('general', none)}** ${phrase(c, test, mode: mode)}, y '
              '$thing **tampoco**.';
        }
        // "Contando el rubí, había exactamente **2** en el **Jardín**":
        // "había" and the place, the verb "estaban" left out; a test on
        // "tener" or "ver" keeps its verb after "que" ("había exactamente
        // 2 que tenían una mesa ...") (ChatGPT final + Gemini + agent,
        // 2026-12-07, open rows; "Contando el rubí, exactamente 2 estaban
        // en el Jardín" until then).
        final p = phrase(c, test, plural: count != 1, mode: mode);
        final rest = p.startsWith('estaban ')
            ? p.substring('estaban '.length)
            : p.startsWith('estaba ')
            ? p.substring('estaba '.length)
            : 'que $p';
        return 'Contando $thing, había ${term('general', 'exactamente')} '
            '**$count** $rest.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review;
        // "Contando el rubí, había más en el Jardín que en el Vestíbulo."
        // until then): what is counted, then the comparison.
        // No personal "a" (R35, 2026-12-09).
        return 'Cuenta ${castWithLos(cast)} y $thing. El total '
            '${inArea(c, more)} era **${term('general', 'mayor')}** que el '
            'total ${inArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        // "Every man was not in the Kitchen" is "No man was in the
        // Kitchen".
        if (test case Not(:final CellTest inner)) {
          return '${nobody(sel, cast)} ${phrase(c, inner, mode: mode)}.';
        }
        return '${everyone(sel, cast)} ${phrase(c, test, plural: true, mode: mode)}.';
      case Negated(:final Clue inner):
        // The false statement in «»: a whole quoted statement after the
        // colon (ChatGPT + Gemini (second opinion), 2026-12-06); the
        // full stop after the closing mark, as the RAE writes it.
        return 'Esto es **falso**: '
            '${quoted(sentence(c, inner, mode, about))}';
    }
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        // The grid's name in «» right after "tablero" (ChatGPT + Gemini
        // (second opinion), 2026-12-06): "del tablero «Planta baja»".
        final where = c.grids.length > 1
            ? ' del tablero «${gridName(c, g)}»'
            : '';
        String empty(int n, String one, String many) => n == 1
            ? '**1** $one$where queda vacía.'
            : '**$n** $many$where quedan vacías.';
        if (grid.rows > grid.cols) {
          out.add(empty(grid.rows - grid.cols, 'fila', 'filas'));
        } else if (grid.cols > grid.rows) {
          out.add(empty(grid.cols - grid.rows, 'columna', 'columnas'));
        }
      }
    }
    if (c.noTouch) {
      out.add(noTouchLine(c, mode));
    }
    // Which statements, and that the others are true (owner, 2026-12-08,
    // the en-US book review; "Exactamente **una** declaración es
    // **falsa**." until then).
    if (c.liar) {
      out.add(
        'Exactamente **una** declaración de las tarjetas de '
        '${castWithLos(castOf(c, mode))} es **falsa**; todas las demás son '
        'verdaderas.',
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
    return out;
  }

  /// "la mesa", "el armario": object [k] with its article.
  String _theObject(CaseDef c, int k) => ruleNoun(c, k).withEl;

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073 as amended,
  /// problem 102; TODO 142): "Los gatos también pueden subirse a la mesa,
  /// al estante y al armario."
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    // Each object named is a link to its card (owner, 2026-12-07, problem
    // 111: "Everywhere tappable"); the words read the same.
    return switch (form) {
      ClimbForm.every => 'Los gatos pueden subirse a cualquier objeto.',
      // "a todo" (owner, 2026-12-09, R17: the pigs are no object).
      // "excepto al seto", the "a" said again (owner, 2026-12-12, the
      // gameplay audit C-28; "excepto el seto" until then).
      ClimbForm.except =>
        'Los gatos pueden subirse a todo, excepto '
            '${objectIn(c, kinds.single, '${ruleNoun(c, kinds.single).al} ${ruleNoun(c, kinds.single).word}')}.',
      ClimbForm.list => _climbList(c, kinds),
    };
  }

  /// "Los gatos también pueden subirse a la mesa, y meterse en las cajas
  /// de cartón.": a kind a cat is in ([esInKinds]) with its own verb (the
  /// coordinator under the owner's permission, 2026-12-08, a tester's
  /// question: "subirse a las cajas de cartón" until then).
  String _climbList(CaseDef c, List<int> kinds) {
    String named(int k) => objectMark(c.kinds[k], ruleNoun(c, k).word);
    final up = <String>[
      for (final k in kinds)
        if (!esInKinds.contains(c.kinds[k].name))
          '${ruleNoun(c, k).al} ${named(k)}',
    ];
    final into = <String>[
      for (final k in kinds)
        if (esInKinds.contains(c.kinds[k].name))
          'en ${ruleNoun(c, k).el} ${named(k)}',
    ];
    if (into.isEmpty) {
      return 'Los gatos también pueden subirse ${joined(up, 'y')}.';
    }
    if (up.isEmpty) {
      return 'Los gatos también pueden meterse ${joined(into, 'y')}.';
    }
    return 'Los gatos también pueden subirse ${joined(up, 'y')}, y meterse '
        '${joined(into, 'y')}.';
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-071 as amended,
  /// problem 102, "Shorter list"; TODO 142): "Los renos solo están en el
  /// Estanque helado y en el Cercado, nunca en el trineo.", "Los renos no
  /// entran en la Guarnicionería ni en el Cobertizo."
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, inArea(c, a)),
    ];
    // The objects it keeps them off, each with its own word: "sobre la
    // silla", "en el trineo" (problems 105 and 106).
    final kinds = <String>[
      for (final k in line.kinds)
        objectIn(
          c,
          k,
          '${esInKinds.contains(c.kinds[k].name) || insideVehicle(c, k, Mode.christmas) ? 'en' : 'sobre'} ${_theObject(c, k)}',
        ),
    ];
    final never = kinds.isEmpty ? '' : ', nunca ${kinds.join(' ni ')}';
    String say(String who, {required bool one}) {
      if (areas.isEmpty) {
        return '$who nunca ${one ? 'está' : 'están'} ${kinds.join(' ni ')}.';
      }
      if (line.only) {
        return '$who solo ${one ? 'está' : 'están'} ${joined(areas, 'y')}$never.';
      }
      // An area and an object: "Frosty no puede estar ni en la Cocina ni en
      // el trineo." (ChatGPT, Gemini and the agent, 2026-12-07: "no entra
      // en la Cocina, nunca en el trineo" hung the object on "entra").
      if (kinds.isNotEmpty) {
        return '$who no ${one ? 'puede' : 'pueden'} estar ni '
            '${[...areas, ...kinds].join(' ni ')}.';
      }
      return '$who no ${one ? 'entra' : 'entran'} ${areas.join(' ni ')}.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('Los renos', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(personName(c.people[p]), one: true),
      ].join(' '),
    };
  }

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    BarredRule.animals => 'Ningún reno puede estar aquí.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${personName(c.people[p])} no puede estar aquí.',
    ].join(' '),
  };
}
