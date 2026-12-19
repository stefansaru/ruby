# APP-UX-063 — Z-order 20: A Wall in Front of a Head Covers at Most Its Lowest Quarter

**Tags:** UX, Board, Art, Z-order
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the z-order requirements)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**Replaced on 2026-12-19 by [APP-UX-088](APP-UX-088.md)** (owner, on the man in front of the Park café's door, hard-011): the walls in front are now laid over the whole head at half strength, the person seen through them; the quarter below is kept as `WallCover.quarter` and as the rule of 2026-12-13 to 2026-12-19. The walls in front of a head are still the ones listed here.

The walls in front of a head (of the two lines below its row's top: its room's lip, a low edge there, the top wall of the room below, the walls down the board of its own row and the next) cover the head only inside its lowest quarter (of its drawing's visible box); above that the head is whole over them. A window's pane in such a wall is a hole (APP-UX-064). Confirmed by the owner on 2026-12-18 (multiple choice on output/scratch/more110/walls_question.png: "B, lowest quarter"; the alternatives were the wall winning fully or a faint wall over the face).

## Why
Owner, 2026-12-13 night, on the mockups of output/scratch/more87/: "capped" ("more realistic", a chin behind a counter reads as standing behind it; every face whole enough to know). For walls this stays until the owner rules (question of 2026-12-18, output/scratch/more110/).

## Acceptance Criteria
- [x] `test/widgets/heads_depth_test.dart`: "APP-UX-061 APP-UX-063 a head behind a front wall" and "APP-UX-063 the band a head may lose".
- [ ] Judged on a phone

## Implementation
`headsInDepth`, `headCoverBand`, `cutHead` in `lib/widgets/head_depth.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-043](APP-UX-043.md) — the walls; the whole order: docs/Borders.md 12
