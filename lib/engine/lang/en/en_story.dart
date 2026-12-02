/// English: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books.
library;

import '../../atoms.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'en_statements.dart';

mixin EnStory on WordingBase, EnCommon {
  /// "stolen", "hidden", "lost": what happened to [find]. The English
  /// words are the find's own ([Find.what]); another language keeps a
  /// table by [Find.key], agreed with its noun.
  String findWhat(Find find) => find.what;

  /// "took", "hid", "found": what the culprit did with [find].
  String findDid(Find find) => find.did;

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    final find = findOf(c, mode);
    if (p != c.victim || find.named) return personName(c.people[p]);
    return capital(findName(find));
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  @override
  String victimLine(CaseDef c, Mode mode) {
    final v = c.people[c.victim];
    final she = v.gender == Gender.male ? 'He' : 'She';
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**The victim.** $she was alone with the murderer.';
    }
    return '**The ${findWhat(find)} ${findName(find)}.** '
        'Exactly one ${one(c, mode)} is in its area.';
  }

  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final culprit = personName(c.people[c.murdererIn(pos)]);
    final victim = personName(c.people[c.victim]);
    final area = areaName(c, c.cells[pos[c.victim]].area);
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**$culprit** was alone with $victim in the **$area**. '
          '$culprit is the murderer.';
    }
    // "the only cat with the mouse", "the only friend with the star".
    final only = one(c, mode);
    final with_ = find.named ? victim : 'the ${findName(find)}';
    return '**$culprit** was the only $only with $with_ in the **$area**. '
        '$culprit ${findDid(find)} the ${findName(find)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, last, answer) = switch (mode) {
      Mode.detective => (
        'suspect',
        'the **victim**, or the thing that was stolen or hidden: that is',
        'The one person in the same area as the victim is the **murderer**; '
            'the one beside a thing **took** or **hid** it.',
      ),
      Mode.cat => (
        'cat',
        'the **mouse**, or whatever else is hidden or lost: that is',
        'The one cat in the same area **found** it.',
      ),
      Mode.christmas => (
        'friend',
        'what is **lost**: it is',
        'The one friend in the same area **found** it.',
      ),
    };
    final read =
        '**Read.** Every $who says where they were. Every statement is true '
        'unless the case says one is false.';
    final place =
        '**Place.** Put each $who on a square. There is **one** in every row '
        'and every column, never two. A dark object blocks its square; a '
        'light one can be stood on.';
    final find =
        '**Find.** Nothing is said about $last on the square that '
        'is left. $answer';
    return <String>[read, place, find];
  }
}

mixin EnHints on WordingBase, EnCommon, EnStory {
  @override
  String hintStepOf(int number, int of) => 'Step $number of $of';

  @override
  String get hintLastButton => 'Last step';

  @override
  String get hintPreviousButton => 'Previous';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      'Not in a row or column that is already taken.';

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

  /// "Wrong square: she was not beside a **fence** there.", "Wrong
  /// square: **Beth** shares row 2 with **Anna**.", "Wrong square." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason).
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Wrong square';
    switch (why.reason) {
      case WrongReason.statement:
        final said = denied(c, why.said!, mode);
        if (said != null) return '$head: $said there.';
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
    return '$head.';
  }

  @override
  String hintNotAmong(CaseDef c, int person, Mode mode) =>
      'So this square is not one of those left for '
      '${piece(c, person, mode)}.';

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final thing = who.isVictim && !findOf(c, mode).named;
    final them = thing ? 'it' : (who.gender == Gender.male ? 'him' : 'her');
    return 'Take ${piece(c, person, mode)} off this square and place $them '
        'elsewhere.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == victimRule) {
      final find = findOf(c, mode);
      if (find.key == 'victim') {
        return 'The victim was alone with the murderer, so that area holds '
            'exactly **two** people.';
      }
      if (find.named) {
        return 'One cat found the ${findName(find)}, so that area holds '
            'exactly **two**.';
      }
      final who = one(c, mode);
      return 'Only one $who ${findDid(find)} the ${findName(find)}, so that '
          'area holds the ${findName(find)} and exactly **one** $who.';
    }
    if (index == noTouchRule) {
      return mode == Mode.detective && c.lost == null
          ? 'No two people were next to each other.'
          : 'No two were next to each other.';
    }
    final what = c.clues[index];
    final text = stripLinks(clue(c, what, mode));
    final speaker = what.subject;
    String named(int? p) => p == null ? 'Someone' : piece(c, p, mode);
    if (index == lie) {
      return "The false statement is ${named(speaker)}'s: $text";
    }
    return speaker == null ? 'Clue: $text' : '${named(speaker)} said: $text';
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
        return '${piece(c, s.person!, mode, first: true)} is on '
            '**${square(c, s.placed!)}**, so '
            '**row ${cell.row + 1}** and **column '
            '${cell.col + 1}** ${two ? 'there ' : ''}are taken.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' of the ${gridName(c, grid)}' : '';
        final line = isRow ? '**Row ${index + 1}**' : '**Column ${index + 1}**';
        return '$line$where must hold someone, and only ${named(s.person)} '
            'can still be there.';
      case Technique.intersection:
        // Owner, 2026-12-01 (problem 26): "in one line" was said of two
        // squares that only crossed. Now the line, or the squares, named.
        final line = s.line;
        if (line != null) {
          final (grid, isRow, index) = line;
          final where = two ? ' of the ${gridName(c, grid)}' : '';
          final what = isRow ? 'row' : 'column';
          return 'Every square left for ${named(s.person)} is in '
              '**$what ${index + 1}**$where, so nobody else can be in that '
              '$what.';
        }
        final out = s.squaresOut;
        final list = out.map((int x) => '**${square(c, x)}**').join(' and ');
        return 'Every square left for ${named(s.person)} is in the same row '
            'or column as $list, so nobody else can be '
            '${out.length == 1 ? 'there' : 'on those squares'}.';
      case Technique.subset:
        final few = mode == Mode.detective && c.lost == null
            ? 'A few people'
            : 'A few';
        return '$few can only be in as many rows or columns as there '
            'are of them, so nobody else can be in those lines.';
      case Technique.whatIf:
        return 'One square for ${named(s.person)} leads to a dead end, so it '
            'is ruled out.';
      case Technique.liarSplit:
        return 'Exactly one statement is false: try each one as the lie.';
    }
  }
}
