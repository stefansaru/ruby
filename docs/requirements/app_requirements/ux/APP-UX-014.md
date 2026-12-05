# APP-UX-014 — A Face Is Shown Whole, Without a Disc

**Tags:** UX, Look, Art, Accessibility
**Status:** 🟡 Built, not judged on a phone (written 2026-12-01; a thing to find without white or gold since 2026-12-02; no outlines on a placed piece, every head 90% of its square, 2026-12-03; no edge round the silent piece, 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
In the heads view (APP-UX-008) a person, a cat, one of the Christmas cast and a thing to find are shown as their **whole drawing**, with **no disc, no circle and no white ground**: what is drawn is the drawing's own shape (the alpha of its image). The same on the board and on the cards in the panels under it.

- **Not placed** (a card): the drawing alone. One exception keeps a meaning visible: a head that **several people share** (only when a head file is missing) has an edge of the person's colour, the one thing that tells them apart.
- **What is to be found has nothing round it, in every mode** (since 2026-12-05): the silent piece drawn as a head (the mouse, the kitten), a thing to find (below), and the silent piece's lettered disc in letters view have **no edge at all**: no gold, no dark line, no ring. Until that day the silent head had a thin gold edge with a dark line outside it, and its lettered disc a gold ring.
- **Placed** (since 2026-12-03, owner, problem 47: "No background (white disc/halo) behind finds or heads", "No outlines at all"): the drawing **alone**, with no edge of any colour, no white and no gold, right or wrong; a wrong piece has a small X in the bottom-right corner of its square (APP-GAM-015). On the grid **every head is 90% of its square**, on a bare floor and on an object alike ("Every head the same size, on objects too: 90% of the square"); until then a head on an object was drawn smaller.
- **Letters view** (owner, 2026-12-03: "Neutral disc + corner X"): a placed letter is on one neutral disc colour whether right or wrong (no green or red), with no outline; a wrong one has the same red corner X as a head (APP-GAM-015).
- **On the cards under the grid the head is 68 logical pixels** (`cardPieceSize` in `lib/screens/case_screen.dart`), a lettered disc too: about 40% larger than the 48 it was (owner, 2026-12-04: "please also increase the head sizes of the portraits in the bottom half of the screen, they are currently too small"). The statements beside it keep more than 240 pixels of a phone 360 wide; a card of one statement grows by the head's extra height at most.
- **A thing to find** (a necklace, a wallet, a ball of wool, what is lost at Christmas): **no white halo and no gold edge**, ever (owner, 2026-12-02); since 2026-12-03 no green or red either. It is drawn in the same 90% of its square as a head, a little inside it (92% of that), as its drawings have no margin of their own.
- The looks (hat, glasses, scarf) are laid over the head and are part of its shape: the edge of a shared head goes round a hat's brim too.
- A head cut out of a whole figure (the fallback when a head file is missing) is still cut round: its square cut would show.
- The edge is the drawing grown by a pixel or two and tinted (a dilate filter on a layer, `_edge` in `lib/widgets/piece.dart`): worked out where the picture is drawn, so nothing is cached.

## Why
Owner, 2026-12-01, problem 31 (`input/problem31.jpeg`): show the whole face with no disc, no circle and no white background, using the image's alpha, on the board and on the cards. For right and wrong the owner chose "Outline hugging the face (Recommended)" from the options asked: a thin green outline following the face's own shape when right, red when wrong.

The gold of the silent piece and the colour of a shared head (the agent's decision, 2026-12-01): both were rings round a disc; with the disc gone they become edges of the same shape, so that their meaning is kept in the new style. The white outside the green or red (the agent's decision): a thin green edge alone vanished on grass in the pictures.

A thing without white or gold: owner, 2026-12-02, on the phone (`input/problem35.jpeg`): the necklace's "background looks nasty". The drawing (`assets/art/things/necklace.png`) is clean; the ground came from the edges grown round it, which filled the gaps between its pearls with a blotchy band (gold and dark on the card, white on the grid). A thing has its own shape and is never taken for a person, so the gold that marks the silent head says nothing it does not; the green or red stays, as it says right or wrong (APP-GAM-015). **Heads keep their white** (the agent's decision, 2026-12-02, asked to decide): a head is one compact shape, the white is a clean thin line round it, and without it a thin green edge was lost on a lawn (the pictures of 2026-12-01); a face is not full of gaps as a necklace is.

No edge round the silent piece: owner, 2026-12-05, problem 90: "Don't draw borders around objects that are supposed to be found. The mouse looks awful." The gold said "this one makes no statement", which its card already says in words (`Wording.silentLine`), and a find is told apart from the people by its drawing; the edge cost more in looks than it gave. The lettered disc loses its ring by the same words (the agent's reading of "objects that are supposed to be found": the silent piece is one in either view).

No cache (the agent's decision): the filter runs on the GPU for at most fifteen pieces; a picture kept per piece, size and standing would be the next step if a phone shows a slow frame (docs/Performance.md).

## Acceptance Criteria
- [x] The head (or disc) on every card is 68 pixels, heads and letters, and the statements keep more than 240 pixels at 360 wide (`test/screens/card_head_test.dart`, 2026-12-04); seen at 360x780 and 411x914 in the three modes (`output/pixel_try/shots_cards/`)
- [x] A head and a thing are drawn whole with nothing round them while they wait and once placed, right or wrong, clear where a disc would have been (`test/widgets/standing_test.dart`, 2026-12-03)
- [x] The silent piece has no edge while it waits nor once placed, as a head or as a lettered disc (`test/widgets/standing_test.dart`, 2026-12-05); a shared head has an edge of its colour while it waits
- [x] A thing to find has no white and no gold (`test/widgets/standing_test.dart`, 2026-12-02); seen in `output/shots/play_screen/8_necklace_waiting.png`
- [x] On the grid a head is 90% of its square on a floor and on an object (`test/widgets/standing_test.dart`, 2026-12-03)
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
- [APP-UX-029](APP-UX-029.md) — the head on a card centred on its drawn shape

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
- [History.md](../../../History.md) (heads in a ring)
