# APP-GAM-005 — Undo, Redo and Restart

**Tags:** Gameplay
**Status:** ⚠️ Partial (written 2026-11-24; "Start again" built 2026-11-25, asked first from 2026-12-01 to 2026-12-02; undo with a full history built 2026-12-02 by the owner's ruling, and Start again clears at once since the same day; no redo)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every board action can be undone and redone: placing, removing and the player's crosses (a hint places nobody since 2026-12-01, docs/features/Hints.md). Undoing a placement restores the crosses that were there. Restart clears the case at once, with no question, and can itself be undone.

## Why
A deduction puzzle is explored by trying. A competitor's undo that loses notes is listed as a reason players return to paper.

Owner, 2026-12-02 (after the drag of crosses, APP-GAM-017): "should have an undo button for this kind of situation, or when adding different characters and you want to undo". The ruling: an undo arrow in the bar, a **full history** (placement, removal, a whole stroke of crosses as one action, a single cross as one action), and Start again clears the board and **is itself undoable**; the history lives in the engine and the view only asks for `undo()`.

Owner, 2026-12-02, asked whether Start again should still ask "Clear the board?" now that undo exists (TODO 193): **"No question, Undo is enough."** Start again clears at once; one Undo brings the board back. The word "Undo" was approved as written the same day (TODO 195).

## Acceptance Criteria
- [x] Undo has no depth limit within a case (`test/engine/session_test.dart`, 2026-12-02)
- [x] A whole stroke of crosses is one step; a single cross is one step (`test/engine/session_test.dart`, `test/screens/undo_test.dart`)
- [x] Crosses survive undo of a placement: the cross a piece took comes back (`test/engine/session_test.dart`)
- [x] Restart clears at once, with no question (owner, 2026-12-02: "No question, Undo is enough"; `test/screens/restart_test.dart`). From 2026-12-01 to 2026-12-02 it asked first (docs/History.md).
- [x] Restart can be undone, and brings back the board, the crosses and the selection (`test/engine/session_test.dart`, `test/screens/undo_test.dart`)
- [x] The undo arrow is off when there is nothing to take back (`test/screens/undo_test.dart`)
- [ ] Redo (not asked for by the owner on 2026-12-02; open)
- [x] An undo icon drawn by the owner's artist (`icon_undo`, TODO 192): drawn and cut on 2026-12-04 (`input/new20`, sheet `ui_icons_3`); `PixelUndo` now only stands in when the art is not loaded
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-38)

## Implementation
**Undo** (owner, 2026-12-02). `CaseSession` keeps a history (`lib/engine/session.dart`): before each action of the player's that changes the board it keeps a copy of the board (where everyone stands, the player's crosses, who is selected); `undo()` puts the last copy back, and `canUndo` says whether there is one. *Why a copy and not a recipe:* a board is a few dozen numbers; a copy cannot be undone wrongly, and a placement that took a cross brings the cross back with no special case. An action is: a tap that places or lifts (`tap`), `place`, `remove`, one `toggleNote`, a whole stroke of crosses (`startNotes` ... `endNotes`, APP-GAM-017), and Start again (`clear`). A refused placement, a selection, a Start again on an empty board change nothing and are not actions. The history has no limit within a case; when the case is left half done, its last 50 boards are saved with the board and come back with it (since 2026-12-13, APP-GAM-012; until then it went with the board, TODO 165).

*Not once solved* (the agent's decision, 2026-12-02): `canUndo` is false on a solved board, which no tap changes either; Start again still clears it, and that clear can be undone, which brings the solved board back.

**The arrow** sits in the case bar between the title and the hint (APP-UX-012): `[back][start again] title [undo][hint][menu]`. Off (faint, 35 %, no touch) when `canUndo` is false, and while a lesson's walkthrough leads (no step asks for it). Tooltip `Wording.undoButton` ("Undo", approved by the owner 2026-12-02; drafts in the five other languages wait on native review, TODO 142). A tap also closes an open hint and any notice, as a placement does, and brings the selected card into view. Sound: `button`. Its icon is `icon_undo`, drawn by the owner's artist and cut on 2026-12-04 (`input/new20`, docs/Art.md 12.39); when the art is not loaded (the tests) `PixelUndo` (`lib/widgets/pixel_undo.dart`) draws a hooked arrow pixel by pixel in the kit's cream and dark outline, a stand-in and not final art.

**Start again** stays where the owner put it on 2026-12-02: right of the back arrow. It clears the board **at once, with no question** (owner, 2026-12-02: "No question, Undo is enough"): one Undo brings it back. Sound: `button`. In a lesson it clears at the step that asks for it, as before.

"Start again": the button in the case bar (`_restart` in `lib/screens/case_screen.dart`) calls `CaseSession.clear` and takes every piece and cross off at once. The question it asked from 2026-12-01 ("Clear the board?", with "Clear" and "Cancel", `askClearBoard`, the words `restartAsk`, `restartClear`, `restartCancel`) is gone with its words (docs/History.md). The lesson's "Leave the lesson?" question stays (APP-GAM-008): leaving a lesson cannot be undone.


## Related Tests
`test/engine/session_test.dart` (the history: every action, the stroke as one, the cross a placement took, Start again, a solved board); `test/screens/undo_test.dart` (the arrow off and on, a stroke undone at once, Start again with no question, undone, the bar's order); `test/screens/restart_test.dart` (no question, Undo brings the board back, the empty board, lesson 2 in all three stories); `test/services/sounds_test.dart` (one `button`, no `menu_open`); `test/lang/walk_test.dart` (Start again in every language, through `test/support/walk.dart`); `test/screens/play_test.dart`.

## Related Requirements
- [APP-GAM-003](../../app_requirements/gam/APP-GAM-003.md) — Notes per Suspect
- [APP-GAM-017](APP-GAM-017.md) — The Player's Own Crosses
- [APP-UX-012](../ux/APP-UX-012.md) — the bar

## Related Docs
- [Notes.md](../../../features/Notes.md)
- [Screens.md](../../../features/Screens.md)
