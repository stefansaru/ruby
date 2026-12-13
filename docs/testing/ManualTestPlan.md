# Manual test plan

Written 2026-11-24. Checks a person does by hand, on top of the automated tests
(`docs/testing/Tests.md`). Cases are numbered `MT-<area>.<n>`; numbers are never reused. A
retired case keeps its row with "Retired <date>" in the Expected column.

**Part A can be run today.** Part B: rows for notes, clue preview, the ladder, the purchase
and the daily case wait; the rest runs on the draft (2026-11-25).

Run from the repository root. All commands are for the Windows shell or bash alike.

Revised 2026-12-01 (docs audit): rows that described an earlier state of the same day
(the hint page, lettered columns, drawings "on order", the menu without Language) were
rewritten to the game as it is or retired; no id was renumbered. Sections MT-16 onwards
were added round by round; a later section wins where two disagree, and the earlier row
then says "Retired" or points to the later one. "Detective Sudoku" is a working title
(TODO 49).

## Index

| Section | What it checks | State |
|---|---|---|
| MT-1 | Generating the packs (`tool/generate_cases.dart`, `check_cases.dart`, `bench_gen.dart`) | runnable |
| MT-2 | Reading a case by hand on paper (`tool/show_case.dart`) | runnable |
| MT-3 | The parser as a gate | runnable |
| MT-10 | Placing and winning | runnable but 10.8 |
| MT-11 | Clues on screen | runnable but 11.2 |
| MT-12 | Notes | waits (not built) |
| MT-13 | Hints | 13.2, 13.3 runnable; 13.1 waits for the ladder |
| MT-14 | No ads, and the purchase | 14.1 runnable; the rest waits |
| MT-15 | Daily case | waits (not built) |
| MT-16 | The playable draft on a phone (2026-11-25) | runnable |
| MT-17 | Art fixes, Christmas mode, finds, glossary, lessons (2026-11-26) | runnable |
| MT-18 | After the owner played the build: random button, menu, heads, long objects (2026-12-01) | runnable |
| MT-19 | Misplaced line, looks in Letters, larger packs, on is not beside (afternoon) | runnable but the retired rows |
| MT-20 | The Language entry (evening) | runnable |
| MT-21 | Enlarging the grid (night) | runnable |
| MT-22 | Licences, heads of one's own, gold ring, looks, twelve at Christmas, long objects (late evening) | runnable but 22.9 |
| MT-23 | Fonts, grid numbers, right and wrong, hints on the grid (night) | runnable |
| MT-24 | Rooms that show their thing, objects of two sizes (night) | runnable but 24.7 |
| MT-25 | Magnifying glass and sound (fifth round) | runnable; sound waits for its files |
| MT-26 | Every language by hand | runnable, best with a native reader |
| MT-27 | The screens in pixel art (sixth round) | runnable |
| MT-28 | Start again; "Generate another" (late) | runnable (28.1 to 28.3 and 28.5 changed 2026-12-02: no question) |

## Part A — runnable now

### MT-1: Generating the packs

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-1.1 | Dry run matches the repository | `dart run tool/generate_cases.dart --dry-run` | Every pack line ends "unchanged". Exit code 0. No "NO CASE" line. |
| MT-1.2 | One tier only | `dart run tool/generate_cases.dart --only=tutorial --dry-run` | Only the tutorial pack is reported, "unchanged". |
| MT-1.3 | Probe | `dart run tool/generate_cases.dart --probe=3` | For each tier: "3/3 cases", a funnel line with six gates in the order scene, unique, wellFormed, logic, tier, variety, each number no larger than the one before, and a "hardest technique" line. No file in `lib/data/` changes (`git status`). |
| MT-1.4 | Tier really decides difficulty | Read the "hardest technique" lines of MT-1.3. | tutorial: only clue or single. easy: only clue or single. normal: lastInLine, intersection or pair. hard: only subset or counting. expert: only whatIf or liarSplit. huge (Very hard): subset to liarSplit (`lib/engine/tier.dart`). |
| MT-1.5 | Same seed, same case | Run MT-1.1 twice. | Both runs say "unchanged". (Each run takes minutes since the Very hard and Christmas packs exist; `docs/Performance.md`, 2026-12-01.) |
| MT-1.6 | Verbose | `dart run tool/generate_cases.dart --only=easy --probe=3 --verbose` | One extra line per slot with its id, setting, grid shape, draws, time and hardest technique. |
| MT-1.7 | A changed pack is caught | Edit one character of a clue in `lib/data/cases_easy.dart`, run MT-1.1, then undo the edit (`git checkout lib/data/cases_easy.dart`). | The easy pack reports "DIFFERS" and the exit code is 1. After the undo, MT-1.1 passes again. |
| MT-1.9 | The honest sweep | `dart run tool/check_cases.dart` | One line per tier and a last line "All N cases are sound." Exit code 0. |
| MT-1.10 | Timing | `dart run tool/bench_gen.dart` | One line per sampled slot with draws, milliseconds and hardest technique; no "NO CASE". Note anything over a few seconds in `docs/Performance.md`. |
| MT-1.8 | Generated header | Open any `lib/data/cases_<tier>.dart`. | The first line says it is generated and must not be edited by hand, and names the command. |

### MT-2: Reading a case by hand

Pick cases by slot id so the check can be repeated; pick a different id each release.

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-2.1 | A tutorial case on paper | `dart run tool/show_case.dart tutorial 2` prints the grid, the areas and objects and each person's sentences as a player will read them. Draw the grid on paper and solve it using `docs/GameRules.md`. Then run the same command with `--answer`. | You reach one placement without guessing. It equals the printed answer, and the finder you named is the one printed. The silent piece's area holds it and exactly one suspect. |
| MT-2.2 | An easy and a normal case on paper | Same, one case from each pack (`show_case.dart easy <n>`, `normal <n>`). | Same. The normal case needs at least one step that is more than "this person has one square left"; the printed steps (with `--answer`) name it. |
| MT-2.8 | Sentences read well | Read the printed sentences of ten cases across tiers, including one two-grid case. | Every sentence is plain English with one reading. Rows and columns are numbers ("column 2, row 3"; APP-GAM-014, 2026-12-01), no compass words. On the two-grid case row and column sentences end "of her grid" / "of his grid". An either-or area sentence does not always name the true area first. |
| MT-2.3 | Words mean what the rules say | In the cases of MT-2.1 and MT-2.2, check each clue against section 4 of `docs/GameRules.md` on the solved grid: beside (same area, not diagonal), on, row and column numbering, above/below/left/right. | Every clue is true in the solution under the written meaning. None relies on a meaning the rules do not give. |
| MT-2.4 | Scene makes sense | In five cases from different settings, read the area names and where the objects are. | Areas are in one piece. No object sits in an area that does not list it (`docs/Settings.md`; automated in `test/data/mapping_test.dart`). Note any listed pairing that still reads oddly in `OpenIssues.md`. |
| MT-2.5 | Special shapes | Find in the hard pack one two-grid case, one 6 by 8 case and one case with `---` squares; in the expert pack one with `rule liar` and one with `rule notouch`. Check the `solution` line of each against its rule. | Two grids: one person per row and column inside each grid. 6 by 8: six people, one per row, two columns empty. Cut corners: nobody on a `---` square. Liar: exactly one statement is false in the solution. No touching: no two people on touching squares, diagonals included. |
| MT-2.6 | The finder is never given away | In ten cases, read the clues of the finder and of anyone else. | No statement says who was with the find, and no "alone", "alone with", "same area" or "exactly N others" statement is made by a person standing in the silent piece's area (GEN-021; the murderer and the victim until 2026-12-02). |
| MT-2.7 | Names and titles | Skim the `person`, `silent` (`victim` until 2026-12-02) and `title` lines of one whole pack. | Suspects have initials A, B, C... in order; the silent piece is V (`?` at Christmas); every id in a case is different. Titles are "The", an adjective, the find, "in the" and an area (GEN-033, since 2026-12-03). No title appears twice anywhere in the game (also automated in `test/data/packs_test.dart`). |

### MT-3: The parser as a gate

Use a scratch copy of the starter case from `test/engine/fixtures.dart` inside a throwaway
test (the parser has no command-line entry of its own; `tool/check_cases.dart` only reads
the shipped packs). All of these are automated in `test/engine/case_text_test.dart`; they
are listed here as the quickest hand check after a format change.

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-3.1 | Wrong solution refused | Change the solution so two people share a row. | Rejected: "the stated solution is wrong: ... share a line", with the line number. |
| MT-3.2 | Broken clue refused | Change `clue A is on c` to `clue A is on t`. | Rejected: nobody can be on a table. |
| MT-3.3 | Split area refused | Change one corner square to an area that is not next to the rest of that area. | Rejected: the area is in more than one piece. |
| MT-3.4 | The silent piece cannot speak | Add `clue D is in P`. | Rejected: the silent piece gives no statement. |
| MT-3.6 | Cast too large refused | Add a fifth `person` line to the 4 by 4 starter case. | Rejected: the people cannot fit. |
| MT-3.7 | Door off a wall refused | Add `open Home 2 2 N door` (both squares are Garden). | Rejected: a door or window must be on a wall. |
| MT-3.5 | Round trip | Parse the starter case, write it, parse again. | The second text equals the first; the solution is unchanged. (Automated in `test/engine/`; listed here because it is the fastest sanity check after a format change.) |

## Part B — the app

Rows for notes, clue preview, the ladder, the purchase and the daily case wait; the rest
runs on the draft (2026-11-25). MT-10.1 to 10.7, 11.1, 11.3, 11.4, 13.2, 13.3 and 14.1
can be run today (2026-12-01). Each area names the doc it tests against.

### MT-10: Placing and winning (`docs/GameRules.md`)

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-10.1 | Place a person | Select a suspect, tap a free square. | The token appears on the square. |
| MT-10.2 | Blocked square | Tap a square with a table. | Nothing is placed; the square shows it cannot be used. |
| MT-10.3 | Row and column | Place the first person on their right square, then a second in the same row. | The second piece is placed, not refused, and turns red at once with a cross badge (APP-GAM-015, 2026-12-01; until then a clash ring); it does not silently pass as right. |
| MT-10.4 | Coordinates visible | Open any case. | Columns and rows both show numbers, on all four sides of the grid, on every grid of a two-grid case (APP-UX-010, 2026-12-01; columns were letters before). MT-23.3 checks them in detail. |
| MT-10.5 | Solve | Place everyone correctly. | The case ends; the finder is named with the find, its object and its area ("Anna found the ruby on the chair in the Library."). |
| MT-10.6 | Wrong full placement | Place everyone, one person wrongly. | The case does not end as solved; no correct square is revealed for free. |
| MT-10.7 | Case rules shown | Open a 6 by 8 case, a liar case and a no-touching case. | "2 columns stay empty.", "Exactly one statement is false." and the no-touching sentence are shown above the statements. |
| MT-10.8 | Leave and return | Leave a half-solved case, close the app, reopen. | Placements, the player's crosses, the selection and Undo are as they were (APP-GAM-012, built 2026-12-13); notes are not built. |

### MT-11: Clues on screen (`docs/GameRules.md` sections 4 and 5)

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-11.1 | Sentence matches the rules doc | Compare ten on-screen statements with the catalogue. | Same sentences; key words bold. |
| MT-11.2 | Tap a clue | Tap "She was beside a table." | Exactly the squares beside a table (same area, not diagonal, usable) are highlighted. Free. Waits for the clue preview (not built); today a tap on a bold word opens its glossary card instead (MT-17.17). |
| MT-11.3 | The silent piece's card | Look at the card of the find. | "The lost ruby. Exactly one person is in its area." (the find of the case; "The stolen ruby." until 2026-12-07) and no other statement. ("The victim. He/She was alone with the murderer." until 2026-12-02.) |
| MT-11.4 | Small screen | Open a 9 by 9 case on the smallest supported phone. | Every square can be tapped without hitting its neighbour; statements are readable without zooming. |

### MT-12: Notes (`docs/features/Notes.md`)

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-12.1 | Per-suspect mark | Mark "Anna could be here" on two squares. | The marks carry Anna's letter and colour. |
| MT-12.2 | Per-suspect cross | Cross a square out for Ben only. | Other suspects can still be marked there. |
| MT-12.3 | Auto-eliminate | Turn it on, place Cora. | Cora's row and column are crossed for everyone. Turned off: nothing is crossed. |
| MT-12.4 | Undo | Place, mark, cross, then undo three times. | Each undo reverses one action, notes included. |

### MT-13: Hints (`docs/features/Hints.md`)

Hints are free: there are no coins and no ads (owner ruling 2026-11-25). The rows about a
price, an unaffordable hint and a rewarded video were removed with that ruling.

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-13.1 | Explained step | Ask for the strongest hint on a fresh case. | It names a technique from `docs/Techniques.md`, the person and the square, and offers to place it. Waits for the hint ladder; the hint of today is told on the grid (MT-23.12 to 23.20). |
| MT-13.2 | Hint follows the board | Place two people correctly, ask again. | The hint is about a later step, not one already done. |
| MT-13.3 | Wrong board | Place someone wrongly, ask for a hint. | The hint frames the wrong piece's square, says why it is wrong and to take the piece off; it does not build on the mistake and moves nobody (MT-23.16 to 23.18). |

### MT-14: No ads, and the purchase (`docs/strategy/Monetisation.md`)

The ad tests (consent, banner, rewarded video, audio) were retired on 2026-11-25. The
purchase is not built; these wait for it.

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-14.1 | No ads anywhere | Play ten cases across tiers, online. | No banner, no video, no consent form for ads, no network request to an ad service. |
| MT-14.2 | Nothing locked, nothing sold | Install the bought app from Play (internal testing). | Every mode, level and lesson opens; no purchase offer, no timer, no energy, no nag. |
| MT-14.3 | (retired 2026-12-08) | Was "Price before the gate": no gate since the game is paid at the store (owner, 2026-12-07; APP-PAY-003 retired). | |
| MT-14.4 | Reinstall | Uninstall, reinstall from Play with the same account. | Play installs it without asking to pay again. |
| MT-14.5 | Offline | Airplane mode. | Every pack opens and a random case can be made. |

### MT-15: Daily case (`docs/features/DailyCase.md`, proposed)

| # | Test case | Steps | Expected |
|---|---|---|---|
| MT-15.1 | Same for everyone | Open the daily case on two devices. | The same case. |
| MT-15.2 | Streak | Solve on two days running, skip one. | The streak counts 2, then resets. |
| MT-15.3 | Share card | Share a result. | The card shows time and hints used and reveals no square and no name. |

## Part C — the playable draft on a phone (added 2026-11-25)

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-16.1 | Ticks in the list | Solve tutorial 1, go back, close the app, open it again. | A green tick on tutorial 1 before and after the restart. |
| MT-16.2 | Checklist | In an easy case place the first suspect on a square that fits their statements, then on one that does not. | Green ticks, then at least one red cross; an unplaced suspect shows empty rings. |
| MT-16.3 | One more statement | Tap "+" on a card until it disappears. | Each tap adds one statement; at most three statements in all; the "+" goes when none are left; reopening the case keeps them open. |
| MT-16.4 | Grey and scroll | Place the suspects in order, each on their right square. | Each placed card is greyed; the next card is selected (a red frame since the screens are in pixel art, MT-27.5) and is scrolled into view. A wrong placement keeps the card bright and the selection (MT-19.1, MT-23.10). |
| MT-16.5 | Tap to lift | With one suspect selected, tap another suspect standing on the grid. | That suspect is lifted and selected; nobody is replaced. |
| MT-16.6 | Hint | Place one person, tap the lamp, step through. | Retired 2026-12-01: the hint page (with "Show the square") is gone; the hint is told on the grid. See MT-23.12 to 23.14. |
| MT-16.6b | Hint, harder case | In a normal or hard case ask for a hint on an empty board. | Retired 2026-12-01 with the hint page. Whether a long hint on the grid can be followed is MT-23.18 and 23.19 **(owner)**. |
| MT-16.7 | Area names | Open six cases with small and long area names (Hall, Living Room, Second Class). | Every area's name is readable along one of its walls, not hidden by an object or a person, not overlapping another name. |
| MT-16.8 | No stray doors | Open ten tutorial and easy cases, then normal cases until one has a door. | No door or window in tutorial and easy; where there is one, a statement mentions a door or window, or a statement about seeing (GEN-034: an opening is also kept when a clue is about what someone can see). |
| MT-16.9 | Titles | Read the titles of one pack beside the setting in the subtitle. | Each title fits its place. Note any that reads badly. |
| MT-16.10 | Random case | On each tab from Very easy to Expert tap "Generate a random case" (pinned at the bottom since 2026-12-01; MT-18.1 to 18.3 check the button itself). | A new case opens within a second or two (note the time for hard and expert); it can be solved; going back shows no new row and no tick. |
| MT-16.11 | Cat mode | Menu, Cat mode; open a case, solve it. | Retired 2026-12-03 (docs audit): the mode is chosen by the doors (MT-39). Was:  "The hidden mouse", "found the mouse"; no "murderer" anywhere on those screens. Switching back restores the detective words. (Until 2026-12-01 this row also opened "How to play", which is no longer in the app.) |

### MT-17: The art fixes and Christmas mode (added 2026-11-26)

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-17.1 | Names on top | Open a forest case; place someone on the square under an area name. | The name tab is drawn over the person's head or disc, fully readable. |
| MT-17.2 | Letter on the pawn | Place three people, one of them on a chair. | Retired 2026-12-01: a person is a head or a letter, never a pawn with a letter (MT-18.6, 18.7). |
| MT-17.3 | Victim | Solve a case. | Retired 2026-12-01: the whole lying victim is no longer shown on the screen; its head or its letter is (MT-18.8). |
| MT-17.4 | Floors | Open cases in the Forest, the Farm, the Train and a Bedroom. | People and objects stand out on Pines, Field, Engine and carpet; note any floor that now looks washed out. |
| MT-17.5 | Christmas mode | Menu, Christmas mode. | Retired 2026-12-03 (docs audit): the mode is chosen by the doors (MT-39). Was: Title "Christmas cases"; the Tutorial tab and six level tabs of 100 cases each: Very easy, Easy, Normal, Hard, Expert, Very hard (six since the evening of 2026-12-01, five that afternoon, four before); the random-case button pinned under each tab makes a Christmas case. |
| MT-17.6 | A Christmas case | Open the first, read the cards, solve it. | Cast names with their own letters; the last card is "The lost ..."; solved line "... found the ...". No "murderer", "victim" or "cat". The cast, the objects and what is lost are drawn, long and cornered objects included (every drawing has arrived, 2026-12-01). |
| MT-17.8 | A wallet case | Detective mode, Very easy, case 2. | The last card is "Wallet" with "The lost wallet. Exactly one person is in its area."; its piece is a drawing of a wallet with no letter; solved line "... found the wallet ..."; no victim name and no theft word anywhere. |
| MT-17.9 | The four finds | Open Very easy cases 1 to 4 in Detective mode, then in Cat mode. | Ruby, wallet, necklace, crown (`detectiveFinds`, since 2026-12-02; victim, wallet, gun, necklace before); mouse, kitten, fish, ball of wool. The same case is the same find every time it is opened. |
| MT-17.17 | A linked word | In any case tap the bold word "beside" (or "on", "above") of a statement. | A sheet opens with the word, a small grid with ticks on the allowed squares and crosses on the ones that do not count, the statement, and the explanation. Closing it leaves the case as it was. |
| MT-17.18 | A card still selects | Tap a card beside its words, then on a linked word. | The first tap selects the person; only the second opens the sheet. Judge whether the links get in the way of selecting. |
| MT-17.19 | The words page | Menu, "Glossary" (called "What the words mean" until 2026-12-01), in each mode. | Every term in order, 28 of them, "In" second; cat mode says "the mouse", Christmas "what is lost"; no "victim" there. Under the terms a heading "Objects" (MT-18.11). |
| MT-17.20 | The Very hard tab | Detective or cat mode, last tab. Open case 1 (10x10), case 35 (11x11) and case 68 (12x12) on the smallest phone at hand. | A hundred cases (sixty until 2026-12-01). The map fits the width; a square can still be tapped with a finger; heads or letters and objects can be told apart. Christmas mode has no such tab. (Until 2026-12-01 this list had no random-case button; now it has: MT-18.3.) |
| MT-17.11 | The Tutorial tab | Fresh install. | The list opens on "Tutorial" with fifteen lessons; the next tab is "Very easy". Nothing starts by itself. |
| MT-17.12 | Lesson 1 | Open "The First Case" and follow every step. | Each step lights what it talks about and the card never covers it; a step that says "Tap ..." moves on only after that tap, and a tap anywhere else does nothing; the case ends solved with "Next lesson". |
| MT-17.13 | Lesson 2 | Follow every step. | The piece on its own square turns green; the mistake turns red and shows a red cross on the statement; lifting works; the lamp puts marks on the grid and a bar above the cards, and the step after it lights the lamp, the grid and the bar (2026-12-01; until then the lamp opened the hint page); the lamp again leaves one green mark, and a tap on it places and ends the hint; "+" adds a statement; the round arrow clears the board and the lesson leaves the case to be solved alone. |
| MT-17.14 | Close and replay | In any lesson tap the X of the strip (Skip until 2026-12-03), solve or leave, open it again. | The X removes the strip at once and the board plays normally; the walkthrough starts from step 1 on reopening. |
| MT-17.15 | The three tellings | Open lesson 3 in cat mode and in Christmas mode. | Cats and a mouse with "found the mouse"; the Christmas cast with something lost; no "victim" or "murderer" in either. The Christmas tab has twelve lessons (no hats lesson). |
| MT-17.16 | Landscape and a small phone | Lesson 5 turned sideways; lesson 10 on the smallest phone at hand. | The step card stays on screen and readable; what is lit can be reached. |
| MT-17.10 | A counted thing | Detective mode, Normal: open cases until a statement says "alone" or "the only person" in a case about a thing. | The sentence names the thing ("...; the gun was not on a chair."). |
| MT-17.7 | Mode kept | Close and reopen the app. | Still Christmas mode; switching to Detective brings the six tier tabs back with their ticks. |

### MT-18: After the owner played the build (added 2026-12-01)

The owner's words are in `docs/History.md`, section 2026-12-01. Nothing here has been run
on a phone yet.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-18.1 | The button is always there | In Detective mode open every tab in turn, Tutorial and Very hard included; scroll each list up and down. Repeat in Cat mode and in Christmas mode. | "Generate a random case" stays in the bottom row of every tab, in all three modes, whatever the scroll position. It never covers the last row of a list: the list ends above it. Since 2026-12-03 not under the Tutorial tab (MT-40.5). |
| MT-18.2 | From the Tutorial tab | On the Tutorial tab tap the button, in each mode. | Retired 2026-12-03 (docs audit): no button under the Tutorial tab (MT-40.5). Was: A Very easy case opens (4 by 4), not a lesson and with no walkthrough; in Christmas mode a Christmas case of the easiest level. |
| MT-18.3 | Very hard, and giving up | On the Very hard tab tap the button. Wait a little, tap "Cancel". Tap the button again and this time wait. | The button reads "Making a case… this can take a few minutes" with a spinner and cannot be tapped twice; "Cancel" is beside it. After Cancel the button is back at once, with no message. The second time a 10 by 10 or larger case opens: **note the minutes on the phone** (never timed there; since 2026-12-01 a seed that gives nothing in 30 seconds is dropped for the next, so the wait should seldom pass two minutes). Leaving the tab while it runs does not break anything. |
| MT-18.4 | The menu on the list | Three dots on the case list. | Retired 2026-12-03 (docs audit): no mode in the menu, and Vibration added (MT-39.3). Was: Detective mode, Cat mode, Christmas mode (one ticked); Heads, Letters (one ticked, each with a small picture); Grid numbers; Sound; Language (with its flag); Glossary; Licences (`lib/screens/app_menu.dart`, 2026-12-01). No "How to play", no "What the words mean", no "Font". |
| MT-18.5 | The menu in a case | Open a Very easy case in Detective mode, place two people, three dots (after the lamp and the round arrow). Choose Cat mode, then Detective mode. Look at Christmas mode. Then open a Christmas case and look at the three modes. | Retired 2026-12-03 (docs audit): no mode in the menu (MT-39.3). Was: The same entries. The open case is told again at once as cats and back, the two people still placed. In an everyday case Christmas mode is shown greyed and cannot be chosen; in a Christmas case all three modes are greyed (a story that cannot be chosen is greyed, not hidden: owner, 2026-12-01). Until 2026-12-01 Christmas could be chosen over an everyday case and only its tick moved. **Judge whether that is what you expect.** |
| MT-18.5b | The menu in a lesson | Open a lesson; during the walkthrough look at the three dots; tap Skip and open the menu. | Retired 2026-12-03 (docs audit): no mode in the menu and no Skip (the X). Was: Greyed while the walkthrough leads. After Skip: the modes are shown greyed; the other entries work. |
| MT-18.6 | Heads | Menu, Heads. Open a hard case (hats and glasses) and place everybody. | Each person is a head inside a ring, with no letter, and the card shows the same head in the same ring. Before placing, a head of one's own has a thin dark ring (every head is drawn since late 2026-12-01, MT-22.5); once placed the ring is green or red (MT-23.7). A head on a chair or a bed is smaller and the object still shows. (Until the evening of 2026-12-01 everyday heads were shared and told apart by a thick ring of colour.) |
| MT-18.7 | Letters | Menu, Letters, same case. | Each person is a disc of their colour with their letter, on the grid and on the card; once placed the disc is green or red (MT-23.8); no head anywhere. Back to Heads restores them. The choice survives closing the app. |
| MT-18.8 | The heads | In Heads look at every kind of head: men and women with and without hat and glasses, the victims, the cats and the mice (Cat mode), the twelve of the Christmas cast. | Each is its own head drawing, whole in its ring (the head sheets have all arrived, 2026-12-01; until then the head was cut from the whole figure). **Note every head that sits badly:** off-centre in its ring, too small, a look missing or doubled. |
| MT-18.9 | A thing keeps its drawing | A wallet case and a Christmas case, in Heads and in Letters. | The wallet, the star and the others are their own drawing with no ring colour of a person and no letter, in both views. |
| MT-18.10 | The kitchen tiles | Open home cases with a Kitchen or a Bathroom, and a Christmas case with a Pantry, a Paint Room or a Bakery. | Retired 2026-12-01: the new tile floor is drawn; MT-22.15 checks it. |
| MT-18.11 | An object word | In a case tap the bold word "chair" (or "table", "rug") of a statement. Then Menu, Glossary, scroll to "Objects". | A sheet with the drawing, the name, and "Someone can be on it." or "It fills its square: nobody can be there."; for a bed also "It covers 2 squares. Someone on one of them is on it, not beside it." The page lists the objects of the story's places in alphabetical order, the Christmas ones in Christmas mode. Area names and people's names are bold and do nothing when tapped. |
| MT-18.11b | The word "in" | Tap "in" of "She was in the Kitchen." | The term "In" with a small grid: the Kitchen lit, two Garden squares crossed. Tapping "Kitchen" itself does nothing. **Judge whether so many links make it hard to select a card** (MT-17.18). |
| MT-18.12 | Long and cornered objects | Open cases until the map shows a counter or a long table (two squares), a fence or a long bench (three in a line) and a corner sofa or kitchen corner counter (hotel and home cases have them). | Each is one joined drawing over its squares (the drawings have arrived; until late 2026-12-01 a labelled shape). A person can be placed on every square of a long bench or a corner sofa and on none of a counter or fence. No object is cut off at a wall or lies in two areas. No bed, car or boat stands on a single square. |
| MT-18.13 | A statement about a long object | Find a statement "on a long bench" or "beside a counter" and one "on exactly 2 sides". | The tick appears on any square of the bench; "beside" counts every square of the object in the same area for someone who is not on it; "exactly 2 sides" can be the two arms of one cornered object. Someone **on** a long object is not beside it (GEN-047, MT-19.6). |
| MT-18.14 | One landmark | Open twenty cases, the Christmas Cabin, Workshop and Inn among them. | No area has two fireplaces, two stoves, two fir trees, two fountains or two cars. Two chairs or two trees are fine. |
| MT-18.15 | Frosty | Christmas mode: open cases until the snowman is in one. Read the titles of the six lists. | His card says "Frosty", letter F. No title says "The Frosty ..."; some say "The Icy ...". |
| MT-18.16 | Old ticks | On a phone that had ticks before this build. | The ticks are still shown but on other cases (every pack was made again). Decide whether to clear them. |

### MT-19: The rulings of the afternoon of 2026-12-01

Looks at Christmas, the larger packs, the misplaced line, beside and on. Everything here
is built and has passed its tests; none of it has been seen on a phone.

| # | What | How | Expect |
|---|---|---|---|
| MT-19.1 | A misplaced person's card | Easy case. Put the first person on a square that breaks one of their statements. Then on a wrong square that fits all of them (try squares of the right area). Then on the right square. | Wrong square: the last line of the card is a red cross and "Incorrectly placed.", and the card is **not** greyed, also after tapping another card. Wrong square with every statement ticked: "Incorrectly placed. Place on a different square that meets these criteria." Right square: the line is gone and the card steps back. **Judge:** the line says at once that a placement is wrong, which makes every case much easier; the owner asked for exactly this on 2026-12-01 (TODO 117). |
| MT-19.2 | Christmas looks on heads | Christmas mode, Hard and Expert, Heads. | Retired 2026-12-01 (evening): the looks are drawings laid on bare heads, a hat among them; MT-22.7 and MT-24.6 check them. |
| MT-19.3 | The three who always wear theirs | Christmas mode, Very easy and Easy. Find Mrs Claus, Frosty and Pebble. | Retired 2026-12-01: nobody of the cast always wears a look any more (`wears` is empty since the bare cast was drawn late that night). Below Hard nobody has a look and no statement speaks of one; MT-24.6 checks the cast. |
| MT-19.4 | Looks in Letters | Menu, Letters. The same Christmas case, then an everyday Hard case with hats and glasses, then a Very hard one. | On a lettered disc, in white like the letter (`lib/widgets/piece.dart`): a cap across the top for a hat, two small rings under it for glasses, a striped band across the bottom for a scarf; the letter is a little smaller. **Judge whether the marks can be read** on a 9 by 9 and on a 12 by 12 grid; the card always shows them larger and says them in words. |
| MT-19.5 | Christmas Expert, and the larger packs | Christmas mode, Expert: open case 1 (8x8), 35 (9x9), 57 (one liar), 79 (no touching). Detective mode: scroll Expert and Very hard to the end. | 100 cases in each list. Nine by nine has eight of the twelve of the cast (twelve since the evening of 2026-12-01; eight before, all of them on a nine by nine). The liar case says, behind a small lightbulb, "Exactly one statement is false."; the no-touch case "No two were next to each other, not even diagonally." (no "Rule:" since 2026-12-05, APP-UX-027) (it also counts what is lost; judge whether it must say so). |
| MT-19.6 | On is not beside | Find a case with someone on a bed, a car, a tractor or a long bench (Very easy has them). Read their statements; put somebody else's "beside a bed" person on the bed. | Nobody who is on a long object has a statement "beside" that same object unless another one of the kind is next to them. A person placed **on** the bed gets a cross on "was beside a bed". The glossary's "Beside" ends "Someone on a long object is on it, not beside it." |
| MT-19.7 | A lost thing without a drawing | Christmas mode: open cases named after a mitten, a candy cane, a snow globe, a stocking, a wreath or a toy train. | Retired 2026-12-01: all ten lost things are drawn and the toy drum is cut; MT-22.11 checks them. |
| MT-19.8 | Five hundred titles | Scroll the Christmas lists. | Retired 2026-12-01 (evening): six hundred titles on six lists, sixty adjectives; MT-22.12. |

### MT-20: The Language entry (added 2026-12-01, evening)

Built and tested by machine; seen on no phone. Eight languages are on the list since the
night of 2026-12-01 (two when this section was written); the same checks hold for each,
and MT-26 adds the checks per language.

| # | What | How | Expect |
|---|---|---|---|
| MT-20.1 | The entry | Case list, three dots. | After Heads, Letters, Grid numbers and Sound: a flag and "Language", then "Glossary" and "Licences". The flag is the one of the language in use. |
| MT-20.2 | The list | Tap "Language". | One line per language on offer: its flag, its own name, a tick on the one in use. **Judge the flags**: drawn as flags, not as two letters. |
| MT-20.3 | The switch | Choose English (US). Open a School case (a "Canteen" with a "bin"); one of the four Hard cases with two grids called Ground Floor and First Floor; the Tutorial tab, lesson 2; a hint on the grid; a Christmas case with a "Parlour" or a "sledge". | The list closes and every text is American at once: "Start over" on the round arrow's tooltip, "Cafeteria" on the area's tab and "trash can" in the statements, "First Floor" and "Second Floor" above the two grids, "check mark" and "red X" in lesson 2, "Parlor" and "sled" at Christmas. Nothing British is left on the same screen. |
| MT-20.4 | From inside a case | In a case, three dots, Language, the other one. | The case stays as it is (everyone stays placed); every card, the title and the names on the grid change. A notice that was on screen is gone. |
| MT-20.5 | It is kept | Close the app, open it again. | The chosen language. |
| MT-20.6 | A fresh install | Install on a phone set to American English, to British English, and to a language the game does not have (German). | English (US), English (UK), English (US). |
| MT-20.7 | Flutter's own words | Long-press the back arrow of a case. | "Back", in the language of the game (in French, Polish and the others, that language's word). |
| MT-20.8 | In a lesson | Lesson 1 while its walkthrough leads. | The three dots are greyed: the language cannot be changed until the walkthrough ends or is skipped. Judge whether that is wanted. |
| MT-20.9 | For each new language | Every tab, a large case (10 by 10), the glossary, lesson 1 to the end. | No name on an area's tab shrunk too small to read; no button or tab cut off; every letter of the language drawn (ą ę ł, ă ș ț); no English word anywhere. |


### MT-21: Enlarging the grid (added 2026-12-01, night)

Built and tested by machine; tried on no phone. Owner, 2026-12-01: "pinch to zoom and pan
around, just in case on smaller phones it can't be seen right"
(docs/features/Screens.md, last section).

| # | What | How | Expect |
|---|---|---|---|
| MT-21.1 | Nothing new at first | Open any case. Drag a finger over the grid, up, down and sideways. | The screen is as before: no button on the grid, nothing moves, nobody is placed. The cards below still scroll. |
| MT-21.2 | Pinch | Two fingers on the grid, move them apart; then together. | The grid grows under the fingers, up to about four times, and stays inside its own room: the title bar and the cards are never covered. Moving together it shrinks to its normal size and no further. Nobody is placed or lifted. **Judge the feel**: smooth, and the place under the fingers stays under them. |
| MT-21.3 | Pan | While enlarged, drag with one finger; flick. | The grid follows the finger and glides a little after a flick. It stops at its edges: no empty band inside the grid's room. Nobody is placed or lifted. |
| MT-21.4 | Taps while enlarged | Enlarged and moved, choose a card and tap a square; tap a placed person. | The person lands on the square under the finger, at once (no wait); the placed person is lifted. Try a square at each edge and the corner squares. |
| MT-21.5 | The button | While enlarged, look at the bar at the top; long-press the button; tap it. | A button with four arrows in the bar (since the fifth round of 2026-12-01; until then over the top left corner of the grid), covering no square; the tooltip "Show the whole grid"; a tap glides back to the whole grid and the button is gone. **Judge**: is it found without being told? (MT-25.11 checks the same.) |
| MT-21.6 | Solved | Enlarge, place the last person on the right square. | The grid glides back to its normal size and "Case solved" shows. |
| MT-21.7 | The next case | Enlarge, go back to the list, open another case; and "Next case" after solving. | The new case opens at its normal size. |
| MT-21.8 | Lesson lock | Tutorial tab, lesson 1. Pinch on the grid while the walkthrough is on screen, also on a lit square that waits for a tap. Then Skip, and pinch. | While a step is on screen nothing grows and the lit squares stay exactly on their squares. After Skip the grid enlarges like any case. |
| MT-21.9 | Two grids | A Hard case with two grids. Pinch between them; pan; tap a square of the second grid. | Both grids and their names grow and move as one picture; the tap lands on the square under the finger. |
| MT-21.10 | Small phone | The smallest phone at hand (or the largest font size in the phone's settings), a Very hard case of 12 by 12. | At the normal size the squares may be tiny; enlarged about two and a half times, heads, objects and area names are read with ease. Letters, walls and crosses are sharp; the drawings are the same pictures made larger (**judge** whether they stay good at four times). |
| MT-21.11 | Landscape | Turn the phone while enlarged; then pinch in landscape. | Turning shows the whole grid again. In landscape the grid enlarges inside its left part; the cards on the right still scroll. |
| MT-21.12 | The cards | While enlarged, scroll the cards, tap a card, tap "+", ask for a hint and close it. | All as before; the grid keeps its size and place, and the hint's marks are enlarged with it (MT-23.15). |

### MT-22: The rulings of the late evening of 2026-12-01

Fonts and licences, heads of one's own, the gold ring, looks in every mode, twelve at
Christmas, long objects in every room. Built and tested by machine; seen on no phone.

| # | What | How | Expect |
|---|---|---|---|
| MT-22.1 | Licences | Case list, three dots, "Licences" ("Licenses" in American English). Scroll to "Geist Pixel (font)", "Jersey 15 (font)", "Tiny5 (font)", "VT323 (font)" and open each (four since the night of 2026-12-01). | Flutter's licence page with the name of the game. Each font entry shows its copyright line and the SIL Open Font License 1.1. The packages (flutter, shared_preferences and the rest) are listed too. |
| MT-22.2 | No font to choose | Three dots, on the list and in a case. | No "Font" entry (it existed for some hours on 2026-12-01). A checked entry "Grid numbers" is there. |
| MT-22.3 | The fixed faces everywhere | Look at the case list, a case with long statements, a hint, the glossary, a lesson step, the licence page. | Text is VT323, everything bold is Jersey 15, nothing is in the phone's own font but the flags. Nothing is cut off or overflows. **Judge** in MT-23.1. |
| MT-22.4 | An older choice is forgotten | On a phone where the build of the afternoon of 2026-12-01 had "Jersey 15" or "VT323" chosen, install this build over it. | The game looks as on any other phone; nothing remembers the choice. |
| MT-22.5 | Heads of one's own | Detective mode, Heads, a Normal case. Then Cat mode. | Every suspect has a different head in a thin dark ring; in cat mode a different cat each (she-cats still wear a pink bow). Nobody shares a head. |
| MT-22.6 | The victim and the gold ring | Place the victim in a case about the victim (case 1, 5, 9 of a level); about a wallet (case 2); the mouse and the kitten in cat mode; a Christmas case. Switch to Letters. | Retired 2026-12-03 (docs audit): no victim (GEN-059), and a find drawn as itself has nothing round it (owner, 2026-12-02); the gold is checked in MT-31.2. Was: The silent piece has a thicker ring of gold between thin dark lines, on the grid and on its card: round the head, round the wallet or the star, round the black "V" disc. **Judge:** is it told at a glance on every floor; gold, or another colour or mark (TODO 122)? The eight victims have their own heads (drawn late on 2026-12-01). |
| MT-22.7 | Hat, glasses and scarf in every mode | Hard, Expert and Very hard, in Detective, Cat and Christmas mode, Heads then Letters. Find people with all three (the card title says "(hat, glasses, scarf)"). | Each look is seen on the head and marked on the lettered disc, and every statement about a look can be checked by looking. Hats are of two kinds and glasses of three, by the person's letter. On a she-cat the scarf lies over the bow (known). |
| MT-22.8 | Christmas: twelve, reindeer, boys and girls | Christmas mode, Hard and above. Find Dasher, Comet, Blitzen or Vixen; find a statement with "boys" or "girls". | A reindeer is a head like the rest of the cast (drawn late on 2026-12-01; a lettered disc before), with its looks laid on, and its card says "he" or "she" as the list says (Vixen is "she"). "Exactly 2 other girls" counts among Mrs Claus, Juniper, Pebble and Vixen and never what is lost; no Christmas statement says "men" or "women" (owner's ruling of 2026-12-01). **Judge** the names and the wording (TODO 123). |
| MT-22.9 | The hats of the cast | Christmas mode, any level. Santa, Tinsel, Juniper, Frosty, Noel. | Retired 2026-12-01 (night): nobody of the cast always wears a hat any more (`wears` is empty since the bare cast was drawn); MT-24.6 checks that a look shows only when the card says so. |
| MT-22.10 | Christmas Very hard | Christmas mode, the sixth tab. Open case 1 (10 by 10), 40 (11 by 11), 100 (12 by 12). The random button. | A hundred cases; the last have eleven of the twelve cast. The random case says it can take minutes and can be cancelled. |
| MT-22.11 | The lost things are drawn | Christmas mode: cases named after a mitten, a candy cane, a snow globe, a stocking, a wreath, a toy train. | Each is its drawing (in a gold ring while not placed); no "?" disc anywhere. No case loses a toy drum (cut, 2026-12-01) or a reindeer. |
| MT-22.12 | Six hundred titles | Scroll the six Christmas lists. | No title twice. **Judge the ten new adjectives** (Frozen, Painted, Enchanted, Dazzling, Treasured, Homemade, Splendid, Charming, Beloved, Peculiar; TODO 123), which name the Very hard cases. |
| MT-22.13 | Long objects everywhere | Very easy and Easy, a dozen cases of different places. | Most cases have one long or cornered object and several one-square ones; no small room is filled by one long object. The 27 new ones are joined drawings (wardrobe, ladder, picnic blanket, ...). **Judge:** enough variety; too much on a 4 by 4? Any object in a room where it does not belong (TODO 124). |
| MT-22.14 | Lying and standing | Find a bed, a bookcase, a fence or a long bench that stands (top to bottom), and a corner sofa or kitchen corner counter in each of its four ways. | Every way has drawings of its own (`assets/art/wide/`, e.g. `bookcase_v1`, `corner_sofa_sw1`; until late 2026-12-01 a standing or turned corner piece was the first drawing turned). Nothing is a turned copy, stretched or cut. |
| MT-22.15 | The new floors | A Kitchen or a Cafe; a Parlour, Wrapping Room or Break Room at Christmas. | Small cream and blue tiles that do not read as squares of the game; a pale carpet on which a red sack and Santa stand out. |
| MT-22.16 | "Some reeds" | A case with a Lake or a Pond that has reeds (a dark corner shape named "reeds"). | Statements say "beside some reeds", "could not see any reeds", "had no reeds in her row"; never "a reeds". |

### MT-23: The rulings of the night of 2026-12-01 (fonts, numbers, right and wrong, hints on the grid)

Built and tested by machine, looked at in pictures by the agent (`output/shots/app_round/`);
seen on no phone. Requirements APP-UX-009, APP-UX-010, APP-GAM-014, APP-GAM-015, APP-GAM-006.

| # | What | How | Expect |
|---|---|---|---|
| MT-23.1 | Fonts and sizes | The case list, a Normal case and a Very hard one, on the smallest phone at hand and on a large one. | **Judge:** is VT323 at this size as easy to read as the phone's font was; are the spaces between words right; does a bold word (Jersey 15) sit on the same line as the words round it, neither jumping nor looking a size larger. A long statement takes two lines on a small phone, not four. Titles, tabs and buttons are in the bold face. |
| MT-23.2 | Letters on the grid | Menu, Letters. Place some people. Open a hint. | The letter on a disc and on a hint's mark is a clean pixel letter (Geist Pixel), centred, readable on a 12 by 12 grid. |
| MT-23.3 | Numbers on four sides | Any case; then a 12 by 12 Very hard case; then a case with two grids. | Small numbers above, below, left and right of the grid, close to it, the same numbers on opposite sides; each grid of two has its own. On 12 by 12 "10", "11" and "12" can still be read. **Judge** size and distance. |
| MT-23.4 | The switch | Three dots, "Grid numbers", in a case. Then again. Close the app and open it. | Off: the numbers are gone at once and the grid is larger, to the full width; taps still land on the square under the finger. On: back. The choice is kept. The glossary's pictures have no numbers while it is off, except "Row and column". |
| MT-23.5 | Lessons keep their numbers | With "Grid numbers" off, open lesson 1. | The lesson's grid has its numbers. |
| MT-23.6 | A square's name | Place somebody. Read their card. Read a statement about a column. | "Cora  ·  column 2, row 3"; "She was in column 2." No letter names a column anywhere, in the lessons and the glossary too. |
| MT-23.7 | Green and red, heads | Menu, Heads. In cases with grass, water, wood, carpet, sand, tiles and (Christmas) the pale festive carpet: one person on their square, one on a wrong one. | The ring is green or red with a thin white outline, and a small badge at the lower right: a white tick on green, a white cross on red. **Judge:** green on grass, red on a red rug or carpet; the badge on a 12 by 12 grid; whether the badge hides too much of a head. |
| MT-23.8 | Green and red, letters | The same in Letters. | The whole disc is green or red with the badge; the person's own colour is seen only on the card of somebody not placed. **Judge:** is it missed that discs on the grid no longer differ by colour. |
| MT-23.9 | The card agrees | Look at the cards of the two. | The piece on each card is green or red with the same badge; the wrong one says "Incorrectly placed."; the right one is dimmed. The silent piece has its gold ring only while it is not placed. |
| MT-23.10 | No moving on after a mistake | Select somebody, tap a wrong square. Then lift them and tap their own square. | Wrong: the same person stays selected and the list does not scroll. Right: the next person is selected and their card scrolls into view. |
| MT-23.11 | Crosses | Place one person right and one wrong. | Red crosses in the row and column of the right one only; the wrong one crosses nothing out. No red ring round two people in one row. |
| MT-23.12 | A hint on the grid | Empty board, the lamp. Then Next, or the lamp again, to the end. | A bar above the cards with a sentence, "Step 1 of n", Next and a close button. Black discs with the person's letter on the squares still possible; each step takes some away (a faint struck mark for that step, gone in the next) and lights the row, column or objects it speaks of. At the last step one mark, green and a little larger, which swells and settles three times and then stands; "One square is left for ...". Nobody is placed. |
| MT-23.13 | The owner's example | A case where somebody says "beside a ..." and "in column N" (an Easy beach case). Ask for a hint about them. | Step 1: marks only round the object, which is ringed. Step 2: the column is lit and one green mark is left. |
| MT-23.14 | Ending a hint | With a hint open: tap the green mark; open another and tap somebody on the grid; another and Start again; another and the close button; another and change the mode in the menu. | Each ends the hint: the marks and the bar go. Tapping the green mark places the person, green. A new hint starts at step 1 from the board as it is. |
| MT-23.15 | Hint and zoom, two grids | Pinch a Very hard grid larger with a hint open; open a hint in a case with two grids. | The marks grow with the grid and stay on their squares. On two grids the marks are on whichever grid has the squares. |
| MT-23.16 | Why a piece is wrong: a statement | Put somebody on a square their own statement rules out. The lamp. | The square is framed in red. "X said: ... This square does not fit that statement." then "Take X off this square and place her elsewhere." The piece stays where it is. |
| MT-23.17 | Why a piece is wrong: a row or column | Place one person right; put another in their row on a square that fits what the other said. The lamp. | "A is already in this row, so B cannot be." with the row lit, then the take-off line. In a no-touch case, next to somebody: the sentence about touching. |
| MT-23.18 | Why a piece is wrong: neither | Put somebody on a square that fits everything they said and clashes with nobody, but is not theirs. The lamp. | The piece's square framed in red, no marks; "This square does not fit: other statements rule it out." and the take-off line (owner, 2026-12-11, night, TODO 130). **Judge:** it names nobody else's square. |
| MT-23.19 | A long hint | A Very hard case, half filled. The lamp, to the end. | **Judge:** how many steps are too many (up to 32 were counted; TODO 129). The bar never pushes the cards off the screen. |
| MT-23.20 | A liar case | A case with "Exactly one statement is false". The lamp. | The first step says to try each statement as the lie and which one is false; it takes no mark away. The false statement is never quoted as said. |
| MT-23.21 | Reduced motion | Turn on "Remove animations" in the phone's settings. A hint to its last step. | The green mark does not pulse. |

### MT-24: Rooms that show their thing, and objects of two sizes (2026-12-01, night)

After the packs were made again under GEN-048 and the amended GEN-046. Not run.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-24.1 | A room named after a thing | Open ten cases of different places. Read every area's name. | A Bedroom has a bed, a Garage a car, the Pines a pine tree, the Rose Garden a flower bush, the Orchard an apple tree, a Playground a swing, a slide or a seesaw. No room shows something that contradicts its name. |
| MT-24.2 | A fence round a corner, a hedge of two | Find a case with a fence or a hedge (Garden, Park, Farm). | A fence is three squares in a line or round a corner; a hedge is two or three. Each is drawn once over its squares; a corner piece is not a straight one turned. |
| MT-24.3 | The card of such an object | Tap the word "hedge" in a statement; then "fence"; then "bed". | "It covers 2 or 3 squares." for the hedge and no word of being on it (it blocks); "It covers 3 squares." for the fence; for the bed "It covers 2 squares. Someone on one of them is on it, not beside it." |
| MT-24.4 | New objects | Find a pine tree, an apple tree, a flower bush, a dune, a duck, a swim ring, a beach ball, a paint pot, a big rock. | Each has its drawing (all have arrived, 2026-12-01); its name reads right in a statement ("beside a swim ring"). |
| MT-24.5 | The hotel | A Hotel case. | Its rooms are called Suite and Attic, not Room 1 and Room 2. |
| MT-24.6 | The bare cast | Christmas mode, Heads. Find Santa, Mrs Claus and a reindeer, with and without a hat in the case. | Nobody wears what the case does not say: a hat, glasses or a scarf is on a head only when the card says so. The four reindeer are heads, not letters. |
| MT-24.7 | Saved ticks | A phone that had solved cases before this build. | Retired 2026-12-01: the same check as MT-18.16, which stays. |

### MT-25: The magnifying glass and sound (2026-12-01, the fifth round)

Not run. The sounds can only be checked once their files exist (TODO 138).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-25.1 | The glass appears | Place everybody but the last piece, all right. Do not touch the phone. | After five seconds a magnifying glass pops in over the one square left, the square showing through its lens. **Judge** the wait, the size and the pop. |
| MT-25.2 | Any touch | With the glass on: scroll the cards; then wait; then open and close the menu; then pinch. | Each takes the glass away at once; it is back five seconds after the last touch. |
| MT-25.3 | Not with a mistake | Put one of the others on a wrong square (it turns red). Wait ten seconds. | No glass. |
| MT-25.4 | The target is found | With the glass on, tap the square under it. | The last piece is placed; the glass stays a moment, pops out; the piece then pulses slowly, and "Case solved" is shown. After about a minute the pulse rests. |
| MT-25.5 | At the edge | A case whose last square is in the right column or the bottom row. | The handle turns so that it stays inside the grid; the glint stays at the upper left. |
| MT-25.6 | Two grids, zoom, a lesson | A case with two grids; a zoomed grid; a lesson while its walkthrough leads. | The glass is on the grid of its square; it is enlarged with the grid; none in the walkthrough. |
| MT-25.7 | A case that never shows it | A case with more columns than people ("2 columns stay empty"), everybody but the last placed. | No glass: the board leaves more than one square. |
| MT-25.8 | Reduced motion | "Remove animations" on. MT-25.1 and 25.4 again. | The glass simply appears and goes; the found piece has a steady gold ring. |
| MT-25.9 | Sound, once files exist | Place right, place wrong, lift, tap a blocked square, the lamp and its steps, the menu, the switches, each story, zoom, a random case, solve a case. | Each is heard once, at once, in the style of docs/Sound.md; nothing is too loud; two effects of one placement do not clash. |
| MT-25.10 | Sound off, and the phone on silent | Menu, "Sound" off: MT-25.9 again. Then on, with the phone's silent switch on (iPhone) or media volume at zero (Android). | Silent in both. Music playing in another app is not stopped by an effect. |
| MT-25.11 | The zoom button | Pinch a grid larger. | The button that shows the whole grid is in the bar at the top, not over a square; it goes when the grid is back at its size. |
| MT-25.12 | A long hint | A Very hard case, a hint of many steps. | While more than three steps are to come the bar has "Last step"; it goes straight to the last step, with its one green mark or the instruction. On a narrow phone the buttons go under "Step n of m" and never out of the card. |

### MT-26: Every language by hand (2026-12-01, night)

Not run. Once per language on the menu (English UK and US, French, Polish, Portuguese
Brazil and Portugal, Romanian, Spanish), on the owner's phone and, for one of them, on
a narrow phone (360 points or less). Best done by a native reader with the review file
of that language beside them (`output/translation/review_<code>.md`).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-26.1 | Switch | Menu, Language, choose it. | Everything on screen changes at once, the list too; nothing is left in English but what the language keeps on purpose. |
| MT-26.2 | Play a case | Open an Easy case and solve it; place someone wrong on the way. | Statements read naturally; the card of the wrong piece agrees with it (or says a neutral line); the solved line reads right. |
| MT-26.3 | Read a hint | In a Hard case, the lamp; step through to the end, and "Last step". | Every step a whole sentence; the buttons are inside the card, whole words, not cut. |
| MT-26.4 | The glossary | Menu, Glossary; scroll to the objects. | Objects in the order of that alphabet (an accented first letter among its plain one); each card's "it" agrees with the object. |
| MT-26.5 | Lesson 1 | Tutorial tab, lesson 1, the walkthrough to its end. | The buttons whole and inside the card; the texts fit. |
| MT-26.6 | The cats and Christmas | Switch to the cats, open a Hard case; then Christmas, a Hard case. | Cats are cats, males and females (no man, woman, person); with the mouse, "exactly 2" without calling them cats; at Christmas characters, boys and girls (Polish: "pan/pani", "postać", TODO 145). The list line counts cats or characters. |
| MT-26.7 | A ship and a forest | A case on the ship and one in the forest with a "Cabin". | Each named as that place says it (a ship's cabin, a forest hut). |
| MT-26.8 | A long title | The case with the longest title of the language (`output/shots/layer/<code>/34_case_longest_title.png` shows which). | The title on two lines, whole, the icons of the bar where they always are. |


### MT-27: The screens in pixel art (2026-12-01, night)

Not run. On the owner's phone, then on a narrow phone (360 points or less), in English
and in one long language (French or Polish). APP-UX-012. The pixel interface is light
only: with the phone in dark mode the game must look exactly the same.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-27.1 | Reading on paper | The case list, a case, the glossary, in daylight and dimmed. | Every text reads on the paper and on the cards; the grey subtitle of a list row is not too pale; nothing has a seam where the paper repeats. |
| MT-27.2 | The bar | Every screen. | The wooden bar fills the top behind the status icons, which are light; the title and the icons are cream and sharp; the back arrow is the drawn one, also on the Licences page. |
| MT-27.3 | Tabs | The case list; swipe across all tabs; Christmas mode. | The tab on show is the pale one; the others tan; no tab label is cut. |
| MT-27.4 | Buttons | "Generate a random case", Next in a hint, Next in a lesson, Next case. | The button goes darker while pressed and its label moves a little; a disabled one (while a case is made) is faded; every one is easy to hit. |
| MT-27.5 | Cards | Select, place right, place wrong. | Selected: red frame; placed right: grey and stepped back but readable; placed wrong: the warning sign before "Incorrectly placed."; the "+" is easy to hit. |
| MT-27.6 | Marks | A card with open, met and broken statements. | The empty ring is visible at a glance; tick and cross are clear. |
| MT-27.7 | The solved flourish | Solve a case; then with the phone's "remove animations" on, solve another. | The stamp lands with the case's words inside its frame, the stars burst once and stop; with animations off the stamp is simply there and nothing bursts; "Next case" can be reached without scrolling on the phone (since 2026-12-01 evening the card has that one button, MT-31.7). |
| MT-27.8 | The glass | Wait five seconds on the last square; place the piece. | The drawn magnifier over the square; nothing of the piece sticks out under its rim. |
| MT-27.9 | Dark mode | Switch the phone to dark mode and open the game. | Unchanged: paper and panels stay light. |
| MT-27.10 | Screen reader | TalkBack on: the bar's buttons, a statement's mark, a solved row. | Each says its name (Hint, Start again, Menu, Back; fits / does not fit; Solved). |

### MT-28: Start again asks first, and "Generate another" (2026-12-01, late)

Not run. The owner's rulings of late 2026-12-01 (APP-GAM-005; GEN-037). In English and
in one other language.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-28.1 | No question (since 2026-12-02) | Open a case, place one person, tap the round arrow. | The board clears at once: no card, the button sound, the first person selected. |
| MT-28.2 | Undo | Then tap the undo arrow. | Every piece and cross is back where it was. |
| MT-28.3 | (retired 2026-12-02) | The card's "Clear" button. | Gone with the card (owner: "No question, Undo is enough"). |
| MT-28.4 | Nothing to lose | On an empty board tap the round arrow. | No card; nothing changes. |
| MT-28.5 | Lesson 2 | Play lesson 2 to its "Start again" step and tap the arrow. Then skip the walkthrough of a lesson, place someone, tap it. | In the step the board clears at once, no card, and the lesson goes on; after the walkthrough it clears at once as in a case. |
| MT-28.6 | Generate another | Generate a random case (Easy), solve it. Then at Christmas, a random Christmas case, solve it. | A button "Generate another" across the card (no "Next case"; no "Back to the list" since 2026-12-01 evening). It makes another case of the same level and story, which opens in place of the solved one; Back goes to the list. |
| MT-28.7 | Waiting and Cancel | A random Very hard case, solved; tap "Generate another", then Cancel. | The button says it is making a case (a few minutes on Very hard) and a Cancel shows under it; Cancel brings the button back, no message. |

### MT-29: Ticks among the placed, and two drawings of a kind (2026-12-01, late)

Not run. The owner's rulings of late 2026-12-01 (GEN-036 rewritten; APP-UX-013).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-29.1 | The only one | Find a statement "the only person who was beside a chair" (or "on", "in"). Place its speaker on a square that fits, nobody else placed. Then place another person beside a chair; then lift them. | A tick at once; a cross when the other is placed beside a chair; the tick again when they are lifted. |
| MT-29.2 | Alone, others, counts | A statement "alone", one "with 1 other", and a general count ("Exactly 2 people were..."). Place people one by one. | "Alone" ticked while nobody else placed shares the area; "1 other" an empty ring until one other is there, then a tick, a cross with a second; a count ticked when reached and crossed when passed. A general statement shows an empty ring on an empty board. |
| MT-29.3 | Someone named | "He was in a row below Cora." Place the speaker first, Cora not placed. | An empty ring until Cora is placed; then a tick or a cross. |
| MT-29.4 | The silent piece's line | Place the find and one person in the same area, then a second. | A tick with one, a cross with two. |
| MT-29.5 | **Judge** | Play a whole Normal case watching the checklist. | Whether a tick that later turns into a cross feels fair or misleading. The owner chose it on 2026-12-01; this is the check that it reads well. |
| MT-29.6 | Two drawings, long objects | A case with two beds (or sofas, tables) lying the same way in one room, and two touching across a wall if one can be found. | The two look different (variant 1 and 2); the same drawings on every visit. |
| MT-29.7 | Two drawings, one square | The farm case with two hay bales. | Today the same drawing twice (only one drawn); once `objects/hay_bale_2.png` is cut, two different drawings. The glossary always shows the first. |

### MT-30: Sound heard at media volume with the phone on vibrate (2026-12-01, evening)

Not run. The owner heard nothing "even at full volume"; the game now plays on the media
stream on Android and as ambient sound on iOS (APP-UX-011, docs/Sound.md).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-30.1 | **Sound heard at media volume with the phone on vibrate** | Phone on vibrate (ringer off), media volume at about half. Open a case; tap a person's card, place right, place wrong, lift, open the hint. | Every effect is heard, the first time too, at the media volume; the volume keys change it while playing. |
| MT-30.2 | Silent switch off in the menu | Menu, untick "Sound"; play a little; tick it again. | Silent while off; heard again at once. |
| MT-30.3 | Music goes on | Play music in another app, then open a case and place a few people. | The music keeps playing; the effects sound over it. |
| MT-30.4 | iPhone silent switch | On an iPhone, the ring/silent switch on silent; play. Then off. | Silent on silent; heard with the switch on ring. |
| MT-30.5 | Many effects | Play a whole case quickly, with the hint and the glass. | No effect is lost or late; nothing stutters; no error in `adb logcat`. |

### MT-31: Faces whole, letters centred, black crosses (2026-12-01, evening)

Not run. The owner's reports `input/problem29`..`31` (APP-GAM-015 amended, APP-UX-014,
APP-UX-010).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-31.1 | Faces whole | Heads view, each story. Look at the cards and place a few people right and one wrong. | No disc, no circle, no white ground: the head itself. Placed right, a thin green edge hugs the head with white outside it; wrong, red, with a small cross at its lower right. No tick anywhere. |
| MT-31.2 | The silent piece | A case about the ruby, one about a wallet, a cat case (mouse, fish), a Christmas case; heads, then letters. | Waiting (on its card): the mouse's head and every silent lettered disc have the gold edge; the ruby, the wallet, the fish and the star drawn as themselves have nothing round them. Placed: no edge on any (owner, 2026-12-02 and 2026-12-03; rewritten by the docs audit of 2026-12-03, which kept the row). |
| MT-31.3 | On every floor | Place pieces on grass, water, carpet, wood, snow. | The green and the red edges read on each; a cat's whiskers do not make the edge a box. |
| MT-31.4 | Letters | Letters view. | The letters on the cards are white on black discs; a placed disc green or red; each disc in the middle of its square and each letter in the middle of its disc (A, I, M, W, ?). |
| MT-31.5 | Crosses | Place people. | The crosses on squares nobody can use are black, the black of the walls and the border. |
| MT-31.6 | Numbers | A 6 by 6 case and a Very hard 12 by 12. | The numbers over, under, left and right of the grid are all the same distance from its border; those under it no longer touch it. |
| MT-31.7 | Solved card | Solve a case; then a random case. | One button "Next case" across the whole card, no "Back to the list" (the back arrow leaves); for a random case "Generate another" across the card, and while it makes a case a Cancel under it. |

### MT-32: The player's own crosses (2026-12-01, evening)

Not run. APP-GAM-017.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-32.1 | Long press | Hold a finger on an empty square about half a second. | A thin black cross appears on it; a quick tap never makes one and still places at once. |
| MT-32.2 | Off again | Hold the same square again. | The cross goes. |
| MT-32.3 | Not a wall | Cross a square, then place the selected person on it. | The person is placed; the cross is gone. |
| MT-32.4 | Told apart | Cross a few squares, then place people so the game crosses others. | The player's crosses are thinner and wider than the game's; a square the game crosses shows the game's. Judge: enough, or a pencil grey? |
| MT-32.5 | Start again | Cross squares, place someone, Start again, Clear. | The crosses go with the pieces. |
| MT-32.6 | Not kept | Cross squares, go back to the list, open the case again. | The board is empty and uncrossed, as the pieces are (TODO 165). |

### MT-33: The find as a letter, the lightbulb, the object card (2026-12-01, evening)

Not run. Problem 32 and two rulings of the same evening.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-33.1 | The find in each view | Each story (the ruby, a wallet; the mouse, a kitten; a Christmas case), letters view then faces view; look at the card and place the find. | Letters: the find is a black disc with its letter in a gold ring while it waits (`V`; `?` at Christmas). Faces: a thing's drawing whole with nothing round it, the mouse's head with a gold edge while it waits. Placed: no edge; on a wrong square a small red X in the corner (2026-12-03). |
| MT-33.2 | The lightbulb on the cards | A card with more statements to give. | A lightbulb where the "+" was; it adds one statement; TalkBack says the same as before. |
| MT-33.3 | The object card | Glossary, a bed (and a sofa, a long bench). | "Someone on one of its squares is "on" the bed, not "beside" it." with each object's own name (shorter since 2026-12-09, R41). |

### MT-34: The lessons round (2026-12-02)

Not run. The owner's rulings of 2026-12-02 on the lessons (APP-GAM-008).

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-34.1 | One card at the end | Play lessons 1, 4 and 8 to the end. | When the last piece goes on, the lesson card goes; the solved card shows the stamp, the sentence, then (lessons 4 and 8) "A tip for later" and its text, then one "Next lesson" across the card, all seen without scrolling on the phone. |
| MT-34.2 | The card and the barrel | Lesson 4, step 2. | The barrel and the square above it are lit and both seen; the card lies under them. |
| MT-34.3 | No card over a lit place | Walk every lesson once on the phone. | No card ever lies on a lit square, card or button. On a small phone, in lesson 2's "The marks", the card's text may scroll (a bar at its right shows it). |
| MT-34.4 | Back asks | In a lesson after the first Next, press the phone's Back. Then Stay; then Skip and the bar's arrow; then Leave. | "Leave the lesson? You will start it again from the beginning." with Stay and Leave; Stay keeps the step; Leave goes to the list; opening the lesson again starts at 1. On the first step, and after solving, Back leaves at once. |
| MT-34.5 | A missed tap | On a step that says "Your move", tap another square, then the dimmed list. | The lit square glows gold and the card shakes once, no words; the step still waits. With "Remove animations" on in Android's settings: nothing moves, the outline only thickens for a moment. |
| MT-34.6 | Lesson 9 | Steps 7 and 8. | "Three chairs are left, in the Lobby, the Bar and the Garden; exactly two of them were used." and "Not Anna: Anna's statement allows no other man with Anna, and the victim is a man." With the cats: "male", "the mouse". |
| MT-34.7 | Lesson 11 | Step "Where Ava was". | Only column 2, row 3 is lit. |
| MT-34.8 | Other languages | Repeat 34.1, 34.4 and 34.6 in French and Polish. | The texts read whole; the question fits its card. |

### MT-35: The play round (2026-12-02)

Not run. The play-screen agent's round.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-35.1 | Cases made ahead | Play a minute, then Generate on each tab; background the app while a Very hard case is being made, return. | Each opens at once; the case being made carries on. |
| MT-35.2 | Tabs on a big grid | A 12x12 case. | Tab names readable, every tab see-through (since 2026-12-02), no door, window or head hidden by a tab. |
| MT-35.3 | Wrong square | Wrong placements, in each mode. | Each card's line names a reason. |


### MT-36: The look of each mode (2026-12-02)

Not run. APP-UX-015; pictures in `output/shots/themes/`.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-36.1 | Christmas | Menu, Christmas mode; the list; a case; a hint; solve it. | Pale-blue snowy paper; snow, fairy lights and a holly sprig on a band above the title; holly on the hint note's top corners, snow on the solved card's. Nothing covers the grid, a statement or a button; the phone's clock and battery stay readable over the wood. Cosy, not cluttered? |
| MT-36.2 | Cats | The same in cat mode. | Cream paper with faint paw prints; ginger number discs; a ginger tail on the hint note, paw prints on the solved card; the bar as in Detective. |
| MT-36.3 | Detective | The same in Detective mode. | As before the looks: no ornament, the paper and the ink of before. |
| MT-36.4 | Switching | Switch the mode on the menu of the list, both ways. | The look changes at once, no flash of the other mode. |
| MT-36.5 | Reading | Read the list rows and the cards in each mode, in daylight. | Every line reads easily on its paper. |

### MT-37: Hint walks that show what they use (2026-12-02)

Not run. APP-GAM-006, GEN-052; pictures in `output/shots/hint_order/`.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-37.1 | Nothing unseen | Hint on "The Secret Suite" (normal-082) from the empty board, and on a hard and a very hard case after a few placements; read every step. | Each step can be checked from the marks on the grid and what the bar said before; nobody's marks change without a step. |
| MT-37.2 | Dead end | A very hard case until a step begins "If ... were on ...". | It names the square and what goes wrong; the person's or line's marks are shown. |
| MT-37.3 | Group | A hard case until a step names a few people and their rows or columns. | The lines named are lit. |
| MT-37.4 | Wrong square | Put someone on a square that fits their statements but is wrong; read the card and the hint. | The hint tells only steps that lead to that square; a broken statement about others gives "that breaks her statement". |
| MT-37.5 | Lesson 2 | Lesson 2 on a small phone. | "The marks" and "Place {C}" do not scroll. |

### MT-38: The play screen round (2026-12-02)

Not run. APP-GAM-005, APP-GAM-017, APP-UX-008, APP-UX-012, APP-UX-014; pictures in
`output/shots/play_screen/`.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-38.1 | Drag crosses | Hold a finger on an empty square until a cross appears, then drag along a row and down a column; lift. | Every empty square passed gets a thin cross; squares with a piece or an object nobody stands on are passed over; nothing moves or zooms. |
| MT-38.2 | Drag erases | Hold on a square with your cross and drag over other crosses. | The first cross goes and every cross passed goes; empty squares stay empty. |
| MT-38.3 | Taps | Tap squares quickly between drags. | A tap places or lifts at once, never crosses. |
| MT-38.4 | Undo | Place three people, drag a row of crosses, lift one person; press the undo arrow five times. | The lift comes back, the whole row of crosses goes in one press, then the people go one by one; the arrow turns faint when nothing is left. |
| MT-38.5 | Undo Start again | Place people and crosses, tap Start again (no question since 2026-12-02), then undo. | The board clears at once; one undo brings the board, the crosses and the selected card back. |
| MT-38.6 | The bar | Open a case with a long title on the smallest phone. | Back, round arrow, the title (two lines at most), undo, lamp, three dots; nothing cut, each easy to hit. |
| MT-38.7 | Tabs | A farm case (Yard, Pond, House, Orchard, Field, Barn). | Every tab see-through; each name readable on pale and dark floors. |
| MT-38.8 | Necklace | A case whose find is the necklace: look at its card, place it right, then wrong. | No pale or blotchy ground round the pearls; a thin green, then red edge and the cross. |
| MT-38.9 | Solved card | Solve a small case in cat mode with the list scrolled to the end. | No statement card sits half hidden under the solved card. |

### MT-39: The three doors (2026-12-02; APP-UX-017)

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-39.1 | Main page | Start the app. | "Ruby Detective Sudoku" on the bar, the menu, three big doors: Detective (plain), Cats (paw paper, the peeking cat), Christmas (snow, lights, pale blue paper), each with three heads. |
| MT-39.2 | A door | Tap each door, then the back arrow. | Its own list in its look: its name on the bar, Tutorial and the levels, the random button; back to the main page. |
| MT-39.3 | No mode in the menu | Open the menu on the main page, a list and a case. | Heads, Letters, Grid numbers, Sound, Vibration (since 2026-12-03), Language, Glossary, Licences; no mode. |
| MT-39.4 | Ticks per door | Solve a Very easy case behind Cats; open the same tab behind Detective. | Ticked behind Cats only. |
| MT-39.5 | Lessons shared | Solve lesson 1 behind Christmas; open the Tutorial tab of the other doors. | Lesson 1 ticked behind all three. |
| MT-39.6 | Update keeps progress | Install over the build before the doors, with ticks made. | Lessons, Christmas and everyday ticks are where they were; everyday ticks behind both Detective and Cats. |
| MT-39.7 | The name | Look at the launcher. | The app is called "Ruby Detective Sudoku" (it may be cut short under the icon). |

### MT-40: The tutorial's strip and the placement pulse (2026-12-03; APP-GAM-008, APP-GAM-015)

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-40.1 | The strip | Open lesson 2 in Romanian; go through its steps. | The step's title, count and X in a strip under the top bar, its text, then Previous and Next; the map as large as without the strip; on each step what is lit is seen whole below the strip (problem 40's tick on Adam's card, problem 43's map). |
| MT-40.2 | Your move | Reach a step that waits (lesson 3, "Pune-l pe Bruno"). | Next reads "Acum tu" and is greyed; the move moves the step on. |
| MT-40.3 | Previous | After a move, tap Previous. | The step before, with the piece taken off; the same move again goes on. Previous is greyed on step 1. |
| MT-40.4 | Close and reopen | Tap the X on step 1; then on a later step, move a piece, tap the X, move another. | "Start tutorial" at the bottom, then "Continuă tutorialul" / "Resume tutorial": it reopens at that step with the board of that step. Gone once the lesson is solved. |
| MT-40.5 | No random on Tutorial | Open the Tutorial tab, then Very easy. | No "Generate a random case" under the lessons; it is under Very easy and every level. |
| MT-40.6 | Pulse | In a case, place a person on the right square, then one on a wrong square. | Right: the piece swells twice, then the list scrolls to the next card. Wrong: one swell, nothing scrolls. With the phone's "Remove animations": no swell, the list jumps. |

### MT-41: The bravo round on a phone (2026-12-13; APP-UX-040 to APP-UX-042, APP-GAM-012, APP-GAM-019, APP-UX-038)

Written 2026-12-13 by the docs sync of stage 4, from what was built on 2026-12-12 and 13 and
not yet seen on a phone (TODO 268). Expected results are the requirements' words.

| Id | What | Steps | Expected |
|---|---|---|---|
| MT-41.1 | Five doors | Open the game. | Recent first, then Detective, Cats and Christmas, the Book door last; the page scrolls to the last. |
| MT-41.2 | Recent | Place one piece in a Detective case and one in a Christmas case; open Recent. | Both cases, newest first, each opening in its own mode; an opened lesson is not listed. |
| MT-41.3 | The filter | In a mode's level tab tap the funnel; pick one location and one size; close. | Only those cases listed, a dot on the funnel; Clear lists all again; the choice is kept for that mode after a restart. |
| MT-41.4 | Hide grids | In the filter turn "Hide grids" off. | A small board beside each case's name, a solved case's board solved. |
| MT-41.5 | The Book page's filter | Open the Book door's page, then its filter. | Book, Edition, Difficulty and Location chips; the printed cases listed by them. |
| MT-41.6 | Resume | Place two pieces and a cross, select a third person, go back to the list, close the app, reopen the case. | The pieces, the cross, the selection and Undo as they were, with no message; Start again or a solve forgets it. |
| MT-41.7 | The next person | Place people until somebody waiting has one square left on the board. | That person is selected after the placement. |
| MT-41.8 | Critters | Open an outdoor case with motion on; wait a minute; tap a critter; place a piece on a critter's square. | A critter now and then, never on an object or just above one; a tap makes it hop with a chirp (silent with Sound off); a placed piece makes it run off. None with the phone's reduced motion. |
| MT-41.9 | The PixelLab art | Open a case of each mode. | The drawings read at a glance; a sofa at the top of a room is drawn over the wall at its back; no table shows the same top twice. **Judge** the art. |
