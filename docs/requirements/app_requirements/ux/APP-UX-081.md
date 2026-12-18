# APP-UX-081 — Walls That Meet Join Into One Corner: No Opening Cuts a Corner

**Tags:** UX, Board, Art, Walls
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the car corner of cat-easy-112)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
1. Where a wall across the board and a wall down the board meet (an L or a T, at either end of the wall down), every pixel of the corner is wall: the wall down's whole width over the wall across's whole height (its span, `acrossSpan`). As before, the wall down is lengthened to the top or the foot of the walls across it meets (`sideSpan`, docs/Borders.md 13).
2. A door or a window in a wall down the board stays clear of every wall across meeting it at either end of its square, with 4 art pixels of wall (as much as a door leaves at a square's end, `doorFrom`) between the opening and that wall: moved up or down, as long as it is, if it fits; shortened to the room left if it does not (`sideOpening`). Away from walls across the openings stand where they did (a door 4 to 60 of its square, a window 20 to 44).

## Why
Owner, 2026-12-18, on `output/scratch/more116/side_walls_explained.png` (cat-easy-112, the red car below the Bank): "could you please check if the walls can be connected? please check besides the car rear and the square to the left of the car rear". On main that corner already joins (the wall down reaches the top of the Cafe's top wall since the top walls rose above their line that day; the mockup was older; the thin grey line left of the car is the grid line inside the Street). An audit of every pack's joins (`test/explore/walls_join_audit.dart`) found the corners that did not: since the top walls stand above their line (APP-UX-078) a top wall covers the lowest 19 or 29 art pixels of the square above it, where a door down the board ran to its 60th pixel and a window to its 44th; a station's bottom wall (a lip) reaches 9 pixels past its line, where a door starts at the 4th. The opening cut the wall down there, and the wall across covers only its own side of the line: half the corner was open (about one join in seven where a top wall meets a wall down from above).

## Acceptance Criteria
- [x] `test/widgets/border_paint_test.dart`: "APP-UX-081 walls that meet join into one corner; no door or window cuts it" (every pack's first cases, the walls alone on a clear canvas: no clear pixel in any corner; every opening clear of the walls across at its ends).
- [ ] Judged on a phone

## Implementation
`BorderPainter.sideOpening`, `sideRect` and `_side` in `lib/widgets/border_paint.dart`.

## Related Requirements
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
- [APP-UX-078](APP-UX-078.md) — every top wall wholly above its line
