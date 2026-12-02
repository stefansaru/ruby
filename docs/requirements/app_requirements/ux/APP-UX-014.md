# APP-UX-014 — A Face Is Shown Whole, Without a Disc

**Tags:** UX, Look, Art, Accessibility
**Status:** 🟡 Built, not judged on a phone (written 2026-12-01; a thing to find without white or gold since 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
In the heads view (APP-UX-008) a person, a cat, one of the Christmas cast and a thing to find are shown as their **whole drawing**, with **no disc, no circle and no white ground**: what is drawn is the drawing's own shape (the alpha of its image). The same on the board and on the cards in the panels under it.

- **Not placed** (a card): the drawing alone. Two exceptions keep a meaning visible: the **silent piece** (the victim, the mouse, the thing to find) has a thin **gold edge** following its shape, with a dark line outside it; a head that **several people share** (only when a head file is missing) has an edge of the person's colour, the one thing that tells them apart.
- **Placed**: a thin edge of **green** (right) or **red** (wrong) follows the drawing's shape, with a thin white edge outside it so that green shows on a lawn and red on a carpet. The silent piece keeps its gold just inside the green or red. A wrong piece also has its cross (APP-GAM-015).
- **A thing to find** (a necklace, a wallet, a ball of wool, what is lost at Christmas) is the exception (owner, 2026-12-02): **no white halo and no gold edge**, ever. While it waits it is its drawing alone; placed, only the thin green or red edge hugs it (and the cross badge when wrong).
- The looks (hat, glasses, scarf) are laid over the head and are part of its shape: the edge goes round a hat's brim too.
- A head cut out of a whole figure (the fallback when a head file is missing) is still cut round: its square cut would show.
- The edge is the drawing grown by a pixel or two and tinted (a dilate filter on a layer, `_edge` in `lib/widgets/piece.dart`): worked out where the picture is drawn, so nothing is cached.

## Why
Owner, 2026-12-01, problem 31 (`input/problem31.jpeg`): show the whole face with no disc, no circle and no white background, using the image's alpha, on the board and on the cards. For right and wrong the owner chose "Outline hugging the face (Recommended)" from the options asked: a thin green outline following the face's own shape when right, red when wrong.

The gold of the silent piece and the colour of a shared head (the agent's decision, 2026-12-01): both were rings round a disc; with the disc gone they become edges of the same shape, so that their meaning is kept in the new style. The white outside the green or red (the agent's decision): a thin green edge alone vanished on grass in the pictures.

A thing without white or gold: owner, 2026-12-02, on the phone (`input/problem35.jpeg`): the necklace's "background looks nasty". The drawing (`assets/art/things/necklace.png`) is clean; the ground came from the edges grown round it, which filled the gaps between its pearls with a blotchy band (gold and dark on the card, white on the grid). A thing has its own shape and is never taken for a person, so the gold that marks the silent head says nothing it does not; the green or red stays, as it says right or wrong (APP-GAM-015). **Heads keep their white** (the agent's decision, 2026-12-02, asked to decide): a head is one compact shape, the white is a clean thin line round it, and without it a thin green edge was lost on a lawn (the pictures of 2026-12-01); a face is not full of gaps as a necklace is.

No cache (the agent's decision): the filter runs on the GPU for at most fifteen pieces; a picture kept per piece, size and standing would be the next step if a phone shows a slow frame (docs/Performance.md).

## Acceptance Criteria
- [x] A head and a thing are drawn whole with nothing round them while they wait, and with a green or red edge hugging their shape once placed, clear further out and where a disc would have been (`test/widgets/standing_test.dart`)
- [x] The silent piece keeps its gold edge waiting and inside the green placed; a shared head has an edge of its colour
- [x] A thing to find has no white and no gold: nothing round it while it waits, only the thin green or red placed (`test/widgets/standing_test.dart`, 2026-12-02); seen in `output/shots/play_screen/8_necklace_waiting.png`, `9_necklace_placed.png`, `10_necklace_wrong.png`
- [x] Seen in pictures at phone size (`test/screens/view_round_shots_test.dart`, `output/shots/view_round/`)
- [ ] Judged on a phone by the owner, on every floor (docs/testing/ManualTestPlan.md MT-31)

## Implementation
`paintPiece`, `_paintFigure`, `_edge` in `lib/widgets/piece.dart`; used by `_GridPainter` (`lib/widgets/case_grid.dart`) and `PieceView` on the cards (`lib/screens/case_screen.dart`).

## Related Tests
`test/widgets/standing_test.dart`; the pictures of `test/screens/view_round_shots_test.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — A Person Is a Head or a Letter
- [APP-GAM-015](../gam/APP-GAM-015.md) — Right or Wrong Is Shown at Once
- [APP-ACC-001](../acc/APP-ACC-001.md) — Nothing by Colour Alone

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
- [History.md](../../../History.md) (heads in a ring)
