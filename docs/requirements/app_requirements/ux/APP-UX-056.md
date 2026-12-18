# APP-UX-056 — Z-order 13: No Wall on the Board's Bottom Edge

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
No wall, lip, window or door is drawn along the board's bottom edge: a head, object or critter of the bottom row is never covered by a wall there. The critters of the bottom row are drawn after every object and wall.

## Why
Owner, 2026-12-18, mockups output/scratch/more108/: "B, no bottom wall" (from 2026-12-13 until then a lip there in front of the row's objects; docs/History.md).

## Acceptance Criteria
- [x] `test/widgets/chin_face_test.dart` ("APP-UX-056 no wall along the board's bottom edge"), `test/widgets/zorder_test.dart` ("APP-UX-056 no wall on the bottom edge"); the critter of the bottom row last: "APP-UX-053 APP-UX-043 the critters among the objects".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
