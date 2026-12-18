# APP-UX-069 — Z-order 26: The Weather Over the Objects and the Heads, Under the Crosses

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Rain and snow are drawn over the squares in the open only, after (over) every object and head and before (under) every cross, hint mark, the glass and the tabs; never over a wall's band.

## Why
docs/ArtStyle.md 11 (2026-12-11); behind the walls since 2026-12-14 (docs/Borders.md 12.1, item 18, section 16).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-069 the rain over the objects and the heads".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
