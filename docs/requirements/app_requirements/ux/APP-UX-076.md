# APP-UX-076 — Z-order 33: The Door Scenes and the Book Pictures Keep the Same Order

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The three door scenes of the main page and the books' board pictures are drawn by the same grid painter (`CaseGrid`, `scene` and `onPaper`), so every z-order requirement of the board holds on them, apart from APP-UX-067 on paper.

## Why
Owner, 2026-12-14: "each door shows a tiny board scene in the game's own art" (APP-UX-017); the books from the same engine (docs/features/Books.md); owner, 2026-12-18: the check covers "the three door scenes" and "the book pictures".

## Acceptance Criteria
- [x] `test/widgets/door_scene_test.dart` ("APP-UX-017 APP-UX-076 each door builds its scene": a `CaseGrid` with `scene`), `test/widgets/object_front_test.dart` ("APP-UX-067 APP-UX-076 a head on paper (a book picture) is whole").
- [ ] Judged on a phone

## Implementation
`_GridPainter._paintAll` in `lib/widgets/case_grid.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
