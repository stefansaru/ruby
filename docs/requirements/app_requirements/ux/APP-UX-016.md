# APP-UX-016 — An Object With a Back Turns It to the Nearer Wall

**Tags:** UX, Look, Art
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
An object with a back (a bed's headboard, the backrest of a sofa, a chair, a seat or a bench, the body of an upright piano, a bath's taps, a worktop's splashback) is drawn with its back towards the nearer wall of its area, by mirroring its drawing left to right:

- **Which kinds**: `backedKinds` in `lib/data/settings.dart` (`KindSpec.backed`): bed, bunk, sofa, long sofa, piano, bathtub, kitchen worktop, chair, seat, bench. Judged from every drawing on 2026-12-02 (docs/Art.md section 12.23).
- **Where the back is drawn**: `drawnBacks` in `lib/widgets/facing.dart`, by drawing (`wide/bed_h1`, `objects/seat_2`): left or right. A drawing not listed is a front view with its back at the top (a sofa lying across, a bed lying down, an armchair); a mirror left to right cannot move that back, so it is drawn as it is.
- **The nearer wall** (`nearerWall`): a wall is the area's border or the grid's outline. On each row of the object the squares of its area are counted leftwards from its leftmost square and rightwards from its rightmost, up to the wall; each side takes its fewest; the side with fewer is the nearer one. As many each way (the middle of a room, or walls on both sides): drawn as it is. A cornered object is never mirrored (its shape would change).
- **Mirrored** (`mirrorBack`) exactly when the drawing's back is on the other side from the nearer wall. A mirror, not a turn: the light stays from the top.
- **With the diving board's rule** (GEN-050, `mirrorAlong`): no kind is both mounted and backed (a test holds it); `Art.long` combines the two.
- **Everywhere the grid is drawn**: the game, a hint on the grid, and the printed books, which draw their maps with `CaseGrid`.
- **No change to the cases**: a matter of drawing only; the generator never asks, and the packs are the same.

## Why
Owner, 2026-12-02, of a book page (`input/problem36.png`, "The Second Whistle": a sofa at column 5, rows 1 and 2, with its back to the room and its seat facing the grid's edge; a bed on row 3 with its headboard away from the wall; a Second Class seat facing the wall): "The sofa placed towards the wall makes less sense, than a sofa flipped horizontally in this case. So does the bed. The bed should be flipped horizontally too. And so does the chair in second class. Perhaps we can flip horizontally certain objects, to look more realistic." Asked how: "Back to the nearest wall".

Until that day the facing of furniture did not depend on a wall (docs/Art.md 12.17: "a piece of furniture out in a room is ordinary"); a bed or sofa out in a room still is, and in the middle it stays as drawn.

Drawing is the view's business, so this is an APP requirement and lives in `lib/widgets/`; the list of kinds is data beside `mountedKinds` (agent's decision, 2026-12-02).

## Acceptance Criteria
- [x] The owner's page rebuilt by hand: the sofa, the bed and the blue seat are mirrored, the red seat (back already right) is not (`test/widgets/facing_test.dart`)
- [x] In the middle, round a corner, drawn from the front, or of a kind without a back: drawn as it is
- [x] Every drawing in the table exists and is of a backed kind; every backed kind has one; every one-square drawing of a backed kind is in the table; no kind is both mounted and backed
- [x] Every pack case (1200): no object without a back is turned; of 1596 backed objects 506 are mirrored (2026-12-02)
- [x] Seen in pictures: the owner's page and three pack cases, before and after (`output/shots/facing/compare_*.png`)
- [ ] Judged on a phone and in a printed book by the owner

## Implementation
`nearerWall`, `mirrorBack`, `drawnBacks` in `lib/widgets/facing.dart`; `backedKinds`, `KindSpec.backed` in `lib/data/settings.dart`; `Art.long` (its `back`) and `Art.objectName` in `lib/widgets/art.dart`; `_GridPainter._object` in `lib/widgets/case_grid.dart`.

## Related Tests
`test/widgets/facing_test.dart` (APP-UX-016 tests).

## Related Requirements
- [APP-UX-013](APP-UX-013.md) — Objects of One Kind Read as Two Things (which drawing is shown)
- [GEN-050](../../gen/GEN-050.md) — A diving board is fixed at the pool's edge (the other mirror)

## Related Docs
- [Art.md](../../../Art.md) sections 12.17 and 12.23
