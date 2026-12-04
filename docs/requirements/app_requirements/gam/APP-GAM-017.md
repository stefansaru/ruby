# APP-GAM-017 — The Player's Own Crosses

**Tags:** Gameplay, Notes, Input
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01; amended 2026-12-02: press and drag; 2026-12-03: drawn as the game's crosses; 2026-12-04: a long press on a blocking object opens its card)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A **press held** on an empty square a person could stand on puts the player's own **cross** on it: their note that nobody goes there. **Keeping the finger down and dragging** crosses every empty square it passes. When the first square **already had a cross**, the press takes it away and the drag **erases** every cross it passes instead (owner, 2026-12-02).

- **A long press on a blocking object opens the object's card instead** (owner, 2026-12-04, by multiple choice: "Long press opens the card", then "Only blocking objects": "a long press opens the card only on objects nobody can be on (counters, trees, tables); on a chair, bed, towel etc. the long press puts an X as before"; APP-UX-004): a press held on a square nobody can be on because of its object puts no cross (it never could) and starts no stroke; the drag that follows it paints nothing. On a chair, a bed, a towel the long press crosses and strokes exactly as before.
- **Taps stay instant**: a tap ends before a press is long, and places or lifts as before.
- A stroke (press, drag, lift) is **one action for Undo**; so is a single press without a drag (APP-GAM-005).
- A painting stroke passes over squares that take no cross (a piece, a table, a tree); an erasing stroke leaves empty squares empty. A press on a square that takes no cross starts nothing.
- It is **only a note**: no rule reads it and it never blocks a placement. Putting a piece on a crossed square puts the piece there and the cross goes (and comes back with an undo).
- **Start again** clears the player's crosses with the pieces. They live with the case while it is open, as the pieces do: neither is kept when the case is left (saving a board in progress is TODO 165, for both).
- A solved board takes no cross; a lesson's walkthrough ignores the press (no step asks for it).
- **Drawn exactly as the game's crosses** (owner, 2026-12-03, problem 50: "The X's placed by long press look like the game's other X's"): the same stroke, colour (`boardInk`, the colour of the walls) and size, by the same code (`_GridPainter._cross`). Where the game crosses the same square, one cross is drawn. Until 2026-12-03 the player's cross was thinner and reached further (docs/History.md).
- The session holds them and decides what each square takes (`CaseSession.notes`, `startNotes`, `strokeNote`, `endNotes`, `toggleNote`); the grid draws them and reports where the finger is.

## Why
Owner, 2026-12-01: "long-press an empty square puts a black x (the player's note) on it; long-press again removes it", taps instant, saved with the case like placements, cleared by Start again, never blocking a placement.

Owner, 2026-12-02: "press and hold for 'X' marking, you can drag to add 'x's". Ruling: press-and-hold on an empty square puts an x; keep the finger down and drag, and every empty square passed gets an x; if the first square already had an x, the drag erases instead. A long press on a cross with no drag still takes it away, as before. *Why erase by the first square* (the owner's ruling): one gesture both paints and cleans, with no mode to switch, as in the paper-and-pencil apps the genre's players know.

The same as the game's crosses: owner, 2026-12-03, on `input/problem50.jpeg` (thin long crosses of a drag beside the bold ones of the game): "The X's placed by long press look like the game's other X's." Until then they were told apart by weight (the agent's proposal of 2026-12-01, which the owner has now turned down).

"Saved like placements": placements are not kept when a case is left (they never were), so the crosses follow them; keeping a board in progress is one item for both (the agent's reading, 2026-12-01).

## Acceptance Criteria
- [x] The session crosses and uncrosses a square, refuses one with a piece or that nobody can stand on, drops a cross under a placement, clears them on Start again, changes nothing once solved (`test/engine/session_test.dart`)
- [x] A stroke crosses every square it passes, one begun on a cross erases, squares that take no cross are passed over (`test/engine/session_test.dart`, 2026-12-02)
- [x] On the screen: a press held and dragged crosses a row; begun on a cross it erases; a drag over a piece leaves it (`test/screens/undo_test.dart`)
- [x] A long press on the grid crosses, a second takes it away, a tap still places at once, Start again clears (`test/screens/notes_test.dart`)
- [x] Seen in pictures (`output/shots/view_round/`; the drag: `output/shots/play_screen/4_stroke_of_crosses.png`, `5_stroke_erased_two.png`)
- [x] The player's cross draws the very same lines as the game's on the same square (`test/widgets/board_order_test.dart`, 2026-12-03)
- [x] A long press on a blocking object opens its card with its kind ringed, puts no cross, and a drag from it paints nothing; a long press on a chair or on bare floor still crosses, with no card (`test/screens/notes_test.dart`, 2026-12-04)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-32, MT-38)

## Implementation
`CaseSession.startNotes`, `strokeNote`, `endNotes`, `stroke`, `toggleNote`, `notes`, `place`, `clear` in `lib/engine/session.dart`; `CaseGrid.onLongPressCell`, `onLongPressMoveCell`, `onLongPressEnd` and `_GridPainter._cross` in `lib/widgets/case_grid.dart` (Flutter's long-press start, move and end on the grid's `GestureDetector`); `_noteCell`, `_strokeCell`, `_endStroke` in `lib/screens/case_screen.dart`. A move is reported for every finger move; the session changes a square only once. A drag stays on the grid it began on.

## Related Tests
`test/engine/session_test.dart`, `test/screens/notes_test.dart`, `test/screens/undo_test.dart`.

## Related Requirements
- [APP-GAM-015](APP-GAM-015.md) — Right or Wrong Is Shown at Once (the game's crosses)
- [APP-GAM-005](APP-GAM-005.md) — Undo and Start again

## Related Docs
- [features/Notes.md](../../../features/Notes.md)
- [features/Screens.md](../../../features/Screens.md)
