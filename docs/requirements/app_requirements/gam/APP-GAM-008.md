# APP-GAM-008 — Tutorial

**Tags:** Gameplay, Onboarding
**Status:** 🟡 Built, copy proposed (written 2026-11-24, built 2026-11-26; amended with the owner's rulings of 2026-12-02 and 2026-12-03)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The first tab of the case list is a Tutorial of hand-written lessons, each a small case that shows one thing, with a walkthrough of steps that light one part of the screen at a time. The lessons cover the controls, every rule, every word of the glossary and every clue family the generator draws, and give tips for when the player is stuck. A step that explains has a Next button; a step that asks for a move waits for the player to make it. Every step can go back to the one before, and the walkthrough can be closed and opened again. The lessons are told with the cast of the chosen mode. (Owner, 2026-11-26. Until then the requirement asked for guided first cases and a card the first time a later rule appears; the card is still open, see below.)

## Why
A newcomer has five minutes and will not read a rules page. Competitors that introduce one clue type at a time are praised for it.

## Acceptance Criteria
- [x] A player can finish the first case without leaving the case screen
- [x] Every clue family the generator draws, both case rules and every control of the case screen appear in a lesson
- [x] The tutorial can be skipped and replayed
- [x] Every lesson has one solution, is solved by logic, and its steps fit its case (checked by machine)
- [ ] The copy is approved by the owner (TODO 99)
- [x] A word of a statement can be looked up in a glossary from the case (APP-UX-004; built 2026-11-27, "in" and the object words since 2026-12-01)
- [ ] A new word met in an ordinary case is introduced there by itself (TODO 100)

### The owner's rulings of 2026-12-02 (after the emulator run of 2026-12-01)

- [x] **One card at the end.** "When the lesson is solved its own card closes and any
  tip is shown inside the solved card, above one full-width 'Next lesson' button."
  The move that solves a lesson ends its walkthrough; what followed it (a tip, lesson
  10's line about the second area) is a *tip*
  (`LessonStep.tip`), shown in the solved card, which scrolls its tips and keeps the
  button in view. The eleven "Solved" steps are gone: the solved card says the same.
  `lessonProblems` refuses a step after the solving move and a tip before it.
  *Why:* two cards on top of each other at the end (L01_14, L08_13), and "Done" over
  "Next lesson".
- [x] **The lesson card never covers what a step lights.** "The lesson card must never
  cover a spotted square/object; move the card (top/bottom) or scroll so the spot is
  visible." Lesson 4's "{A} was beside a barrel" lights the barrel too. *Why:* "the
  square above the barrel" with the barrel under the card (L04_02). Since 2026-12-03
  the card is a strip under the top bar (below); the floating card that looked for a
  free band is in docs/History.md.
- [x] **Back asks first.** "Leave the lesson? You will start it again from the
  beginning." with Leave and Stay (the English approved by the owner; the six
  translations are agent drafts, TODO 142). Asked by the phone's Back and the bar's
  arrow once something would be lost: not on the first step with an empty board, not
  once the lesson is solved. *Why:* Back left a lesson without a word (X_back).
- [x] **A tap off the lit square answers.** "The lit square pulses and the lesson card
  shakes slightly (no text)." While a step waits for a move; a step that is read takes
  no nudge. Since 2026-12-03 it is the strip's note that shakes. With the device's reduced motion (the app has no setting of its own;
  `MediaQuery.disableAnimations`) nothing moves and the outline thickens in gold for
  0.6 s. *Why:* a tap off the lit square was ignored silently.
- [x] **Copy:** lesson 11, "Where {A} was" lights only the square left. All languages
  follow (drafts). (Lesson 9's two approved steps went with its old case in the ruby
  round, 2026-12-02; see below.)
- [x] **The ideas of the advanced tips** (owner, 2026-12-02: "Please teach in the
  tutorials, also the topics depicted in input/problem38 and 39"). Two lessons at the
  end, on boards and in words of our own: lesson 14, "Two in Two Columns" (two who can
  only be in the same two columns fill them, so nobody else is there; then a row only
  one can still reach; then a row with one free square, someone stands there before
  you know who), and lesson 15, "Crossing Squares" (someone with two squares in
  different rows and columns rules out the other two corners of their rectangle;
  three squares that all line up with one square rule it out). Each is built so that
  its idea is needed: the logic solver cannot finish lesson 14 without subset nor
  lesson 15 without intersection, and the test says so. English proposed, the six
  languages agent drafts (TODO 99, 142). *Why at the end:* the ideas are for when the
  simple reading stops, and new ids keep the saved ticks of lessons 1 to 13.
  Lesson 14's board was made again on 2026-12-02 when the solver learnt *one free
  square*: the old board fell to it without the subset. It now needs subset, then last
  in line, then one free square, and the test asserts all three.

### The ruby round (owner, 2026-12-02)

- [x] **No victim** (GEN-059, GEN-060): every lesson's silent piece is `silent` in
  `tool/lessons.txt` and reads "the ruby" ("the mouse", "the star"); who is
  looked for reads "the one who found the ruby" (owner, 2026-12-07, problems 109 and 110;
  "the thief" from 2026-12-02). Lesson 1's "The silent one" is "{TheV}": "Nobody says
  where {V} was."; lessons 7 and 8 say the ruby counts where the statement says so.
- [x] **Lesson 9 is a new case:** the counting step uses a man who is a suspect (Cora's
  one other man is Dan), and the ruby goes last by row and column. *Why:* the old
  case was solved only because the victim counted as a man, which no statement does
  now.
- [x] **Every statement of every lesson is used** (owner: "remove or make useful the
  unneeded statements of lessons 5, 8, 9, 11"): lesson 5's corner of an area places
  Dora, lesson 8's count is Dino's and places him, lesson 11's steps place Ben and its
  "more in one area" is gone. Lessons 4 and 10 keep the map rules (GEN-056: four trees
  in one field; GEN-057: the Bedroom on a grid called Cabin). Checked by machine.
- [x] The new English lines are approved by the owner (2026-12-02: "Approve, I'll check
  on the phone"); the six languages are agent drafts (TODO 142).
- [x] **More in one area, taught where it decides** (owner, 2026-12-02: "Yes, a short
  step in a lesson"): in lesson 8, "Counting the ruby, more were in the Garden than in
  the Lobby" is the statement that places Alex; without it the case has more than one
  answer (asserted in `test/data/lessons_test.dart`).

### The owner's rulings of 2026-12-03 (Romanian screenshots, input/problem40 to 45)

- [x] **A strip under the top bar instead of a card** (owner: "Top bar instead of
  card"; problems 40 and 43: the floating card covered the map and the cards it spoke
  of). The step's title, its text, the count and the buttons sit in a strip right
  under the top bar, part of the page, not over it. The map keeps the size it has
  without the strip (58% of the page under the bar) and the cards theirs: while the
  walkthrough leads, the map, the hint's bar, the notices and the cards scroll as one
  page under the strip, and on each step the page scrolls so that what the step lights
  (squares, a card, the rule lines or the statements about everyone above the cards) is
  in view below the strip. Nothing the step talks about is ever under the strip. A lit
  thing taller than the room under the strip (the whole list of cards) shows its top,
  and is lit as far as it is seen. The strip grows to its text (up to 60% of the page);
  where what a step lights needs the room (lesson 2's hint steps light the map and the
  hint's bar) its title and text are drawn a little smaller (86%), and only if that is
  not enough does it give up room, down to a line of text that scrolls (never for the
  list of all the cards, which shows its top). *Why:* no step's text scrolls at
  360 x 780 (the rule of 2026-12-02 for the card, TODO 175, kept for the strip at the
  lesson-text agent's request, 2026-12-03). Checked for every step of every lesson in
  every story at 360 x 780 and 411 x 914: each lit thing is on screen, below the strip,
  and no strip's text scrolls.
- [x] **Previous, Next and a close X, like the hint's bar** (owner: "tutorial
  walkthrough step should have a previous/next button and a close button x instead of
  skip"; "the buttons of tutorial mode should be like the ones in the lightbulb
  hint"). The same drawn buttons as the hint's bar: "Previous" (off on the first
  step), "Next" ("Done" on the last), and the X at the end of the row of buttons,
  where Skip was (the agent's decision: an X on a row of its own above the text, as
  the hint's bar has it, made the strip too tall for lesson 2's hint steps on a
  360 x 780 phone). *Previous puts back the step before as it was*: the board, the
  crosses, who is selected, the open hint and its step, the extra statements shown and
  any notice (a snapshot taken when each step is entered); on a step that waited for a
  move, going back takes the move away. The undo history goes back with it.
- [x] **"Your turn", greyed** (owner, problem 42: "when you are needed to do
  something, the next button should show the 'Acum tu' [Your turn] and be grayed
  out"). On a step that waits for the player's move the Next button stands where it
  always is, reads `walkYourMove` ("Your turn" in English, "Acum tu" in Romanian) and
  is off until the move is made, which moves the step on as before.
- [x] **Start or resume the tutorial** (owner: "In tutorial mode, if you close the
  tutorial you cannot reopen it, so it should be a 'start tutorial' button at the
  bottom of the screen"). Once the X has closed the walkthrough, a full-width button
  at the bottom of the lesson reopens it: "Resume tutorial" when it was closed after
  its first step, reopening at the step reached with the board as it was then (moves
  made after closing are put back, as Previous does); "Start tutorial" when it was
  closed on its first step or had ended, reopening at step 1 on an empty board. Not on
  a solved lesson, whose card has "Next lesson". *The agent's decision:* the step
  reached, because a player who closed it by mistake wants to go on, and the board of
  that step because every step's words describe that board.
- [x] **No "Generate a random case" on the Tutorial tab** (owner: "tutorial should not
  have a Generate random case"). The bar stays under every level's tab. *Why:* a lesson
  tab is for the lessons; a random case belongs with the levels.
- [ ] The English of "Start tutorial" and "Resume tutorial" approved, and the drafts
  of the seven other languages read (TODO 142).

### The owner's rulings of 2026-12-03, afternoon (the tutorial audit, output/tutorial_audit/proposals.md, sections A and B: "Apply all as proposed")

- [x] **A1. Keep what the step talks about in view.** "When the map fits under the strip,
  show all of it; otherwise keep every lit square and the tag of every area the text
  names in view." A step whose lit places and named areas fit with the whole map under
  the strip shows the whole map; a step that lights nothing shows the whole map (it
  speaks of the board). The tag of an area counts as named when the step's text, in the
  language in use, holds the area's name (the agent's reading of "the text names",
  2026-12-03: the name as the board writes it; an inflected name in another language is
  not seen, and the lit squares still are). *Why:* the page scrolled whole rows under
  the strip: lesson 13 step 4 showed only row 4 while naming the Hall and a corner;
  lesson 2 step 8 hid Bea's red piece; lessons 1, 6, 7, 8, 9, 12, 15 likewise. Checked
  for every step of every lesson in every story at 360 x 780 and 411 x 914.
  2026-12-04: when Close moved to its own row at the top of the hint bar (owner,
  problem 69), lesson 2's "Place Carl" (map and bar lit) was cut by the bottom of a
  360 x 780 screen by about 10 pixels; the bar of a lesson's last hint step now leaves
  out its row of buttons, in which nothing can be pressed there (docs/features/Hints.md).
- [x] **A4. The solved card's tips fit or scroll with a clear cue, never cut half a
  line.** When the tips do not fit, the box that shows them ends at the bottom of the
  last whole line that fits, and under it the drawn arrow points down while more is
  below; a tap on it scrolls on; the scrollbar stays shown (the agent's cue, 2026-12-03:
  the scrollbar alone was "easy to miss", findings_enus.md). *Why:* tips were cut mid-sentence in the cat and
  Christmas endings of lessons 8, 11, 13, 14 and 15.
- [x] **B7. The end of the tutorial.** After the last lesson the solved card says
  "That was the last lesson." (`words.lastLessonLine`) and has one button the width of
  the card, "Back to the cases" (`words.backToCases`), which goes back to the list. *Why:*
  lesson 15's solved card had no button and only the phone's Back left it.
- [x] **A7. "Replay the lesson".** When the walkthrough has run to its end (not closed
  by the X), the button at the bottom reads "Replay the lesson" (`words.replayLesson`)
  instead of "Start tutorial": it clears the board and starts at step 1. *Why:* "Start
  tutorial" after a finished walkthrough read as if nothing had been done, and cleared
  the board without saying so.
- [ ] The English of the three lines approved (owner's words in proposals.md B7, A7) and
  the drafts of the seven other languages read (TODO 142).

"How to play" was a sheet in the menu beside the Tutorial until 2026-12-01. The owner took it out of the app; the lessons are the one place the game is taught.

Since the night of 2026-12-01 (159 steps): lesson 2 teaches the hint on the grid in three steps ("Stuck?" waits for the lamp, "The marks" for the next reason, "Place {C}" for the one green mark; `Act.hint`, `Act.hintNext`), a piece that turns green or red is part of lessons 2 and 4 (since 2026-12-03 a wrong piece shows a corner X instead, APP-GAM-015), columns are numbers in every text, a square is named through `{sq:D3}` (APP-GAM-014), and a lesson always shows the numbers round its grid (APP-UX-010). About 75 lines of copy were retold and wait for approval with the rest (TODO 99, 128).

## Implementation
`lib/engine/lesson.dart` (the model and `lessonProblems`), `lib/lessons/` (the lessons, written by `tool/write_lessons.py` from `tool/lessons.txt`, and their three tellings), `lib/widgets/walkthrough.dart` (the strip and the overlay), `CaseScreen.lesson`, `LessonPage` (`lib/screens/lesson_page.dart`, 2026-12-03), `CaseSession.snapshot` (Previous) and the Tutorial tab in `lib/screens/`. See `docs/features/Tutorial.md`.

## Related Tests
- `test/data/lessons_test.dart` (2026-12-02: lessons 4, 14 and 15 need their technique;
  every statement used; map rules; lesson 9 counts a suspect)
- `test/screens/lesson_test.dart`
- `test/lessons/lesson_words_test.dart`
- `test/lessons/lesson_screen_test.dart` (2026-12-02: the card's place, the end, Back,
  the nudge, lessons 9 and 11)

## Related Requirements
- [APP-UX-004](../../app_requirements/ux/APP-UX-004.md) — Glossary and Object Guide in the Game

## Related Docs
- [features/Tutorial.md](../../../features/Tutorial.md)
- [GameRules.md](../../../GameRules.md)
- [Glossary.md](../../../Glossary.md)
