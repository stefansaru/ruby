# APP-UX-051 — Z-order 8: Every Object and Critter in Front of the Walls Down the Board of Its Rows

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements; amended the same day, "G, everywhere")
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A wall down the board in row r is drawn before (under) every object and critter whose bottom or foot stands in row r or below, with the top line of its row: an object two or more rows tall is in front of the side walls of every row it covers, and a one-row object (a garden bench) in front of the side walls of its row. It is drawn after (over) the objects and critters of the rows above.

## Why
Owner, 2026-12-18, on `output/scratch/more116/side_walls_explained.png` (a corner sofa on the phone "appears behind the wall on row 3, but in front of the wall in row 2"), by multiple choice: "G, everywhere". This reverses his ruling of 2026-12-15 01:43 (a town's Square: "The garden bench appears to be overlaping the wall. It should be displayed behind the wall"), under which a side wall was drawn over the objects of its own row, so a two-row object was under the wall on its bottom row and over it on its upper row (docs/History.md; docs/Borders.md 12.1, item 10).

## Acceptance Criteria
- [x] `test/widgets/zorder_test.dart`: "APP-UX-051 every object in front of the walls down the board of its rows" (the sofa of rows 1 and 2 over the side walls of both rows, the car of row 4 over those of row 4) and "APP-UX-051 a one-row garden bench in front of the side wall beside it".
- [ ] Judged on a phone

## Implementation
`BorderPainter.byLine` in `lib/widgets/border_paint.dart` (a wall down the board with the top line of its row); `_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
