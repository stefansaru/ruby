# APP-UX-079 — Z-order 35: A Table's Tops Rise Over the Board's Top Wall

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the bowl on normal-106's worktop)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The things laid on a table of row 1 (its tops, APP-UX-054) are not cut at the board's top edge: what rises past the table's squares shows whole over the board's top wall, as it does over a wall between two areas. Nothing at a wall cuts a top; each top is still kept to its table's own squares across. The screen leaves room above the grid for the highest top of row 1 (`headroomOf`).

## Why
Owner, 2026-12-18, on `output/scratch/more116/bowl_options.png` (normal-106: a blue bowl at the back edge of the Kitchen's worktop on row 1, column 6, cut by the board's top frame), by multiple choice: "Rise over the top wall, add a requirement and test for it". This reverses, for the tops, the gameplay audit of 2026-12-12 (A-18: the worktop's bowls drawn over the board's top frame on Easy 1), under which the tops were cut half a wall down under the board's top frame (docs/History.md).

## Acceptance Criteria
- [x] `test/widgets/board_audit_test.dart`: "APP-UX-079 a row-1 table's top rises whole over the board's top wall" (the clip of its top starts a square above the board's top line).
- [ ] Judged on a phone

## Implementation
`BoardObjects._topCut` and `paintLayout` in `lib/widgets/board_objects.dart`; `headroomOf` in `lib/widgets/grid_headroom.dart`.

## Related Requirements
- [APP-UX-054](APP-UX-054.md) — a table's tops drawn with it, not cut by a wall at its top
- [APP-UX-078](APP-UX-078.md) — every top wall stands wholly above its line
