# APP-UX-043 — Borders Without Black Lines: Walls, Low Edges and Soft Blends by the Two Areas' Kinds

**Tags:** UX, Board, Art, Readability
**Status:** 🟡 Built, not judged on a phone (2026-12-13, branch `bravo-borders`; not on main until the owner's word)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
With the switch `drawnBorders` on (the default on the branch), the board draws no dark line on an
area border. Every edge between two squares of different areas gets one decision of the borders
planner, from the two areas' classes (docs/Borders.md 2 and 3): a room's tall wall (a cap and a 34 px
see-through face hanging into the room below over the floor of the area behind; an 18 px solid lip at
a room's bottom; an 8 px cap down the board; inside the room against anything but a room, on the line
between two rooms, split in two materials between two buildings), a train car's shell (the station's),
a low edge at most 16 px tall on its owner's side, a soft blend of the two grounds on the lower or
wetter side, or, on one ground, the second area a shade apart. On the grid's outline and beside a
missing square a room has its outer wall, as its other outer walls (its windows and doors in it, a
window there opening on the page; no wall on the board's bottom edge since 2026-12-18, APP-UX-056); nothing is
drawn there for the outdoors (owner, 2026-12-13). An open door is a gap in its wall; a closed door is
drawn in it; a window is an opening with a sill, with no sunlight on the floor (owner, 2026-12-13). The
grid lines are a light line between two dark ones, on the floor only. The walls across the board are
drawn with the objects (a face behind the objects of its room's top row, a lip in front of those at
its bottom); since 2026-12-15 a wall down the board after the objects of its row, the critters
among them in depth order, a window a tinted hole showing what stands behind it; the heads after
every border, in depth order (the walls capped at a quarter, an object in front whole, APP-UX-062,
APP-UX-063). The whole order: APP-UX-044 to APP-UX-076 and docs/Borders.md 12. Off, the
board is as before.

## Why
Owner, 2026-12-12: "let's think of ways to draw borders without using the black lines ... we could
create a table of connections between area types or room types, and ensure at each combination we
have compatible type of wall"; his rulings R1 to R6 and his answers to Q1 to Q4 of the same day
(docs/Borders.md); the bravo plan of that night: the borders code on its own branch, judged on the
phone before it goes in. The switch keeps the old look for the tests that read it and as a fallback.

## Acceptance Criteria
- [x] Every edge of every case of the three modes' packs has one decision; a room walled on the outline, the outdoors open; every piece a decision names exists; low edges at most 16 px; open doors are gaps (`test/widgets/border_plan_test.dart`)
- [x] Rooms own their walls, the face in the lower room, party walls split; the outdoor pairs; the shade apart in two colours; the area classes (`test/widgets/border_plan_test.dart`)
- [x] On the pixels of two boards: the face, the gap, an object over the wall behind it, the lip, a room's wall on the outline and the outdoors open, a head over the walls (on the edge too), the shore; the old look behind the switch (`test/widgets/border_paint_test.dart`)
- [x] Pictures of the smallest and largest case of every place of the three modes, before and after (`output/scratch/more68/`, round 3 `output/scratch/more79/`, `test/widgets/border_shots_test.dart`)
- [ ] Judged on a phone

## Implementation
`lib/data/borders.dart` (the area classes, the buildings), `lib/widgets/border_plan.dart`
(`BorderPlan`, `EdgeBorder`, `outdoorRule`), `lib/widgets/border_paint.dart` (`BorderPainter`,
`drawnBorders`), called by `_GridPainter` in `lib/widgets/case_grid.dart`; `BoardGround.floorOfSquare`
in `lib/widgets/board_ground.dart`; the pieces in `assets/art/borders/` by
`tool/pixellab/fix_borders.py`; the contact sheets by `tool/pixellab/border_sheet.py`.

## Related Tests
`test/widgets/border_plan_test.dart`, `test/widgets/border_paint_test.dart`,
`test/widgets/border_shots_test.dart` (pictures, with RUBY_SHOTS).

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-037](APP-UX-037.md) — the shade of the rooms and their lights
- [APP-UX-038](APP-UX-038.md) — the doors drawn open
