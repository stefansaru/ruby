# Store Listing — draft

**Draft 4, 2026-12-08: lost and found.** The owner ruled on 2026-12-07 (problems 109 and
110; GEN-059, GEN-060) that nothing in the game is stolen: Detective mode says "lost"
and "found" ("This shifts the game perspective over on a more positive side."). The
lines that spoke of a theft were proposed here before and after; **the owner approved
the proposed lines on 2026-12-08** ("we can approve the new store and reel lines", TODO
263) and they are in place below: the headline, the body's last sentence, the help line,
the three stories, a search phrase and a keyword. The draft 3 lines are in
docs/History.md (2026-12-08). Short description A was approved anew the same day
(owner: "New A").

**Draft 3, 2026-12-02 (draft 2: 2026-12-01, draft 1: 2026-11-24). Not for publishing.**
Draft 3 told the story the owner ruled on 2026-12-02: no murder and no victim anywhere,
a thing was stolen and the one person alone with it was the thief (GEN-059, GEN-060);
since draft 4 (2026-12-08) the thing is lost and that person found it. The
working name is "Ruby Detective Sudoku". *Why:* the owner, 2026-12-02: "no murder
keyword anywhere, this would help the rating, and make the book more child friendly".
The rows marked *approved* are the owner's copy of 2026-12-02; the rest follow the
ruby spec's proposals, which the owner took over unchanged.
A playable draft exists, with its art
in the game since 2026-12-01; nothing is releasable yet (no final name: TODO 49). The app
is paid once on Google Play (owner, 2026-12-07; USD 3.49).
Each block below is tagged with what must exist before it may be used; before
release, delete every sentence whose feature did not ship
([PROC-REL-002](../requirements/process_requirements/PROC-REL-002.md)).
Player-facing copy is the owner's to approve
([PROC-CNT-003](../requirements/process_requirements/PROC-CNT-003.md)).

## Title (30 characters max)

- Working name: **Ruby Detective Sudoku** (21; owner, 2026-12-02)
- With a descriptor, if the bare title is taken or too generic: **Ruby Detective
  Sudoku Cases** (27). (Draft 2's "Detective Sudoku: Whodunit" is 31 with "Ruby", one
  over the limit.)

The owner ruled on 2026-11-24 that the name changes (TODO 49): "Detective Sudoku" is
already another app's subtitle (RiskAnalysis.md R1). On 2026-12-02 the owner took "Ruby
Detective Sudoku" as a working name; the store and trademark check still runs before
release (TODO 49). Every title above is a placeholder until then.

## Short description (80 characters max)

- A (*approved* 2026-12-08, owner: "New A"): *A cosy mystery logic puzzle. Who found the
  lost ruby? One answer, no guessing.* (78) (Until 2026-12-08: "Find who took the ruby.",
  a theft; GEN-059.)
- B: *Place the suspects, read the clues, find who was alone with the ruby.* (69)

## Full description, draft 5 (approved 2026-12-19; the book block left out until the books are on sale)

Written after the testers' report of 2026-12-19 (input/ruby_feedback.pdf, "ASO Optimization
Needs": "Integrate these keywords naturally into the app description ... Consider listing
features succinctly"; owner: "Description with keywords"). The search terms worked in:
logic puzzle, sudoku, detective, mystery, whodunit, deduction, brain teaser, logic grid,
cosy, offline, no ads, puzzle book. It describes the game as built on 2026-12-19 (three
modes, 3,600 cases plus cases made on request, the Tutorial, ten languages, the book
codes); every block must still be true at release (PROC-REL-002). The language line
names all ten because the owner ruled on 2026-12-18 to publish "All ten as they are"
(the books' ruling; to confirm for the store). Under 4,000 characters (Play's limit):
about 2,300.

Owner, 2026-12-19, shown the draft and the choice (as written without the book block for bravo, with a "coming soon" book block, or changes): "ok please go ahead!", taken as the first choice. The book block goes back in, as written, when the books are on sale.

> **A cosy detective logic puzzle. Who found the lost ruby?**
>
> Ruby Detective Sudoku is a logic puzzle with a small mystery inside, for anyone who
> loves sudoku, logic grids, brain teasers or a gentle whodunit. Every case is a place
> drawn as a grid of areas: a home, a beach, a train, a forest cabin. Each person says
> one thing about where they were. Nobody shares a row, nobody shares a column. Place
> everyone by deduction, and the one person alone in an area with the lost thing is the
> one who found it.
>
> **Fair, sudoku-style logic**
> • Every case has exactly one solution.
> • Every case is solved by logic alone. You never need to guess.
> • Six levels, from very easy 4×4 grids to very hard 12×12 and two-grid mysteries.
>
> **Three stories**
> • Detective: ten lost things to find, the ruby first.
> • Cats: a mouse is hidden, and one cat found it.
> • Christmas: something is lost, and one of twelve Christmas characters found it.
>
> **Easy to learn**
> • A step-by-step tutorial of fifteen short lessons.
> • Tap any word in a statement to see what it means, with a picture.
> • A free hint shows the next step on the grid, one reason at a time.
>
> **Plenty to solve**
> • 3,600 ready-made cases, each checked to have one answer, and a new random case
>   whenever you want one.
> • Dozens of places to explore, each drawn in pixel art, with little animals and weather.
> • Your progress is saved, and a half-finished case waits for you.
>
> **Calm and offline**
> • No ads. None.
> • No timers, no energy, no subscriptions, nothing to buy inside the game.
> • Plays fully offline.
>
> **A puzzle book too** *[needs: the books on sale]*
> Every case of the printed Ruby Detective Sudoku books carries a code: type it in the
> game to play that case on your phone, with hints.
>
> **Your language**
> English (UK and US), French, German, Italian, Polish, Portuguese (Brazil and Portugal),
> Romanian and Spanish.
>
> Pay once, and every case of every story is yours. A cosy mystery game for puzzle
> lovers of every age.

## Full description, draft 4 (approved 2026-12-08)

Draft 2, 2026-12-01: rewritten at the owner's request to describe the game as built
today (numbered grid, hints on the grid, heads or letters, three stories, eight
languages, the magnifying glass). Draft 1 promised a clue preview, notes and undo,
which are not built; it is kept in docs/History.md. Each block still carries what must
be true before it may be used. Draft 3, 2026-12-02: the victim and the murderer became
a stolen ruby and its thief (spec `output/ruby_story/spec_2026-12-02.md` section 4.9);
the headline is the owner's approved copy. Draft 4, 2026-12-08: the thing is lost, not stolen (approved by the owner).

> **Someone found the lost ruby. Work out who.**
>
> Ruby Detective Sudoku is a logic puzzle with a small mystery inside. Every case
> is a place, a home, a beach, a train, drawn as a grid of rooms. Each suspect
> says one thing about where they were. Nobody shares a row, and nobody shares a
> column. Place everyone, and the last free square is where the ruby lies. Whoever
> was alone with it in the same room found it.
>
> **Fair by design** *[needs: shipped packs pass the solver tests]*
> • Every case has exactly one solution.
> • Every case can be solved by logic alone. You never need to guess.
> • Difficulty is graded by the reasoning a case needs, from first steps to very hard.
>
> **Clear on a small screen** *[needs: numbered grid, glossary, zoom: built]*
> • Columns and rows are numbered, so every square has a plain name: column 2, row 3.
> • Tap a word in a statement to see what it means, with a small picture.
> • Pinch to zoom on big grids.
>
> **Help when you are stuck** *[needs: hints on the grid, right/wrong marks: built]*
> • Hints show on the map, one reason at a time, until one square is left.
> • A piece turns green on the right square and red on a wrong one.
> • When only the lost thing is left, a magnifying glass shows you where to look.
>
> **Three stories** *[needs: cat and Christmas modes and the Christmas pack: built]*
> • Detectives and a lost ruby, cats and a hidden mouse, or characters looking for
>   something lost at Christmas.
> • Show the characters as faces or as letters, as you prefer.

Changed on 2026-12-08: "friends looking for something lost" became "characters looking for
something lost" (owner's ruling: the Christmas cast are characters in every language, game,
books and store text).
>
> **Calm** *[needs: no ad SDK in the build; offline play verified]*
> • No ads. None.
> • No energy, no keys, no timers.
> • Plays offline.
>
> **Pay once, play everything** *[owner ruling 2026-12-07: a paid app, bought once, USD 3.49; proposed copy, to approve (TODO 269); was "Free to try", see History.md]*
> • One price on Google Play, then every case of every story is yours.
> • 1,800 ready-made cases, and as many new ones as you like, made on your phone.
> • No subscription, nothing more to buy.
>
> **Many places, more rules** *[needs: packs for each setting; name only settings that ship]*
> Home, Beach, Forest, City, Farm, School, Train, Ship, Camp, Hotel, Park and
> Museum, with cases that grow from a tiny 4×4 to 12×12 and two-grid mysteries,
> and a Christmas village, workshop, stable and cabin.
>
> **Your language** *[needs: each language reviewed by a fluent reader (APP-L10N-002); list only reviewed ones]*
> English, French, Spanish, Portuguese, Romanian and Polish.
>
> A cosy, gentle mystery for anyone who likes sudoku, logic grids or a good
> whodunit.

"gentle" since 2026-12-03 (owner, TODO 212): "bloodless" was written for a murder
story; the game has had no victim since 2026-12-02 (GEN-059). The "Many places" line names the everyday places of draft 2;
since 2026-12-02 each mode has its own twelve (`output/places_per_mode/`), and the line
is rewritten when those packs ship.

Not yet true and therefore not in the draft (2026-12-01): notes, a clue preview on the
grid (TODO 17, 23). (Undo and the sounds exist since; the purchase is the app itself
since 2026-12-07.)
The language line names only languages a fluent reader has reviewed: none of the six
has been yet (TODO 142).

Not in the listing: any case count (state it only when counted from the
release build), any language other than those complete, "daily case" (v2),
and the word "Murdoku".

Wording note (2026-11-25): the game carries no ads at all (owner ruling), so
the listing says "No ads", plainly; it is a selling point against every rival
with an audience. The "Calm" lines above and the "Pay once, play everything" block
(which replaced "Free to try" on 2026-12-07) are draft copy and wait for the owner's
approval (TODO 269). Until 2026-11-24 the draft said "No ads
interrupt you while you solve. Watch a short video only if you want hint
coins."

## Keywords and search phrases

Play has no keyword field; these are the phrases to work naturally into the
title, short and full description: detective sudoku, mystery puzzle, logic puzzle,
whodunit, who found it, deduction game, logic grid, sudoku mystery, brain game,
offline puzzle.

For the App Store keyword field later (100 characters; 77 used):
`mystery,logic,whodunit,lost,ruby,jewel,deduction,grid,clue,brain,offline,cosy`

Until 2026-12-02 both lists led with "murder" and "crime"; they were dropped with the
victim (owner, 2026-12-02: "no murder keyword anywhere, this would help the rating").
"ruby" is also in the name, which the App Store already indexes; it stays in the field
until the name is final (TODO 49).

## Category, rating, tags

- Category: Puzzle.
- Content rating: to be set by the questionnaire, answered truthfully
  (RiskAnalysis.md R4). Competitors sit at Everyone or Everyone 10+.
- Contains ads: no (owner ruling 2026-11-25). In-app purchases: no. A paid app, USD 3.49
  (owner ruling 2026-12-07; created as Paid in the Play Console; see
  [Monetisation.md](../strategy/Monetisation.md)). Until 2026-12-08 this said "In-app
  purchases: yes, one one-time unlock".

## Screenshot plan (phone, portrait)

All from the real build. Caption text is a draft.

| # | Shows | Caption |
|---|---|---|
| 1 | A mid-solve case: heads on the grid, the numbered margins, the statements | "Who was alone with the ruby?" |
| 2 | A hint on the grid: the marks narrowing to one square | "Hints that show the next step." |
| 3 | A glossary card opened from a word | "Every word means one thing." |
| 4 | Green and red pieces with the magnifying glass on the last square | "See where you went wrong." |
| 5 | The case-solved stamp | "One answer. No guessing." |
| 6 | Cat mode and Christmas mode side by side | "Three stories, one puzzle." |
| 7 | A large or two-grid case, zoomed | "Cases that grow with you." |

Feature graphic and icon: both are drawn. The icon since 2026-12-04 is the question mark
over a ruby (`sprites/icon_question.png`; owner: "easier to see if it's small"); the
store's 512 x 512 icon is `sprites/store_icon.png`, made by `tool/cut_icon.py` with the
launcher icons (APP-AST-005). The banner is `sprites/feature_graphic.png` (1024 x 500); since 2026-12-19 (owner: "show exactly an in-game map. Pick a nice one") the game's own drawing of the Park board of hard-011 (waterfall, café, the ruby under the glass; `test/explore/feature_shots.dart`, scene mode: no crosses, no area tags), with the name and "Who found the lost ruby?" on the Detective red, drawn after the man in front of the café door was put behind it (APP-UX-088).
The earlier icons (`sprites/icon.png` of 2026-11-25, `sprites/icon_ruby.png` of
2026-12-03) are history. Whether these are the final store art is TODO 40. See
`docs/Art.md` 12.33.
