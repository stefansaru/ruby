# APP-UX-080 — No Critter Drawn Cut at the Edge of Its Frame, No Part That Comes and Goes

**Tags:** UX, Board, Art, Critters
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, the pigeon pecking)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
1. No frame of a critter's animation under `assets/art/life/` has an opaque pixel on its left, top or right edge: every part of the critter (head, beak, tail, wing tip, fin, whiskers, ears) is drawn whole inside its canvas. The bottom edge is the ground the feet stand on, and may be touched.
2. A motion that needs more room is drawn on a bigger canvas (48 pixels instead of 32), the critter at the same place over its feet and at the same pixel scale, so it looks the same size on the board: the board places a frame by its foot at the middle of its bottom edge and by its own width and height (`critterBox`), whatever its canvas.
3. A part of the critter does not come and go between the frames of one motion (whiskers in two frames of four, a leg missing in one): what the first frame shows, every frame shows, moved but not lost.

## Why
Owner, 2026-12-18 (phone): "The pigeon appeared for a brief moment, but during its pecking animation, it seems that the pigeon's head was clipped ... it appeared to be cut off." His answer to which ones to fix: "All cut ones". And then: "the mouse whiskers also are not present in every frame. Make sure the generated ones are ok and have no such issues." The PixelLab animations were made on canvases of 32 pixels, and a head bent down, a tail swung or a wing stretched ran past the edge and was lost.

## Acceptance Criteria
- [x] `test/widgets/critter_feet_test.dart`: no critter frame has an opaque pixel on its left, top or right edge (no exceptions).
- [x] Every animation checked frame by frame at 8x by eye (2026-12-18); the ones redrawn or finished are in docs/process/DoneLog.md.
- [ ] Judged on a phone

## Implementation
The frames in `assets/art/life/`; the feet table `lib/widgets/critter_feet.dart`, written again by `tool/make_critter_feet.py` after a redraw.

## Related Requirements
- [APP-UX-038](APP-UX-038.md) — the board's life (critters)
- [APP-UX-077](APP-UX-077.md) — a critter's shadow right under its feet
