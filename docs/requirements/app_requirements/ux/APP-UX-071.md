# APP-UX-071 — Z-order 28: A Hint's Marks, the Glass and the Celebration Over the Pieces

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A hint's marks (ticks, rings, the green pulse), then the magnifying glass, then the solved celebration are drawn after (over) every piece and cross, and before the tabs of the area names and the red X. A wrong piece under the glass keeps its X with it, under the ring (APP-GAM-015).

## Why
The player must see a hint's mark and the glass over what they point at (docs/features/Hints.md; APP-GAM-016; docs/Borders.md 12.1, items 20 to 22).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-071 a hint's marks, then the glass, then the celebration ..." (2026-12-18).
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
