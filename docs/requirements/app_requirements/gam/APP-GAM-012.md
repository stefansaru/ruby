# APP-GAM-012 — Save and Resume a Case

**Tags:** Gameplay, Persistence
**Status:** 🟡 Built, not judged (written 2026-11-24; built 2026-12-13 for bravo, TODO 81; not yet seen on a phone)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The board of a case in progress (where everyone stands, the player's crosses, who is selected, and the undo history) is saved on every change and restored when the player opens the case again, including after the app was closed by the system. It comes back as it was left, with no word said. A solved case and an emptied board (Start again) keep nothing. Lessons are not saved.

## Why
The median puzzle session is about four minutes; a 9×9 case will be interrupted.

The gameplay audit of 2026-12-12 (A-05, `output/audit_2026-12-12/A_play.md`): "Leaving a case mid-way loses the board ... A player who checks a message mid-case loses all the work." The owner put it in bravo the night of 2026-12-12 ("resume a half-solved case (TODO 81)", the Bravo plan in `TODO.md`).

Choices made overnight on 2026-12-13 while the owner slept, the quietest of each, listed for him: no prompt and no message on opening a saved case (the board simply comes back), no mark in the case lists (no "in progress" visual exists to reuse), and a board that no longer fits its case is dropped silently rather than "with a message" as this file asked from 2026-11-24 (no new copy).

## Acceptance Criteria
- [x] Leaving and reopening a case restores the pieces, the player's crosses, the selection and the undo history exactly (`test/screens/resume_test.dart`, `test/engine/saved_board_test.dart`)
- [x] Killing the app loses at most the action in progress: the board is written after every placement, lift, cross, stroke, Undo and Start again (`test/screens/resume_test.dart`)
- [x] Start again and a solve forget the saved board; a lesson is never saved (`test/screens/resume_test.dart`)
- [x] A saved case that no longer matches its pack (made again since) is discarded, never loaded wrongly; corrupt data never crashes (`test/engine/saved_board_test.dart`, `test/screens/resume_test.dart`). Silently, not with a message (2026-12-13, see Why)
- [x] At most 200 boards are kept, the oldest forgotten (`test/screens/resume_test.dart`)
- [x] A started case (a board kept, not solved) shows in its list a pulsing hourglass over a question mark in the place of the find; a solved case keeps its find; reduced motion stills it (owner, 2026-12-13; `test/screens/started_mark_test.dart`)
- [x] The case played last, if left half done, shows a magnifying glass over the question mark instead of the hourglass, pulsing the same way; the other started cases keep the hourglass (owner, 2026-12-16; `test/screens/started_mark_test.dart`)
- [x] The glass moves only at a move: a case opened and left without one leaves it on the case played last (owner, 2026-12-16, audit F1: "Only after a move"; `test/screens/started_mark_test.dart`)
- [x] A half-done case's board picture (the Recent page, a list with grids shown) shows the pieces placed so far (owner, 2026-12-16, audit F2; `test/screens/half_done_picture_test.dart`)
- [ ] Notes per person (APP-GAM-003) are saved once they exist
- [ ] Judged on a phone by the owner

## Implementation
2026-12-13. The engine writes and reads the text (`CaseSession.toSaved` and `resume`, `lib/engine/session.dart`): `1|fingerprint|board|board...`, the board now first and then the last 50 boards of the undo history (`CaseSession.savedHistory`; the session's own history has no limit, the saved one is capped so a saved case stays a few kilobytes). The fingerprint is `caseFingerprint` of the case's text (FNV-1a, 32 bits): a case made again with any change does not take a board saved on the old one. `resume` checks every board against the case (squares nobody can stand on, two people on a square, crosses where none can go, the selection) and refuses a solved board; it changes nothing and never throws on anything it refuses.

`SavedBoards` (`lib/services/saved_boards.dart`) stores one key per case, `board.<mode>:<id>` (`board.book:<code>` for a case opened from the Book page), and the list of them under `boards`, the case played last first, capped at 200 like the Recent door (APP-UX-042). `BoardKeeper` (`lib/screens/board_keeper.dart`) joins the two for the case screen, which calls it after each change of the board and when the screen goes. A new `remove` on `KeyValueStore` forgets a key.

Not saved: the hint open on the grid (asked again with the lamp, free) and the statements' ticks and crosses, which are worked out from the board. The extra statements opened were already saved per case (`Progress.extrasShown`).

**The mark in the lists** (owner, 2026-12-13: "a pulsating hourglass over a question mark" in the place of the found icon; solved cases keep the found icon): a row of a mode's level list whose case has a board kept (`SavedBoards.has`, keyed as the list opens it, `<mode>:<id>`) and is not solved ends in `StartedMark` (`lib/screens/home_screen.dart`): `ui/mark_started` (drawn by the agent with `tool/draw_started_icon.py` until the owner's own exists), 40 px as the find, its size breathing from 88% to 100% over 1.6 s; still at full size under reduced motion (APP-UX-020); Material's hourglass while the art is not loaded. The lists listen to `SavedBoards.changes`, which counts only a case joining or leaving the kept boards, not every move. It replaces the overnight choice of no mark (see Why). No screen-reader label yet (it would be new player copy).

**The case played last** (owner, 2026-12-15: "When pressing back from a game, the most recent played game should show the magnifying glass over the question mark if not finished"; asked as multiple choice on 2026-12-16, he chose "only the last played, but pulsating magnifying glass over the question mark"): the row of the first case of `Recent` (`Recent.isLast`, a list case with no book code; on the Recent page the first row) shows `StartedMark(last: true)`: `ui/mark_last`, a magnifying glass over the same question mark (drawn by the agent with `tool/draw_last_icon.py` until the owner's own exists), with the same pulse and the same stillness under reduced motion; Material's search icon while the art is not loaded. Only one case is last. Since 2026-12-16 a case becomes the last only at its first move (APP-UX-042; owner, the player audit's F1, "Only after a move"): opening another case and leaving it untouched, or looking at a solved one, leaves the glass where it was (until then it went as soon as another case was opened, and no row showed it). The lists also listen to `Recent.cases`.

**The picture of a case left half done** (owner, 2026-12-16, the player audit's F2: "show the kept board (the pieces placed so far) in the picture of a half-done case, on Recent and in the lists with grids shown"; the bare board until then): `CasePicture.board` takes the kept text, which the engine puts back (`CaseSession.resume`) on the picture's board; the picture cache keys on it, so a move draws the picture again. `BoardKeeper.leave` (the case screen going) tells `SavedBoards.left` when this visit wrote a board, and `SavedBoards.changes` counts it after that frame, so the lists and the Recent page are built again with the board as it was left.

## Related Tests
- `test/engine/saved_board_test.dart`
- `test/screens/resume_test.dart`
- `test/screens/started_mark_test.dart`
- `test/screens/half_done_picture_test.dart`

## Related Requirements
- [APP-GAM-003](../../app_requirements/gam/APP-GAM-003.md) — Notes per Suspect
- [APP-GAM-005](../../app_requirements/gam/APP-GAM-005.md) — Undo, Redo and Restart
- [APP-UX-042](../../app_requirements/ux/APP-UX-042.md) — the Recent door

## Related Docs
- [TargetAudience.md](../../../strategy/TargetAudience.md)
- [Notes.md](../../../features/Notes.md)
