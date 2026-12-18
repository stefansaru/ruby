# APP-UX-046 — Z-order 3: A Train Car's Shell Under the Objects and the Heads Inside It

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A train car's shell and couplers are drawn after the floors and grid lines and before (under) every object standing inside the car and every head inside it. A head inside a car is drawn whole over the car (a little smaller, GEN-100); the car never takes part of it.

## Why
Owner, 2026-12-13, input/train_inside.png: "The objects inside of the train should be drawn on top of the train" (docs/Borders.md 12.1, item 8).

## Acceptance Criteria
- [x] `test/widgets/train_inside_test.dart`: "APP-UX-046 APP-UX-043 the objects inside a car are drawn over its shell's rim".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
