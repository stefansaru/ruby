# APP-GAM-011 — Mistakes Are Not Punished

**Tags:** Gameplay, Tone
**Status:** ⚠️ Partial (written 2026-11-24; the draft has no fail state, no lives and no timer since 2026-11-25, untested)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game has no lives, no mistake counter that ends a case and no timer that fails it. A wrong placement stays on the board until the player or a hint finds it.

## Why
The audience plays for calm. Punishing a trial placement punishes the way a deduction puzzle is solved.

## Acceptance Criteria
- [ ] No fail state exists in a case
- [ ] If time or hint use is shown at the end, it is information, not a score that locks anything

## Implementation
Met by the draft as it stands, not by a check: a case has no lives, no mistake counter and no timer; a wrong piece gets a small red X in its square's corner (APP-GAM-015; it turned red until 2026-12-03) and stays until the player lifts it or a hint names it (APP-GAM-006); a full board that does not fit shows a notice (`noticeMisfit`) and takes nothing away. Nothing is shown at the end but the solved card. Status corrected by the architecture audit of 2026-12-01.

## Related Tests
None yet.

## Related Requirements
- [APP-GAM-002](../../app_requirements/gam/APP-GAM-002.md) — Accusation and Win Check

## Related Docs
- [TargetAudience.md](../../../strategy/TargetAudience.md)
