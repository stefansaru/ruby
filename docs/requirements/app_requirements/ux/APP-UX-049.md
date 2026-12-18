# APP-UX-049 — Z-order 6: A Back Wall Under Every Object and Critter of Its Row

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A room's top wall (its face, on line r above row r, the room's top row) is drawn before (under) every object and every critter whose bottom or foot stands in row r or below.

## Why
Owner, 2026-12-12, "7: draw couch on top of wall"; R3 as refined: "draw object over the wall. The wall is behind the object" (docs/Borders.md 12.1, item 10).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-049 a back wall under the objects of its row".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
