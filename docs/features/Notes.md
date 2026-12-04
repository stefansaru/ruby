# Notes

**Status: designed 2026-11-24, not built.** Requirements:
[APP-GAM-003](../requirements/app_requirements/gam/APP-GAM-003.md),
[APP-GAM-004](../requirements/app_requirements/gam/APP-GAM-004.md),
[APP-GAM-005](../requirements/app_requirements/gam/APP-GAM-005.md).

**Built on 2026-12-01 (evening), a first and simpler note:** the player's own cross on a
square, "nobody is here", by a long press ([APP-GAM-017](../requirements/app_requirements/gam/APP-GAM-017.md);
owner's ruling); since 2026-12-02 a press held and dragged crosses every square it
passes, or erases when it began on a cross, and an undo arrow takes back any action,
a whole stroke at once ([APP-GAM-005](../requirements/app_requirements/gam/APP-GAM-005.md)).
Since 2026-12-04 the cross is put in **X mode** (the X button left of the undo arrow: on,
a tap crosses or uncrosses and a drag paints), and a long press opens the card of the
object on the square instead (owner, 2026-12-04).
It is the plain cross this design goes beyond; the notes about one person below are
still not built.

## The problem

In most apps of the genre a cross on a square means "nobody is here". The
deductions a solver actually makes are about one person: *"Dana was not in the
Kitchen"*, *"Ben is in one of these two squares"*. A reviewer of the market
leader put it exactly: there is "no way to make a note of that outside of
marking the WHOLE REST of the board". Notes that cannot hold the deduction
push the player back to paper.

## The model

Every mark belongs to a layer. One layer is **Everyone**; there is one layer
per person, the silent piece (the find) included.

| Mark | On the Everyone layer | On a person's layer |
|---|---|---|
| **Cross** | Nobody can be on this square | This person cannot be on this square |
| **Candidate** | (not used) | This person might be on this square |
| **Placed** | — | This person is on this square |

- The player picks a layer by tapping a person in the cast strip, or "Everyone".
- The grid shows the selected layer in full and the others faintly: a small
  letter for a candidate, a small crossed letter for a personal cross.
- **Area shortcut:** with a person selected, a long press on an area name
  crosses every square of that area for that person. *Why:* "not in the
  Kitchen" is one thought and should be one gesture.
- **Clue shortcut:** with a clue's preview showing, "Keep as notes" turns the
  previewed squares into candidates for that clue's person.

## Auto-eliminate

What is built (since 2026-11-24): the grid itself crosses the rest of a placed
person's row and column, always, with no setting (`docs/features/Modes.md`). The rest of
this section is the design, not built.

A setting, **on by default** for the tutorial and easy tiers and remembered
afterwards. When on, placing a person adds Everyone-crosses on the rest of
their row and column, and removing the person removes exactly those crosses.

- It only applies the row-and-column rule. It never applies a clue.
  *Why:* the row rule is bookkeeping; a clue is the puzzle.
- Automatic crosses are drawn differently from the player's own, and a
  player's own cross is never removed by the automation.
- In a case that announces empty rows or columns, or on a multi-grid case, it
  applies the rule as that case states it, taken from the engine, never a
  rule of its own.

## Undo

- Undo and redo cover every action: place, remove, cross, candidate, shortcut.
  (A hint's Place was on this list until the owner ruled it out on 2026-12-01: a hint
  places nobody, `docs/features/Hints.md`.)
- **Undoing a placement keeps the notes** that were there before it.
- A shortcut or an auto-elimination is one undo step, not one per square.
- Start again clears the board and the notes at once, with no question (APP-GAM-005, owner 2026-12-02: "No question, Undo is enough"; (owner, 2026-12-03, on the docs audit: "Docs follow the code")), and can be undone.

Built on 2026-12-02 for what exists (pieces and the player's crosses): undo with no
limit, a stroke of crosses as one step, the cross a placement took coming back with
its undo, Start again undoable; no redo (`CaseSession.undo`, APP-GAM-005).

## What notes are not

Notes are never checked and never corrected by the game, except through a
hint the player asks for. *Why:* a note is the player's thinking; marking it
wrong unasked is a hint they did not buy.
