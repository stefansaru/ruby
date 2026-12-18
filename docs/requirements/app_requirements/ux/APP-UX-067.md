# APP-UX-067 — Z-order 24: Where a Head Is Whole Over Everything

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A head is drawn whole, with nothing in front of it taken into account, inside a train car (over the car's shell), under the magnifying glass, while it drops in after a placement, and on paper (the books' solved maps, `onPaper`).

## Why
Inside a car the car is behind it (owner, 2026-12-13, input/train_inside.png); under the glass the ring holds it (APP-GAM-016); on paper the printed map must read every face (docs/Borders.md 12.3, 2026-12-14).

## Acceptance Criteria
- [x] `test/widgets/object_front_test.dart`: "APP-UX-067 APP-UX-076 a head on paper (a book picture) is whole".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
