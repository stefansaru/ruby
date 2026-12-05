# APP-UX-029 — A Card Under the Grid Is Centred: the Head on Its Shape, the Words on the Head, Each Line on Its Mark

**Tags:** UX, Look, Case screen, Art
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A person's card under the grid (`PersonCard` in `lib/screens/person_card.dart`) is laid out round one middle:

- **The head on its drawn shape.** The head (or the find's drawing) is moved in its 68-pixel box (APP-UX-014) so that the middle of its **drawn shape** is the middle of the box: the shape is the box of the picture's pixels at least half opaque, measured **once per picture** and kept (`ShapeCentres` in `lib/widgets/shape_centre.dart`; `shapeShift` in `lib/widgets/piece.dart`). The heads are drawn at different heights in their pictures: Ben's shape is centred at 0.52 of its height, most others' at 0.56 to 0.57, the mouse's at 0.59. Until a picture is measured it is drawn centred as before; a letter, a head cut out of a figure and a turned head are drawn as before. The X of a wrong piece stays in the corner of the box.
- **The words on the head.** The name and the statements are one block, centred on the head's height; when the block is the taller, the head is centred on it.
- **The words 10% larger.** The name and every line of the card are 10% larger than the body text of the screen (`cardTextFactor` in `lib/screens/person_card.dart`); the general statements and the rule lines above the cards keep their size.
- **Each line on its mark.** A statement's tick, cross or ring, a rule's lightbulb and the cross of a wrong square stand in a 20-pixel box centred on the middle of the first line of their words, whichever of the two is the taller (`MarkedLine`); until then both were set at the top and the words sat low beside the ring.

## Why
Owner, 2026-12-05, problem 91: "Cora and Ben are not centered vertically in their panel", and problem 94: "Text in the panels should be slightly bigger and aligned with the circle"; ruling "Centre all + 10%" the same day. *Why measure the shape and not move Ben alone* (the agent's decision): every head is drawn a little differently in its picture, and a measured centre stays right for the heads still to be drawn (docs/Art.md 12.44, each drawing at its own resolution). *Why measure once and keep it*: reading a picture's pixels is slow beside drawing it; a card is drawn on every frame of a placement. *Why only the cards*: the problem was seen on the cards; the heads on the grid are drawn from the same pictures and are off by the same share of a smaller square (a pixel or two), and are left for the owner to judge (reported 2026-12-05).

## Acceptance Criteria
- [x] A head whose shape sits high or low in its picture is drawn with its shape in the middle of the card's box; a letter is not moved (`test/screens/card_centre_test.dart`, 2026-12-05)
- [x] The name and statements are centred on the head; the card's words are 10% larger; each mark is centred on its line's first line (`test/screens/card_centre_test.dart`, 2026-12-05)
- [x] Seen in pictures at 411 by 914, a Cats case and a Detective case with Cora and Ben (`output/round_1205b/view/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`PersonCard`, `CardPiece`, `MarkedLine`, `cardTextFactor` in `lib/screens/person_card.dart`; `ShapeCentres` in `lib/widgets/shape_centre.dart`; `PieceView.shapeCentre` and `shapeShift` in `lib/widgets/piece.dart`.

## Related Requirements
- [APP-UX-014](APP-UX-014.md) — A Face Is Shown Whole, Without a Disc (the 68-pixel head of a card)
- [APP-UX-027](APP-UX-027.md) — A Case's Rules Are Plain Sentences Behind a Lightbulb (the bulb on its line)

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
- [Art.md](../../../Art.md)
