# Levels: the case format, the gates and the packs

Written 2026-11-24. A level is called a **case**. A case is a piece of text plus a certified
solution. This file describes the text format, what a case must satisfy before it ships, the
difficulty ladder, and how the shipped packs are stored and rebuilt.

## 1. The case text format

One line per fact. Blank lines and lines starting with `#` are ignored. The reader is
`parseCase` and the writer is `writeCase`, both in `lib/engine/case_text.dart`. The parser is
also the validator: a case that parses is well formed. *Why:* one door in, so nothing
malformed can reach the game by another route.

### Example

The starter case from `test/engine/fixtures.dart`:

```
case test-starter
title The Quiet Garden
setting home
area G Garden
area K Kitchen
area P Pond
kind c sit chair
kind t block table
kind r block tree
grid Home 4 4
Gr. G.. G.. K..
G.. Gc. K.. Kt.
P.. G.. K.. K..
Pr. P.. P.. K..
person A Anna f
person B Ben m
person C Cora f
silent D Dan m
clue A is on c
clue B is beside t
clue C is in P
clue C is beside r
solution A=1:2:2 B=1:1:4 C=1:3:1 D=1:4:3
```

Anna is on the only chair (column 2, row 2). Ben is beside the table, in the Kitchen, and
row 2 is Anna's, so he is in column 4, row 1 or row 3. Cora is in the Pond beside the
tree: column 1, row 3 or column 2, row 4, and column 2 is Anna's, so column 1, row 3. That
takes row 3, so Ben is in row 1. Dan, the silent piece, gets the last free row and column:
column 3, row 4, in the Pond with Cora. Cora found the ruby (the thief until 2026-12-07, the murderer until 2026-12-02, GEN-059). (The game names a square by
column and row since 2026-12-01, APP-GAM-014; the format itself numbers rows and columns
in `open` and `solution` lines and never used letters.)

### Lines

| Line | Form | Notes |
|---|---|---|
| `case` | `case <id>` | Required. |
| `title` | `title <text>` | A lesson's only: its hand-written title, shown on the lesson ("The First Case"). No case of a pack, a book or made on request has one since 2026-12-11, night (owner, batch 6: "retire the case titles"; GEN-033): `writeCase` writes the line only for a case that has a title, and an old text that has one still reads, but `checkShipped` refuses it. |
| `setting` | `setting <id>` | A setting id from `lib/data/settings.dart`; chooses the art. |
| `lost` | `lost <thing>` | Optional, at most once. A Christmas case: what was lost, one of the ten words of `lostThings` in `lib/engine/model.dart` (`present`, `star`, `bell`, `mitten`, `candy_cane`, `snow_globe`, `stocking`, `wreath`, `toy_train`, `toy_drum`; one word, `_` for a space; `reindeer` was the first until the evening of 2026-12-01). It is the silent piece (GEN-042, GEN-059). The setting is then one of `lib/data/christmas.dart`. |
| `rule` | `rule liar` or `rule notouch` | Case rules (`docs/GameRules.md` section 6). |
| `area` | `area <code> <name>` | One-character code, then the name (may contain spaces). |
| `closed` | `closed <code> [<code> ...]` | Optional. The areas whose bare floor holds no piece; an object in them one can be on still holds one (GEN-070, owner 2026-12-04). A Cats case closes its rooms of water (no cat swims, and the find is not in the water); no case of another mode has the line. `writeCase` writes it once, after the `area` lines. |
| `barred` | `barred <rule> <ids> [<code> ...] [off <kind> ...]` | Optional, at most one per rule. A rule that keeps some people out of some areas (GEN-071, owner 2026-12-05): `<rule>` is `animals` (the reindeer) or `outdoors` (Frosty), each said as a line that names the case's own areas and objects (GEN-071, problem 102: "Reindeer stay only in the Paddock.", "Frosty doesn't go in the Kitchen."), `<ids>` the letters of the people it keeps out, written together (`DCV`), then the areas they may not stand in, then, after the word `off`, the kinds of object they may not be on: the vehicles (since the later evening of 2026-12-05, owner, "Never on any": reindeer and Frosty are on no car, bus, tractor, boat, canoe, lifeboat, rickshaw, wagon, sleigh or toboggan; since the night of 2026-12-05, problem 106, "Ground-like things only", the reindeer's `off` kinds are every kind of the case one can sit on but the ground-like ones of `reindeerGround`). It names at least one area or one kind. Only a Christmas case has it: the reindeer and Frosty of its cast, the rooms indoors not for animals or every room indoors, and the kinds they may not be on; a rule that keeps nobody out of anything is not written. `writeCase` writes it after the people. *Why a line and not a rule worked out on reading:* the engine reads no place data (GEN-023), so a case text says all its rules itself, as with `closed`; `checkShipped` derives the rules from the data again and refuses a case whose lines differ. |
| `climb` | `climb <kind> [<kind> ...]` | Optional, at most once. The `block` kinds a piece may still stand on (GEN-073, owner 2026-12-05, "Cats climb", "Furniture tops"): in a Cats case the furniture tops it has (tables, desks, counters, shelves, bookcases, wardrobes, chests, boxes, crates, stalls; `climbKinds` in `lib/data/settings.dart`), on which a cat or the find may be, though no person could. A `sit` kind, an unknown kind or a kind named twice is refused. No case of another mode has the line (`catRuleFault`). `writeCase` writes it after the `kind` lines. *Why `block` and a line, not `sit`:* the object stays furniture people cannot use, and the case says the cats' rule itself (the engine reads no data, GEN-023). |
| `seat` | `seat <kind> [<kind> ...]` | Optional, at most once. The `sit` kinds whose objects hold a piece only on their seat at the back (GEN-077, owner 2026-12-05, "People seat, cats both"): the tractor (`backSeatKinds`). Lying across, the seat is the object's right square; standing, its top square (the drawings put the engine at the left and at the bottom and are never mirrored); the other square holds no piece. Every Detective and Christmas case with a tractor has it, no Cats case (a cat is on either square; `seatRuleFault`). `writeCase` writes it after the `climb` line. *Why a line:* which kind is a tractor is data, and the engine reads none (GEN-023). |
| `kind` | `kind <code> sit\|behind\|block <name>` | An object kind. The code is one character: a lower-case letter, or a digit in a place that has more than twenty-six kinds (2026-12-01), or a capital letter in a place that has more than thirty-six (2026-12-11, TODO 337, owner by multiple choice "Allow capital letters": the lamps of Home, the cats' Home, the Apartment Building, Grandma's House and the Village, coded `Z` floor lamp, `Y` reading lamp, `X` candle). The parser takes any character, and `.` would read as "no object"; a kind code is read only where a kind is expected, so a capital never reads as a person or an area. `sit`: a person can be on it. `behind`: a counter where staff stand (GEN-099, 2026-12-11, owner: "behind the counter"): a person can be on its square, as on a `sit` kind, and the statements say "behind" it; only the Detective and Christmas cases write it, for the kinds of `behindKinds` (`behindFault`). *Why a third word and not a list in the engine:* a Cats case keeps the same counters as `block` furniture tops a cat climbs (GEN-073), so the class depends on the mode, and the engine reads no data (GEN-023): the case says it. `block`: it makes its square unusable. |
| `grid` | `grid <name> <rows> <cols>` then one line per row | The name is one word; use `_` for a space (`Ground_Floor`). Sides are 1 to 26. Areas and kinds must be defined above the grid that uses them. |
| `open` | `open <grid name> <row> <col> N\|E\|S\|W door\|window [closed]` | A door or window on that side of that square. Rows and columns count from 1. That side must be a wall: the outline of the grid or the border between two areas. A seventh word `closed` makes a closed door, which stops the view like the wall (GEN-097, owner 2026-12-11); a door without it is open, so a text written before that day reads as it was meant (every door then let the view through). A window is never closed. |
| `person` | `person <id> <name> m\|f [trait,trait]` | A suspect. One-character id. `_` in a name becomes a space. Traits are a comma-separated list with no spaces. Nothing may follow the traits. The parser takes any word; a shipped case has only the three looks of the game (`allLooks`: `hat`, `glasses`, `scarf`, the same in every mode since the evening of 2026-12-01; checked by `checkShipped`). |
| `silent` | `silent <id> <name> m\|f` | The keyword since 2026-12-02 (GEN-059); `victim`, the keyword before, is still read until every pack and lesson is written again. Exactly one per case. It has no look: the parser refuses traits on it (GEN-059). Shipped cases: id V, listed last (GEN-030, checked by `checkShipped`, not the parser). In a case with a `lost` line the id is `?`, and nobody else of any case has that letter (GEN-042; the parser refuses both). The piece `?` is a thing: no statement about men, women or a look counts it. |
| `clue` | `clue <id> ...` or `clue * ...` | A statement by that person, or a general clue. The notation for every clue is in the catalogue in `docs/GameRules.md` section 5. |
| `extra` | `extra <id> ...` | An extra statement by that person, in the same notation (GEN-035). True, never needed, shown only when the player asks. Needs a `solution` line to be checked against. |
| `solution` | `solution <id>=<grid>:<row>:<col> ...` | The certified answer: every person, grid number (1 for the first grid), row and column from 1. |

### Squares

Each square of a grid row is three characters:

1. the area code;
2. the kind code of the object on it (a letter, lower-case or capital, or a digit), or `.` for none;
3. an instance mark: `.` for an object that stands alone, or any other character shared by
   the touching squares of one long object (the two halves of a bed are `Kb1 Kb1`, a
   corner sofa is three squares with one mark).

`---` means the grid has no square there (irregular outline). The instance mark is for
drawing and for the check of a shipped case; rules and clues look at the kind of each
square, never at which bed it is. Squares of the same kind and mark that touch by a side
are one object (`objectGroups` in `lib/engine/objects.dart`). The format did not change on
2026-12-01, when objects of three squares arrived (GEN-046): the mark already said which
squares belong together. An object covers three squares at most; the parser refuses more.

### What the parser rejects

Each with a message and the line number:

- an unknown line, rule, test, clue or selector; a wrong number of words on a line;
- an area, kind, person or grid defined twice;
- a square that is not three characters, or names an unknown area or kind, or has an
  instance mark without an object;
- an object of more than three squares (GEN-046, 2026-12-01);
- a grid row with the wrong number of squares, a grid cut short, a side outside 1 to 26;
- a grid with no square at all, an area coded `-` or `|`, a kind coded `.` or `-`, a
  person lettered `*` or `=` (2026-12-01, audit: each character already means something
  in the format, so the case could not be written back; docs/Architecture.md section 16);
- an area with no squares, spread over two grids, or in more than one piece;
- no `case` line, no grid, fewer than two people, or not exactly one silent piece;
- a lost thing whose letter is not `?`, or a `?` in a case that lost nothing (2026-12-01);
- more people than the grids can hold (the shorter side of each grid, added up);
- a door or window on a side that is not a wall;
- a row or column number that exists on no grid (`row 99`);
- a `closed` line with no area, an unknown area, or an area closed twice (GEN-070);
- a `barred` line with no people, or with no area and no kind, an unknown rule, person,
  area or kind, the silent piece, a person, an area or a kind named twice, `off` twice or
  with no kind after it, or a rule given twice (GEN-071); a stated solution that puts
  somebody where a rule keeps them out or on a kind it keeps them off;
- a `climb` line given twice, with no kind, an unknown kind, a `sit` or `behind` kind or a kind named
  twice (GEN-073, 2026-12-05);
- a `seat` line given twice, with no kind, an unknown kind, a `block` kind or a kind named
  twice (GEN-077, 2026-12-05); a stated solution with a piece on a tractor's engine;
- stray words after a clue that takes none (`alone again`, `with B C`) or after a
  person's traits;
- a clue that names an unknown person, area, kind or grid; a clue relating a person to
  themselves; "on" an object nobody can be on (a kind of the `climb` line can be, GEN-073); a trait nobody has; a `dir` that is not
  -1, 0 or 1 or is 0 on both axes; an `offset` with no axis or with a 0;
- a statement made by the silent piece;
- `rule liar` with fewer than two statements;
- an `extra` with no speaker, by the silent piece, false in the solution, or with no `solution`
  line (GEN-035, 2026-11-25);
- an `open` or `solution` entry pointing outside a grid or at a missing square;
- a solution that does not place everyone, or that breaks a placement rule, the silent-piece
  rule, a clue or the liar rule.

What the parser does **not** check: that the case has only one solution, or that it can be
solved without guessing. Those need the solvers and are generator gates (below), the sweep
(`tool/check_cases.dart`) and tests.

## 2. What a shipped case must satisfy

The generator (`lib/gen/gen_case.dart`) draws a case and puts it through these gates in this
order. A draw that fails a gate is thrown away and the next one is drawn, up to the slot's
attempt limit. The tool prints, per tier, how many draws passed each gate (the **funnel**),
so a slot that keeps failing shows where.

| # | Gate | Passes when | Why |
|---|---|---|---|
| 1 | scene | A scene was drawn with a placement that obeys the rules: areas of sensible size, one person per row and column on usable squares, the silent piece alone with one suspect. | Nothing else is worth checking on a scene with no valid answer. |
| 2 | unique | A clue list was found and the exact solver finds exactly one placement, the intended one, within the draw's search budget (GEN-067, 2026-12-03). | One solution is the first promise to the player. |
| 3 | wellFormed | The case, written as text, parses, and writes back to the same text. | What ships is the text; the text must carry everything. |
| 4 | logic | The logic solver finishes the parsed case. | No guessing is the second promise. |
| 4a | shown only | Gates 2 and 4 hold with the extras taken away, in the same solver steps (GEN-065, 2026-12-03; `shownOnlyFault` in `checkShipped`). The extras are chosen after these gates and never read by the solvers, so this is a check, not a filter. | The owner asked whether a hint had used an extra the player had not opened (problem 57): a case is the puzzle on its cards. |
| 5 | tier | The hardest technique needed lies in the requested tier's range. | "Easy" must be easy and "hard" must be hard. |
| 6 | variety | The clues are of at least two kinds (three from normal up), no kind supplies more than six clues in ten, and at most a third, rounded up, place one person by another person's row, column, diagonal or distance. A kind is a clue family, except that those relative families are one kind (GEN-025, 2026-11-29). | A case that says the same sentence eight times is dull, and one told in "3 rows above Cora" alone is hard to follow (owner, 2026-11-29). |

How the clue list is chosen (`lib/gen/gen_clues.dart`): every true statement the tier allows
is listed; each suspect is given one; then, while other placements still fit, the statement
that rules out most of them is added (at most two per suspect, three from hard up, and two
general clues); finally every statement the case does not need is dropped, as long as each
suspect keeps one. In a liar case one suspect is first given a false statement.

## 3. The tier ladder

A case's tier is decided by the hardest technique the logic solver needed, not by grid size
(`docs/Techniques.md`). Size and special shapes are chosen per slot and usually grow with
the tier, but an 8 by 8 case that needs only "single" is not a hard case and is not shipped
as one.

| Tier | Hardest technique needed | Clues that first appear |
|---|---|---|
| tutorial | clue or single | in an area, on an object, beside an object, row, column |
| easy | clue or single, like the tutorial, on larger grids | corner of the grid |
| normal | last in line, intersection or pair | not..., in front of, above/below/left/right, exactly N rows or columns, same area, alone, edge, corner of an area, object in my row or column, the only person |
| hard | subset or counting | alone with, exactly N others, diagonal, exactly N people, object on exactly 2 sides, one of two areas, not same area, same grid, same position, group clues, traits |
| expert | what if or liar split | can see, steps apart, more people in A than in B; the case rules no touching and one liar |
| huge ("Very hard") | subset, counting, what if or liar split | nothing new |

The player sees the tiers as Very easy (`tutorial`), Easy, Normal, Hard, Expert and Very
hard (`huge`); the ids in code and in case ids stay as in the table. The ranges are
`Tier` in `lib/engine/tier.dart`.

**The last tier is the one tier that is about size** (owner, 2026-11-27): grids of ten by
ten and more, shown as "Very hard". Its cases need at least a hard technique. *Why it
accepts hard and expert alike:* on a grid this large the work is in the size, and asking
for "what if" on top would throw away most of the cases the generator finds. The phone
makes a random case of this tier too since 2026-12-01 (owner: the button is on every
tab). The button says "Making a case… this can take a few minutes" and a "Cancel"
beside it gives the wait up (`RandomCases.cancel`). **A seed that has given no case
after 30 seconds is given up and the next one is tried** (`RandomCases.seedLimit`, forty
seeds at most). *Why:* measured on a desktop on 2026-12-01 over 80 seeds
(`output/progress/random_huge_2026-12-01.txt`, four at work at once): 28 gave a
case within a second, 42 within 7.5 seconds, 51 within a minute, and the
rest ran past a minute. Nothing inside the generator can end such a draw, and before
this the phone simply sat on an unlucky seed. A case made on request need not come out
the same on every phone, so here a clock may decide, as it may not for a pack. Not
timed on a phone; if a phone is four times slower than the desktop, about half the seeds
give a case inside the limit (other work ran on the desktop during the measurement).

**No slot has a pinned seed** (2026-12-03, GEN-067; owner: "a code robustness and
algorithm optimization to hopefully decrease level generation time", and on the packs:
"Yes, new puzzles are fine"). Every draw may try at most `drawSearchBudget` squares in
the exact solver, four million, over all the searches of that draw (`SearchBudget`,
`GenConfig.searchBudget`); a draw that runs out is given up and the next one drawn.
*Why a count and not a clock:* a pack must come out the same on every machine, and a
count of squares does, so the bound can be part of the build. *Why four million:* over
the 80 000 draws of all eight packs measured that day, half tried 150 squares or fewer,
99 in a hundred under 25 000, the most 2.2 million (about ten seconds on the desktop);
a budget of 300 000 was tried first and gave up one Very hard draw in a hundred, most of
which would have made a case, so the Very hard pack took more draws and more time. The
budget is a bound against a stall, not a tool for speed. Until that day the Very hard
level of each mode had a table of seeds moved on by hand (`_hugeReseed`,
`_christmasReseed`, `_catReseed`, 31, 25 and 25 of a hundred at the end), searched again
with `tool/try_slot.dart` under a time limit whenever a rule changed, and the build
stalled for over 36 minutes after the rule changes of that afternoon until they were
(`docs/History.md`). `tool/try_slot.dart` still tries one slot with its seed moved on.

**The exact solver** (`lib/engine/exact_solver.dart`, since 2026-12-03) is the one
`output/optimize/REPORT.md` proposed on 2026-11-27: beside the squares that decide the
order of the search it keeps a second, smaller set per person by stronger reasoning
(rows and columns that must be filled, two-person pieces both ways, counts, the silent
piece's rule), and skips what that set rules out, so it finds the same solutions in the
same order as the plain search; and it keeps the meaning of each statement square by
square per scene, between the calls of one draw. Up to seven people the plain search
runs (`solveExactPlain`): on a small grid building the tables costs more than they save.
A dry run with the new solver alone gave all eight packs byte for byte, and
`test/engine/exact_solver_test.dart` holds the two to the same answers.

**One round of adding statements searches at most 5 000 squares** (`addRoundSearch` in
`lib/gen/gen_clues.dart`, 2026-12-03, GEN-067). The round wants the placements still
left only to choose the next statement, so when its search is cut short the ones found
so far serve; the proof that one placement is left is the round that finds no other with
its search complete, and dropping statements and gate 2 search in full. *Why:* a round
that must show that fewer than forty placements are left searches the whole tree, and
on a grid of twelve that was the time of the build: without the cap the Very hard pack
took 170 seconds on its own seeds, with it 24 (measured with smaller and larger caps,
the note in `output/progress/speed_2026-12-03.md`).

## 4. Packs

The shipped cases live in generated Dart source, one file per tier:
`lib/data/cases_<tier>.dart`, each a `const List<String>` named `<tier>Cases` whose entries
are cases in the text format above, solution included, as plain `'''` strings. Each file
starts with a header saying it is generated and must not be edited by hand. The hand-written
index `lib/data/cases.dart` maps each tier name to its pack (`casePacks`), and gives `catPacks`, `christmasPacks`, `catPackCases` and `christmasPackCases` for the other two modes.

**What ships today** (counted 2026-12-03): the Detective six tier packs of 100 cases each
(600), the Cats pack of 600 in the same six levels (`lib/data/cases_cat.dart`), the
Christmas pack of 600 likewise (`lib/data/cases_christmas.dart`), and the 15 tutorial
lessons (`lib/lessons/lessons.dart`): 1815 cases in all, 1800 in the packs. (On
2026-12-01: 600, 600 Christmas and 13 lessons, 1213.) Every pack was made
again on the night of 2026-12-01 (GEN-045 to GEN-049, and the counters and shelves moved);
later that night the 25 Hotel cases that had held or tried a diving board were made again
(GEN-050). Every pack was made again on 2026-12-02 (the misfits of the emulator sweep, GEN-051).

**Two hundred a level since 2026-12-09** (owner: "in the game let's increase the count to
200 per difficulty level"; by multiple choice the same day: all six levels in all three
modes): the Detective six packs of 200 (1200), the Cats pack of 1200 and the Christmas pack
of 1200, 3600 in the packs, in the same proportions of shapes as the hundreds (`_plan` in
`lib/gen/gen_campaign.dart`, every count doubled; the title turns a mode counts rose from
60 to 120, `christmasTitleCount`). **The printed books' cases stand among them** (GEN-085;
owner, the same day: "We should include all the book levels in the app", ruled "Inside the
200 of their level"): the 120 slots of each mode's book (`bookCampaign`,
`lib/gen/gen_book.dart`) are spread evenly through the pack of their level, in the order the
book prints them, each in the place of one of the pack's slots that is not made (its id
leaves a gap, "easy-004" after "easy-002"), so a pack still holds 200 a level. Since
2026-12-11 the generator makes a book slot like any other, with every rule of the day, on
every regeneration (owner: "We should have an homogenous set of grids for both the books
and the app ... no need to freeze anything"); the book tool takes the books' cases from the
packs. From 2026-12-09 until then they were frozen text that the packs carried as it was
printed (docs/History.md). A book case keeps its id (`book-detective-03-11`): one tick for
the list and the Book door, and the case bar's book icon on it (APP-UX-036). Each pack file
lists its book cases' levels (`<pack>BookLevels`), by which `lib/data/cases.dart` sorts
them (`_byLevel`). Measured on 2026-12-11, this machine: a full regeneration of the 3600
takes about 6 minutes (Very hard 76 s, Christmas 132 s, Cats 114 s); measured on 2026-12-09,
155 s.

*Why Dart source and not asset files:* a broken case then fails a test (or fails to compile)
on the developer's machine instead of failing on a player's phone, and no asset loading is
needed to start a case.

### The campaign plan

`lib/gen/gen_campaign.dart` lists the **slots** of each pack: a slot is an id
(`easy-007`), a tier, a setting, the grid shapes, the special flags and a pinned seed. The
settings rotate through the list in `lib/data/settings.dart`, so every pack visits every
place. The seed is fixed by tier and slot number, and everything random in a draw comes
from it, so the same slot always produces the same case. Each slot also carries a title
index; since 2026-12-03 a title reads "The <adjective> <find> in the <area>"
(`titleTurn` in `lib/gen/gen_campaign.dart`, `findTitle` and `titleAdjectivesFor` in
`lib/data/title_words.dart`, `titleWithArea` and `distinctTitles` in
`lib/gen/gen_scene.dart`), and no title reads the same twice anywhere in the game
(GEN-033; see the additions of 2026-12-03 below). Until then `titleFor` gave a different
title per index within a setting.

The shapes per tier (how many of each is in the file and changes there, not here):

| Tier | Shapes |
|---|---|
| tutorial | one 4 by 4 grid |
| easy | 5 by 5; 6 by 6 |
| normal | 6 by 6; 7 by 7 |
| hard | 7 by 7 and 8 by 8 with traits; two 4 by 4 grids; 6 by 8 with traits (two empty columns); 8 by 8 with cut corners |
| expert | 8 by 8 and 9 by 9 with traits; 7 by 7 with one liar; 8 by 8 with no touching (34, 22, 22 and 22 of the hundred: the proportions of the 36 there were) |
| huge | 10 by 10, 11 by 11 and 12 by 12 with traits: 34, 33 and 33. 13 to 15 are asked for and not made yet (TODO 104) |

"With traits" means the people of the case are given looks. A Christmas level has the
shapes of the everyday level of the same name, Very hard included (2026-12-01).

### Rebuilding

```
dart run tool/generate_cases.dart              write every pack
dart run tool/generate_cases.dart --only=easy  one tier
dart run tool/generate_cases.dart --dry-run    build, compare with the files on disk, write nothing
dart run tool/generate_cases.dart --probe=6    first 6 slots per tier, funnel only, write nothing
  --verbose                                    add one line per slot (draws, time, hardest technique)
```

The tool exits with an error when a slot produced no case, or when `--dry-run` finds a pack
that differs from the file on disk. The dry run is a commit gate: the packs in the
repository must be exactly what the generator produces.

### Checking what is on disk

```
dart run tool/check_cases.dart                 the honest sweep over every shipped case
dart run tool/show_case.dart easy 3            print a case as a player reads it
dart run tool/show_case.dart easy 3 --answer   ... with the answer and the solving steps
dart run tool/bench_gen.dart                   time a sample of slots from every tier
dart run tool/profile_gen.dart --only=huge     where the time of a pack goes, phase by phase
```

The sweep (`checkShipped` in `lib/gen/gen_check.dart`) starts from the stored text and
trusts nothing else: the case parses; the exact solver finds exactly one solution and it is
the certified one; the logic solver finishes it, reaches the same answer, and the hardest
technique lies in the pack's tier; every suspect says something; and no clue can be removed
without losing uniqueness (a suspect's only statement always stays). It also refuses a
misplaced object, an object that has none of the shapes of its name or lies across two
areas, a second landmark in one area (`misshapenObject`, GEN-045 and GEN-046,
2026-12-01), an area that shows none of what it must have (`bareRoom`, GEN-048,
2026-12-01), a silent piece not
listed last, with a look, or (outside Christmas) not V with a name beginning with V, an unused door or window, a repeated
statement, a statement that someone on an object was beside, saw or had in their line
one of its kind (GEN-049, late on 2026-12-01), a diving board without exactly one end on
its area's edge (`looseMount`, GEN-050, that night), a case that is not the same puzzle
with its extras taken away (`shownOnlyFault`, GEN-065, 2026-12-03), and a silent piece not placed last; the complete list is in
[Testing.md](Testing.md) section 3 (2026-11-25). The same function runs
over every case in `test/data/packs_test.dart`. *Why a second check after the gates:* the
gates judge a case while it is being made; the sweep judges what was actually written to
the file, so a bug in rendering or a hand edit cannot hide.

Changing anything a draw depends on (a setting, a clue family, the solver, the order of
random calls) changes the cases. That is expected; regenerate, read the funnel, and commit
the packs with the change that caused them.

## Additions of 2026-11-25

- **Pack sizes.** Tutorial, easy, normal and hard hold 100 cases each. *Why:* the owner
  asked for a hundred per category. (Expert held 36 until 2026-12-01; see the additions
  of that day.)
- **Extra statements.** After a case is accepted the generator adds `extra` lines until each
  suspect has three statements in all, where the scene has that many true things left to
  say. They are drawn last so they never decide which draw is accepted, and the solvers
  never read them (GEN-035).
- **The arrangement of the areas.** Every place names a plan (GEN-089, `SettingDef.layout`,
  night of 2026-12-10): the open-air growth every place had (areas grown square by square
  from random seeds), or a plan of its own. A house (`House`: the homes, the cats' home,
  Grandma's) lays its garden as a band along one side, its hall as a corridor one square
  wide and its rooms as rectangles on the corridor's two sides, sized by weight (GEN-090).
  A train (`StationLayout`: the Train, the Snow Train and the Steam Train) is a station
  since 2026-12-12 (GEN-100): tracks one square wide, the train on one of them with its
  last car at the buffer stops by the building and the Engine at the far end, its nose
  facing out along the open track; each car an area; the station building a band across
  the tracks' end, platforms beside the tracks and the yard beyond; an empty track is
  squares the grid lacks. (A row of cars with the outdoors beside it, GEN-092, until
  then: docs/History.md.) A place by the water (`Waterside`: the Flower Market) lays its canal
  as a band one square wide from edge to edge, straight or turning once, the quay along
  it, its glass house and shed as rectangles, and the rest grown as in the open air
  (GEN-093). The other places keep the open-air growth until their own concept lands
  (the audit, `output/concepts/arrangement_audit_2026-12-10.md`; TODO 331).
- **Doors and windows.** In a place with a plan the doors are a plan too (GEN-091): a tree
  from the hall to every room, one door from the house to the garden, none onto a square
  that holds an object, and every one kept on the map. Elsewhere a draw places doors
  because clues may use them; once the clues are chosen, every door no clue needs is
  removed (GEN-034). A door is drawn only between two areas of which one at least is
  indoors, and never onto water (GEN-044, 2026-11-29: a door between the rocks and the sea
  makes no sense). Every room indoors
  has its windows and keeps them whether or not a clue uses them (GEN-087, 2026-12-10:
  they let the day into the shaded rooms, APP-UX-037): one for every four pieces of
  outer wall, the grid's outline or a wall to a room outdoors, at most three a room; a
  window seat's window is written into its wall as window lines (GEN-080). A room with
  no outer wall gets no window and a lamp instead, where its place lists one (GEN-088).
  Until 2026-12-10 a window was kept like a door, only when a clue used it. Each door
  is open or closed (GEN-097, owner 2026-12-11: "you can see through it if it's open
  only"): about two in five closed, by a hash of the case's id and the door's place
  (`doorClosed`), with no random call; a closed door stops the view like its wall.
  Measured on the packs of 2026-12-11: 3784 of 9339 doors closed (41%), and 82
  statements about seeing true or false only by the state of a door.
- **Counters face the room.** A counter with a working front (`counterKinds`: the
  serving, sales, service, shop, bank teller, bar, praline and toy counters, the coffee
  bar, the reception desk, the kitchen worktop) is never laid across its room's bottom
  wall with the room above it, where the board would show its back (GEN-098; owner,
  2026-12-11, Easy 81: "the serving countertop seen from behind makes little sense");
  it takes another place in the room.
- **Titles** come from the setting (GEN-033, `docs/Settings.md`). Since 2026-12-05 no
  screen and no book shows them (owner: "please remove the level titles"; APP-UX-025);
  the generator still makes them and the packs keep them.
- **Cases made on request.** `randomConfig(tier, seed)` describes a slot outside the packs;
  `lib/services/random_case.dart` builds it on the device with the same `generateCase`
  (GEN-037). Such a case has an id beginning `random-`, is not stored and gets no tick.
  Since 2026-12-01 the button is pinned under every tab, the Tutorial tab (where it makes
  a Very easy case) and Very hard included; the wait can be given up.
- **Attempts per slot** went from 400 to 1500: with a hundred normal cases one slot ran out.

## Additions of the audit, 2026-11-25

- The parser's new refusals are listed in GEN-006.
- A liar case carries no `extra` lines (GEN-035).
- `readHeader` reads the `case`, `title`, `setting`, `grid` and cast lines only; it is for
  lists and trusts the text.
- `tool/generate_cases.dart` refuses an unknown flag or tier (exit 64) and never writes
  or compares a pack that is missing a slot. *Why:* a mistyped `--dry-run` rewrote the
  packs, and a mistyped `--only` passed the gate by doing nothing.

## Additions of 2026-11-26: the Christmas pack

- A sixth generated file, `lib/data/cases_christmas.dart` (`christmasCases`, reached as
  `christmasPackCases` in `lib/data/cases.dart`). It is **not** in `casePacks`: that map is
  the tier packs, and the Christmas pack mixes levels.
- Its slots are `christmasCampaign()` in `lib/gen/gen_campaign.dart`, ids
  `christmas-<level>-NNN` numbered within the level, seeds
  `900000 + level * 100000 + number * 7919`. The plan of 2026-12-01 is in the additions
  of that day below.
- `dart run tool/generate_cases.dart --only=christmas` rebuilds it; the dry run and
  `tool/check_cases.dart` cover it, each case held to its slot's level.
- In a Christmas case the silent line is `silent ? <Thing> m` (`victim` until 2026-12-02), listed last, and the
  suspects are the cast under their own letters (GEN-042 replaces GEN-030's "V" there).
  `<Thing>` is the word of the `lost` line with a capital and `_` kept as the format
  writes a space in a name: `silent ? Candy_cane m`.

## Additions of 2026-12-01

- **Every pack was made again**, all seven files (tutorial, easy, normal, hard, expert,
  huge, christmas). *Why:* the places gained nine long and cornered objects and the
  generator two rules, and anything a draw depends on changes the cases. No case is the
  one it was, so ticks saved on a phone point at other cases (as on 2026-11-29).
- **A landmark stands once in an area** (GEN-045) and **a long or cornered object lies
  whole inside one area** (GEN-046). The draw keeps to both and `checkShipped` refuses a
  stored case that does not. The lists are in `docs/Settings.md`.
- **A long object that finds no room is not squeezed onto one square.** The generator
  draws the area's other kind there, or nothing. Until then a bed could be given one
  square and was drawn whole on half its size (`docs/History.md`).
- **The Christmas title adjective "Frosty" is "Icy".** *Why:* the snowman is called Frosty
  since the same day, and "The Frosty Star" would read as his. The replacement is the
  agent's proposal and waits for the owner (TODO 112).
- The tutorial lessons are hand-written and are not held to GEN-045.

## Additions of 2026-12-01, second round (the owner's rulings of the afternoon)

- **Expert and Very hard hold a hundred cases each** (owner; 36 and 60 before). Expert
  keeps its proportions, Very hard a third of each size. Every tier pack now holds a
  hundred: 600 everyday cases. A tier can hold `_titlesPerTier` times the number of
  places (120) before a title would repeat; `titleRound` refuses more. (Both are gone
  since the titles of 2026-12-03, GEN-033; see the additions of that day.)
- **The Christmas pack holds five hundred cases in five levels**, a hundred each: Very
  easy, Easy, Normal, Hard, Expert (owner). **No Very hard:** a grid of side n holds n
  pieces, what is lost and n - 1 of the cast of eight, so nine by nine is the largest.
  `christmasTiers` lists the levels.
- **A Christmas level has the shapes of the everyday level of the same name**
  (`_christmasShapes` returns the tier's own plan). So Christmas Hard has two-grid cases,
  six by eight and cut corners, and Christmas Expert has nine by nine, 22 cases with one
  liar and 22 with no touching. *Why the case rules are in:* their sentences name no
  man, woman or hat, and a liar or a no-touch case reads the same with the cast as with
  everyday people. Open for the owner: "No two people were next to each other" also
  counts what is lost, as it counts a wallet in a detective case (TODO 117).
- **Looks at Christmas: glasses and scarves** (owner; GEN-042 rewritten). The shapes that
  give everyday people hats and glasses give the cast glasses (three in ten) and
  scarves (four in ten), drawn per case. Statements about a look come from the clue
  families that start at Hard, so only Hard and Expert tell of one. Mrs Claus always has
  her glasses and Frosty and Pebble their scarves, at every level, because their figures
  are drawn with them (`CastMember.wears`; the agent's decision, TODO 117).
- **Ten things get lost and fifty adjectives name the cases** (`lostThings`,
  `_christmasAdjectives`, since that evening `christmasTitleAdjectives` in
  `lib/data/title_words.dart`): 500 titles, all different (`christmasCampaign` refuses a
  pack larger than that). Each run of ten slots loses each thing once under one
  adjective. The six new things have no drawing yet and show as a dark disc with "?"
  (`docs/Art.md` section 12). The lessons and the books keep to the first four
  (`firstLostThings`), which are drawn. (Since replaced by `drawnLostThings`, all ten, in
  `lib/engine/model.dart`.)
- **No Christmas slot needed a pinned seed.** The whole pack builds in about half a
  minute (measured 2026-12-01: 12 046 draws, 20 seconds), nine by nine and looks
  included. (`_christmasReseed` was kept empty then; it and the other seed tables are gone
  since 2026-12-03, GEN-067.) `tool/try_slot.dart christmas <level> <number> <offset>`
  tries a slot.
- **A liar never says "beside" the kind of object they stand on** (GEN-047): the lie
  would be false only because one's own object is not beside one.
- **All seven packs were made again** for GEN-047 and the new plans. Counted on
  2026-12-01 (`output/progress/stats_2026-12-01.txt`): 1100 cases; a long or cornered
  object in 804 of them; no area with two of a landmark; no case with more than a third
  of its statements relative.
- `tool/try_slot.dart` also takes `random <tier> <seed>`: one case made on request, for
  timing.

## Additions of 2026-12-01, third round (the owner's rulings of the evening)

What the second round says above about the Christmas pack (five hundred cases, five
levels, glasses and scarves, three who always wear theirs, the first four things, six
things without a drawing) held for some hours; it is kept as written and
`docs/History.md` says what replaced it. Since the night of 2026-12-01 all ten lost
things are drawn (`drawnLostThings` is 10 in `lib/engine/model.dart`).

- **The same three looks in every mode** (owner: "Hat, glasses and scarf in every mode").
  `allLooks` is hat, glasses, scarf. Where the shape of a slot gives looks, each person
  is given a hat (four in ten), glasses (three in ten) and a scarf (three in ten), each
  on its own; the Christmas cast in exactly the same way (`_drawLooks`). Which shapes
  give looks did not change.
- **Christmas has the mechanics of the other modes** (owner: "Own pack, same mechanics";
  GEN-042 rewritten). Its statements count men and women by each character's "he" or
  "she". What is lost is a thing and is counted by "anyone" alone.
- **The cast is twelve** (Dasher, Comet, Blitzen and Vixen joined), **and Christmas has a
  Very hard level**: six levels of a hundred, 600 Christmas cases beside the 600 everyday
  ones. A twelve by twelve case has eleven of the twelve.
- **A toy drum is lost in place of the reindeer.** Ten things and sixty adjectives give
  the 600 cases 600 different titles; the ten new adjectives are at the end of the list
  (Frozen, Painted, Enchanted, Dazzling, Treasured, Homemade, Splendid, Charming,
  Beloved, Peculiar: the agent's proposal, TODO 123), so they name the Very hard cases.
- **Whoever is drawn with a look has it in every case** (`CastMember.wears`): since this
  evening the hats of Santa, Tinsel, Juniper, Frosty and Noel, as their heads show them.
  An interim until the bare cast is drawn (TODO 121).
- **Every area lists three or more long or cornered objects**, and an area is furnished
  with one long kind and one one-square kind (GEN-046, `docs/Settings.md`). Twenty-seven
  objects are new; four places have more than twenty-six kinds and use digits as codes.
- **All seven packs were made again.** Measured that evening: Very easy, Easy, Normal and
  Hard in under ten seconds each, Expert in 32 seconds, Christmas (600 cases, 14 957
  draws) in 2 minutes 52 seconds, Very hard in a few minutes
  (`output/progress/regen_r2_2026-12-01.txt`, `huge_gen_r2_2026-12-01.txt`). The counts
  are in `output/progress/stats_r2_2026-12-01.txt`. No case is the one it was, so ticks
  saved on a phone point at other cases.

## Additions of 2026-12-01, fourth round (rooms that show their thing, fences that turn)

- **A room named after a thing shows that thing** (GEN-048; owner: "Named-thing rooms hold
  that thing"). An area can name the objects of which it must show one (`AreaSpec.must`;
  66 of the 102 areas do, `docs/Settings.md`). The draw lays one of them first, and a
  scene with an area too small for any of its must kinds is drawn again. `checkShipped`
  refuses a stored case with an area that shows none (`bareRoom`). The lessons are
  hand-written and are not held to it.
- **The lists of 39 areas changed and nine objects are new** (the room audit,
  `output/room_audit_2026-12-01.md`, approved whole by the owner): pine tree, apple tree,
  flower bush, dune, duck, swim ring, beach ball, paint pot, and the big rock of two
  squares. The Hotel's "Room 1" and "Room 2" are "Suite" and "Attic"; the Dunes have the
  sand floor.
- **No new kind code was needed.** The audit feared the Cabin would use all thirty-six
  letters and digits. A kind that no area lists any more is no longer a kind of its
  place (the Cabin's `tree` and `sack`, the leafy `tree` of the Forest, the Farm, the
  Stable and the Village, the Hotel's `sunbed`, the Train's `corner desk`, the
  Workshop's `kitchen corner counter`), so the most a place has is thirty-four (Home, Cabin,
  Village). The format is as it was: a kind code is a lower-case letter or a digit.
  Five places use digits (the Hotel joined Home, Cabin, Workshop and Village).
- **One name, one meaning, one or more shapes** (GEN-046 amended; owner: "Same name,
  several shapes"). A fence is three squares in a line or round a corner, a hedge two in
  a line or three round a corner; the draw chooses per object among the shapes that fit.
  The case text did not change: the instance mark already says which squares are one
  object, and `misshapenObject` accepts any shape of the name.
- **`fir tree` is read as "Christmas tree"** (owner). The word in the case text, in the
  data and in the file name stays `fir tree`; only the English name table changed
  (`enObjects`, `lib/engine/lang/en/en_gb.dart`), so no stored case changed for it.
- **All seven packs were made again**, 1200 cases. Measured on 2026-12-01: Very easy 3848
  draws (scene 1429 > unique 930 > wellFormed 930 > logic 930 > tier 121 > variety 100;
  3148 draws before the must rule), Easy 5474 draws, Normal 3940 draws in 3 seconds, Hard
  778 draws in 3 seconds, Expert 612 draws in 26 seconds, Christmas 16 516 draws in
  2 minutes 33 seconds, Very hard in 4 minutes 37 seconds. Thirty-four everyday and twenty-two Christmas Very hard
  slots have a pinned seed. The counts are in
  `output/progress/stats_r3_2026-12-01.txt` (`output/stats_round3_2026_12_01.dart`). No
  case is the one it was, so ticks saved on a phone point at other cases.
- **The Christmas cast is bare** (the night of 2026-12-01: the twelve heads were drawn
  again without a hat, glasses or a scarf). `CastMember.wears` is empty for everyone, so
  the third round's "whoever is drawn with a look has it in every case" has nothing to
  enforce and a hat is given case by case like the other looks: in Christmas Hard,
  Expert and Very hard each of the twelve wears one in 24 to 34 of a hundred
  appearances, and below Hard nobody has a look. The Christmas pack was made once, with
  this and the rooms together.

## Additions of 2026-12-01, fifth round (no "beside" a twin, counters and shelves)

- **Nobody on an object is said to be beside one of its kind** (GEN-049; owner, from
  `input/problem20`: two hay bales on touching squares read as one stack, so "beside a
  hay bale" from someone on the lower one looked false). Nor "could see" one, "had one in
  her row" or "on exactly 2 sides". `listCandidates` leaves such statements out, so no
  clue and no extra says them; `checkShipped` refuses them. The packs as they were held 43
  (27 clues and 16 extras in 40 of the 1200 cases: 4 Very easy, 2 Hard, 3 Expert, 6 Very
  hard, 25 Christmas); now none. No lesson ever had one.
- **The counter, the kitchen corner counter and the shelf moved** (`input/problem21`, `problem23`;
  owner: "Remove now, new drawings later"): the drawings show a kitchen counter and a
  pantry shelf, so they stand only where food is made, served or stored, and the shelf in
  shops and the Store Room; twenty rooms changed (`docs/Settings.md`).
- **All seven packs were made again**, 1200 cases. Measured that night: Very easy 3926
  draws, Easy 6201, Normal 4898 in 11 seconds, Hard 654 in 8 seconds, Expert 663 in 40
  seconds, Very hard 369 draws in 208 seconds, Christmas 13 917 draws in 203 seconds (with
  the two seed searches done; other work ran at the same time). Thirty-six everyday and
  twenty-eight Christmas Very hard slots have a pinned seed
  (`output/progress/huge_reseed_p20_2026-12-01.txt` and
  `christmas_reseed_p20_2026-12-01.txt`). No case is the
  one it was, so ticks saved on a phone point at other cases.

## Additions of 2026-12-01, sixth round (the diving board fixed at the pool's edge)

- **A diving board has one end on its area's edge and the other over the water** (GEN-050;
  owner, `input/problem33.jpeg`: "that thing to jump in the pool must be drawn upside down
  if the connection point is not on the pool edge. It makes no sense"). The scene draw
  keeps only the ways a board fits with exactly one end fixed (`mountEnd`,
  `lib/data/settings.dart`); `checkShipped` refuses any other (`looseMount`). The game draws
  the plate on that end, mirroring the drawing when it is the bottom or right one
  (`lib/widgets/anchors.dart`). Only the diving board has such an end (the table with
  reasons is in docs/Art.md section 12.17).
- **Measured**: before, 17 boards in the 1200 cases, 10 with no end on the edge or both, 5
  drawn the wrong way round (the owner's tutorial-010 among them), 2 right
  (`output/progress/gen050_before_2026-12-01.txt`). After, 11 boards, none loose, all 11
  fixed at their bottom or right end and so drawn mirrored
  (`gen050_after_2026-12-01.txt`; in drawn scenes the two ends come out about evenly, 71
  and 79 of 150). The filter makes no random call, so only Hotel cases changed: 3
  tutorial, 6 easy, 6 normal, 2 hard, 3 expert, 5 very hard, no Christmas case and no
  lesson. tutorial-010 itself is unchanged; its board is now drawn the right way round.

## Additions of 2026-12-02 (the emulator sweep: misfits, ladders, counters, a pier on water)

- **Objects leave rooms their drawings contradict** (owner's rulings on the sweep,
  `output/explore_emulator_2026-12-01/report.md`; GEN-029, `docs/Settings.md`): the counter
  (drawn with a till) leaves the Kitchens, the Galley and the Pantry; the ladder (lying
  flat) stays only where work is done; the park bench and the street bin stay outdoors;
  the banquet table leaves the workrooms; the log pile leaves the Hold. Every room keeps
  three long kinds and two of one square; the Workshop gains the corner bench and the
  Hotel the surfboard as kinds. Kitchens and the Galley must show the kitchen corner counter.
- **A pier touches water** (GEN-051): before, 24 of the 47 cases with a Pier had it away
  from the Sea (`output/progress/gen051_before_2026-12-02.txt`); after, none
  (`gen051_after_2026-12-02.txt`).
- **Every misfit removed** (the owner on the borderline list the same day: "Please remove
  all the misfits"), in the waiting places too; rooms filled back only with drawings that
  fit; the bookshelf and the kitchen worktop are new kinds; the service desk waits for
  its lying drawing; fourteen rooms are below the minimums until drawings come
  (`docs/Settings.md`, TODO 181 and 182).
- **All seven packs were made again**, 1200 cases (`output/progress/misfit2_build_<pack>.txt`):
  Very easy 4148 draws (the kitchen worktop of two squares lets a small Kitchen show
  what it is), Easy 5753, Normal 5625 in 9 seconds, Hard 814 in 5 seconds, Expert 608 in
  20 seconds, Very hard 437 draws in 193 seconds, Christmas 15 683 draws in 228 seconds.
  Both Very hard seed tables were searched in full (28 everyday slots moved on, 460 s; 13
  Christmas, 249 s). No case is the one it was, so ticks saved on a phone point at other
  cases.

## Additions of 2026-12-02, evening (the map viewers' report)

- **The owner's rulings on the three map viewers** (`output/campaign_2026-12-02/viewer_1.md`
  to `viewer_3.md`: "Fix all"; `docs/Settings.md`, progress note
  `output/progress/gen_mapsense_2026-12-02.md`): a footbridge crosses water from land to
  land (GEN-053); an outdoor room reaches the grid's outline (GEN-054); a room of water
  has four squares (GEN-055); two of a kind in a room at most, two long ones of a kind
  never side by side (GEN-056); the rooms of a case of two grids stand where the grids'
  names allow (GEN-057); nothing but what belongs on ice on an ice floor (GEN-058); a
  Pier beside water at two squares (GEN-051). The scene draw keeps every rule without a
  new random call; `checkShipped` refuses a case that breaks one.
- **New kinds** (input/new14): the service desk lying (Bank, Shop, Gift Shop, Mail
  Room, Post Office, hotel Lobby), the cargo pallet and cargo net, the haystack, the work
  table, the rock pool, the beach grass, the lane rope, the ball basket. The Hotel lost
  its school desk; the Camp's Field is drawn as grass (a view change only).
- **Measured** (`dart run output/mapsense_measure.dart`; `output/mapsense_2026-12-02/before.txt`
  and `after.txt`), over the 1200 cases, before and after: footbridges not reaching land
  at both ends 48 (12 on a dry Path) and 0 (3 footbridges, all from bank to bank); outdoor
  rooms shut in 39 and 0; rooms of water under four squares 53 and 0; rooms with three or
  more of a kind 798 (517 cases) and 0; pairs of long objects of a kind touching 176 (139
  cases) and 0; cases of two grids against their names 18 of 34 and 0; objects on the ice
  that do not belong there 55 and 0; Piers beside water at one square 11 and 0; hotel
  desks 42 and 0. The lessons, hand-written, keep one room with three of a kind and one
  room on the wrong grid (TODO 190).
- **All seven packs were made again** (`output/progress/mapsense_build_<pack>.txt`): Very
  easy 4938 draws, Easy 5445, Normal 6024 in 9 seconds, Hard 1204 in 7 seconds, Expert 810
  in 26 seconds, Very hard 397 draws in 291 seconds, Christmas 15 197 draws in 266
  seconds. Both Very hard seed tables were searched in full, six at once, 40 seconds a
  seed (`huge_reseed_mapsense_2026-12-02.txt`, 710 s, 33 slots moved on;
  `christmas_reseed_mapsense_2026-12-02.txt`, 478 s, 34). No case is the one it was.
- **Extras never make a case harder** (GEN-035): hard-068 of this build needed a what-if
  with all its extras counted as statements and counting without (GEN-039 S3). The
  generator now lets the last extras go until they do not; it makes no random call and
  decides no draw, so the packs were built once more with the same cases (the same draws)
  and only some extras fewer (`mapsense_build2_<pack>.txt`).

## Additions of 2026-12-02, the ruby round (three modes, extras)

- **Three modes, three sets of packs** (GEN-061; owner, 2026-12-02: "each with its own
  cases"). Detective keeps `cases_<tier>.dart` (ids `easy-003`); Cats has one pack
  `cases_cat.dart` (ids `cat-easy-003`, `catCampaign`), Christmas `cases_christmas.dart`
  (`christmasCampaign`, now over twelve places). Each has the six levels of a hundred with
  the shapes of the Detective level of the same name. `lib/data/cases.dart` gives
  `casePacks`, `catPacks` and `christmasPacks` by level name; the screens read them
  through `packsFor(Mode)` (`lib/services/packs.dart`). Cats seeds start at 2 000 000, and
  "Very hard" of each mode has its own table of moved seeds (`_hugeReseed`,
  `_catReseed`, `_christmasReseed`), found as before with `tool/try_slot.dart` under a
  time limit (`output/ruby_data/reseed.py`).
- **A Cats case is named after its find**: the find is the case's by its number (`findOf`:
  the ten cat finds in equal turn, ten of each per level), and the title is "The
  <adjective> <find>" with one of sixty adjectives that moves on every ten cases, so the
  600 titles differ. `checkShipped` refuses a Cats case whose title names another find,
  and a case of a mode's pack in a place of another mode.
- **The silent piece wears nothing** (GEN-059): the generator draws no look for it and
  `checkShipped` refuses one; the case text calls its line `silent`.
- **Extras** (GEN-062, GEN-063; owner, 2026-12-02): every extra takes away a square its
  speaker's own statements (the card and the extras before it) allow, and leaves two at
  least; a statement that says nothing of the speaker's own square ("was alone") is no
  longer an extra. No two people make the same statement, on the card or in the extras.
  So a suspect may have fewer than three statements in all.

## Additions of 2026-12-03 (the drawn kinds, the book finds)

- **The kinds drawn on the night of 2026-12-02 are in the packs** (GEN-064,
  `docs/Settings.md`): the scratching post, cat bed, food bowl, cardboard box, chimney,
  cat tunnel, skylight, snow bank, tool bench and drying rack, and the Cat Cafe's Nap
  Room. Only the places that got one were drawn again: 54 Detective cases (the Home,
  nine a level: the tool bench in the Garage), 251 Cats cases (the Home, the Farm, the
  Apartment Building, the Cat Cafe, the Rooftops; 42 have the Nap Room) and 343 Christmas
  cases (the Workshop, the Stable, the Village, Winter City, the Frozen Lake, Grandma's
  House, Winter Park); every other case is as it was. The Very hard seeds of those places
  only were searched again, six at once, 40 seconds a seed
  (`output/ruby_data/reseed_some.py`; `huge_reseed_2026-12-03.txt`, 9 slots, 122 s;
  `cat_reseed_2026-12-03.txt`, 42 slots, 162 s; `christmas_reseed_2026-12-03.txt`, 58
  slots, 346 s): 32, 21 and 30 of the hundred are moved on. *Why only those:* a slot's
  scene is drawn from its own place alone, so a slot of an unchanged place makes the same
  case on the same seed, and searching it again could only move it for the machine's
  load. With the Nap Room every place of every mode holds two grids (`holdsShape`), so no
  Cats slot gives its turn any more.
- **A book has all ten finds in equal turn** (GEN-059; owner, 2026-12-02: "All things in
  equal turn"): a book case's id ends in its number in the whole book,
  `book-<book>-<chapter>-<n>` with n from 1 to 120 (`bookCampaign`; 1 to 60 until
  2026-12-09, when a chapter grew from five cases to ten), so `findOf` gives each of the
  ten finds twelve times (six until then). Numbered within the chapter, as until
  2026-12-03, a book had only five of them. The seeds and the scenes are the same; only the ids, and
  with them the finds, change.
- **Titles name the find** (GEN-033 as amended; owner, `input/problem46`): "The
  <adjective> <find>" in every mode, the adjective one that fits the find
  (`titleAdjectivesFor`), its turn `titleTurn` (the level times ten, plus one every ten
  cases), so no title comes twice in a level. The scenes are as they were (the title
  takes no random call of the scene); every pack and the books were written again.
- **The evening of 2026-12-03**: titles end "in the" one of the case's areas, never the
  find's (`titleWithArea`), at most 42 characters in every language, and the build makes
  every title of a mode different (`distinctTitles`, the Detective levels in order); the
  fence lies only across (GEN-046); the round 7 kinds and the hedges joined their rooms.
  The Very hard seeds of every place whose draws changed were searched again, six at once,
  40 seconds a seed (`*_reseed_fence_2026-12-03.txt`, 615, 670 and 587 s; then
  `*_reseed_hedge_2026-12-03.txt` for the places that got the hedge): 31 Detective, 29
  Cats and 34 Christmas slots of a hundred are moved on (after the search again the same
  afternoon, `*_reseed_line_2026-12-03.txt`: 31, 25 and 25, the counts that were in
  `lib/gen/gen_campaign.dart` until the seed tables went that evening, GEN-067). The packs are built in one run
  (`dart run tool/generate_cases.dart`), so that each Detective level sees the titles of
  the levels before it; `--only=<level>` reads them from the shipped packs.

## Additions of 2026-12-03, night (speed and robustness, GEN-067)

- **Owner**: "a code robustness and algorithm optimization to hopefully decrease level
  generation time"; on the packs: "Yes, new puzzles are fine", every case keeping its
  guarantees. Measured with `tool/profile_gen.dart` (eight packs at once, other work on
  the machine): before, 644 seconds in all, four fifths of every large pack in the exact
  solver while statements were added; the Very hard pack 170 s with its seeds moved on
  by hand. The whole build (`dart run tool/generate_cases.dart`, one process) now takes
  about a minute and a half: Very easy under a second, Easy 1 s, Normal 3 s, Hard 1 s,
  Expert 4 s, Very hard 19 s, Christmas 28 s, Cats 26 s
  (`output/progress/speed/regen.txt`).
- **What changed**: the exact solver with its shadow and tables (section 3); a count of
  squares per draw and per round of adding instead of seed tables (section 3); the
  statements' notation written once per draw; the logic solver's witness search for "more
  in A than in B" keeps the rows and columns taken as flags (the same steps: 5 386
  solves compared, none differ).
- **Every pack was made again.** Very easy and Easy came out the same; 9 Normal, 16 Hard,
  8 Expert, 50 Very hard, 78 Christmas and 87 Cats cases changed (titles aside;
  `output/progress/speed/changed.txt`). The mix of techniques and the number of
  statements stayed as they were (`output/progress/speed/quality.txt`: Very hard 15.7
  statements a case, was 15.5; 57 need a what-if, was 55). Ticks saved on a phone for a
  changed case point at another case. The books were made again.
