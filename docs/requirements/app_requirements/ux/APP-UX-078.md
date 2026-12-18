# APP-UX-078 — Z-order 34: Every Top Wall Stands Wholly Above Its Line

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the bed climbing the wall)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
1. A room's top wall (its face, on line r) stands wholly above its line: its foot on the line, its cap 19 art pixels above it between two rooms, 29 against the outdoors, 18 for a station's solid stone (at 64 art pixels a square). Nothing of it hangs into the room below.
2. The board's top wall does the same: it stands on the grid's top line and rises above the whole grid, over its margin; the screen leaves room above the grid for it (`headroomOf`).
3. Only a top wall against a train car stays inside its room, from its line down (the car's shell is left whole, docs/Borders.md 10), and the rest of that room's wall on the same line with it (one level, docs/Borders.md 16).
4. As before (APP-UX-049), the top wall is drawn under every object and critter of row r and below, so a bed on row 1 stands in front of a wall behind it; it is drawn over the objects and critters of the rows above, so it may cover the foot of an object or the chin of a head in the row above (a head at most in its lowest quarter, APP-UX-063).
5. A window in a top wall shows what stands behind it, at its own place (APP-UX-064, APP-UX-065); no floor of the square behind is laid under the rest of the wall, which stands over that square itself. A tab of an area name standing above a top wall stands on its cap (`tabFeetOf`).

## Why
Owner, 2026-12-18, phone screenshot of book-detective-01-09 (the Bedroom's bed on row 1 rose over the board's top wall, which hung into row 1): "the top wall on the top row should be at the top row line, and slightly overflowing above the whole grid. This way, the bed on the first row won't look as if it were climbing the wall." On the mockups `output/scratch/more116/top_walls_*.png`, by multiple choice: "C" (every top wall wholly above its line), having seen the side effect on normal-106 (a wall over the chin of a head on row 2). Until then a wall between two rooms was centred on its line and the board's top wall hung 29 art pixels into row 1 (docs/History.md).

## Acceptance Criteria
- [x] `test/widgets/border_paint_test.dart`: "APP-UX-078 every top wall stands wholly above its line, the board's top wall too" (every face's span ends on its line; against a car it starts there).
- [x] `test/widgets/tall_top_row_test.dart`: "APP-UX-078 the screen leaves room above the grid for the board's top wall".
- [ ] Judged on a phone

## Implementation
`BorderPainter._faceTop`, `_faceInside`, `_face`, `acrossSpan` and `wallBands` in `lib/widgets/border_paint.dart`; `tabFeetOf` in `lib/widgets/area_tabs.dart`; `headroomOf` in `lib/widgets/grid_headroom.dart`.

## Related Requirements
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
- [APP-UX-049](APP-UX-049.md) — a back wall under every object and critter of its row
- [APP-UX-063](APP-UX-063.md) — a wall in front of a head covers at most its lowest quarter
