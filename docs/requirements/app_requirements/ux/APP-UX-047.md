# APP-UX-047 — Z-order 4: The Shadows in One Layer, Under Every Object

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The shadows of every standing object are drawn as one layer, after the grid lines and the car shells and before (under) every wall across, object, critter and head of the board.

## Why
docs/ArtStyle.md 10 (2026-12-11): a shadow lies on the floor, so no object is ever under another's shadow (docs/Borders.md 12.1, item 9).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-047 the shadows under every object".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
