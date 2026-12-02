# APP-GAM-005 — Undo, Redo and Restart

**Tags:** Gameplay
**Status:** ⚠️ Partial (written 2026-11-24; "Start again" built 2026-11-25, and asks first since 2026-12-01 by the owner's ruling; no undo, no redo)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every board action can be undone and redone: placing, removing, notes, shortcuts and a hint's Place. Undoing a placement restores the notes that were there. Restart clears the case after a confirmation.

## Why
A deduction puzzle is explored by trying. A competitor's undo that loses notes is listed as a reason players return to paper.

## Acceptance Criteria
- [ ] Undo and redo have no depth limit within a case
- [ ] A shortcut or auto-elimination is one step
- [ ] Notes survive undo of a placement
- [x] Restart asks first (owner's ruling of 2026-12-01, "Ask first"; `test/screens/restart_test.dart`)

## Implementation
"Start again": the button in the case bar (`_restart` in `lib/screens/case_screen.dart`) calls `CaseSession.clear` and takes every piece off at once. No undo and no redo; notes do not exist (APP-GAM-003). Status corrected by the architecture audit of 2026-12-01.

**It asks first** (owner's ruling of 2026-12-01, by multiple choice: "Ask first"; built the same night). *Why:* a slip of the finger on the round arrow must not lose a solve, and without undo nothing would bring the board back. The tap shows a small card, "Clear the board?", with "Clear" and "Cancel" (the owner chose these words). `askClearBoard` in `case_screen.dart` draws it on the card of the art (`panel_card`, with a `PixelButton` for Clear), as the language list is drawn, and falls back to Material's `AlertDialog` without the art. Cancel, or a tap beside the card, leaves the board as it was. The words are `Wording.restartAsk`, `restartClear` and `restartCancel`, in all eight languages. Sounds: `menu_open` when the card opens, `menu_close` on Cancel, `button` on Clear (as before).

Two cases do not ask (the agent's decision, 2026-12-01, under the ruling):

- **An empty board** (`CaseSession.empty`). *Why:* there is nothing to lose, and a question with nothing at stake teaches the player to tap "Clear" without reading it.
- **A step of a lesson's walkthrough that asks for the tap** (lesson 2, "Start again": "The round arrow clears the board. Tap it."). *Why:* the step itself asked for it, its board holds a few moves, and a question inside the step would be one more thing the lesson has to explain; lesson 2 stays as it was. Once the walkthrough has ended or been skipped, a lesson's board asks like any case.

## Related Tests
`test/screens/restart_test.dart` (the card, Cancel, Clear, the empty board, the drawn card, lesson 2 in all three stories); `test/lang/walk_test.dart` (the card in every language, through `test/support/walk.dart`); `test/screens/play_test.dart`.

## Related Requirements
- [APP-GAM-003](../../app_requirements/gam/APP-GAM-003.md) — Notes per Suspect

## Related Docs
- [Notes.md](../../../features/Notes.md)
