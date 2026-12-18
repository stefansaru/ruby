# APP-UX-072 — Z-order 29: The Tabs of the Area Names Over All the Board

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The tabs of the area names (and a counting step's count) are drawn after (over) every floor, wall, object, critter, opening, head, cross, hint mark and the glass. A tab that would cover a head moves to a free corner of its area; with none free it is drawn faint over the head.

## Why
Owner, 2026-12-03, tutorial audit A3 (a name is never covered); over the openings since 2026-12-10; moved off the heads, round 7, 2026-12-13 (APP-UX-008; docs/Borders.md 12.1, item 23).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-072 the tabs over the heads".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
