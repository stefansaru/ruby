# Store Listing — draft

**Draft 2, 2026-12-01 (draft 1: 2026-11-24). Not for publishing.** A playable draft exists, with its art
in the game since 2026-12-01; nothing is releasable yet (no purchase, no sound files,
no final name: TODO 35, 138, 49).
Each block below is tagged with what must exist before it may be used; before
release, delete every sentence whose feature did not ship
([PROC-REL-002](../requirements/process_requirements/PROC-REL-002.md)).
Player-facing copy is the owner's to approve
([PROC-CNT-003](../requirements/process_requirements/PROC-CNT-003.md)).

## Title (30 characters max)

- Working title: **Detective Sudoku** (16)
- With a descriptor, if the bare title is taken or too generic:
  **Detective Sudoku: Whodunit** (26) or **Detective Sudoku Logic Cases** (28)

The owner ruled on 2026-11-24 that the name changes (TODO 49): "Detective Sudoku" is
already another app's subtitle (RiskAnalysis.md R1). Every title above is a
placeholder until the new name is picked.

## Short description (80 characters max)

- A: *A cosy murder-mystery logic puzzle. One answer, no guessing, clear clues.*
- B: *Place the suspects, read the clues, find who was alone with the victim.*

## Full description

Draft 2, 2026-12-01: rewritten at the owner's request to describe the game as built
today (numbered grid, hints on the grid, heads or letters, three stories, eight
languages, the magnifying glass). Draft 1 promised a clue preview, notes and undo,
which are not built; it is kept in docs/History.md. Each block still carries what must
be true before it may be used.

> **Someone was alone with the victim. Work out who.**
>
> Detective Sudoku is a logic puzzle with a small mystery inside. Every case
> is a place, a home, a beach, a train, drawn as a grid of rooms. Each suspect
> says one thing about where they were. Nobody shares a row, and nobody shares a
> column. Place everyone, and the last free square is the victim's. Whoever
> was alone in the same room is your murderer.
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
> • When only the victim is left, a magnifying glass shows you where to look.
>
> **Three stories** *[needs: cat and Christmas modes and the Christmas pack: built]*
> • Detectives and a victim, cats and a hidden mouse, or friends looking for
>   something lost at Christmas.
> • Show the characters as faces or as letters, as you prefer.
>
> **Calm** *[needs: no ad SDK in the build; offline play verified]*
> • No ads. None.
> • No energy, no keys, no timers.
> • Plays offline.
>
> **Free to try** *[needs: the purchase built, restorable and tested; price and free part confirmed by the owner]*
> • The first packs are free and complete.
> • One purchase unlocks everything else. No subscription, nothing to buy twice.
>
> **Many places, more rules** *[needs: packs for each setting; name only settings that ship]*
> Home, Beach, Forest, City, Farm, School, Train, Ship, Camp, Hotel, Park and
> Museum, with cases that grow from a tiny 4×4 to 12×12 and two-grid mysteries,
> and a Christmas village, workshop, stable and cabin.
>
> **Your language** *[needs: each language reviewed by a fluent reader (APP-L10N-002); list only reviewed ones]*
> English, French, Spanish, Portuguese, Romanian and Polish.
>
> A cosy, bloodless mystery for anyone who likes sudoku, logic grids or a good
> whodunit.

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
title, short and full description: detective sudoku, murder mystery puzzle,
logic puzzle, whodunit, crime puzzle, deduction game, logic grid, sudoku
mystery, brain game, offline puzzle.

For the App Store keyword field later (100 characters):
`murder,mystery,logic,whodunit,crime,deduction,grid,clue,brain,offline,cosy,case`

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
| 1 | A mid-solve case: heads on the grid, the numbered margins, the statements | "Who was alone with the victim?" |
| 2 | A hint on the grid: the marks narrowing to one square | "Hints that show the next step." |
| 3 | A glossary card opened from a word | "Every word means one thing." |
| 4 | Green and red pieces with the magnifying glass on the last square | "See where you went wrong." |
| 5 | The case-solved stamp | "One answer. No guessing." |
| 6 | Cat mode and Christmas mode side by side | "Three stories, one puzzle." |
| 7 | A large or two-grid case, zoomed | "Cases that grow with you." |

Feature graphic and icon: `tool/write_sprite_prompts.py` writes their prompts
(`output/prompts/icon.txt`, `feature_graphic.txt`); both are drawn (`sprites/icon.png`,
`sprites/feature_graphic.png`; the launcher icon is the accepted drawing of
2026-11-25, TODO 78), and the store's own icon and graphic are still TODO 40. See
`docs/Art.md`.
