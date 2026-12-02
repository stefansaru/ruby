# APP-UX-007 — A Clue List You Can Work With

**Tags:** UX, Gameplay
**Status:** ⛔ Retired (2026-12-01, owner's ruling "Automatic ticks": the marks of the statements follow the placements, GEN-036)
**NORM Sources:** (derived; no normative register exists yet)

> Retired 2026-12-01. The owner ruled by multiple choice for **automatic ticks**: each statement's mark follows the placements, as built since 2026-11-25 under [GEN-036](../../gen/GEN-036.md); the player does not set it. *Why:* this file asked for a tick that is the player's own mark and is saved, and GEN-036 makes the same mark the game's; one of the two had to go, and the automatic mark both checks the player's work and needs no extra tap. What this file asked for is in [History.md](../../../History.md). Of its other parts: tapping a card selects that person (built, `lib/screens/case_screen.dart`); the separate group of case-wide clues is not carried by another requirement and is listed as an open question in TODO 157. The rest of this file is kept as history.

## Requirement
The clue list shows each person with their clue, lets the player tick a clue as used, dims the clues of placed people, and keeps case-wide clues in their own group at the top.

## Why
The book's own advice for a stuck solver is to re-read every clue, including general ones. The list should make that quick.

## Acceptance Criteria
- [ ] Case-wide clues are visibly separate
- [ ] ~~Ticking a clue is the player's own mark and is saved~~ (retired 2026-12-01: the mark follows the placements, GEN-036)
- [x] Tapping a person's clue selects that person

## Implementation
Each person's card lists their statements with a mark that follows the placements (open, met, broken; `CaseSession`, GEN-036), and "+" opens one more true statement (`Progress.extrasShown`). Tapping a card selects that person. Case-wide clues have no group of their own.

## Related Tests
None (retired).

## Related Requirements
- [APP-UX-002](../../app_requirements/ux/APP-UX-002.md) — Clue Preview
- [GEN-036](../../gen/GEN-036.md) — A statement's mark follows the placements (what replaced the player's tick)

## Related Docs
- [GameRules.md](../../../GameRules.md)
