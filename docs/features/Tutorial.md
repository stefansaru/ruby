# Tutorial: the lessons and their walkthrough

**Status: built 2026-11-26. All the copy is proposed, not approved (TODO 99).**

The first tab of the case list is **Tutorial**: thirteen lessons. Each lesson is one small
hand-written case that shows one thing, with a walkthrough that leads the player through
it. The easiest tier of generated cases, which carried the name "Tutorial" until
2026-11-26, is now called **Very easy**; its id (`tutorial`) and its cases are unchanged,
so the packs and the saved ticks are too.

## What the owner asked for (2026-11-26)

- A separate Tutorial, as long as the lessons and no longer, each map written to show a
  different thing.
- It covers every topic, mechanic and rule, the words of the glossary ("on", "beside"),
  tips and tricks, and the controls of the screen in the first lessons.
- Walkthrough steps like amethyst's: they light one thing on the screen and can be skipped.
- A step that asks for a move waits until the player makes it; a step that explains has
  a Next button.
- The lessons are told with the cast of the chosen mode.
- The game opens on the list, not inside a lesson.

## Where the ideas came from

The owner photographed the instruction pages of a puzzle book of this genre
(`input/tutorial`, not in git). From them come the **order of teaching** (one worked first
case, then objects, then the words, then a second grid, then tips and "what if I am
stuck") and the **list of things a newcomer asks**. No puzzle, name, sentence or drawing of
the book is used: the thirteen cases, their people and every sentence are ours, and the
words follow `docs/GameRules.md` (numbered columns and rows, "in a row above" instead of
compass words, "on" for every object).

The overlay is modelled on amethyst's walkthrough (a dimmed screen with a cut-out and a
card beside it, a Skip button on every step). Amethyst's steps are only read; ours can wait
for the move.

## The lessons

| # | Title | What it shows |
|---|---|---|
| 1 | The First Case | The grid, areas and their names, the cards, the goal, placing, one per row and column, square names, "on", "beside", the silent one goes last. |
| 2 | The Controls | Selecting a card, the tick, a wrong placement and the red cross, lifting someone off, the piece that turns green or red, the lamp for hints (the hint is told on the grid: "Stuck?" waits for the lamp, "The marks" for the next reason by the lamp again, "Place {C}" for the one green mark; 2026-12-01), "+" for one more statement, start again. Ends by leaving the case to the player. |
| 3 | On and Beside | Objects that hold a person and objects that block, a wide object, beside: not through a wall, not at a corner. Tip: someone on one of two squares in a row closes that row. |
| 4 | Rows and Columns | More columns than rows, a row with one free square must hold someone, a clash: the piece on the wrong square turns red (no red ring since 2026-12-01). |
| 5 | Edges and Corners | A grid with a missing square, in front of a window and of a door, corner of the grid, edge, corner of an area. |
| 6 | Above, Below, Left, Right | In a row above, exactly N columns to the left, same diagonal, below and to the right. |
| 7 | Not, Or, Only | The only one, not in an area, an object in the same row, one of two areas, not beside. |
| 8 | Company | Alone, alone with, exactly 1 other; the silent one counts. Tip: the silent one is never in the area of someone who was alone. |
| 9 | Hats, Glasses and Counting | Traits, statements about everyone, "exactly 2 were on a chair", "no other man". **Not shown at Christmas.** |
| 10 | Two Grids | One per row and column inside each grid, same grid, same position on another grid. |
| 11 | Looking and Steps | A tree on exactly 2 sides, seeing an object and what stops the view, steps apart, more in one area. |
| 12 | No Touching | A case rule: nobody next to anybody, not even diagonally. |
| 13 | One Liar | A case rule: one statement is false. Ends with what to do when stuck. |

Every clue family of `docs/GameRules.md` section 5 appears in a lesson except "everyone
except" and "exact rows and columns", which the generator does not draw either.

## How a lesson is made

- **The case** is in `tool/lessons.txt`, in the text format of `docs/Levels.md`, with ids
  `lesson-01` to `lesson-13`. It is written by hand to show its subject.
- **The steps** are in `tool/write_lessons.py`. `py -3 tool/write_lessons.py` writes both
  into `lib/lessons/lessons.dart`. That file is never edited by hand.
- A step is a title, a text and either something to light (`Spot`: a grid, squares, an
  area, a row, a column, a card, the cards, a button, the hint, the solved card) or a move
  to wait for (`Act`: place someone on a square, lift someone, select a card, the hint
  button, the next step of the hint on the grid (`hintNext`, 2026-12-01), start again,
  "+").
- **Start again inside a step does not ask first** (2026-12-01): outside a lesson, and
  in a lesson once its walkthrough has ended or been skipped, Start again on a board
  with someone on it asks "Clear the board?" (APP-GAM-005, owner’s ruling of
  2026-12-01). While the step of lesson 2 that asks for the tap is on screen it clears
  at once. *Why:* the step asked for it, and a question inside the step would be one
  more thing for the lesson to explain.
- **A step may be a mistake on purpose** (`wrong: true`): the player is told to put someone
  on a wrong square to see the red cross and the piece turn red, and a later step lifts
  them.
- **Words.** A step names people by their place in the case (`{A}`, `{B}`), the silent one
  as `{V}` ("the victim", "the mouse", "the star") and who is looked for as `{culprit}`;
  `{one}` and `{ones}` are "person" and "people", "cat" and "cats", or "friend" and
  "friends", by the story. A step never says "he" or "she".
  *Why:* the same steps are told with three casts.
- **Squares, rows and columns (2026-12-01, APP-GAM-014).** A text says "row 2" and
  "column 3", both numbers. A square is never typed as a player would read it:
  `{sq:D3}` stands for its name in the language in use ("column 4, row 3";
  `{sq:2:C2}` on a second grid, "column 3, row 2 (Yard)"). The key inside is the
  notation of the step's own data (`place(..., "D3")`, `sq("A1")`: a letter for the
  column, a number for the row), which no player sees. **A square is named only where
  it must be**: a step lights the squares it speaks of, so "these two squares" or "the
  lit square" is usually better than two names. *Why:* "column 4, row 3" is four words
  where "D3" was one, and a list of three such names cannot be read on a card.
- **A lesson always shows the numbers round its grid**, whatever "Grid numbers" in the
  menu says (the agent's decision, 2026-12-01; APP-UX-010). *Why:* lesson 1 says
  "Columns and rows have numbers" and other steps light a row or a column by its
  number.
- **Limits:** a title of at most 40 characters and a text of at most 45 words (the limits
  amethyst found readable on a card over a dimmed screen).
- **Other languages (2026-12-01).** The English lines above are the source. A language
  keeps a table keyed by the English line itself, in its own folder
  (`lib/engine/lang/<folder>/`); `lessonText` asks the wording in use for the line
  (`Wording.lessonString`) and then fills the placeholders (`Wording.lessonWord`). A
  placeholder can ask for a form (`{V:acc}`, `{A:gen}`), which English ignores. *Why the
  line is the key:* a line changed here loses its translation and a test fails, so no
  stale translation ships. English (US) has such a table for eight lines ("tick",
  "start again"). `docs/process/AddingALanguage.md`, step 6.

## The three tellings

`lessonCase` (`lib/lessons/telling.dart`) gives the case of a lesson for a mode. The
detective and the cats use the people written in the case. Christmas replaces them, in
order, with the Christmas cast (Santa first) and puts something lost in the silent place
(present, star, sleigh bell, mitten and the other drawn things, in turn; a reindeer was the first until the evening of 2026-12-01, when reindeer joined the cast); the scene, the statements and the answer
stay the same. The scenes are everyday ones (a kitchen, a beach) in all three tellings.

Lesson 9 is about men, women, hats and glasses and is left out at Christmas
(`atChristmas: false`, `lessonsFor` in `lib/lessons/telling.dart`), so the Christmas tab
has twelve lessons. The reason it was left out, that no Christmas statement spoke of
them, has not held since the evening of 2026-12-01, when the owner gave Christmas the
same statements as the other modes (GEN-042; boys and girls, `docs/features/Modes.md`).
Whether lesson 9 should now be shown at Christmas is open (owner).

A lesson is always about the first find of its mode (a victim, a mouse), whatever its
number, because its steps say so (`findOf`).

## On the screen

- `CaseScreen.lesson` plays a lesson. `WalkthroughOverlay` (`lib/widgets/walkthrough.dart`)
  dims the screen, leaves holes over what the step lights and shows the card where there
  is more room, above or below the holes.
- While a step is read, nothing under the overlay can be tapped. While a step waits, only
  the lit square, card or button takes a tap. A step about the hint lights more than one
  thing (the lamp, the grid and the hint's bar, so that the marks and the sentence are
  not under the dimmed part); there the game itself lets through only the move the step
  waits for (2026-12-01). For a placement the game selects the person
  itself, so a tap on the lit square is always that person's.
- **Skip** ends the walkthrough for this visit and leaves the case to the player. Opening
  the lesson again starts the walkthrough again. There is no Back.
- A lesson starts with no extra statement open and saves none, because one step is the "+".
- **The menu in a lesson** (2026-12-01) is the menu of a case with its three mode
  entries greyed, and is greyed as a whole while the walkthrough leads. *Why:* a lesson is told in the story
  it was opened in, and a tap must be the one the step waits for.
- **The random-case button is pinned under the Tutorial tab too** (owner, 2026-12-01: "it
  should always be seen in the bottom row"). There it makes a Very easy case, the level
  that follows the lessons.
- A solved lesson gets its tick like a case. Someone who has solved all the lessons of
  their story finds the list open on Very easy instead of Tutorial.

## What checks it

- `lessonProblems` (`lib/engine/lesson.dart`): the case parses, has exactly one solution
  and is solved by logic; every step names people, squares and areas the case has; every
  placement is on the certified square unless it is a mistake on purpose; the steps can be
  made on the board in their order; the limits on length; no placeholder is left over;
  a `hintNext` step has a further step of the hint to show.
  Run by `test/data/lessons_test.dart` and by `dart run tool/check_cases.dart`.
- `test/lessons/lesson_words_test.dart` (2026-12-01): no step shows a square or a column
  by a letter in any story, `{sq:...}` is filled by the wording, and a step that names a
  square names one it lights or asks for.
- `test/screens/lesson_test.dart` plays every lesson through its walkthrough in all three
  tellings by making the move each step waits for at the place the screen shows it
  (`test/support/lesson_play.dart`), and checks that every step that lights something
  found it on the screen and lights what it asks for. Lesson 2's hint has a test of its
  own there.
- `test/lang/languages_test.dart`, for every language: every line has its text, none is
  kept for a line that is gone, and every step reads whole in every story.
- **Not checked by machine:** that the reason a step gives is the right reason. Each was
  worked out by hand against the case on 2026-11-26; a change to a case needs its steps
  read again.

## Open

- The copy of all 159 steps (counted by `tool/write_lessons.py`, 2026-12-01), the titles
  and the one-line summaries (owner, TODO 99). About 75 lines were retold on 2026-12-01
  for numbered columns, green and red pieces and the hint on the grid (TODO 128).
- The words are also explained by the glossary since 2026-11-27, a tap away from any
  statement (`Glossary.md`). No lesson points to it yet, and none says that the menu
  switches between heads and letters (2026-12-01).
- "Tap a statement to see the squares it allows" (TODO 17) would let a lesson show a word
  instead of describing it.
- Nothing is shown by itself the first time a player meets a new word in an ordinary
  case; the word is a link the player may tap (TODO 100).
- The lessons were written before long and cornered objects (GEN-046) and before
  landmarks (GEN-045, which they are not held to). Lesson 3 shows an object of two
  squares; none shows one of three or one round a corner.
