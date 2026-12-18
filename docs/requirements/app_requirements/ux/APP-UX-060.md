# APP-UX-060 — Z-order 17: The Openings the Borders Do Not Draw, Before Every Head

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A door or window the borders do not lay (on the outline with no wall, on a low edge or a blend; a window seat's) is drawn after the hint lights and before (under) every head. A door or window in a wall the borders lay is part of that wall and goes with it (APP-UX-050 to APP-UX-052).

## Why
The emulator audit of 2026-12-12: a door's plank over Ginger's head, a window over Ben's chin (docs/Borders.md 12.1, item 16).

## Acceptance Criteria
- [x] `test/widgets/board_order_test.dart`: "APP-UX-008 APP-UX-060 the board is drawn in order".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
