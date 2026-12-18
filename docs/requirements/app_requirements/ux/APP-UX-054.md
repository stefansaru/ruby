# APP-UX-054 — Z-order 11: A Table's Tops Drawn With It, Not Cut by a Wall at Its Top

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The things laid on a table (its tops) are drawn right after the table, stepped down towards its face's front edge, and no wall between two areas at the table's top cuts them: what rises past the table's squares shows over that wall. Since 2026-12-18 nor does the board's top wall (APP-UX-079); until then the board's top frame cut them half a wall down.

## Why
Owner, 2026-12-16, a card reader and a till cut on a Cafe's counter: "Let it rise over the wall" (docs/Borders.md 12.1, item 10; docs/ArtStyle.md 1.1).

## Acceptance Criteria
- [x] `test/widgets/board_audit_test.dart`: "APP-UX-054 APP-UX-038 a table takes the first top that fits its face" (the tops rise over the wall).
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-079](APP-UX-079.md) — the tops rise over the board's top wall
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
