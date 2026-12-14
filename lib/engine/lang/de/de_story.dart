/// German: the lines of a case that are not statements (the card of the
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
import 'de_names.dart';
import 'de_statements.dart';

mixin DeStory on WordingBase, DeCommon, DeStatements {
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Maus", as the ruby's is "Rubin"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return findEntry(findOf(c, mode)).noun.alone;
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "**Der verlorene Rubin.** Genau eine Person ist in seinem Bereich."
  /// (owner, 2026-12-07: lost, not stolen).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final f = findEntry(findOf(c, mode));
    final n = f.noun;
    final the = capital(deArticle(DeDet.def, DeCase.nom, n.g));
    final who = folk(c, mode);
    final one = who.g == 'f' ? 'eine' : 'ein';
    // "im selben Bereich wie der Rubin": "in seinem Bereich" could be read
    // as the area of the one counted (ChatGPT review and agent,
    // 2026-12-07).
    return '**$the ${f.what}${n.plural ? 'en' : 'e'} ${n.word}.** '
        'Genau $one ${who.one} ist im selben ${term('area', 'Bereich')} wie '
        '${n.said(DeCase.nom, DeDet.def)}.';
  }

  /// "**Ben** hat den Rubin auf dem Teppich in der **Diele** gefunden."
  /// (GEN-075; owner, 2026-12-07: "found"; the object first, then the
  /// area, as the owner's English of 2026-12-06).
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final finder = c.answerIn(pos);
    final at = c.cells[pos[c.silent]];
    final n = findEntry(findOf(c, mode)).noun;
    // "auf einer Luke" when the board has two (GEN-074; owner, 2026-12-13,
    // input/solved_a_hatch.png: as the statements say it).
    final d = at.kind >= 0 && onlyOne(c, at.kind) ? DeDet.def : DeDet.indef;
    final on = at.kind < 0
        ? ''
        : '${dePrepArticle(objectPrep(c, at.kind, mode), d, DeCase.dat, objectNoun(c, at.kind).g)} '
              '${objectNoun(c, at.kind).words(DeCase.dat, d)} ';
    final area = areaNoun(c, at.area);
    return '${piece(c, finder, mode, first: true)} hat '
        '${n.said(DeCase.acc, DeDet.def)} $on${area.prepArticle} '
        '**${areaMark(at.area, area.dat)}** gefunden.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, whos, last, answer) = switch (mode) {
      Mode.detective => (
        'Person',
        'Personen',
        '**Was verloren ist**,',
        // "Die einzige", not "Die eine" (ChatGPT review and agent,
        // 2026-12-07, second round).
        'Die einzige Person im selben Bereich hat es **gefunden**.',
      ),
      Mode.cat => (
        'Katze',
        'Katzen',
        'Die **Maus**, oder was sonst versteckt oder verloren ist,',
        'Die einzige Katze im selben Bereich hat es **gefunden**.',
      ),
      Mode.christmas => (
        'Figur',
        'Figuren',
        'Was **verloren** ist,',
        'Die einzige Figur im selben Bereich hat es **gefunden**.',
      ),
    };
    // Every cast word is feminine since "Figur" (owner, 2026-12-08;
    // "Jeder Freund ... er" until then).
    final read =
        '**Lesen.** Jede $who sagt, wo sie war. Jede Aussage ist wahr, '
        'außer wenn der Fall sagt, dass eine falsch ist.';
    final light = mode == Mode.cat
        ? 'Ein dunkler Gegenstand füllt sein Feld; auf einem hellen kann '
              'eine Katze sein. Katzen gehen nicht ins Wasser.'
        : 'Ein dunkler Gegenstand füllt sein Feld; auf einem hellen kann '
              'man stehen.';
    final place =
        '**Setzen.** Setze jede $who auf ein Feld. **Nie zwei** $whos in '
        'einer Zeile oder einer Spalte. $light';
    final find =
        '**Finden.** $last hat keine eigene Aussage: Suche es auf dem Feld, '
        'das übrig bleibt. $answer';
    return <String>[read, place, find];
  }
}

mixin DeHints on WordingBase, DeCommon, DeStatements, DeStory {
  @override
  String hintStepOf(int number, int of) => 'Schritt $number von $of';

  @override
  String get hintLastButton => 'Letzter Schritt';

  @override
  String get hintPreviousButton => 'Zurück';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCount(int have, int need) => '$have von $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} kann noch auf diesen Feldern '
      'sein.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} war nicht in einer Zeile oder '
      'Spalte, die schon besetzt ist.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      '${capital(pieceFuer(c, person, mode))} bleibt ein Feld übrig.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Nur dieses Feld bleibt ${pieceFuer(c, person, mode)} übrig.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} Dieses Feld passt nicht zu dieser '
      'Aussage.';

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
        '$there ist schon in dieser Zeile, also kann $who nicht hier sein.',
      Clash.column =>
        '$there ist schon in dieser Spalte, also kann $who nicht hier sein.',
      Clash.touch =>
        '$there ist auf einem Nachbarfeld, und nie standen zwei auf '
            'benachbarten Feldern.',
    };
  }

  /// "Falsches Feld: dieses Feld liegt nicht in Zeile 3.", "Falsches Feld:
  /// **Beth** teilt sich Zeile 2 mit **Anna**.", "Falsches Feld." (owner,
  /// 2026-12-02; the square as the subject, tutorial audit B6).
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Falsches Feld';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          // A full sentence after the colon, so with a capital (ChatGPT
          // review and agent, 2026-12-07).
          final not = stripLinks(
            squareClause(
              c,
              said.test,
              true,
              'dieses Feld',
              'diesem Feld',
              'dieses Feldes',
              mode,
            ),
          );
          return '$head: ${capital(not)}.';
        }
        final whose = dePoss(pieceGender(c, person, mode), 'er');
        if (said is Rel) {
          return '$head: Das widerspricht $whose Aussage über '
              '${piece(c, said.other, mode, k: DeCase.acc)}.';
        }
        return '$head: Das widerspricht $whose Aussage.';
      case WrongReason.clash:
        final who = piece(c, person, mode, first: true);
        final other = piece(c, why.other!, mode);
        final n = (why.line ?? 0) + 1;
        // "ist in derselben Zeile wie" ("teilt sich Zeile 2 mit" was a
        // calque; ChatGPT review and agent, 2026-12-07, second round).
        return switch (why.clash!) {
          Clash.row =>
            '$head: $who ist in derselben Zeile wie $other (Zeile $n).',
          Clash.column =>
            '$head: $who ist in derselben Spalte wie $other (Spalte $n).',
          Clash.touch =>
            '$head: $who ist auf einem Nachbarfeld '
                '${pieceVon(c, why.other!, mode)}.',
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
      'Dieses Feld passt nicht: Andere Aussagen schließen es aus.';

  /// "Nur **Frosty** kann noch auf einem **Baumstamm** sein." (R12 a,
  /// owner, 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'und');
    final on = phrase(c, OnKind(kind), mode: mode).rest;
    return 'Nur $who ${people.length == 1 ? 'kann' : 'können'} noch $on '
        'sein.';
  }

  /// "**Spalte 6, Zeile 2** liegt neben einem **Sitz mit Tisch**, also
  /// kann **Anna** nicht dort sein." (GEN-068.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    final sq = '**${square(c, cell)}**';
    final what = squareClause(
      c,
      test,
      !holds,
      'das Feld $sq',
      'dem Feld $sq',
      'des Feldes $sq',
      mode,
    );
    return '${capital(what)}. Deshalb kann ${piece(c, person, mode)} dort '
        'nicht sein.';
  }

  /// What a square is, by test [t] ([neg] denies it), as a clause with the
  /// square as German says it there: [nom] "dieses Feld", [dat] "diesem
  /// Feld", [gen] "dieses Feldes". An object STANDS on a square ("Auf
  /// diesem Feld steht **kein** **Stuhl**"), one SEES from it ("Von diesem
  /// Feld aus sieht man ..."), a row holds an object ("In der **Zeile**
  /// dieses Feldes steht ..."); a square does not "have" them (ChatGPT
  /// review and agent, 2026-12-07). Anything else: "dieses Feld liegt in
  /// der **Küche**".
  String squareClause(
    CaseDef c,
    CellTest t,
    bool neg,
    String nom,
    String dat,
    String gen,
    Mode mode,
  ) {
    final (CellTest inner, bool odd) = unwrap(t);
    final no = neg != odd;
    String thing(int k) {
      if (no && onlyOne(c, k)) {
        return '${aObject(c, k, DeCase.nom)} **nicht**';
      }
      return aObject(c, k, DeCase.nom, neg: no);
    }

    String stands(int k) => objectNoun(c, k).plural ? 'stehen' : 'steht';
    switch (inner) {
      case OnKind(:final int kind):
        return 'auf $dat ${stands(kind)} ${thing(kind)}';
      case Sees(:final int kind):
        final see = '**${term('see', 'sieht')}**';
        if (no && onlyOne(c, kind)) {
          return 'von $dat aus $see man ${aObject(c, kind, DeCase.acc)} '
              '**nicht**';
        }
        return 'von $dat aus $see man '
            '${aObject(c, kind, DeCase.acc, neg: no)}';
      case LineHas(kind: final int k, :final bool row):
        return 'in der **${term('line', row ? 'Zeile' : 'Spalte')}** $gen '
            '${stands(k)} ${thing(k)}';
      default:
        return '$nom '
            '${phrase(c, inner, neg: no, now: true, owner: 'n', mode: mode).main}';
    }
  }

  /// "Auf **Spalte 5, Zeile 2** steht der **Sitz mit Tisch**, und **auf**
  /// ist nicht **neben**." (GEN-047, GEN-068.)
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      'Die Felder ${inAreaPlain(c, area)} gehören zu einem anderen Bereich, '
      'also zählen sie nicht als **neben**.';

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) {
    // "in seinem Bereich" where the statement says "dem runden Teppich"
    // (owner, 2026-12-14: "in its area"; an agent draft).
    if (!several && onlyOne(c, kind)) {
      final g = objectNoun(c, kind).g;
      final its = g == 'f' || g == 'p' ? 'ihrem' : 'seinem';
      return ' in $its ${term('samearea', 'Bereich')}';
    }
    return ' ${term('samearea', 'im selben Bereich')}';
  }

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    final n = objectNoun(c, kind);
    final d = onlyOne(c, kind) ? DeDet.def : DeDet.indef;
    final art = deArticle(d, DeCase.nom, n.g);
    return 'Auf dem Feld **${square(c, cell)}** steht '
        '${art.isEmpty ? '' : '$art '}'
        '**${n.words(DeCase.nom, d)}**. '
        '**Auf** ist nicht **neben**.';
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final g = pieceGender(c, person, mode);
    final it = switch (g) {
      'm' => 'ihn',
      'n' => 'es',
      _ => 'sie',
    };
    return 'Nimm ${piece(c, person, mode, k: DeCase.acc)} von diesem Feld '
        'und setze $it woanders hin.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final n = findEntry(findOf(c, mode)).noun;
      final f = folk(c, mode);
      final one = f.g == 'f' ? 'eine' : 'ein';
      // "im selben Bereich wie der Rubin": "in seinem/ihrem Bereich" could
      // be read as the finder's (ChatGPT review and agent, 2026-12-07,
      // second round), as the card of the silent piece says it.
      return 'Nur $one ${f.one} hat ${n.said(DeCase.acc, DeDet.def)} '
          'gefunden, also ist im selben ${term('area', 'Bereich')} wie '
          '${n.said(DeCase.nom, DeDet.def)} genau **$one** ${f.one}.';
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The rule as the case says it (owner, 2026-12-08; "Nie standen zwei
    // auf benachbarten Feldern." until then).
    if (index == noTouchRule) return noTouchLine(c, mode);
    final what = c.clues[index];
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      return speaker == null
          ? 'Die falsche Aussage ist diese: $text'
          : '${piece(c, speaker, mode, first: true)} hat die falsche Aussage '
                'gemacht: $text';
    }
    return speaker == null
        ? 'Aussage: $text'
        : '${piece(c, speaker, mode, first: true)} hat gesagt: $text';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'jemand' : piece(c, p, mode);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    String ofGrid(int grid) => two ? ' im Raster ${gridName(c, grid)}' : '';
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "muss ... sein", the English "must be on" (owner, 2026-12-08).
        return '${piece(c, s.person!, mode, first: true)} muss auf dem Feld '
            '**${square(c, s.placed!)}** sein, also sind **Zeile '
            '${cell.row + 1}** und **Spalte ${cell.col + 1}** '
            '${two ? 'dort ' : ''}besetzt.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final line = isRow
            ? '**Zeile ${index + 1}**'
            : '**Spalte ${index + 1}**';
        return 'In $line${ofGrid(grid)} muss jemand sein, und nur '
            '${named(s.person)} kann noch dort sein.';
      case Technique.oneFreeSquare:
        final (grid, isRow, index) = s.line!;
        final cell = c.cells[s.square!];
        final line = isRow
            ? '**Zeile ${index + 1}**'
            : '**Spalte ${index + 1}**';
        final across = isRow
            ? '**Spalte ${cell.col + 1}**'
            : '**Zeile ${cell.row + 1}**';
        return 'In $line${ofGrid(grid)} ist nur noch ein Feld frei. Also '
            'steht jemand auf dem Feld **${square(c, s.square!)}**, und '
            'niemand sonst kann in $across${ofGrid(grid)} sein.';
      case Technique.intersection:
        final line = s.line;
        final left =
            'Jedes Feld, das ${pieceFuerOrAnyone(c, s.person, mode)} '
            'übrig ist,';
        if (line != null) {
          final (grid, isRow, index) = line;
          final what = isRow ? 'Zeile' : 'Spalte';
          return '$left liegt in **$what ${index + 1}**${ofGrid(grid)}, also '
              'kann niemand sonst in dieser $what sein.';
        }
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then "Jedes Feld, das
        // für **Anna** übrig ist, teilt mit jedem der Felder ...". Agent
        // draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'mit dem Feld **${square(c, x)}**',
        ], 'und');
        final p = s.person;
        final String lead;
        if (p == null) {
          lead = 'Wo auch immer jemand steht, teilt er';
        } else {
          final g = pieceGender(c, p, mode);
          final er = switch (g) {
            'm' => 'er',
            'n' => 'es',
            _ => 'sie',
          };
          final verb = g == 'p' ? 'teilen' : 'teilt';
          // A thing "ist", not "liegt" (ChatGPT's check, 2026-12-08: "liegt"
          // says the mouse lies down).
          final stands = isThing(c, p) ? (g == 'p' ? 'sind' : 'ist') : 'steht';
          lead = 'Wo auch immer ${piece(c, p, mode)} $stands, $verb $er';
        }
        return '$lead $list eine Zeile oder eine Spalte. Also kann niemand '
            'sonst ${out.length == 1 ? 'dort' : 'auf diesen Feldern'} sein.';
      case Technique.subset:
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          // The first name starts the sentence (R31, 2026-12-09: "der
          // Weihnachtsmann, Comet und Ginger füllen ..." until then).
          final who = joined(<String>[
            for (var i = 0; i < s.group.length; i++)
              piece(c, s.group[i], mode, first: i == 0),
          ], 'und');
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = rows
                ? (n.length == 1 ? 'Zeile' : 'Zeilen')
                : (n.length == 1 ? 'Spalte' : 'Spalten');
            // "die Spalten 1 und 2" (owner, 2026-12-12, the gameplay audit
            // C-45: "füllen Spalten 1 und 2" until then).
            return 'die **$word ${joined(n, 'und')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' und ');
          return '$who belegen $lines${ofGrid(s.lines.first.$1)}, also kann '
              'niemand sonst dort sein.';
        }
        final few = mode == Mode.detective && c.lost == null
            ? 'einige Personen'
            : 'einige';
        // "wie die Gruppe groß ist" ("wie es von ihnen gibt" was awkward;
        // ChatGPT review and agent, 2026-12-07, second round).
        return 'Für $few kommen zusammen nur so viele Zeilen oder Spalten '
            'infrage, wie die Gruppe groß ist. Also kann niemand sonst in '
            'diesen Zeilen oder Spalten sein.';
      case Technique.whatIf:
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return 'Wäre $who auf **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, also kann $who nicht dort sein.';
        }
        // Never "dead end" in what a player reads (owner, 2026-12-02).
        return 'Ein Feld ${pieceFuerOrAnyone(c, s.person, mode)} kann nicht '
            'stimmen, also fällt es weg.';
      case Technique.liarSplit:
        // A plain action (ChatGPT review and agent, 2026-12-07, second
        // round).
        return 'Genau eine Aussage ist falsch. Geh die Aussagen der Reihe '
            'nach durch und nimm jedes Mal an, dass nur diese eine falsch '
            'ist.';
    }
  }

  /// "für **Ben**", or "für jemanden" when nobody is named.
  String pieceFuerOrAnyone(CaseDef c, int? p, Mode mode) =>
      p == null ? 'für jemanden' : pieceFuer(c, p, mode);

  /// What goes wrong at a dead end, verb first after "Wäre ...": "hätte
  /// **Ben** kein Feld mehr".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return 'hätte ${piece(c, dead.person!, mode)} kein Feld mehr';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = c.grids.length > 1
            ? ' im Raster ${gridName(c, grid)}'
            : '';
        return 'könnte niemand in **${isRow ? 'Zeile' : 'Spalte'} '
            '${index + 1}**$where sein';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'und');
        return 'hätten $who nicht genug Zeilen oder Spalten für alle';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'könnte nicht stimmen, was auf der Karte '
              '${pieceVon(c, c.silent, mode)} steht';
        }
        if (i == noTouchRule) return 'wären zwei auf benachbarten Feldern';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'könnte die Aussage nicht stimmen'
            : 'könnte nicht stimmen, was ${piece(c, speaker, mode)} gesagt hat';
    }
  }
}
