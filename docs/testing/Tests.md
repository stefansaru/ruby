# Tests

Written 2026-11-24, revised 2026-11-25 and 2026-12-01 (docs audit: index, inventory
checked against the files under `test/`). An inventory of every test file under `test/`: what it covers and which
GEN requirements it cites. A test cites a requirement by putting the id at the start of its
name; `test/requirements_test.dart` fails when a requirement in
[the GEN register](../requirements/gen/README.md) is cited by no test, or a test cites an id
that is not in the register. *Why an inventory:* so that a reader can find the test for a
rule without opening every file, and can see which rules a file would stop guarding if it
were deleted.

Run everything with `flutter test`. Why each gate exists is in `docs/Testing.md`; checks a
person does by hand are in [ManualTestPlan.md](ManualTestPlan.md).

The number of tests is not written here; `flutter test` prints it.

The tables were added round by round, so a file can have more than one row: the first
row says what it was written for, later rows what was added. A row marked "as it was
that day" is overtaken by a later row of the same file.

## Index

| Section | What is in it |
|---|---|
| Engine | `test/engine/`: rules, format, solvers, wording, session, hardening, edges |
| Exploratory | `test/explore/` and the second witness in `test/support/` |
| Generator | `test/gen/gen_test.dart` |
| Shipped packs | `test/data/`: round 3, mapping, packs |
| Screens | `test/screens/`: edges and the playable draft |
| Whole-repository checks | architecture and the requirements register |
| What has no automated test yet | the gaps as of 2026-11-25 |
| Additions of 2026-11-26 | Christmas, glossary, more places, books, lessons, finds, art |
| Additions of 2026-11-27 and 2026-12-01 | Very hard, pictures, heads; second round (misplaced line, GEN-047, seed limit) |
| Evening: the languages | `test/lang/` and its support files |
| Night: enlarging the grid | `zoom_test.dart`; third round (fonts menu, art, Christmas twelve, long objects) |
| Night: fonts, numbers, right and wrong, hints on the grid | `hint_walk_test`, `hint_bar_test`, `numbers_test`, `fonts_test`, `standing_test`, `lesson_words_test`; the object card and GEN-048 |
| Fifth round | magnifying glass, sound |
| The shared wording layer | `story_words_test`, `narrow_test`, W6, the `awaited` lists emptied |
| Sixth round | the screens in pixel art (`ui_art_test`) |
| Files with no row elsewhere | `objects_test`, `book_plan_test`, `coverage_floor.dart`, the `*_coverage_test` and `*_robust_test` files of the audits |

## Engine (`test/engine/`)

| File | What it covers | GEN ids |
|---|---|---|
| `fixtures.dart` | Not a test. The hand-written starter case (4 by 4, three suspects) and the clue board (5 by 5 with a door, a window and five people, to which tests add clue lines), plus the board's reference placement. | — |
| `clue_test.dart` | The placement rules on the board (row and column conflict, blocking objects, the finder is the one other person in the silent piece's area). The words about one square: beside, in front of, corners, edge, seeing, an object in the row or column. Every clue type's meaning against the reference placement: one person, two people, company, general clues. `negate` gives the opposite. The no-touch rule. | 001, 002, 003, 004, 005, 012 |
| `case_text_test.dart` | The case text format. The starter case parses into the model. A written case parses back to the same text, including every less common clue form. Everything the parser refuses: unknown names, a broken grid, a split area, a person on a blocking object, zero or two silent pieces, reused ids, a cast too large for the grids, a door off a wall, numbers out of range, stray words, impossible relations. A stated solution that breaks the case; a statement by the victim; a liar case with one statement. | 006, 007, 008, 009, 011 |
| `solver_test.dart` | The exact solver: one solution for the starter case, more than one when a clue is removed, every solution found obeys the rules and the limit, no solution leaves the silent piece alone or in a crowd, no-touch removes placements, exactly one false statement in a liar case. The logic solver: solves the starter case with `single` as the hardest technique; stops when capped below a technique the case needs; never calls a case with two answers solved; keeps the player's fixed squares and reports a contradiction on a wrong one; every step says what it did; a liar case is solved by testing each statement; the victim is the last person placed, and a victim the player has placed is taken as given (two tests). | 003, 010, 011, 012, 013, 014, 015, 026, 031 |
| `wording_test.dart` | The exact English sentence for each clue type, the silent piece's card and the case rules. Rows and columns are numbered ("column 4"; columns were letters until 2026-12-01), no compass words. | 024 |
| `session_test.dart` | `CaseSession`: a snapshot puts back the board, crosses, selection and undo history (APP-GAM-008, 2026-12-03); placing, replacing and removing people, and a person is never pushed off a square by another; people sharing a row or column are reported, not refused; solved only with everyone on the certified squares; hints walk a case from each pack to its solution, name a wrong placement first and carry the steps that explain them; the squares in the row and column of a placed person are crossed out. | 001, 003, 026 |
| `hardening_test.dart` | Added with the audit of 2026-11-25. Values the parser refuses (a header line twice, a missing setting, a name used twice, keyword traits, distances under 2, negative counts, sides outside 1 to 4, a person twice in a solution, two openings on one wall). `readHeader` agrees with `parseCase` on every shipped case and never throws. The session: a tap places, lifts, is refused or is ignored once solved; the victim waits; a card's statements and extras; a hint is worked out once per board. One statement's pieces without the case rules. Liar cases: the solver names the lie, a hint never quotes it as true, there are no extras. Two grids: squares and lines named with their grid. Capacity, clashes, random ids. Which openings the clues need, for every clue type. Config refusals; a case that does not parse, a clue to spare and a silent suspect are reported; every setting has areas for two grids. | 006, 007, 011, 017, 019, 020, 026, 034, 035, 036 |
| `edges_test.dart` | Added 2026-11-25. Parser refusals with their reasons (malformed header and scene lines, an area on two grids, unknown tests and clues, an offset of nothing, extras without a solution; a refusal names its line, or the case). The "everyone else" pieces, one per person. Negated wordings ("exactly N sides", "in my row"), and a negated clue has a sentence but is never stored. The rule sentence of a tall grid. A sentence for every technique; the victim rule in the words of the mode; hint lines for the victim and for a suspect with a harder step; the solved line and the rules sheet in both modes. A liar case where every statement as the lie fails; a hint still names someone, the victim last, when logic cannot finish. | 004, 006, 011, 024, 026, 027, 035 |

## Exploratory (`test/explore/`, helpers in `test/support/`)

Added 2026-11-25. These draw their own inputs from a fixed seed; the rules they explore are
listed in [Exploratory.md](Exploratory.md). `RUBY_EXPLORE=<n>` makes them draw n times more.

| File | What it covers | GEN ids |
|---|---|---|
| `meaning_test.dart` | The engine against the oracle: the certified answers; every shipped clue on random boards; whether a board is an answer; the slow search finds one answer on small cases; every clue form on the fixture board and on a two-grid scene; the rules of no-touch and cut-corner scenes. | 038 |
| `solvers_test.dart` | For every clue form, alone, in pairs, with no-touch and with one liar, the exact solver finds exactly what the slow search finds. No technique rules out a square an answer uses, also on a grid with rows to spare. A placement never pushes someone off a square. | 038, 011, 013, 027, 001 |
| `symmetry_test.dart` | Every case mirrored left to right and top to bottom has one answer, the mirror, and is solved by logic; the mirror changes what it should; mirroring twice gives the case back; extras counted as clues leave one answer. | 039 |
| `play_test.dart` | A random player on cases of every tier with eight invariants checked after every action; hints finish any board. A cross on a part-filled board is final, for every clue form and on wrong boards; so is a tick of a statement about the speaker and the people it names (since 2026-12-01 a tick of a statement about everybody else may turn into a cross). The solver never rules out a true square from any correct board. | 040, 036, 013, 026 |
| `words_test.dart` | Every shipped sentence against its notation: names, directions, counts, denials, pronouns; two-grid rows and columns say "of her grid"; thirty wrong sentences are noticed. | 041 |
| `fuzz_test.dart` | Damaged case text is refused or sound, and never throws anything else; junk is refused; cases made on request pass the shipped check, the oracle and both mirrors; random taps on the screen at four sizes raise no error. | 006, 037, 040 |

`test/support/oracle.dart` is the second witness (it may not import the game;
`architecture_test.dart` checks that). `transform.dart` mirrors case text. `explore.dart`
loads the packs and draws boards.

## Generator (`test/gen/`)

| File | What it covers | GEN ids |
|---|---|---|
| `gen_test.dart` | (2026-12-01: in scenes drawn from thirty seeds for every place with title words, a landmark stands once in an area and every long or cornered object has its shape and lies in one area; every shape is drawn often; one name has one shape in every place; a second fireplace, half a bed and an object of four squares are refused: 045, 046.) (2026-11-29: an accepted case mixes its kinds of statement, a third at most relative, and such a case is refused when shipped; a door joins a building in every place that can be drawn, and one between two outdoor areas is refused: 025, 044.) Same config, same case; a different seed, a different case. `GenConfig` refuses nonsense by field name. The funnel narrows gate by gate and ends in one case; a slot that cannot be filled says so. An accepted case mixes clue families. Drawn scenes obey the placement rules, have one victim and distinct tokens, and parse on their own; a non-square grid states its empty columns; cut-corner grids lose squares; titles differ per index and setting; no title word is in two settings. Clue candidates are all true, limited to the families the tier has reached, never about the victim or the victim's area; either-or area clues list areas in area order. Chosen clues leave one solution, give every suspect a statement and have none to spare. A generated liar case has exactly one false statement. The campaign: unique ids, seeds and title indexes; every pack after the tutorial visits every setting (the test skips the tutorial, which also holds all twelve since 2026-11-25). | 001, 002, 003, 004, 011, 015, 016, 017, 018, 019, 020, 021, 025, 027, 028, 033, 044, 045, 046 |

## Shipped packs (`test/data/`)

| File | What it covers | GEN ids |
|---|---|---|
| `round3_test.dart` | A hundred cases in each of tutorial, easy, normal and hard. Titles end in a word of the case's setting and never repeat. No door or window without a clue that uses it; none in tutorial and easy; an unused door is refused. Extras are true, new, spoken by a suspect, never about company in the silent piece's area, at most three statements per suspect, and the case is the same puzzle without them; a false extra cannot be parsed. Statement marks: all ticked on the answer (one cross in a liar case), never a cross on correct placements, a cross on a contradicting placement, the victim with one companion ticked and with two crossed at once (since late 2026-12-01). Cases made on request: same seed same case, every tier passes `checkShipped`. Progress, mode and opened extras survive a restart. | 033, 034, 035, 036, 037 |
| `mapping_test.dart` | The settings list: every area lists only objects of its setting, every object has an area, boats are on water, cars on roads, furniture indoors, trees outdoors, no boat in the Pines. Every shipped case: each object stands in an area that lists it (and a misplaced one is reported with its square); the silent piece is listed last and begins with V; the solver places the silent piece after every suspect and hints never name it earlier; tutorial and easy cases are solved with clue and single only. | 029, 030, 031, 032 |
| `packs_test.dart` | There is a pack for every tier and a case for every campaign slot. For each tier: every case passes the honest check (`checkShipped`: parses, exactly one solution and it is the certified one, solved by logic to the same answer within the tier, every suspect speaks, no clue to spare, at most a third of the statements relative, no door but onto a building, no second landmark in an area and no object off its shape); every case is stored exactly as `writeCase` writes it, matches its slot (id, setting, rules, cast size) and has a title no other case in the pack has; every clue reads as a full sentence with no compass words; no statement mentions the silent piece. Across tiers: each case is not solved when its hardest technique is taken away; a hint is available from every correct partial placement; pack files carry the generated header; regenerating the tutorial and easy packs reproduces the files byte for byte (the dry run covers all eight packs: six tiers, Cats and Christmas); every case uses a known setting and only its areas and objects. | 009, 010, 013, 014, 015, 019, 020, 021, 022, 024, 025, 026, 044, 045, 046 |

## Screens (`test/screens/`)

| File | What it covers | GEN ids |
|---|---|---|
| `edges_test.dart` | Added with the audit of 2026-11-25. Nothing overflows and every square can be tapped on a phone on its side, a short wide window, a small phone and a tablet, for a tutorial, a two-grid and a 9 by 9 case. A solved board no longer changes and the hint says so. Everyone placed but wrong gives a notice. "Next case" and "Back to the list". Rules, general clues, traits, doors and two-grid squares are shown. A random case that cannot be made frees the button and says so; the real background maker returns a sound case; a tier that yields nothing is an error. The app starts from what the device saved, and without storage; a failing store does not stop the game; nonsense saved numbers are read as nothing. | 037 |
| `play_test.dart` | Widget tests of the playable draft. The app opens on the packs and into a case. A tutorial, an easy and a two-grid hard case are played to "Case solved" by tapping, including a refused blocked square, a hint about a wrong placement that ends "Take ... off this square" and moves nobody, "Start again" (which ends the hint), and a hint walked to "One square is left for ..." with nobody placed (2026-12-01; until then the hint page). A solved case shows a green tick in the list. The menu (2026-12-01) has no "How to play", switches to letters and to cat mode, is the same inside a case, where Detective mode tells the open case again, and opens the glossary. The random-case button is under every level's list and on screen without scrolling, and not under the Tutorial tab (APP-GAM-008, 2026-12-03). The button under a pack makes and opens a new case. Statements are a checklist: a tick on a fitting square, a cross on a contradicting one, one more statement after "+". Tapping a placed person lifts them whoever is selected; a placed card is greyed and the next person is selected. A hint opens no page: it is told on the grid in a bar above the cards, and Close puts it away (APP-GAM-006; until 2026-12-01 a page of steps). Cat mode ends with "found the mouse". Christmas mode lists its own pack, tells a case by what it lost and ends with "found the star"; the saved mode comes back; a tier case is never told as Christmas. | 037, 042 |

## Whole-repository checks (`test/`)

| File | What it covers | GEN ids |
|---|---|---|
| `architecture_test.dart` | The layer rules, read from the import lines of the source files: the engine imports no Flutter, no `dart:io`, no generator and no data; the generator imports no Flutter and no `dart:io`; only `lib/services/random_case.dart` imports the generator; screens and widgets never name it; data files import only data files. A generated file says so in its first line and only generated files do. No hand-written source file reaches 2000 lines. | 022, 023 |
| `requirements_test.dart` | Keeps the GEN register and the tests in step: the register exists with its template; every requirement is cited by a test; every cited id is in the register; every requirement file starts with its id and has the four headings and a status; the index lists every requirement. | (cites none; it checks the others) |

## What has no automated test yet

- Notes, the hint ladder, the purchase and the daily case: not built, so their APP
  requirements have no tests. They are ❌ in
  [Requirements.md](../requirements/Requirements.md).
- The sentence of a few clue forms is not pinned by `wording_test.dart`: the grid clue
  ("was on the **Upstairs** grid"), in front of a door, same grid, same position, and the
  "of her grid" ending on two-grid cases. The data tests only check that such sentences are
  well formed.
- The Python art tools (`tool/write_sprite_prompts.py`, `tool/cut_sheets.py`) have no
  test of their own; the first checks its tables against `lib/data/settings.dart` when it
  runs, and `test/widgets/art_test.dart` fails when an object, a floor or a token the
  game can ask for has no file in `assets/art/`. That test also draws four cases with the
  art; set `RUBY_SHOTS=output/shots` to save the pictures. Whether the art looks right is
  not tested: that is the owner's eye (TODO 89).
- Generating every pack but tutorial and easy inside the suite. They are compared by
  `dart run tool/generate_cases.dart --dry-run`, a commit gate.

## Additions of 2026-11-26

| File | What it covers | GEN ids |
|---|---|---|
| `test/data/christmas_test.dart` | The Christmas places are apart from the everyday ones and list only their own objects; an object is the same thing in every place; the cast have a letter each. The pack has a sound case for every slot at the slot's level; every case names what is lost, in its title too; every place loses every thing; only the cast appear and no sentence counts men, women or hats; eight slots are rebuilt exactly; no tier pack holds a Christmas case. Since 2026-12-01: 500 cases in five levels of 100 with 500 different titles, none of them a name of the cast; each level has the shapes of the everyday level of its name; looks are glasses and scarves, counted only from Hard up, with their sentences word for word; a hat at Christmas, a look below Hard, Mrs Claus without her glasses and a scarf in an everyday case are refused by `checkShipped`; every sentence that names what is lost is read with each of the ten things. The `lost` line round-trips, and an unknown thing, a second line and a bad config are refused. The Christmas story uses none of the detective or cat words. **(As it was that day; rewritten on the evening of 2026-12-01, see the table of the third round below.)** | 042 |
| `test/data/glossary_test.dart` | Every glossary picture parses, lights a square and crosses out only squares its clue refuses; the pictures of beside, above, left, on, in front of, see, alone and same position light exactly the squares the rules say; every statement of every shipped case and lesson, in every story, links every term it uses and its pieces read as the sentence; an explanation follows the story. |
| `test/data/more_settings_test.dart` | The sixteen places that wait for drawings: thirty-two places in all with no id or name twice; the Christmas flag is on every Christmas place and on no everyday one; each lists only its own objects and every object has an area; an object is the same thing everywhere; an area has one floor and is indoors or outdoors everywhere, and no new floor is needed; no title word is in two places; **no shipped case takes place in one of them**; the generator makes a sound case in each. |
| `test/widgets/glossary_test.dart` | The Glossary page draws every term in the three stories and, under them, the heading "Objects" with cards of the story's objects (2026-12-01); a tap on the word "beside" of a statement opens its term, a tap beside it still selects the card, and a tap on the object after it opens that object's card; an object word of a statement links to that object and "in" to its term, while an area's name is no link. With `RUBY_SHOTS` set it saves a picture of the page. |
| `test/book/book_test.dart` | Not a check: with `RUBY_BOOK` set it draws the maps, solved maps and word pictures of the printed books and writes their words (docs/features/Books.md). Without it, it does nothing. |
| `test/data/lessons_test.dart` | The fifteen lessons are sound (`lessonProblems`: one solution, solved by logic, steps that fit the case); their ids; each is told with the cast of its mode with the same answer, and the Christmas lessons have no statement about men, women or hats; the words of a step follow the story; a broken lesson is caught. |
| `test/screens/lesson_test.dart` | Every lesson is played through its walkthrough in all three tellings by making the move each step waits for where the screen shows it (`test/support/lesson_play.dart`: the tap must fall inside what the step lights); every step that lights something has found it; the X closes the walkthrough (2026-12-03; until then Skip); a read step blocks every tap and a waiting step takes only its own square; the Tutorial tab lists the lessons and the easiest tier is called "Very easy". APP-GAM-006: lesson 2 opens the hint with the lamp, the next step lights the lamp, the grid and the bar and lets no other tap through, the last mark is the square the step asks for, and placing ends the hint. APP-UX-010: a lesson shows the numbers with the switch off. With `RUBY_SHOTS` set it saves pictures of some steps. |
| `test/screens/placement_pulse_test.dart` | (2026-12-03, APP-GAM-015) A piece placed on its square swells twice and then the list scrolls to the next person's card; on a wrong square once, and nothing scrolls; with reduced motion no pulse and the list jumps; in a lesson the piece pulses and the list is left to the step. `placeSwell` swells and settles once per pulse. |
| `test/engine/finds_test.dart` | GEN-043: the finds take turns by case number and every tier has all four in both stories; a case that counts the silent piece as a man or woman stays with somebody; every shipped statement names the thing exactly where it is counted and nowhere uses the stand-in name; each counting clue has its words; card, solved line, hint and rule line of every find. |
| `test/widgets/art_test.dart` (added to) | No floor file is darker than 115; the victim's drawing is wider than tall; cat mode shows a cat when one is drawn and the person otherwise; on every drawn case the area-name tabs are painted after every image and every disc. **(As it was that day; rewritten on the evening of 2026-12-01, see the table of the third round below.)** | - |

Not tested: whether the lightened floors look right (the owner's eye, TODO 89). The
Christmas art arrived the same evening and `test/widgets/art_test.dart` covers it.

## Additions of 2026-11-27 and 2026-12-01

| File | What it covers | GEN ids |
|---|---|---|
| `test/data/huge_test.dart` | The Very hard pack (2026-11-27): the plan is 34, 33 and 33 of 10, 11 and 12 (a hundred since 2026-12-01); the pack holds it case by case; the tier is called "Very hard". Its tab lists every case, and (2026-12-01) a random case of it says "this can take a few minutes", offers "Cancel", and the button comes back when the wait is given up. | - |
| `test/screens/look_shots_test.dart` | Not a check (2026-12-01). With `RUBY_SHOTS` set to a folder it writes pictures for the owner: the case list with its pinned button, and a case with heads and the same case with letters, in each story; since the afternoon of 2026-12-01 also a Christmas Expert case and an everyday Hard case rich in looks, as heads and as letters, and a sheet of the eight of the cast with glasses and a scarf at three sizes beside their lettered discs (`looks_sheet.png`, used to place the stand-ins). Without it, it does nothing. **(As it was that day; rewritten on the evening of 2026-12-01, see the table of the third round below.)** | - |
| `test/widgets/art_test.dart` (added to, 2026-12-01) | A person is a head or a letter, never both; a thing to find stays its drawing in both views; the victim's head is taken from the left of the lying figure; a head drawn by itself is used whole once it exists; the Kitchen's floor is repeated three times along a square and the Garden's once. **(As it was that day; rewritten on the evening of 2026-12-01, see the table of the third round below.)** | - |

Changed on 2026-12-01 and described in their rows above: `test/screens/play_test.dart`
(the menu test, the test "the random case button is under every list"),
`test/gen/gen_test.dart` and `test/data/packs_test.dart` (GEN-045, GEN-046),
`test/widgets/glossary_test.dart` (objects and "in").

Added in the second round of 2026-12-01:

| File | What it holds | GEN |
|---|---|---|
| `test/widgets/art_test.dart` | Rewritten to the shape of `Piece`: a shared head is cut from the figure and is not `distinct`; the lying victim's head has one quarter turn, the mouse's none; a head of one's own is found by the person's name, is whole and `distinct`; a cat's by the letter, twelve of each sex, round and round. New: the looks are laid over a bare head and marked on a lettered disc; on each of the Christmas cast what is drawn in and what is laid on together are exactly what the case says, and the three drawn with a look have it in every shipped case; an overlay drawing is used when it exists; every kind of piece paints at two sizes. The six lost things without a drawing are an `awaitedLost` list: each must be missing (or leave the list) and shows as "?". The drawn cases include a Christmas case with looks and one that lost an undrawn thing. **(As it was that day; rewritten on the evening of 2026-12-01, see the table of the third round below.)** | 042 |
| `test/screens/play_test.dart` | New: someone on a wrong square gets the line `misplaced-<id>`, "Incorrectly placed.", with "Place on a different square that meets these criteria." when every statement of theirs is ticked; the card is not dimmed, also when somebody else is chosen; on the right square the line is gone and the card steps back. The case is found by its property, not by its number. Christmas mode shows its own level tabs (six with Very hard since the evening of 2026-12-01; five that afternoon). | 042 |
| `test/data/packs_test.dart` | New: in every pack, whoever says "beside", "see" or "in my row" of the kind of object they are on says something true (so it is about another object), liar cases included. | 047 |
| `test/screens/edges_test.dart` | New: a seed that takes too long is given up for the next and the wait ends (`RandomCases.seedLimit`), with a real isolate; giving up by hand ends it at once. `solve` taps the token of a card, not its middle, where a linked word may lie. | 037 |
| `test/explore/fuzz_test.dart`, `test/data/round3_test.dart` | Very hard cases made on request come from `quickHugeSeeds` (`test/support/explore.dart`), seeds measured to be quick. Until then F3 drew its seeds and ran for over forty minutes. | 037 |

Not tested on 2026-12-01:

- **Where the stand-in glasses and scarf sit** on each of the eight Christmas heads, and
  whether the marks on a lettered disc can be read on a small square: the agent looked
  at `output/shots/looks_sheet.png`; the owner's eye decides (TODO 117, MT-19).
- **The 30 seconds of a Very hard seed on a phone.** The limit and the hand-over to the
  next seed are tested with other durations; how many seeds a phone needs is not known.

- **How the heads look.** `test/widgets/art_test.dart` holds which picture is chosen;
  whether a head cut out of a whole figure sits well in its ring, and whether two rings
  can be told apart, is the owner's eye (TODO 110, MT-18.6 to 18.8).
- **A real cancelled isolate.** The widget test replaces `RandomCases.inBackground` and
  ends its future with the "given up" error; `RandomCases.cancel` killing an isolate that
  is making a Very hard case is checked by hand (MT-18.3).
- **Whether three small tiles to a square are small enough** (MT-18.10). The test only
  holds the number.
- **The books** with the new objects and the heads (TODO 114).

## Additions of 2026-12-01, evening: the languages (`test/lang/`)

Written once and run for every language on the menu, and for the one the environment
variable `RUBY_LANG` names while it is being written (`RUBY_LANG=fr flutter test
test/lang`). A translator registers nothing.

| File | What it holds |
|---|---|
| `test/lang/languages_test.dart` | Per language: **every entry of the catalogue** (`lib/engine/lang/catalogue.dart`) is said without a throw, an unfilled placeholder, a `null` or an open mark, and a statement's links are exactly `termsOfClue` plus objects it speaks of; **every statement, extra, card line, solved line, rule, card title, name and title of every shipped case and lesson in every story** the same, with no English name left where the language has its own; the hints of a sample of cases from start to end; **an entry for every name** (`nameKeys()`: objects, areas, grids, places, looks, finds, lost things, title words of all three lists of settings); **every lesson line** has its text, none is kept for a line that is gone, every step reads whole in every story and stays short; **no two titles of a pack** and no two title words read alike; every glossary term has a title and a text in every story and its picture's sentence links it. |
| `test/lang/walk_test.dart` | APP-L10N-002. The app is walked (`test/support/walk.dart`: every tab of the list, the menu, the list of languages, the whole glossary, a lesson's walkthrough, a lesson, an everyday case and a Christmas case each with a term card, an object card, a hint on the grid step by step (the hint page until the night of 2026-12-01), a wrong placement and its hint, and solved; cases with a rule) in the **marked language** (`test/support/marked_wording.dart`: English with a mark before everything it says): every text, tooltip and screen-reader label on screen carries the mark. Then in every real language but English (UK): no text reads as it does in English, but for what the language lists in `sameAsEnglish`. The Language entry: only languages on offer, each with flag and own name, the tick, the switch at once and from inside a case, Flutter's locale. |
| `test/lang/layer_test.dart` | The marks (strip, first link per term, pieces); the eight languages in order, their codes and flags, a phone's language mapped to the nearest; a language under way is listed, not offered, and answers nothing; `Progress.language`: English (UK) in a test, saved and restored, a language not on offer refused, the start language; English (US): its words, "a" or "an" after a renamed object, the floors, titles, that it differs in nothing but its tables, its lesson lines are lines the lessons have; the marked language marks every getter of the interface and every entry of the catalogue; the catalogue has every kind of statement the shipped cases make. |
| `test/support/languages.dart`, `walk.dart`, `marked_wording.dart` | Support: which languages to test, the walk, the marked language. |
| `test/screens/language_shots_test.dart` | Not a check. With `RUBY_SHOTS` set it writes about thirty pictures of the app in the language `RUBY_LANG` names to `<folder>/<code>/`. Flags are empty boxes there (the test font has no emoji). |

Changed: `test/architecture_test.dart` lets an engine file import files under
`lib/engine/` in any of its folders (`within`); `test/data/glossary_test.dart` reads a
term's links from the wording's marks (`Term.linked`, `TermPicture.linked`), no longer
from patterns; `test/book/book_test.dart` sets English (UK) before it writes a book.

Not tested by a machine: that a translation is good; the names drawn on the grid by a
painter (they go through `words.name`; a canvas has no text for a test to find); the
flags on a device.


## Additions of 2026-12-01, night: enlarging the grid

| File | What it covers | GEN ids |
|---|---|---|
| `test/screens/zoom_test.dart` | Widget tests of pinch to zoom and pan on the case screen (`lib/widgets/zoom_view.dart`; docs/features/Screens.md, last section). At the normal size a tap places on exactly that square after one frame with no time gone by (nothing waits for a second tap). Enlarged 2.5 and 4 times and moved to a different place for every person, a tap where a square is seen (worked out from the view's matrix, not asked of the render tree) places on that square; the solved case glides back to the whole grid. Two fingers moving apart enlarge, never past four times, and place nobody; moving together never goes below the normal size. A drag moves the enlarged grid, places nobody, and a fling stops at the edges; at the normal size a drag does nothing. The button `zoom-reset` is there only while enlarged, has the tooltip from the wording, lies inside the grids' room, glides back, also right after a flick, and a tap after it still lands right. A new case opens at the normal size; turning the phone shows the whole grid. In a lesson with its walkthrough on screen a pinch does nothing, also when it starts inside a lit square; after Skip it enlarges. A case with two grids is enlarged as one and a tap on the second grid lands right. The cards scroll, in portrait and landscape, at the normal size and enlarged, and a drag that starts on the grid does not scroll them. Cases are found by property. With `RUBY_SHOTS` set it also writes `zoom_1x.png`, `zoom_2x.png` and `zoom_corner.png`: a 12 by 12 case on a phone of 320 by 568. | - |

Not tested by a machine: how a pinch feels under real fingers, and whether the button is
found; both are in MT-21.

Added in the third round of 2026-12-01 (the owner's rulings of the evening):

| File | What it holds | GEN |
|---|---|---|
| `test/screens/menu_test.dart` | Rewritten on the night of 2026-12-01 (APP-UX-009): the four faces are declared with their files and licence files; `fontLicences` yields the four OFL texts; the theme sets body text in VT323 and every title, headline and label in Jersey 15, none with a weight; a font saved by the older build is not read; the menu has no "Font" and has "Grid numbers"; "Licences" opens Flutter's `LicensePage` from the list, and the entry is in a case's menu too. (Until that night it tested the font choice.) | - |
| `test/widgets/art_test.dart` | Rewritten for the art of that evening; this is its current row. Every object has a drawing but those in `awaited`, and one that arrives must leave the list (`awaited`, `awaitedCorners`, `awaitedLost` and `awaitedHeads` are all empty since the night of 2026-12-01; that evening `awaited` held 27 objects and `awaitedHeads` eight victims, eight mice and four reindeer); a drawn long object has `_h1` or `_ne1`; `pubspec.yaml` lists every folder of `assets/art/`; every head a case can ask for exists; a head of one's own is used whole with a dark ring; a victim's head is found by name and falls back to the folder's one; without a head file the cut-out of the figure (scarf laid on), and at Christmas the letter; twelve cats of each sex by letter; the looks in every mode, what is drawn into a Christmas head not laid on again, `wears` exactly as the heads show; the piece of a series by letter; the silent piece marked as a head, a thing and a letter; `lieOf`, `Art.long` and `variantsOf` (until late on 2026-12-01 `variantPick`). | GEN-042 |
| `test/data/christmas_test.dart` | Rewritten for GEN-042 as it now reads: twelve in the cast, the reindeer with their "he" and "she"; 600 cases and titles, sixty adjectives, no reindeer lost; all twelve are seen; the three looks worn and counted, men and women counted, both only from Hard on, in each of Hard, Expert and Very hard; what is lost is a thing no selector but "anyone" counts; the parser refuses a misplaced `?`; six levels with the everyday shapes, eleven of the twelve on a 12 by 12; a look that is none is refused in both kinds of case; sentences with a hat, "Every woman", "other women". | GEN-042 |
| `test/gen/gen_test.dart` | New: every area of the sixteen places of the packs lists three long or cornered kinds, every kind has a code of its own (a digit only where a place has more than 26), one name is to be on or blocks everywhere, the eleven new landmarks are landmarks; an area is furnished with few kinds, no long object takes over a small area, and four scenes in five have a long object. | GEN-045, GEN-046 |
| `test/engine/case_text_test.dart` | New: a digit as a kind code is read and written back. | GEN-009 |
| `test/explore/words_test.dart` | The second witness of the wording says "some reeds" and "any reeds" for the object whose name is a plural. | GEN-041 |
| `test/support/oracle.dart` | The second witness of the rules lets no statement about men, women or a look count the piece `?`. | GEN-042 |
| `test/support/walk.dart`, `test/lang/walk_test.dart` | Since the night of 2026-12-01 the walk has no list of fonts; it steps through a hint on the grid from its first step to its last, on a right board and for a wrong placement, and fails when the lamp opened no hint. | - |
| `test/support/explore.dart` | `quickHugeSeeds` measured again: three of the five had turned slow and the suite ran for many minutes. | GEN-037 |
| `test/screens/look_shots_test.dart` | Not a check. More pictures: the looks in each story as heads and letters; a sheet of every piece at three sizes; a kitchen with the tile floor, a room with the festive carpet, a standing bed, bookcase and fence, a corner sofa, objects without a drawing, and a board made by hand with every way an object can lie (`objects_every_way`). | - |

Not tested on the late evening of 2026-12-01:

- **How it looks.** Which drawing is chosen is tested; whether a hat sits well on every
  head, whether the gold ring reads on every floor, and whether a turned bookcase or
  fence is acceptable until its own drawing arrives was looked at by the agent in
  `output/shots_r2/` and is the owner's to judge (TODO 122, 124; MT-22).
- **The licence page's content** on a device: the test opens the page and reads the
  four font licences from the registry function, not from the page.
- **The fonts on a phone**: sizes, the bold face beside the text face, long statements in VT323 (MT-23).
- **A random Christmas Very hard case** is not made by any test (minutes); its
  configuration is checked.
- **The six languages to come** have no entry for the 27 new objects, the toy drum, the
  ten new adjectives: `test/lang` will say so to each translator. (Overtaken the same
  night: the six were written and are offered, so `test/lang` checks their entries; the
  toy drum is cut.)

## Added and changed on the night of 2026-12-01 (fonts, numbers, right and wrong, hints on the grid)

`hint_story_test.dart` and `test/screens/hint_shots_test.dart` are deleted with the hint
page; their rows are gone from the tables above.

| File | Covers | Cites |
|---|---|---|
| `test/engine/hint_walk_test.dart` | New. The hint as a walk (`hintWalk`), over **every** shipped case and lesson from the empty board to the solved one: each step starts from what the one before left and only removes; the true square is never removed; a step that cites a statement is set against that statement's own truth test on every square it removes; "taken" removes only squares in a row or column of somebody placed; own statements come first, in card order, and each that rules a free square out is told; the walk ends on the square. It prints the number of walks, of fallback last steps (none but for a hint that came without steps of the solver, at most one walk in a thousand; one today, TODO 133) and the average and longest walk. The owner's example (beside an object, then a column) found by property. Wrong placements, three random ones per case: the kind of reason is worked out apart from the walk, each of the three kinds occurs, the last step is always the take-off line. The three reasons word for word on a small board. | APP-GAM-006, GEN-026 |
| `test/engine/session_test.dart` | Added: a wrong piece crosses nothing out and a right one does; after a wrong placement the selection stays and after a right one it moves on; `CaseDef.clashOf` names row, column and touch. | APP-GAM-015 |
| `test/screens/hint_bar_test.dart` | New. On the case screen: the lamp puts marks on the grid and the bar above the cards; for every step the marks, lit lines and ringed objects are the step's, the sentence and "Step n of m" are shown, Next and the lamp both step on, the last step has no Next and says one square is left, nobody is placed. Close, a placement, lifting and Start again end the hint and a new one starts from the new board. A wrong placement: the card's piece is `Standing.wrong` at once, the list does not scroll, the hint frames the square, says why and to take the piece off, and moves nobody. Two grids get the same marks. | APP-GAM-006, APP-GAM-015 |
| `test/screens/numbers_test.dart` | New. `Progress.gridNumbers` is on at first, saved and restored. `GridGeometry`: a margin of 0.22 of a square on four sides with numbers and none without, every point of a square is that square, the margins are no square, a geometry made from its own size is the same; a grid of twelve on a small phone keeps `minMargin`. The menu entry takes numbers and margin away at once, a tap in the very corner lands on the first square, a case is solved by taps with the numbers off, the glossary's pictures follow but for "Row and column". | APP-UX-010 |
| `test/screens/fonts_test.dart` | New. Walks the list, the menu, the languages, the glossary, a lesson, a case with a wrong placement, the hint's bar, a term's card and the solved card with the app's own theme: every run of text is in one of the four faces, none has a weight above normal or a slant (flags and icons exempt). Reads every file of `lib/`: no `FontWeight` but normal, no italic, no font family named as a string. | APP-UX-009 |
| `test/widgets/standing_test.dart` | New. `paintPiece` drawn and read back pixel by pixel, as a letter, a head, a silent head and a thing: the rim is green or red once placed and neither before, a white outline, a badge with a tick or a cross (told apart where the arm of a cross lies), no badge while waiting, the gold ring only while waiting. White on green and on red has a contrast above 4.5. The drawings of a look are the files that exist: a gap in the numbers does not end the series. | APP-GAM-015, APP-ACC-001 |
| `test/lessons/lesson_words_test.dart` | New. `{sq:D3}` is the name of that square in the language in use, on one grid and on two; no step of any lesson in any story shows a square or a column by a letter or keeps a placeholder; a step that names a square names one it lights or asks for; no English sentence of the catalogue, the glossary or the lessons (UK and US) says tile, cell or spot. | APP-GAM-014 |
| `test/support/taps.dart`, `lesson_play.dart`, `fonts.dart` | Helpers, not tests. Where a square is on the screen, asked of `GridGeometry` (no test computes it with a constant of its own any more); doing what a walkthrough step waits for, at the place the screen shows it; loading the four fonts for pictures. | - |
| `test/screens/look_shots_test.dart` | Not a check. A second test, "pictures of fonts, numbers, right and wrong, and the hint on the grid": with `RUBY_SHOTS=output/shots/app_round` it writes the list and the menu, a case on a 360 and a 320 wide phone with numbers on and off, a right and a wrong piece on grass, water, wood, carpet, sand and the festive carpet as heads and as letters, a twelve by twelve case, a hint frame by frame (the owner's example, a longer one, a wrong placement of each kind) and the glossary. Both tests draw in the game's own fonts now. | - |
| `test/screens/language_shots_test.dart` | Not a check. Draws in the game's own fonts (it used Arial for Roboto); the hint is shot step by step on the grid. | - |
| `test/engine/edges_test.dart`, `hardening_test.dart`, `finds_test.dart`, `wording_test.dart`, `test/explore/words_test.dart`, `play_test.dart`, `fuzz_test.dart`, `test/lang/layer_test.dart`, `languages_test.dart`, `test/data/christmas_test.dart` | Follow the new wording: "column 4", "column 2, row 3", the `hint...` members in place of `describeHint` and `describeWrong`; the random player's rule P3 crosses out from right pieces only; the fuzz steps through and closes the hint's bar; `languages_test` reads the walk of a hint and of a wrong placement in every language. | as before |

### Not tested (night of 2026-12-01)

- **How it looks on a phone**: sizes of text, numbers, badges and marks; green and red on
  every floor; the pulse of the green mark. The agent looked at the pictures of
  `output/shots/app_round/`; the owner judges (MT-23, TODO 127).
- **That a reason of the solver is the right reason in words.** The squares a solver
  step removes are sound (the true square is never removed, and the solver is checked
  elsewhere); whether its general sentence explains them well is read by a person.
- **The pulse**: that it runs is not asserted; a test only settles after it.
- **Zoom with marks**: the marks are painted by the grid, so they are enlarged with it;
  no test pinches while a hint is open.

### Added after the art and the packs came in, the same night

| File | What it checks | Requirement |
|---|---|---|
| `test/widgets/object_card_test.dart` | The card of an object of several squares: "It covers 2 squares.", "2 or 3 squares" for a name with two sizes (`objectSquareCounts`), and "Someone on one of them is on it, not beside it." only when somebody can be on it; every long object of every place gets the card its data asks for. | APP-UX-004 |
| `test/widgets/standing_test.dart` (third test) | The drawings of a look are the files that exist, whatever their numbers: a gap does not end the series. | - |
| `test/gen/gen_test.dart`, `test/data/packs_test.dart` (the generator agent's) | GEN-048: a room with a must set shows one of it, in a drawn scene and in every shipped case; GEN-046 as amended: a name with two shapes. | GEN-046, GEN-048 |

`test/engine/hint_walk_test.dart` no longer asks for no fallback at all: it allows a
walk whose hint came without steps of the solver (a liar case the solver cannot go on
from, TODO 133), at most one in a thousand, and prints the count.

### The fifth round, 2026-12-01: the magnifying glass, sound, the art of the screens

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/last_square_test.dart` | `CaseSession.lastPiece` and `lastSquare`: named with one piece waiting and the others right; not with a mistake, not with two waiting; for whoever is last. Over every shipped case and lesson, one step before the end: the square named is the one square the board leaves (1180 of 1213), and none is named where the board leaves several (33). | APP-GAM-016 |
| `test/screens/magnifier_test.dart` | The glass on the case screen, with the test's own clock: after five seconds without a touch and not after four; it pops past its size; scrolling the cards and the lamp take it away, and it is back five seconds later; not with a mistake; the last piece on the square under it: lingers, pops out, the piece pulses and comes to rest; solved without waiting; animations off; not in a lesson's walkthrough. Also the seam for the art of the screens: with substitute drawings under the names of `UiArt` the badge and the marks of a statement are those drawings, on the card and on the grid. | APP-GAM-016 |
| `test/services/sounds_test.dart` | The twenty-seven names; a file plays once; no file, sound off, or a failing player is silence; the effect of a tap follows from the session's outcome; on the case screen each thing done is heard once, with a player that writes down what it is asked; the switch is saved. | APP-UX-011 |
| `test/screens/zoom_test.dart` | Changed: the button that shows the whole grid is in the bar while enlarged and covers no square. New: a hint stays open through a pinch, its marks are enlarged with the grid, and a tap on the green mark where it is seen places the person. | APP-GAM-006 |
| `test/screens/look_shots_test.dart` | Also writes `glass_*.png`: the glass in the middle of a grid and in its corner, as heads and letters, and the three moments after the target is found. | - |

Not tested: that a sound is heard (no file exists and a test has no audio); the look of
the glass beyond the pictures; the pulse's size on the canvas (only that it runs and
stops).

### The shared wording layer after the translations (2026-12-01, night)

| File | What it checks | Requirement |
|---|---|---|
| `test/lang/story_words_test.dart` | For English (UK) and every offered language, with that language's own words for man, woman and person, and for cat, kept beside the test: no statement, rule, card, solved line or list line of any shipped case told with the cats or at Christmas, no lesson line of those tellings, no glossary text and no "How to play" of those stories says them; and with the cats and the mouse in the silent place, no statement that counts anyone calls them cats. | APP-L10N-001, the owner's ruling of 2026-12-01 |
| `test/screens/narrow_test.dart` | Per language, in the game's fonts: the walkthrough card keeps "Skip", the count and its button inside the card at 320 points; the bar of a long hint keeps its count, "Last step" and "Next" inside the card at 320; the three longest titles of the packs are read whole in the bar of their case at 360 (one or two lines, not shrunk), with the bar's buttons where they were. | APP-L10N-002 |
| `test/explore/words_test.dart` | W6: the witness reads every shipped sentence in three stories, the detective's, the cats' about the mouse and Christmas (the Christmas pack), with its own words for each (`Story`): people/men/women, no noun/males/females, characters/boys/girls with the lost thing named where anyone is counted; no story says another's words. The checker's own guard has cases for W6. | GEN-041 |
| `test/lang/languages_test.dart` | (by the first agent of the night) every area of every place has its name and forms as that place says it; a list is sorted by the language's alphabet (`sortKey`). | APP-L10N-003 |
| `test/lang/layer_test.dart` | A stub is known by being a `WordingTodo` (it answers nothing, whichever member is asked), not by one member that throws; a language being written that extends `WordingBase` with `ready` false is simply not offered. | APP-L10N-002 |
| `test/data/christmas_test.dart`, `test/data/lessons_test.dart`, `test/engine/finds_test.dart` | English expectations moved to the ruling: "Every girl was on the edge of the grid.", "had exactly 2 other girls in", "had no other boy in", "had exactly 1 other character with a scarf", "2 other characters with glasses/with a scarf", "Frosty was the only character with the present", "one character of the characters"; boys/girls (never men/women) in every Christmas statement that counts by he or she; with the cats, a statement that does not count the thing may differ from the classic telling only in its noun. | GEN-042, GEN-043 |
| `test/widgets/art_test.dart` | `awaited` is empty (every object drawn, checked on the files); the drawing of a case with the last object to be drawn (the big rock); `drawnLostThings` equals the drawn lost things (ten; the toy drum is cut); the test of `letterSpot` is gone, and `letterSpot` with it. | APP-AST |
| `test/screens/language_shots_test.dart` | One picture more per language: the case with the longest title as that language says it (`case_longest_title`). | - |


### The sixth round, 2026-12-01: the screens in pixel art (APP-UX-012)

| File | What it checks | Requirement |
|---|---|---|
| `test/widgets/ui_art_test.dart` (new) | Without its file (no art loaded, and art with no files of the screens) every UI widget draws its Material form: the icon with its semantic label, the fallback card, a `FilledButton`, the theme's plain background, the title in place of the stamp; a case plays to solved with no art of the screens. `readPanels` reads the insets and leaves out the paper and a malformed file; a panel pads its child by its insets at a third (substitute image and insets), and falls back without insets; every panel the game ships has insets. The solved flourish shows the four burst frames once and stops; with animations off no burst and the stamp at full opacity at once. With the real art, the bar's buttons, the close of the hint and the "+" are at least 48 by 48 and keep their tooltips. Contrast, from the average of each panel's middle third: ink and theme text on every pale panel and on paper, quiet text and the primary colour on paper, the stamp's ink and the primary colour on the solved card, cream on the bar at 4.5:1 or more; the button label (20 px, large bold) at 3:1 or more; text on a placed card at its opacity. | APP-UX-012 |
| `test/screens/ui_art_shots_test.dart` (new) | Pictures only, with RUBY_SHOTS: list, menu, languages, glossary, lesson steps, a case on 360 and 320 wide with a placed and a selected card, a hint, a misplaced card, the solved moment frame by frame, a notice; English and French. | - |
| `look_shots_test.dart`, `language_shots_test.dart`, `fonts_test.dart`, `lesson_test.dart`, `support/walk.dart`, `support/lesson_play.dart` (changed) | The lamp and "start again" are found by their tooltip (`words.hintButton`, `words.restartButton`), not by their Material icon, which is not there once the art is loaded; the list of languages is found by its key, as it is a `Dialog` on the art's card. | - |

## Files with no row elsewhere (found in the audit of 2026-12-01)

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/objects_test.dart` | The squares of one object are found together (`objectsOf`); someone on a tractor is not beside that tractor, does not see it or have it in their row, and looks over it; the second witness reads that rule the same way on every square. | GEN-046, GEN-047 |
| `test/book/book_plan_test.dart` | The plan of the printed books (`lib/gen/gen_book.dart`): three books, twelve chapters of five cases each, in page order; every case of a book can be made by today's generator, so a change that leaves a book without a case fails a gate and not a print run. | - |
| `test/support/coverage_floor.dart` | Not a test: reads `coverage/lcov.info` and fails below a floor of line coverage of `lib/engine` and `lib/gen` (docs/testing/Coverage.md, TODO 13). | - |
| `test/engine/engine_coverage_test.dart` | Coverage audit of 2026-12-01: the branches of the engine no other test reached, each with what it is for. | see the file |
| `test/gen/gen_coverage_test.dart` | Coverage audit: the slot look-ups `tool/try_slot.dart` uses and refusals of `checkShipped` no shipped case triggers; no pack is generated. | see the file |
| `test/lang/lang_coverage_test.dart` | Coverage audit: fallbacks and rare forms of the eight languages, pinned as they read today. | see the file |
| `test/assets_used_test.dart` (2026-12-13, stage 5) | Every drawing of a shipped folder of the pubspec can be named by a string written in `lib/` (generous: a part of its name); found the refused tram and the cat ornament `paw`, removed. | - |
| `test/services/robust_test.dart` (2026-12-13, stage 5) | What the game reads back may be missing, damaged or slow: a device key that holds no text, a store that never opens (5 s, then memory), every saved key damaged at once, a kept board that cannot be read, a bundle list that never comes (no splash), a drawing that cannot be decoded and a panel list that cannot be read (left out alone, the rest loads). The Recent page with a kept text that no longer reads is in `test/screens/filters_recent_test.dart`. | APP-GAM-012, APP-UX-012, APP-UX-021, APP-UX-042 |
| `test/services/services_coverage_test.dart` | Coverage audit: the translator's review files (`lib/services/translation.dart`), the sound list from the real asset bundle, a case made in a second isolate. | see the file |
| `test/engine/core_robust_test.dart` | Robustness audit of 2026-12-01: the engine handed nonsense, boundary values and odd but legal cases; a caller's nonsense is an `ArgumentError` or `RangeError` that says what was wrong. | see the file |
| `test/gen/gen_robust_test.dart` | Robustness audit: the generator at its edges. | see the file |

The last six files were added by the coverage and robustness audits of 2026-12-01; their
details are in the files themselves and in docs/testing/Coverage.md.

### Late on 2026-12-01: the owner's rulings by multiple choice

| File | What it checks | Requirement |
|---|---|---|
| `test/screens/restart_test.dart` (new) | Start again on a board with someone on it shows "Clear the board?" with "Clear" and "Cancel"; Cancel, and a tap beside the card, keep the board; Clear empties it; an empty board is cleared without a question; with the art the card is the drawn `panel_card` with a `PixelButton`; lesson 2's "Start again" step clears at once without a question, in all three stories, and the lesson plays on. "Generate another": not on a shipped case (which has "Next case"); on a case made on request it asks for the same level, and the new case replaces the solved one, empty; at Christmas it makes a Christmas case; while it waits Cancel replaces "Back to the list" and gives up without a notice; a case that cannot be made shows the home screen's notice. | APP-GAM-005, GEN-037 |
| `test/screens/unlock_test.dart` (new; proposed by an auditor of 2026-12-01) | Every row of every pack, and of the Christmas pack, built as the list builds it, answers a tap with nothing solved; the last case of each pack opens from the list. | APP-GAM-009 |
| `test/support/walk.dart`, `test/lang/walk_test.dart` (changed) | The walk places someone before Start again, looks at the question in every language (so its three strings are read in the marked language and checked in each real one) and answers "Clear". It places a piece by tapping the top corner of the card, not its middle, where a linked word of a long language may lie, and does not tap the card of the one already selected. | APP-L10N-002 |
| `test/screens/play_test.dart` (changed) | Start again in the played case answers the question with "Clear". | - |

### Late on 2026-12-01: ticks among the placed, two drawings of a kind

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/session_test.dart` (added to) | A group of five: the owner's case (input/problem22.jpeg) on a hand-made board: the only one beside a chair is open while she is not placed, ticked with nobody else beside a chair, crossed when another is placed beside one, ticked again when that one is lifted; a relation stays open until the person it names is placed; "alone", "alone with", "others" ticked among the placed and crossed when passed or out of reach; general statements (a count, "every woman", "more in K than in G") open on an empty board and until someone they speak of is placed; the victim with one companion ticked, with two crossed. | GEN-036 |
| `test/explore/play_test.dart` (changed) | P6 is now: a cross on a part-filled board is final, and a tick is final for a statement about the speaker and the people it names (`Is`, `Rel`); ticks of the other forms may turn into crosses by the owner's choice and are covered by `session_test`. | GEN-036 |
| `test/data/round3_test.dart` (changed) | "Correct placements never show a cross" (renamed: no claim any more that a mark never changes); the victim with one companion is ticked, with two crossed. | GEN-036 |
| `test/widgets/art_test.dart` (changed) | The test of `variantPick` is gone with it. New: `variantsOf` on a hand-made farm: beds across alternate in the House, a third that touches the first takes the other drawing, a bed lying down starts its own count, a Yard hay bale touching the House's across the wall flips, the next alternates; the same on every call; no two touching objects drawn alike share a variant. `Art.object` with substitute images: variant 1 is `<name>_2` when it exists, the one drawing otherwise, null without any. | APP-UX-013 |
| `tool/plant_bugs.py` (changed) | The two planted tick bugs ("a tick before everyone it depends on is placed", "counting statements ticked early") described the old rule; replaced by "a relation ticked before the person it names is placed" and "a count crossed before it is reached". | - |

### Evening of 2026-12-01: the view round (problems 24 to 31)

| File | What it checks | Requirement |
|---|---|---|
| `test/widgets/standing_test.dart` (rewritten) | `paintPiece` drawn and read back: a letter's disc is green or red inside a white outline once placed, of its colour before; a head and a thing (a round drawing on a clear ground) are drawn whole, nothing round them while they wait, a green or red edge just outside their shape once placed with white outside that, clear further out and where a disc would have been; no badge on a right piece, a white cross on a wrong one; the silent piece's gold edge waiting and inside the green placed; a shared head's edge of its colour. | APP-GAM-015, APP-UX-014, APP-ACC-001 |
| `test/widgets/ink_test.dart` (new) | With the real fonts: the table of glyph ink (`faceInk`) agrees with what Flutter draws, within 1.5 px at 100 px; a letter's ink is in the middle of its disc within 1 px, seven letters at five sizes; on a drawn grid (4 pixels to one) a placed disc's middle is its square's within 0.5 px; the ink of the first and last numbers is the same distance from the border on all four sides within 1 px, at two sizes; the game's crosses are dark, in `boardInk`; a glyph the table does not know is centred by its box. | APP-GAM-015, APP-UX-010 |
| `test/screens/notes_test.dart` (new) | On the case screen: a long press crosses an empty square and the grid draws it thin in `boardInk`; a second uncrosses; a tap places at once on a crossed square and the cross goes; a square with a piece takes none; Start again (Clear) empties both. | APP-GAM-017 |
| `test/engine/session_test.dart` (added to) | `toggleNote`: crosses and uncrosses; not on a table, outside the case or under a piece; the game's crosses do not read it; a placement (by `place` and by `tap`) takes the square and drops the cross; the set handed out cannot be changed; `clear` empties it; a solved board takes none. | APP-GAM-017 |
| `test/services/sounds_test.dart` (added to) | The audio context: Android usage "game" (not the ringtone stream), content "sonification", no focus taken; iOS "ambient"; the effects got ready at start include place, right, wrong; getting ready where there is no audio plugin is silence. | APP-UX-011 |
| `test/screens/magnifier_test.dart` (changed) | The only badge given to a card is the cross; the grid draws no badge for a right piece and draws the art's cross for a wrong one. | APP-GAM-015 |
| `test/screens/edges_test.dart`, `restart_test.dart` (changed) | "Next case" and "Generate another" are one button the width of the solved card; no "Back to the list"; the back arrow leaves. | APP-UX-012, GEN-037 |
| `test/screens/view_round_shots_test.dart` (new) | Pictures only, with `RUBY_SHOTS`: each story in faces and letters with two right pieces, one wrong and a player's cross, the grid and the cards of those not placed; the solved card in the cat story. | - |

Not tested by machine: whether the edges read on every floor on a phone, the sound on a
real phone (MT-30), the feel of the long press (MT-32).

### Evening of 2026-12-01: the hint round (the hint agent)

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/hint_reach_test.dart` (new) | Every shipped case solved by logic with one solution; hint walks from 12065 partial boards reach one square with no repeated sentence; crossing and group-fills-lines sentences checked against the solver; the owner's Parasol and Birdsong walks. | GEN-014, GEN-010, GEN-026, APP-GAM-006 |
| `test/gen/mount_test.dart` (new) | The diving board's fixed end: `mountEnd`, the owner's case, a board across the pool refused, 300 drawn Hotel scenes. | GEN-050 |
| `test/widgets/anchors_test.dart` (new) | A board fixed at the bottom or right is drawn mirrored (the owner's problem 33 case); top, left, right, both ends. | GEN-050 |
| `test/screens/hint_bar_test.dart` (added to) | Previous restores the marks; the bar's layout. | APP-GAM-006 |

### Evening of 2026-12-01: the view round, later items

| File | What it checks | Requirement |
|---|---|---|
| `test/widgets/art_test.dart` (changed) | A thing to find is its drawing with heads, a silent letter disc without, and its drawing again on a printed map (`drawnThing`); its letter is its id, `V`. | APP-UX-008, GEN-043 |
| `test/widgets/object_card_test.dart` (changed) | The card's sentence is the owner's wording with the object's name ("the sofa", "the adjacent sofa square"), and only for objects one can be on. | APP-UX-004 |

### 2026-12-02: the lessons round

| File | What it checks | Requirement |
|---|---|---|
| `test/lessons/lesson_screen_test.dart` (new) | At 360 x 780 and 411 x 914, every step of every lesson in every story: the card lies on the screen and overlaps no lit place, and every lit place is on the screen (it prints the steps whose card text scrolls: lesson 2's "The marks" and "Place {C}" at 360 x 780, none at 411 x 914). A solved lesson shows no lesson card, its tips are in the solved card under the sentence and above "Next lesson", whose top and bottom edges take a tap without scrolling. Back: leaves at once on the first step and when solved; otherwise asks, Stay keeps the step, the bar's arrow asks too after Skip, Leave leaves and the lesson starts again at 1. A tap on another square in a waiting step: the overlay counts a miss, the card moves and the outline glows, no text is added, all at rest after 0.6 s, the step still waits; with reduced motion the card does not move and the outline glows; a read step takes no nudge. Lesson 9's two lines word for word (with the cats too) and lesson 11's one lit square. With `RUBY_SHOTS`, pictures of the changed steps, the ends, the question and a nudge. | APP-GAM-008 |
| `test/data/lessons_test.dart` (added to) | A lesson's walk and tips add up to its steps; no walk step is titled "Solved"; `lessonProblems` takes tips after the solving move and refuses a tip before it, a step after a tip and a step after the solving move. | APP-GAM-008 |
| `test/data/lessons_test.dart` (added to, 2026-12-02) | 15 lessons; lesson 14 is not solved at max pair and is solved at subset (Ada and Hugo, columns 1-2), then Ada is last in row 4; lesson 15 is not solved at max lastInLine and is solved at intersection, all of the crossing kind. Lesson screen pictures of lessons 14 and 15 under RUBY_SHOTS. | APP-GAM-008 |
| `test/screens/lesson_test.dart` (changed) | Counts the steps of the walkthrough (`Lesson.walk`), not the tips. | - |

### 2026-12-02: the generator's misfits round

| File | What it checks | Requirement |
|---|---|---|
| `test/gen/pier_test.dart` (new) | The name sets, `dryPier` and `checkShipped`, drawn scenes on one and two grids: a pier touches water. | GEN-051 |
| `test/data/packs_test.dart` (added to) | The GEN-051 sweep over the shipped packs. | GEN-051 |
| `test/data/mapping_test.dart` (added to) | Counter rooms, ladder rooms, no park bench or street bin indoors, no banquet in workrooms; the second ruling (every borderline object gone, in the waiting places too); the three new kinds (shape, blocks, English names); three long and two one-square kinds per room but the fourteen rooms that wait for a drawing (named). | GEN-029, GEN-046 |
| `test/gen/gen_test.dart` (changed) | The Pool's kinds without the ladder; the rooms that wait for a drawing keep one long kind at least; default attempts 1000. | GEN-046, GEN-048 |

### 2026-12-02: the play round

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/wrong_square_test.dart` (new) | The "Wrong square:" line and its reason. | APP-GAM-015 |
| `test/engine/pack_line_test.dart` (new) | The list's line counts those who make a statement, in every mode. | - |
| `test/services/ready_cases_test.dart` (new) | Random cases made ahead. | APP-GAM-018 |
| `test/screens/ready_case_test.dart` (new) | "Generate" opens a case made ahead. | APP-GAM-018 |
| `test/screens/two_grids_test.dart` (new) | Row numbers drawn once between two grids. | APP-UX-010 |
| `test/widgets/tabs_test.dart` (new) | Area tabs under people, doors and windows, see-through over objects, minimum size, ellipsis. | APP-UX-008 |
| `test/screens/play_round_shots_test.dart` (new) | Pictures only, with `RUBY_SHOTS`. | - |


## Additions of 2026-12-02: the look of each mode (APP-UX-015)

| File | What it checks |
|---|---|
| `test/widgets/mode_look_test.dart` | The app's theme follows the mode; each mode has its look and Detective's theme is the one of before; no ornament is named after a find, the rejected paw trail nowhere; `ornaments.json` is read and a broken one gives none; a missing or unlisted ornament leaves its place empty and adds no room; a peeking cat takes its place by itself; the bar's band lies above the title and takes no touch; a mode's own paper, panel or icon (`<name>_<mode>`) is taken before the kit's; ink and text keep 4.5:1 on the paper, a card, the accent and the ground of every mode (the real art). |
| `test/screens/mode_look_screens_test.dart` | In every mode at 360x780 and 411x914: the case list, a case, the hint note and the solved card; no ornament covers the grid, text or a button (the parts on show, inside their scrolling lists), leaves the screen or takes a touch; Detective shows none. With RUBY_SHOTS it writes the pictures of `output/shots/themes/`. |

### 2026-12-02: the hint order round (GEN-052)

| File | What it checks | Requirement |
|---|---|---|
| `test/support/walk_honesty.dart` (new) | Re-derives every step of a walk from the board and what the walk showed before it, apart from the walk's code: statements, pairs, crossings, "must hold someone", placements, groups, counts (a full placement found or not), dead ends (the solver asked again on what was shown); the marks shown for others leave nothing out. From the campaign sweep's leap check, strict. | GEN-052 |
| `test/engine/hint_honest_test.dart` (new) | A sample in the normal suite (about 25 s): every case and lesson from one board along its solver's order, a wrong placement in one case of three; the sweep's three kinds of leap (a statement about company resting on another person, a line only one person can still be in, a count), each found by what the walk does, not by case id, so a remade pack keeps them. `RUBY_HONEST_ALL=1`: every board along the solver's order (about 2 min). Fails on any leap. | GEN-052 |
| `test/engine/hint_support_test.dart` (new) | The edges of `Supports` and `deadEnd`: a square nobody can be on, a pair never ruled out, the board's own squares, a step whose reason cannot be told apart resting on everything before it. | GEN-052 |
| `test/lang/hint_order_words_test.dart` (new) | Every language, every story: a dead end of each kind, a group with rows, columns or both, the victim's rule, a broken statement about others on the card; whole sentences with the people named. | GEN-052, APP-GAM-015 |
| `test/engine/hint_reach_test.dart` (changed) | The Parasol's victim marks as shown; the Birdsong's walk is now two steps with no leap. | APP-GAM-006, GEN-052 |
| `test/engine/hint_walk_test.dart` (changed) | A solver step may be told for the struck marks of others alone. | APP-GAM-006 |
| `test/engine/wrong_square_test.dart` (changed) | "Wrong square: that breaks her statement (about Anna)." | APP-GAM-015 |
| `test/lessons/lesson_screen_test.dart` (changed) | No card of lesson 2 scrolls at 360 x 780. | APP-GAM-008 |
| `test/screens/hint_order_shots_test.dart` (new) | Pictures only, with `RUBY_SHOTS`: three walks step by step. | - |
| `test/explore/campaign/sweep.dart` (changed) | The group check counts somebody not placed with one square left (a victim waiting); a group step or dead end is flagged only with the old general sentence. | - |

### 2026-12-02 evening: the map viewers' round (GEN-053 to GEN-058)

| File | What it checks | Requirement |
|---|---|---|
| `test/gen/mapsense_test.dart` (new) | A footbridge crosses water from land to land (refused at the outline, into water, against a wall, on dry ground); an outdoor room shut in is refused, one reaching the outline through another is not; a room of water has four squares (the floor of the place decides: the Camp's Field is grass); a third of a kind in a room and two long ones of a kind touching are refused; the grids' rooms; scenes drawn in every place on one grid and two keep all of it. | GEN-053, GEN-054, GEN-055, GEN-056, GEN-057 |
| `test/widgets/variants_test.dart` (new) | Indoors a long bench is always its first drawing, outdoors the two alternate; a row of three chairs alternates; in every shipped case no two touching one-square objects of a kind share a drawing. | APP-UX-013 |
| `test/data/mapping_test.dart` (changed) | Only what belongs on ice stands on an ice floor; the new kinds of input/new14, their shapes and rooms; the kinds shown in their first drawing only; the rooms below the minimums; the hotel's desk, the benches on the ice and the Paths' footbridges gone. | GEN-058, GEN-029, GEN-046, APP-UX-013 |
| `test/gen/pier_test.dart` (changed) | A Pier beside water at one square only is refused; at two it is taken. | GEN-051 |
| `test/gen/gen_test.dart` (changed) | 66 rooms ask for something (the Bank its service desk); the thin rooms; the Pool's lane rope. | GEN-048, GEN-046 |
| `test/data/packs_test.dart` (changed) | The honest check of every case cites GEN-053 to GEN-057. | GEN-053 to GEN-057 |

### 2026-12-02: the play screen round (B1)

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/session_test.dart` (changed) | A stroke of crosses paints every square passed and erases when begun on a cross, passing over squares that take none; undo takes back every action one at a time to the empty board (a cross, a placement with the cross it took, a stroke as one, a lift, Start again), restores the selection, ends a stroke under way; a solved board cannot be undone, Start again on it can. | APP-GAM-017, APP-GAM-005 |
| `test/screens/undo_test.dart` (new) | On the screen: a press held and dragged crosses a row, begun on a cross erases, passes a piece by; the undo arrow off with nothing to undo, a stroke undone at once, Start again undone; the bar reads back, start again, title, undo, hint, menu, each at least 40 wide. | APP-GAM-017, APP-GAM-005, APP-UX-012 |
| `test/widgets/tabs_test.dart` (changed) | Every tab 35 % opaque in the ink of the walls; the name's edge goes eight ways under a pixel in the walls' ink (more than 7:1 against white), and white stays apart from every placeholder floor seen through a tab. | APP-UX-008 |
| `test/widgets/standing_test.dart` (changed) | A placed thing has no white outside its green or red; a waiting thing to find has nothing round it, a placed one only green, no gold. | APP-UX-014 |
| `test/screens/play_screen_shots_test.dart` (new) | Pictures only, with `RUBY_SHOTS`: the bar with undo off and on, a farm case's tabs, strokes of crosses and an undo, a necklace waiting, right and wrong, a solved case in cat mode. | - |

### 2026-12-02: objects with a back (B2)

| File | What it checks | Requirement |
|---|---|---|
| `test/widgets/facing_test.dart` (new) | The owner's book page rebuilt by hand; the wall rules (middle, corner, front views); the drawing table against the assets; a sweep over every pack case; grid pictures under `RUBY_SHOTS` (`facing_<name>.png`). | APP-UX-016 |

### 2026-12-02: the glossary's area and grid (B4)

| File | What it checks | Requirement |
|---|---|---|
| `test/engine/partial_solve_test.dart` (new) | The solver finishes from partial boards. | GEN-026 |
| `test/widgets/area_grid_cards_test.dart` (new) | The "Area" and "Grid" cards. | APP-UX-004 |
| `test/data/glossary_test.dart` (changed) | Two new tests. | APP-UX-004 |
| `test/widgets/object_card_test.dart` (changed) | One new test. | APP-UX-004 |

### 2026-12-02: Start again without a question (B1)

| File | What it checks | Requirement |
|---|---|---|
| `test/screens/restart_test.dart` (changed) | Start again clears at once, no card, and one Undo brings the board back; an empty board; lesson 2 in every story. The tests of the card (Cancel, Clear, the drawn card) are gone with it. | APP-GAM-005 |
| `test/services/sounds_test.dart` (changed) | Start again plays one `button`, no `menu_open`. | APP-UX-011 |
| `test/screens/undo_test.dart`, `notes_test.dart`, `magnifier_test.dart`, `play_test.dart`, `test/support/walk.dart` (changed) | Start again without tapping "Clear". | APP-GAM-005 |
| `test/widgets/tabs_test.dart` (changed) | `solidTabs` makes the tabs solid; `onPaper` alone does not. | APP-UX-008 |

### 2026-12-02: the three doors (C3)

| File | What it checks | Requirement |
|---|---|---|
| `test/screens/doors_test.dart` (new) | Three doors in their looks, in order; each opens its own list in its look with the Tutorial tab and its levels, back to the main page; the packs per door; no mode in the menu on the main page, a list or a case; ticks per door, lessons shared; at 360x780 and 411x914 the doors fit with their heads, pictures with RUBY_SHOTS (`output/shots/doors/`). | APP-UX-017 |
| `test/services/progress_test.dart` (new) | Ticks per mode and shared lessons, saved and read back; extras per mode; old ticks shared out once and not again. | APP-UX-017 |
| `test/services/ready_cases_test.dart` (changed) | Cases made ahead keyed by level and mode; the levels wanted are the door's. | APP-UX-017, APP-GAM-018 |
| `test/support/doors.dart` (new) | `openDoor`: a test that starts the app goes through a door. Used by play, edges, menu, fonts, lesson, unlock, huge, screens coverage, ready case and the language walk. | APP-UX-017 |
| `test/screens/play_test.dart`, `edges_test.dart`, `test/data/round3_test.dart` (changed) | The Cats door instead of the menu's cat mode; the mode not saved; ticks separate; the old saved tick behind both everyday doors. | APP-UX-017 |
| `test/widgets/art_test.dart`, `test/screens/look_shots_test.dart` (changed) | The silent piece is a thing in Detective mode (no head, a lettered disc until drawn); the mouse keeps its head; `thingFile`. | GEN-059 |

### 2026-12-03: the drawn kinds, the book finds (DATA)

| File | What it checks | Requirement |
|---|---|---|
| `test/book/book_plan_test.dart` (changed) | A book case's id ends in its number in the whole book; the detective and cat books have all ten finds of their mode six times each, the Christmas book each drawn lost thing equally often. | GEN-059 |
| `test/data/modes_test.dart` (changed) | The seven kinds still awaited; the nine drawn since are kinds; the rooms that wait are the Play Room and the Roofs; a place without its Nap Room cannot hold two grids of four, and today every place of every mode can. | GEN-061, GEN-064 |
| `test/data/mapping_test.dart` (changed) | The tool bench and drying rack, their shapes and rooms; the rooms below the minimums now six (the rinks have the snow bank as their one long kind). | GEN-029, GEN-046 |
| `test/gen/gen_test.dart` (changed) | 200 rooms in the packs, 126 asking for their thing; the rooms with fewer than three long kinds. | GEN-046, GEN-048 |
| `test/engine/hardening_test.dart` (changed) | The "could be left out" check takes the first Very easy case that has an extra (tutorial-001 has none since the packs of 2026-12-03). | GEN-019 |
| `test/gen/gen_test.dart`, `test/data/round3_test.dart`, `test/data/modes_test.dart`, `test/data/christmas_test.dart` (changed) | Titles: every noun's fitting adjectives (ten at least, known to every language, no "Broken", no animal word for a thing); the title turn; no title twice in a level of each mode; `titleFault` refuses "The Broken Pillow" and "The Sleepy" + a thing. | GEN-033 |
| `test/lang/languages_test.dart` (changed) | No two titles of a level read the same in a language (a level of each mode, not a whole mode's pack). | APP-L10N-003 |

### 2026-12-03: the tutorial's strip and the placement pulse (tutorial UI)

| File | What it checks | Requirements |
|---|---|---|
| `test/lessons/lesson_screen_test.dart` (changed) | At 360 x 780 and 411 x 914, every step of every lesson in every story: the strip is under the top bar the width of the screen, the map keeps its size, every lit place is on the screen and none is under the strip, a lit square is seen whole, and a lit card or line is cut neither by the strip nor by the bottom (the list of all the cards shows its top). Previous (off on step 1), Next, the X; "Your move" on a Next that is off while a step waits; Previous takes the move back and the lesson still plays through. The X, then "Start tutorial" (on step 1) and "Resume tutorial" at the step reached with that step's board; none once solved. | APP-GAM-008 |
| `test/screens/placement_pulse_test.dart` (new) | A right piece pulses twice, then the list scrolls; a wrong one once, nothing scrolls; reduced motion: no pulse, the list jumps; in a lesson the list is left to the step. | APP-GAM-015 |
| `test/engine/session_test.dart` (changed) | `snapshot` / `restore`: board, crosses, selection and undo history; a stroke under way ends. | APP-GAM-008 |
| `test/screens/play_test.dart`, `ready_case_test.dart`, `screens_coverage_test.dart` (changed) | No random-case bar under the Tutorial tab; it is under every level's tab, and stays with its Cancel on the Tutorial tab while a case is made. | APP-GAM-008 |
| `test/screens/narrow_test.dart` (changed) | The strip keeps Previous, the count and Next / Done / "Your move" inside it on a phone 320 wide, in every language. | APP-L10N-001 |
| `test/screens/lesson_test.dart`, `zoom_test.dart`, `test/support/lesson_play.dart`, `walk.dart` (changed) | The X instead of Skip; `walkthroughOf` reads the strip and the overlay together. | APP-GAM-008 |
| `test/data/fence_test.dart` (new) | No case of any pack has a fence standing up or round a corner; `uprightFence` refuses one. | GEN-046 |
| `test/gen/gen_test.dart`, `test/data/round3_test.dart`, `test/data/modes_test.dart`, `test/data/christmas_test.dart`, `test/lang/languages_test.dart` (changed again) | Titles end "in the" an area of the map, never the find's; no title twice in a mode (Detective's six levels together); `distinctTitles` moves a taken title to another area; the fence is straight only; no room waits; the rooms below the minimums are three. | GEN-033, GEN-046, GEN-064 |

### 2026-12-03: files that had no row (docs audit)

The docs audit of 2026-12-03 found these files on disk with no row above; each row says
what the file's own header and test names say.

| File | Checks | Requirement |
|---|---|---|
| `test/data/shown_only_test.dart` | Every case of the 1800 is one puzzle with only the statements on its cards; the honest check refuses one whose answer needs an extra; no hint step cites an extra. | GEN-065 |
| `test/engine/fuzz_robust_test.dart` | Fuzzing the core where `test/explore/` does not reach: damaged Christmas and lesson cases, random play on every kind of case with taps off the board. | - |
| `test/engine/one_free_square_test.dart` | The technique "one free square" in a row and in a column, on the fixture board. | GEN-013 |
| `test/engine/silent_piece_test.dart` | The finds: ten lost things and ten cat finds, no victim and no gun; the turn goes by the case's number with no fallback. | GEN-059 |
| `test/gen/extras_test.dart` | An extra narrows its speaker's squares and never to one (`squaresAllowed`); the same statement by two people is found; an extra a later one makes useless, or the case's rule settles, is let go (2026-12-09). | GEN-062, GEN-063 |
| `test/gen/liar_fair_test.dart` | A liar case does not give its lie away by its rules or a statement about everyone (`lieGivenAway`; cat-expert-078 of 2026-12-08 kept as the example), over every pack (2026-12-09). | GEN-084 |
| `test/lang/no_crime_words_test.dart` | No English the game or a book shows speaks of a crime of violence: the scan, the catalogue of every sentence shape and the screens, every shipped case and lesson in every story. | GEN-060 |
| `test/lang/no_theft_words_test.dart` (new 2026-12-07) | No language speaks of a theft (owner, problems 109 and 110): a word list per language; the catalogue, How to play, the rules sheet, the glossary, the finds and title words; every shipped case's card, solved line, name, title, rules and silent-rule hint; every lesson line, in all eight languages. | GEN-060 |
| `test/lang/wording_rulings_test.dart` | The owner's wording rulings of 2026-12-03: "Wrong square: this square is not ...", the solved line names the area then the find, a cat statement that counts anyone names the mouse. | GEN-041 |
| `test/services/haptics_test.dart` | The buzz: a tick on a tap, light on a right placement, strong on a wrong one; with the sound off too, never with the switch off; two buzzes of one touch are one. | APP-UX-018 |
| `test/services/ai_review_test.dart` | The review file for an AI reviewer (2026-12-01): a terminology keeps its layout; Portugal shown only where it differs from Brazil. | - |
| `test/widgets/board_order_test.dart` | The order the board is drawn in: floor tiles, grid lines, walls, objects, crosses, people, tabs, doors and windows; a cross of the player drawn as the game's; every head 90% of its square. | APP-UX-008, APP-GAM-017, APP-GAM-015, APP-UX-014 |
| `test/widgets/glass_test.dart` | The magnifying glass: its handle points away from the nearest edge or corner, the whole glass stays inside the board, a solved board draws it over the find. | APP-GAM-016, APP-GAM-015 |
| `test/widgets/widgets_coverage_test.dart` | Added by the coverage audit of 2026-12-01 (Coverage.md): a zoom view's own button while enlarged, and going back at once with no animations. | - |
| `test/screens/evening_shots_test.dart`, `test/widgets/grid_shots_test.dart` | Pictures of the evening list and of the board of 2026-12-03 at phone size, written only when `RUBY_SHOTS` is set. | - |
| `test/explore/campaign/sweep_shard_0_test.dart` to `sweep_shard_5_test.dart`, `maps_render.dart`, `maps_shard_0_test.dart` to `maps_shard_5_test.dart`, `debug_walk_test.dart` | The campaign of 2026-12-02 (TODO 172): the machine sweep (`sweep.dart`) and every case's map, in six shares each, and one hint walk printed in full; skipped unless their `RUBY_CAMPAIGN` variables are set. | - |
| `test/explore/tutorial_render/render.dart` and one file per language (`engb_test.dart`, `enus_test.dart`, `es_test.dart`, `fr_test.dart`, `pl_test.dart`, `ptbr_test.dart`, `ptpt_test.dart`, `ro_test.dart`) | The renders of the tutorial reading audit (2026-12-03), every lesson step in every story; skipped unless its variable is set. | - |

### 2026-12-03 evening: the generator's speed (SPEED, GEN-067)

| File | Checks | Requirement |
|---|---|---|
| `test/engine/exact_solver_test.dart` (new) | The exact solver (`solveExact`, `solveExactTables`) finds what the plain search (`solveExactPlain`) finds, in the same order, on a sample of every pack with all the statements and with some left out; asked twice about one scene with other statements it answers each as if asked first (no stale table); a limit below one is refused; a case with 31 areas, past a 32-bit set, is still solved exactly by the fallback; "more in A than in B" and its opposite give the same answers both ways. | GEN-067, GEN-010 |
| `test/gen/gen_test.dart` (changed) | A group for GEN-067: a profile is told the phases and the squares tried and changes nothing (GEN-016); a budget or a search limit below one is refused; a spent budget stops the search and its answer is not read; a draw whose search runs out is given up the same way every time and the slot goes on; no slot of any pack has its seed moved on. | GEN-067, GEN-016 |
| `test/engine/one_free_square_test.dart` (changed) | The size skip of that afternoon is gone: every board of every pack, Cats too, with statements left out, bounded by a `SearchBudget` of 5 million squares (a board past it is left out, the same every run). | GEN-013, GEN-067 |

Not a test, the tool that measures the generator: `tool/profile_gen.dart` (2026-12-03)
times each pack phase by phase (scene, list, add, kills, drop, unique, text, logic,
extras) through the `GenProfile` hook of `generateCase`, writes nothing unless `--dump`
is given, and is how the numbers of `docs/Performance.md` (2026-12-03) were taken. Two
runs' `--dump` files compared with `cmp` show whether a change kept every case.

### 2026-12-04: the new app icon, the train's second objects (ART)

| File | Checks | Requirement |
|---|---|---|
| `test/app_icon_test.dart` (new) | Every Android density has its legacy icon (48 dp) and its adaptive foreground (108 dp, RGBA); the adaptive XML names the white background and the 16% inset; the foreground's drawn pixels all lie inside the 66 dp circle (and reach past 28 dp); every iOS icon has the size `Contents.json` gives and no alpha; the web icons and the favicon have their sizes. Reads the PNG files with `dart:io`'s zlib. | APP-AST-005 |
| `test/gen/gen_test.dart`, `test/data/mapping_test.dart` (changed) | The Luggage Cars left the rooms allowed fewer than three long kinds (the trunk stack and the mail sacks). | GEN-046 |
| `test/explore/words_test.dart` (changed) | "mail bags", like "reeds", takes "some" and "any". | GEN-041 |
| `test/gen/look_weight_test.dart` (new) | Which statements count a look (`countsLook`): people with or without a hat, glasses or a scarf, and no other; the generator draws them twice as often at Christmas from Hard on. | GEN-042 |
| `test/data/christmas_test.dart` (changed again) | The floor of 15 is back (owner, 2026-12-04: "Keep 15, fix the generator"). | GEN-042 |

### 2026-12-04: one pixel size on the grid (problem 65, APP-UX-019)

| File | Checks | Requirement |
|---|---|---|
| `test/widgets/pixel_size_test.dart` (new) | The Tiny face at 8/34 of a square, one of its pixels a 34th of a square (the art's pixel); numbers and names never smaller than before nor under 8.2, on the art's pixel above that, a third larger on a 6x6 grid; every number (five pixels tall, as wide as its digits, a pixel of air each side) fits its margin beside half the wall on grids of 4 to 12 at 336, 387 and 700 wide; the grid, the pieces and the icons drawn with `FilterQuality.none`, no `FilterQuality.medium` in their painters. | APP-UX-019 |
| `test/widgets/tabs_test.dart` (changed) | The names' size is the numbers' (`tabFontOf` = `numberSizeOf`): 8.2 at least, 8/34 of a square when more. | APP-UX-008, APP-UX-019 |
| `test/screens/numbers_test.dart` (changed) | The margin is `edgeOf` the grid (0.255 of a square, 0.31 from ten), no longer 0.22. | APP-UX-010, APP-UX-019 |
| `test/widgets/ink_test.dart` (changed) | The disc measured is of a person on a square no area's name hangs over (the first tutorial case of one grid that has one): the larger names' dark edge reached into the first person's square. | APP-GAM-015, APP-UX-010 |
| `test/screens/card_head_test.dart` (new) | The head on every card is `cardPieceSize`, 68 pixels, heads and letters alike, and the statements beside it keep more than 240 pixels at 360 wide (owner, 2026-12-04: the portraits "are currently too small"). | APP-UX-014 |
| `test/screens/narrow_test.dart` (unchanged, passing again) | The longest French titles of the packs regenerated on 2026-12-04 include "Le Portefeuille malchanceux dans le Jardin", which two lines cannot hold at 360 wide: `BarTitle` now tries three lines (0.6 and 0.54 of the bar's size) before scaling down. | - |

Not a test: `output/pixel_try/render_test.dart` and `render_real_test.dart` (run with
`flutter test <file>`) draw a train case, a beach case, a Christmas case, a 12x12 grid and
the main page at 411x914, with the trial art of `tool/pixel_pass.py` and with the real
art; the pictures of 2026-12-04 are in `output/pixel_try/`.

### 2026-12-04: names one could take for another, the card of a long object, the Romanian bird (problems 73 to 77)

| File | Checks | Requirement |
|---|---|---|
| `test/lang/object_names_test.dart` (new) | The bookshelf and the bookcase, the bush and the flower bush, have names apart in every language; in every language no two kinds of one place (drawn or awaited, `allSettings`) have the same name or a name whose words stand in a row in the other's ("bush" in "flower bush"), but for the pairs found that day that wait for the owner (`waitingForTheOwner`); a pair that is no longer alike must leave that list. | GEN-069 |
| `test/lang/ro_diminutive_test.dart` (new) | No Romanian file, no entry of the catalogue, no form of any name and no title of any shipped case in Romanian says the bird in the diminutive ("păsărică", "păsărea", "păsărele"...); "pasărea", "păsării" and "păsări" are not diminutives. | the owner's ruling of 2026-12-04 (problem 74) |
| `test/widgets/object_card_test.dart` (changed) | An object that blocks says its size once, in its one sentence ("It fills both its squares: nobody can be there."), and no "It covers"; "It covers ..." only on the card of one somebody can be on. | APP-UX-004 |
| `test/widgets/glossary_test.dart`, `test/explore/words_test.dart` (changed) | The card's line of a long object that blocks; the witness reads "small bookshelf", "wide bookcase", "berry bush". | APP-UX-004, GEN-041 |

### 2026-12-05: About, the licences page, no case titles

| File | Checks | Requirement |
|---|---|---|
| `test/screens/about_test.dart` (new) | "About" is the menu's last entry; its card says the game's name, "Version 1.0.0 (build 12)" from the app, the studio's line and "jini.solutions", whose tap asks the browser for https://jini.solutions; Close closes it; the version is the platform's. | APP-UX-023 |
| `test/screens/licences_test.dart` (new) | The search (Title, Content, both, neither, Case sensitive, an empty box); one row per package in the order of the names; the page: the thanks, no game name, no "Powered by Flutter", the ticks as ruled, typing filters, "Nothing found.", the clear button, a row opens its text. | APP-UX-024 |
| `test/screens/find_rows_test.dart` (new) | A row's find, read from its header, is its case's in every mode; every find has its drawing; with the art loaded a solved row shows it, an unsolved one nothing, and no title shows, in each mode. | APP-UX-025 |
| `test/book/book_titles_test.dart` (new) | The book maker reads no case title and heads a case "Case <n>"; the book's data has no title. | APP-UX-025 |
| `test/screens/shots_1205_test.dart` (new, pictures only) | With RUBY_SHOTS, the menu, the About card, the licences page (whole, a search, nothing found), a list per mode with solved rows and the case bar's "Case 12 · Easy" at 411x914 into `<RUBY_SHOTS>/round_1205/`. | - |
| `test/screens/menu_test.dart`, `case_bar_test.dart`, `play_test.dart`, `doors_test.dart`, `edges_test.dart`, `unlock_test.dart`, `place_tops_test.dart` (changed) | The game's own licences page; the bar's "Case 12 · Easy" (`caseBarLine`, `tierInId`); rows found by their case's id, not their title; no arrow on an unsolved row. | APP-UX-022, APP-UX-024, APP-UX-025 |
| `test/gen/christmas_rules_test.dart` (new) | The `barred` line (read, written back, refused when it makes no sense, a stated solution that breaks it refused, the second witness reads it); the rule as a piece cited by its own index; both solvers keep it, and some cases need it; a hint on a reindeer in a barred room says the rule and lights no room; the approved English lines and every language's; the rooms for animals and who stays where; `christmasBarred`; every Christmas case keeps and says the rules, no other mode has one; `christmasRuleFault`. | GEN-071 |
| `test/gen/furniture_groups_test.dart` (new) | The groups name kinds there are, partners of one square; `ungroupedHead` finds a lone head only where the room lists a partner; every case of every pack and scenes drawn in every place keep the groups. | GEN-072 |
| `test/gen/gen_test.dart`, `mapsense_test.dart`, `test/data/mapping_test.dart`, `modes_test.dart`, `shown_only_test.dart`, `test/lang/area_names_test.dart`, `test/support/oracle.dart`, `walk_honesty.dart`, `marked_wording.dart` (changed, 2026-12-05) | A partner of a furniture group counts beyond an area's few kinds; sixty draws for the footbridge sweep; the room audit's rooms (rope coil on the Pier, the bar counter, the reception desk, the Engine without a crate); a hint step may cite a rule of the case; three area/object pairs approved; the second witness and the marked language read the new rule. | GEN-046, GEN-053, GEN-029, GEN-065, GEN-071 |
| `test/screens/rules_1205_shots_test.dart` (new, pictures only) | With RUBY_SHOTS, Christmas cases with the reindeer's and Frosty's rules, their rule lines, a hint on a reindeer in a barred room, and cafes with their furniture groups. | - |
| `test/screens/rule_line_test.dart` (new, 2026-12-05) | APP-UX-027 GEN-070 GEN-071: every language says every rule of a case as a plain sentence with no "Rule:" word; the cats' water is "Cats don't go in the water." (Romanian "Pisicile nu intră în apă."); on the case screen the rule line is the hint's lightbulb, left of the words at the height of their first line. | APP-UX-027, GEN-070, GEN-071 |
| `test/gen/cats_climb_test.dart` (new, 2026-12-05) | The `climb` line (read, written back, refused when it makes no sense, unmodifiable); a stated solution with a cat on a table; the second witness agrees on every square; the brute-force solver puts a cat on a table, the logic solver solves the pack's cases with a piece on a furniture top; a tap on a furniture top places a cat, on a Detective table it is refused; the furniture tops of the data; a Cats scene writes its line, a Detective one none; `catRuleFault`; the packs. | GEN-073 |
| `test/gen/tractor_seat_test.dart` (new, 2026-12-05) | The `seat` line; only the right square of a tractor lying across and the top square of one standing hold a piece; refused when it makes no sense; a stated solution on the engine refused; the second witness agrees; no answer of the brute-force solver on an engine; a tap on the engine refused; the data; `seatRuleFault`; the packs. | GEN-077 |
| `test/gen/christmas_rules_test.dart`, `cat_rules_test.dart`, `test/support/oracle.dart` (changed, 2026-12-05 evening) | The vehicles: `barred ... off <kinds>` read, written back and refused when it makes no sense, the reindeer and Frosty off every vehicle, one piece per kind, `christmasBarred` with kinds, the pack; the cat table with the furniture tops and the bus; the second witness reads `climb`, `seat` and `off`. | GEN-070, GEN-071, GEN-073, GEN-077 |
| `test/screens/rules_plain_shots_test.dart` (new, pictures only) | With RUBY_SHOTS, the rule lines of a Cats and a Christmas case in English and Romanian, and the rooms the display case left (problem 85) with the kinds that came in. | - |

### 2026-12-05 night: benches, window seats, the case's own rule lines, the zoomed spotlight (problems 97 to 108)

| File | Checks | Requirement |
|---|---|---|
| `test/gen/corner_back_test.dart` (new) | A back is an outer side of the L along its whole arm; the honest check refuses the owner's bench in the middle and takes one with a back on a wall; every drawn scene lays its corner benches with a back on its area's edge. | GEN-079 |
| `test/gen/window_seat_test.dart` (new) | The window lies on an outer wall (above lying across, left or right standing); the honest check takes a seat on the outline or beside a room outdoors and refuses one in the room, by a room indoors, or outdoors; every area that lists a window seat is indoors; every drawn scene lays them so. | GEN-080 |
| `test/widgets/facing_test.dart` (changed) | A standing window seat turns its window to the outer wall; the table of drawn backs holds its standing drawings. | GEN-080, APP-UX-016 |
| `test/lang/case_rule_lines_test.dart` (new) | The Christmas line names the case's areas (the shorter list) and objects, in the approved shapes, nothing for a rule that bars nothing, over the pack in every language; the cats' line names the case's furniture tops, "every object except ...", "every object". | GEN-071, GEN-073 |
| `test/gen/christmas_rules_test.dart`, `test/data/packs_test.dart` (changed) | A reindeer only on ground-like things (`reindeerGround`), over the pack too; no reindeer in the Snow Train; `christmasPlaceFor` gives a slot too large for a place to the next; a Christmas level visits every place open to one of its slots. | GEN-071, GEN-028 |
| `test/screens/cat_notice_test.dart` (new) | A tap on a blocked square of a Cats case says "No cat can go there.", on the water the water rule; Detective and Christmas "Nobody can stand there."; every language has both; no cross on the water. | APP-UX-032, GEN-070 |
| `test/screens/cat_notice_shots_test.dart` (new, pictures only) | With RUBY_SHOTS, the Cats notice, the water and the corner ornaments, into `output/round_1205c/`. | - |
| `test/screens/object_lit_test.dart` (changed) | Zoomed in, the spotlight's holes sit on the objects, cut to the window the grid is seen through. | APP-UX-004 |
| `test/widgets/mode_look_test.dart` (changed) | The peeking cats rise by 0.69 of their height, the Christmas snow by 0.3. | APP-UX-015 |

### 2026-12-07: the order of the languages, the padded links (problems 115, 117)

| File | Checks | Requirement |
|---|---|---|
| `test/screens/language_order_test.dart` (new) | The list of languages is alphabetical by English name by default; a saved order skips unknown and repeated codes and puts a language it does not name at the end; a row dragged by its 48 px handle moves, the others keep their order, the order is saved on the drop and read back after a restart; a tap picks the language, closes the list and leaves the order unsaved. | APP-L10N-002 |
| `test/widgets/link_shade_test.dart` (changed) | A tappable word has one no-break space either side inside its shade and its tap ("Era [ în ] [ baie ]."), the spaces between words kept; a tap on the padding opens the word's card; without a tap the sentence reads as before; the shade keeps the line's height. | APP-UX-004 |

### 2026-12-07, evening (problems 120 to 123)

| File | Checks | Requirement |
|---|---|---|
| `test/screens/cat_notice_test.dart` (changed) | The water of a Cats case takes the game's crosses of a placed cat's row and column and the player's, drawn on the grid; still no cat placed there. | GEN-070 |
| `test/lang/case_rule_lines_test.dart`, `test/lang/languages_test.dart` (changed) | The water line's word is a `water:` link in every language; it lights only the bare squares of the closed area, never a raft or a boat. | GEN-070, APP-UX-004 |
| `test/gen/cat_rules_test.dart` (changed) | A cat can be on the statue (78 kinds); a Cats case writes it `sit`, people keep it blocked. | GEN-070 |
| `test/lang/area_tags_test.dart` (new), `definite_article_test.dart`, `area_names_test.dart` (changed) | A tab is the room's whole name: Romanian "Cameră de somn" ("în camera de somn"), Spanish "Sala de siesta", none of the cut tabs left; three Romanian "colț" pairs approved. | GEN-076 |
| `test/screens/p120_shots_test.dart` (new) | Pictures when `RUBY_SHOTS` is set: crosses on the water, the water link tapped, a cat on a statue, the cat café's tabs. | - |

### 2026-12-07, late (problems 126 and 127)

| File | Checks | Requirement |
|---|---|---|
| `test/lang/rule_plurals_test.dart` (new) | A rule line names a kind with two or more objects in the plural ("except the potted plants", "în afară de plantele în ghivece", "never on the sleighs", "niciodată pe sănii"), with one in the singular; every kind a rule line can name in a shipped place has a plural in every language; over every pack case in every language, each named kind takes the form its count asks. | GEN-071, GEN-073 |
| `test/lang/area_tags_test.dart` (changed) | The Romanian Cafe Room says "Era în cafenea.", the link on "cafenea", no "sala de". | - |

### 2026-12-07, night (problems 124, 125, 128; the sounds)

| File | Checks | Requirement |
|---|---|---|
| `test/widgets/tab_place_test.dart` (new), `tab_fixtures.dart` (new, not a test) | The owner's screenshots of problems 124 and 125 rebuilt by hand, in Romanian and English: the Garage at its top left, the Kitchen and the Hall flat and never past the grid's edge, "Acoperișuri" flat on the bottom of its two squares, the Balcony on the first square clear of its steps, a tap on a bottom tab finds it; a name no flat spot holds is turned, and cut only when the wall does not hold it either; every pack case in English and Romanian counted flat, turned and cut. | APP-UX-008 |
| `test/widgets/tab_place_shots_test.dart` (new) | Pictures when `RUBY_SHOTS` is set: the two screenshots rebuilt and ten pack cases, in Romanian and English. | - |
| `test/services/sound_pacing_test.dart` (changed) | One click per object: at the closest landings of any pack case every click rings whole; while the largest detective board is drawn, each object's click is asked for within 20 ms of its landing and every one is heard; the case-solved jingle plays over three effects ringing, over the clicks, late, and solved again within its length; a WAV file's length read from its header; the jingle and the find got ready at start. | APP-UX-011, APP-UX-030 |
| `test/app_icon_test.dart` (changed) | The name under the icon is "Ruby" on Android and iOS. | APP-AST-005 |

### 2026-12-07, the doors at start (owner: their sounds "pile up / clip")

| File | Checks | Requirement |
|---|---|---|
| `test/services/sound_pacing_test.dart` (changed) | The three door pops asked for at their landing times (330, 510, 690 ms), at 0.5, each on its own player of the pool, none dropped, also when bunched; the WAV samples of `door_land` summed at the doors' offsets (0.333), at 90 ms (0.402) and all three on the same sample (0.826) stay below full scale; at start only the doors' players are made until the doors have popped or another effect plays. | APP-UX-030 |
| `test/screens/motion_test.dart` (changed) | With smooth frames each door's pop within 40 ms of its landing, at 0.5; a 600 ms frame gives one pop and the next ones 90 ms or more apart; a frame past the whole landing gives one pop and the other two from a timer 90 ms apart; the landing test waits 90 ms for the last pop. | APP-UX-030 |
| `test/services/sounds_test.dart` (changed) | `door_land` at 0.5 (0.7 before). | APP-UX-011 |

### 2026-12-08, evening (the owner's screenshots input/1 to 6)

| File | Checks | Requirement |
|---|---|---|
| `test/gen/cat_water_test.dart` (new) | Every kind of `waterKinds` stands in a place, is no furniture top and blocks a cat; no Cats pack case lets a cat or the find on one, and a case with one never says "Cats can sit on every object." | GEN-081 |
| `test/gen/cat_rules_test.dart`, `test/lang/bath_sledge_test.dart` (changed) | The bathtub blocks a cat (77 kinds a cat can be on); people and characters keep it; every Cats pack case writes it `block`. | GEN-070, GEN-002, GEN-081 |
| `test/lang/hint_lines_20261208_test.dart` (new) | "Wrong square." alone in every language and mode; the crossing step in the owner's English and Romanian, whole in every language, mode and piece; the card of an area "Area: House" and its definition in every language; the German Christmas and the Portuguese rule lines of the find. | APP-GAM-015, GEN-068, APP-UX-004, APP-UX-017 |
| `test/engine/wrong_square_test.dart`, `test/engine/edges_test.dart`, `test/data/glossary_test.dart`, `test/widgets/link_shade_test.dart` (changed) | The old lines replaced by the new; the area card's heading on the case screen. | APP-GAM-015, GEN-026, APP-UX-004 |
| `test/widgets/tab_spot_test.dart` (new) | `tabSpot` on drawn shapes: the first bare run top to bottom and left to right, else the first over objects, never across another area or the edge; the Playground of input/5. | APP-UX-008 |
| `test/widgets/tab_place_test.dart`, `tab_fixtures.dart`, `tab_place_shots_test.dart` (changed) | Problems 124 and 125 and input/5 with the names whole on their first empty squares; the counts with at most ten names on a bottom wall; the pictures take `RUBY_SHOTS_LANGS` and three more cases. | APP-UX-008 |
| `test/gen/cat_water_test.dart`, `test/lang/case_rule_lines_test.dart`, `test/widgets/tab_spot_test.dart`, `tab_place_test.dart` (changed, the night of 2026-12-08) | The water line with the bath in every Cats case with a bathtub, in every language, once, and a climbing line that does not name the bath; an empty run under the area's own wall first. | GEN-081, APP-UX-008 |

### 2026-12-08, night (exploratory campaign, agent F: edge cases)

| File | Checks | Requirement |
|---|---|---|
| `test/screens/landscape_hint_test.dart` (new) | A hint about a wrong placement in a Very hard Cats case, Italian and German, at 915x412, 780x360, 882x344, 841x673, 1040x480 and 1280x800: two lines of its sentence (or all of a shorter one) are seen at steps 1 and 2, and Next lies on the screen where a tap reaches it. | APP-UX-033, APP-GAM-006 |
| `test/exploratory/f_edge_text_scan_test.dart`, `f_edge_play_test.dart`, `f_liar_check_test.dart` (new) | The campaign of 2026-12-08, agent F: a scan of every statement, rule, solved line, wrong-square reason (checked true) and two hint walks of the Very hard, two-grid, liar and "everyone" cases in all ten languages, and the area tabs of every case; 41 games with pictures (landscape on six screens, hints until solved, every piece wrong once, undo after Start again, X strokes, language and look changed mid-case, random cases, cut area names); `f_liar_check_test.dart`: whether the lie of a liar case is impossible by the rules or the statements about everyone alone. Skipped unless `RUBY_EXPLORE` is set. | - |

### 2026-12-09: tablets, the glossary's search, the menu and the lists

| File | Checks | Requirement |
|---|---|---|
| `test/screens/tablet_test.dart` (new) | The type scale by the shorter side (1 on a phone either way up, 1.2 at 800, 1.4 at most) and on top of the system size; two columns of cards from 900 wide, upright only; one, two or three columns of tiles at 412, 800x1280 and 1280x800, a lesson's tiles of a line as tall; a row's line without its count, and a tile's place over the rest, in every language; the count dropped only when the line does not fit; the glossary's search (a term, an object, an area's card, "Nothing found.", the clear button; French without accents); `searchKey` and `searchMatches`; a long object as tall as a chair, wider; at 915x412 the menu's last row in sight and the Language list on the language in use. With RUBY_SHOTS, pictures of the list, the menu, the languages, the glossary (top, a long object, a search) and a case at six sizes in English, German and Polish. | APP-ACC-002, APP-UX-004, APP-UX-017 |
| `test/screens/book_mark_test.dart` (new) | The book icon on a case of a printed book: on a case opened by code and on the same case opened as a pack of one with no book given, not on a pack case; a tap opens the card with "Volume 1 · Edition 1 · Case 48", the sentence and the address, the address opens https://jini.solutions/ruby (through `openLink`), the X closes it; with the art, at 360x780, 412x915 and 915x412 the icon stands in the bar, above the buttons' row or over it, covering no button. With RUBY_SHOTS, pictures of the bar and the card at the three sizes. | APP-UX-036 |

### 2026-12-10, night: the hint sweep's generator checks, the seats, the clue census

| File | Checks | Requirement |
|---|---|---|
| `test/gen/hint_sweep_test.dart` (new) | The generator's four of the hint sweep of 2026-12-02 (TODO 186) asked a second way: `extrasNameSquare` (a suspect's extras with the card and the case's rules leave one square; named on a small farm case, not when the card alone names the square; over every pack: 153, every one a Christmas case with a barred room, printed, not yet a rule); `pairKey` and `mirroredStatement` (the same fact told from both sides: with, direction with its signs turned, offset, distance, alone-with of two; never one speaker's own two; over every pack: none); `spareOnlyStatements` (a speaker's only statement the case does without; its contract on the first twenty Very easy cases; over every pack the count, 2520 in 1902 cases, printed). | GEN-019, GEN-020, GEN-062, GEN-063, GEN-071 |
| `test/gen/vehicle_seats_test.dart` (new) | Every long vehicle a piece can be on, in every place of every mode and the waiting places, is either a back-seat kind (the tractor) or one docs/Art.md 12.12 draws with a head place on each square; the car and the boat are the latter, and a cat is on either square of them (TODO 3 closed). | GEN-077 |
| `test/gen/clue_census_test.dart` (new) | `familyOf` names one clue of every shape with a family of the catalogue (`everyFamily`, 196, no name twice), the four of TODO 5 among them; over every shipped case every statement is of a named family, the counts by mode add up, the table renders and the four are never drawn. Prints the census (`tool/clue_census.dart` writes it; docs/testing/ClueCensus.md). | GEN-025 |
| `test/gen/staff_counter_test.dart` (2026-12-13, in place of `behind_test.dart`) | The counters where staff stand block their squares: the case text knows no `behind`; "beside the till counter" and no word for "behind" in any language, the object's card as a table's; GEN-099 is retired, and no shipped Detective or Christmas case lets anyone stand on one or puts anyone on one; `staffCounterFault` refuses one that can be stood on, a Cats case keeps them as furniture tops. `test/gen/doors_test.dart` (changed 2026-12-11): `seeHinges` and `clueHinges`, and at least a third of the Expert and Very hard cases with a door, in every mode, with a statement about seeing that turns on a door, some on a closed one and some on an open one. | GEN-046, GEN-099, GEN-097 |
| `test/gen/behind_test.dart` (new, 2026-12-11) | A counter where staff stand: the case text writes `behind` and reads back the same, a `behind` kind is refused on the `climb` line; behind means on its square, the squares in front are beside it, the view passes over it, the oracle agrees; English "behind the till counter", "... but was not behind it.", the card "People can stand behind it.", and each language its own word, term and card; `termsOfClue` links "behind"; every shipped case writes `behind` exactly the counters of `behindKinds` outside Cats and none in Cats, people stand behind them and statements say so; `behindFault` refuses both mistakes. `test/gen/doors_test.dart` (changed): `seeHinges` and `clueHinges`, and at least a third of the Expert and Very hard cases with a door, in every mode, with a statement about seeing that turns on a door, some on a closed one and some on an open one. | GEN-099, GEN-097 |
| `test/widgets/border_plan_test.dart`, `border_paint_test.dart`, `border_shots_test.dart` (new, 2026-12-13, branch `bravo-borders`) | The borders planner on every case of the three modes' packs (a decision on every edge, nothing on the outline, the pieces exist, low edges at most 16 px, open doors gaps), the rooms' walls and the outdoor pairs, the shade apart, the area classes; the painter on the pixels of two boards; the pictures before and after with `RUBY_SHOTS`. Six tests of the old look (`board_audit`, `board_order`, `board_review2`, `glass`, `period_art`, `wall_order`) turn `drawnBorders` off. | APP-UX-043 |
| `test/widgets/border_paint_test.dart`, `border_plan_test.dart` (changed), `border_r2_shots_test.dart` (new), `test/screens/object_lit_test.dart`, `test/widgets/grid_light_test.dart`, `test/gen/station_plan_test.dart` (changed; 2026-12-13, round 4 on branch `bravo-borders`) | The owner's findings 12 to 16: inner walls centred and 30%, outer 45%, open doors plain gaps as wide as the opening, the closed door of every material drawn, the foam's breath, the rounded corners outer and inner; a room beside a car keeps its wall; a long press lights a door or window; no window on an engine and its four lights; pictures of the screenshots' boards with `RUBY_SHOTS` and `RUBY_SHOTS_TAG`. | APP-UX-043, APP-UX-004, GEN-104 |

### 2026-12-13: files that had no row (the docs sync of stage 4)

Found by comparing this page with the files under `test/` on 2026-12-13: 104 files written
from 2026-12-02 to 2026-12-13 had no row. The date is the day each file was added; what the
file says of itself in its first comment is the authority.

| File | Checks | Requirement |
|---|---|---|
| `test/data/book_codes_test.dart` (2026-12-09) | The real database of book codes: the JSON is sound, the Dart file the app reads is made from it, nothing issued changed, every printed place is a case | GEN-082, GEN-083 |
| `test/data/packs_hold_books_test.dart` (2026-12-09) | Every case of every printed book is a case of its mode's pack of its level | GEN-085 |
| `test/data/vintage_test.dart` (2026-12-11) | The three Vintage places are copies of their bases | GEN-095 |
| `test/engine/book_code_test.dart` (2026-12-09) | Reading a typed book code: normalising, the distance, found, typing mistake or unknown | GEN-082 |
| `test/engine/hint_pictures_test.dart` (2026-12-12) | Every solver step names its technique by its glossary id; the pictures of why | GEN-052 |
| `test/engine/hint_rule_rooms_test.dart` (2026-12-06) | A hint step citing a rule of the case lights the rooms its line names | GEN-071 |
| `test/engine/hint_taken_test.dart` (2026-12-08) | A hint placing somebody else leaves no mark in the row or column it takes | GEN-052, APP-GAM-006 |
| `test/engine/hint_why_test.dart` (2026-12-04) | A step citing a statement about others names the squares it takes and why | GEN-068 |
| `test/engine/liar_split_test.dart` (2026-12-12) | In a liar case the statement the people placed break is the lie | GEN-011, GEN-026 |
| `test/engine/saved_board_test.dart` (2026-12-13) | A half-solved board written as text and read back; anything that does not fit refused, never thrown | APP-GAM-012 |
| `test/engine/view_decisions_test.dart` (2026-12-12) | The solved card's line and whether a card shows what its person wears, decided by the engine (TODO 156) | GEN-059 |
| `test/exploratory/*_play_test.dart`, `cats_b_scan_test.dart`, `e_app_test.dart`, `e_lessons_test.dart` (2026-12-08) | The exploratory campaigns A to E of 2026-12-08: every mode, level, language and screen played through the real screens with a picture at every step; run only when `RUBY_EXPLORE` is set (the Cats scan also checks GEN-081 on every case) | GEN-081 (scan) |
| `test/explore/campaign/maps_shard_{1..4}_test.dart`, `sweep_shard_{1..4}_test.dart` (2026-12-02) | One share each of the campaign's maps and machine sweep; skipped unless `RUBY_CAMPAIGN` is set | (none) |
| `test/gen/book_codes_test.dart` (2026-12-09) | Drawing a code and numbering a book, on small databases made in the test | (GEN-082, GEN-083 in prose) |
| `test/gen/gen_packs_test.dart` (2026-12-09) | The book slots of a pack and how a level is laid out round them | GEN-085 |
| `test/gen/gen_render_test.dart` (2026-12-12) | The pack writer: file and variable names, header, a round trip of its cases | GEN-022 |
| `test/gen/home_rooms_test.dart` (2026-12-10) | The rooms of a home keep their sizes in order | GEN-086 |
| `test/gen/house_plan_test.dart` (2026-12-10) | A house laid out as a plan, its doors a plan, over many seeds and every House case | GEN-090, GEN-091 |
| `test/gen/layout_test.dart` (2026-12-10) | Every place names its plan; the open-air growth | GEN-089 |
| `test/gen/natural_water_test.dart` (2026-12-11) | No two areas of water side by side; a cave with no door or window, lit by its candle | GEN-087, GEN-088, GEN-091, GEN-096 |
| `test/gen/station_plan_test.dart` (2026-12-12) | A train is a station, cars two squares wide, over many seeds and every station case | GEN-092 (retired), GEN-100 |
| `test/gen/stream_test.dart` (2026-12-11) | The stream one square wide, edge to edge, two plank bridges | GEN-094 |
| `test/gen/wall_back_test.dart` (2026-12-11) | The big backed objects stand with their back on a wall, on every case | GEN-079 |
| `test/gen/waterside_plan_test.dart` (2026-12-10) | A waterside place lays its canal as a band and its sheds as rectangles | GEN-093 |
| `test/gen/windows_test.dart` (2026-12-10) | Every room indoors has its windows, a window seat's in its wall, a lamp where no window | GEN-080, GEN-087, GEN-088 |
| `test/lang/audit_20261212_test.dart` (2026-12-12) | The words the gameplay audit of 2026-12-12 found wrong (part C): grammar and forms | (audit ids C-nn) |
| `test/lang/audit_answers_test.dart` (2026-12-12) | The owner's answers on that audit: the prepositions, "People can be on it.", the stairs, en-US | (none) |
| `test/lang/book_words_test.dart` (2026-12-08) | The printed books' own words said by every language; the book code's line | APP-L10N-004, APP-L10N-005 |
| `test/lang/rulings_20261209_test.dart` (2026-12-09) | The owner's wording rulings of 2026-12-09 where a rule of the case decides the line | APP-UX-017, GEN-047, GEN-059, GEN-070, GEN-078 |
| `test/lang/where_seen_test.dart` (2026-12-04) | Every string the review prompts print has a screen, a spot and a limit | (none) |
| `test/screens/board_motion_test.dart` (2026-12-04) | The board drawn from the nearest edge, the placement bounce, the solved celebration | APP-UX-020 |
| `test/screens/book_screen_test.dart` (2026-12-09) | The Book door last on the main page, its page and the menu's "Book code" | APP-UX-035, APP-UX-039 |
| `test/screens/case_names_test.dart` (2026-12-11) | A case named by its number, level and app code; "Book code" in a case | APP-UX-039 |
| `test/screens/card_centre_test.dart` (2026-12-05) | A person's card under the grid centred: head on its shape, words on the head | APP-UX-029 |
| `test/screens/design_shots_test.dart` (2026-12-04) | "C Deep mode colour": every screen of every mode builds | APP-UX-015 |
| `test/screens/filters_recent_test.dart` (2026-12-12) | The lists' filter and "Hide grids", the Book page's filter, the Recent door | APP-UX-040, APP-UX-041, APP-UX-042 |
| `test/screens/hint_pictures_test.dart` (2026-12-12) | The hint's technique names and pictures on the case screen; the case rules as their own group | APP-GAM-006, APP-UX-027 |
| `test/screens/home_rules_test.dart` (2026-12-08) | The rules of each mode on its door; the page scrolls to the last door | APP-UX-017, APP-UX-028 |
| `test/screens/landscape_bar_test.dart`, `landscape_solved_test.dart` (2026-12-08) | In landscape the bar on the left, its buttons upright; a solved card's button always seen | APP-UX-033 |
| `test/screens/resume_test.dart` (2026-12-13) | A case left half done comes back as it was; Start again and a solve forget it; a lesson never kept | APP-GAM-012 |
| `test/screens/room_rules_test.dart` (2026-12-05) | A tap on a room's name opens its card, never places a piece; the barred note | APP-UX-026, GEN-071 |
| `test/screens/round9_test.dart` (2026-12-09) | The owner's rulings of 2026-12-09 on the case screen | APP-GAM-017, APP-UX-008, APP-UX-033 |
| `test/screens/splash_test.dart` (2026-12-04) | The doors wait for their art and the splash, four seconds at most | APP-UX-021 |
| `test/screens/zoom_bar_test.dart` (2026-12-05) | The zoom button in the middle of the bar, pulsing while pinched | APP-UX-031 |
| `test/screens/*_shots_test.dart`: `book_shots`, `case_bar_shots`, `hint_rule_shots`, `p67_shots`, `p111_shots`, `p113_shots`, `review_shots`, `room_rules_shots`, `round9_shots`, `shots_1204`, `view_1205b_shots` (2026-12-04 to 2026-12-09) | Pictures to be looked at, written only when `RUBY_SHOTS` names a folder | (none) |
| `test/services/book_cases_test.dart` (2026-12-09) | The lookup of a typed book code and the book ticks | APP-UX-035 |
| `test/services/review_prompts_test.dart` (2026-12-04) | The translation review prompts: the primer and the index | (none) |
| `test/services/sound_clips_test.dart` (2026-12-12) | Every clip sounds within 5 ms of its start, all at one soft loudness | APP-UX-011 |
| `test/widgets/board_audit_test.dart` (2026-12-12) | The emulator audit of build 309ad73: the X over a counter's front, a faint name over a head, the tops | APP-GAM-015, APP-UX-008, APP-UX-038 |
| `test/widgets/board_ground_test.dart` (2026-12-11), `board_review2_test.dart` (2026-12-11) | The two phone reviews of 2026-12-11: waves that never blink, the shore, floats' reflections, snails, drawn frames | APP-UX-038 |
| `test/widgets/board_life_test.dart` (2026-12-11) | The board to the style guide: row order and heads last, the art grids of 32 and (since 2026-12-13) PixelLab's 64, shadows, reflections, weather, motion off | APP-UX-038 |
| `test/widgets/board_ground_shots_test.dart`, `board_life_shots_test.dart` (2026-12-11) | Pictures of the board, with `RUBY_SHOTS` | (none) |
| `test/widgets/corner_counter_look_test.dart` (2026-12-13) | One look for the kitchen corner counter in every turn (no navy cabinets) | (art check) |
| `test/widgets/critters_test.dart` (2026-12-12) | The critters of every place, their squares, rain, Cats, shadows; the seesaw, the tops' lights | APP-UX-038 |
| `test/widgets/decor_hills_test.dart` (2026-12-12) | Decor hills on free squares of a hills area; the bicycle's lift; the rowing boat | APP-UX-038 |
| `test/widgets/grid_light_test.dart` (2026-12-10) | The rooms indoors in shade, their walls' shadows, the lamps | APP-UX-037, GEN-080 |
| `test/widgets/kind_tops_once_test.dart` (2026-12-13) | A kind's own top laid once a table | APP-UX-038 (cited since 2026-12-13) |
| `test/widgets/letters_find_test.dart` (2026-12-12) | In Letters a solved board shows the find drawn under the glass | (none) |
| `test/widgets/mode_colours_test.dart` (2026-12-03) | Each mode's colours by recolouring the one kit | APP-UX-015 |
| `test/widgets/narrow_tops_test.dart` (2026-12-12) | A standing table takes narrow tops at the full art pixel | APP-UX-038 |
| `test/widgets/object_use_test.dart` (2026-12-05) | An object's card from a case says who can be on it in this mode only | APP-UX-028 |
| `test/widgets/period_art_test.dart` (2026-12-11) | A folder per period overrides the shared drawing; every place has a period | APP-AST-006 |
| `test/widgets/raft_art_test.dart` (2026-12-12) | The raft is a raft of logs, never the pedal boat | (art check) |
| `test/widgets/station_board_test.dart` (2026-12-12) | On a station a tall thing is drawn whole at its size (since 2026-12-13; before, it rose only where it might); the Engine's name off its nose | (GEN-100 in prose) |
| `test/widgets/train_nose_art_test.dart` (2026-12-13) | The nose heading east is the west one mirrored | (art check) |
| `test/widgets/wall_order_test.dart` (2026-12-12) | The walls across drawn among the objects; since 2026-12-13 a drawing at a room's top whole, over its wall and the square above | APP-UX-038 (cited since 2026-12-13) |
| `test/widgets/tall_top_row_test.dart` (2026-12-13) | A tall drawing of row 1 rises whole over the top edge; the room left above the grid; a corner object over its inner square | (docs/ArtStyle.md 9) |
| `test/widgets/perches_test.dart` (2026-12-13) | The perches read; every drawing and point of the file is real; a landing equals a perch of its object, inside the board; no perch, no landing | (docs/features/BoardLife.md 15) |
