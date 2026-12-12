# Techniques

Written 2026-11-24. A technique is one named way of ruling squares out. The logic solver
(`lib/engine/logic_solver.dart`) knows the techniques below and nothing else. It does three
jobs with them:

- **It proves a case needs no guessing.** A case ships only if the logic solver finishes it.
- **It grades the case.** The tier is decided by the hardest technique the solver had to
  use (`docs/Levels.md`).
- **It explains hints.** Every step it takes is recorded (technique, person, clue,
  squares ruled out, square placed), which is what a hint needs to say.

The solver always tries the techniques in the order below and restarts from the top after
any progress, so the path it records uses the gentlest technique available at every moment.
*Why:* a case is as hard as the hardest step you cannot avoid, not the hardest step that
happens to work.

## How the solver sees a case

For every person it keeps the set of squares that person could still be on, starting from
every square that can hold a person. A person with one square left is placed. The case is
solved when everyone is placed **and** that placement obeys every rule and clue (the solver
checks it once more at the end); it is contradictory when somebody has no square left.
*Why the last check:* a run capped below some technique never applies the pieces that
technique owns, so "everyone has one square" alone would not prove the answer.

### Clues are first broken into simple pieces

Before solving, each clue is turned into one or more pieces (`Atoms` in
`lib/engine/atoms.dart`). Both solvers work on the same pieces, so they cannot disagree
about what a clue means. The split is exact: the pieces together say what the clue says.

| Clue | Becomes |
|---|---|
| A statement about the speaker's square | one *single-person piece*: a test on that person's square |
| A statement about two people (above, same area, steps...) | one *pair piece* |
| Alone | a pair piece "not in the same area" with every other person |
| Alone with X, Y | "same area" pair pieces with X and Y, "not same area" with everyone else |
| The only person who... | a single-person piece for everyone: true for the speaker, false for the rest |
| Everyone except... | the reverse |
| Every man / everyone with a hat... | a single-person piece for each person it covers |
| Exactly N others in the speaker's area | one *company piece* |
| Exactly N people... | one *count piece* |
| More people in A than in B | a *search piece* (no technique of its own; see Limits) |
| The silent-piece rule (`silentRule`, the victim rule until 2026-12-02) | a company piece: exactly one other person in the silent piece's area |
| No touching | a pair piece "not touching" for every two people |

*Why:* a handful of piece kinds means a handful of techniques, and a new clue type usually
needs no new technique.

### Lines that must hold someone

When the people exactly fill the grids (always true for generated cases), every row of a
grid that has no more rows than columns must hold a person, and every column of a grid that
has no more columns than rows must too. On a square grid that is every row and every column;
on a 6 by 8 grid it is the six rows only. The techniques "last in line" and "one free
square" (since 2026-12-02) use these lines.

## The techniques, easiest first

The weight is the cost of one use; a case's score is the sum over its steps. The score is
recorded but tiers are decided by the hardest technique alone.

### 1. Clue (weight 1)

A statement about one person rules out every square where it would be false.

*Example.* "Anna was on a chair." There are two chairs; Anna keeps those two squares.

*Hint (proposed wording).* "Read Anna's statement again: it leaves her only these squares."

### 2. Single (weight 1)

A person has one square left. Place them, then rule out the rest of their row and column
(on their grid) for everybody else.

*Example.* Only one chair is still free for Anna, in column 2, row 2. She goes there;
nobody else can be in row 2 or column 2.

*Hint.* "Anna can only be in column 2, row 2. Place her and cross out row 2 and column 2."

### 3. Last in line (weight 2)

A row or column that must hold someone has squares left for only one person. That person
is in that line.

*Example.* In column 1, the shelf and the table block two squares and everyone but Cora has
been ruled out of the other two. Cora is in column 1.

*Hint.* "Someone has to be in column 1, and only Cora still can be."

### 4. One free square (weight 2)

Added 2026-12-02 by the owner's ruling ("a row or column with only one free square:
someone stands there, so the rest of that square's row (or column) is empty", at the
level of last in line; `output/ruby_story/decisions_2026-12-02.md`, section "Lessons on
the techniques", from input/problem38-39). *Why:* it is how a person reads a nearly
full line, and until that day the solver found it only through "what if", which made
such cases look harder than they are.

A row or column that must hold someone has only **one free square** left: one square
that some person can still be on. Somebody stands there, even before you know who, so
nobody else can be in that square's row (when the line is a column) or column (when the
line is a row). No one is placed by the step.

*Sound for anybody.* Whoever stands on the square, every other person is somewhere
else and cannot share its row or column, and the one who stands there is on that square,
not elsewhere in its row or column. So the step holds when several people can still take
the square, and when the one who takes it is the silent piece waiting to be placed last
(GEN-031: the step places nobody). When only one person can still take the square, "last
in line" (3) comes first and keeps them there; a suspect is then placed by "single", while
the waiting silent piece is not, and this step is what empties the square's row or column
(before 2026-12-02 only "what if" did that from the empty board). The exact solver checks
it on every pack case and lesson, with correct placements and with statements left out
(`test/engine/one_free_square_test.dart`).

*What it changed (measured 2026-12-02 on the packs made 2026-12-01, before they were made
again).* Of 1200 pack cases, 262 use it (327 steps; none in tutorial or easy, as those
tiers stop at "single"); what-if uses fall from 611 to 571; 15 cases get an easier hardest
technique, 14 of them out of their tier's range (12 expert cases now need only counting,
one expert and one hard case only pair). The packs are made again with it
(DATA, same round).

*Example.* Column 1 has four squares. A shelf blocks one, and everyone has been ruled
out of two others; only column 1, row 2 is free, and both Anna and Ben could still be
there. Somebody stands on column 1, row 2, so nobody else is in row 2.

*Hint (the owner's sentence, 2026-12-02).* "**Column 1** has one free square left, so
someone stands on **column 1, row 2**, and nobody else can be in **row 2**." The walk
lights the line, the line across it and the square. It rests on every person being
ruled out of every other square of the line (`hint_support.dart`, GEN-052).

The solver records the line in `LogicStep.line`, the square in `LogicStep.square` and
the line across in `LogicStep.lines`.

### 5. Intersection (weight 3)

Take the squares still open for one person. Any square that shares a row or column with
*every one* of them cannot hold anybody else: wherever that person ends up, it is blocked.

*Example.* Ben is on one of two rugs, in column 2, row 2 or column 2, row 5. Both are in
column 2, so nobody else is in column 2. If the rugs were in column 2, row 2 and column 5,
row 5 instead, the two "crossing" squares (column 2, row 5 and column 5, row 2) would be
ruled out for everyone else.

*Hint.* "Ben is in column 2, row 2 or row 5. Either way, column 2 is his."

*In a hint walk* (2026-12-01, owner's problem 26): when the squares are in one line the
step says "Every square left for **Ben** is in **column 2**, so nobody else can be in that
column." and lights the column; when they only cross it says "Wherever **Ben** goes, he
shares a row or a column with **column 2, row 5** and with **column 5, row 2**. So nobody
else can be on those squares." ("…with **column 2, row 5**. So nobody else can be there."
for one square; "it" for the find, "Wherever the **ruby** is, it shares…") and lights
those squares. *Why:* "is in one line" was said of two squares that only crossed, and the
player could not see which line. The wording is the owner's of 2026-12-08 (input/4: the
Romanian «Fiecare căsuță rămasă pentru Anna este pe același rând sau pe aceeași coloană
cu fiecare dintre căsuțele …» read heavily); from 2026-12-01 until then "Every square left
for **Ben** is in the same row or column as … and …, so nobody else can be on those
squares." The solver records the line in `LogicStep.line` when there is one.

### 6. Pair (weight 3)

A clue links two people. A square is ruled out for one of them when the other has no square
left that goes with it (and does not share its row or column).

*Example.* "Dana was in a row above Eli." Eli can only be in rows 1 to 3, so Dana is in
row 1 or 2. And since someone must be above Eli, Eli is not in row 1.

*Hint.* "Look at Dana's statement about Eli: Dana in column 4, row 4 would leave Eli
nowhere to stand."

### 7. Subset (weight 4)

Two (or three) people whose open squares all lie in the same two (three) rows of one grid
take those rows between them; nobody else can be in them. The same for columns.

*Example.* Anna is on a chair and Ben on a rug; the chairs and rugs are all in columns 1 and
2. Anna and Ben fill columns 1 and 2 in some order, so Cora is not in either.

*Hint.* "Anna and Ben share columns 1 and 2 between them. Nobody else fits there."

### 8. Counting (weight 5)

For a count ("exactly 2 people were on a chair"): once enough people certainly qualify,
nobody else can; once only just enough people still could, they all must.

For company ("exactly 1 other woman in her area", and the silent-piece rule): an area is ruled
out for the speaker when too many of the others are certainly there or too few still can
be. Once the speaker's area is known, the same counting applies to the others.

*Example.* The ruby has two squares left, one in the Hall and one in the Garden. Two
suspects are already placed in the Hall. The ruby's area holds the ruby and exactly one
person, so the ruby is not in the Hall.

*Hint.* "Only one person found the ruby, so its area holds the ruby and exactly one person.
The Hall already holds two, so the ruby was not there." (The first sentence is
the reason `because` gives for `silentRule` in `lib/engine/lang/en/en_story.dart`,
owner 2026-12-02.)

### 9. What if (weight 8)

Suppose a person is on one of their last two or three squares and follow the techniques
above. If that ends in a contradiction, the square is ruled out.

*Example.* Gus is in row 4, in column 3 or column 6. If Gus were in column 3, Hana would
have to be in column 6, which would leave nobody for row 6. So Gus is in column 6, row 4.

*Hint.* "Try Gus in column 3, row 4 and see what happens to row 6."

### 10. Liar split (weight 10)

Only in a case with the rule "exactly one statement is false". Take each statement in turn,
suppose it is the false one (and all the others true), and solve. The case is solved by
logic when every supposition but one ends in a contradiction and that one solves.

*Hint.* "Suppose Ben's statement is the false one. Then Anna and Cora both need column 2, row 2."

## Which tier needs what

A case belongs to the tier whose range contains the hardest technique it needed (`Tier` in
`lib/engine/tier.dart`, since 2026-11-25; `lib/gen/gen_config.dart` re-exports it).

| Tier | Hardest technique needed is between |
|---|---|
| tutorial ("Very easy") | clue and single |
| easy | clue and single |
| normal | last in line and pair (one free square, added 2026-12-02, lies in this range) |
| hard | subset and counting |
| expert | what if and liar split |
| huge ("Very hard") | subset and liar split (owner, 2026-11-27: the tier about size, grids of 10 to 12; `docs/Levels.md` section 3) |

Tutorial and easy have the same range on purpose (GEN-032, 2026-11-24): a tutorial case is a small easy case, and in both every step can be read off the grid: a statement, or the rows and columns of people already placed.

**The silent piece is placed last** (GEN-031, 2026-11-24; the victim until 2026-12-02). The solver does not place the silent piece while a suspect is unplaced. *Why:* nothing is said about it, so a person finds it at the end; a path that places it early cannot be followed.

**From normal up, each tier *requires* at least one step from its own range**; a case that
turns out easier is thrown away and drawn again.

## Hints

A hint is the next step the solver would take from the player's current placements: the
solver accepts squares already decided (`fixed`) and continues from there. If the player's
placements contradict the clues, the solver reports a contradiction instead of a step; the
game then names the wrong piece, says why (`WrongReason`: one of its own statements, a clash
with somebody placed right, or the steps of the walk) and asks for it to be taken off
(`lib/engine/hint_story.dart`). The step record exists today
(`LogicStep`: technique, person, clue index, square placed, the row or column of a
"last in line" or "one free square" step (`line`), the free square of the latter
(`square`, 2026-12-02), squares ruled out). Since 2026-11-25 `LogicResult` also has
`lie`, the index of the false statement in a solved liar case.
`dart run tool/show_case.dart <tier> <n> --answer` prints the steps of any shipped case. A
hint exists (`CaseSession.hint`, and since 2026-12-01 `hintWalk`, which tells it on the
game's own grid step by step: the squares one person can still be on, each reason taking
some away, in a bar on the case screen with "Step n of m"; there is no hint page since that
day). Its sentences are `describeStep` and the `hint...` members of the wording, not the
proposals above; since 2026-12-12 each step of the solver names its technique by a small
label that opens the technique's glossary card (owner, 2026-12-11, batch 9;
`docs/features/Hints.md`). The proposals above were written on 2026-11-24 with lettered
columns; their squares were renamed to the game's "column 2, row 3" on 2026-12-01.

## Limits, stated honestly

- **What-if is bounded.** It is tried only on people with two or three squares left, and
  the consequences are followed with techniques 1 to 8 only (no what-if inside a what-if).
  A case that needs deeper trial and error is rejected by the generator, not shipped.
- **Clues without a technique of their own** ("more people in A than in B", and in liar
  cases the opposite of a company or general clue) are handled by a bounded search: a square
  stays as long as some full placement using it satisfies that one clue. If the search runs
  out of budget before deciding, the square stays. This can make the solver give up on a
  case that is logically solvable; it can never make it rule out a correct square. Steps
  found this way are recorded as counting.
- **Liar cases** are solved only when every wrong supposition is refuted by the techniques.
  If one of them merely gets stuck, the solver gives up on the case even though the exact
  solver knows it is unique. Such cases are not shipped.
- **Subsets** look at groups of two and three people, not four or more.
- **The solver is sound, not complete.** Everything it rules out is truly impossible. It
  does not find every possible deduction, so "the solver could not solve it" means "we do
  not ship it", not "it needs guessing".
- **A capped run** (`max` below the default) that fills every square without having used
  every clue is reported as not solved when the placement breaks a clue. It never reports a
  wrong placement as solved.
- **Liar cases ignore a cap between what-if and liar split:** the suppositions always run
  with every technique up to what-if; a cap below liar split simply returns "not solved".
- **The exact solver** (`lib/engine/exact_solver.dart`) is a different program: it tries
  placements exhaustively to prove a case has exactly one solution. It works on the same
  pieces, always places next the person with the fewest squares left, removes from the
  others every square the new placement rules out (row, column, pair pieces), and stops a
  branch as soon as a count can no longer come out right. It explains nothing and grades
  nothing.
