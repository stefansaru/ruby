# APP-GAM-006 — Hints on the Grid

**Tags:** Gameplay, Hints
**Status:** 🟡 Built, copy proposed, not yet judged by the owner on a phone (rewritten 2026-12-01; until then "Hint Ladder", see docs/History.md)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A hint is told **on the game's own grid**, one reason at a time. There is no hint page.

The lamp starts a walk about the next person the logic can place from the board as it stands. Every square where that person could still be carries a small mark with their letter. Each step gives one reason, as a sentence in a bar above the cards, and takes away the marks that reason rules out:

1. first the person's **own statements** that speak of a square by itself, in the order of their card ("She was beside a boat" leaves the marks round the boat; "She was in column 2" leaves those in that column), leaving out one whose squares the taken rows and columns and the other told statements take anyway (owner, 2026-12-10, TODO 305: the fewest steps; `test/engine/hint_walk_test.dart` checks both ways);
2. then the rows and columns of the people already placed;
3. then whatever else the solver needed, its own steps replayed: those that rule out the person's squares left, and before each, the steps that ruled out what it rests on, and so on back; nothing else.

**The walk uses nothing it has not shown** (owner, 2026-12-02; [GEN-052](../../gen/GEN-052.md)): every step follows from the board, the case's rules, the one statement or rule it cites, and only what earlier steps of the same walk (and its opening marks) have shown. A step that uses another person's possible squares comes after the steps that narrowed them; the marks a step shows for another person are what the walk has shown of them; a step takes away only what follows from what was shown. A dead end says what goes wrong ("If **Anna** were on **column 4, row 1**, **Ben** would have no square left, so **Anna** cannot be there."); a group of people who fill some lines is named, with the lines ("**Ben**, **Cora** and the **wallet** fill **rows 4, 5 and 6**, so nobody else can be there.", the owner's simpler form). The walk stays as short as that allows: a step is told only when something it takes away is needed, and a statement that nothing told in between needs is told once, where it is last needed.

**One step per statement** (owner, 2026-12-01): a step takes away the squares of everyone the statement rules out, all at once, each as a small struck mark with that person's letter; a sentence is never shown in two steps in a row. A step that speaks of a line, an area or a square **lights it**: a row or column it names as a band, a crossing square or the square of a placed person as a lit square, an area with its outline, the objects it names ringed. Every sentence shown is true of what is drawn: "every square left for Cora is in one line" is said only when they are in one line, and names it; when they only cross, the step names the squares it rules out ("Wherever **Cora** goes, she shares a row or a column with **column 4, row 2**. So nobody else can be there.", the owner's sentence of 2026-12-08, input/4; "...in the same row or column as **column 4, row 2**" until then). A step that rests on others having left a row or column ("Row 1 must hold someone, and only Bea can still be there") is told after the steps that took each of them out of it: every step that took any of their squares in that line, not only the last one (2026-12-02).

A step that would remove nothing is not told. The marks are **black while more than one square is left and green when one is left**. Nothing is placed for the player: they tap the green mark themselves.

The lamp again, or "Next", shows the next step. The bar is laid out as the owner asked (2026-12-01): "Step n of m" on top; the sentence with "Last step" (on a long walk) and Close beside it; **Previous** and Next under it. Previous goes back one step with the marks exactly as they were; it is off on the first step, and Next is not there on the last. Placing or lifting anybody, starting again or leaving ends the walk; asking again starts a new one from the new board.

If a piece stands on a wrong square the hint is about that piece: it says **why** it is wrong (a statement of theirs the square breaks, quoted; or the row or column of somebody placed right, or the no-touch rule; or, when the square fits their own statements, only "This square does not fit: other statements rule it out."), and always ends "Take **Cora** off this square and place her elsewhere." *Why the last reason says no more* (owner, 2026-12-11, night, batch 1, TODO 130: "a hint about a wrong placement says only that other statements rule the square out, never another person's square"): from 2026-12-02 it walked the solver's steps that rule the square out, opened from 2026-12-09 by "This square breaks none of **Cora**'s statements; here is why it is still wrong:" (R11 a, campaign D F08), and a step of that walk could say where somebody not yet placed stands: a hint about one piece gave away another's square (docs/History.md). The find makes no statements and gets the same line. A square in a room a rule of the case keeps them out of (GEN-071) is told that rule instead ("Reindeer stay only in the Yard."), which names nobody's square.

**In a liar case the liar is named at the last step** (owner, 2026-12-09, R10 b): the walk first tells what needs no lie (the solver's steps with the false statement held back, `solveLieLast`), then says which statement must be false ("Exactly one statement is false: try each one as the lie. The false statement is **Cora**'s: ..."), with the step that rests on it, or, when none does, as the walk's last step. *Why:* the first hint named the liar at step 1 with no reason, giving the case's key away (campaign F F08). Until then the liar's step opened every walk of a liar case (docs/History.md).

**Consecutive uses of one statement are one step** (owner, 2026-12-09, R13 a): a statement told again later in the same walk is told once, with its earlier use, when what the later use takes away rests on nothing told in between (and the other way, at the later place, when nothing told in between rests on the earlier use, 2026-12-02). *Why:* christmas-expert-039 told "Mrs Claus: She was exactly 1 row below Santa." three times in one hint of 14 steps, and the steps could not be told apart in words (campaign C F08, F F09). Uses that the steps between need stay apart: telling them together would use what the walk has not shown (GEN-052).

**Each step names its technique and shows why** (owner, 2026-12-11, night, batch 9: item 25 "all as proposed" on docs/features/Hints.md, "Proposed (2026-12-10, night)"; built 2026-12-12): a small label right of "Step n of m" names the way of thinking a step of the solver is (Statement, One square left, Last in the line, One free square, Every square in one line, Two people together, Shared rows, Counting, Try it and see, One statement is false; not on the person's own statements), and a tap on it opens that technique's glossary card (ten cards, every language). A counting step about one area shows its count on the area's tab ("2 of 2": the people there for certain of the number the statement or rule names); a group step draws its people's marks in their own colour; a dead end that leaves somebody with no square draws the squares the supposition took from them, struck with their letter, six at most, the sentence ending in "…" beyond. **A long press on a person's card** shows every square they can still be on from the board's first reading (their own statements, the rules, the people placed right), as the walk's marks, with "**Cora** can still be on these squares." and a Close; nothing is placed or explained.

The walk decides nothing by itself: every mark it removes is ruled out by a statement's own truth test or by a step of the logic solver (GEN-026). Hints are free: no price, no balance, no limit (2026-11-25).

## Why
Owner, 2026-12-01, with screenshots `input/problem15` to `problem18`: "the hint should progressively show on the map depending on which character is next to be placed, the remaining places where that character can be, by gradually removing from the available options, using respective justifications. In the case of Cora [...] I think we should first indicate the tiles around the boat, and then highlight the column B, leaving only the single tile for Cora" / "we should simply show the grid around the boat, with letters 'C' indicating that there is a possibility to be beside the boat in the given square. The letter 'C' should have black background if it's more than one option." / "In case of a wrongly placed character, we should tell in the hint why the character is wrongly placed. We should then state remove it from that tile and place the character elsewhere". Ruled by question: on the game's own grid; when one square is left its mark turns green and the player taps it.

Owner, 2026-12-01, with `input/problem24` to `problem29`: "steps 2 and 3 show the same sentence" (one statement told once per person) ruled "one step per statement: a step removes the squares for everyone that statement rules out, all at once, each mark with its letter"; "Every square left for Cora is in one line" with no line visible (and the two squares only crossed) ruled "highlight it", for every sentence that speaks of a line, area or square; "the walk needs a Previous button", with the layout above. The owner took "The Wrong Parasol" for a case that needs a guess: it does not (the logic solver finishes it; the walk had left out the step about the victim in column 5 that "only Bea can still be in row 1" rests on).

Owner, 2026-12-02, on the campaign sweep (`output/campaign_2026-12-02/sweep_report.md`, TODO 184 to 186): "address first the two, ensure it is specified in the requirements what is expected, then implement fix, and test it too. Please also check the smaller ones, and do the same to them too." The sweep had found 1296 walks in 330 cases with a step resting on a fact never shown and 1569 walks in 455 cases resting on another person's marks never explained.

## Acceptance Criteria
- [x] Every step follows from what the walk has shown (GEN-052): 0 leaps over the campaign sweep's 47,248 walks (2026-12-02), a sample in the normal suite (`test/engine/hint_honest_test.dart`)
- [x] A dead end names its contradiction; a group step names the group and its lines (2026-12-02)
- [x] The owner approves the dead-end sentence, "that breaks her statement about **Bea**" and the group sentence in his simpler form (2026-12-02); never "dead end" in a player's sentence
- [ ] "its area" (2026-12-02; "the victim's area" is gone with the victim, GEN-059) approved
- [x] The walk of every hint of every shipped case and lesson only removes squares, removes none the person could be on, and ends on the square of the solution (`test/engine/hint_walk_test.dart`)
- [x] Own statements come first, in card order
- [x] A wrong placement gets a reason of one of the three kinds and the closing instruction
- [x] A walk after a bare "Wrong square." opens with "This square breaks none of ...'s statements" (R11 a, 2026-12-09; `test/engine/hint_walk_test.dart`)
- [x] A liar case names its liar at the last step of every walk, never before (R10 b, 2026-12-09; `test/engine/hardening_test.dart`, `test/engine/hint_walk_test.dart`)
- [x] Consecutive uses of one statement merged where honest (R13 a, 2026-12-09): walks of the packs that tell a statement twice, 434 of 12,720 before, 295 after, packs of 2026-12-09 (`test/engine/hint_walk_test.dart`)
- [x] Marks: one per square left, black, and green when one is left (`test/screens/hint_bar_test.dart`)
- [x] The bar has the sentence, "Step n of m", Next and Close; a placement ends the walk
- [x] One step per statement, everyone's struck marks with their letters; never the same sentence twice in a row, over every walk of every shipped case and from sampled boards (`test/engine/hint_walk_test.dart`, `test/engine/hint_reach_test.dart`, 2026-12-01)
- [x] Lines, crossing squares, placed squares, areas lit; a crossing step says the truth (`test/engine/hint_reach_test.dart`)
- [x] A row or column only one person can still be in is told after the steps that took the others out of it ("The Wrong Parasol", `test/engine/hint_reach_test.dart`)
- [x] Previous, with the marks as they were; the layout of the bar (`test/screens/hint_bar_test.dart`)
- [x] The owner approves the new sentences of the crossing step and the word "Previous" (2026-12-01; approved as written 2026-12-02)
- [x] Nothing is placed by a hint
- [ ] The owner approves the sentences (TODO 128) and judges the walk on a phone (TODO 127)
- [x] The name of the technique in a step, with its glossary card; the count on a counting step's tab, a group in its colours, a dead end's chain; a long press on a card shows the person's squares (batch 9, built 2026-12-12; `test/screens/hint_pictures_test.dart`, `test/engine/hint_pictures_test.dart`)
- [ ] The owner judges the labels, the count, the colours, the chain and the long press on a phone, and approves their copy

## Implementation
`hintWalk` in `lib/engine/hint_story.dart` builds a `HintWalk` from `CaseSession.hint` (`lib/engine/session.dart`); the sentences are members of `Wording` (`lib/engine/lang/en/en_story.dart`). `CaseGrid.marks` in `lib/widgets/case_grid.dart` draws the marks and what a step lights; `_hintBar` in `lib/screens/case_screen.dart` is the bar. Lesson 2 teaches it (`Act.hint`, `Act.hintNext`).

## Related Tests
`test/engine/hint_walk_test.dart`, `test/engine/hint_reach_test.dart`, `test/screens/hint_bar_test.dart`, `test/screens/lesson_test.dart`, `test/lang/walk_test.dart`, `test/engine/hint_pictures_test.dart`, `test/screens/hint_pictures_test.dart`.

## Related Requirements
- [APP-GAM-007](../../app_requirements/gam/APP-GAM-007.md) — Hint Economy: One Coin Balance (retired 2026-11-25)
- [APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md) — Right or Wrong Is Shown at Once
- [APP-QAL-004](../../app_requirements/qal/APP-QAL-004.md) — A Hint Arrives Quickly

## Related Docs
- [Hints.md](../../../features/Hints.md)
- [Techniques.md](../../../Techniques.md)
