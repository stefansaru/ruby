# APP-GAM-017 — The Player's Own Crosses, in X Mode

**Tags:** Gameplay, Notes, Input
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01; amended 2026-12-02: press and drag; 2026-12-03: drawn as the game's crosses; 2026-12-04: X mode, the long press opens an object's card; 2026-12-09: the pressed panel while on)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The player puts their own **cross** on an empty square a person could stand on: their note that nobody goes there. Since 2026-12-04 they do it in **X mode** (owner, 2026-12-04: "we should have a different way to add Xs perhaps an "X" mode that can be toggled on or off from the top menu, to the left of the Undo"; rulings by multiple choice the same day):

- **The X button** stands in the case bar left of the undo arrow (APP-UX-012): a pencil drawing an X (owner: "Maybe the icon should be a pencil drawing an X"; `icon_x_mode` / `icon_x_mode_on`, not drawn yet, TODO 236: `XModeStandIn` draws Material's pencil and a small X, on lit on a golden disc). A tap turns X mode on; it **stays on until turned off**. **While X mode is on the button shows the pressed panel** of the game's buttons (`panel_button_pressed`, in the mode's colours) behind its icon, in a box of 36 pixels within its 48 of touch, the same box empty when off, so nothing moves (`XModeFace` in `lib/screens/case_bar.dart`; since 2026-12-09). *Why:* owner, 2026-12-09, R20 b (D F05: on the wine-red Detective bar only the small x turned red; on and off looked the same): "the pressed panel when on (no new art)"; a lit disc of the art may follow when art is next ordered.
- **In X mode a tap** on a square puts the player's cross on it, or takes it away; it places and lifts nobody. A tap on a square that takes no cross (a piece, a table) does nothing.
- **In X mode a drag paints crosses** at once, with no press held first: the finger put on a square and moved crosses every empty square it passes; when the first square **already had a cross**, the drag **erases** every cross it passes instead (owner, 2026-12-02, kept). A press held on a square with no object in X mode starts the same stroke, so a slow drag paints too.
- **While crosses are being drawn the X button wobbles** (owner, 2026-12-04: "when drawing exes, the active button wobbles so that it can be seen"): each cross put or taken away in X mode turns it a little each way for 0.36 s (`XModeButton.wobbleFor`), so the player sees why taps no longer place. Never with the phone's reduced motion (APP-UX-020).
- **X mode turns off by itself when the case is solved** (the recommended detail of the ruling), also when an Undo brings back the solved board; on a solved board the button does not turn it on.
- **Out of X mode a tap places and lifts as before**, at once.
- **A long press no longer crosses** (owner, 2026-12-04): it opens the card of the object on the square (APP-UX-004), and does nothing on a square with no object. Until 2026-12-04 a long press put the cross (docs/History.md).
- A stroke (finger down, drag, lift) is **one action for Undo**; so is a single tap in X mode (APP-GAM-005). Undo leaves X mode as it is.
- A painting stroke passes over squares that take no cross (a piece, a table, a tree); an erasing stroke leaves empty squares empty. A stroke that begins on a square that takes no cross paints nothing.
- It is **only a note**: no rule reads it and it never blocks a placement. Putting a piece on a crossed square puts the piece there and the cross goes (and comes back with an undo).
- **Start again** clears the player's crosses with the pieces; X mode stays as it is. They are kept with the pieces when the case is left half done, and come back with them (since 2026-12-13, APP-GAM-012; TODO 165 and 81).
- A solved board takes no cross; while a lesson's walkthrough leads the X button is faint and takes no touch (no step asks for it).
- **Drawn exactly as the game's crosses** (owner, 2026-12-03, problem 50: "The X's placed by long press look like the game's other X's"): the same stroke, colour (`boardInk`, the colour of the walls) and size, by the same code (`_GridPainter._cross`). Where the game crosses the same square, one cross is drawn. Until 2026-12-03 the player's cross was thinner and reached further (docs/History.md).
- The session holds them and decides what each square takes (`CaseSession.notes`, `toggleNote`, `startNotes`, `strokeNote`, `endNotes`); the grid draws them; the screen says what a tap or a drag does in X mode.

## Why
Owner, 2026-12-01: "long-press an empty square puts a black x (the player's note) on it; long-press again removes it", taps instant, saved with the case like placements, cleared by Start again, never blocking a placement.

Owner, 2026-12-02: "press and hold for 'X' marking, you can drag to add 'x's". Ruling: press-and-hold on an empty square puts an x; keep the finger down and drag, and every empty square passed gets an x; if the first square already had an x, the drag erases instead. A long press on a cross with no drag still takes it away, as before. *Why erase by the first square* (the owner's ruling): one gesture both paints and cleans, with no mode to switch, as in the paper-and-pencil apps the genre's players know.

X mode: owner, 2026-12-04, with the long press given to the object's card: "when longpressing on any cell of the grid we should describe what the object in that cell is, if there is an object, if not then nothing should happen"; "we should have a different way to add Xs perhaps an "X" mode that can be toggled on or off from the top menu, to the left of the Undo". Rulings (multiple choice, 2026-12-04): a toggle left of Undo that stays on until turned off; on, a tap puts or removes an X and a drag paints them, erasing when it began on an X, as before; off, taps place; the active button wobbles while Xs are drawn; it turns off by itself when the case is solved. *Why a mode and not the long press* (the agent's reading, not the owner's words): the long press now tells what an object is, and a hold before every cross was slow; a mode makes crossing as quick as placing. *Why the wobble* (the agent's reading): in X mode a tap meant to place puts a cross instead; the moving button says which mode the taps are in.

The same as the game's crosses: owner, 2026-12-03, on `input/problem50.jpeg` (thin long crosses of a drag beside the bold ones of the game): "The X's placed by long press look like the game's other X's." Until then they were told apart by weight (the agent's proposal of 2026-12-01, which the owner has now turned down).

"Saved like placements": placements are not kept when a case is left (they never were), so the crosses follow them; keeping a board in progress is one item for both (the agent's reading, 2026-12-01). Built for both on 2026-12-13 (APP-GAM-012).

## Acceptance Criteria
- [x] The session crosses and uncrosses a square, refuses one with a piece or that nobody can stand on, drops a cross under a placement, clears them on Start again, changes nothing once solved (`test/engine/session_test.dart`)
- [x] A stroke crosses every square it passes, one begun on a cross erases, squares that take no cross are passed over (`test/engine/session_test.dart`, 2026-12-02)
- [x] In X mode a drag crosses a row; begun on a cross it erases; a drag over a piece leaves it (`test/screens/undo_test.dart`, 2026-12-04)
- [x] In X mode a tap crosses, a second takes it away, X mode stays on; off, a tap places at once; Start again clears; a tap's cross is one Undo (`test/screens/notes_test.dart`, 2026-12-04)
- [x] Each cross changed in X mode wobbles the button, a tap or a drag; not with reduced motion (`test/screens/notes_test.dart`, 2026-12-04)
- [x] X mode goes when the case is solved, also by an Undo, and is not turned on then (`test/screens/notes_test.dart`, 2026-12-04)
- [x] A long press on any object opens its card and crosses nothing, in X mode or not; on a square with no object it does nothing, and in X mode starts a stroke (`test/screens/notes_test.dart`, 2026-12-04)
- [x] The X button's stand-in, off and on told apart (`test/screens/case_bar_test.dart`); on, the pressed panel behind it, off none, the button the same size (`test/screens/round9_test.dart`, 2026-12-09)
- [x] The player's cross draws the very same lines as the game's on the same square (`test/widgets/board_order_test.dart`, 2026-12-03)
- [x] Seen in pictures (`output/shots/case_bar/`, 2026-12-04)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-32, MT-38)

## Implementation
`CaseSession.toggleNote`, `startNotes`, `strokeNote`, `endNotes`, `stroke`, `notes`, `place`, `clear` in `lib/engine/session.dart`; `_GridPainter._cross` and the long press (`onLongPressCell`, `onLongPressMoveCell`, `onLongPressEnd`) in `lib/widgets/case_grid.dart`; in `lib/screens/case_screen.dart` `xMode`, `_toggleX`, `_tapCell` (a tap in X mode), `_xDrag` (the drag of X mode round each grid, from the square the finger came down on), `_startStroke`, `_strokeCell`, `_endStroke`, `_noteCell` (the long press); `XModeButton` and `XModeStandIn` in `lib/screens/case_bar.dart`. A move is reported for every finger move; the session changes a square only once. A drag stays on the grid it began on. In X mode a one-finger drag on an enlarged grid paints rather than moves it (two fingers still enlarge).

## Related Tests
`test/engine/session_test.dart`, `test/screens/notes_test.dart`, `test/screens/undo_test.dart`, `test/screens/case_bar_test.dart`.

## Related Requirements
- [APP-GAM-015](APP-GAM-015.md) — Right or Wrong Is Shown at Once (the game's crosses)
- [APP-GAM-005](APP-GAM-005.md) — Undo and Start again

## Related Docs
- [features/Notes.md](../../../features/Notes.md)
- [features/Screens.md](../../../features/Screens.md)
