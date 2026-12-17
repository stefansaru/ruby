# APP-UX-053 — Z-order 10: A Critter in Depth Order, Under Every Head

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A critter (with its soft shadow) is drawn after the walls and objects of the row its foot stands in (a bird on a tree's crown: the crown's row) and those of the rows above, and before every object and front wall of the rows below. A critter is drawn before (under) every head; it never comes onto a square with a head.

## Why
Owner, 2026-12-14, R26-2: "a wall or object lower on the board hides it" (docs/Borders.md 12.1, item 10; docs/features/BoardLife.md 14).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-053 the critters among the objects and the walls" and "APP-UX-050 APP-UX-053 a front wall in front of a moving critter".
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
