# APP-UX-077 — A Critter's Shadow Right Under Its Feet; None for a Flyer

**Tags:** UX, Board, Art, Critters
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the mouse in the Hall)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
1. A critter on the ground (every walker, the frog, the snail) stands with the lowest opaque pixels of its current frame on its foot: the empty rows under a frame's feet are taken off, frame by frame.
2. Its shadow lies right under those pixels: the oval's middle on their bottom edge, so its upper half is under them and touches them (no gap), and its middle across the middle of the drawn body. A crawler drawn from above (gecko, crab, ladybird) lies on its shadow: under the middle of its body, a little low.
3. A flyer in the air casts no shadow: the butterfly, the bee and the dragonfly always; the sparrow, the robin and the parrot while flying; the ladybird's flight; the frog at the top of its hop.
4. A sitting bird (the sparrow, the robin, the parrot, on the ground or on a perch) has a faint shadow right under its feet, by rule 2: it sits on something, and a bird with no shadow at all read as hovering (owner, 2026-12-12, "Bird seems to hover above that bush").
5. A swimmer has its ripples (APP-UX-068) and no shadow; a wader stands in the water, a stayer hangs or sits on a crown, the spider hangs on its thread: none of them casts one.

## Why
Owner, 2026-12-18 (phone, the mouse in the Hall, row 4): "the mouse shadow is too far under the mouse so the mouse looks like it's floating. Please ensure correct shadow placement under each critter." His answers: walkers' shadows right under their feet, touching; no shadow for flyers. The shadow lay on a fixed ground line under the drawing's bottom edge, and the drawings have up to seven empty rows under the feet (the mouse's gallop).

## Acceptance Criteria
- [x] `test/widgets/critter_feet_test.dart`: the feet table matches every frame as drawn; every grounded frame of every kind, both ways, stands on its foot with its shadow touching its lowest pixels; flyers in the air, swimmers, waders, stayers and the hanging spider have none; the owner's mouse.
- [ ] Judged on a phone

## Implementation
`critterPlant`, `critterGrounded`, `critterInAir`, `critterShadow` and `critterBox` in `lib/widgets/critters.dart`; the table `lib/widgets/critter_feet.dart`, written by `tool/make_critter_feet.py` (run it again after a critter is redrawn).

## Related Requirements
- [APP-UX-038](APP-UX-038.md) — the board's life (critters)
- [APP-UX-053](APP-UX-053.md) — a critter in depth order, its shadow with it
- [APP-UX-068](APP-UX-068.md) — a swimmer's ripples
