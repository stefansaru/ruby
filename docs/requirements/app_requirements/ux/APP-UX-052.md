# APP-UX-052 — Z-order 9: One Line's Walls in One Order

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every wall and low edge belongs to one line across the board and is drawn when the first object or critter of the row below that line comes, or at the end. On one line the order is: the faces (a room's top wall), the low edges down the board of the row below, then the fronts: the lips, the walls down the board of the row above, the low edges across and their rounded corners.

## Why
The face is the farthest back of the line; a side wall and a lip meeting it close the corner over it (owner, 2026-12-13, round 7, "Corners closed"; docs/Borders.md 12.2). A low edge down the board under the objects of its row is as built since 2026-12-13, not ruled by the owner either way.

## Acceptance Criteria
- [x] `test/widgets/wall_order_test.dart`: "APP-UX-052 APP-UX-038 each wall across is drawn after the objects of the rows above".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
