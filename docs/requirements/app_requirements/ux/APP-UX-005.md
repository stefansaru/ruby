# APP-UX-005 — A Line of Story

**Tags:** UX, Tone, Content
**Status:** ⚠️ Partial (written 2026-11-24; titles and the solved line built 2026-11-25; no opening lines)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A case opens with a title and one or two lines that set the scene, and ends with a line naming the thief (or the finder), the find and the area (the murderer and the victim until 2026-12-02, GEN-059). The tone is cosy and bloodless.

## Why
A fan of the market leader asks for case intros. A sentence is enough to make a grid a whodunit.

## Acceptance Criteria
- [x] Every case has a title (`CaseDef.title`, said by `Wording.caseTitle`; GEN-033)
- [ ] Intro and ending text come from templates and the case's own data
- [ ] No text describes violence

## Implementation
Every case has a title from its setting (GEN-033), said through the wording. The solved card says who took the stolen thing (or which cat found the hidden thing, or who found the lost thing) and where (`describeSolved` in `lib/engine/wording.dart`, shown by `lib/screens/case_screen.dart`). There are no opening lines that set the scene. Status corrected by the architecture audit of 2026-12-01.

## Related Tests
None yet.

## Related Requirements
- [STRAT-RSK-003](../../strategy_requirements/STRAT-RSK-003.md) — Bloodless Theme, Truthful Rating
- [APP-GAM-002](../../app_requirements/gam/APP-GAM-002.md) — Accusation and Win Check

## Related Docs
- [PainPointsAndConcepts.md](../../../strategy/PainPointsAndConcepts.md)
