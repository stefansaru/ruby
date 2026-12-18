# APP-UX-061 — Z-order 18: A Head Over Everything Behind It

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A head (with its looks and the thing to find) is drawn after (over) every floor, grid line, wall, object, critter, cable, shade, hint light and opening, except only what stands in front of it (APP-UX-062, APP-UX-063). Behind it means: an object whose bottom row is the head's row or a row above, the object the head is on (a bed two squares long), every critter, and every wall of a line at or above the head's row's top that is not a wall down the board of its own row.

## Why
Owner, 2026-12-11, round 2: "heads drawn last" (the heads are what the player reads); owner, 2026-12-13 night: "more realistic" depth (docs/Borders.md 12.1, item 17, 12.3).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart` ("APP-UX-061 the heads over every object and wall"), `test/widgets/heads_depth_test.dart` ("APP-UX-061 APP-UX-063 a head behind a front wall").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
