/// Italian: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books. Agent draft of 2026-12-07 (TODO 142).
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
import 'it_names.dart';
import 'it_statements.dart';

mixin ItStory on WordingBase, ItNames, ItCommon {
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Topo", as the ruby's is "Rubino"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return capital(findWords(findOf(c, mode)).noun.word);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "una persona", "un gatto", "un personaggio": exactly one of those who
  /// make statements (owner, 2026-12-08: characters; "un amico" until then).
  String oneOfThem(ItCast cast) => switch (cast) {
    ItCast.people => 'una persona',
    ItCast.cats => 'un gatto',
    ItCast.christmas => 'un personaggio',
  };

  /// "**Il rubino perso.** Esattamente una persona è nella sua zona."
  /// (owner, 2026-12-07, problems 109 and 110: lost and found, never a
  /// theft).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final f = findWords(findOf(c, mode));
    // "Il campanellino perso del collare", not "... del collare perso",
    // which reads as a lost collar (as the Spanish review found).
    final w = f.noun.word;
    final cut = w.indexOf(' del ');
    final named = cut > 0 && w.startsWith('campanell')
        ? '${w.substring(0, cut)} ${f.what}${w.substring(cut)}'
        : '$w ${f.what}';
    return '**${capital(f.noun.art)}$named.** '
        "Nella sua ${term('area', 'zona')} c'è esattamente "
        '${oneOfThem(castOf(c, mode))}.';
  }

  /// "**Dana** ha trovato il gattino sul letto nella **Camera**."
  /// (GEN-075; the owner's English of 2026-12-05, the object first since
  /// 2026-12-06, "found" since 2026-12-07.)
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final finder = personName(c.people[c.answerIn(pos)]);
    final at = c.cells[pos[c.silent]];
    final f = findWords(findOf(c, mode));
    var on = '';
    if (at.kind >= 0) {
      final o = objectOf(c, at.kind);
      // "su una botola" when the board has two (GEN-074; owner,
      // 2026-12-13, input/solved_a_hatch.png: as the statements say it).
      final one = onlyOne(c, at.kind);
      final p = onWord(c, at.kind, mode);
      on = '${one ? o.withPre(p) : '$p ${o.withUn}'} ';
    }
    return '**$finder** ${f.didIt} $on${inArea(c, at.area)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, whos, last) = switch (mode) {
      // The owner's English of 2026-12-07 (problems 109 and 110).
      Mode.detective => (
        'persona',
        'persone',
        // The whole "What is lost" bold, as the English (ChatGPT review,
        // 2026-12-07, second round).
        '**Ciò che è stato perso** non ha una propria dichiarazione: cercalo '
            "nella casella che resta. L'unica persona nella stessa zona "
            "l'ha **trovato**.",
      ),
      Mode.cat => (
        'gatto',
        'gatti',
        'Il **topo**, o ciò che è nascosto o perso, non ha una propria '
            "dichiarazione: cercalo nella casella che resta. L'unico "
            "gatto nella stessa zona l'ha **trovato**.",
      ),
      Mode.christmas => (
        'personaggio',
        'personaggi',
        'Ciò che è stato **perso** non ha una propria dichiarazione: cercalo '
            "nella casella che resta. L'unico personaggio nella stessa zona "
            "l'ha **trovato**.",
      ),
    };
    final read =
        '**Leggi.** Ogni $who dice dove si trovava. Tutte le '
        'dichiarazioni sono vere, a meno che il caso dica che una è falsa.';
    final place =
        '**Posiziona.** Metti ogni $who in una casella. **Mai due** $whos '
        'nella stessa riga o colonna. Un oggetto scuro blocca la sua '
        '${mode == Mode.cat ? 'casella; un gatto può stare su uno chiaro. '
                  'I gatti non entrano in acqua.' : 'casella; su uno chiaro '
                  'si può stare.'}';
    return <String>[read, place, '**Trova.** $last'];
  }
}

mixin ItHints on WordingBase, ItNames, ItCommon, ItStatements, ItStory {
  @override
  String hintStepOf(int number, int of) => 'Passo $number di $of';

  @override
  String get hintLastButton => 'Ultimo passo';

  @override
  String get hintPreviousButton => 'Indietro';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCount(int have, int need) => '$have di $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. "in" a square, as the glossary's door cards.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} può ancora essere in queste '
      'caselle.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      // "in nessuna delle righe o colonne": "già occupate" said of both
      // (ChatGPT review, 2026-12-07, second round).
      '${piece(c, person, mode, first: true)} non era in nessuna delle '
      'righe o colonne già occupate.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'Resta una casella ${piece(c, person, mode, prep: 'per')}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Resta solo questa casella ${piece(c, person, mode, prep: 'per')}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} Questa casella non corrisponde a '
      'quella dichiarazione.';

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
    return switch (clash) {
      Clash.row =>
        '$there è già in questa riga, quindi $who non può stare qui.',
      Clash.column =>
        '$there è già in questa colonna, quindi $who non può stare qui.',
      Clash.touch =>
        '$there è in una casella adiacente a questa, e '
            '${_lower(noTouching(castOf(c, mode)))}.',
    };
  }

  String _lower(String s) => s[0].toLowerCase() + s.substring(1);

  /// "Casella sbagliata: questa casella non è nella riga 3." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason; the
  /// square as the subject, in the present, since 2026-12-03, tutorial
  /// audit B6.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Casella sbagliata';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          // The count of sides denied (2026-12-08, the Italian
          // walkthrough, IT3).
          if (notExactSides(said.test, denied: true) case (
            final int k,
            final int n,
          )) {
            return stripLinks(
              '$head: in questa casella, ${notExactly(c, k, n, now: true)}.',
            );
          }
          final seen = _seeing(c, said.test, true);
          if (seen != null) return '$head: da qui ${stripLinks(seen)}.';
          final not = stripLinks(
            squareSays(
              c,
              said.test,
              neg: true,
              mode: mode,
              subject: 'questa casella',
              inside: 'in questa casella',
              of: 'di questa casella',
            ),
          );
          return '$head: $not.';
        }
        // A statement about others too ("da sola", "l'unica", "sotto
        // Bea") has no plain opposite: whose statement it breaks
        // (2026-12-02, TODO 186).
        final what = why.said;
        if (what is Rel) {
          return '$head: contraddice la sua dichiarazione su '
              '${piece(c, what.other, mode)}.';
        }
        return '$head: contraddice la sua dichiarazione.';
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} e ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both sono nella riga $n.',
          Clash.column => '$head: $both sono nella colonna $n.',
          Clash.touch => '$head: $both sono in caselle adiacenti.',
        };
      case WrongReason.walk:
    }
    // Just the head since the owner's ruling of 2026-12-08 (input/3): the
    // lightbulb beside the checklist adds a statement and does not show
    // why; "Wrong square: the hint shows why." earlier that day.
    return '$head.';
  }

  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      'Questa casella non va bene: altre dichiarazioni la escludono.';

  /// "Solo **Frosty** può ancora stare su un **tronco**." (R12 a, owner,
  /// 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'e');
    final was = phrase(c, OnKind(kind), mode: mode);
    final on = was.substring(was.indexOf(' ') + 1);
    return 'Solo $who ${people.length == 1 ? 'può' : 'possono'} ancora '
        'stare $on.';
  }

  /// "La casella **colonna 6, riga 2** è accanto a ..., quindi **Anna**
  /// non può stare lì." (GEN-068, 2026-12-04.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    // The count of sides denied (2026-12-08, the Italian walkthrough, IT3).
    if (notExactSides(test, denied: !holds) case (final int k, final int n)) {
      return 'Nella casella **${square(c, cell)}**, '
          '${notExactly(c, k, n, now: true)}, quindi '
          '${piece(c, person, mode)} non può stare lì.';
    }
    final seen = _seeing(c, test, !holds);
    if (seen != null) {
      return 'Dalla casella **${square(c, cell)}** $seen, quindi '
          '${piece(c, person, mode)} non può stare lì.';
    }
    final sq = '**${square(c, cell)}**';
    final what = squareSays(
      c,
      test,
      neg: !holds,
      mode: mode,
      subject: 'La casella $sq',
      inside: 'Nella casella $sq',
      of: 'della casella $sq',
    );
    return '${cap(what)}, quindi ${piece(c, person, mode)} non può stare lì.';
  }

  /// "si **vede** una **fontana**", "**non** si vede nessuna
  /// **fontana**": what a square sees, said from it. Null for a test that
  /// is not about seeing.
  String? _seeing(CaseDef c, CellTest test, bool neg) {
    var t = test;
    var no = neg;
    while (t is Not) {
      no = !no;
      t = t.inner;
    }
    if (t is! Sees) return null;
    return '${no ? '**non** ' : ''}si **${term('see', 'vede')}** '
        '${aObject(c, t.kind, denied: no, bare: true)}';
  }

  /// "La casella **colonna 5, riga 2** ha il **divano**: stare **sul**
  /// divano non è stare **accanto al** divano." (GEN-068, 2026-12-04.)
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      "Le caselle ${inArea(c, area)} sono in un'altra zona, quindi non "
      'contano come **accanto**.';

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) =>
      !several && onlyOne(c, kind)
      // "nella sua zona" where the statement says "il tappeto" (owner,
      // 2026-12-14: "in its area"; an agent draft).
      ? ', nella sua ${term('samearea', 'zona')}'
      : ', ${term('samearea', 'nella stessa zona')}';

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    final n = objectOf(c, kind);
    // "Nella casella ... c'è la **sedia**: stare **sulla** sedia non è
    // stare **accanto** alla sedia." (ChatGPT review, 2026-12-07.)
    final onPre = n.pre(onWord(c, kind, mode)).trim();
    final besidePre = n.pre('a');
    // "c'è una **botola**" when the case has two (owner, 2026-12-13).
    final art = onlyOne(c, kind) ? n.art : n.un;
    return "Nella casella **${square(c, cell)}** c'è $art**${n.word}**: "
        'stare **$onPre**${onPre.endsWith("'") ? '' : ' '}${n.word} non è '
        'stare **accanto** $besidePre${n.word}.';
  }

  /// "Togli **Cora** da questa casella e mettila altrove."; a thing has its
  /// article and the pronoun of its noun: "Togli il **collare** ... e
  /// mettilo altrove."
  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final noun = findWords(findOf(c, mode)).noun;
    final fem = who.isSilent ? noun.fem : who.gender == Gender.female;
    return 'Togli ${piece(c, person, mode)} da questa casella e '
        'metti${fem ? 'la' : 'lo'} altrove.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "La zona del rubino", not "quella zona": said also when the area is
      // not yet one the grid can light (2026-12-02, TODO 186).
      final f = findWords(find);
      final zone = "nella ${term('area', 'zona')} ${f.noun.withPre('di')}";
      final (one, counted) = switch (castOf(c, mode)) {
        ItCast.people => ('Solo una persona', '**una** persona'),
        ItCast.cats => ('Solo un gatto', '**un** gatto'),
        ItCast.christmas => ('Solo un personaggio', '**un** personaggio'),
      };
      // ChatGPT review, 2026-12-07: the thing not named twice.
      return "$one ${f.didIt}, quindi $zone c'è esattamente $counted.";
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The diagonal said, as on the rule line: "adiacente" alone may be read
    // as sharing a side (ChatGPT review, 2026-12-07, second round).
    // The rule line itself since 2026-12-08 (owner, the en-US book review).
    if (index == noTouchRule) return noTouchLine(c, mode);
    final what = c.clues[index];
    // The statement keeps its links, as in English (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'di qualcuno'
          : piece(c, speaker, mode, prep: 'di');
      return 'La dichiarazione falsa è quella $whose: ${quoted(text)}';
    }
    // "Dichiarazione generale:", the glossary's and lesson 9's name.
    return speaker == null
        ? 'Dichiarazione generale: ${quoted(text)}'
        // "Dichiarazione di **Anna**:": after "ha detto" a statement in the
        // third person read as about somebody else (ChatGPT review,
        // 2026-12-07).
        : 'Dichiarazione ${piece(c, speaker, mode, prep: 'di')}: '
              '${quoted(text)}';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'qualcuno' : piece(c, p, mode);
    String forOne(int? p) =>
        p == null ? 'qualcuno' : piece(c, p, mode, prep: 'per');
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "deve essere", the English "must be on" (owner, 2026-12-08).
        return '${piece(c, s.person!, mode, first: true)} deve essere nella casella '
            '**${square(c, s.placed!)}**, quindi la '
            '**riga ${cell.row + 1}** e la **colonna ${cell.col + 1}** '
            '${two ? 'di quella griglia ' : ''}sono occupate.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' della griglia ${gridName(c, grid)}' : '';
        final line = isRow
            ? '**riga ${index + 1}**'
            : '**colonna ${index + 1}**';
        return 'Nella $line$where ci deve essere qualcuno, e ormai solo '
            '${named(s.person)} può stare lì.';
      case Technique.oneFreeSquare:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' della griglia ${gridName(c, grid)}' : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? '**riga ${index + 1}**'
            : '**colonna ${index + 1}**';
        final across = isRow
            ? '**colonna ${cell.col + 1}**'
            : '**riga ${cell.row + 1}**';
        return 'Nella $line$where resta una sola casella libera, quindi '
            'qualcuno è nella casella **${square(c, s.square!)}**, e nessun altro '
            'può stare nella $across${two ? ' di quella griglia' : ''}.';
      case Technique.intersection:
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' della griglia ${gridName(c, grid)}' : '';
          final what = isRow ? 'riga' : 'colonna';
          return 'Tutte le caselle che restano ${forOne(s.person)} sono '
              'nella **$what ${index + 1}**$where, quindi nessun altro può '
              'stare in quella $what.';
        }
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then "Ogni casella
        // che resta per **Anna** è nella stessa riga o colonna di ciascuna
        // delle caselle ...". Agent draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'con la casella **${square(c, x)}**',
        ], 'e');
        final p = s.person;
        final where = p != null && p == c.silent
            ? 'Ovunque si trovi ${named(p)}'
            : 'Ovunque stia ${named(p)}';
        return '$where, condivide una riga o una colonna $list. Quindi '
            'nessun altro può stare '
            '${out.length == 1 ? 'lì' : 'in quelle caselle'}.';
      case Technique.subset:
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group)
              piece(c, q, mode, first: q == s.group.first),
          ], 'e');
          // "la **riga 4**", "le **righe 4, 5 e 6**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            if (n.length == 1) {
              return 'la **${rows ? 'riga' : 'colonna'} ${n.first}**';
            }
            return 'le **${rows ? 'righe' : 'colonne'} ${joined(n, 'e')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two
              ? ' della griglia ${gridName(c, s.lines.first.$1)}'
              : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' e ');
          return '$who occupano $lines$where, quindi nessun altro può stare '
              'lì.';
        }
        // "quanti/quante" agrees with the group counted (ChatGPT review,
        // 2026-12-08: "quanti sono i personaggi"; "quante" in every story
        // until then).
        final (some, the, many) = switch (castOf(c, mode)) {
          ItCast.people => ('alcune persone', 'le persone', 'quante'),
          ItCast.cats => ('alcuni gatti', 'i gatti', 'quanti'),
          ItCast.christmas => ('alcuni personaggi', 'i personaggi', 'quanti'),
        };
        // Rows and columns told apart: one counts one or the other, never
        // a mix (ChatGPT review, 2026-12-07, second round).
        return 'Se $some possono stare solo in tante righe $many sono '
            '$the del gruppo, nessun altro può stare in quelle righe. Lo '
            'stesso vale per le colonne.';
      case Technique.whatIf:
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return 'Se $who fosse nella casella **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, quindi $who non può stare lì.';
        }
        final who = s.person == null
            ? 'Qualcuno'
            : piece(c, s.person!, mode, first: true);
        return '$who non può stare in una delle caselle che gli restavano, '
            'quindi quella casella è esclusa.';
      case Technique.liarSplit:
        return 'Esattamente una dichiarazione è falsa. Prova con una '
            "dichiarazione alla volta: supponi che sia l'unica bugia.";
    }
  }

  /// What goes wrong at a dead end: "**Ben** resterebbe senza casella".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return '${piece(c, dead.person!, mode)} resterebbe senza casella';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? ' della griglia ${gridName(c, grid)}' : '';
        return 'nessuno potrebbe stare nella '
            '**${isRow ? 'riga' : 'colonna'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'e');
        return '$who non avrebbero abbastanza righe o colonne';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'quello che dice la scheda '
              '${piece(c, c.silent, mode, prep: 'di')} non potrebbe essere '
              'vero';
        }
        if (i == noTouchRule) return 'due sarebbero in caselle adiacenti';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'la dichiarazione non potrebbe essere vera'
            : 'quello che ha detto ${piece(c, speaker, mode)} non potrebbe '
                  'essere vero';
    }
  }
}
