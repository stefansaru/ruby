# APP-UX-070 — Z-order 27: The Crosses Over the Heads, the Objects and the Walls

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The crosses, the game's and the player's, are drawn after (over) every object, wall, head and the weather.

## Why
Since 2026-12-11 after the heads: a cross is only on an empty square, so it covers no head; only the weather sees the change (APP-GAM-017; docs/Borders.md 12.1, item 19).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-070 the crosses over the heads, the objects and the walls".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
