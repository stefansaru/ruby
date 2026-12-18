# APP-UX-059 — Z-order 16: A Hint's Lights and a Door Scene's Tinted Lines Over the Objects, Under the People

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
What a hint's step lights (rows, columns, squares, areas, objects) and a door scene's tinted lines are drawn after (over) every object, wall and the shade, and before (under) every head.

## Why
Tutorial audit A3, 2026-12-03: an outline cut "Lobby"; the Detective door, owner 2026-12-14 (docs/Borders.md 12.1, item 15).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-059 a hint's lights over the objects and walls, under the heads".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
