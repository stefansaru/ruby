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

  /// "une personne", "un chat", "un ami": one of those who make
  /// statements, counted (Christmas "un ami" since 2026-12-01, owner; it
  /// was "un d'entre eux").
  String oneOf(CaseDef c, Mode mode) => c.lost != null
      ? 'un ami'
      : (mode == Mode.cat ? 'un chat' : 'une personne');

  /// « **Le rubis volé.** Exactement une personne est dans sa zone. »
  /// (the English of 2026-12-02; a draft no native speaker has read, TODO
  /// 142).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final f = findEntry(findOf(c, mode));
    final sa = f.noun.plural ? 'leur' : 'sa';
    return frTypo(
      '**${capital(f.noun.theWord)} ${f.what}.** '
      'Exactement ${oneOf(c, mode)} est dans $sa ${term('area', 'zone')}.',
    );
  }

  /// « **Anna** était la seule personne avec le rubis dans la
  /// Bibliothèque. Anna a pris le rubis. » (2026-12-02).
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final who = c.people[c.answerIn(pos)];
    final male = who.gender == Gender.male;
    final taker = personName(who);
    final silent = personName(c.people[c.silent]);
    final area = inAreaPlain(c, c.cells[pos[c.silent]].area);
    final find = findOf(c, mode);
    final f = findEntry(find);
    final only = cats(c, mode)
        ? 'le seul chat'
        : c.lost != null
        ? (male ? 'le seul ami' : 'la seule amie')
        : 'la seule personne';
    final with_ = find.named ? silent : f.noun.theWord;
    return frTypo(
      '**$taker** était $only avec $with_ $area. '
      '$taker ${f.did} ${f.noun.theWord}.',
    );
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, last, answer) = switch (mode) {
      // The English of 2026-12-02 (owner).
      Mode.detective => (
        'suspect',
        'ce qui a été **volé**',
        "La seule personne dans la même zone est le **voleur** : c'est elle "
            "qui l'a pris.",
      ),
      Mode.cat => (
        'chat',
        'la **souris**, ou sur ce qui est caché ou perdu',
        'Le seul chat dans la même zone a **trouvé** ce qui était caché ou '
            'perdu.',
      ),
      Mode.christmas => (
        'ami',
        'ce qui est **perdu**',
        "Le seul ami dans la même zone l'a **trouvé**.",
      ),
    };
    final read =
        '**Lisez.** Chaque $who dit où il était. Toutes les déclarations '
        "sont vraies, sauf si l'enquête dit que l'une d'elles est fausse.";
    final place =
        '**Placez.** Mettez chaque $who sur une case. Il y en a **un** par '
        'ligne et par colonne, jamais deux. Un objet sombre bloque sa case ; '
        'sur un objet clair, on peut se placer.';
    final find =
        "**Trouvez.** Rien n'est dit sur $last : sa place est la case qui "
        'reste. $answer';
    return <String>[read, place, find].map(frTypo).toList();
  }
}

mixin FrHints on WordingBase, FrCommon, FrStatements, FrStory {
  @override
  String hintStepOf(int number, int of) => 'Étape $number sur $of';

  @override
  String get hintLastButton => 'Dernière étape';

  @override
  String get hintPreviousButton => 'Précédent';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      'Pas dans une ligne ou une colonne déjà prise.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      frTypo('Il reste une seule case pour ${piece(c, person, mode)}.');

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      frTypo('Il ne reste que cette case pour ${piece(c, person, mode)}.');

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      frTypo(
        '${because(c, clue, mode, null)} Cette case ne va pas avec cette '
        'déclaration.',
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
        '$there est sur une case voisine de celle-ci, et '
            "${nobodyNear(c, mode, first: false)} n'était sur une case "
            "voisine d'un autre.",
    });
  }

  /// « Mauvaise case : là, elle n'était pas à côté d'une **clôture**. »
  /// (owner, 2026-12-02: one line in every story, the hint's first
  /// reason.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Mauvaise case';
    switch (why.reason) {
      case WrongReason.statement:
        final said = denied(c, why.said!, mode);
        if (said != null) return frTypo('$head : là, $said.');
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
          Clash.touch => '$head : $both se touchent.',
        });
      case WrongReason.walk:
    }
    return '$head.';
  }

  @override
  String hintNotAmong(CaseDef c, int person, Mode mode) => frTypo(
    'Cette case ne fait donc pas partie de celles qui restent pour '
    '${piece(c, person, mode)}.',
  );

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
      final zone = "la ${term('area', 'zone')} ${f.noun.du}${f.noun.word}";
      if (find.named) {
        return frTypo(
          'Un seul chat ${f.did} $it, donc ils sont exactement **deux** dans '
          '$zone.',
        );
      }
      final (String only, String one) = c.lost != null
          ? ('Un seul ami', '**un** ami')
          : mode == Mode.cat
          ? ('Un seul chat', '**un** chat')
          : ('Une seule personne', '**une** personne');
      return frTypo(
        '$only ${f.did} $it, donc $zone contient $it et exactement $one.',
      );
    }
    if (index == noTouchRule) {
      return frTypo(
        "${nobodyNear(c, mode)} n'était sur une case voisine d'un autre.",
      );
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
    return frTypo(
      speaker == null
          ? 'Déclaration : « $text »'
          : '${piece(c, speaker, mode, first: true)} a dit : « $text »',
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
          '${piece(c, s.person!, mode, first: true)} est sur la case '
          '**${square(c, s.placed!)}**, donc la **ligne ${cell.row + 1}** '
          'et la **colonne ${cell.col + 1}** '
          '${two ? 'de cette grille ' : ''}sont prises.',
        );
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' de la grille ${gridName(c, grid)}' : '';
        final line = isRow
            ? 'La **ligne ${index + 1}**'
            : 'La **colonne ${index + 1}**';
        final p = s.person;
        final only = p != null && pieceFem(c, p, mode) ? 'seule' : 'seul';
        return frTypo(
          "$line$where doit contenir quelqu'un, et $only ${named(p)} peut "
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
        final out = s.squaresOut;
        final list = out.map((int x) => '**${square(c, x)}**').join(' et ');
        return frTypo(
          'Toutes les cases qui restent pour ${named(s.person)} sont dans '
          'la même ligne ou la même colonne que '
          '${out.length == 1 ? 'la case' : 'les cases'} $list, donc '
          "personne d'autre ne peut "
          '${out.length == 1 ? 'y être' : 'être sur ces cases'}.',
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
        return frTypo(
          'Exactement une déclaration est fausse : essayez chacune comme '
          'mensonge.',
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
