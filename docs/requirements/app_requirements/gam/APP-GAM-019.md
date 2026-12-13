# APP-GAM-019 — The Person With One Square Left Is Next

**Tags:** Gameplay, Input, Flow
**Status:** ⛔ Retired (2026-12-13)
**NORM Sources:** (derived; no normative register exists yet)

> Retired 2026-12-13. Owner ruling: drop the auto-advance. Counted from the board alone (never the statements, which would give the answer away), a placement almost never left exactly one square open, so the move almost never changed the selection. After a placement on its square the next person waiting is selected, in the list's order, as before 2026-12-12 ([APP-GAM-015](APP-GAM-015.md)). The code (`boardOpenSquares`, `oneSquareLeft`) and its two tests are gone; docs/History.md. The rest of this file is kept as history.

## Requirement
After a placement on its square, when a person not yet placed has **only one square left**, the selection moves to that person; when several have, to the first in the list's order. Otherwise the next person waiting is selected as before (suspects in order, the silent piece last).

- **Counted from the board alone:** a square is left when someone can be on it, nobody stands on it, the player has not crossed it (APP-GAM-017), and it is in no row or column of anybody placed (nor, in a no-touch case, next to them, which the board crosses too). **Never the statements, the case's rules or the solution:** the move gives nothing away.
- The board offers the same squares to everyone waiting, so a person has one square left exactly when the board has one, and the first person waiting in the list's order is chosen.
- A placement on a wrong square keeps the selection on the red piece, as before (APP-GAM-015).

## Why
Owner, 2026-12-12 (with input/8-11): "After a placement, when another person has only one square left, counted only from what the board shows (rows and columns taken, the player's own crosses; never the statements), the game moves to that person next." *Why:* the player should not have to look for the person whose square the board already shows.

## Acceptance Criteria
- [x] The open squares of the board: rows, columns, objects that block and the player's crosses (`test/engine/one_square_left_test.dart`)
- [x] One square left: the first person waiting, whoever's square it is (never read from the solution); a wrong placement keeps the selection (`test/engine/one_square_left_test.dart`)
- [x] The case screen follows the session: the tap that leaves one square selects the person waiting (`test/screens/one_square_left_test.dart`)
- [ ] The owner finds the move natural on a phone (TODO)

## Implementation
`boardOpenSquares` and `oneSquareLeft` in `lib/engine/session.dart`, read by `CaseSession.tap`; the case screen (`_placeOrLift` in `lib/screens/case_screen.dart`) shows `session.selected` as before.
