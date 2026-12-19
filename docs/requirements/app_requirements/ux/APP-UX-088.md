# APP-UX-088 — Z-order 36: A Head Behind a Wall Shows Through It

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every wall in front of a head (the walls of APP-UX-063: its room's lip, a low edge there, the top wall of the room below with its doors and windows, the walls down the board of its own row and the next) is drawn **over the whole head at half strength**: the person stands behind the wall and is seen through it, the chin, the neck and the shoulders included. Nowhere is the head wholly hidden by a wall, and nowhere is the wall missing over it. A window's pane stays a hole (APP-UX-064). Objects in front are not changed by this rule (APP-UX-062). Not on paper, not under the glass, not while the head drops in, not inside a train car (APP-UX-067).

**The scenario that set it:** hard-011, the Park: the man in the grey hat on the path (row 4, column 3), the café's closed door in the wall on the line below him. He is drawn behind the door, seen through it.

## Why
Owner, 2026-12-19, on the feature graphic drawn from hard-011: "The person with the gray hat, with a red band on the hat, in front of the door. Appears to be behind the door, but not quite, his chin is cropped out", then "That man should be shown behind the door, not like that ... We should fix this issue inside the app", with a requirement and a test for the scenario. Shown three looks drawn by the game (output/scratch/more134/options.png: the quarter of before, the wall whole over him, the wall half see-through over him), he chose the see-through one, "but also the part from the chin down to the neck and shoulders should be shown transparently. Now it is still missing, there is a line at the shoulder area", for every wall in front. Until then the walls took out the head's lowest quarter wholly (APP-UX-063, "B, lowest quarter", 2026-12-18), which read as a cut chin.

## Acceptance Criteria
- [x] `test/widgets/head_behind_wall_test.dart`: the man of hard-011 is covered by the door (he is behind it), his lowest quarter too, and no pixel of him is wholly hidden
- [x] The same test shows the quarter of before hid part of him wholly
- [x] Seen in a picture (output/scratch/more135/before_after.png)
- [ ] Judged on a phone by the owner

## Implementation
`WallCover.through`, the default of `wallCover`, and `cutHead` in `lib/widgets/head_depth.dart` (the walls in front take the head out at `wallFaint`, 0.5, over its whole box); called by `_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-063](APP-UX-063.md) — the walls in front of a head (the quarter, which this replaces)
- [APP-UX-062](APP-UX-062.md) — an object in front of a head, unchanged
- [APP-UX-064](APP-UX-064.md) — a window's pane is a hole
