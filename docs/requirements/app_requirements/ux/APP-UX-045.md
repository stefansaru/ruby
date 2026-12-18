# APP-UX-045 — Z-order 2: The Grid Lines Under Everything That Stands

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The grid lines (a light line between two dark ones, on the floor only) are drawn before (under) every car shell, shadow, wall, low edge, object, critter, head and mark. A grid line is never drawn over anything that stands on the board.

## Why
Owner, 2026-12-12 (Q1): the lines on the floor only; everything that stands breaks them (docs/Borders.md 12.1, item 7).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-045 the grid lines under the walls and the objects".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
