# APP-UX-068 — Z-order 25: A Swimmer's Ripples Under Its Head, a Placement's Dust Over Its Foot

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A swimmer's ripples are drawn right before (under) its head; the puff of dust of a placement is drawn right after (over) the head it lands with.

## Why
Owner, 2026-12-13: the swimmers bob, ripples round them; owner, 2026-12-04, "Piece placement bounce": the dust shows beside a large head (docs/Borders.md 12.1, item 17).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-068 a placement's dust over its head".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
