# APP-UX-065 — Z-order 22: The Copy Behind a Window Is the Board's Own Drawing

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The object drawn again behind a top wall's window is drawn exactly as the board draws it at that moment: ridden or not (a seesaw tilted under its rider), moved by its train car's bob and its float's lift.

## Why
Owner, 2026-12-16: "fix before bravo" (until then the copy was unridden and unmoved; docs/Borders.md 12.4).

## Acceptance Criteria
- [x] `test/widgets/window_copy_test.dart`: "APP-UX-065 APP-UX-075 APP-UX-043 the window copy draws the object behind".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
