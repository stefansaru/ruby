# APP-UX-058 — Z-order 15: The Shade and the Lamps' Light Over the Room, Under the Heads

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The shade of the rooms and the light of their lamps is drawn after (over) the floors, the walls, the objects and the critters and before (under) every hint light, opening, head and mark. A lamp's light stays in its own area; only the day of a window goes on through a door. No wall casts a shadow.

## Why
APP-UX-037; owner, 2026-12-14, R26-13: the Hall's floor lamps lit the Garage and the Bedroom across the wall; owner, 2026-12-10: "Yes, through a door" (docs/Borders.md 12.1, item 14).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart` ("APP-UX-058 the shade over the objects and walls, under the heads"), `test/widgets/grid_light_test.dart` ("APP-UX-058 APP-UX-037 a light stops at the walls of its room").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
