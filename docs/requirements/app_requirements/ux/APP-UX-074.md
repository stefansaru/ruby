# APP-UX-074 — Z-order 31: While the Board Is Drawn, and Objects in Flight

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
While the board is being drawn (APP-UX-020) all of it is clipped to the part the sweep has reached, from two squares above the box. An object in flight is drawn in its own row's turn at its place on the way, and covers no head until it has landed (it is kept among the objects that may cover a head only once landed; read in the code, not pinned by a test).

## Why
Owner, 2026-12-13 morning: a tall drawing of row 1 rises over the box; a head is never cut by something not yet in its place (docs/Borders.md 12.1).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-074 an object in flight in its row's turn".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
