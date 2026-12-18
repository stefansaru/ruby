# APP-UX-055 — Z-order 12: Smoke Right After Its Object

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A chimney's or fire's smoke is drawn right after its object and before every object of a lower row and every head; a lower row's object and every head cover it.

## Why
The smoke rises from its object and is as far from the camera as it (docs/Borders.md 12.1, item 10, 2026-12-13).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-055 the smoke right after its object".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
