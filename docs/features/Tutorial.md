# Tutorial: the lessons and their walkthrough

**Status: built 2026-11-26. All the copy is proposed, not approved (TODO 99).**

The first tab of the case list is **Tutorial**: fifteen lessons (thirteen until
2026-12-02). Each lesson is one small
hand-written case that shows one thing, with a walkthrough that leads the player through
it. The easiest tier of generated cases, which carried the name "Tutorial" until
2026-11-26, is now called **Very easy**; its id (`tutorial`) and its cases are unchanged,
so the packs and the saved ticks are too.

## What the owner asked for (2026-11-26)

- A separate Tutorial, as long as the lessons and no longer, each map written to show a
  different thing.
- It covers every topic, mechanic and rule, the words of the glossary ("on", "beside"),
  tips and tricks, and the controls of the screen in the first lessons.
- Walkthrough steps like amethyst's: they light one thing on the screen; the walkthrough
  can be closed, and opened again (2026-12-03).
- A step that asks for a move waits until the player makes it; a step that explains has
  a Next button.
- The lessons are told with the cast of the chosen mode.
- The game opens on the list, not inside a lesson.

## Where the ideas came from

The owner photographed the instruction pages of a puzzle book of this genre
(`input/tutorial`, not in git). From them come the **order of teaching** (one worked first
case, then objects, then the words, then a second grid, then tips and "what if I am
stuck") and the **list of things a newcomer asks**. No puzzle, name, sentence or drawing of
the book is used: the fifteen cases, their people and every sentence are ours, and the
words follow `docs/GameRules.md` (numbered columns and rows, "in a row above" instead of
compass words, "on" for every object).

The overlay is modelled on amethyst's walkthrough (a dimmed screen with a cut-out and a
card beside it, a Skip button on every step). Amethyst's steps are only read; ours can wait
for the move, and since 2026-12-03 ours say the step in a strip under the top bar with
Previous, Next and an X (the owner's rulings of that day).

## The lessons

| # | Title | What it shows |
|---|---|---|
| 1 | The First Case | The grid, areas and their names, the cards, the goal (exactly one was alone in an area with the ruby: owner, 2026-12-08, "shared an area with" until then), placing, at most one per row and column (owner, 2026-12-08: a row may be empty), square names, "on", "beside", the silent piece (the ruby) goes last: nobody says where it was. |
| 2 | The Controls | Selecting a card, the tick, a wrong placement and the red cross, lifting someone off, the piece that turns green or red, the lamp for hints (the hint is told on the grid: "Stuck?" waits for the lamp, "The marks" for the next reason by the lamp again, "Place {C}" for the one green mark; 2026-12-01), "+" for one more statement, start again; the card's lightbulb "is not the hint: it gives one more true statement" (owner, 2026-12-09, R19: the two lightbulbs were taught three steps apart without saying they differ). Ends by leaving the case to the player. |
| 3 | On and Beside | Objects that hold a person and objects that block (a fireplace and a potted plant since 2026-12-09, R03: a table and a shelf until then, which a cat sits on), a wide object, beside: not through a wall, not at a corner. Tip: someone on one of two squares in a row closes that row. |
| 4 | Rows and Columns | More columns than rows, a row with one free square must hold someone (the solver's *one free square*, which it needs here: 2026-12-02), a clash: the piece on the wrong square turns red (no red ring since 2026-12-01). Row 1 is blocked by two trees and two cows (two of a kind at most in a room, GEN-056; four trees until 2026-12-02). |
| 5 | Edges and Corners | A grid with a missing square, in front of a window and of a door, the edge, corner of the grid, corner of an area. Each of the six statements is needed (board remade 2026-12-02: the door between the Kitchen and the Hall, the window of the Study). |
| 6 | Above, Below, Left, Right | In a row above, exactly N columns to the left, same diagonal, below and to the right. |
| 7 | Not, Or, Only | The only one, not in an area, an object in the same row, one of two areas, not beside. |
| 8 | Company | Alone, alone with, exactly 1 other: the ruby counts, and the statement says so ("Counting the ruby, ..."). {D}'s one other is the ruby, which places {D} (2026-12-02; before, a statement of {C} that nothing needed). More in one area: "Counting the ruby, more were in the Garden than in the Lobby" is the one statement that places {A} (owner, 2026-12-02: "Yes, a short step in a lesson"; it replaced {A}'s "row 5"); its step reads forwards since 2026-12-09 (owner, R06 a): "... so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}." ("Nobody is left for the Lobby, so someone was in the Garden" until then: {A} was not placed yet). Tip: the ruby is never in the area of someone who was alone. |
| 9 | Hats, Glasses and Counting | Traits, statements about everyone (everyone with glasses on a chair, everyone with a hat on the edge, exactly 2 on a chair, the ruby counted), "exactly 1 other man": the man is Dan, a suspect, because the ruby never counts in a statement about men or women (GEN-059). The ruby goes last, by row and column. **Not shown at Christmas.** A new case of 2026-12-02: the old one was solved only because the victim counted as a man. |
| 10 | Two Grids | At most one per row and column inside each grid, same grid, same position on another grid. The grids are Downstairs (Kitchen, Living Room) and Upstairs (Landing, Bedroom), as the Home's grids are (GEN-057; "Cabin" and "Yard" until 2026-12-02, with the Bedroom on the Cabin; the upstairs room was the Hall until the night of 2026-12-10, when the Home's Hall went Downstairs and the Landing took its place Upstairs, GEN-090; no statement of the lesson names it). |
| 11 | Looking and Steps | A tree on exactly 2 sides, seeing an object and what stops the view (a wall, a tree), left of someone, steps apart. Tip: steps are never diagonal. "More in one area" left on 2026-12-02: on this board no count could decide anything, so its statement was never needed; lesson 8 teaches it now. |
| 12 | No Touching | A case rule: nobody next to anybody, not even diagonally. |
| 13 | One False Statement | A case rule: one statement is false ("One Liar" until 2026-12-08, owner: the rule is about a statement). Ends with what to do when stuck. |
| 14 | Two in Two Columns | Two who can only be in the same two columns fill them: nobody else is there (the solver's *subset*). Then a row only one can still reach (*last in line*), and a row with one free square: someone stands there before you know who, so nobody else is in its column (*one free square*). Tip: full rows and columns, two in two, three in three. |
| 15 | Crossing Squares | Someone with two squares in different rows and columns: nobody else on the other two corners of their rectangle. Three squares that all line up with one square: nobody else on it (*intersection*). Tip: the hint lights such squares too. |

**Lessons 14 and 15 (owner, 2026-12-02: "Please teach in the tutorials, also the
topics depicted in input/problem38 and 39").** Two pages of another book of the genre
showed its advanced tips; the ideas are taught here on boards and in words of our own,
as everywhere in the lessons. What the thirteen lessons already had: a row with one
free square and who must be on it (lesson 4, "A row with one free square", "Who is
it?" and its tip), and squares that all lie in one row (lesson 3, "{A} was on the
bed"). What was missing: two people who take two columns between them, and the
crossing squares. Each new board is built so that its idea is needed, not only shown:
`test/data/lessons_test.dart` checks that the logic solver cannot finish lesson 14 with
every technique below *subset*, nor lesson 15 below *intersection*, and that lesson
15's intersections are all of the crossing kind, and that lesson 14 then uses the
solver's *one free square* on row 2 before it can place Max. Lesson 14's board was
made again on 2026-12-02 when the solver learnt *one free square*: the old board fell
to it and to *intersection* without the subset. *Why at the end and not after lesson
4:* the ideas are for when the simple reading stops, and new ids keep the saved ticks
of lessons 1 to 13. Whether they should move earlier is the owner's call.

Every clue family of `docs/GameRules.md` section 5 appears in a lesson except "everyone
except" and "exact rows and columns", which the generator does not draw either.

## How a lesson is made

- **The case** is in `tool/lessons.txt`, in the text format of `docs/Levels.md`, with ids
  `lesson-01` to `lesson-15`. It is written by hand to show its subject.
- **The steps** are in `tool/write_lessons.py`. `py -3 tool/write_lessons.py` writes both
  into `lib/lessons/lessons.dart`. That file is never edited by hand.
- **The end of a lesson (owner, 2026-12-02).** The move that solves the case ends the
  walkthrough: its card closes, and what is left to say is a **tip**
  (`tip(...)` in the script, `LessonStep.tip`), shown inside the solved card above one
  "Next lesson" button the width of the card. The tips scroll there if they must; the
  button stays in view. Their box ends at the last whole line that fits, so no line is
  cut in half, and while more is below an arrow under it points down (owner,
  2026-12-03, audit A4). After the last lesson the card says "That was the last
  lesson." and its button is "Back to the cases", back to the list (audit B7). There is no "Solved" step any more (the solved card says who,
  where and who did it). `lessonProblems` refuses a step after the solving move and a
  tip before it. *Why:* the lesson card lay on the solved card (L01_14) and the "tip
  for later" covered "Next lesson" (L08_13). Tips now: lesson 4 and 8 "A tip for
  later", lesson 10 "Another area" (proposed copy, 2026-12-02), lesson 11 "Steps are never
  diagonal" (proposed, 2026-12-02), lesson 13 "When you are stuck", lesson 14 "Rows and columns that are full",
  lesson 15 "Squares nobody else can take" (proposed copy, 2026-12-02).
- A step is a title, a text and either something to light (`Spot`: a grid, squares, an
  area, a row, a column, a card, the cards, a button, the hint, a notice; the solved card until 2026-12-02) or a move
  to wait for (`Act`: place someone on a square, lift someone, select a card, the hint
  button, the next step of the hint on the grid (`hintNext`, 2026-12-01), start again,
  "+").
- **Start again clears at once** (owner, 2026-12-02: "No question, Undo is enough";
  APP-GAM-005), in a lesson's step as everywhere. From 2026-12-01 to 2026-12-02 it asked
  "Clear the board?" outside lesson 2's step (docs/History.md).
- **A step may be a mistake on purpose** (`wrong: true`): the player is told to put someone
  on a wrong square to see the red cross and the piece turn red, and a later step lifts
  them.
- **The people of the lessons** (2026-12-03, tutorial audit A5): the people whose faces
  looked alike were renamed (Amy, Bella or Bree, Dino or Dev became Anna, Bea and Dan; a
  Cleo became Cora), so that no two people of one lesson share a face; the other names
  stay as `tool/lessons.txt` has them (Adam, Carl, Alma, Bruno, Abel, Beth, Ada, Bo,
  Dana, Bill, Cass, Aron, Cleo, Alex, Cara, Cal, Dee, Eli, Ava, Cy, Hugo, Max, Leo, Otto
  among them; owner, 2026-12-03, on the docs audit: "Docs follow the code"). *Why:* the
  audit found look-alike faces in lessons 1, 6, 7 and 8 (Amy = Cass, Bella = Cleo).
- **Words.** A step names people by their place in the case (`{A}`, `{B}`), the silent one
  as `{V}` ("the ruby", "the mouse", "the star") and who is looked for as `{culprit}`
  ("the one who found the ruby" since 2026-12-07, owner, problems 109 and 110; "the thief"
  from 2026-12-02; until then "the victim" and "the murderer", GEN-059);
  `{one}` and `{ones}` are "person" and "people", "cat" and "cats", or "character" and
  "characters", by the story. A step never says "he" or "she".
  *Why:* the same steps are told with three casts. The silent piece is a thing: no step
  counts it as a man or a woman (GEN-059).
- **Squares, rows and columns (2026-12-01, APP-GAM-014).** A text says "row 2" and
  "column 3", both numbers. A square is never typed as a player would read it:
  `{sq:D3}` stands for its name in the language in use ("column 4, row 3";
  `{sq:2:C2}` on a second grid, "column 3, row 2 (Upstairs)"). The key inside is the
  notation of the step's own data (`place(..., "D3")`, `sq("A1")`: a letter for the
  column, a number for the row), which no player sees. **A square is named only where
  it must be**: a step lights the squares it speaks of, so "these two squares" or "the
  lit square" is usually better than two names. *Why:* "column 4, row 3" is four words
  where "D3" was one, and a list of three such names cannot be read on a card.
- **A lesson always shows the numbers round its grid**, whatever "Grid numbers" in the
  menu says (the agent's decision, 2026-12-01; APP-UX-010). *Why:* lesson 1 says
  "Columns and rows have numbers" and other steps light a row or a column by its
  number.
- **Words of the glossary (2026-12-02, with the glossary's agent).** A step's text and a
  tip carry the same link marks as a statement: `[[area|area]]`, `[[grid|grid]]`,
  `[[samearea|same area]]`, `[[twogrids|same grid]]` (or "two grids", "another grid"),
  the first time in that text; a link is drawn bold, so no `**` round it. Taps on a
  link do nothing while the walkthrough leads; in the solved card a tip's link opens
  the glossary. Titles and the "teaches" line are plain text and carry none. Every
  language marks its own word in the same places (`[[area|zone]]`, `[[grid|planszy]]`).
  *Why:* the words the glossary explains read the same in a lesson as in a statement.
  26 lines were marked on 2026-12-02 (`output/b5_marks.py` did it, checked line by
  line).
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

Since 2026-12-05 the Christmas telling passes over Frosty and the four reindeer, the
members a rule of GEN-071 keeps out of rooms: a lesson has no `barred` line, and its
scenes are indoors as often as not. The cast of a lesson is taken from Santa, Mrs Claus,
Tinsel, Juniper, Ginger, Pebble and Noel, in that order, each person by the next member
of their own gender, and each keeps the looks the lesson gives them (2026-12-11, night:
lesson 9 counts men and puts hats and glasses on its people, so a man stays a man and a
hat a hat; until then the cast went in order whatever the gender, and wore only its own
looks). *Why Frosty is passed over:* owner, 2026-12-05, "Swap Frosty out": lesson 10, the
only lesson with five speakers, put Frosty in the Home's Hall, indoors; Ginger stands
there since (the room is the Landing since 2026-12-10). No other lesson cast Frosty or a
reindeer (checked the same day over all fifteen).

All fifteen lessons are told at Christmas since 2026-12-11, night (owner by multiple
choice, batch 2, item 154: "lesson 9 shown at Christmas too"). Until then lesson 9, about
men, women, hats and glasses, was left out (`atChristmas: false`, `lessonsFor` in
`lib/lessons/telling.dart`), and the Christmas tab had fourteen lessons; the reason, that
no Christmas statement spoke of them, had not held since the evening of 2026-12-01, when
the owner gave Christmas the same statements as the other modes (GEN-042; boys and girls,
`docs/features/Modes.md`). `Lesson.atChristmas` stays for a lesson that may need it.

## The rooms of the lessons

Since 2026-12-11, night, every lesson keeps the room rules of the packs (owner by
multiple choice, batch 2, items 135 and 190: "refurnish the lessons" to the room and map
rules): every area is a room of its place, every object a kind its room lists, under the
place's own code (GEN-029), every room named after a thing shows one (GEN-048), at most two
of a kind in a room (GEN-056) and the grid names agree with the rooms (GEN-057). The checks
of `checkShipped` that read the map (`misplacedObject`, `misshapenObject`, `bareRoom`,
`crowdedKind`, `misplacedGrid` and the others of the chain) pass on every lesson, and
test/data/lessons_test.dart holds them to it. Until then the lessons were hand-written
outside those rules: a fireplace in a Home, a well and berry bushes on a Farm, a fountain
in a Park, a Study, a Road, a Station, a Restaurant, a Terrace and a Market that no place
has, and Kitchens without a worktop (`output/progress/lesson_rooms_r3_2026-12-01.txt`).

Two older rules of the lessons narrowed the choice, and are kept: a lesson is one text for
the three tellings, so every object that blocks a person blocks a cat too (R03, owner
2026-12-09: no table, shelf, worktop, counter, tree, rock or dune blocks in a lesson), and
no lesson has a water room, where a cat may not stand. A Kitchen of the Home and the
Hotel must show a worktop or a kitchen corner counter, both furniture tops a cat climbs, so no
lesson has a Kitchen: its rooms became a Living Room with its sofa (lessons 1, 13), a Hall
(lessons 3, 7, 10, 14) or a Garden (lesson 15); the hotel's an Attic or a Suite with a
bed. The beach of lesson 2 had no room left that is neither water nor a pier nor asks for
a climbable thing (the Dunes a dune, the Rocks a rock, the Cafe a table or a counter), so
lesson 2 is on the Farm: a Yard with a hay bale and a pig, and a Field. Each lesson
teaches the same thing in the same steps and has the same answer; the step lines that
named a changed room or object were changed with it, in every language (agent drafts; the
list is in docs/process/DoneLog.md, 2026-12-11).

A lesson is always about the first find of its mode (the ruby, the mouse), whatever its
number, because its steps say so (`findOf`).

## On the screen

- `CaseScreen.lesson` plays a lesson. `WalkthroughStrip` (`lib/widgets/walkthrough.dart`)
  says the step; `WalkthroughOverlay` dims the screen and leaves holes over what the step
  lights.
- **The step is a strip under the top bar** (owner, 2026-12-03: "Top bar instead of
  card"; problems 40 and 43, where the floating card lay over the map and the cards it
  spoke of). The strip is part of the page: the step's title and the count on one
  line, its text, then Previous, Next and the X (where Skip was). Under it the map keeps the size it has
  without the strip (58% of the page) and the cards theirs: the map, the hint's bar, the
  notices and the cards scroll as one page, and each step scrolls it so that what it
  lights is in view below the strip, all of it when it fits, else its top (the list of
  all the cards). **What the step talks about stays in view** (owner, 2026-12-03, audit
  A1): when the whole map fits under the strip together with what the step lights and
  the tags of the areas its text names, the whole map is shown; otherwise the lit places
  and those tags are; a step that lights nothing shows the whole map. Until then the
  page scrolled only as far as the lit places, and whole rows went under the strip
  (lesson 13 step 4 showed row 4 alone). A lit thing is lit as far as it is seen, never under the strip. The
  strip grows to its text (up to 60% of the page); where what a step lights needs the
  room (lesson 2's hint steps at 360 x 780) its words are drawn at 86%, and only if that
  is not enough does it give up room and its text scroll. Today no step's text scrolls
  at 360 x 780 or 411 x 914, in any story (`test/lessons/lesson_screen_test.dart`). On a screen
  wider than high the map and the cards stay side by side under the strip (the map in
  the room left). From 2026-12-02 to 2026-12-03 the step was a card laid over the
  screen in a band no hole crossed (docs/History.md). A step lights what it speaks of:
  lesson 4's barrel step lights the barrel too (L04_02).
- While a step is read, nothing under the overlay can be tapped. While a step waits, only
  the lit square, card or button takes a tap. A step about the hint lights more than one
  thing (the lamp, the grid and the hint's bar, so that the marks and the sentence are
  not under the dimmed part); there the game itself lets through only the move the step
  waits for (2026-12-01). For a placement the game selects the person
  itself, so a tap on the lit square is always that person's.
- **Previous, Next and an X** (owner, 2026-12-03: "a previous/next button and a close
  button x instead of skip", "like the ones in the lightbulb hint"): the hint bar's drawn
  buttons. Previous (off on the first step) shows the step before with the page as it
  was when that step began: the board, the crosses, the selection, the undo history, the
  hint on the grid and its step, the extra statements and any notice
  (`CaseSession.snapshot`, one per step). Going back over a step that waited takes its
  move back. On a step that waits for a move, Next reads "Your move" ("Acum tu") and is
  off until the move is made (owner, problem 42).
- **The X closes the walkthrough; a button opens it again** (owner, 2026-12-03: "if you
  close the tutorial you cannot reopen it, so it should be a 'start tutorial' button at
  the bottom of the screen"). Once closed, the lesson has a full-width button at the
  bottom: "Resume tutorial" when it was closed after its first step, which reopens at
  that step with the board as it was when the step began (moves made since are put
  back); "Start tutorial" when it was closed on its first step or had ended, which starts
  at step 1 on an empty board; "Replay the lesson" when the walkthrough ran to its end
  (owner, 2026-12-03, audit A7: "Start tutorial" there cleared a finished walkthrough's
  board without saying so). None on a solved lesson. *The agent's decision:* the step
  reached, because who closes by mistake wants to go on; that step's board, because its
  words describe that board. Until 2026-12-03 "Skip" ended the walkthrough for the visit
  with no way back but leaving the lesson.
- **Back asks first** (owner, 2026-12-02): the phone's Back, or the bar's arrow once the
  walkthrough is closed (while it leads, the arrow is under the dimmed part), asks
  "Leave the lesson? You will start it again from the beginning." with Stay and Leave.
  Not on the first step with an empty board, and not once the lesson is solved: nothing
  would be lost. *Why:* Back left a lesson half done without a word (X_back).
- **A tap off the lit square** (owner, 2026-12-02): while a step waits for a move, a tap
  anywhere the step does not light (or on another square, where the step lights the
  whole grid) makes the lit place pulse in gold and the strip shake for 0.6 s, with no
  words. A step that is read takes no nudge. With the device's reduced motion
  (`MediaQuery.disableAnimations`; the app has no setting of its own) nothing moves: the
  outline only thickens for 0.6 s.
- A lesson starts with no extra statement open and saves none, because one step is the "+".
- **The menu in a lesson** (2026-12-01) is the menu of a case (which has no mode
  entries since 2026-12-02, APP-UX-017), greyed as a whole while the walkthrough leads
  (`AppMenu(enabled: ...)`). *Why:* a lesson is told in the story
  it was opened in, and a tap must be the one the step waits for.
- **No random-case button under the Tutorial tab** (owner, 2026-12-03: "tutorial should
  not have a Generate random case"). It stays under every level's tab; while a case is
  being made the bar stays in sight on every tab, for its Cancel. From 2026-12-01 to
  2026-12-03 it was under the Tutorial tab too, making a Very easy case.
- **A placed piece pulses** in a lesson as in every case (APP-GAM-015, 2026-12-03); while
  the walkthrough leads, the list does not scroll after it: the next step scrolls the page
  to what it lights.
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
- `test/lessons/lesson_screen_test.dart` (2026-12-02, 2026-12-03): at 360 x 780 and
  411 x 914, in every story, for every step: the strip is under the top bar the width of
  the screen, the map keeps its size, every lit place is on the screen and none is under
  the strip, a lit square is seen whole, and a lit card or line is not cut by the strip
  or the bottom; the tags of the areas a step names and the whole map are in view as far
  as they fit after what is lit (2026-12-03, A1); the tips of every solved lesson are
  seen line by whole line with the arrow when they scroll (A4); the last lesson's card
  says so and goes back to the cases (B7); "Replay the lesson" (A7);
  Previous, Next, the X and "Your move" greyed; Previous takes a move
  back; the X, then "Start tutorial" and "Resume tutorial" with the board of the step
  reached; a solved lesson shows no lesson card, its tips are
  in the solved card and "Next lesson" under them can be tapped at both edges without
  scrolling; Back asks, Stay stays, Leave leaves and the lesson starts again; a missed
  tap nudges (and with reduced motion nothing moves); the texts of lessons 9 and 11.
- `test/data/lessons_test.dart` (2026-12-02): the solver uses every statement of every
  lesson; every lesson keeps GEN-056 and GEN-057; lesson 4 needs *one free square*;
  lesson 9 counts Dan, never the ruby (GEN-059).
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

## The owner's rulings on the copy, 2026-12-02

- Lesson 9's two steps of that ruling, "Two on a chair" and "Suppose {V} is on the
  Lobby chair", went with its old case in the ruby round (2026-12-02): that case was
  solved only because the victim counted as a man (docs/History.md). The new lesson 9
  and the other lesson lines of the ruby round were **approved by the owner on
  2026-12-02** ("Approve, I'll check on the phone"; listed in
  output/progress/ruby_lessons_2026-12-02.md). Lesson 8's "More in one area" step came
  after that ruling and waits for the owner's look on the phone with the rest.
- Lesson 11, "Where {A} was": lights only the square that is left (column 3, row 1
  since 2026-12-02), not the one the step rules out.

## Open

- The copy of all 170 steps and tips (counted in `lib/lessons/lessons.dart` after the
  tutorial audit, 2026-12-03, when lesson 15 gained a step; 168 after the ruby round of
  2026-12-02, 170 before it, 159 before the "Solved" steps went), the titles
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
  landmarks (GEN-045; the map checks of `checkShipped` hold them since 2026-12-11). Lesson 3 shows an object of two
  squares; none shows one of three or one round a corner.
