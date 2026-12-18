# APP-UX-057 — Z-order 14: The Ski Lift's Cables Over Every Object, Under Every Head

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The ski lift's cables are drawn after every object, wall and critter and before (under) the shade, every head and every mark.

## Why
A cable hangs high over the slope, so it crosses every object; the heads are what the player reads (docs/Borders.md 12.1, item 12; GEN-103, 2026-12-15).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-057 the ski lift's cables over the objects, under the heads".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
