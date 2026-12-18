# APP-UX-044 — Z-order 1: The Floors and Their Ground Under the Grid Lines

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
On every board (game, lesson, door scene, book picture) each area's floor, then the ground borders (two areas a shade apart, fringes, shores, snowy banks), the decor hills, a station's track, what the weather does to the floors and the reflections on ice and water are drawn before (under) every grid line. Nothing of these is ever drawn over a grid line.

## Why
Owner, 2026-12-11: "first floor, then grid lines, then objects from top to bottom"; the ground borders are the floor's own edges (docs/Borders.md 12.1, items 2 to 6, 2026-12-13).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-044 the floors under the grid lines".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
