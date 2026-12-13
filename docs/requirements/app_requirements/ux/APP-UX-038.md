# APP-UX-038 — The Board Drawn to the Style Guide: Objects Row by Row and Heads Last, Shadows Shaped and Lit, Reflections on Ice and Water, Floats, Flames, Creatures and Weather, Still With Reduced Motion

**Tags:** UX, Look, Grid, Art, Motion
**Status:** 🟡 Built, not judged on a phone (2026-12-11; every rule below ruled by the owner that day, the numbers the style guide's; point 7 added the same evening from the second phone review; the grid of 64 in point 2 and point 8 added 2026-12-13 from what was built on 2026-12-12 and 13)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The board draws the view's part of the style guide (docs/ArtStyle.md sections 1, 9, 10 and 11; the
whole account in [features/BoardLife.md](../../../features/BoardLife.md)):

1. **The order** (owner, 2026-12-11: "first floor, then grid lines, then objects from top to bottom,
   so objects below appear on top of objects above"; by multiple choice, "heads drawn last"): floors
   and their reflections; grid lines and walls; the shadows; the objects row by row from the top,
   each by the row its bottom stands on, from the left; then every head; the crosses, marks and tabs
   after (APP-UX-008).
2. **The art grid**: a drawing whose size is 32 art pixels a square (and up to 10 more in height) is
   laid as it is, on its squares' bottom, rising into the square above; its art pixel is a whole
   number of device pixels where that keeps 85% of the square. Every other drawing keeps its fit.
   Since 2026-12-12 also the PixelLab grid of **64 art pixels a square**, rising up to one square
   (`artGridOf`, `pixelLabArt`; owner, 2026-12-12: put the PixelLab art in "so I can see it on the
   phone"; docs/Art.md 13): such a drawing is drawn one square high, or cut at its squares' top,
   where the square above may not take its rise (an object there, the grid's edge, the rails).
3. **The shadows** (owner, by multiple choice: "Shaped, lit by sources"): each standing object's own
   outline, flattened, leaning away from the nearest window or lamp of its room (the top left
   outdoors and in a room with none), ink at 0.34 fading to 0.55 of that at the tip, clipped to the
   room, one layer under the objects, made once per case. None under flat things, heads, or on ice
   and water.
4. **Reflections** (owner, by multiple choice: "ice and water"; on round 3, "heads reflect too"): a
   still flipped copy at 0.30 fading over 16 art pixels under every object and drawn piece on ice; a
   wavy, darker one at 0.45 over 16 under every float (from its water line) and piece on water (point 7).
5. **What moves**: floats bob 1 art pixel over 2.4 s; flames flicker by their own pixels; calm
   waves drift and sway on the water (point 7); ice glints; lamps breathe 3%; chimneys smoke; drawn frames play by the guide's timings;
   a sparrow, a butterfly, a bee or a snail visits the plants outdoors (at most one an area and three
   a board, never on a square with a head or a hint's mark); rain or snow falls now and then on the
   areas in the open only, by mode (Christmas snow in about two cases of three; Detective and Cats one
   in five, spells of 6 to 12 s), seeded by the case's id, the floors darker in rain with glints, a
   dusting while it snows.
6. **The Motion switch** (APP-UX-020: the phone's reduced motion; "no new entry"): with it, nothing
   of 5 moves or shows. The tests' boards are still unless a test gives the grid its seconds
   (`BoardLife.allowed`, turned on by the app's `main` only).
7. **The second phone review** (owner, 2026-12-11, evening; TODO.md "The second phone review";
   features/BoardLife.md section 10): the water's waves sway left and right ("perhaps the wave
   should move slightly left and right, please research better water effects"; on the pictures,
   "make them appear and dissapear"): each wave is born small, travels a few pixels one way and
   shrinks and fades out, never turning back, then is born again elsewhere; over still streaks,
   with a lit shore, never a blink, no glints; a float's reflection starts at its
   water line, darker, 0.45 over 16 ("objects (boat) should have a reflection in the water"); a
   bird faces the way it flies ("bird should not fly backwards"); a snail anywhere on the grass
   outdoors and, after a shower, on stone, concrete or paving outdoors; a drawing's frames
   `<name>_f1`... play when they exist, a flame's at random and unevenly ("2-3 frames that change
   randomly"), a fountain's in order, and a flame's light flickers gently ("flicker effect on the
   light"); the tops of a blank table stand on its top face at one square, at the board's art
   pixel, one a square of a straight table ("the same pixel size as the rest of the drawing";
   "under the table"); a diving board's foot square paved ("no ground underneath"); the plank
   bridge centred ("off-center"); a gravel path and a forest floor of moss and needles painted by
   code ("The path tiles look a bit odd"; "the floor on the Evergreens looks weird"), the forest
   floor two steps lighter and a path paved in built places ("Paving in towns"); a train's
   cars sway 0.4 of a pixel over 5 s ("trains should have less bobbing"); a shadow starts at the
   foot of what casts it, the push growing with the height ("It should start from the tree
   trunk"), and a cornered thing casts each arm from its own foot ("the shadow of the hedge looks
   off").

8. **The art install and the audits of 2026-12-12 and 2026-12-13** (features/BoardLife.md 14,
   docs/ArtStyle.md 9, docs/Art.md 13 to 17): the **critters** of each place in place of the
   three slots of visitors (one every 20 to 40 s, a few seconds each; none on an object's square
   or the square just above one, nor on a head; a soft shadow underfoot; a placed piece makes one
   scurry off, a tap makes it hop and chirp; no mouse, rat, fish or cat in Cats; hiding in the
   rain); the **drawn scenes** and the water's drawn frames; **each wall across the board drawn
   among the objects** (after the rows above it, before the rows below: a sofa at the top of its
   room rises over the wall at its back; owner, input/7.jpeg, "draw couch on top of wall"), a long
   thing at a room's top stopping under the wall on every square once one is kept clear; **every
   top laid once a table** (owner, 2026-12-13: one of each item per counter, no two teapots
   on one counter; from the second gameplay audit of the same day until then only a kind's own
   top, the till, the bell, the screen, the papers); the
   staff counters' tills and screens **seen from their backs** (kept when GEN-099 was retired on
   2026-12-13: the drawings stay).

## Why
The owner's rulings of 2026-12-11 on the style guide and its pilot (TODO.md: "A style guide for the
drawings", "The drawing order on the board", "Pilot round 2's verdict", "Pilot round 3's verdict",
"More small animations", "Reflections on ice, weather outdoors"). The numbers are the guide's
(docs/ArtStyle.md 10.2 and 11), which the owner approved on round 3 ("shadows look fine", "the rain
and snow are fine", the amounts "both OK").

## Acceptance Criteria
- [x] A head is drawn after a tall object that rises into its square; the objects in row order (`test/widgets/board_life_test.dart`)
- [x] A drawing on the art grid is laid as it is with its rise; one at 80 a square keeps its fit (`test/widgets/board_life_test.dart`)
- [x] A shadow leans away from a window and toward it when a lamp on the other side is nearer; outdoors from the top left (`test/widgets/board_life_test.dart`)
- [x] On ice a reflection and no shadow, a head reflecting too (`test/widgets/board_life_test.dart`)
- [x] Weather seeded by the case, at the guide's rates, only on the squares in the open (`test/widgets/board_life_test.dart`)
- [x] With motion off no creature, no bob, no weather; the clock does not start with reduced motion or in a test (`test/widgets/board_life_test.dart`)
- [x] Pictures: `output/scratch/more21/board_life/` (`test/widgets/board_life_shots_test.dart`)
- [x] The second phone review's points (7): `test/widgets/board_review2_test.dart`, `test/widgets/board_ground_test.dart`; pictures and GIFs `output/scratch/more26/`
- [x] Decor hills on a hills area's free squares, from the case id, under every object; the bicycle a tenth of a square up; the rowing boat in one row (`test/widgets/decor_hills_test.dart`; owner 2026-12-12, input/9-11)
- [x] The PixelLab grid of 64: a drawing 64 a square wide is laid on its grid with its rise (`test/widgets/board_life_test.dart`, `test/widgets/wall_order_test.dart`)
- [x] The critters (8): `test/widgets/critters_test.dart`
- [x] The walls across among the objects; a long thing under its room's top wall (8): `test/widgets/wall_order_test.dart`
- [x] A kind's own top once a table (8), and since 2026-12-13 every top once a table (one of each item per counter): `test/widgets/kind_tops_once_test.dart`
- [ ] Judged on a phone by the owner, and the cost on a low-end phone looked at

## Implementation
`lib/widgets/board_objects.dart`, `lib/widgets/board_life.dart`, `lib/widgets/critters.dart`, `lib/widgets/life_frames.dart`, `lib/widgets/board_decor.dart`,
the painter of `lib/widgets/case_grid.dart`, `Art.framesOf` and `Art.blinkOf` in
`lib/widgets/art.dart`, the `breath` of `paintShade` in `lib/widgets/grid_light.dart`, the clock in
`lib/screens/case_motion.dart`, `BoardLife.allowed` in `lib/main.dart`; the creatures' drafts in
`assets/art/life/`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-020](APP-UX-020.md) — motion, still with reduced motion
- [APP-UX-037](APP-UX-037.md) — the shade, the lamps and windows whose light the shadows follow
- [APP-UX-014](APP-UX-014.md) — heads at 90% of a square
