# APP-UX-062 — Z-order 19: An Object in Front of a Head Is Drawn Whole Over It

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
An object whose bottom row is below the head's row and whose drawing rises into the head's drawing (a street lamp, a longcase clock, a tree of the row below) is drawn whole over the head: wherever the object's drawing is opaque the head does not show, at every height of the head. Not on paper, not under the glass, not while the head drops in, and not inside a train car (APP-UX-067).

## Why
Owner, 2026-12-18, on output/scratch/more108/q2_bottom_book-detective-07-61.png (a street lamp of row 5 "trimmed at the top" behind the man of row 4), by multiple choice: "Object in front wins". From 2026-12-14 until then an object covered only the head's lowest quarter ("capped", docs/History.md).

## Acceptance Criteria
- [x] `test/widgets/object_front_test.dart`: "APP-UX-062 an object in front of a head is drawn whole over it" (the street lamp over Carl, the clock over Dan, book-detective-07-61).
- [ ] Judged on a phone

## Implementation
`cutHead` and `headFigureOf` in `lib/widgets/head_depth.dart`, called by `_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
