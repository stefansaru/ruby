# APP-UX-016 — An Object With a Back Turns It to the Nearer Wall

**Tags:** UX, Look, Art
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
An object with a back (a bed's headboard, the backrest of a sofa, a chair, a seat or a bench, the body of an upright piano, a bath's taps, a worktop's splashback) is drawn with its back towards the nearer wall of its area, by mirroring its drawing left to right:

- **Which kinds**: `backedKinds` in `lib/data/settings.dart` (`KindSpec.backed`): bed, bunk, sofa, long sofa, piano, bathtub, kitchen worktop, chair, seat, bench. Judged from every drawing on 2026-12-02 (docs/Art.md section 12.23).
- **Where the back is drawn**: `drawnBacks` in `lib/widgets/facing.dart`, by drawing (`wide/bed_h1`, `objects/seat_2`): left or right. A drawing not listed is a front view with its back at the top (a sofa lying across, a bed lying down, an armchair); a mirror left to right cannot move that back, so it is drawn as it is.
- **The nearer wall** (`nearerWall`): a wall is the area's border or the grid's outline. On each row of the object the squares of its area are counted leftwards from its leftmost square and rightwards from its rightmost, up to the wall; each side takes its fewest; the side with fewer is the nearer one. As many each way: **the grid's edge wins a tie** (since 2026-12-07): when the wall beyond one side's fewest squares is the grid's outline (off the grid or a hole in it) on some row and the other side's is only an area's border, the back goes to the grid's edge; two borders or two edges in a tie (the middle of a room): drawn as it is. A cornered object is never mirrored (its shape would change).
- **Mirrored** (`mirrorBack`) exactly when the drawing's back is on the other side from the nearer wall. A mirror, not a turn: the light stays from the top.
- **A window seat** (GEN-080, since 2026-12-05): its standing drawings (`wide/window_seat_v1`, `_v2`) are in `drawnBacks` with the window at the left, but it is not a backed kind: it turns its window to the outer wall the generator set it on (`windowSeatFacing`, which asks `windowWall` in `lib/data/settings.dart` like the generator), not to the nearer wall. Owner, 2026-12-05, problem 108: "The window seat should be adjacent to the wall, perhaps flipped horizontally"; ruled "Generator + mirror". Lying across its window is at the top and it is drawn as it is. **Flush on the wall** (owner, same day: "directly on the edge and on a wall from the interior towards the outside"): the window of every drawing touches the side of its squares it is drawn on (1 pixel of 80 at most); the standing drawings had 6 and 7 pixels of floor before the window and were moved left by hand on the same day (docs/Art.md 12.53; `assets/art/hand_fixed.txt`), so mirrored they touch the right wall too.
- **On the wall** (since 2026-12-06): a window seat on an outer wall is drawn moved towards that wall (above lying across, left or right standing) until **the couch's back touches the inner edge of the grid's wall line**; its window, about a quarter of a square deep (rows 1 to 23 of 80 lying, the open casement columns 1 to 20 standing; measured with PIL on 2026-12-06), then lies over the line, 0.09 of a square, and past it, into the room beyond or the margin round the grid (`windowSeatShift`, `windowBands` in `lib/widgets/facing.dart`; objects are drawn over the walls). Owner, 2026-12-06, of `output/round_1206/window_zoom_right.png` (the window on the wall line, the couch a window's depth from it): "not the window must be touching the wall but the couch itself must be touching the wall"; asked where the window then goes, ruled "Spill past the wall" (not cut at the wall, not left out). *Why:* the seat is a couch under a window; the couch, not the window, stands against the wall, as the owner first said: "my expectation was that the wall in the object coincides with the wall in the grid". Seen on 2026-12-06: `output/round_1206/window_zoom_couch.png`, `facing_window_across.png`. Earlier the same day the window's outer edge lay on the line's outer edge (docs/History.md).
- **With the diving board's rule** (GEN-050, `mirrorAlong`): no kind is both mounted and backed (a test holds it); `Art.long` combines the two.
- **Everywhere the grid is drawn**: the game, a hint on the grid, and the printed books, which draw their maps with `CaseGrid`.
- **No change to the cases**: a matter of drawing only; the generator never asks, and the packs are the same. (The window seat's place is the generator's, GEN-080; only its mirror is drawing.)

## Why
Owner, 2026-12-02, of a book page (`input/problem36.png`, "The Second Whistle": a sofa at column 5, rows 1 and 2, with its back to the room and its seat facing the grid's edge; a bed on row 3 with its headboard away from the wall; a Second Class seat facing the wall): "The sofa placed towards the wall makes less sense, than a sofa flipped horizontally in this case. So does the bed. The bed should be flipped horizontally too. And so does the chair in second class. Perhaps we can flip horizontally certain objects, to look more realistic." Asked how: "Back to the nearest wall".

Owner, 2026-12-07, problem 114 (`input/problem114.jpeg`: a Cats sofa down column 4, rows 3 and 4, of a grid four wide, the Hall's border on its left on row 3 and the grid's edge on its right; a tie, so it was drawn as it is, its back to the room's inside): "if Couch is adjacent to grid border should be back against the grid because otherwise it looks weird." Asked which wall wins a tie, ruled "Grid edge wins a tie". *Why:* the grid's outline reads as the outside wall of the place, an inner border as a thin partition; furniture stands against the outside wall.

Until that day the facing of furniture did not depend on a wall (docs/Art.md 12.17: "a piece of furniture out in a room is ordinary"); a bed or sofa out in a room still is, and in the middle it stays as drawn.

Drawing is the view's business, so this is an APP requirement and lives in `lib/widgets/`; the list of kinds is data beside `mountedKinds` (agent's decision, 2026-12-02).

## Acceptance Criteria
- [x] The owner's page rebuilt by hand: the sofa, the bed and the blue seat are mirrored, the red seat (back already right) is not (`test/widgets/facing_test.dart`)
- [x] In the middle, round a corner, drawn from the front, or of a kind without a back: drawn as it is
- [x] Every drawing in the table exists and is of a backed kind; every backed kind has one; every one-square drawing of a backed kind is in the table; no kind is both mounted and backed
- [x] Every pack case (1200): no object without a back is turned; of 1596 backed objects 506 are mirrored (2026-12-02)
- [x] Seen in pictures: the owner's page and three pack cases, before and after (`output/shots/facing/compare_*.png`)
- [x] A standing window seat turns its window to the outer wall the generator set it on, a lying one is drawn as it is (`test/widgets/facing_test.dart`, the GEN-080 test, 2026-12-05); seen in pictures (`output/round_1205e/facing_window_right.png`, `facing_window_across.png`)
- [x] A window seat on an outer wall is moved so its window covers the wall line, lying and standing, left and right; not moved in the middle of a room; the measured window bands match the drawings (`test/widgets/facing_test.dart`, 2026-12-06); seen in pictures (`output/round_1206/facing_window_right.png`, `facing_window_across.png`)
- [x] A tie goes to the grid's edge over an area's border, left and right; two borders or two edges in a tie stay as drawn (`test/widgets/facing_test.dart`, 2026-12-07); every pack case (1800, 2026-12-07): of 2369 backed objects 2158 have a wall to turn to and 898 are mirrored (before the tie rule: 1730 and 738); seen in pictures (`output/p114/couch_before_after.png`, the owner's couch before and after)
- [x] An area drawing of a backed kind (`areaDrawings`) turns as the kind's own drawings do: the back-room cupboards standing (`wide/wardrobe_backroom_v1`, `_v2`) face into the room, as in Cats Easy 178's Laundry, where the owner saw one with its doors to the wall (2026-12-16); the larder shelves standing, drawn from the side, open to the room (`test/widgets/facing_test.dart`; pictures `output/scratch/more100/compare_wardrobe_wine_cat-easy-178.png`)
- [ ] Judged on a phone and in a printed book by the owner

## Implementation
`nearerWall`, `mirrorBack`, `drawnBacks`, `windowSeatOf`, `windowSeatFacing`, `windowSeatWall`, `windowSeatShift`, `windowBands` in `lib/widgets/facing.dart`; `backedKinds`, `KindSpec.backed`, `windowSeatKinds`, `windowWall` in `lib/data/settings.dart`; `Art.long` (its `back`) and `Art.objectName` in `lib/widgets/art.dart`; `_GridPainter._object` in `lib/widgets/case_grid.dart`.

## Related Tests
`test/widgets/facing_test.dart` (APP-UX-016 tests).

## Related Requirements
- [APP-UX-013](APP-UX-013.md) — Objects of One Kind Read as Two Things (which drawing is shown)
- [GEN-050](../../gen/GEN-050.md) — A diving board is fixed at the pool's edge (the other mirror)

## Related Docs
- [Art.md](../../../Art.md) sections 12.17 and 12.23
