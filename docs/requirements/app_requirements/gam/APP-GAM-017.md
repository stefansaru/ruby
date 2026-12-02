# APP-GAM-017 — The Player's Own Crosses

**Tags:** Gameplay, Notes, Input
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A **long press** on an empty square a person could stand on puts the player's own **cross** on it: their note that nobody goes there. A long press on it again takes it away.

- **Taps stay instant**: a tap ends before a press is long, and places or lifts as before.
- It is **only a note**: no rule reads it and it never blocks a placement. Putting a piece on a crossed square puts the piece there and the cross goes.
- **Start again** clears the player's crosses with the pieces. They live with the case while it is open, as the pieces do: neither is kept when the case is left (saving a board in progress is TODO 165, for both).
- A square with a piece, a square nobody can stand on (a table, a tree) and a solved board take no cross; a lesson's walkthrough ignores the long press (no step asks for it).
- **Drawn** in the board's black (`boardInk`, the colour of the walls and of the game's crosses), **thinner and reaching further** than the game's cross, so that the player can tell their own from the game's. Where the game crosses the same square, only the game's is drawn: it says the same.
- The session holds them (`CaseSession.notes`, `toggleNote`); the grid draws them and reports the long press.

## Why
Owner, 2026-12-01: "long-press an empty square puts a black x (the player's note) on it; long-press again removes it", taps instant, saved with the case like placements, cleared by Start again, never blocking a placement.

Told apart from the game's crosses by weight (the agent's proposal, 2026-12-01, for the owner to confirm): the same black drawn the same way would leave the player unable to tell their note from the game's deduction. Alternatives offered: a pencil grey cross, or a cross with a small dot. Kept black because the owner asked for a black x.

"Saved like placements": placements are not kept when a case is left (they never were), so the crosses follow them; keeping a board in progress is one item for both (the agent's reading, 2026-12-01).

## Acceptance Criteria
- [x] The session crosses and uncrosses a square, refuses one with a piece or that nobody can stand on, drops a cross under a placement, clears them on Start again, changes nothing once solved (`test/engine/session_test.dart`)
- [x] A long press on the grid crosses, a second takes it away, a tap still places at once, Start again clears (`test/screens/notes_test.dart`)
- [x] Seen in a picture (`output/shots/view_round/`)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-32)

## Implementation
`CaseSession.notes`, `toggleNote`, `place`, `clear` in `lib/engine/session.dart`; `CaseGrid.onLongPressCell` and `_GridPainter._cross` in `lib/widgets/case_grid.dart`; `_noteCell` in `lib/screens/case_screen.dart`.

## Related Tests
`test/engine/session_test.dart`, `test/screens/notes_test.dart`.

## Related Requirements
- [APP-GAM-015](APP-GAM-015.md) — Right or Wrong Is Shown at Once (the game's crosses)
- [APP-GAM-005](APP-GAM-005.md) — Start again

## Related Docs
- [features/Notes.md](../../../features/Notes.md)
- [features/Screens.md](../../../features/Screens.md)
