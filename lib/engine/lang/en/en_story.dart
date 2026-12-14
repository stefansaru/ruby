/// English: the lines of a case that are not statements (the card of the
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
import 'en_statements.dart';

mixin EnStory on WordingBase, EnCommon {
  /// "hidden", "lost": what happened to [find]. The English words are the
  /// find's own ([Find.what]); another language keeps a table by
  /// [Find.key], agreed with its noun.
  String findWhat(Find find) => find.what;

  /// "found": what the one who shares its area did with [find] (in every
  /// mode since 2026-12-07; the detective "took" until then).
  String findDid(Find find) => find.did;

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Mouse", as the ruby's is "Ruby"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return capital(findName(findOf(c, mode)));
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "**The lost ruby.** Exactly one person is in its area." (owner,
  /// 2026-12-07, problems 109 and 110; "The stolen ruby." from 2026-12-02,
  /// and until then a victim's card said who was alone with her).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    return '**The ${findWhat(find)} ${findName(find)}.** '
        'Exactly one ${one(c, mode)} is in its ${term('area', 'area')}.';
  }

  /// "**Dana** found the kitten on the bed in the **Bedroom**.", "**Ben**
  /// found the ruby on the rug in the **Hall**." (owner, 2026-12-07; "took
  /// the ruby from the rug" until then): who, the find, the
  /// object on the find's square when there is one, and its area (GEN-075;
  /// owner, 2026-12-05, problem 95: "Instead of "Dana was the only ..."
  /// Write simply "Dana found the kitten in the bedroom""). "on the
  /// **Terrace**" for an area one is on ([enOnAreas]). Until that day
  /// "**Cora** was the only cat in the **Hall** with the mouse. Cora found
  /// it." (tutorial audit B1, owner 2026-12-03).
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final taker = personName(c.people[c.answerIn(pos)]);
    final at = c.cells[pos[c.silent]];
    final find = findOf(c, mode);
    // The object first, as where the thing lay: "found the kitten on the
    // bed in the Bedroom" (owner, 2026-12-06 (review walkthrough); until
    // then "in the Kitchen, on the chair").
    // "on a hatch" when the board has two hatches, as the statements say
    // (GEN-074; owner, 2026-12-13, input/solved_a_hatch.png).
    final on = at.kind < 0
        ? ''
        : '${objectPrep(c, at.kind, mode)} '
              '${theOrA(c, at.kind)} ${objectName(c, at.kind)} ';
    return '**$taker** ${findDid(find)} the ${findName(find)} '
        '$on${areaPrep(c, at.area)} ${theArea(c, at.area)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "person", not "suspect", a crime word; "Never two ... in one row or
    // one column", as a grid may have an empty column; the find "has no
    // statement of its own" (statements about everyone count it) (owner,
    // 2026-12-06 (review walkthrough)).
    final (who, whos, last, answer) = switch (mode) {
      // The owner's words of 2026-12-07 (problems 109 and 110; "What was
      // stolen ... is the thief: they took it." from 2026-12-02).
      Mode.detective => (
        'person',
        'people',
        '**What is lost**',
        'The one person in the same area **found** it.',
      ),
      Mode.cat => (
        'cat',
        'cats',
        'The **mouse**, or whatever else is hidden or lost,',
        'The one cat in the same area **found** it.',
      ),
      Mode.christmas => (
        'character',
        'characters',
        'What is **lost**',
        'The one character in the same area **found** it.',
      ),
    };
    final read =
        '**Read.** Every $who says where they were. Every statement is true '
        'unless the case says one is false.';
    // The cats' own words (owner, 2026-12-04, "Approve all"; GEN-070).
    final light = mode == Mode.cat
        ? 'A dark object blocks its square; a cat can be on a light one. '
              "Cats don't go in the water."
        : 'A dark object blocks its square; a light one can be stood on.';
    final place =
        '**Place.** Put each $who on a square. **Never two** $whos in one '
        'row or one column. $light';
    final find =
        '**Find.** $last has no statement of its own: look for it on the '
        'square left over. $answer';
    return <String>[read, place, find];
  }
}

mixin EnHints on WordingBase, EnCommon, EnStatements, EnStory {
  @override
  String hintStepOf(int number, int of) => 'Step $number of $of';

  @override
  String get hintLastButton => 'Last step';

  @override
  String get hintPreviousButton => 'Previous';

  // Proposed copy (owner, 2026-12-11, batch 9: the count on the area's
  // tab and the long press, as proposed in docs/features/Hints.md).
  @override
  String hintCount(int have, int need) => '$have of $need';

  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} can still be on these squares.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} was not in a row or column that is '
      'already taken.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'One square is left for ${piece(c, person, mode)}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Only this square is left for ${piece(c, person, mode)}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} This square does not fit that '
      'statement.';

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
      Clash.row => '$there is already in this row, so $who cannot be.',
      Clash.column => '$there is already in this column, so $who cannot be.',
      Clash.touch =>
        '$there is on a square next to this one, and no two were next to '
            'each other.',
    };
  }

  /// "Wrong square: this square is not in row 3.", "Wrong square:
  /// **Beth** shares row 2 with **Anna**.", "Wrong square." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason; the
  /// square as the subject since 2026-12-03, tutorial audit B6: "she was
  /// not in row 3 there" read backwards).
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Wrong square';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          final not = stripLinks(
            phrase(c, said.test, 'its', neg: true, now: true, mode: mode),
          );
          return '$head: this square $not.';
        }
        // A statement about others too ("alone", "the only one", "below
        // Bea") has no plain opposite: whose statement it breaks (2026-12-02,
        // TODO 186; the card's checklist crosses which one).
        final whose = c.people[person].gender == Gender.male ? 'his' : 'her';
        final what = why.said;
        if (what is Rel) {
          return '$head: that breaks $whose statement about '
              '${piece(c, what.other, mode)}.';
        }
        return '$head: that breaks $whose statement.';
      case WrongReason.clash:
        final who = piece(c, person, mode);
        final other = piece(c, why.other!, mode);
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $who shares row $n with $other.',
          Clash.column => '$head: $who shares column $n with $other.',
          Clash.touch => '$head: $who is next to $other.',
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
      'This square does not fit: other statements rule it out.';

  /// "Only **Frosty** can still be on a **log**." (owner, 2026-12-09, R12 a.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'and');
    return 'Only $who can still be '
        '${term('on', objectPrep(c, kind, mode))} '
        '${aObject(c, kind)}.';
  }

  /// "**Column 6, row 2** is beside a **seat with a table**, so **Anna**
  /// cannot be there." (GEN-068; approved by the owner 2026-12-04.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    final what = phrase(c, test, 'its', neg: !holds, now: true, mode: mode);
    return '**${capital(square(c, cell))}** $what, so '
        '${piece(c, person, mode)} cannot be there.';
  }

  /// "The **seat with a table** stands on **column 5, row 2**, and **on**
  /// is not **beside**." (GEN-047, GEN-068; approved by the owner
  /// 2026-12-04; the object first since 2026-12-09, owner, R42: "**Column
  /// 5, row 2** is on the **seat with a table**, ..." until then.)
  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) =>
      '${capital(theOrA(c, kind))} **${objectName(c, kind)}** stands on '
      '**${square(c, cell)}**, and **on** is not **beside**.';

  /// "The **Path** is another area, so its squares are not **beside** it."
  /// (GEN-106; owner, 2026-12-14.)
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      '${capital(theArea(c, area))} is another ${term('area', 'area')}, so '
      'its squares are not '
      '**beside** it.';

  /// ", in the same area as the plank bridge" (GEN-106; the owner's
  /// sentence, 2026-12-14: "She was beside a plank bridge, in the same area
  /// as the plank bridge.").
  /// Where the statement already says "the round rug" (the board has one),
  /// ", in its area" (owner, 2026-12-14: "She was beside the round rug, in
  /// its area."); "their" for a noun said in the plural ("the reeds").
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) {
    final noun = objectName(c, kind);
    if (!several && onlyOne(c, kind)) {
      final its = enPlurals.contains(noun) ? 'their' : 'its';
      return ', in $its ${term('samearea', 'area')}';
    }
    return ', in the ${term('samearea', 'same area')} as the '
        '${several ? enPlural(noun) : noun}';
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final them = who.isSilent
        ? 'it'
        : (who.gender == Gender.male ? 'him' : 'her');
    return 'Take ${piece(c, person, mode)} off this square and place $them '
        'elsewhere.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "Its area", not "that area": said also when the area is not yet
      // one the grid can light (2026-12-02, TODO 186). "Only one person
      // found the ruby, so its area holds the ruby and exactly one person."
      // (owner, 2026-12-02; "took" until 2026-12-07); the mouse the same
      // since 2026-12-03.
      final who = one(c, mode);
      return 'Only one $who ${findDid(find)} the ${findName(find)}, so its '
          "${term('area', 'area')} holds the ${findName(find)} and exactly "
          '**one** $who.';
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    if (index == noTouchRule) {
      // The rule as the case says it (owner, 2026-12-08; "No two were
      // next to each other." until then).
      return noTouchLine(c, mode);
    }
    final what = c.clues[index];
    // The statement keeps its links: a hint's words open the glossary as
    // a card's do (owner, 2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    String named(int? p) => p == null ? 'Someone' : piece(c, p, mode);
    if (index == lie) {
      return "The false statement is ${named(speaker)}'s: $text";
    }
    // "Statement:", the game's word (owner, 2026-12-12, the gameplay audit
    // C-19; "Clue:" until then).
    return speaker == null
        ? 'Statement: $text'
        : '${named(speaker)} said: $text';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'Someone' : piece(c, p, mode);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "must be on" (owner, 2026-12-08, the walkthrough of the open
        // decisions: the step deduces the square, it does not see it; "is
        // on" until then).
        return '${piece(c, s.person!, mode, first: true)} must be on '
            '**${square(c, s.placed!)}**, so '
            '**row ${cell.row + 1}** and **column '
            '${cell.col + 1}** ${two ? 'there ' : ''}are taken.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? enGridWhere(gridName(c, grid)) : '';
        final line = isRow ? '**Row ${index + 1}**' : '**Column ${index + 1}**';
        // "is still possible there" (owner, 2026-12-09, R28: "only the
        // sardine can can still be there" until then).
        return '$line$where must hold someone, and only ${named(s.person)} '
            'is still possible there.';
      case Technique.oneFreeSquare:
        // The owner's sentence (2026-12-02): somebody stands on the one
        // free square of a line, not yet known who.
        final (grid, isRow, index) = s.line!;
        final where = two ? enGridWhere(gridName(c, grid)) : '';
        final cell = c.cells[s.square!];
        final line = isRow ? '**Row ${index + 1}**' : '**Column ${index + 1}**';
        final across = isRow
            ? '**column ${cell.col + 1}**'
            : '**row ${cell.row + 1}**';
        return '$line$where has one free square left, so someone stands on '
            '**${square(c, s.square!)}**, and nobody else can be in '
            '$across${two ? ' there' : ''}.';
      case Technique.intersection:
        // Owner, 2026-12-01 (problem 26): "in one line" was said of two
        // squares that only crossed. Now the line, or the squares, named.
        final line = s.line;
        if (line != null) {
          final (grid, isRow, index) = line;
          final where = two ? enGridWhere(gridName(c, grid)) : '';
          final what = isRow ? 'row' : 'column';
          return 'Every square left for ${named(s.person)} is in '
              '**$what ${index + 1}**$where, so nobody else can be in that '
              '$what.';
        }
        // The owner's sentence (2026-12-08, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with **column 5, row 5** and
        // with **column 3, row 6**. So nobody else can be on those
        // squares." Until then "Every square left for **Anna** is in the
        // same row or column as ..., so nobody else can be on those
        // squares." The find is a thing: "Wherever the **ruby** is, it".
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'with **${square(c, x)}**',
        ], 'and');
        final p = s.person;
        final lead = p == null
            ? 'Wherever someone goes, they share'
            : c.people[p].isSilent
            ? 'Wherever ${piece(c, p, mode)} is, it shares'
            : 'Wherever ${piece(c, p, mode)} goes, '
                  '${c.people[p].gender == Gender.male ? 'he' : 'she'} shares';
        return '$lead a row or a column $list. So nobody else can be '
            '${out.length == 1 ? 'there' : 'on those squares'}.';
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group) piece(c, q, mode),
          ], 'and');
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = rows ? 'row' : 'column';
            return '**${n.length == 1 ? word : '${word}s'} '
                '${joined(n, 'and')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two ? enGridWhere(gridName(c, s.lines.first.$1)) : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' and ');
          // The owner's simpler sentence (2026-12-02).
          return '$who fill $lines$where, so nobody else can be there.';
        }
        final few = mode == Mode.detective && c.lost == null
            ? 'A few people'
            : 'A few';
        return '$few can only be in as many rows or columns as there '
            'are of them, so nobody else can be in those lines.';
      case Technique.whatIf:
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          // Mid-sentence both times: "If the crown were ..., so the crown
          // cannot be there" (the gameplay audit of 2026-12-12, C-01).
          final who = piece(c, s.person!, mode);
          return 'If $who were on **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, so $who cannot be there.';
        }
        // Never "dead end" in what a player reads (owner, 2026-12-02).
        return 'One square for ${named(s.person)} cannot work, so it is '
            'ruled out.';
      case Technique.liarSplit:
        return 'Exactly one statement is false: try each one as the lie.';
    }
  }

  /// What goes wrong at a dead end: "**Ben** would have no square left".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return '${piece(c, dead.person!, mode)} would have no square left';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? enGridWhere(gridName(c, grid)) : '';
        return 'nobody could be in **${isRow ? 'row' : 'column'} '
            '${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'and');
        return '$who would have fewer rows or columns than there are of '
            'them';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return "what ${piece(c, c.silent, mode)}'s card says could not be "
              'true';
        }
        if (i == noTouchRule) return 'two would be next to each other';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'the statement could not be true'
            : 'what ${piece(c, speaker, mode)} said could not be true';
    }
  }
}
