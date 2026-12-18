# APP-UX-075 — Z-order 32: Things That Move Carry What They Hold

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A train car's objects and heads bob with the car, a float's rider rises and falls with it and a seesaw's rider with its tilt; what such a moving object covers of a head behind it (APP-UX-062) is taken at the object's moved place, and the window copy of it is moved the same (APP-UX-065).

## Why
Owner, 2026-12-12 (the seesaw), 2026-12-13 (the floats, the cars), 2026-12-16 ("fix before bravo"): the board and what shows through a window never differ (docs/Borders.md 12.4).

## Acceptance Criteria
- [x] `test/widgets/window_copy_test.dart` ("APP-UX-065 APP-UX-075 the window copy draws the object behind").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
