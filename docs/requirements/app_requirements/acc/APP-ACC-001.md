# APP-ACC-001 — Nothing by Colour Alone

**Tags:** Accessibility, Grid
**Status:** ⚠️ Partial (written 2026-11-24; placed pieces and hint marks meet it since 2026-12-01; no greyscale check, no colour-blind palette)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
People are told apart by a letter on their token as well as its colour. Areas are told apart by their border and name as well as their floor. Crosses, candidates and conflicts differ in shape, not only in colour.

## Why
Roughly one man in twelve has a colour-vision difference, and coloured-room grids are the genre's default look.

## Acceptance Criteria
- [ ] Each token carries its person's initial
- [ ] A greyscale screenshot of a case is still playable

## Implementation
What is built (the night of 2026-12-01):

- **People are told apart without colour.** In the heads view every person, cat and Christmas character has a head of their own (since the evening of 2026-12-01; APP-UX-008), so no ring colour tells two people apart. In the letters view each disc carries its letter; once placed all discs are one neutral colour (`placedDisc`, owner 2026-12-03; green or red before) and the letter alone tells them apart.
- **Right and wrong are never by colour alone** (APP-GAM-015): a wrong piece carries a small red X with a pale edge in its square's corner, on the grid and on the card, and the card of a wrong piece says "Wrong square: ..." (`paintWrongX`, owner 2026-12-03; until then a badge, a white tick on green or a white cross on red, and "Incorrectly placed."). `test/widgets/standing_test.dart` checks the X.
- **The marks of a hint** (APP-GAM-006): black while several squares are left and green when one is, but the green mark is also the only one, and larger; a mark taken away is struck through, not only paler.
- **Crosses and statement marks** differ in shape (a cross, a tick, an empty ring).

Not built: a greyscale screenshot has not been checked as playable; the green and the red were chosen by looking at pictures, not with a colour-blind palette (TODO 20); areas are told apart by walls and names, which was already so. Until the evening of 2026-12-01 two people could share a head and differ by the ring colour alone (TODO 110; `docs/History.md`). See [APP-UX-008](../../app_requirements/ux/APP-UX-008.md).

## Related Tests
`test/widgets/standing_test.dart`.

## Related Requirements
- [APP-AST-002](../../app_requirements/ast/APP-AST-002.md) — Objects Read at a Glance

## Related Docs
- [Art.md](../../../Art.md)
