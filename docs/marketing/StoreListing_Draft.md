# Store Listing — draft

**2026-12-07: the copy below is out of date and waits for the owner.** The owner ruled on
2026-12-07 (problems 109 and 110; GEN-059, GEN-060) that nothing in the game is stolen:
Detective mode says "lost" and "found", "This shifts the game perspective over on a more
positive side." Store text is not changed without asking (CLAUDE.md), so the lines that
still speak of a theft are proposed here, before and after, for the owner to approve:

| Line | Before (draft 3) | Proposed |
|---|---|---|
| Headline | Someone took the ruby. Work out who. | Someone found the lost ruby. Work out who. |
| Body | Whoever was alone with it in the same room is your thief. | Whoever was alone with it in the same room found it. |
| Help | When only the stolen thing is left, a magnifying glass shows you where to look. | When only the lost thing is left, a magnifying glass shows you where to look. |
| Three stories | Detectives and a stolen ruby, cats and a hidden mouse, ... | Detectives and a lost ruby, cats and a hidden mouse, ... |
| Search phrases | find the thief | who found it |
| App Store keywords | ...,whodunit,thief,ruby,... | ...,whodunit,lost,ruby,... |

**Draft 3, 2026-12-02 (draft 2: 2026-12-01, draft 1: 2026-11-24). Not for publishing.**
Draft 3 tells the story the owner ruled on 2026-12-02: no murder and no victim anywhere,
a thing is stolen and the one person alone with it is the thief (GEN-059, GEN-060); the
working name is "Ruby Detective Sudoku". *Why:* the owner, 2026-12-02: "no murder
keyword anywhere, this would help the rating, and make the book more child friendly".
The rows marked *approved* are the owner's copy of 2026-12-02; the rest follow the
ruby spec's proposals, which the owner took over unchanged.
A playable draft exists, with its art
in the game since 2026-12-01; nothing is releasable yet (no purchase, no sound files,
no final name: TODO 35, 138, 49).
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

- A (*approved* 2026-12-02): *A cosy mystery logic puzzle. Find who took the ruby. One
  answer, no guessing.* (77)
- B: *Place the suspects, read the clues, find who was alone with the ruby.* (69)

## Full description

Draft 2, 2026-12-01: rewritten at the owner's request to describe the game as built
today (numbered grid, hints on the grid, heads or letters, three stories, eight
languages, the magnifying glass). Draft 1 promised a clue preview, notes and undo,
which are not built; it is kept in docs/History.md. Each block still carries what must
be true before it may be used. Draft 3, 2026-12-02: the victim and the murderer became
a stolen ruby and its thief (spec `output/ruby_story/spec_2026-12-02.md` section 4.9);
the headline is the owner's approved copy.

> **Someone took the ruby. Work out who.**
>
> Ruby Detective Sudoku is a logic puzzle with a small mystery inside. Every case
> is a place, a home, a beach, a train, drawn as a grid of rooms. Each suspect
> says one thing about where they were. Nobody shares a row, and nobody shares a
> column. Place everyone, and the last free square is where the ruby lies. Whoever
> was alone with it in the same room is your thief.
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
> • When only the stolen thing is left, a magnifying glass shows you where to look.
>
> **Three stories** *[needs: cat and Christmas modes and the Christmas pack: built]*
> • Detectives and a stolen ruby, cats and a hidden mouse, or friends looking for
>   something lost at Christmas.
> • Show the characters as faces or as letters, as you prefer.
>
> **Calm** *[needs: no ad SDK in the build; offline play verified]*
> • No ads. None.
> • No energy, no keys, no timers.
> • Plays offline.
>
> **Pay once, play everything** *[owner ruling 2026-12-07: a paid app, bought once; proposed copy; was "Free to try", see History.md]*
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

Not yet true and therefore not in the draft (2026-12-01): notes, undo, a clue
preview on the grid (TODO 15, 17, 23); sounds (no files yet); the purchase (TODO 35).
The language line names only languages a fluent reader has reviewed: none of the six
has been yet (TODO 142).

Not in the listing: any case count (state it only when counted from the
release build), any language other than those complete, "daily case" (v2),
and the word "Murdoku".

Wording note (2026-11-25): the game carries no ads at all (owner ruling), so
the listing says "No ads", plainly; it is a selling point against every rival
with an audience. The "Calm" and "Free to try" lines above are new draft copy
and wait for the owner's approval. Until 2026-11-24 the draft said "No ads
interrupt you while you solve. Watch a short video only if you want hint
coins."

## Keywords and search phrases

Play has no keyword field; these are the phrases to work naturally into the
title, short and full description: detective sudoku, mystery puzzle, logic puzzle,
whodunit, find the thief, deduction game, logic grid, sudoku mystery, brain game,
offline puzzle.

For the App Store keyword field later (100 characters; 78 used):
`mystery,logic,whodunit,thief,ruby,jewel,deduction,grid,clue,brain,offline,cosy`

Until 2026-12-02 both lists led with "murder" and "crime"; they were dropped with the
victim (owner, 2026-12-02: "no murder keyword anywhere, this would help the rating").
"ruby" is also in the name, which the App Store already indexes; it stays in the field
until the name is final (TODO 49).

## Category, rating, tags

- Category: Puzzle.
- Content rating: to be set by the questionnaire, answered truthfully
  (RiskAnalysis.md R4). Competitors sit at Everyone or Everyone 10+.
- Contains ads: no (owner ruling 2026-11-25). In-app purchases: yes, one
  one-time unlock (recommended; price not yet confirmed by the owner, see
  [Monetisation.md](../strategy/Monetisation.md)).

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
launcher icons (APP-AST-005). The banner is `sprites/feature_graphic.png` (1024 x 500).
The earlier icons (`sprites/icon.png` of 2026-11-25, `sprites/icon_ruby.png` of
2026-12-03) are history. Whether these are the final store art is TODO 40. See
`docs/Art.md` 12.33.
