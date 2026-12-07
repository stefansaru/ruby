# APP-GAM-002 — Accusation and Win Check

**Tags:** Gameplay, Core
**Status:** ⚠️ Partial (2026-11-25; superseded in part on 2026-12-01 by [APP-GAM-015](APP-GAM-015.md): every placed piece shows at once whether it is right, so the sentence "without revealing which placement is wrong" no longer holds; the submit step retired by the owner's ruling of 2026-12-01, "No submit"; open: a proper solved screen and the approval of its words, TODO 16)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

> Amended 2026-12-01 by the owner's ruling (multiple choice, "No submit"): there is no submit step. The check runs by itself when the last person is placed, as built since 2026-11-25. *Why:* every piece already shows at once whether it is right (APP-GAM-015), so a button between the last placement and the verdict would add a tap and tell the player nothing new; and a wrong full board costs nothing either way. The sentence and the criterion of before are in [History.md](../../../History.md).

## Requirement
When everyone is placed, the game checks the board by itself. The engine checks the board against the rules and the clues. If it is right, the solved screen names who found the find and the area. If it is wrong, the game says so; every wrong piece already shows its corner X (APP-GAM-015) (owner, 2026-12-03, on the docs audit: "Docs follow the code").

## Why
The engine is the only judge, so a case can never be 'correct' once and 'wrong' later. Revealing the wrong person for free would make the hint ladder pointless.

## Acceptance Criteria
- [x] The check runs when the last person is placed (since 2026-12-01 in place of "Submit is enabled only when everyone is placed"; `test/screens/play_test.dart`)
- [x] The check is the engine's own validator (`CaseSession.solved`)
- [x] A right answer always succeeds, on every replay (`test/engine/session_test.dart`, GEN-003 APP-GAM-002)
- [x] A wrong answer costs nothing and loses nothing (a notice; nothing is taken off the board)

## Implementation
Draft built (2026-11-25). There is no submit button, and by the owner's ruling of 2026-12-01 there will be none: when the last person is placed, `CaseSession.solved` (the engine's own check against the certified solution) is asked at once. A right board shows a "Case solved" card that names who found the find and the area (the thief from 2026-12-02 until 2026-12-07, the murderer before; GEN-059), and the case is ticked in the list. A wrong board shows "Everyone is placed, but something does not fit yet." and does not say which placement is wrong. Missing: a proper solved screen, and the owner's approval of the wording (TODO 16).

## Related Tests
`test/engine/session_test.dart` (GEN-003), `test/screens/play_test.dart`.

## Related Requirements
- [APP-GAM-006](../../app_requirements/gam/APP-GAM-006.md) — Hints on the Grid
- [APP-UX-005](../../app_requirements/ux/APP-UX-005.md) — A Line of Story
- [APP-QAL-002](../../app_requirements/qal/APP-QAL-002.md) — Every Shipped Case Is Replayed by Tests
- [APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md) — Right or Wrong Is Shown at Once (supersedes the "without revealing" part, 2026-12-01)

## Related Docs
- [GameRules.md](../../../GameRules.md)
