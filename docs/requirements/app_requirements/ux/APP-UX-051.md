# APP-UX-051 — Z-order 8: A Wall Down the Board Over the Objects and Critters of Its Row, Under Those Below

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A wall down the board in row r is drawn after (over) every object and critter whose bottom or foot stands in row r or above (an object two rows tall is under the side walls of its bottom row and over those of its upper row), and before (under) every object and critter of the rows below.

## Why
Owner, 2026-12-15 01:43, a town's Square: "The garden bench appears to be overlaping the wall. It should be displayed behind the wall" (option B of output/scratch/more80/side_walls.png; docs/Borders.md 12.1, item 10).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-051 a wall down the board over the objects of its row".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
