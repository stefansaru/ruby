/// French: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books.
library;

import '../../atoms.dart';
import '../../clue.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'fr_names.dart';
import 'fr_statements.dart';

mixin FrStory on WordingBase, FrCommon, FrStatements {
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    if (!isThing(c, p, mode)) return personName(c.people[p]);
    return frTypo(capital(findEntry(findOf(c, mode)).noun.word));
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "une personne", "un chat", "un personnage": one of those who make
  /// statements, counted (Christmas "un personnage" since 2026-12-08,
  /// owner: characters; "un ami" from 2026-12-01, and "un d'entre eux"
  /// before that).
  String oneOf(CaseDef c, Mode mode) => c.lost != null
      ? 'un personnage'
      : (mode == Mode.cat ? 'un chat' : 'une personne');

  /// « **Le rubis perdu.** Il y a exactement une personne dans sa zone. »
  /// (the English of 2026-12-07, owner, problems 109 and 110; « Le rubis
  /// volé » from 2026-12-02; a draft no native speaker has read, TODO
  /// 142).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final f = findEntry(findOf(c, mode));
    final sa = f.noun.plural ? 'leur' : 'sa';
    // "Il y a exactement une personne dans sa zone" (ChatGPT + Gemini
    // (second opinion), 2026-12-06; "Exactement une personne est dans sa
    // zone" until then).
    return frTypo(
      '**${capital(f.noun.theWord)} ${f.what}.** '
      'Il y a exactement ${oneOf(c, mode)} dans $sa ${term('area', 'zone')}.',
    );
  }

  /// « **Anna** était la seule personne dans la **Bibliothèque** avec le
  /// rubis. Anna l'a pris. », « **Cora** était la seule dans l'**Entrée**
  /// avec la souris. Cora l'a trouvée. » (tutorial audit B1, owner
  /// 2026-12-03: the area before the find, and the second sentence ends
  /// on the find's pronoun; until then "la seule personne avec le rubis
  /// dans la Bibliothèque. Anna a pris le rubis.", and with the cats "le
  /// seul chat avec Vera", of a female cat too). A cat is "le seul" or
  /// "la seule" with no noun, one form for both sexes (the sex words
  /// "matou" and "chatte" are for the statements that count by sex).
  /// Draft, TODO 142.
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    // "**Dana** a trouvé le chaton sur le lit dans la **Chambre**."
    // (GEN-075; agent draft of the owner's English of 2026-12-05, TODO
    // 142). Until that day "**Cora** était la seule ... avec la souris.
    // Cora l'a trouvée."
    final taker = personName(c.people[c.answerIn(pos)]);
    final at = c.cells[pos[c.silent]];
    final f = findEntry(findOf(c, mode));
    var on = '';
    if (at.kind >= 0) {
      final inside =
          frInKinds.contains(c.kinds[at.kind].name) ||
          insideVehicle(c, at.kind, mode);
      final prep = inside ? 'dans' : 'sur';
      // "sur une trappe" when the board has two (GEN-074; owner,
      // 2026-12-13, input/solved_a_hatch.png: as the statements say it).
      final o = objectNoun(c, at.kind);
      on = '$prep ${onlyOne(c, at.kind) ? o.theWord : o.aWord} ';
    }
    // The object first, where the thing lay: "a trouvé le rubis sur la
    // chaise dans la Cuisine" (owner, 2026-12-06 (review walkthrough);
    // until then "dans la Cuisine, sur la chaise"; "a pris" until
    // 2026-12-07, problems 109 and 110).
    // "Le **Père Noël** a trouvé ..." (owner, 2026-12-06 (review
    // walkthrough), [frNameArticle]).
    // Two "dans" in a row take a comma: "dans la boîte, dans la Cuisine"
    // (owner, 2026-12-12, the gameplay audit C-40).
    final where = inAreaPlain(c, at.area);
    if (on.startsWith('dans ') && where.startsWith('dans ')) {
      on = '${on.trimRight()}, ';
    }
    return frTypo(
      '${frNameArticle(taker, first: true)}**$taker** ${f.did} '
      '${f.noun.theWord} $on$where.',
    );
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "personne", not "suspect"; "Jamais deux ..."; the find "n'a pas de
    // déclaration propre" (owner, 2026-12-06 (review walkthrough)).
    final (who, whos, they, last, answer) = switch (mode) {
      // The English of 2026-12-07 (owner, problems 109 and 110; « Ce qui
      // a été volé ... est le voleur » from 2026-12-02).
      Mode.detective => (
        'personne',
        'personnes',
        'elle',
        "**Ce qui est perdu** n'a pas de déclaration propre : cherchez-le",
        "La seule personne dans la même zone l'a **trouvé**.",
      ),
      Mode.cat => (
        'chat',
        'chats',
        'il',
        'La **souris**, ou ce qui est caché ou perdu, '
            "n'a pas de déclaration propre : cherchez-la",
        'Le seul chat dans la même zone a **trouvé** ce qui était caché ou '
            'perdu.',
      ),
      Mode.christmas => (
        'personnage',
        'personnages',
        'il',
        "**Ce qui est perdu** n'a pas de déclaration propre : cherchez-le",
        "Le seul personnage dans la même zone l'a **trouvé**.",
      ),
    };
    final read =
        '**Lisez.** Chaque $who dit où $they était. Toutes les déclarations '
        "sont vraies, sauf si l'enquête **indique** que l'une d'elles est fausse.";
    final place =
        '**Placez.** Mettez chaque $who sur une case. **Jamais deux** $whos '
        'dans une même ligne ou une même colonne. Un objet sombre bloque sa '
        'case ; '
        '${mode == Mode.cat ? "un chat peut être sur un objet clair. Les "
                  "chats ne vont pas dans l'eau." : 'sur un objet clair, on peut se '
                  'placer.'}';
    final find = '**Trouvez.** $last sur la case qui reste. $answer';
    return <String>[read, place, find].map(frTypo).toList();
  }
}

mixin FrHints on WordingBase, FrCommon, FrStatements, FrStory {
  @override
  String hintStepOf(int number, int of) => frTypo('Étape $number sur $of');

  @override
  String get hintLastButton => 'Dernière étape';

  @override
  String get hintPreviousButton => 'Précédent';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. Through [frTypo], as the glossary's « **2 sur 2** ».
  @override
  String hintCount(int have, int need) => frTypo('$have sur $need');

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) => frTypo(
    '${piece(c, person, mode, first: true)} peut encore être sur ces cases.',
  );

  @override
  String hintTaken(CaseDef c, int person, Mode mode) => frTypo(
    // « aucune des », the negation over rows and columns both (ChatGPT
    // review, 2026-12-07; « pas dans une ligne ou une colonne » until then).
    "${piece(c, person, mode, first: true)} n'était dans aucune des lignes "
    'ou colonnes déjà prises.',
  );

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      frTypo('Il reste une seule case pour ${piece(c, person, mode)}.');

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      frTypo('Il ne reste que cette case pour ${piece(c, person, mode)}.');

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      // "ne correspond pas à" (ChatGPT + Gemini (second opinion),
      // 2026-12-06; "ne va pas avec" until then).
      frTypo(
        '${because(c, clue, mode, null)} Cette case ne correspond pas à '
        'cette déclaration.',
      );

  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) {
    final who = piece(c, person, mode);
    final there = piece(c, other, mode, first: true);
    return frTypo(switch (clash) {
      Clash.row =>
        '$there est déjà dans cette ligne, donc $who ne peut pas y être.',
      Clash.column =>
        '$there est déjà dans cette colonne, donc $who ne peut pas y être.',
      Clash.touch =>
        // "de celle d'un autre", as the rule line (ChatGPT + Gemini
        // (second opinion), 2026-12-06).
        '$there est sur une case voisine de celle-ci, et '
            "${nobodyNear(c, mode, first: false)} n'était sur une case "
            "voisine de celle d'un autre.",
    });
  }

  /// « Mauvaise case : cette case n'est pas à côté d'une **clôture**. »
  /// (owner, 2026-12-02: one line in every story, the hint's first
  /// reason.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Mauvaise case';
    switch (why.reason) {
      case WrongReason.statement:
        // « Mauvaise case : cette case n'est pas dans la ligne 3. »: the
        // square is the subject, in the present (tutorial audit B6, owner
        // 2026-12-03; until then « là, elle n'était pas dans la ligne 3 »).
        final said = why.said!;
        if (said is Is) {
          // The count denied (ChatGPT + Gemini (second opinion),
          // 2026-12-06; "cette case n'a pas de table sur exactement 1 côté"
          // until then).
          if (notExactSides(said.test, denied: true) case (
            final int k,
            final int n,
          )) {
            return frTypo(
              stripLinks(
                '$head : le nombre de côtés de cette case où il y a '
                "${aObject(c, k)} n'est **pas** exactement de **$n**.",
              ),
            );
          }
          // Said from the square (2026-12-07, open rows).
          if (seesOf(said.test, denied: true) case (
            final int k,
            final bool no,
          )) {
            return frTypo(
              stripLinks('$head : depuis cette case, ${oneSees(c, k, no)}.'),
            );
          }
          final not = stripLinks(
            phrase(c, said.test, neg: FrNeg.pas, now: true, mode: mode),
          );
          return frTypo('$head : cette case $not.');
        }
        // A statement about others too ("seul", "le seul", "sous Bea") has
        // no plain opposite: whose statement it breaks (2026-12-02, TODO
        // 186).
        final what = why.said;
        if (what is Rel) {
          return frTypo(
            '$head : cela contredit sa déclaration sur '
            '${piece(c, what.other, mode)}.',
          );
        }
        return frTypo('$head : cela contredit sa déclaration.');
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} et ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return frTypo(switch (why.clash!) {
          Clash.row => '$head : $both sont dans la ligne $n.',
          Clash.column => '$head : $both sont dans la colonne $n.',
          // The word of the rule against touching (ChatGPT + Gemini review,
          // 2026-12-06; "se touchent" until then).
          Clash.touch => '$head : $both sont sur des cases voisines.',
        });
      case WrongReason.walk:
    }
    // Just the head since the owner's ruling of 2026-12-08 (input/3): the
    // lightbulb beside the checklist adds a statement and does not show
    // why; "Wrong square: the hint shows why." earlier that day.
    return '$head.';
  }

  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      frTypo("Cette case ne convient pas : d'autres déclarations l'excluent.");

  /// « Il n'y a plus que **Frosty** qui puisse être sur une **bûche**. »
  /// (R12 a, owner, 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'et');
    final be = phrase(c, OnKind(kind), infinitive: true, mode: mode);
    return frTypo(
      "Il n'y a plus ${frQue(who.replaceAll('**', ''))}$who qui "
      '${people.length == 1 ? 'puisse' : 'puissent'} $be.',
    );
  }

  /// « La case **colonne 6, ligne 2** est à côté d'une ..., donc **Anna**
  /// ne peut pas y être. » (GEN-068, 2026-12-04; agent draft.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    // The count denied (ChatGPT + Gemini (second opinion), 2026-12-06;
    // "La case X n'a pas la table sur exactement 1 côté, donc" until then).
    if (notExactSides(test, denied: !holds) case (final int k, final int n)) {
      return frTypo(
        'Le nombre de ${term('sides', 'côtés')} de la case '
        '**${square(c, cell)}** où se trouve ${aObject(c, k)} '
        "n'est **pas** exactement de **$n**. "
        '${piece(c, person, mode, first: true)} ne peut donc pas y être.',
      );
    }
    // Said from the square (2026-12-07, open rows).
    if (seesOf(test, denied: !holds) case (final int k, final bool no)) {
      return frTypo(
        'Depuis la case **${square(c, cell)}**, ${oneSees(c, k, no)}, donc '
        '${piece(c, person, mode)} ne peut pas y être.',
      );
    }
    final what = phrase(
      c,
      test,
      neg: holds ? FrNeg.none : FrNeg.pas,
      now: true,
      mode: mode,
    );
    return frTypo(
      'La case **${square(c, cell)}** $what, donc '
      '${piece(c, person, mode)} ne peut pas y être.',
    );
  }

  /// « La **chaise** est sur la case **colonne 5, ligne 2** : être dessus
  /// n'est pas être à côté. » (GEN-068, 2026-12-04; agent draft; the
  /// object first since 2026-12-09, owner, R42: « La case ... est sur la
  /// chaise » until then.)
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) => frTypo(
    'Les cases ${inAreaPlain(c, area)} sont dans une autre zone : elles ne '
    'comptent pas comme **à côté**.',
  );

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) =>
      !several && onlyOne(c, kind)
      // « dans sa zone » where the statement says « le tapis » (owner,
      // 2026-12-14: "in its area"; an agent draft).
      ? ', dans sa ${term('samearea', 'zone')}'
      : ', ${term('samearea', 'dans la même zone')}';

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    final n = objectNoun(c, kind);
    // « dedans » for the bathtub and the kinds one is in, as the statements
    // say « dans » (owner, 2026-12-07, problem 118; agent, on the ChatGPT
    // review of 2026-12-07).
    final on =
        frInKinds.contains(c.kinds[kind].name) || insideVehicle(c, kind, mode)
        ? 'dedans'
        : 'dessus';
    return frTypo(
      // "Une **trappe**" when the case has two (owner, 2026-12-13).
      '${onlyOne(c, kind) ? capital(n.le) : '${capital(n.un)} '}**${n.word}** ${n.plural ? 'sont' : 'est'} sur la case **${square(c, cell)}** : '
      "être **$on** n'est pas être **à côté**.",
    );
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final plural =
        isThing(c, person, mode) && findEntry(findOf(c, mode)).noun.plural;
    final la = plural ? 'les' : (pieceFem(c, person, mode) ? 'la' : 'le');
    return frTypo(
      'Retirez ${piece(c, person, mode)} de cette case et placez-$la '
      'ailleurs.',
    );
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "La zone du rubis", not "cette zone": said also when the area is
      // not yet one the grid can light (2026-12-02, TODO 186).
      final f = findEntry(find);
      final it = f.noun.theWord;
      // The mouse as the other finds since 2026-12-03 (tutorial audit B1;
      // until then "ils sont exactement deux dans la zone de la souris").
      final (String only, String one) = c.lost != null
          ? ('Un seul personnage', '**un** personnage')
          : mode == Mode.cat
          ? ('Un seul chat', '**un** chat')
          : ('Une seule personne', '**une** personne');
      // The thing said twice, not three times (ChatGPT + Gemini (second
      // opinion), 2026-12-06; until then "..., donc la zone du rubis
      // contient le rubis et exactement une personne").
      return frTypo(
        '$only ${f.did} $it. Il y a donc exactement $one dans la même '
        "${term('area', 'zone')} ${frQue(it)}$it.",
      );
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    if (index == noTouchRule) {
      // The rule as the case says it (owner, 2026-12-08, the en-US book
      // review; "Aucun n'était sur une case voisine de celle d'un autre."
      // until then).
      return frTypo(noTouchLine(c, mode));
    }
    final what = c.clues[index];
    // The statement keeps its links: a hint's words open the glossary as
    // a card's do (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      return frTypo(
        'La fausse déclaration est celle '
        '${speaker == null ? "de quelqu'un" : pieceDe(c, speaker, mode)} : '
        '« $text »',
      );
    }
    // "La déclaration d'Anna dit" (ChatGPT + Gemini (second opinion),
    // 2026-12-06): the card speaks of Anna as "Elle", so "Anna a dit :
    // « Elle ... »", the form until then, had her speak of somebody else.
    return frTypo(
      speaker == null
          ? 'Déclaration : « $text »'
          : 'La déclaration ${pieceDe(c, speaker, mode)} dit : « $text »',
    );
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? "quelqu'un" : piece(c, p, mode);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        return frTypo(
          // « doit être », the English "must be on" (owner, 2026-12-08).
          '${piece(c, s.person!, mode, first: true)} doit être sur la case '
          '**${square(c, s.placed!)}**, donc la **ligne ${cell.row + 1}** '
          'et la **colonne ${cell.col + 1}** '
          '${two ? 'de cette grille ' : ''}sont prises.',
        );
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' de la grille ${gridName(c, grid)}' : '';
        final line = isRow
            ? 'la **ligne ${index + 1}**'
            : 'la **colonne ${index + 1}**';
        final p = s.person;
        final only = p != null && pieceFem(c, p, mode) ? 'seule' : 'seul';
        // "Il faut quelqu'un dans ..." (ChatGPT and Gemini, 2026-12-07: "doit
        // contenir quelqu'un" read stiffly).
        return frTypo(
          "Il faut quelqu'un dans $line$where, et $only ${named(p)} peut "
          'encore y être.',
        );
      case Technique.oneFreeSquare:
        // Agent draft (2026-12-02), not read by a native speaker.
        final (grid, isRow, index) = s.line!;
        final where = two ? ' de la grille ${gridName(c, grid)}' : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? 'La **ligne ${index + 1}**'
            : 'La **colonne ${index + 1}**';
        final across = isRow
            ? '**colonne ${cell.col + 1}**'
            : '**ligne ${cell.row + 1}**';
        return frTypo(
          "$line$where n'a plus qu'une case libre, donc quelqu'un est sur la "
          'case **${square(c, s.square!)}**, et personne '
          "d'autre ne peut être dans la $across"
          "${two ? ' de cette grille' : ''}.",
        );
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' de la grille ${gridName(c, grid)}' : '';
          final what = isRow ? 'ligne' : 'colonne';
          return frTypo(
            'Toutes les cases qui restent pour ${named(s.person)} sont dans '
            "la **$what ${index + 1}**$where, donc personne d'autre ne peut "
            'être dans cette $what.',
          );
        }
        // Each square left has a row or a column in common with each square
        // named, said as two tests (ChatGPT + Gemini (second opinion),
        // 2026-12-06; until then "sont dans la même ligne ou la même colonne
        // que les cases ..., donc personne d'autre ne peut être sur ces
        // cases"). One square: "avec la case X ... y être" (agent).
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then « Chacune des
        // cases qui restent pour **Anna** a une ligne ou une colonne en
        // commun avec chacune de ces cases ». Agent draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'avec la case **${square(c, x)}**',
        ], 'et');
        final many = out.length == 2 ? 'deux ' : '';
        final p = s.person;
        final String lead;
        if (p == null) {
          lead = "Où que se trouve quelqu'un, il partage";
        } else {
          final plural =
              isThing(c, p, mode) && findEntry(findOf(c, mode)).noun.plural;
          final fem = pieceFem(c, p, mode);
          final il = fem ? 'elle' : 'il';
          lead = plural
              ? 'Où que se trouvent ${piece(c, p, mode)}, ${il}s partagent'
              : 'Où que se trouve ${piece(c, p, mode)}, $il partage';
        }
        return frTypo(
          '$lead une ligne ou une colonne $list. '
          "Personne d'autre ne peut donc "
          '${out.length == 1 ? 'y être' : 'être sur ces ${many}cases'}.',
        );
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group)
              piece(c, q, mode, first: q == s.group.first),
          ], 'et');
          // "la **ligne 4**", "les **lignes 4, 5 et 6**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = rows ? 'ligne' : 'colonne';
            return n.length == 1
                ? 'la **$word ${n.first}**'
                : 'les **${word}s ${joined(n, 'et')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two
              ? ' de la grille ${gridName(c, s.lines.first.$1)}'
              : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' et ');
          // The simpler sentence (owner ruling 2026-12-02).
          return frTypo(
            "$who occupent $lines$where, donc personne d'autre ne peut y "
            'être.',
          );
        }
        return frTypo(
          'Quelques-uns ne peuvent être que dans un petit nombre de lignes '
          "ou de colonnes : il y en a juste autant qu'eux. Personne "
          "d'autre ne peut donc être dans ces lignes ou ces colonnes.",
        );
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return frTypo(
            'Si $who était sur la case **${square(c, out.first)}**, '
            '${_deadEnd(c, dead, mode)}, donc $who ne peut pas y être.',
          );
        }
        return frTypo(
          'Une des cases possibles pour ${named(s.person)} ne peut pas '
          'convenir, donc elle est éliminée.',
        );
      case Technique.liarSplit:
        // The rule first, then what to try, as the English "Exactly one
        // statement is false: try each one as the lie." (Gemini + agent,
        // 2026-12-07, open rows; "Il y a exactement une déclaration
        // fausse. Prenez les déclarations une par une ..." since 2026-12-06,
        // "essayez chacune à tour de rôle comme la fausse" before).
        return frTypo(
          'Une seule déclaration est fausse : supposez à tour de rôle que '
          'chacune est fausse.',
        );
    }
  }

  /// What goes wrong at a dead end: "**Ben** n'aurait plus aucune case".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return "${piece(c, dead.person!, mode)} n'aurait plus aucune case";
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? ' de la grille ${gridName(c, grid)}' : '';
        return 'personne ne pourrait être dans la '
            '**${isRow ? 'ligne' : 'colonne'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'et');
        final all = dead.group.every((int q) => pieceFem(c, q, mode))
            ? 'elles toutes'
            : 'eux tous';
        return "$who n'auraient pas assez de lignes ou de colonnes pour "
            '$all';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'ce que dit la carte ${pieceDe(c, c.silent, mode)} serait '
              'faux';
        }
        if (i == noTouchRule) return 'deux seraient sur des cases voisines';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'la déclaration serait fausse'
            : "ce qu'a dit ${piece(c, speaker, mode)} serait faux";
    }
  }
}
