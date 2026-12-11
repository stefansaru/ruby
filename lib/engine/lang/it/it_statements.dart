/// Italian: the statements and the case rules. Mirrors
/// en/en_statements.dart: one fixed sentence per clue type, built from
/// the clue object the engine checks. Agent draft of 2026-12-07 (TODO
/// 142).
///
/// How Italian differs from the English frames:
///
/// - No subject pronoun: "Era nella **Cucina**." The card shows who
///   speaks. Gender shows only where Italian marks it: "da solo" / "da
///   sola", "lui" / "lei", "l'unico" / "l'unica".
/// - The past is the imperfect throughout ("era", "aveva", "poteva
///   vedere", "c'era"): where somebody was while it happened.
/// - The preposition joins the article: "nella Cucina", "sul divano",
///   "accanto al tavolo", "dell'albero".
/// - A denied fact about an object takes "nessun" / "nessuna": "Non era
///   accanto a nessun **tavolo**."
/// - "Every man was not in the Kitchen" is said the Italian way, with no
///   room for doubt: "Nessun uomo era nella Cucina."; and "Everyone except
///   her was not ..." is "Nessuno tranne lei era ...".
/// - Who is counted is named by the story (owner, 2026-12-01): persone,
///   uomini, donne; gatti, gatti maschi, gatte (the cats' sexes said
///   softly, owner, 2026-12-03); at Christmas personaggi, ragazzi,
///   ragazze (owner, 2026-12-08: characters; amici until then).
/// - The silent piece is a thing to every sentence, the mouse and the
///   kitten too (tutorial audit B1, owner 2026-12-03): "il **topo**", and
///   a statement that counts anyone says "Contando il topo, ...".
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'it_names.dart';

/// The objects one is "in" and not "on": "nella **scatola**" (owner,
/// 2026-12-04, GEN-070; English `enInKinds`). Only a cat can be on them,
/// so only a Cats sentence says it. Not the trees: a cat in a tree is
/// "sull'albero" in Italian.
const Set<String> itInKinds = <String>{
  'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  // The bathtub, for everyone (owner, 2026-12-07, problem 118,
  // "Everyone, every mode"; `inObjectKinds`).
  'bathtub',
  // "nella tenda" (owner, 2026-12-09, R08).
  'tent',
};

/// The vehicles a person is "in" in Italian ("in macchina",
/// "nell'autobus"); on every other one a person goes "su" as Italian says
/// it ("sulla slitta", "sul trattore"), and a cat is "su" every vehicle.
/// The bus joined the car with the open rows of 2026-12-07 (agent + Gemini:
/// the settled list says "in" for a person in a vehicle, and the bus card
/// already says "starci dentro"; "sull'autobus" until then). GEN-078: the
/// meaning is the square, the same either way.
const Set<String> itInVehicles = <String>{'car', 'bus'};

/// Which story a sentence is told in: it decides who is counted.
enum ItCast { people, cats, christmas }

/// The pieces every Italian sentence is made of.
mixin ItCommon on WordingBase, ItNames {
  /// "colonna 2, riga 3": the column first (APP-GAM-014). In a sentence
  /// it follows "la": "è nella colonna 2, riga 3".
  @override
  String squareName(int col, int row) => 'colonna ${col + 1}, riga ${row + 1}';

  ItCast castOf(CaseDef c, Mode mode) => c.lost != null
      ? ItCast.christmas
      : (mode == Mode.cat ? ItCast.cats : ItCast.people);

  /// [s] with a capital first letter, whatever marks stand before it:
  /// "**non** era" becomes "**Non** era".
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

  /// [s] without its closing full stop, to stand inside «».
  String unstop(String s) => s.endsWith('.') ? s.substring(0, s.length - 1) : s;

  /// Statement [s] quoted after a colon: "«Era nella **Cucina**».", a
  /// quote inside it in “”.
  String quoted(String s) =>
      '«${unstop(s).replaceAll('«', '“').replaceAll('»', '”')}».';

  /// The no-touch rule without its ending, as a hint repeats it. "Nessuno"
  /// in every story: the rule binds the silent piece too (the mouse, the
  /// lost star), so it names neither cats nor characters.
  String noTouching(ItCast cast) =>
      'Nessuno era in una casella adiacente a quella di un altro';

  /// The no-touching rule line of [c] (owner, 2026-12-08, the en-US book
  /// review, "Clearer, game and books": it names the cast and says that
  /// the find binds too). "Nessuno era in una casella adiacente a quella
  /// di un altro, nemmeno in diagonale." until then. "adiacente al
  /// rubino", never "accanto", the word of "beside".
  String noTouchLine(CaseDef c, Mode mode) {
    final who = switch (castOf(c, mode)) {
      ItCast.people =>
        "Nessuna persona era in una casella adiacente a quella di un'altra",
      ItCast.cats =>
        'Nessun gatto era in una casella adiacente a quella di un altro',
      ItCast.christmas =>
        'Nessun personaggio era in una casella adiacente a quella di un '
            'altro',
    };
    final v = findWords(findOf(c, mode)).noun.withPre('a');
    return '$who, **nemmeno in diagonale**, e nessuno era adiacente $v.';
  }

  /// "delle persone", "dei gatti", "dei personaggi": whose cards a liar
  /// case's rule line speaks of (owner, 2026-12-08).
  String castOfWhom(ItCast cast) => switch (cast) {
    ItCast.people => 'delle persone',
    ItCast.cats => 'dei gatti',
    ItCast.christmas => 'dei personaggi',
  };

  /// "le persone", "i gatti", "i personaggi".
  String castThe(ItCast cast) => switch (cast) {
    ItCast.people => 'le persone',
    ItCast.cats => 'i gatti',
    ItCast.christmas => 'i personaggi',
  };

  ItNoun objectOf(CaseDef c, int kind) => objectNoun(c.kinds[kind].name);

  /// Object [kind] as a rule line names it: the plural of [itPlurals]
  /// when the case has two or more ([severalOf]; owner, 2026-12-07,
  /// problem 127): "tranne sulle piante in vaso".
  ItNoun ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? itPlurals[c.kinds[kind].name] : null) ??
      objectOf(c, kind);

  /// "su" or "in": the word for being on object [kind] in [mode].
  String onWord(CaseDef c, int kind, Mode mode) {
    final key = c.kinds[kind].name;
    if (itInKinds.contains(key)) return 'in';
    if (insideVehicle(c, kind, mode) && itInVehicles.contains(key)) {
      return 'in';
    }
    return 'su';
  }

  /// "una **sedia**" with the chair linked to its card; denied, "nessuna
  /// **sedia**". A plural name keeps "dei" after a preposition when denied
  /// ("non era accanto a dei **gradini**") and stands [bare] after a verb
  /// ("non poteva vedere **gradini**").
  ///
  /// "la **sedia**" when the case has only one, denied or not (GEN-074;
  /// owner, 2026-12-05); [p] is the preposition before it, joined to the
  /// article: "sulla **sedia**", "accanto al **tavolo**" ("a"). [have]
  /// after "avere": denied, it keeps "nessuna", as the English keeps "had
  /// **no** rug".
  String aObject(
    CaseDef c,
    int kind, {
    bool denied = false,
    bool bare = false,
    String? p,
    bool have = false,
  }) {
    final n = objectOf(c, kind);
    // A denied possession bolds only its "non", as English bolds only its
    // "no": "**Non** aveva nessuna sedia nella sua **colonna**" (ChatGPT
    // review, 2026-12-07, second round). The link stays.
    final marked = have && denied
        ? objectMark(c.kinds[kind], n.word)
        : '**${objectMark(c.kinds[kind], n.word)}**';
    if (onlyOne(c, kind) && !(have && denied)) {
      return '${p == null ? n.art : n.pre(p)}$marked';
    }
    final to = p == null ? '' : '$p ';
    if (!denied) return '$to${n.un}$marked';
    if (n.plural) return bare ? marked : '$to${n.un}$marked';
    return '$to${n.nessun}$marked';
  }

  /// "nella **Cucina**", "sul **Ponte**", "in **Prima classe**". [linked]
  /// marks the preposition as the glossary's word "in". The name is a link
  /// to the area (owner, 2026-12-07, problem 111: "Everywhere tappable").
  String inArea(CaseDef c, int a, {bool linked = false}) {
    final n = areaNoun(c.areas[a].name, c.setting);
    final pre = n.inPre;
    final word = '**${areaMark(a, n.word)}**';
    if (!linked) return '$pre$word';
    // "[[in|nella]] **Cucina**", "[[in|nell']]**Aula**".
    final apostrophe = pre.endsWith("'");
    final p = apostrophe ? pre : pre.substring(0, pre.length - 1);
    return '${term('in', p)}${apostrophe ? '' : ' '}$word';
  }

  /// "Piano di sopra": the label of grid [g].
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// "con il **cappello**", "senza **occhiali**".
  String worn(String trait, {required bool without}) {
    final n = itTraits[trait];
    if (n == null) return '${without ? 'senza' : 'con'} **$trait**';
    return without ? 'senza **${n.word}**' : 'con ${n.art}**${n.word}**';
  }

  /// "**Ben**", or "il **portafoglio**", "il **topo**" for the silent
  /// piece. [first] at the start of a sentence: "Il **portafoglio**". [p]
  /// after a preposition: "di **Ben**", "del **topo**", "per **Ben**",
  /// "per il **topo**".
  String piece(
    CaseDef c,
    int p,
    Mode mode, {
    bool first = false,
    String? prep,
  }) {
    if (p != c.silent) {
      final who = '**${personName(c.people[p])}**';
      return prep == null ? who : '$prep $who';
    }
    final n = findWords(findOf(c, mode)).noun;
    final art = switch (prep) {
      null => n.art,
      'di' || 'a' || 'da' || 'in' || 'su' => n.pre(prep),
      _ => '$prep ${n.art}',
    };
    return '${first ? capital(art) : art}**${n.word}**';
  }
}

mixin ItStatements on WordingBase, ItNames, ItCommon {
  /// A verb phrase for [t], for a subject it is not told: "era nella
  /// **Cucina**". [plural] for "erano"; [neg] denies it. [now] says it of a
  /// square, in the present ("è nella **Cucina**", "**non** ha nessuna
  /// **sedia**"): the subject is "questa casella" (tutorial audit B6,
  /// owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t, {
    bool neg = false,
    bool plural = false,
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final no = neg ? '**non** ' : '';
    final was =
        '$no${now ? (plural ? 'sono' : 'è') : (plural ? 'erano' : 'era')}';
    final had =
        '$no${now ? (plural ? 'hanno' : 'ha') : (plural ? 'avevano' : 'aveva')}';
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' della sua ${term('twogrids', 'griglia')}'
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
        // "nella Cucina", "nella Cucina o nell'Ingresso"; denied, "non era
        // nella Cucina né nell'Ingresso".
        return '$was ${<String>[for (final int a in areas) inArea(c, a, linked: true)].join(neg ? ' né ' : ' o ')}';
      case OnKind(:final int kind):
        // Of a square: "ha una **sedia**", "**non** ha nessuna **sedia**".
        if (now) {
          return '$had ${aObject(c, kind, denied: neg, bare: true, have: true)}';
        }
        // "dietro al **bancone**", "dietro a un **bancone**": a counter
        // where staff stand (GEN-099; agent draft, TODO 142), said as
        // "accanto a" is.
        if (c.kinds[kind].behind) {
          return '$was ${term('behind', 'dietro')} '
              '${aObject(c, kind, denied: neg, p: 'a')}';
        }
        final on = onWord(c, kind, mode);
        // "su una sedia", "sulla **sedia**": the word for "on" is linked,
        // with its article where Italian joins them.
        if (onlyOne(c, kind)) {
          final n = objectOf(c, kind);
          final pre = n.pre(on);
          final apostrophe = pre.endsWith("'");
          final p = apostrophe ? pre : pre.substring(0, pre.length - 1);
          return '$was ${term('on', p)}${apostrophe ? '' : ' '}'
              '**${objectMark(c.kinds[kind], n.word)}**';
        }
        return '$was ${term('on', on)} ${aObject(c, kind, denied: neg)}';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          return '$was ${term('beside', 'accanto')} '
              '${aObject(c, kind, denied: neg, p: 'a')}';
        }
        // "aveva un tavolo su esattamente 2 lati".
        final sides = term('sides', exactly == 1 ? 'lato' : 'lati');
        return '$had ${aObject(c, kind)} su esattamente **$exactly** $sides';
      case FrontOf(:final bool door):
        final o = itOpenings[door ? 'door' : 'window']!;
        return '$was ${term('front', 'davanti a')} '
            '${neg ? o.nessun : o.un}**${o.word}**';
      case InRow(:final row):
        return '$was nella **${term('rowcol', 'riga ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        return '$was nella **${term('rowcol', 'colonna ${col + 1}')}**'
            '$ofGrid';
      case InGrid(:final grid):
        // The grid's name in «», as the rules say it (ChatGPT review,
        // 2026-12-07).
        return '$was nella ${term('twogrids', 'griglia')} '
            '«**${gridName(c, grid)}**»';
      case OnBorder():
        return '$was sul **${term('edge', 'bordo')}** della '
            '${term('grid', 'griglia')}';
      case GridCorner():
        return '$was in un **${term('corner', 'angolo')}** della '
            '${term('grid', 'griglia')}';
      case AreaCorner():
        return '$was in un **${term('areacorner', 'angolo')}** della sua '
            '${term('area', 'zona')}';
      case Sees(:final int kind):
        // Of a square: "**non** vede nessuna **fontana**".
        if (now) {
          return '$no${plural ? 'vedono' : 'vede'} '
              '${aObject(c, kind, denied: neg, bare: true)}';
        }
        return '${no}poteva${plural ? 'no' : ''} **${term('see', 'vedere')}** '
            '${aObject(c, kind, denied: neg, bare: true)}';
      case LineHas(kind: final int k, :final bool row):
        // "aveva un tavolo nella sua riga"; "non aveva nessun tavolo nella
        // sua riga". One can be on a rug: the rug someone is on is not
        // counted (GEN-047), and the sentence says so (owner, 2026-12-03,
        // problem 54): "Aveva un tappeto nella sua colonna, **senza**
        // starci sopra."
        final line = term('line', row ? 'riga' : 'colonna');
        final notOn = c.canBeOnKind(k) && !neg && !now
            ? ', **senza** starci '
                  '${c.kinds[k].behind
                      ? 'dietro'
                      : onWord(c, k, mode) == 'in'
                      ? 'dentro'
                      : 'sopra'}'
            : '';
        return '$had ${aObject(c, k, denied: neg, bare: true, have: true)} '
            'nella sua **$line**$notOn';
    }
  }

  /// The object and the count of a denied "on exactly N sides", or null:
  /// [t] said with [denied] (a "non" put before it) denies the count. Such
  /// a line says "Il numero di lati su cui aveva un **tavolo** **non** era
  /// esattamente **1**": "**Non** aveva un tavolo su esattamente 1 lato"
  /// put the "non" on the table, not on the count (ChatGPT, 2026-12-08, the
  /// Italian walkthrough, IT3; as French and Spanish; the statement, the
  /// wrong-square line and the hint's square).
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

  /// "il numero di lati su cui aveva un **tavolo** **non** era esattamente
  /// **1**"; [now], of a square: "il numero di lati con un **tavolo** **non**
  /// è esattamente **1**".
  String notExactly(CaseDef c, int kind, int n, {bool now = false}) => now
      ? 'il numero di ${term('sides', 'lati')} con ${aObject(c, kind)} '
            '**non** è esattamente **$n**'
      : 'il numero di ${term('sides', 'lati')} su cui aveva '
            '${aObject(c, kind)} **non** era esattamente **$n**';

  /// What a square is, said of it in the present: "questa casella **non** è
  /// nella **Cucina**"; an object on it or in its line is said with "c'è"
  /// (ChatGPT review, 2026-12-07: "in questa casella **non** c'è nessuna
  /// **sedia**", "nella **riga** di questa casella c'è un **tavolo**";
  /// "questa casella ha ..." until then). [subject] is "questa casella" or
  /// "la casella **X**", [inside] "in questa casella" or "nella casella
  /// **X**", [of] "di questa casella" or "della casella **X**".
  String squareSays(
    CaseDef c,
    CellTest t, {
    required bool neg,
    required Mode mode,
    required String subject,
    required String inside,
    required String of,
  }) {
    var test = t;
    var no = neg;
    while (test is Not) {
      no = !no;
      test = test.inner;
    }
    final not = no ? '**non** ' : '';
    switch (test) {
      case OnKind(:final int kind):
        return "$inside $not c'è "
                '${aObject(c, kind, denied: no, bare: true, have: true)}'
            .replaceAll('  ', ' ');
      case LineHas(kind: final int k, :final bool row):
        final line = term('line', row ? 'riga' : 'colonna');
        return "nella **$line** $of $not c'è "
                '${aObject(c, k, denied: no, bare: true, have: true)}'
            .replaceAll('  ', ' ');
      default:
        return '$subject ${phrase(c, t, neg: neg, now: true, mode: mode)}';
    }
  }

  /// Who a statement counts, by the story: the noun for one and for
  /// several, and whether it is feminine ("nessuna persona", "nessun
  /// gatto"). For anyone at all: "persona", "gatto", "personaggio".
  (String one, String many, bool fem) counted(Selector s, ItCast cast) {
    if (s.gender == Gender.male) {
      return switch (cast) {
        ItCast.people => ('uomo', 'uomini', false),
        ItCast.cats => ('gatto maschio', 'gatti maschi', false),
        ItCast.christmas => ('ragazzo', 'ragazzi', false),
      };
    }
    if (s.gender == Gender.female) {
      return switch (cast) {
        ItCast.people => ('donna', 'donne', true),
        ItCast.cats => ('gatta', 'gatte', true),
        ItCast.christmas => ('ragazza', 'ragazze', true),
      };
    }
    return switch (cast) {
      ItCast.people => ('persona', 'persone', true),
      ItCast.cats => ('gatto', 'gatti', false),
      ItCast.christmas => ('personaggio', 'personaggi', false),
    };
  }

  /// "**con** il **cappello**", "**senza** **occhiali**": what a group
  /// wore (ChatGPT review, 2026-12-07: "quelli che portavano" until then).
  String _wore(Selector s) {
    final n = itTraits[s.trait!];
    if (n == null) return '**${s.negate ? 'senza' : 'con'}** **${s.trait}**';
    return s.negate
        ? '**senza** **${n.word}**'
        : '**con** ${n.art}**${n.word}**';
  }

  /// "**Tutti**", "Tutti gli **uomini**", "**Tutti** quelli che portavano
  /// il **cappello**": the start of a statement about a group.
  String everyone(Selector s, ItCast cast) {
    if (s.gender != null) {
      final (_, many, fem) = counted(s, cast);
      final art = itArt(many, fem: fem, plural: true);
      return '${fem ? 'Tutte' : 'Tutti'} $art'
          '**${term('general', many)}**';
    }
    final all = '**${term('general', 'Tutti')}**';
    if (s.trait == null) return all;
    // "Tutti quelli **con** gli **occhiali**": the group's mark only, as
    // English bolds "with", not "Everyone" (ChatGPT review, 2026-12-07,
    // second round).
    return '${term('general', 'Tutti')} quelli ${_wore(s)}';
  }

  /// "**Nessuno**", "**Nessun** **uomo**", "**Nessuno** di quelli che
  /// portavano il **cappello**": the start of a statement that is true of
  /// none of a group.
  String nobody(Selector s, ItCast cast) {
    if (s.gender != null) {
      final (one, _, fem) = counted(s, cast);
      final n = fem ? ItNoun.f(one) : ItNoun.m(one);
      final none = n.nessun.trim();
      final apostrophe = none.endsWith("'");
      return '**${capital(none)}**${apostrophe ? '' : ' '}'
          '**${term('general', one)}**';
    }
    if (s.trait == null) return '**${term('general', 'Nessuno')}**';
    return '**${term('general', 'Nessuno')}** di quelli ${_wore(s)}';
  }

  /// The sentence shown to the player for [clue], in the story of [mode].
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    final cast = castOf(c, mode);
    // "il portafoglio", "il topo": the silent piece is a thing to every
    // sentence (GEN-059; the mouse too since 2026-12-03).
    final thingNoun = findWords(find).noun;
    final thing = thingNoun.the;
    // "**Ben**", "il **portafoglio**"; after a preposition: "di **Ben**",
    // "del **topo**", "da **Ben**", "dal **topo**".
    String named(int p, {String? prep}) {
      if (p == c.silent) {
        final art = prep == null ? thingNoun.art : thingNoun.pre(prep);
        return '$art**${thingNoun.word}**';
      }
      final who = '**${personName(c.people[p])}**';
      return prep == null ? who : '$prep $who';
    }

    final s = clue.subject;
    final female = s != null && c.people[s].gender == Gender.female;
    // "sua zona": the word opens the card of an area (2026-12-02).
    final zona = term('area', 'zona');
    final lui = female ? 'lei' : 'lui';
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
        final o = named(other, prep: 'di');
        switch (kind) {
          case RelKind.direction:
            // "più in alto" is any higher row: a comparison, not "just
            // above". Both at once is a term of its own ("both").
            final both = a != 0 && b != 0;
            final v =
                '**${term(both ? 'both' : 'above', a == -1 ? 'più in alto' : 'più in basso')}**';
            final side = b == -1 ? 'più a sinistra' : 'più a destra';
            final h = both ? '**$side**' : '**${term('left', side)}**';
            if (b == 0) return 'Era in una riga $v $o.';
            if (a == 0) return 'Era in una colonna $h $o.';
            return 'Era $v e $h $o.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${unit(a.abs(), 'riga', 'righe')} ${a < 0 ? 'più in alto' : 'più in basso'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${unit(b.abs(), 'colonna', 'colonne')} ${b < 0 ? 'più a sinistra' : 'più a destra'}')}**';
            if (b == null) return 'Era esattamente $rows $o.';
            if (a == null) return 'Era esattamente $cols $o.';
            return 'Era esattamente $rows e $cols $o.';
          case RelKind.diagonal:
            return 'Era sulla stessa **${term('diagonal', 'diagonale')}** '
                '$o.';
          case RelKind.sameArea:
            return 'Era nella **${term('samearea', 'stessa zona')}** $o.';
          case RelKind.notSameArea:
            return '**Non** era nella ${term('samearea', 'stessa zona')} '
                '$o.';
          case RelKind.sameGrid:
            return 'Era nella **${term('twogrids', 'stessa griglia')}** '
                '$o.';
          case RelKind.samePosition:
            return 'Era nella **${term('position', 'stessa posizione')}** '
                '$o, ma in ${term('twogrids', "un'altra griglia")}.';
          case RelKind.distance:
            return 'Era esattamente a '
                '**${term('steps', unit(a!, 'passo', 'passi'))}** '
                // You add two distances, not the row and column numbers
                // (ChatGPT, 2026-12-08, the Italian walkthrough, IT2;
                // "(righe più colonne)" until then).
                '${named(other, prep: 'da')} (sommando la distanza in righe '
                'e quella in colonne).';
        }
      case Alone():
        final alone = '**${term('alone', female ? 'da sola' : 'da solo')}**';
        return "Era $alone nella sua $zona; $thing non c'era.";
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent) ? '.' : "; $thing non c'era.";
        final w = female ? 'da sola con' : 'da solo con';
        return 'Era **${term('alonewith', w)}** '
            '${joined(others.map(named).toList(), 'e')} nella '
            'sua $zona$gone';
      case Others(who: final Selector sel, :final int count):
        // Only "anyone at all" counts the thing: it is no man and no
        // woman.
        if (sel.gender == null && sel.trait == null) {
          if (count == 0) {
            return "Nella sua $zona non c'era **nessun "
                // Two sentences (ChatGPT and Gemini, 2026-12-07).
                "${term('others', 'altro')}**. Non c'era nemmeno $thing.";
          }
          // "esattamente altri **2**": with no noun after it, the number
          // goes last (ChatGPT review, 2026-12-07, second round); "1 altro"
          // stays.
          if (count == 1) {
            return 'Contando anche $thing, nella sua $zona '
                "c'era esattamente **1** ${term('others', 'altro')}.";
          }
          return 'Contando anche $thing, nella sua $zona '
              "c'erano esattamente ${term('others', 'altri')} **$count**.";
        }
        final (one, many, fem) = counted(sel, cast);
        final wears = sel.trait == null
            ? ''
            : ' ${worn(sel.trait!, without: sel.negate)}';
        if (count == 0) {
          final other = term('others', fem ? "nessun'altra" : 'nessun altro');
          return "Nella sua $zona non c'era **$other** $one$wears.";
        }
        final other = term(
          'others',
          count == 1 ? (fem ? 'altra' : 'altro') : (fem ? 'altre' : 'altri'),
        );
        final noun = count == 1 ? one : many;
        return 'Nella sua $zona ${count == 1 ? "c'era" : "c'erano"} '
            'esattamente **$count** $other $noun$wears.';
      case OnlyOne(:final CellTest test):
        final unique = '**${term('only', female ? 'unica' : 'unico')}**';
        // "l'unico sulla poltrona", not "l'unico che era sulla poltrona":
        // a phrase that starts with "era" drops it (ChatGPT review,
        // 2026-12-07, second round); "che aveva", "che poteva" stay.
        final said = phrase(c, test, mode: mode);
        final what = said.startsWith('era ') ? said.substring(4) : 'che $said';
        final only = switch (cast) {
          ItCast.people => "Era l'**${term('only', 'unica')}** persona $what",
          // The group in front, out of the relative clause, as Spanish
          // does: "Tra tutti i gatti, era l'unica che ...".
          ItCast.cats => "Tra tutti i gatti, era l'$unique $what",
          ItCast.christmas => "Tra tutti i personaggi, era l'$unique $what",
        };
        return '$only; $thing ${phrase(c, test, neg: true, mode: mode)}.';
      case AllOthers(:final CellTest test):
        // "Everyone except her was not in the Kitchen" is "Nobody except
        // her was in the Kitchen".
        if (test case Not(:final CellTest inner)) {
          return '**${term('except', 'Nessuno tranne')}** $lui '
              '${phrase(c, inner, mode: mode)}, e **nemmeno** $thing.';
        }
        // "Il rubino e **tutti tranne** lui erano nella **Cucina**": the
        // thing first, so the speaker is plainly the one exception.
        return '${cap(thing)} e **${term('except', 'tutti tranne')}** $lui '
            '${phrase(c, test, plural: true, mode: mode)}.';
      case Count(:final CellTest test, :final int count):
        // "Exactly 0 people were ..." is "Nobody was ...".
        if (count == 0 && test is! Not) {
          // "Nessun gatto" for the cats (owner, 2026-12-09, R29).
          final none = mode == Mode.cat && c.lost == null
              ? 'Nessun gatto'
              : 'Nessuno';
          return '**${term('general', none)}** '
              '${phrase(c, test, mode: mode)}, e **nemmeno** $thing.';
        }
        final they =
            'Contando anche $thing, ${term('general', 'esattamente')} **$count**';
        return '$they ${phrase(c, test, plural: count != 1, mode: mode)}.';
      case More(:final int more, :final int fewer):
        // Two sentences, what is counted and then the comparison (owner,
        // 2026-12-08, the en-US book review; "Contando anche il rubino,
        // ce n'erano di più nel Giardino che nella Hall." until then).
        return 'Conta ${castThe(cast)} e $thing. Il totale '
            "${inArea(c, more)} era **${term('general', 'maggiore')}** del "
            'totale ${inArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        // "Every man was not in the Kitchen" is "No man was in the
        // Kitchen".
        if (test case Not(:final CellTest inner)) {
          return '${nobody(sel, cast)} ${phrase(c, inner, mode: mode)}.';
        }
        return '${everyone(sel, cast)} '
            '${phrase(c, test, plural: true, mode: mode)}.';
      case Negated(:final Clue inner):
        // The false statement in «», a whole quoted statement after the
        // colon; the full stop after the closing mark.
        return 'Questa dichiarazione è **falsa**: '
            '${quoted(sentence(c, inner, mode, about))}';
    }
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1
            ? ' della griglia «${gridName(c, g)}»'
            : '';
        String empty(int n, String one, String many) => n == 1
            ? '**1** $one$where resta vuota.'
            : '**$n** $many$where restano vuote.';
        if (grid.rows > grid.cols) {
          out.add(empty(grid.rows - grid.cols, 'riga', 'righe'));
        } else if (grid.cols > grid.rows) {
          out.add(empty(grid.cols - grid.rows, 'colonna', 'colonne'));
        }
      }
    }
    if (c.noTouch) {
      out.add(noTouchLine(c, mode));
    }
    // Which statements, and that the others are true (owner, 2026-12-08,
    // the en-US book review; "Esattamente una dichiarazione è falsa."
    // until then).
    if (c.liar) {
      out.add(
        'Esattamente **una** dichiarazione sulle schede '
        '${castOfWhom(castOf(c, mode))} è **falsa**; tutte le altre sono '
        'vere.',
      );
    }
    // The closed water of a Cats case (GEN-070; owner, 2026-12-04); plain
    // since 2026-12-05 (owner, problem 86). A cat may sit on furniture
    // that blocks a person (GEN-073), named since problem 102.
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

  /// "sul **tavolo**", object [k] after preposition [p], its name linked
  /// to its card (owner, 2026-12-07, problem 111: "Everywhere tappable").
  String _linked(CaseDef c, int k, String p) {
    final n = ruleNoun(c, k);
    return '${n.pre(p)}${objectMark(c.kinds[k], n.word)}';
  }

  /// The owner's English of 2026-12-05 (GEN-073 as amended, problem 102):
  /// "I gatti possono stare anche sul tavolo, sullo scaffale e
  /// sull'armadio."
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    // "nella scatola di cartone" (R32, 2026-12-09: "sulla" until then,
    // where the statements say "nella"; [itInKinds]).
    String at(int k) =>
        _linked(c, k, itInKinds.contains(c.kinds[k].name) ? 'in' : 'su');
    return switch (form) {
      ClimbForm.every => 'I gatti possono stare su qualsiasi oggetto.',
      // "ovunque" (owner, 2026-12-09, R17: the cows are no object).
      ClimbForm.except =>
        'I gatti possono stare ovunque, tranne ${at(kinds.single)}.',
      ClimbForm.list =>
        'I gatti possono stare anche '
            '${joined(<String>[for (final k in kinds) at(k)], 'e')}.',
    };
  }

  /// The owner's English of 2026-12-05 (GEN-071 as amended, problem 102):
  /// "Le renne stanno solo nel Recinto e sul Laghetto, mai sulla slitta.",
  /// "Le renne non entrano nella Selleria né nel Capanno."
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, inArea(c, a)),
    ];
    final kinds = <String>[
      for (final k in line.kinds) _linked(c, k, onWord(c, k, Mode.christmas)),
    ];
    String say(String who, {required bool one}) {
      // The "mai" part with its own verb: "e non salgono mai sulle
      // panchine, né sulla slitta" (the coordinator under the owner's
      // permission, 2026-12-08, a tester's question; ", mai sulle panchine
      // né ..." had no verb until then).
      final never = kinds.isEmpty
          ? ''
          : ' e non ${one ? 'sale' : 'salgono'} mai ${kinds.join(', né ')}';
      if (areas.isEmpty) {
        return '$who non ${one ? 'sta' : 'stanno'} mai ${kinds.join(' né ')}.';
      }
      if (line.only) {
        return '$who ${one ? 'sta' : 'stanno'} solo ${joined(areas, 'e')}$never.';
      }
      return '$who non ${one ? 'entra' : 'entrano'} ${areas.join(' né ')}'
          '$never.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('Le renne', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(personName(c.people[p]), one: true),
      ].join(' '),
    };
  }

  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    BarredRule.animals => 'Nessuna renna può stare qui.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${personName(c.people[p])} non può stare qui.',
    ].join(' '),
  };
}
