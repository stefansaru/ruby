/// English: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story, `{ones}` its people or cats and
/// `{one}` one of them
/// (filled by [EnGlossary.termText]).
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
enGlossary = <String, (String, String)>{
  // Owner's copy, 2026-12-02 (the two-grid case "The Lost Axe"): the
  // plain words "area" and "grid" open a card of their own.
  'area': (
    'Area',
    // "grid", not "map" (owner, 2026-12-07: "use the term map and grid
    // consistently"; ruled "Grid" everywhere). "Everyone in the same area
    // shares it." dropped (owner, 2026-12-08, the walkthrough of the open
    // decisions: it said nothing the first sentence does not).
    // "An area is a part of the grid" (owner, 2026-12-08, input/6: the
    // card of an area, headed "Area: House", reads as a definition); "A
    // room or zone of the grid" until then.
    'An area is a part of the grid, inside thick walls, with its name on a '
        'tag.',
  ),
  'grid': (
    'Grid',
    // Owner, 2026-12-04 (the Spanish review): "one in each row" was wrong
    // with empty rows or columns.
    // "and {thing} has ...": owner, 2026-12-11, night (batch 9, item 310).
    'The whole board of squares. No two {ones} share a row or a column, and '
        '{thing} has a row and a column of its own. Some cases have two '
        'grids, each with its own rows and columns.',
  ),
  'rowcol': (
    'Row and column',
    'Columns and rows carry **numbers**, written below and to the left of the grid: '
        'columns '
        'from the left, rows from the top. A square is named by both: '
        '**column 3, row 2**. Only one of the {ones} is ever in a row, and '
        'only one in a column.',
  ),
  'in': (
    // "In / at" (owner, 2026-12-12: "we can explain in or at the same way,
    // e.g. when you tap the highlighted 'at' should appear 'in / at'"):
    // the "at" of "at Platform 2" and "at the Campsite" opens this card,
    // as the "in" does. The text is proposed copy; "In" until then.
    // "In / on / at" (owner, 2026-12-12, approved; the gameplay audit C-02:
    // "on the Deck" opened a card that named no "on").
    'In / on / at',
    // "on a tag" (owner, 2026-12-09, R07; "written on its wall" until
    // then): the grid shows a tag.
    '**In**, **on** or **at** an area means on any square of that area: in '
        'the Kitchen, on the Deck, at Platform 2. The thick walls show where '
        'an area ends, and its name is on a tag.',
  ),
  'on': (
    'On',
    '**On** an object means on its square. Some objects can hold someone: '
        'a stool, a bed, a rug. Others, like a table, fill their square and '
        'nobody can be there.',
  ),
  'beside': (
    'Beside',
    // "in the same area; across an area's border it does not count" (owner,
    // 2026-12-14, GEN-106: "Why is 'beside the plank bridge' not valid on
    // the Path?"; "A square across a wall does not count either." until
    // then).
    '**Beside** means the square directly above, below, left or right of '
        "the object, in the same area; across an area's border it does not "
        'count. A diagonal square does not count either. Someone **on** a '
        'long object is on it, not beside it.',
  ),
  'sides': (
    'On exactly N sides',
    'Count the squares directly above, below, left and right, in the same '
        'area, that hold the object. **Exactly 2 sides** means two of them: '
        'no more and no fewer.',
  ),
  'front': (
    'In front of',
    'A door or a window sits on one side of a square. Whoever is on that '
        'square is **in front of** it. A door between two areas has a '
        'square in front of it on each side.',
  ),
  'edge': (
    'Edge',
    'The **edge** is every square with a side on the outline of the grid.',
  ),
  'corner': (
    'Corner of the grid',
    'A **corner** of the grid has the outline above or below it and also '
        'to its left or right. A grid with a piece cut out has more than '
        'four corners.',
  ),
  'areacorner': (
    'Corner of an area',
    'A **corner** of an area has a wall above or below it and a wall to '
        'its left or right. The outline of the grid counts as a wall.',
  ),
  'line': (
    'In the row, in the column',
    'An object **in the row** is on another square of the same row. Walls '
        'and distance do not matter. A column works the same way.',
  ),
  'see': (
    'See',
    'Look straight up, down, left and right. You **see** the first object '
        'in each direction. Any object hides what is behind it. A wall '
        // "a window or an open door" (owner, 2026-12-11, GEN-097: a closed
        // door stops the view; "a door or a window" until then).
        'stops the view unless it has a window or an open door just there.',
  ),
  'above': (
    'Above, below',
    '**In a row above** means any row higher up the grid, in any column. '
        'It need not be the next row. **Below** works the same way.',
  ),
  'left': (
    'Left, right',
    '**In a column to the left** means any column further left, in any '
        'row. It need not be the next column. **Right** works the same way.',
  ),
  'both': (
    'Above and to the right',
    'Both at once: a row higher up **and** a column further right. Any '
        'distance each way, not only along the diagonal. The other three '
        'pairs work the same way.',
  ),
  'exactly': (
    // Owner, 2026-12-06 (review walkthrough): "Exactly N rows or columns"
    // until then.
    'Exact distance',
    '**Exactly 2 rows above** fixes the distance in rows and leaves the '
        'column free. With columns it is the other way round.',
  ),
  'diagonal': (
    'Diagonal',
    'On the same **diagonal**: as many rows apart as columns apart.',
  ),
  'steps': (
    'Steps',
    // Owner, 2026-12-06 (review walkthrough): "the rows apart plus the
    // columns apart" could read as the lines strictly between.
    '**Steps** are how many rows up or down plus how many columns left or '
        'right it takes to go from one square to the other. Two rows down '
        'and one column across is 3 steps.',
  ),
  'samearea': (
    'Same area',
    // "on a tag" (owner, 2026-12-09, R07; "written on it" until then).
    'An **area** is everything inside the same thick walls; its name is '
        'on a tag. In the **same area** means inside the same walls, '
        'however far apart.',
  ),
  'alone': (
    'Alone',
    '**Alone** means nobody else is in the area, not even {V}.',
  ),
  'alonewith': (
    'Alone with',
    // Owner, 2026-12-04: a statement can name two others.
    '**Alone with** someone means the area holds the speaker and the ones '
        'named, and nobody else.',
  ),
  'others': (
    'Others in the area',
    // {V} is counted only by "others" of everyone, never by he, she or a
    // look (GEN-059; until 2026-12-02 "{V} counts too", wrong for "no
    // other man"). Owner's approved copy, 2026-12-02.
    "Count everyone else in the speaker's area, {V} too, but only when "
        'the statement counts everyone: never when it counts by he or she, '
        'or by a look. **Exactly 1 other** means one, not two and not none.',
  ),
  'only': (
    'The only one',
    'True of the speaker and of **nobody else**, {V} included.',
  ),
  'twogrids': (
    'Two grids',
    // "at most one" (owner, 2026-12-08, the German and Italian
    // walkthrough: a row may be empty; "one of the {ones} per row" until
    // then).
    'Some cases have two grids. Each has its own rows and columns, and '
        'at most one of the {ones} per row and per column inside it. On the '
        '**same grid** means both are on one of them.',
  ),
  'position': (
    'Same position',
    'The **same position** on another grid: the same column number and '
        'the same row number, on the other grid.',
  ),
  'except': (
    'Everyone except',
    'True of everybody else, {V} included, and **not** of the speaker.',
  ),
  'general': (
    'Statements about everyone',
    // Owner, 2026-12-06 (review walkthrough): "It counts {V} like anyone
    // else." was wider than the "Others" card.
    'A statement with no speaker is about everyone and is always true. '
        'When it counts everyone, {V} counts too.',
  ),
  'notouch': (
    'No touching',
    'A rule some cases have: nobody is on a square next to anybody else, '
        '**not even diagonally**.',
  ),
  'liar': (
    // Owner, 2026-12-08 (the German and Italian walkthrough): the rule is
    // about a statement, not a person; "One liar" until then.
    'One false statement',
    'A rule some cases have: exactly **one** statement is false and all '
        'the others are true. Statements with no speaker are always true.',
  ),
  // The cards of a door and a window, which a long press on one opens
  // (owner, 2026-12-11: "longpressing on the doors and windows should
  // explain what they are"; open and closed doors, GEN-097). Proposed copy.
  'opendoor': (
    'Open door',
    'A door sits on one side of a square, in a wall. Whoever stands on that '
        'square is in front of it. It is open: you can see through it.',
  ),
  'closeddoor': (
    'Closed door',
    'A door sits on one side of a square, in a wall. Whoever stands on that '
        'square is in front of it. It is closed: it stops the view like the '
        'wall.',
  ),
  'window': (
    'Window',
    'A window sits on one side of a square, in a wall. Whoever stands on '
        'that square is in front of it. You can see through it.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Door',
    'A door sits on one side of a square, in a wall. Whoever stands '
        'on that square is in front of it. Open or closed, it counts.',
  ),
  // The ways of thinking a hint step can be, whose label opens these cards
  // (owner, 2026-12-11, batch 9: "a label per hint step", the labels of
  // docs/features/Hints.md as proposed on 2026-12-10). From the examples
  // of docs/Techniques.md. Proposed copy.
  'tech_clue': (
    'Statement',
    'A statement about one of the {ones} rules out every square where it '
        'would be false. **Anna was on a chair**, and there are two chairs: '
        'Anna is on one of those two squares.',
  ),
  'tech_single': (
    'One square left',
    'When one of the {ones} has a single square left, that is where they '
        'are. Nobody else can then be in its row or its column.',
  ),
  'tech_lastInLine': (
    'Last in the line',
    'A row or column that must hold someone needs one of the {ones} in it. '
        'When only one of them can still be there, that one is in that line, '
        'and their squares elsewhere go.',
  ),
  'tech_oneFreeSquare': (
    'One free square',
    'A row or column that must hold someone has one free square left. '
        'Somebody stands on it, even before you know who, so nobody else '
        'can be in the line across it through that square.',
  ),
  'tech_intersection': (
    'Every square in one line',
    'Look at the squares left for one of the {ones}. When they are all in '
        'one column, that column is theirs and nobody else can be in it. '
        'When they only cross, a square in line with every one of them is '
        'out for everyone else.',
  ),
  'tech_pair': (
    'Two people together',
    'A statement can tie two of the {ones} together: one above the other, '
        'in the same area, a few steps apart. A square is out for one of them '
        'when it leaves the other no square that goes with it.',
  ),
  'tech_subset': (
    'Shared rows',
    'Two or three of the {ones} whose squares left all lie in as many rows '
        'fill those rows between them. Nobody else can be in those rows. The '
        'same goes for columns.',
  ),
  'tech_counting': (
    'Counting',
    'Some statements count: alone, with exactly two others, exactly one on '
        'a chair. Once enough of the {ones} are there for certain, nobody else '
        'can be; once only just enough still can be, they all must be. The '
        "hint shows the count on the area's tag: **2 of 2**.",
  ),
  'tech_whatIf': (
    'Try it and see',
    'Suppose one of the {ones} is on one of their last squares, and follow '
        'what it leaves. If somebody ends with no square, a row with nobody, '
        'or a count that cannot come out, that square is out.',
  ),
  'tech_liarSplit': (
    'One statement is false',
    'In a case where exactly one statement is false, try each statement in '
        'turn as the false one, with all the others true. Every try but one '
        'runs into something impossible; the one left is the lie.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070). "like
/// a fireplace" (owner, 2026-12-06 (review walkthrough)): cats sit on
/// tables since 2026-12-05 (GEN-073); "like a table" until then. "a tall
/// bookcase" and "Being in ... counts as being on it" (owner, 2026-12-08,
/// the walkthrough of the open decisions: the bookcase a cat climbs is the
/// tall one ("large" since 2026-12-18), and "In a tree ... counts as on it" lacked its verb).
const String enOnCats =
    '**On** an object means on its square. A cat can be on many objects: a '
    'stool, a large bookcase, a tree. Being **in** a tree, a box or a basket '
    'counts as being on it. Others, like a fireplace, fill their square and no cat can be there. '
    "Cats don't go in the water.";

mixin EnGlossary on WordingBase {
  @override
  String termTitle(String id) => enGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) =>
      // The plainer four of 2026-12-08, in the game and the books alike.
      plainTermText(id, mode) ??
      (id == 'on' && mode == Mode.cat ? enOnCats : enGlossary[id]!.$2)
          // The find as a thing (the Grid card, item 310, 2026-12-11).
          .replaceAll('{thing}', switch (mode) {
            Mode.detective => 'the lost thing',
            Mode.cat => 'the hidden thing',
            Mode.christmas => 'the lost thing',
          })
          .replaceAll('{V}', switch (mode) {
            // Owner, 2026-12-07 (problems 109 and 110); "what was stolen"
            // from 2026-12-02, "the victim" until then (GEN-059).
            Mode.detective => 'what was lost',
            // Owner, 2026-12-02 ("the mouse" until then); "or lost"
            // (owner, 2026-12-06 (review walkthrough): the kitten, the
            // wool, the bell are lost).
            Mode.cat => 'what was hidden or lost',
            Mode.christmas => 'what is lost',
          })
          .replaceAll('{ones}', switch (mode) {
            Mode.detective => 'people',
            Mode.cat => 'cats',
            Mode.christmas => 'characters',
          })
          .replaceAll('{one}', switch (mode) {
            Mode.detective => 'person',
            Mode.cat => 'cat',
            Mode.christmas => 'character',
          });
}
