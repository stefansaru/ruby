# APP-UX-073 — Z-order 30: The Red X of a Wrong Piece Last

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The red X of every piece on a wrong square is drawn after everything else on the board; under the glass it is drawn with its piece.

## Why
The emulator audit of 2026-12-12: hidden behind a counter's front on Normal 10 (APP-GAM-015; docs/Borders.md 12.1, item 24).

## Acceptance Criteria
- [x] `test/widgets/board_order_test.dart`: "APP-GAM-015 APP-UX-014 APP-UX-073 every head is 90% of its square".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
