# The board as the style guide draws it

How the game's board (`lib/widgets/case_grid.dart` and its helpers) carries out the view's part
of [docs/ArtStyle.md](../ArtStyle.md) (sections 1, 9, 10, 11 and 17), built on 2026-12-11 from
the owner's rulings of that day (TODO.md: "A style guide for the drawings", "The drawing order on
the board", "Pilot round 2's verdict", "Pilot round 3's verdict", "More small animations",
"Reflections on ice, weather outdoors"). Requirement: APP-UX-038. Tests:
`test/widgets/board_life_test.dart`; pictures (when `RUBY_SHOTS` names a folder):
`test/widgets/board_life_shots_test.dart`, first set in `output/scratch/more21/board_life/`.

**Status (2026-12-11): built, not seen on a phone.** No drawing of `assets/art` is on the art grid
of 32 yet, so the rise and the whole art pixel show only in the tests; everything else (the order,
the shadows, the reflections, the bob, the weather, the creatures, the flicker) works on today's
drawings.

## Where it lives

| File | What |
|---|---|
| `lib/widgets/board_objects.dart` | How an object is laid on its squares (`BoardObjects.layout`, taken out of the painter so the shadows lay it the same way); the order the objects are drawn in; the art grid (`gridRise`, `artPixelOf`); the lights of a room (`lightPoints`), the shadow's way (`shadowWay`, `shadowMatrix`); the reflections (`paintReflection`); the shadows and the ice reflections made once per case (`BoardCast`). |
| `lib/widgets/board_life.dart` | Everything that moves, as plain functions of the case and the seconds: the bob, the flicker, the train's sway (`trainCars`, `swayOf`), the glint, the breath, the drawn frames, the weather (`WeatherPlan`), the creatures (`LifePlan`), the clock (`BoardClock`), how often a board is drawn again (`lifeStep`), and their painting. |
| `lib/widgets/life_frames.dart` | The frames made from a drawing's own colours: a flame's three, the waterfall's four (`fallFrames`). `Art.load` makes them once. |
| `lib/widgets/floor_paint.dart` | The floors painted by code per area (`floorPixel`, `PaintedFloors`), the stitched floors' mirrors (`stitchFlips`) and the calm waves (`wavesOf`, `paintWaves`); section 9. |
| `lib/widgets/board_ground.dart` | The painter's helper for the floors, the waves and the train's sway (`BoardGround`), out of `case_grid.dart` to keep it under 2000 lines. |
| `lib/widgets/glass_math.dart` | The magnifying glass's sums, moved out of `case_grid.dart` (kept under 2000 lines; exported by it). |
| `assets/art/life/` | The creatures' drawings (AI drafts of the pilot's round 3, below). |

## 1. The drawing order (owner, 2026-12-11)

"please draw objects in order - first floor, then grid lines, then objects from top to bottom, so
objects below appear on top of objects above"; on round 2, by multiple choice, **heads drawn last**.
The board is drawn in this order (APP-UX-008 lists the whole of it):

1. the numbers; the floors (painted by code per area, section 9) and the waves on the water; the
   weather on the floors in the open; the ice's glint; the reflections on ice and water;
2. the grid lines; the walls;
3. **the shadows**, one layer;
4. **the objects, row by row from the top**: each by the row its bottom stands on, in a row from
   the left (`BoardObjects.order`), so a lower thing covers a higher one and a tall thing's rise;
   the smoke of a chimney; the creatures;
5. the shade of the rooms (APP-UX-037, unchanged: over the objects, as before);
6. what a hint lights; **every head** (after every object: a rise never hides a person);
7. **the weather** (over the heads), then **the crosses** (since 2026-12-11 after the people: a
   cross is on an empty square, so only the weather sees the change), a hint's marks, the glass,
   doors and windows, the tabs of the area names last.

*Why:* the guide, section 9. Until 2026-12-11 the objects were drawn square by square in reading
order, a long one from its first square.

## 2. The art grid of 32 and the whole art pixel

- **A drawing on the grid is known by its size** (`gridRise`): 32 art pixels a square across, 32 a
  square down plus a rise of 0 to 10. Such a drawing is laid as it is, **standing on its squares'
  bottom and rising into the square above** (a long one: its own squares and the strip above them);
  no 0.88 fit, no (n - 0.1) by 0.95 fit. Every drawing in use (80 a square) keeps its old fit: one
  rule by file size, as the guide's section 17 asks for the rollout.
- **An art pixel is a whole number of device pixels where that loses at most 15% of the square**
  (`artPixelOf`; the drawing then stands a little inside its square, its left and bottom on the
  device's pixel grid), else the exact 32nd. *Why 15%:* at 3.44 device pixels an art pixel (a
  square of 40 at 2.75) the whole 3 keeps 87%, about today's 0.88; at 2.58 the whole 2 would keep
  78%, and the drawing would shrink visibly (the agent's, 2026-12-11).
- The heads stay as they are (90% of a square, APP-UX-014); the 48-pixel head's square sizes are
  still the owner's to rule (ArtStyle.md 18).

## 3. The shadows (docs/ArtStyle.md 10.2)

Shaped from the drawing, flattened, leaning away from the nearest light of its room:

- **The lights** (`lightPoints`): each window that lets the day in (APP-UX-037's daylight, the
  window seats' included) at the middle of its wall; each lamp at its light (the floor lamp's shade
  16, -4 art pixels from its square's top left, the reading lamp's 16, 12, any other light kind at
  the middle of its squares). A light lights only its room. In the open, and in a room with no
  light, the light comes from the top left (`sunWay`, 0.55, 0.835; push 3); else the way from the
  nearest light to the object's foot (push 4).
- **The outline** is the drawing itself as the painter lays it (mirrored, turned, its window seat
  moved), drawn in ink `#1c0f1a` through a colour filter, under the map of step 3 (`shadowMatrix`):
  flattened to half its height over its foot, its tip leaning up to 8 art pixels away from the
  light, the whole pushed away; darkest at the foot, 0.55 of that at its tip; clipped to its room.
- **One layer, made once per case** (`BoardCast.of`, kept with the case): drawn on the art grid
  (32 a square) into a picture, so every shadow pixel is a whole art pixel, and laid over the board
  at **0.34**. Where two shadows overlap they never pass 0.34 (the layer's alpha), the guide's
  "the larger alpha" up to that cap.
- None under a flat thing (`flatKinds`: rugs, mats, blankets, towels, the air mattress, ice holes,
  the plank bridge, lane ropes, skylights, rock pools, cargo nets, footbridges, and the deck hatch (the rope coil until 2026-12-11),
  drawn from straight above: the agent's, its shadow read as a blot), none under a head, none on
  ice or water (the reflection takes its place), none on a printed page, none while the board is
  being drawn (APP-UX-020: the objects are still flying in).
- **Not done of step 5** (a pixel with an empty neighbour at 0.6 of its alpha): a shader the
  layer would need; the outline's edge is whole art pixels without it. The objects' foot is the
  bottom of the box they are laid in (today's drawings stand about 2 art pixels above it), not
  their lowest opaque row: the shadow then starts a pixel lower than the guide's.

## 4. Reflections (owner, 2026-12-11: ice and water; heads too)

- **On ice**: every standing object gets its drawing flipped about its foot, 0.30 at the foot
  fading to nothing over 16 art pixels, clipped to the ice squares, still (made once with the
  shadows). An object on the lowest row of its ice shows none: the reflection falls on the next
  area and is clipped away, as the guide says.
- **On water**: every float gets the same, over 12 pixels, each row shifted by round(sin(2 pi (row
  / 5 + t / 1.2 s))) and every third left out; it bobs with its float.
- **Heads reflect too** (owner, on round 3, by multiple choice): every drawn piece (a head, a find)
  on ice (still) or water (wavy). A letter does not.

## 5. What moves (docs/ArtStyle.md 11)

| What | Where | How |
|---|---|---|
| bob | every float on water (`floatKinds`) | 1 art pixel up and down, a sine of 2.4 s, its own phase |
| flicker | fireplace, campfire, candle, lantern, stove, bread oven | three states of the flame's own pixels (brass light -> red light -> brass base), 120 to 200 ms each; today's drawings near those colours flicker, a drawing with none does not |
| waves | every water floor (pond, lake, sea, stream, canal) | section 9: calm crests drifting, never a blink (the shimmer of two swapped frames went on 2026-12-11: the owner saw it blink) |
| sway | the cars of a train | section 9: the whole car, at most an art pixel, 4 s, each car a little behind the one before |
| glint | every ice square | a 3-pixel white diagonal crosses it once every 6 to 9 s, 400 ms |
| breath | the lamps' glow (APP-UX-037) | plus or minus 3% over 3 s |
| smoke | a chimney, a fireplace in the open, the Sleigh Shed's stove | 2 x 2 grey puffs rise 8 pixels and fade, one every 1.5 s, each 2 s |
| drawn frames | any drawing with `<name>_f1.png`, `_f2`... (none yet) | fountain 160 ms, waterfall 150, a flag 200, looping; the duck dips 600 ms every 4 to 8 s; a cat's tail 180 ms a frame every 4 to 8 s |
| falling water | the waterfall, until its `waterfall_f1`... are drawn | section 9: four frames made from its own water pixels, 150 ms each |
| creatures | outdoors, at the plants | below |
| weather | the areas in the open | below |

**Creatures** (`LifePlan`): a sparrow on a tree's or a hedge's crown, a butterfly and a bee at a
flowering plant (flower bush, flower bed, flower stall), a snail at the foot of a hedge, a fence or a
plant (not on sand). At most one an area and three a board: the areas with plants are dealt round
three slots, each showing one creature at a time for 8 to 20 s and then none for 10 to 30 s. The
sparrow hops and flaps now and then and flies off; the butterfly flies its figure of eight; the bee
hovers with a 1-pixel jitter; the snail creeps a pixel every 0.8 s and turns at its square's edge,
fading in and out. **Never on a square with a head (for the sparrow, in the square above it too)
or a hint's mark.** Drawn over the objects, under the shade and the heads.

**Weather** (`WeatherPlan`, seeded by the case's id: a case always has the same weather):

- Christmas: gentle snow in about two cases of three, from the case's start, in spells of 20 to 40
  s with 10 to 20 s of calm.
- Detective and Cats: about one case in five, a light shower, or light snow on a wintry place (a
  floor of snow or ice), in spells of 6 to 12 s, 40 to 90 s apart, the first after 8 to 30 s (the
  agent's, so that a short case may see one).
- **Only on the areas in the open** (APP-UX-037's 8% level); a place the data does not know has
  none. Rain: 8 streaks a square, `#aee6f5` at 70%, 6 art pixels a frame of 80 ms; the floors in
  the open 10% darker (in over 1 s, out over 3 s) with puddle glints. Snow: 5 flakes a square
  (three in ten 2 x 2), white at 86%, a pixel a frame of 100 ms, swaying; a light dusting on the
  floors in the open growing to 4% over 8 s and melting over 8 s. All on the board's art pixel.

**The heads' blink** is not drawn yet: `Art.blinkOf` finds `<head>_blink.png` once it is in the
folders; the painter does not swap it in yet (the hook for the redraw). The idle bob of the pieces
(the guide's "pieces come alive") is not built.

## 6. The Motion switch

The game's Motion switch is the phone's reduced motion (APP-UX-020: the game has no setting of its
own; "no new entry", the owner on the weather). With it on, the board is still: no clock, no
weather, no dusting or darkening, no creature, no bob, no flicker, no sway, the waves at rest, no glint, no breath,
no smoke; the reflections stay (on water as one still ripple), as do the shadows.

The clock (`BoardClock`) is started by the case screen (`CaseMotion.start`) only when the phone
allows motion **and** `BoardLife.allowed` is on, which `main` turns on: **the tests never run
`main`, so every board in a test is still** unless the test hands the grid its own seconds (the
convention: motion off in the tests; an endless motion would keep `pumpAndSettle` waiting). Any
other board (the lessons, the glossary, the books) gets no clock and is still.

## 7. The cost on a phone

Boards of 12 x 12 on a low-end phone were the measure (the owner's concern, 2026-12-11):

- **Made once per case, not per frame**: the shadows and the ice reflections (`BoardCast`, two
  pictures on the art grid, at most 384 x 384 pixels, kept with the case and redrawn only when the
  art changes); the flame and water frames (at load, a dozen small drawings); the weather's spells
  and the creatures' visits (two hours of them, a few hundred numbers).
- **Drawn again only as often as something moves** (`lifeStep`): every 40 ms while the case has
  weather, a creature or a flame; every 100 ms when it has only slow things (a float, water, ice, a
  lamp, a chimney); never for a board where nothing moves. The clock tells the painter only when a
  new step is due, and stops with the screen (its ticker is muted when the screen is covered).
- **Per frame**: the floors and objects as before (one image each), one image for all the shadows,
  the weather in at most three `drawRawPoints` calls (one for the drops, one or two for the
  flakes) whatever the board's size, the dusting in one, a reflection per float and per piece on
  ice or water (each one layer), a creature at most three. No text is laid out more than before.
- Not measured on a phone yet (no phone has this build); the first thing to look at if a board
  stutters is the step of 40 ms.

## 8. The creatures' drawings (AI drafts)

`assets/art/life/`: `bird_f1` to `_f3` (sitting, wings up, wings down), `butterfly_f1`, `_f2`,
`bee_f1`, `_f2`, `snail_f1`, `_f2`, and, for the redraw, `duck_f1`, `_f2` (swimming, head dipped)
and `swim_ring`, copied on 2026-12-11 from the pilot's round 3 (`output/generated/style3/tiles/`,
docs/ArtStyle.md 18). On 32 x 32 canvases, the creature at the foot. **Drafts, not final** (no AI
drawing is final until the owner has seen it on the phone, docs/Art.md section 1). **The bee is to
be redrawn with a dark stripe in its middle** (owner, on round 3: "The bee should have a dark
stripe in the middle"). The duck's and the swim ring's drafts are not used yet: today's duck and
swim ring (80 a square) stay until their kinds are redrawn; the duck's dip then comes from its
`_f1`, `_f2` frames under `objects/`.

## 9. The phone review of the Detective redraw (owner, 2026-12-11)

The owner's words and the rulings that settle them are in TODO.md ("The phone review of the
Detective redraw and the new board"). Tests: `test/widgets/board_ground_test.dart`; pictures
(when `RUBY_SHOTS` names a folder): `test/widgets/board_ground_shots_test.dart`, first set in
`output/scratch/more23/` (before and after, and GIFs).

- **Calm waves, no blink** ("There is no need to blink the water, we should show some kind of
  calm waves motion"): the water floor is one plain colour (`#3fa2d6`) and about two waves a
  square lie on it, each a light crest (`#aee6f5`) of 4 to 6 art pixels over a shorter dark
  trough (`#1f5a8a`), drifting right at 0.5 to 1 art pixel a second (a square in 32 to 64 s)
  and rising and falling half a pixel on a sine of 4 to 6 s, all sub-pixel smooth
  (`wavesOf`). A wave leaves its area's box on the right and comes back from outside it on the
  left, clipped to its area: none appears or vanishes in the open water. The same on every
  water floor (pond, lake, sea, stream, canal); a still board shows them at rest (as at 0 s).
  The ice keeps its glint.
- **The train's cars sway** ("the train area that is linear could bob, similar to how a boat
  bobs, perhaps gentler"; ruled: the whole cars at once, gently, slower than a boat): on a place
  laid out as a `TrainLayout` (the Train, the Snow Train, the Steam Train) every area indoors is
  a car (`trainCars`, ordered along the train); each car's floor, grid lines, walls (a wall
  between a car and the outdoors goes with the car), doors and windows on its walls, shadows,
  objects and people move together across the track by `sin(2 pi t / 4 s - 0.7 n)` art pixels
  (`swayOf`): at most 1, smooth, each car 0.7 rad behind the one before. The platform, the field
  and the shore stay still; the shade of the rooms and the names stay put (the car's moved wall
  covers its edge).
- **Floors painted by code per area** ("a single image for flooring, that spans across the
  relevant tiles"; ruled: painted by code per area, one continuous, non-repeating texture,
  seeded by the case, in the palette): `floorPixel` gives each art pixel of an area's floor from
  its kind and the area's box and seed (`stableHash('<case id>:floor:<area>')`), ported from the
  round-3 recipes (`output/prompts_style/floors_by_code.py`) and widened so nothing repeats from
  square to square. `PaintedFloors` paints every such area of a grid into one picture on the
  art grid (32 a square), once per case and kept with it, and the painter lays it over the board
  in one draw (whole art pixels, the nearest-pixel filter). Painted (17): **wood** and **deck**
  (planks along the area's longer side, each row of its own length and start, a knot or nails),
  **tile** (8, grout from half a tile in, a speck in one tile of five), **stone** (flagstones in
  courses of 12, 12 to 23 long), **concrete** (slabs of 16, pores), **carpet** (stitches in one
  cell of three), **festive carpet** (small red and green crosses), **metal** (plates of 16,
  rivets, tread), **roof tiles**, **grass** and **meadow** (tufts, flowers), **sand** (grains and
  broken waving ripples), **soil** (broken furrows, clods), **straw** (stalks), **snow** (drifts,
  sparkles), **ice** (cracks, skate marks), **water** (plain, its waves above). Joints start half
  a tile in from the area's corner, so none doubles a grid line. **Kept as drawings** (6, the
  organic AI floors the code cannot make convincingly): path, snowy path, cobble, forest, snowy
  forest, rock: laid a square at a time, mirrored left to right by column and top to bottom by row
  (`stitchFlips`), which keeps every edge joined and breaks the repeat. The grid lines and walls
  are drawn over the floors as before. The period's floor folders are not read for a painted
  floor.
- **The waterfall falls** ("In Case 86 Easy we should have an animation for the waterfall"): its
  drawn frames `objects/waterfall_f1`... when they exist (150 ms each, looping); meanwhile four
  frames made at load from its own drawing (`fallFrames`): a lit streak (`#dff6fb`) a quarter of
  a period long moves down each column of its water pixels (light blues, never the rocks or the
  foam), a quarter period a frame, the columns a little out of step. A board with a waterfall
  or a fountain is drawn every 40 ms while it lives.
- **Tops on blank tables** ("leave the table empty and generate the plates to be placed on top of
  the generic table"; "The counter should be generic"; TODO 332): a kind of `tableKinds` with a
  blank drawing (`objects/<name>_blank`, or `wide/<name>_<way>1_blank`, else the first way's
  `_h1_blank` / `_ne1_blank` turned) is drawn blank, and the room's top (`tableTops`, else
  `defaultTops`) laid on it, upright, half a square, at the middle of the drawing's visible part
  a little up from it; the n-th table of a room takes the n-th top of the room's list, among those
  drawn. Where no blank or no top is drawn the table keeps its own drawing. A top casts its
  shadow with its table.

**The cost**: the painted floors are made once per case (147,456 art pixels on a board of 12 x 12,
each a few hashes; one picture, one draw a frame); the waves are two rectangles each, about 2 a
square of water, under one clip an area; the sway redraws the floors, once more clipped to each
car, and the shadows clipped, only on a train; a train is drawn every 100 ms (the slow step).
