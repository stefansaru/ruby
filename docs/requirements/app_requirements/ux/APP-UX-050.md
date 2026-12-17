# APP-UX-050 — Z-order 7: A Front Wall Over Every Object and Critter of Its Row, Under Those of the Next

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A room's bottom wall (its lip on line r + 1, below the room's row r) is drawn after (over) every object and critter whose bottom or foot stands in row r or above, and before (under) every object and critter of row r + 1 and below.

## Why
Owner, 2026-12-13, input/zorder_bottom.png: "a room's bottom wall ... is drawn IN FRONT of the objects standing against it" (docs/Borders.md 12.1, item 10).

## Acceptance Criteria
- [x] `test/widgets/border_paint_test.dart` ("APP-UX-050 ... a room's bottom wall is drawn in front"), `test/widgets/zorder_test.dart` ("APP-UX-050 APP-UX-053 a front wall in front of a moving critter").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
