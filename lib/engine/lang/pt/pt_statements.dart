/// Portuguese: the statements and the case rules. One fixed sentence per
/// clue type, built from the same clue object the engine checks
/// (`Clue.holds`), as en/en_statements.dart does for English.
///
/// What Portuguese needs that English does not:
///
/// - the gender of every object and area ("uma mesa", "um sofá", "na
///   Cozinha", "no Jardim", "nas Dunas");
/// - "nenhum" and "nenhuma" after "não" ("não estava ao lado de nenhuma
///   mesa");
/// - agreement with the speaker ("sozinho", "sozinha", "o único", "a
///   única") and with whoever is counted ("outra pessoa", "outro homem");
/// - a possessive that cannot be misread: Brazil says "na área dela",
///   Portugal "na sua área", and of a group both say "na própria área".
///
/// Brazil is written here; Portugal overrides the few hooks of [PtCommon]
/// (pt_pt.dart): "grelha" for "grade", "num" for "em um", the article
/// before a person's name ("a Cora"), "na sua área".
library;

import '../../clue.dart';
import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'pt_names.dart';

/// Whose row, column, area or grid a phrase speaks of.
enum Dono { ele, ela, grupo }

/// The objects a cat is "dentro" of, not "em cima" (English `enInKinds`):
/// the cats' rule line and an object's card say so (2026-12-08). The
/// statements keep "na", which says both. A tree is not one: a cat is "em
/// cima da árvore", never "dentro".
const Set<String> ptInKinds = <String>{
  'cardboard box', 'basket', 'cat tunnel', 'cat bed', 'bathtub', //
};

/// The pieces every Portuguese sentence is made of.
mixin PtCommon on WordingBase, PtNames {
  /// "coluna 2, linha 3": the column first, as the owner ruled.
  @override
  String squareName(int col, int row) => 'coluna ${col + 1}, linha ${row + 1}';

  // ---- what Portugal says differently (overridden in pt_pt.dart) ------

  /// The word for a grid.
  String get grade => 'grade';

  /// "Conte", the imperative of "contar" to the player: Brazil's "você";
  /// Portugal's "tu" says "Conta" (owner, 2026-12-08, the en-US book
  /// review: the comparing statement now opens with it).
  String get conte => 'Conte';

  /// Two that break the no-touching rule: "estão em quadrados vizinhos",
  /// the rule's own word, in both countries ("se tocam", "tocam-se" until
  /// the ChatGPT + Gemini review, 2026-12-06: no piece touches another).
  String get emVizinhos => 'estão em quadrados vizinhos';

  /// "em outra" before a feminine noun; "noutra" in Portugal.
  String get emOutra => 'em outra';

  /// True where a person's name takes the article: "a Cora", "do Ben".
  bool get artigoNoNome => false;

  /// True where the Christmas cast's word, "personagem", is feminine: "a
  /// personagem" in Portugal, "o personagem" in Brazil (owner, 2026-12-08:
  /// characters; "amigo" until then).
  bool get personagemFem => false;

  /// "em um" before [n] with "em" as a link to term [id]. Portugal joins
  /// the two words ("num", "numa") and links the whole.
  String emUmTerm(String id, N n) => '${term(id, 'em')} ${um(n)}';

  /// "na área dela", "na própria área": [prepA] is the preposition joined
  /// to the feminine article ("na", "da"), [noun] a feminine noun.
  String seu(String prepA, String noun, Dono d) => switch (d) {
    Dono.ele => '$prepA $noun dele',
    Dono.ela => '$prepA $noun dela',
    Dono.grupo => '$prepA própria $noun',
  };

  // ---- names ----------------------------------------------------------

  /// The entry of [key], or the key itself as a masculine noun when the
  /// tables do not know it.
  N nounOf(NameKind kind, String key, [String? place]) =>
      noun(kind, key, place) ?? (key, 'm');

  N objectNoun(CaseDef c, int kind) =>
      nounOf(NameKind.object, c.kinds[kind].name);

  /// Object [kind] as a rule line names it: its plural ([pluralNoun])
  /// when the case has two or more ([severalOf]; owner, 2026-12-07,
  /// problem 127): "exceto as plantas em vaso".
  N ruleNoun(CaseDef c, int kind) =>
      (severalOf(c, kind) ? pluralNoun(c.kinds[kind].name) : null) ??
      objectNoun(c, kind);

  N areaNoun(CaseDef c, int a) =>
      nounOf(NameKind.area, c.areas[a].name, c.setting);

  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// " da grade do Andar de Cima": the grid [g] named after a row or a
  /// column, its name behind "de" joined to its article (ChatGPT review,
  /// 2026-12-07: "da grade Andar de Cima" left the "do" out).
  String daGrade(CaseDef c, int g) {
    final n = nounOf(NameKind.grid, c.grids[g].label);
    return ' da $grade ${contrair('de', artigo(n))} ${n.$1}';
  }

  /// What the case is about, as a noun: "carteira", feminine.
  N findNoun(Find find) => nounOf(findKind(find), find.key);

  /// "a carteira", "o novelo de lã".
  String aCoisa(Find find) {
    final n = findNoun(find);
    return '${artigo(n)} ${n.$1}';
  }

  /// "na **Cozinha**", "nos **Bastidores**". The name is a link to the
  /// area (owner, 2026-12-07, problem 111: "Everywhere tappable").
  String emArea(CaseDef c, int a, {bool linked = false}) {
    final n = areaNoun(c, a);
    final em = contrair('em', artigo(n));
    return '${linked ? term('in', em) : em} **${areaMark(a, n.$1)}**';
  }

  /// "uma **cadeira**" with the chair linked to its card; "nenhuma
  /// **cadeira**" when [denied] (after "não").
  ///
  /// "a **cadeira**" when the case has only one (GEN-074; owner,
  /// 2026-12-05), [denied] or not, with [de] the "de" before it joined to
  /// the article: "do **carro**" (agent draft, TODO 142). Without one, "de
  /// uma **cadeira**".
  String umObjeto(
    CaseDef c,
    int kind, {
    bool denied = false,
    bool de = false,
    bool have = false,
  }) {
    final n = objectNoun(c, kind);
    final obj = '**${objectMark(c.kinds[kind], n.$1)}**';
    if (onlyOne(c, kind) && !(have && denied)) {
      return '${contrair(de ? 'de' : '', artigo(n))} $obj';
    }
    return '${de ? 'de ' : ''}${denied ? nenhum(n) : um(n)} $obj';
  }

  /// "**Cora**", or "a **carteira**" for the silent piece, behind [prep]
  /// joined to the article: "de **Cora**", "da **carteira**"; in Portugal
  /// "da **Cora**". [first] at the start of a sentence. [bold] false for a
  /// second mention.
  ///
  /// The mouse and the kitten are "o ratinho" too, not the name of the
  /// silent piece (tutorial audit B1, owner 2026-12-03, as English).
  String quem(
    CaseDef c,
    int p,
    Mode mode, {
    String prep = '',
    bool first = false,
    bool bold = true,
    Find? about,
  }) {
    final find = about ?? findOf(c, mode);
    final String art;
    final String word;
    if (p != c.silent) {
      final person = c.people[p];
      art = artigoNoNome ? (person.gender == Gender.male ? 'o' : 'a') : '';
      word = personName(person);
    } else {
      final n = findNoun(find);
      art = artigo(n);
      word = n.$1;
    }
    final lead = contrair(prep, art);
    final marked = bold ? '**$word**' : word;
    final out = lead.isEmpty ? marked : '$lead $marked';
    return first ? capital(out) : out;
  }

  /// True when the story is the cats' (a Christmas case is told with its
  /// own cast whatever the mode).
  bool gatos(CaseDef c, Mode mode) => mode == Mode.cat && c.lost == null;

  /// Who a statement counts, and whether the word is feminine (owner,
  /// 2026-12-01):
  ///
  /// - the detective: "pessoa", "homens", "mulher";
  /// - the cats: "gato", "gatos machos", "gata" ("macho" and "fêmea" until
  ///   the owner's ruling of 2026-12-03: softer words). Only a statement about a look
  ///   or a sex calls them so, and it never counts the mouse; a statement
  ///   that counts anyone says "Contando o ratinho, ..." (owner,
  ///   2026-12-03: "Cat cards say it"; "animal" until then);
  /// - Christmas: "personagem", "meninos", "menina" (owner, 2026-12-08:
  ///   characters; "amigo" until then), "personagem" masculine in Brazil
  ///   and feminine in Portugal ([personagemFem]). The cast has elves, a
  ///   snowman and reindeer: "homem" and "mulher" are wrong for them. What
  ///   is lost is a thing and no character; the sentences that count it
  ///   say so themselves ("Contando a estrela, ...").
  (String, bool) gente(CaseDef c, Mode mode, Selector s, int count) {
    final cats = gatos(c, mode);
    final natal = c.lost != null;
    final one = count == 1;
    if (s.gender == Gender.male) {
      if (natal) return (one ? 'menino' : 'meninos', false);
      return cats
          ? (one ? 'gato macho' : 'gatos machos', false)
          : (one ? 'homem' : 'homens', false);
    }
    if (s.gender == Gender.female) {
      if (natal) return (one ? 'menina' : 'meninas', true);
      return cats
          ? (one ? 'gata' : 'gatas', true)
          : (one ? 'mulher' : 'mulheres', true);
    }
    if (natal) return (one ? 'personagem' : 'personagens', personagemFem);
    return cats
        ? (one ? 'gato' : 'gatos', false)
        : (one ? 'pessoa' : 'pessoas', true);
  }

  /// "com **chapéu**", "sem **óculos**"; empty when [s] names no look.
  /// [linked] makes "com" the link to the term "general".
  String comLook(Selector s, {bool linked = false}) {
    if (s.trait == null) return '';
    final com = s.negate ? 'sem' : 'com';
    return ' ${linked ? '**${term('general', com)}**' : com} '
        '**${name(NameKind.trait, s.trait!)}**';
  }
}

mixin PtStatements on WordingBase, PtNames, PtCommon {
  static const N _canto = ('canto', 'm');
  static const N _quadrado = ('quadrado', 'm');

  /// A verb phrase for [t]: "estava na **Cozinha**". [d] is whose row,
  /// area or grid it speaks of; [plural] for a plural subject; [neg]
  /// denies it. [now] says it of a square, in the present: "fica na
  /// **Cozinha**", "**não** tem nenhuma **cadeira**" (the subject is "este
  /// quadrado"; tutorial audit B6, owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t,
    Dono d, {
    bool neg = false,
    bool plural = false,
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final estava = now ? 'fica' : (plural ? 'estavam' : 'estava');
    final tinha = now ? 'tem' : (plural ? 'tinham' : 'tinha');
    final conseguia = plural ? 'conseguiam' : 'conseguia';
    final nao = neg ? '**não** ' : '';
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' ${seu('da', term('twogrids', grade), d)}'
        : '';
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(
          c,
          inner,
          d,
          neg: !neg,
          plural: plural,
          now: now,
          mode: mode,
        );
      case InArea(:final Set<int> areas):
        // "na Cozinha ou na Entrada"; denied, "na Cozinha nem na Entrada".
        final where = <String>[
          for (final int a in areas) emArea(c, a, linked: true),
        ];
        return '$nao$estava ${joined(where, neg ? 'nem' : 'ou')}';
      case OnKind(:final int kind):
        final n = objectNoun(c, kind);
        final obj = '**${objectMark(c.kinds[kind], n.$1)}**';
        // Of a square: "tem uma **cadeira**", "**não** tem nenhuma
        // **cadeira**".
        if (now) {
          return '$nao$tinha ${umObjeto(c, kind, denied: neg, have: true)}';
        }
        // "atrás do **balcão**": a counter where staff stand (GEN-099;
        // agent draft, TODO 142), said as "em cima do carro" is.
        if (c.kinds[kind].behind) {
          return '$nao$estava ${term('behind', 'atrás')} '
              '${umObjeto(c, kind, denied: neg, de: true)}';
        }
        // A cat is on top of a vehicle, "em cima do carro"; a person is in
        // it, "no carro" (GEN-078; agent draft, TODO 142).
        if (isVehicle(c, kind) && !insideVehicle(c, kind, mode)) {
          return '$nao$estava ${term('on', 'em cima')} '
              '${umObjeto(c, kind, denied: neg, de: true)}';
        }
        // The one of its kind: "no **tapete**" (GEN-074).
        if (onlyOne(c, kind)) {
          return '$nao$estava ${term('on', contrair('em', artigo(n)))} $obj';
        }
        return neg
            ? '$nao$estava ${term('on', 'em')} ${nenhum(n)} $obj'
            : '$estava ${emUmTerm('on', n)} $obj';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null && onlyOne(c, kind)) {
          // "ao lado do **carro**" (GEN-074).
          return '$nao$estava ${term('beside', 'ao lado')} '
              '${umObjeto(c, kind, de: true)}';
        }
        if (exactly == null) {
          return '$nao$estava ${term('beside', 'ao lado de')} '
              '${umObjeto(c, kind, denied: neg)}';
        }
        // "tinha uma mesa em exatamente 2 lados".
        final sides = term('sides', exactly == 1 ? 'lado' : 'lados');
        return '$nao$tinha ${umObjeto(c, kind)} em exatamente '
            '**$exactly** $sides';
      case FrontOf(:final bool door):
        final n = nounOf(NameKind.opening, door ? 'door' : 'window');
        return '$nao$estava ${term('front', 'em frente a')} '
            '${neg ? nenhum(n) : um(n)} **${n.$1}**';
      case InRow(:final row):
        return '$nao$estava na **${term('rowcol', 'linha ${row + 1}')}**'
            '$ofGrid';
      case InCol(:final col):
        return '$nao$estava na **${term('rowcol', 'coluna ${col + 1}')}**'
            '$ofGrid';
      case InGrid(:final grid):
        return '$nao$estava na ${term('twogrids', grade)} '
            '**${gridName(c, grid)}**';
      case OnBorder():
        return '$nao$estava na **${term('edge', 'borda')}** da '
            '${term('grid', grade)}';
      case GridCorner():
        return '$nao$estava ${neg ? 'em nenhum' : emUm(_canto)} '
            '**${term('corner', 'canto')}** da ${term('grid', grade)}';
      case AreaCorner():
        return '$nao$estava ${neg ? 'em nenhum' : emUm(_canto)} '
            '**${term('areacorner', 'canto')}** '
            "${seu('da', term('area', 'área'), d)}";
      case Sees(:final int kind):
        // Of a square it is said from the square ([seenFrom]): the
        // callers that speak of a square ask [seesOf] first.
        return '$nao$conseguia **${term('see', 'ver')}** '
            '${umObjeto(c, kind, denied: neg)}';
      case LineHas(kind: final int k, :final bool row):
        // "tinha uma mesa na linha dela"; denied, "não tinha nenhuma
        // mesa na linha dela". One can be on a rug: the rug someone is on
        // is not counted (GEN-047), and the sentence says so (owner,
        // 2026-12-03, problem 54): "tinha um tapete na coluna dela, mas
        // não estava nele". Not for an object that blocks (a table).
        final line = '**${term('line', row ? 'linha' : 'coluna')}**';
        final had =
            '$nao$tinha ${umObjeto(c, k, denied: neg, have: true)} '
            '${seu('na', line, d)}';
        if (neg || now || !c.canBeOnKind(k)) return had;
        // "em cima dela", "dentro dele" (R40, 2026-12-09: "nela" read as
        // the row or the column).
        final n = objectNoun(c, k);
        final dele = contrair(
          'de',
          '${isFem(n) ? 'ela' : 'ele'}${isPlural(n) ? 's' : ''}',
        );
        final inside =
            ptInKinds.contains(c.kinds[k].name) || insideVehicle(c, k, mode);
        final where = c.kinds[k].behind
            ? 'atrás'
            : inside
            ? 'dentro'
            : 'em cima';
        return '$had, mas **não** $estava $where '
            '$dele';
    }
  }

  /// "Todos os **homens**", "**Todos**", "Todas as pessoas **com**
  /// **chapéu**": the start of a statement about a group.
  String todos(CaseDef c, Mode mode, Selector s) {
    final (String word, bool fem) = gente(c, mode, s, 2);
    final all = fem ? 'Todas as' : 'Todos os';
    if (s.gender != null) return '$all **${term('general', word)}**';
    if (s.trait == null) return '**${term('general', 'Todos')}**';
    return '$all $word${comLook(s, linked: true)}';
  }

  /// "Nenhum **homem**", "**Ninguém**", "Nenhuma pessoa **com**
  /// **chapéu**": the start of a statement that denies something of every
  /// one of a group.
  String nenhumDeles(CaseDef c, Mode mode, Selector s) {
    final (String word, bool fem) = gente(c, mode, s, 1);
    // "Nenhum" bold, so the denial stands out as English's bold "not":
    // Portugal since the ChatGPT + Gemini (second opinion) of 2026-12-06,
    // Brazil since the ChatGPT review of 2026-12-07, a gender too.
    final no = fem ? '**Nenhuma**' : '**Nenhum**';
    if (s.gender != null) return '$no **${term('general', word)}**';
    if (s.trait == null) return '**${term('general', 'Ninguém')}**';
    return '$no $word${comLook(s, linked: true)}';
  }

  /// The test [t] of a statement when it is about seeing an object: the
  /// kind seen and whether it is denied ([neg] flips it); null for any
  /// other test.
  (int, bool)? seesOf(CellTest t, {bool neg = false}) => switch (t) {
    Not(:final CellTest inner) => seesOf(inner, neg: !neg),
    Sees(:final int kind) => (kind, neg),
    _ => null,
  };

  /// What can be seen from a square, the square not the subject: "dá
  /// para **ver** a mesa", "**não** dá para **ver** nenhuma mesa"
  /// (ChatGPT review, 2026-12-07: "este quadrado deixa ver" made the
  /// square the one that lets you see). Portugal says "consegue-se".
  String seenFrom(CaseDef c, int kind, {required bool neg}) =>
      '${neg ? '**não** ' : ''}dá para **${term('see', 'ver')}** '
      '${umObjeto(c, kind, denied: neg)}';

  /// The sentence shown to the player for [clue], in the story of [mode].
  ///
  /// The silent piece is a thing to every sentence (a wallet, a star, and
  /// since 2026-12-03 the mouse too: "Contando o ratinho, ..."; owner,
  /// "Cat cards say it"): every statement that counts it says so, as
  /// English does, because `Clue.holds` counts it.
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // "a carteira", "o ratinho".
    final thing = aCoisa(find);
    // A find whose noun is a plural would say "não estavam lá".
    final many = isPlural(findNoun(find));
    final thingDono = many
        ? Dono.grupo
        : (isFem(findNoun(find)) ? Dono.ela : Dono.ele);
    final estava = many ? 'estavam' : 'estava';
    String de(int p) => quem(c, p, mode, prep: 'de', about: find);
    String que(int p) => 'que ${quem(c, p, mode, about: find)}';
    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final ele = male ? 'Ele' : 'Ela';
    final dono = male ? Dono.ele : Dono.ela;
    final sozinho = male ? 'sozinho' : 'sozinha';
    // "na área dela": the word opens the card of an area (2026-12-02).
    final naArea = seu('na', term('area', 'área'), dono);
    String linhas(int n) => n == 1 ? '1 linha' : '$n linhas';
    String colunas(int n) => n == 1 ? '1 coluna' : '$n colunas';
    switch (clue) {
      case Is(:final CellTest test):
        return '$ele ${phrase(c, test, dono, mode: mode)}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        switch (kind) {
          case RelKind.direction:
            // One word for each way; "acima e à direita" is a term of its
            // own ("both").
            final both = a != 0 && b != 0;
            final v =
                '**${term(both ? 'both' : 'above', a == -1 ? 'acima' : 'abaixo')}**';
            final side = b == -1 ? 'à esquerda' : 'à direita';
            final h = both ? '**$side**' : '**${term('left', side)}**';
            if (b == 0) {
              return '$ele estava ${emUm(const ('linha', 'f'))} linha $v '
                  '${de(other)}.';
            }
            if (a == 0) {
              return '$ele estava ${emUm(const ('coluna', 'f'))} coluna $h '
                  '${de(other)}.';
            }
            return '$ele estava $v e $h ${de(other)}.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${linhas(a.abs())} ${a < 0 ? 'acima' : 'abaixo'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${colunas(b.abs())} ${b < 0 ? 'à esquerda' : 'à direita'}')}**';
            if (b == null) return '$ele estava exatamente $rows ${de(other)}.';
            if (a == null) return '$ele estava exatamente $cols ${de(other)}.';
            return '$ele estava exatamente $rows e $cols ${de(other)}.';
          case RelKind.diagonal:
            return '$ele estava na mesma '
                '**${term('diagonal', 'diagonal')}** ${que(other)}.';
          case RelKind.sameArea:
            return '$ele estava na **${term('samearea', 'mesma área')}** '
                '${que(other)}.';
          case RelKind.notSameArea:
            return '$ele **não** estava na '
                '${term('samearea', 'mesma área')} ${que(other)}.';
          case RelKind.sameGrid:
            return '$ele estava na **${term('twogrids', 'mesma $grade')}** '
                '${que(other)}.';
          case RelKind.samePosition:
            return '$ele estava na '
                '**${term('position', 'mesma posição')}** ${que(other)}, '
                "$emOutra ${term('twogrids', grade)}.";
          case RelKind.distance:
            final steps = a == 1 ? '1 passo' : '$a passos';
            return '$ele estava a exatamente '
                '**${term('steps', steps)}** ${de(other)} '
                '(linhas mais colunas).';
        }
      case Alone():
        final alone = '**${term('alone', sozinho)}**';
        return '$ele estava $alone $naArea; $thing não $estava lá.';
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent)
            ? '.'
            : '; $thing não $estava lá.';
        final names = <String>[
          for (final int p in others) quem(c, p, mode, about: find),
        ];
        return '$ele estava **${term('alonewith', '$sozinho com')}** '
            '${joined(names, 'e')} $naArea$gone';
      case Others(who: final Selector sel, :final int count):
        // Only "outras pessoas" counts the thing: it is no man and no
        // woman (and the mouse no cat with a hat).
        if (sel.gender == null && sel.trait == null) {
          return count == 0
              ? '$ele não estava com '
                    '**${term('others', 'mais ninguém')}** $naArea; '
                    '$thing não $estava lá.'
              : 'Contando $thing, ${ele.toLowerCase()} estava com '
                    'exatamente **$count** '
                    '${term('others', count == 1 ? 'outro' : 'outros')} '
                    '$naArea.';
        }
        final (String word, bool fem) = gente(
          c,
          mode,
          sel,
          count == 0 ? 1 : count,
        );
        final look = comLook(sel);
        if (count == 0) {
          return '$ele **não** estava com ${fem ? 'nenhuma' : 'nenhum'} '
              '${term('others', fem ? 'outra' : 'outro')} $word$look '
              '$naArea.';
        }
        final outros = '${fem ? 'outra' : 'outro'}${count == 1 ? '' : 's'}';
        return '$ele estava com exatamente **$count** '
            '${term('others', outros)} $word$look $naArea.';
      case OnlyOne(:final CellTest test):
        final only =
            '$ele era ${male ? 'o' : 'a'} '
            '**${term('only', male ? 'único' : 'única')}** que '
            '${phrase(c, test, Dono.grupo, mode: mode)}';
        return '$only; $thing '
            '${phrase(c, test, thingDono, neg: true, plural: many, mode: mode)}.';
      case AllOthers(:final CellTest test):
        // Denied of everyone else is said with "ninguém": "**Fora ela**,
        // **ninguém** estava na Cozinha" ("Ninguém além dela" could read as
        // "only she was there"; agent + Gemini, 2026-12-07, open rows).
        if (test is Not) {
          return '**${term('except', 'Fora')} ${ele.toLowerCase()}**, '
              '**ninguém** '
              '${phrase(c, test.inner, Dono.grupo, mode: mode)}'
              ', nem $thing.';
        }
        return '**${term('except', 'Todos, menos')}** '
            '${ele.toLowerCase()}, '
            '${phrase(c, test, Dono.grupo, plural: true, mode: mode)}'
            ', e $thing também.';
      case Count(:final CellTest test, :final int count)
          when count == 0 && test is! Not:
        // "**Ninguém** estava na canoa, nem a carteira." (owner,
        // 2026-12-08, the en-US book review: "No one was in the canoe, and
        // the wallet wasn't there either."; "Contando a carteira, havia
        // exatamente 0 na canoa" until then). ", nem" as the denied
        // "Fora ela" says it, for every test.
        // "Nenhum gato" for the cats (owner, 2026-12-09, R29).
        final none = mode == Mode.cat && c.lost == null
            ? 'Nenhum gato'
            : 'Ninguém';
        return '**${term('general', none)}** '
            '${phrase(c, test, Dono.grupo, mode: mode)}, nem $thing.';
      case Count(:final CellTest test, :final int count):
        // "Contando o rato, havia exatamente **1** na **Cozinha**":
        // "havia" at every count and the place, the verb "estava(m)" left
        // out; a test on "ter" or "conseguir ver" keeps its verb after
        // "que" (Gemini + ChatGPT final + agent, 2026-12-07, open rows, for
        // Portugal and Brazil alike; "Contando o rato, exatamente 1 estava
        // na Cozinha" until then).
        final p = phrase(c, test, Dono.grupo, plural: count != 1, mode: mode);
        final rest = p.startsWith('estavam ')
            ? p.substring('estavam '.length)
            : p.startsWith('estava ')
            ? p.substring('estava '.length)
            : 'que $p';
        return 'Contando $thing, havia ${term('general', 'exatamente')} '
            '**$count** $rest.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review: "Count
        // the people and the piggy bank. The total in the Pool was greater
        // than the total in the Bar."; "Contando o cofrinho, havia mais na
        // Piscina do que no Bar" until then).
        final (String who, bool fem) = gente(c, mode, const Selector.any(), 2);
        return '$conte ${fem ? 'as' : 'os'} $who e $thing. O total '
            '${emArea(c, more)} era **${term('general', 'maior')}** do que '
            'o total ${emArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        // "Every man was not in the Kitchen" is said with "nenhum".
        if (test is Not) {
          return '${nenhumDeles(c, mode, sel)} '
              '${phrase(c, test.inner, Dono.grupo, mode: mode)}.';
        }
        return '${todos(c, mode, sel)} '
            '${phrase(c, test, Dono.grupo, plural: true, mode: mode)}.';
      case Negated(:final Clue inner):
        return 'Isto é **falso**: ${sentence(c, inner, mode, about)}';
    }
  }

  /// The rule against touching names the cast of [mode] and the find
  /// (owner, 2026-12-08; "Ninguém" in every story until then).
  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1 ? daGrade(c, g) : '';
        final rows = grid.rows - grid.cols;
        if (rows == 1) {
          out.add('**1** linha$where fica vazia.');
        } else if (rows > 1) {
          out.add('**$rows** linhas$where ficam vazias.');
        } else if (rows == -1) {
          out.add('**1** coluna$where fica vazia.');
        } else if (rows < -1) {
          out.add('**${-rows}** colunas$where ficam vazias.');
        }
      }
    }
    if (c.noTouch) out.add(semVizinhos(c, mode, full: true));
    // Owner, 2026-12-08 (the en-US book review, "Clearer, game and
    // books"): which statements, and that the others are true.
    // "Exatamente **uma** afirmação é **falsa**." until then.
    if (c.liar) {
      final (String who, bool fem) = gente(c, mode, const Selector.any(), 2);
      out.add(
        'Exatamente **uma** afirmação nas cartas ${fem ? 'das' : 'dos'} '
        '$who é **falsa**; todas as outras são verdadeiras.',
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
    // draft (TODO 142), the same in Brazil and Portugal.
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return out;
  }

  /// "na mesa", "no armário": object [k] after "em" joined to its
  /// article, its name linked to its card (owner, 2026-12-07, problem 111:
  /// "Everywhere tappable").
  String _naObject(CaseDef c, int k) {
    final n = ruleNoun(c, k);
    return '${contrair('em', artigo(n))} ${objectMark(c.kinds[k], n.$1)}';
  }

  /// "em cima da máquina de lavar", "dentro das caixas de papelão": object
  /// [k] with its own "on" or "in" ([ptInKinds]), linked to its card (the
  /// coordinator under the owner's permission, 2026-12-08, a tester's
  /// question: "ficar na máquina, nas caixas, nos guarda-roupas" said one
  /// word for both).
  String _cimaObject(CaseDef c, int k) {
    final n = ruleNoun(c, k);
    final where = ptInKinds.contains(c.kinds[k].name) ? 'dentro' : 'em cima';
    return '$where ${contrair('de', artigo(n))} ${objectMark(c.kinds[k], n.$1)}';
  }

  /// "na cadeira", "no trenó": object [k] after "em" joined to its article.
  String _emObject(CaseDef c, int k) {
    final n = ruleNoun(c, k);
    return '${contrair('em', artigo(n))} ${n.$1}';
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073 as amended,
  /// problem 102; TODO 142): "Os gatos também podem ficar na mesa, na
  /// prateleira e no armário." "em", the one word for "on" ("sobre" until
  /// the ChatGPT review of 2026-12-07).
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    // Each object named is a link to its card ([_naObject]).
    return switch (form) {
      ClimbForm.every => 'Os gatos podem ficar em qualquer objeto.',
      // "em qualquer lugar" (owner, 2026-12-09, R17: the cows are no
      // object).
      ClimbForm.except =>
        'Os gatos podem ficar em qualquer lugar, '
            'exceto ${_naObject(c, kinds.single)}.',
      ClimbForm.list =>
        'Os gatos também podem ficar '
            '${joined(<String>[for (final k in kinds) _cimaObject(c, k)], 'e')}.',
    };
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-071 as amended,
  /// problem 102, "Shorter list"; TODO 142), the same in Brazil and
  /// Portugal: "As renas ficam só na Lagoa e no Pasto, nunca no
  /// trenó.", "As renas não entram no Galpão nem na Selaria."
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, emArea(c, a)),
    ];
    // The objects it keeps them off: "na cadeira", "no trenó" (problems
    // 105 and 106).
    final kinds = <String>[
      for (final k in line.kinds) objectIn(c, k, _emObject(c, k)),
    ];
    final never = kinds.isEmpty ? '' : ', nunca ${kinds.join(' nem ')}';
    String say(String who, {required bool one}) {
      final fica = one ? 'fica' : 'ficam';
      if (areas.isEmpty) {
        return '$who nunca $fica ${kinds.join(' nem ')}.';
      }
      if (line.only) {
        return '$who $fica só ${joined(areas, 'e')}$never.';
      }
      // "não entra na Cozinha e nunca fica no trenó": a verb of its own
      // for the objects, so "nunca no trenó" does not read as how one
      // enters the Kitchen (ChatGPT review, 2026-12-07).
      final andNever = kinds.isEmpty
          ? ''
          : ' e nunca $fica ${kinds.join(' nem ')}';
      return '$who não ${one ? 'entra' : 'entram'} '
          '${areas.join(' nem ')}$andNever.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('As renas', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(nomeNaFrase(c.people[p]), one: true),
      ].join(' '),
    };
  }

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    BarredRule.animals => 'Nenhuma rena pode estar aqui.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${nomeNaFrase(c.people[p])} não pode estar aqui.',
    ].join(' '),
  };

  /// [p]'s name at the start of a sentence: "Frosty" in Brazil, "O
  /// Frosty", "A Mãe Natal" in Portugal (ChatGPT + Gemini review,
  /// 2026-12-06: the article was missing there).
  String nomeNaFrase(Person p) => artigoNoNome
      ? '${p.gender == Gender.male ? 'O' : 'A'} ${personName(p)}'
      : personName(p);

  /// "Nenhuma pessoa estava em um quadrado vizinho do de outra, **nem na
  /// diagonal**, e a carteira não estava em um quadrado vizinho do de
  /// ninguém." ("ao lado de ninguém", the word of "beside", until the AI
  /// cross-review of 2026-12-12.) The same
  /// words in the rule and in a hint ([full] adds "nem na diagonal").
  /// "vizinho de", the standard form in Portugal and Brazil (Gemini +
  /// ChatGPT final, 2026-12-07, open rows; "vizinho ao de outro" until
  /// then). The cast and the find named (owner, 2026-12-08, the en-US
  /// book review, "Clearer, game and books": the rule binds the find too;
  /// "Ninguém estava em um quadrado vizinho do de outro" until then).
  String semVizinhos(CaseDef c, Mode mode, {bool full = false}) {
    final (String who, bool fem) = gente(c, mode, const Selector.any(), 1);
    final outro = fem ? 'outra' : 'outro';
    final thing = aCoisa(findOf(c, mode));
    final estava = isPlural(findNoun(findOf(c, mode))) ? 'estavam' : 'estava';
    return '${fem ? 'Nenhuma' : 'Nenhum'} $who estava ${emUm(_quadrado)} '
        'quadrado vizinho do de $outro'
        '${full ? ', **nem na diagonal**' : ''}, e $thing não $estava '
        '${emUm(_quadrado)} quadrado vizinho do de ninguém.';
  }
}
