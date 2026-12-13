# APP-UX-020 — Motion: Short, Skippable, Still With Reduced Motion

**Tags:** UX, Motion, Sound, Accessibility
**Status:** 🟡 Built (phase 1: the doors, the door opening, the list rows; phase 2: the board, placing, solved), not judged on a phone (written 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game moves in a few small, quick ways that show where a thing comes from or where it goes. The owner's words and choices (2026-12-04, night; `output/round_1203/decisions.md`):

- "When the main page loads, the 3 panels land gradually from left and right (randomly) in 1 sec. maybe we would need a new popping sound."
- "when a new board appears ... a small animation when the board is drawn gradually, but fast, e.g. 1-2 seconds, in which the objects appear from left/right/top/bottom and land in their designated spots" -> chosen: "From the nearest edge" (floors and walls sweep in first, each object flies in from the board edge nearest to it, a tiny bounce, a soft pop per landing).
- More animations chosen the same night: "Door opens into the mode"; "Piece placement bounce" (and a shake when wrong); "Solved celebration"; "List rows slide in".

### Rules for every animation (the agent's, 2026-12-04, from the owner's "fast" and "1 sec")
- **Reduced motion**: with the phone's reduced motion (`MediaQuery.disableAnimations`; the game has no setting of its own) nothing moves: every thing is at once where it ends, and a sound that marks a landing is not played (nothing landed).
- **Short**: none lasts more than 1 s, but the board's drawing (at most 2 s, owner: "1-2 seconds").
- **A tap finishes it**: a touch during an animation puts everything at its end at once; the touch itself still does what it does (it is never eaten).
- **Input is never blocked**: what moves can be touched where it will land, from the first frame (it is drawn moving, it is touched in its place), so a fast player loses nothing.
- **Plays once**: an animation of arrival plays when its screen or list is first shown, not again when the player comes back to it from a screen above.
- *Why:* the owner asked for motion that is "fast"; a puzzle game is played hundreds of times, so motion that holds the player up or repeats on every return would tire. Reduced motion is an accessibility setting the player chose on the phone.

### Phase 1 (built 2026-12-04)
- **The doors land** (owner: "the 3 panels land gradually from left and right (randomly) in 1 sec"): when the main page first shows, each door slides in from the left or the right edge of the screen, its side drawn at random from a seed chosen once per launch (`HomeScreen.landingSeed`), one after another (a door starts 180 ms after the one above it, each takes 600 ms, all three in by 960 ms), with a small settle: it runs a few pixels past its place and comes back (`HomeScreen.landing`). A soft pop (`door_land`) as each lands, when its file exists.
- **A door opens into its mode** (owner: "Door opens into the mode"): the mode's list grows out of the door that was tapped, from the door's rectangle to the whole screen, in 320 ms (`DoorRoute`); Back shrinks it into the door again (280 ms). With reduced motion the list is simply there.
- **The rows of a list slide in** (owner: "List rows slide in"): when a mode's list opens, and each time another tab is shown, its rows slide in from the right and fade in one after the other, 40 ms apart, each in 160 ms, all of them in by 400 ms (`SlideInRows`); the rows further down, built later by scrolling, are simply there.

### Phase 2 (built 2026-12-04)
- **The board is drawn** ("From the nearest edge"; `BoardEntrance`): when a case opens, the floors, grid lines, walls, numbers and names sweep in from the top left corner along a diagonal in 300 ms; then each object (a long one as one piece), in the order of its first square from the top left, flies in from the board edge nearest to it, starting just off the board on that side, and lands with a tiny squash (380 ms each, three quarters travel and a quarter bounce), 70 ms after the one before, fewer ms apart when there are many, so that the last is in by 1.8 s at most. An object's name (when it has no drawing) shows once it has landed. Each object brings its shadow with it, in step (`BoardCast.each`, `paintShadowsInFlight`, both moved by `flownTo`): never before the object comes in, never left behind as it lands (owner, 2026-12-13: "When objects are placed when the grid is initialized, we should show them coming with their shadow too"; until then the shadows appeared all at once when the last object had landed); the shadows in flight are one layer at the still board's strength, so the landing changes nothing. Soft pops as objects land (`board_land`, at 0.5): since 2026-12-05 at most one every 250 ms and at most four a board, each let ring out (APP-UX-030; owner: the board's sounds overlapped; until then one per landing, merged under 90 ms). The pieces and statements work from the first frame; a touch anywhere on the screen finishes the drawing.
- **A placed piece** (`placeDrop`) drops in from a third of a square above, lands, bounces a little, and a puff of pale dust runs out from its foot to both sides; a piece on a wrong square then shakes three times, getting smaller (its red edge and corner cross as before, APP-GAM-015). All of it within the first pulse of the placement (350 ms), the pulses of APP-GAM-015 unchanged.
- **Solved** (`Celebration`, `stampSlam`): the "Case solved" stamp slams down from 1.8 times its size, faster and faster, a little past its size as it hits, and springs back (220 ms, as the stamp's landing was). The glass arrives over the find as APP-GAM-016 says (1.4 s, the find zooming from twice to 1.2 times its size); at 900 ms, when it has nearly settled, ten bits burst from the find, starting at the glass's ring and flying out over 800 ms, fading, with the `sparkle` sound: gold sparkles in Detective, flakes of snow at Christmas, paw prints turned outward for the cats. They never cover the lens (they start at its ring). A touch finishes them. *Why at 900 ms:* to celebrate the find once the glass shows it, not fight the glass on its way (the coordinator's note, 2026-12-04).

### The zoom button (built 2026-12-05)
- **It comes into the middle of the bar and pulses while the grid is pinched** (APP-UX-031): the other buttons slide aside and it grows in, 260 ms; it swells gently while two fingers change the grid's size; it shrinks away and the others slide back when the grid is whole again. With reduced motion it is simply there or not, and does not pulse.

## Why
The owner's words above. The timings (180 ms apart, 600 ms each, 1 s at most for the doors; 320 ms for a door to open; 40 ms apart and 400 ms at most for the rows) are the agent's (2026-12-04), within the owner's "1 sec" and "fast", chosen by looking at frames at 360x780 (`output/shots/anim_1204/`).

## Acceptance Criteria
- [x] With reduced motion the main page, a door's opening and a list show their final state on the first frame, and no landing sound plays (`test/screens/motion_test.dart`)
- [x] The doors are all in by 1 s, each from the left or the right, the sides fixed by the seed; the rows of a list all in by 400 ms; a door opens in at most 400 ms (`test/screens/motion_test.dart`)
- [x] A tap during the doors' landing or the rows' sliding puts everything at its end and still does what it does (`test/screens/motion_test.dart`)
- [x] A moving door or row is touched in its final place (`test/screens/motion_test.dart`)
- [x] Seen in frames at the start, middle and end at 360x780 (`output/shots/anim_1204/`)
- [x] Phase 2: the board drawn in 1.8 s at most, floors before objects, each object from its nearest edge, pops merged; a touch finishes it and the cards work at once; reduced motion: whole on the first frame, no pop (`test/screens/board_motion_test.dart`)
- [x] Each object's shadow comes with it, in step (owner, 2026-12-13; `test/widgets/board_life_test.dart`, "the opening animation")
- [x] Phase 2: a placed piece drops, bounces and puffs dust, a wrong one shakes, a right one does not; the stamp slams; the celebration bursts after the glass has nearly arrived, with one `sparkle`, in each mode, and a touch finishes it (`test/screens/board_motion_test.dart`; frames `output/shots/anim_1204/board_*`, `place_*`, `solved_*`)
- [ ] The new sounds made by the owner (`door_land`, `board_land`, `sparkle`; docs/Sound.md)
- [ ] Judged on a phone by the owner

## Implementation
`BoardEntrance`, `sweptPart`, `Celebration`, `placeDrop` and the painter's `_dust` and `_celebrate` in `lib/widgets/case_grid.dart`; `boardIn`, `celebrate`, `_boardPops`, `_finishMotion` in `lib/screens/case_screen.dart`; `stampSlam` in `lib/widgets/ui_art.dart`; `PaintShift` and `SlideInRows` in `lib/widgets/motion.dart`; the landing of the doors in `HomeScreen` (`lib/screens/home_screen.dart`: `landingSeed`, `landingSides`, `landing`); `DoorRoute` in `lib/widgets/door_route.dart`; the sounds `Sfx.doorLand`, `Sfx.boardLand`, `Sfx.sparkle` in `lib/services/sounds.dart`.

## Related Tests
`test/screens/motion_test.dart`; `test/screens/board_motion_test.dart`.

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — Three Doors on the Main Page
- [APP-UX-015](APP-UX-015.md) — Each Mode Has Its Own Look
- [APP-UX-011](APP-UX-011.md) — Sound Effects, Dropped In
- [APP-GAM-015](../gam/APP-GAM-015.md) — A placed piece is judged at once (its pulse)

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
- [Sound.md](../../../Sound.md)
