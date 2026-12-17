# APP-UX-066 — Z-order 23: A Top Wall's See-through Face Shows the Chin Faintly

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A head standing just above a room's see-through top wall (against the outdoors, over the floor of the area behind) shows its chin faintly through the face: the face covers it, the floor behind does not take it out.

## Why
Owner, 2026-12-18, mockups output/scratch/more108/: "B, faint chin" (until then the floor took the chin out whole; docs/Borders.md 12.4).

## Acceptance Criteria
- [x] `test/widgets/chin_face_test.dart`: "APP-UX-066 a head above a room's see-through top wall".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
