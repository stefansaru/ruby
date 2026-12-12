# Hints

**Status, 2026-12-02: hints are free and are told on the game's own
grid, one reason at a time, and a walk uses nothing it has not shown (GEN-052). Built; the sentences are proposed, not approved, and
nothing has been seen on a phone.** There are no coins and no ads: the owner ruled
on 2026-11-25 that the game carries no advertising, and the coin balance existed
only to be topped up by a rewarded video
([Monetisation.md](../strategy/Monetisation.md)). What is outstanding is in
[TODO.md](../../TODO.md).

> **Who owns what.** This page owns the hints and their flow.
> [APP-GAM-006](../requirements/app_requirements/gam/APP-GAM-006.md) is the
> requirement. The coin economy
> ([APP-GAM-007](../requirements/app_requirements/gam/APP-GAM-007.md)) is
> retired. What the hint was before (a page of pictured steps) is in
> [History.md](../History.md).

## What is free, always

**Tapping a clue shows what the clue means**: the squares that clue allows on
the bare grid, ignoring everyone else. This is not a hint. (Not built; the
linked words of a statement open the glossary instead.)
*Why:* it is the remedy for the genre's first complaint, ambiguous wording, and
a player must never pay, in any model, to learn what a sentence means
([APP-UX-002](../requirements/app_requirements/ux/APP-UX-002.md)).

## The hint: a walk on the grid (2026-12-01)

*Why (owner, 2026-12-01, with `input/problem15` to `problem18`):* "the hint
should progressively show on the map depending on which character is next to be
placed, the remaining places where that character can be, by gradually removing
from the available options, using respective justifications. In the case of Cora
[...] we should first indicate the tiles around the boat, and then highlight the
column B, leaving only the single tile for Cora" / "The letter 'C' should have
black background if it's more than one option." Ruled by question: on the game's
own grid, the hint page goes; when one square is left its mark turns green and
the player taps it.

### What the player sees

- **The lamp** in the bar of a case starts a hint about the next person the
  logic can place from the board as it stands. That person is selected.
- **Marks.** Every square where they could still be carries a small disc with
  their letter (a letter also when the game shows heads; "?" for a thing without
  a letter). **Black while more than one square is left, green and a little
  larger when one is left.** A mark is smaller than a placed piece and has no
  badge, so that nobody takes one for the other.
- **A bar pinned above the cards**, laid out as the owner asked (2026-12-01,
  `input/problem27.jpeg`): "Step n of m" on top, with **Close** in the note's top
  right corner on the same line; the sentence; **Previous**, **Next** and "Last
  step" (on a long walk) under it. The note grows with its sentence up to its
  share of the screen; a longer sentence is cut at its last whole line with an
  arrow under it that scrolls on (as the tips of a solved lesson, `TipsBox`;
  2026-12-04, after the longer sentences of GEN-068 were cut mid-line with no cue
  and "Last step" stood in the middle of the text). *Why the corner* (owner,
  2026-12-04, `input/problem69b.jpeg` to `problem69d.jpeg`): "please also move the
  "x" in the hint subwindow to be on the top right corner, it currently appears to
  be slightly down, not exactly where it's supposed to be" (until then Close stood
  beside the sentence, under the line of the count).
  In a lesson, where Previous is always off and the last step has no Next, the
  last step's bar has no row of buttons (2026-12-04). *Why:* Close's own row made
  the bar taller, and on a 360 x 780 phone lesson 2's step "Place Carl" (the map
  and the bar lit together) no longer fitted under the strip (APP-GAM-008, A1); a
  row in which nothing can be pressed was the room to give back.
  Previous goes back one step with the marks exactly as they were (a step is a
  picture of its own, nothing is undone); it is there but off on the first step.
  The lamp again does what Next does. At the last step there is no Next, and the
  lamp changes nothing. The bar has its own share of the screen (a third of its
  height at most): a long sentence scrolls inside it and the buttons stay put.
- **Each step takes away the marks its reason rules out.** The squares a step
  takes away show a faint mark struck through for that step and are gone in the
  next. The first step that removes anything starts from every free square, so it
  shows only what it leaves: a struck mark on all the others would bury the
  picture (owner: "simply show the grid around the boat").
- **One step per statement** (owner, 2026-12-01, problems 24 and 25): a
  statement that rules out squares of several people ("She was the only cat who
  was beside a fence") is one step, which takes all of them away at once: the
  person's own marks as usual, everyone else's as small struck marks with their
  letter. *Why:* the same sentence shown in two steps in a row, once for Bea and
  once for Eva, read as a repeat. A sentence is never shown twice in a row (a
  tested property over every walk).
- **What a step speaks of is lit** (owner, 2026-12-01, problem 26: "highlight
  it"): a row or column named by a statement or by the solver is lit from end
  to end (a row that must hold someone, the line all of someone's squares are
  in, the lines a group fills, the row and column of somebody placed); a single
  square the sentence names is lit the same way (the square two of someone's
  squares cross on, the square of somebody placed, a square a dead end rules
  out); an area a statement or a count speaks of is lit with its outline; the
  squares of the objects a statement names are ringed. Somebody else a step
  rests on is shown where they can still be, as small pale marks with their
  letter in the lower right corner of each square (the tabs with the area names
  hang from the top and the left), four to a row when several share a square.
- **With the last step** the bar also says "One square is left for **Cora**."
  and the one green mark swells and settles three times, once, over about 2.4
  seconds, then stands still. It does not move at all when the device asks for
  no animations. *Why once:* a mark that pulsed for ever would never let the
  screen come to rest (and no test could wait for it).
- **Nothing is placed for the player.** They tap the green mark themselves.
- **What ends a hint:** placing or lifting anybody (if it is the hinted person on
  the hinted square the hint simply ends, and the piece is green), Start again,
  Close, leaving the case, changing the language in the menu (the menu has no story since
   2026-12-02, APP-UX-017).
  Asking again starts a new hint from the board as it is then, at its first
  step.
- **Two grids:** the same marks are handed to both grids and each draws those
  on its own squares. **Zoom:** the marks are part of the grid and are enlarged
  with it.
- **On a solved case** the lamp says "This case is solved."

### The order of the reasons

1. **In a liar case, the liar is named last** (owner, 2026-12-09, R10 b; GEN-026):
   the walk first tells what needs no lie (the solver's steps with the false
   statement held back, `solveLieLast`), then "Exactly one statement is false: try
   each one as the lie. The false statement is **Ben**'s: ...", with the step that
   rests on it or, when none does, as the walk's last step. The false statement is
   used as its opposite and is never quoted as something Ben said. *Why:* until
   then that line opened every walk, and the first hint gave the case's key away
   with no reason (campaign F F08).
2. **The person's own statements that speak of a square by itself**, in the
   order of their card (in an area, on or beside or in front of something, a row
   or column, an edge or corner, sees, has something in the row...). One step per
   statement: "**Cora** said: She was beside a **boat**." leaves the marks round
   the boat, "**Cora** said: She was in **column 2**." those in that column.
   **A statement whose squares the taken rows and columns and the other told
   statements take anyway is not told** (owner, 2026-12-10, TODO 305: "the minimum
   steps necessary"; until then every statement that took a square was told).
   Decided in the order of the card, each against the taken lines, the statements
   kept before it and every statement after it, so that the kept ones together take
   what all of them took; what the dropped statement ruled out for the others is
   told by the solver's own step when a later step needs it. *Why:* "**Eli** said:
   He was on the **edge** of the grid.", taking one square that a placed person's row
   took too, read as a step for nothing. Measured over every walk of every pack and
   lesson on 2026-12-10 (25,585 walks, 121,243 steps): 666 such statements in 643
   walks; no other step is told for nothing: a solver step is told only when a later
   step or the person's square rests on it (GEN-052), and 42,873 of the 77,553 solver
   steps narrow somebody else first, which is that chain and stays.
3. **The rows and columns of the people already placed**, as one step that names the person: "**Bea** was not in a row or column that is
   already taken." (owner, 2026-12-04, problem 70: the step said only "Not in a row or
   column that is already taken." and did not say whose marks it took away.)
4. **Whatever else the solver needed**: its own steps replayed in its order
   (statements about other people, a row that must hold someone, the other
   techniques of [Techniques.md](../Techniques.md)): the steps that rule out the
   person's squares, and before each, the steps that ruled out what it rests on,
   and so on back (2026-12-02, [GEN-052](../requirements/gen/GEN-052.md)).
   *Why (owner, 2026-12-02, on the campaign sweep):* "address first the two,
   ensure it is specified in the requirements what is expected, then implement
   fix, and test it too." The sweep re-derived each step from only what the walk
   had shown and found 330 cases with a step resting on something never shown
   (normal-082: Eva's "alone" took four squares from Dana, resting on Eva's
   untold "beside a potted plant") and 455 resting on another person's marks
   never explained ("Column 3 must hold someone, and only Eli can still be
   there", with no step saying why Dana had left column 3). What a step rests on
   is worked out square by square (`lib/engine/hint_support.dart`): a placement
   rests on every square its person lost; "must hold someone" on every square
   any other person lost in that line; a crossing on the squares its person lost
   off the crossing; a statement about two people on the squares of the other
   that would have gone with the one ruled out; a count on the squares that make
   it certain; a statement checked whole on the squares its proof ran into; a dead
   end on the fewest earlier steps that still lead to it, found by asking the
   solver again (`deadEnd`).
   **Consecutive uses of one statement are one step** (owner, 2026-12-09, R13 a):
   a statement used again later is told with its earlier use when the later use
   rests on nothing told in between (and at the later place when nothing in between
   rests on the earlier one, 2026-12-02). Over the packs of 2026-12-09, walks that
   tell one statement twice went from 434 to 295 of 12,720.
   **A square that breaks none of the person's statements** (the card's bare "Wrong
   square.") is told only "This square does not fit: other statements rule it out."
   since 2026-12-11, night (TODO 130; see "A wrong placement").
   Earlier (2026-12-01): a row or column that only one person can still be in
   was told after the one step that took each other person's last square in it. *Why:* "The Wrong Parasol" (problem 29) said "Row 1 must hold
   someone, and only **Bea** can still be there" while row 1 looked open to the
   victim too; the step that put the victim in column 5 (its square in row 1 is
   a big rock) had been left out, and the owner took the case for one that needs
   a guess. It does not: the logic solver finishes it from the empty board.
   The solver's own steps on one statement, person by person, are told as one.

A step of the solver is told only when something it takes away is needed: for the
person, or for a later step that is told. It then shows everything it rules out
that follows from what was shown before it, for everyone (one step per
statement), and nothing that does not. The marks it shows for others are what the
walk has shown of them. A statement the solver used twice is told once, at the
later place, when nothing told in between rests on what it showed the first time
(2026-12-02). The walk ends with exactly one square left.

**What a step says** (2026-12-02, TODO 186; the dead end and the group approved by the owner the same day, the group in the simpler form he chose; "its area" proposed). The words "dead end" are never said to the player (owner, 2026-12-02):
- a dead end names what goes wrong, from what was shown: "If **Anna** were on
  **column 4, row 1**, **Ben** would have no square left, so **Anna** cannot be
  there." (or "nobody could be in **row 3**", "**Ben** and **Cora** would have
  fewer rows or columns than there are of them", "what **Ben** said could not be
  true", "what the **ruby**'s card says could not be true", the find named since 2026-12-02); the square, the line and
  the people it speaks of are lit or shown;
- a group names its people and lines: "**Ben**, **Cora** and the **wallet** fill
  **rows 4, 5 and 6**, so nobody else can be there." (the owner's simpler sentence of
  2026-12-02);
- the find's rule says "its area" ("Only one person found the ruby, so its area holds the
  ruby and exactly one person."; "the victim's area" until 2026-12-02), not "that area",
  which pointed at nothing when the area was not yet one the grid could light;
- the areas of "more were in the Bridge than in the Cabin", of the false
  statement of a liar case, and of a rule line of the case (rule 8 below,
  since 2026-12-06) are lit;
- a step that cites a statement about others (the only one who, everyone else,
  a count, a group) and takes one to three of the person's squares names each and
  says why: "**Column 6, row 2** is beside a **seat with a table**, so **Anna**
  cannot be there."; a step of a "beside" statement says of a square of the
  person's that is on such an object (two at most): "**Column 5, row 2** is on the
  **seat with a table**, and **on** is not **beside**." (owner, 2026-12-04,
  problems 69a-d: "i do not understand how anna is supposed to be there based only
  from the hints"; GEN-068; proposed copy). A counting step whose count only the
  hinted person and as many others as it needs can still meet says so first: "Only
  **Frosty** can still be on a **log**." (owner, 2026-12-09, R12 a); The grid is unchanged: the square
  taken is a struck mark, the one left a mark (green when it is the last), and the
  object ringed, which already tells them apart.

### A wrong placement

*Why (owner, 2026-12-01):* "In case of a wrongly placed character, we should
tell in the hint why the character is wrongly placed. We should then state remove
it from that tile and place the character elsewhere".

If a piece stands on a wrong square the hint is about that piece (the first of
them, when there are several), its square is framed in red, and the hint gives
the first reason that applies, in this order:

- **(a) A statement of theirs is not true there**, quoted: "**Cora** said: She
  was beside a **boat**. This square does not fit that statement." A statement
  about somebody else counts when that somebody is placed right. Not in a liar
  case: there a statement that fails may be the lie.
- **(b) Somebody placed right takes the row or the column, or touches** in a
  no-touch case: "**Ben** is already in this row, so **Cora** cannot be."
- **(c) The square fits what they said and is still not theirs.** The hint says
  only "This square does not fit: other statements rule it out." (owner,
  2026-12-11, night, batch 1, TODO 130: "a hint about a wrong placement says only
  that other statements rule the square out, never another person's square"; the
  same line for the find, which makes no statements). *Why:* from 2026-12-01 to
  that night the hint walked the solver's steps that rule the square out, and one
  of them could say where somebody not yet placed stands ("**Ben** is on
  **column 2, row 3**, so ..."): a hint about one piece gave away another's
  square. The walk opened, from 2026-12-09, "This square breaks none of
  **Cora**'s statements; here is why it is still wrong:" and closed "So this square
  is not one of those left for **Cora**." (docs/History.md). No marks: the card's
  bare "Wrong square." and this line are the whole reason. One exception: a
  rule of the case that keeps them out of that room or off its object (GEN-071,
  "Reindeer stay only in the Yard.") is said in its place, with its rooms lit: it
  names nobody's square.

It always ends with its own last step: "Take **Cora** off this square and place
her elsewhere." The hint lifts nobody.

### Rules

1. **A hint is the next step of the logical solver from the player's position**,
   never a look-up of the stored solution. *Why:* the hint must be a reason, and
   a reason has to follow from what is on the board. The square a walk ends on is
   the solver's own (`LogicStep.placed`).
2. **The walk decides nothing by itself.** A mark is taken away by a statement's
   own truth test on that square (`CellTest.test`) or by a step of the solver
   (GEN-026). *Why:* a hint that reasoned on its own could disagree with the
   rules.
3. **If the board contradicts the solution, the hint is about that first.**
   *Why:* explaining a next step on a wrong board would teach a falsehood. The
   stored solution is read for this (who is wrong, and which placed people the
   reasoning may build on) and for nothing else.
4. **Nothing is ever placed or lifted by a hint.** *Why:* owner's ruling; the
   player's own hand makes the move.
5. **A hint can be reread until the board changes**: asking again without moving
   anyone gives the same walk; the solver runs once per board.
6. **A hint is never held back by a timer, a count per day or a balance.**
   *Why:* the game has no energy and no coins (Monetisation.md rules 3 and 8).
   If the owner later decides to sell something hint-like, this rule is
   reworded first.
7. **A hint rests only on the statements on the cards, never on an extra**
   (GEN-065, 2026-12-03): every step cites a shown statement or a rule, and
   the hint and its walk are the same whether the player has opened every
   lightbulb or none. *Why:* the owner met a hint citing Bea's "only she was
   beside a rug" with Bea's card scrolled away, and asked whether it was an
   extra the player had not asked for (`input/problem57.jpeg`,
   `problem58.jpeg`); it was on her card, and now a test over every case of
   every pack, the lessons and the books holds it.
8. **A step that rests on a rule of the case says the rule** (GEN-071,
   2026-12-05): a Christmas reindeer or Frosty ruled out of a room is told
   the case's own rule line, which names its areas and objects ("Reindeer
   stay only in the Paddock.", "Frosty doesn't go in the Kitchen."; problem
   102, the same evening; until then "Reindeer stay out of houses, shops
   and halls." or "Frosty never goes indoors."). **It lights the rooms the
   line names** (owner, 2026-12-06, TODO 250 d, ruled "Hint lights the
   rooms"), with their outline as any area a step speaks of: the rooms it
   bars ("Frosty doesn't go in the Kitchen." lights the Kitchen), or the
   open ones when the line says "only" ("Reindeer stay only in the
   Paddock." lights the Paddock, while the struck marks fall in the other
   rooms). The rooms are the line's own (`barredLine`), so what is lit is
   what is read. *Why:* the owner saw a hint name the rooms and light none;
   until that day it lit none, because the general line of 2026-12-05
   ("Reindeer stay out of houses, shops and halls.") named no room of the
   case, and a lit area the hint does not name misleads. The objects the
   line names ("never on the chair") are not ringed: not asked. The rule is a piece of the solver
   like a statement about one person (cited by its own index, -3 and on). A wrong
   placement in a barred room is told that rule alone (reason (c); until 2026-12-11,
   night, walked to that step). *Why:* the owner
   asked for the rules to be shown; a hint that took squares away for a reason
   it did not say would read as a guess.

### Where it is in the code

- `CaseSession.hint` in `lib/engine/session.dart`: who the hint is about, the
  solver's steps before their placement, or the wrong placement.
- `Supports` in `lib/engine/hint_support.dart`: what each square a solver step
  rules out rests on (2026-12-02, GEN-052); `deadEnd` and `DeadEnd` in
  `lib/engine/logic_solver.dart`: a dead end asked again of what was shown, and
  what goes wrong in it (`LogicStep.deadEnd` carries it to the sentence).
- `hintWalk` in `lib/engine/hint_story.dart` returns a `HintWalk`: the person,
  the square, `start` (every free square), the `steps` and the `closing` line. A
  `WalkStep` has the sentence, the marks `before`, those `removed`, the `clue` it
  cites, `lines`, `objects`, `others` (left for the others), `gone` (taken from
  the others), `squares` and `areas` lit, the `technique` of the solver's step it
  tells, and the `spot` of a wrong placement.
  `WalkCause` says where a step has its reason from (`words`, `ownStatement`,
  `taken`, `solver`, `fallback`); `WrongReason` which of the three reasons a
  wrong placement was given (`statement`, `clash`, `walk`).
- The sentences are members of `Wording` (`step`, `hintTaken`, `hintOneLeft`,
  `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintRuledOut`,
  `hintTakeOff`, `hintStepOf`, `hintLastButton`, `hintPreviousButton`); English in `lib/engine/lang/en/en_story.dart`.
- `GridMarks` and `CaseGrid.marks` in `lib/widgets/case_grid.dart` draw the
  marks and what a step lights (the marks themselves and the count on a tab in
  `lib/widgets/hint_marks_paint.dart` since 2026-12-12); `TechniqueLabel` and
  `chosenMarks` in `lib/screens/hint_bar.dart` the label and a long press's marks; `_hint`, `_nextHint`, `_previousHint`, `_marks` and `_hintBar` in
  `lib/screens/case_screen.dart` are the lamp and the bar.
- **When the solver's steps do not leave one square** the walk ends with a step
  that takes the rest away without a reason, "Only this square is left for
  **Cora**." (`WalkCause.fallback`). It exists so that a hand-written case that
  needs guessing still gets help. **It happened in a shipped case with a liar**
  until 2026-12-11, night: such a case is solved by logic from the empty board
  (GEN-014), but with some people already placed the solver's test of each
  statement as the lie could come to no end, and `CaseSession.hint` then named the
  next person from the stated answer with no steps (`christmas-expert-077` of the
  packs of 2026-12-01, at its fourth hint; one walk in 8540). Since that night the
  split uses the people placed (owner, batch 1, TODO 133; GEN-026,
  `liarCandidates`): a statement their squares break is the lie and the only one
  tried, one they make true is not tried. That walk keeps its reasons
  (`test/engine/liar_split_test.dart`), and no correct board of the liar cases of
  the packs of 2026-12-11 stops (5544 tried). The session's way out stays, for a
  hand-written case; the walk test still counts such walks and allows one in a
  thousand.

<!-- NUMBERS --> After the hint order round of 2026-12-02 (GEN-052): the campaign
sweep's 47,248 walks have 0 steps resting on something not shown (before: 1296 and
1569 walks). Over every board along the solver's and the card order (13,891 walks,
`output/walk_lengths.dart`): 4.25 steps on average (4.23 before), median 3, 90% at
10, 30 at most (27 before), 700 over 12 (689 before); wrong-square walks 2.60 on
average (2.91 before), 25 at most (35 before). The walks take about twice the time
(37 s for the 13,891 against 17 s), most of it in dead ends.
After the hint round of 2026-12-01 (one step per statement, the
steps a row that must hold someone rests on): 8540 walks, 4.76 steps on average, 32 at
most (`christmas-huge-054`), no fallback. From 12065 partial boards (every prefix of the
solver's order in every shipped case, and three random correct boards each) every walk
reaches one square (`test/engine/hint_reach_test.dart`, 14 s). Of the solver's
intersection steps in the shipped packs, 1374 cross (and were told as "in one line"
before) and 2495 are in one line. Before that round: measured on the packs as remade on the night of 2026-12-01, by
`test/engine/hint_walk_test.dart`: 8540 walks over 1213 cases (every case and lesson
walked by its hints from the empty board to the solved one), 4.32 steps on average,
32 at most (a Very hard Christmas case), and **one** walk that ends on the fallback
step: `christmas-expert-077`, a case with a liar, at its fourth hint. (On the packs
before that night's remake: no fallback, 4.37 on average, 34 at most.) Wrong
placements, three drawn at random per case: 2334 explained by a statement, 774 by a
row, a column or a touch, 531 by the steps that rule the square out.

### A long hint

While more than three steps are still to come the bar has a small button, "Last step"
(proposed copy, TODO 140), that goes straight to the last step: the one green mark, or
the instruction to take a piece off. Not in a lesson, which walks step by step. The
count, the buttons and Close are a Wrap: on a narrow phone, or in a language with long
words, the buttons go under "Step n of m" and never out of the card (2026-12-01, the
fifth round; it answers part of TODO 129, which stays open for the walk itself).

### In the tutorial

Lesson 2 teaches the hint. "Stuck?" / "Tap the lamp for hints." (the owner's
words) waits for the lamp (`Act.hint`); "The marks" waits for the next reason,
by the lamp or by Next (`Act.hintNext`), with the lamp, the grid and the bar all
lit so that the dimmed part of the screen hides neither the marks nor the
sentence; "Place {C}" asks for the one green mark, with the grid and the bar
lit. While a walkthrough leads, only what the step waits for answers: a tap on a
square, on Start again or on a card inside the lit part does nothing.
`lessonProblems` fails a lesson whose `hintNext` has no further step to show.
See [Tutorial.md](Tutorial.md).

### Known limits (2026-12-01)

- **A walk can be long on a very hard case** (30 steps at most since 2026-12-02;
  700 of 13,891 walks along the solver's and the card order are over 12): every
  step is now needed by a later one. The owner ruled on 2026-12-02: "Leave them
  long, as long as they explain clearly step by step, what is going on" (TODO 129,
  closed).
- **A statement can come back** later in a walk (948 walks in the sweep), when a
  step in between rests on what it showed the first time: told once, the later
  step would use something not yet shown.
- **The name of the technique is not said**, and a counting step is told by its
  statement only: the marks show what goes. (A group and a dead end say who and
  why since 2026-12-02.)
- **Reason (c) of a wrong placement can say where somebody not yet placed
  stands**, when the reasoning that rules the square out needs it ("**Ben** is
  on **column 2, row 3**, so ..."). TODO 130.
- **The name of the technique is said by a label** on each step of the solver since
  2026-12-12 (batch 9), and a counting step about one area shows its count on the
  area's tab; a counting step that lights no area is still told by its statement
  only.
- **No hint about a person the player chooses**: the hint is about the next
  person the solver can place. A long press on a card (2026-12-12) shows where the
  person can still be, without a reason.
- **The sentences are proposed, not approved** (TODO 128), and **nothing has
  been seen on a phone** (TODO 127): sizes of the marks on a 12 by 12 grid, the
  pulse, the bar over the cards.

## Also built

- **Right or wrong is shown at once** on every placed piece, green or red with
  a tick or a cross
  ([APP-GAM-015](../requirements/app_requirements/gam/APP-GAM-015.md)); the
  card of somebody on a wrong square says, in one line, "Wrong square: " and the
  first reason the hint gives ("Wrong square: Beth shares row 2 with Anna.";
  owner, 2026-12-02; until then "Incorrectly placed."); with no plain reason (a
  square only a hint's walk rules out) just "Wrong square." (owner, 2026-12-08,
  input/3: the lightbulb beside the checklist adds a statement and does not show
  why; "Wrong square: the hint shows why." earlier that day)
- **Statements show a tick or a cross** as people are placed: a tick when the
  placements fit the statement, a cross when they contradict it, an empty ring
  until then. A statement about everybody else ("the only one beside a chair",
  "alone", counts) is ticked when it fits the people placed so far, and that
  tick can turn into a cross when someone else is placed (owner, 2026-12-01;
  [GEN-036](../requirements/gen/GEN-036.md)). Neither the hint walk nor the
  magnifying glass reads the marks: both work from the placements and the
  certified solution.
- **Extra statements.** A "+" on a character card reveals one more true
  statement by that person. Free. Whether these are ever sold is open (below).

## The hint ladder (plans, not built)

The design target of 2026-11-24 was three hints of rising value, chosen by the
player, all free. The walk on the grid took its place; what is left of it as a
plan:

| Idea | What the player would get | State |
|---|---|---|
| **Show squares** for a suspect the player chooses | Every square that suspect can still occupy, given all clues and everyone placed. | Built 2026-12-12 as a long press on the card, at the first reading of the board (below, "Proposed (2026-12-10, night)"). |
| **Who is next**, with the technique's name | "Look at Ben", "Look at row 3": no square given away. | Half: the hint selects the person; since 2026-12-12 each step names its technique by a label. |
| **Explain and place** | The step in words and a **Place** button. | The words are the walk. The Place button is ruled out (owner, 2026-12-01: the player taps the green mark). |

The technique names would be the ones in [Techniques.md](../Techniques.md) and
in the glossary; the hint text comes from the wording, like clue text.

### Proposed (2026-12-10, night); ruled and built (2026-12-12)

**Ruled (owner, 2026-12-11, night, batch 9 of the multiple-choice answers, TODO 25): "all
as proposed"**: the label per step with a glossary card per technique (ten new cards, every
language), the three pictures of why, and the long press on a person's card. **Built on
2026-12-12** as written below, with these choices of the agent's where the proposal left
room (the owner was asleep):

- **The label** is the technique's glossary title in a thin frame, in the theme's small
  label font, right of "Step n of m" on the bar's top line (`TechniqueLabel` in
  `lib/screens/hint_bar.dart`); it is on every step of the solver except the person's own
  statements (a solver step of their own statement too), and on the liar's last step
  ("One statement is false"). Not on the closing line: "One square is left for **Cora**."
  is said under the last step, which keeps that step's own label. In a lesson the label is
  shown and does not open (a tap there must be the tap the walkthrough waits for). The id
  of the card is `tech_<technique>` (`techniqueTerm`, `lib/engine/glossary.dart`), carried
  by the step (`WalkStep.term`), so the view only draws it.
- **The count on the area's tab** (`WalkStep.count`, `StepCount`): for a counting step that
  lights one area and cites the find's rule (need 1: the people other than the find),
  "with exactly N others" (need N, the others the statement's selector counts), "alone
  with" (need the number named) or a count of an area (need its number); "have" is the
  number of those people the walk has shown can be nowhere else (placed, or every mark in
  that area), before the step. "Alone" has none ("1 of 0" would read as nonsense). Drawn as
  a small badge just past the tab's slanted end, in the tab's face: green when the count is
  met, red when more are there than it names, dark while fewer are (`paintTabCount`,
  `lib/widgets/hint_marks_paint.dart`). Proposed copy "2 of 2" (`Wording.hintCount`).
- **The shared rows' people** (`WalkStep.group`): the group's marks (the step's "others")
  are filled with each person's own colour (`personColor`, as their head on the cards)
  with a white letter; the hinted person's own marks stay black.
- **The dead end's chain** (`WalkStep.chainOf`, `chain`, `chainCut`; `DeadEnd.chain` from
  `deadEnd` in `lib/engine/logic_solver.dart`): only for a dead end in which somebody other
  than the person supposed is left with no square, their squares (as the walk has shown
  them) in the order the solver's steps took them, those of the step that emptied them last
  by number; six at most (`chainAtMost`), drawn as struck small marks with their letter (not
  also as pale marks), and when there were more the step's sentence ends with " …".
- **The long press on a card** shows that person's open squares
  (`CaseSession.openSquaresOf`, `openSquares` in `lib/engine/logic_solver.dart`): every
  square that can hold someone, less the rows and columns of the people placed right (and
  their neighbours in a no-touch case), less what the person's own statements and the
  case's rules about them rule out, each tested square by square (the solver's
  single-person pieces, `Atoms`). Nothing is followed further. *Why not the solver's full
  candidate set:* from the empty board the logic solver solves every shipped case, so its
  set is the one answer square, a give-away; the first reading is what the proposal
  called "the walk's first picture for anyone, on request" and what a player with a
  pencil draws. In a liar case the person's statements are left out (any of them may be
  the false one). The person's own piece, placed or not, does not count; a wrong piece
  narrows nobody (as the hint, only people placed right count). The marks are the walk's
  black marks (green when one is left); the sentence "**Cora** can still be on these
  squares." stands in the notice above the cards with its Close. A tap on a card, a
  placement, Start again, the lamp or Close puts it away; not during a lesson's
  walkthrough.

What follows is the proposal as the owner approved it.

**1. The technique's name on a step.** Each step of a walk already carries the solver's
`technique` (`WalkStep.technique`, null for the person's own statements and the taken
lines). Proposal: a small label in the step's bar, right of "Step n of m", in the game's
small font, saying which way of thinking the step is, with the glossary's name for it so
that a tap opens its card. Names, from [Techniques.md](../Techniques.md) and the glossary,
one per `Technique`:

| `Technique` | Label (proposed) | Shown on |
|---|---|---|
| `clue` | *Statement* | a step that tells a statement (the person's own, or somebody else's) |
| `single` | *One square left* | the closing line; the placements the walk replays |
| `lastInLine` | *Last in the line* | "Row 3 must hold someone, and only Ben can still be there." |
| `oneFreeSquare` | *One free square* | "Column 1 has one free square left, so ..." |
| `intersection` | *Every square in one line* | "Every square left for Ben is in column 2 ..." |
| `pair` | *Two people together* | a step on a statement about two people |
| `subset` | *Shared rows* | "Ben, Cora and the wallet fill rows 4, 5 and 6 ..." |
| `counting` | *Counting* | a step on alone, with, others, a count, "more", the find's rule |
| `whatIf` | *Try it and see* | a dead end: "If Anna were on column 4, row 1 ..." |
| `liarSplit` | *One statement is false* | the liar's step of a liar case |

*Why a label and not a sentence:* the step's sentence already says what happens; the name
is for the player who wants to learn the move and look it up. The glossary has no card
for a technique today (docs/features/Glossary.md: terms, objects and areas), so each label
would need one, a card of two or three sentences from Techniques.md's examples: ten cards,
new copy in every language. *Why not on the person's own statements:* "Statement" on every first step would be noise; proposed only on
the solver's steps, so the label appears when the reasoning begins. The owner may prefer
no label at all: Hints.md rule 2, the walk decides nothing, holds either way.

**2. A picture of why.** Three kinds of step are told in words and shown only by their
struck marks; each would get one more thing lit, drawn by `GridMarks` with what it already
has (lines, squares, areas, rings), so no new drawing primitive:

- *Counting* ("Only one person found the ruby, so its area holds the ruby and exactly one
  person."; "Exactly two others were with Dana"): light the area's outline (done for
  "more" and the rules since 2026-12-06) **and show a small count on the area's tab**, "2
  of 2" in the tab's corner, people placed or certain over the number the statement names.
  *Why:* the owner's problems 69a-d were about not seeing why a count was full.
- *Shared rows* (`subset`): light the lines the group fills (done) **and the marks of the
  group's people in those lines in their own colour** rather than the pale "others" marks,
  so that the player sees the three people and the three rows as one block.
- *Dead end* (`whatIf`): the square tried is lit (done); **draw the chain**: the squares
  the supposition takes away for the person who ends with none, as struck marks with that
  person's letter, in the order the solver found them. `DeadEnd` already lists the steps
  it rests on (`deadEnd` in `lib/engine/logic_solver.dart`); the walk would hand them to
  the marks as `gone`. A long chain would be cut at six squares with "..." in the bar.

**3. Squares for a person the player chooses.** A long press on a card (today a long
press on an object's card opens it, 2026-12-04) would show, on the grid, every square that
person can still be on given the statements and the people placed, as the walk's black
marks, with the bar reading "**Cora** can still be on these squares." and a Close. Nothing
is placed, nothing is explained: it is the walk's first picture for anyone, on request.
*How:* `CaseSession.hint` runs the logic solver from the board; the solver keeps the
squares still open per person (`_Solver.cand` in `lib/engine/logic_solver.dart`) and
returns only the placements (`LogicResult.pos`), so handing out one person's set is a
small addition to the engine, no new rule. *Why free:* it is a
reading of the board, not a step of the answer; a player with a pencil and the crosses of
X mode can draw it by hand today.

**4. The rest of item 25's list.** Item 108 (lesson 2 and the menu) was merged into 269 on
2026-12-08 and the hint part is done; item 129 (long walks) was closed by the owner on
2026-12-02 ("Leave them long"); item 130 (a wrong-square walk can name where somebody not
yet placed stands) was ruled on 2026-12-11, night: "say only that other statements rule the
square out" (built that night, "A wrong placement" above). With those, item 25 would close when the
owner rules on 1 to 3 above.

*Order of building, if approved:* 1 (a label, half a day), 3 (a day, engine first), 2 (the
counting tab, then the dead-end chain; the shared rows last, as the marks' colours are
the mode's).

## Open, for the owner

- **Whether extra statements or hints are ever sold.** The owner said on
  2026-11-25: "perhaps these hints could be purchased at some point, for now
  they could be free." Recorded as open, not decided
  ([Monetisation.md](../strategy/Monetisation.md)).
- Whether a solved-with-hints case is marked differently from a clean solve.
- Whether a case solved with extra statements is marked differently.
- The hint sentences (TODO 128). (How long a walk may be: ruled 2026-12-02, long
  is fine while every step explains itself; TODO 129.)

## No longer true

Until 2026-11-24 this page planned a coin balance (a starting grant, a grant per
first solve, a grant per rewarded ad), a price per hint step, and an ad flow in
which a rewarded video paid for a hint the player could not afford. All of that
is retired with the ads ([Ads.md](../architecture/ads/Ads.md),
[History.md](../History.md)).

From 2026-11-29 to 2026-12-01 the hint was a page of its own: one card per step,
each a sentence over a small map, the last step covered until "Show the square".
Replaced by the walk on the grid ([History.md](../History.md)).
