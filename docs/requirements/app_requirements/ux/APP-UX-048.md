# APP-UX-048 — Z-order 5: The Objects Row by Row, a Lower One Over a Higher One

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The objects are drawn in the order of the row their bottom stands on, from the top row down, and within a row from the left column to the right (`BoardObjects.order`). An object whose bottom row is lower is always drawn after (over) one whose bottom row is higher; an object two rows tall goes by its bottom row.

## Why
Owner, 2026-12-11: "objects below appear on top of objects above" (docs/ArtStyle.md 9; docs/Borders.md 12.1, item 10).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-048 the objects row by row".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
