# APP-UX-064 — Z-order 21: A Window Shows What Stands Behind It, Heads Included, Under Its Tint

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A window's pane is a hole in its wall with a light glass tint, showing what really stands behind it at its own place, not shifted: in a room's top wall, the floor of the area behind and the object and critters of the square behind drawn again; in a front wall or a wall down the board, what the board drew before the wall. A head behind the wall shows through the pane (in the part the wall may cover, APP-UX-063), under the glass; the wall round the pane still covers it.

## Why
Owner, 2026-12-14, R26-1: "the real rendered pixels behind it show"; 2026-12-15: "Nothing shifted ... should appear directly behind"; 2026-12-18, easy-068: "the window shows the floor, where it should show part of her chin and neck" (docs/Borders.md 12.4).

## Acceptance Criteria
- [x] `test/widgets/window_head_test.dart` (the two tests starting "APP-UX-064"), `test/widgets/front_window_test.dart` (the two tests starting "APP-UX-064"), `test/widgets/zorder_test.dart` ("APP-UX-064 a window shows what stands behind it").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
