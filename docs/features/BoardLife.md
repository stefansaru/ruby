# The board as the style guide draws it

How the game's board (`lib/widgets/case_grid.dart` and its helpers) carries out the view's part
of [docs/ArtStyle.md](../ArtStyle.md) (sections 1, 9, 10, 11 and 17), built on 2026-12-11 from
the owner's rulings of that day (TODO.md: "A style guide for the drawings", "The drawing order on
the board", "Pilot round 2's verdict", "Pilot round 3's verdict", "More small animations",
"Reflections on ice, weather outdoors"). Requirement: APP-UX-038. Tests:
`test/widgets/board_life_test.dart`; pictures (when `RUBY_SHOTS` names a folder):
`test/widgets/board_life_shots_test.dart`, first set in `output/scratch/more21/board_life/`.

**Status (2026-12-12): built, not seen on a phone** (the critters, the drawn scenes, the
drawn water, the seesaw's riders and the tops' lights of section 14 since 2026-12-12). Since
2026-12-12 most drawings of `assets/art` are PixelLab's, on the grid of 64 art pixels a square
(docs/Art.md 13), and a few redrawn ones on the grid of 32 (docs/Art.md 12.72), so the rise and
the whole art pixel show on the board; the rest keep their old fit (section 2). Until
2026-12-12 no drawing was on an art grid and the rise showed only in the tests (docs/History.md).

## Where it lives

| File | What |
|---|---|
| `lib/widgets/board_objects.dart` | How an object is laid on its squares (`BoardObjects.layout`, taken out of the painter so the shadows lay it the same way); the order the objects are drawn in; the art grid (`gridRise`, `artPixelOf`); the lights of a room (`lightPoints`), the shadow's way (`shadowWay`, `shadowMatrix`); the reflections (`paintReflection`); the shadows and the ice reflections made once per case (`BoardCast`). |
| `lib/widgets/board_life.dart` | Everything that moves, as plain functions of the case and the seconds: the bob, the flicker, the train's bob (`trainCars`, `trainBobOf`; a sway across the track until 2026-12-12, docs/History.md), the glint, the breath, the drawn frames, the weather (`WeatherPlan`), the creatures (`LifePlan`), the clock (`BoardClock`), how often a board is drawn again (`lifeStep`), and their painting. |
| `lib/widgets/life_frames.dart` | The frames made from a drawing's own colours: a flame's three, the waterfall's four (`fallFrames`). `Art.load` makes them once. |
| `lib/widgets/floor_paint.dart` | The floors painted by code per area (`floorPixel`, `PaintedFloors`), the stitched floors' mirrors (`stitchFlips`) and the calm waves (`wavesOf`, `paintWaves`); section 9. |
| `lib/widgets/board_ground.dart` | The painter's helper for the floors, the waves and the train's bob (`BoardGround`), out of `case_grid.dart` to keep it under 2000 lines. |
| `lib/widgets/glass_math.dart` | The magnifying glass's sums, moved out of `case_grid.dart` (kept under 2000 lines; exported by it). |
| `lib/widgets/critters.dart` | The critters (section 14): the catalogue (`Critter`, each with its way, its motions and its size), the places' lists (`critterPlaces`), the squares each may use (`critterSquares`), the visits (`critterVisits`), how each moves (`critterNow`), what a board remembers of them (`CritterStir`: seen, startled, tapped). Exported by `board_life.dart`. |
| `assets/art/life/` | The creatures' drawings (AI drafts of the pilot's round 3, below) and, since 2026-12-12, the PixelLab critters (`<name>.png`, `<name>_<motion>_f1.png`...; section 14). |

## 1. The drawing order (owner, 2026-12-11)

"please draw objects in order - first floor, then grid lines, then objects from top to bottom, so
objects below appear on top of objects above"; on round 2, by multiple choice, **heads drawn last**.
The board is drawn in this order (in short; docs/Borders.md 12.1 lists the whole of it, each
layer with its reason and date, since the audit of 2026-12-15):

1. the numbers; the floors (painted by code per area, section 9) and the waves on the water; the
   ground borders and decor hills; a station's track; the weather on the floors in the open; the
   ice's glint; the reflections on ice and water;
2. the grid lines; the cars' shells (section 13);
3. **the shadows**, one layer;
4. **the objects, row by row from the top**: each by the row its bottom stands on, in a row from
   the left (`BoardObjects.order`), so a lower thing covers a higher one and a tall thing's rise;
   the smoke of a chimney after its object; **the walls among them** (a back wall before its row's
   objects, a front wall and, since 2026-12-15, a wall down the board after them,
   docs/Borders.md 12.2); **the creatures among them**, each after the walls and objects of the
   row its foot stands in and before those below (since 2026-12-15, R26-2: "a wall or object
   lower on the board hides it"; over every object from 2026-12-12 until then); then the ski
   lift's cables;
5. the shade of the rooms (APP-UX-037, over the objects and the creatures; a lamp's light in its
   own area since 2026-12-14, R26-13);
6. what a hint lights; **the doors and windows** (before the heads since 2026-12-12, section
   12); **every head** (after every object: a rise never hides a person; since 2026-12-14 what
   stands in front of a head may cover its lowest quarter, no more; an object in front all of it since 2026-12-18, docs/Borders.md 12.3, APP-UX-062);
7. **the weather** (over the heads), then **the crosses** (since 2026-12-11 after the people: a
   cross is on an empty square, so only the weather sees the change), a hint's marks, the glass,
   the tabs of the area names (faint over a head they cannot leave), **the X of every wrong piece
   last** (section 12).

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
- **The PixelLab grid of 64** (since 2026-12-12; docs/Art.md 13): `artGridOf` tells a
  drawing's grid by its width over the squares it is given (64 a square across, 64 a square down
  plus a rise of 0 to 64) after asking the grid of 32, so a drawing 64 wide is one PixelLab
  square or two squares of 32 by what its kind spans; `artPixelOf` takes the grid. On the grid
  of 64 a rise may be most of a square, so any kind is drawn one square high, or cut at its
  squares' top, where the square above may not take a rise (`mayRise`). Test:
  `board_life_test.dart` ("a PixelLab drawing is on the grid of 64").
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
- **On water**: every float gets the same, darker (its colours to about half, towards the deep
  water's blue) at 0.45 over 16 pixels from its water line (the bottom of its drawing's visible
  part, `BoardObjects.footOf`), each row shifted by round(sin(2 pi (row / 5 + t / 1.2 s))) and
  every third left out; it bobs with its float. (0.30 over 12 from the bottom of its box until the
  second phone review, section 10: hardly seen.)
- **Heads reflect too** (owner, on round 3, by multiple choice): every drawn piece (a head, a find)
  on ice (still) or water (wavy). A letter does not.

## 5. What moves (docs/ArtStyle.md 11)

| What | Where | How |
|---|---|---|
| bob | every float on water (`floatKinds`: the boats, the raft, the canoe, the air mattress, the swim ring, the duck, the surfboard and the beach ball since 2026-12-13), and a person on it with it | 1 art pixel up and down, a sine of its own pace (0.8 to 1.2 of 2.4 s, `bobPeriodOf`) and its own phase, both seeded by its first square (2026-12-13; the same 2.4 s for all until then) |
| train bob | every car of a station, whole, and all in it (2026-12-12) | 1 device pixel up and down at most, a sine of 3.6 s, each car 0.9 rad behind the one before |
| flicker | fireplace, campfire, candle, lantern, stove, bread oven | its drawn frames `<name>_f1`... where they exist, else three states of the flame's own pixels (brass light -> red light -> brass base), at random, 80 to 240 ms each, never the same twice running (`flameFrameAt`, section 12); and its light (APP-UX-037) glides between 0.84 and 1.10 of itself, a new level every 30 to 210 ms (sections 10, 12) |
| waves | every water floor (pond, lake, sea, stream, canal, pool) | section 11: each wave lives: born small and faint, it grows to its 6 to 8 pixels as it travels 3 to 6 pixels one way (left or right, its own), then shrinks and fades at the end of its travel, never turning back; it rests unseen and is born again in another cell, the waves out of step; over still streaks, inside a lit shore; never a blink (the shimmer of two swapped frames went on 2026-12-11: the owner saw it blink) |
| glint | every ice square | a 3-pixel white diagonal crosses it once every 6 to 9 s, 400 ms |
| breath | the lamps' glow (APP-UX-037) | plus or minus 3% over 3 s |
| smoke | a chimney, a fireplace in the open, the Sleigh Shed's stove | 2 x 2 grey puffs rise 8 pixels and fade, one every 1.5 s, each 2 s |
| drawn frames | any drawing with `<name>_f1.png`, `_f2`... (one square, or long and cornered since 2026-12-12: `wide/<name>_h1_f1`...; the tops' `tops/<name>_f1`...) | each kind at its pace, looping, in order (`frameMs`, section 14: fountain 160 ms, waterfall 150, any kind not listed 200); a flame at random, 80 to 240 ms; the kinds of `frameEvents` once through every 4 to 8 s (the duck's dip, a cat's tail or pom-pom, the cow's and the pig's tails, the diving board); the still drawing where there are none |
| falling water | the waterfall, until its `waterfall_f1`... are drawn | section 9: four frames made from its own water pixels, 150 ms each |
| creatures | outdoors, at the plants, and the place's own critters (section 14) | below |
| weather | the areas in the open | below |

**Creatures** (`LifePlan`; since 2026-12-12 one at a time, a new one every 20 to 40 s for a
few seconds, among these and the place's own critters: section 14, which overrides the slots
below): a sparrow on a tree's or a hedge's crown, a butterfly and a bee at a
flowering plant (flower bush, flower bed, flower stall), a snail on the free square beside a hedge,
a fence or a plant (not on sand, not on a hard floor in the dry), and since the second phone
review on three free squares of each area of grass, meadow or forest floor in the open, and in a
shower on a free square of stone, concrete, paving, path, gravel or cobble in the open (sections
10, 12). The sparrow flies in and off from either side, facing the way it flies. At most one an area and three a board: the areas with plants are dealt round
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
weather, no dusting or darkening, no creature or critter, no bob, no flicker, no train's bob, the waves at rest (the drawn
water on its first frame), no drawn scene playing (each on its still drawing), no seesaw tilting, no glint, no breath,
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
- **The train's cars bob** since 2026-12-12 (owner, on the cars two wide: "bob the cars
  slightly up and down, less intense as the boat/duck water bobbing"): every car of a station
  (`trainCars`, the engine too, numbered along the train) moves straight up and down by
  `round(sin(2 pi t / 3.6 s - 0.9 n))` device pixels (`trainBobAt`, `trainBobOf`): one at
  most, on every screen, slower than a float's art pixel over 2.4 s, each car a little out
  of step with the one before, as a train standing with its engine running. Its floor, runner,
  lines, shadows, objects, people and shell move with it; the rails, the platforms and all on
  them stay still. A still board shows no bob. The sway across the track of 2026-12-11 (stood
  still from the station's first build that morning) is in docs/History.md.
- **Floors painted by code per area** ("a single image for flooring, that spans across the
  relevant tiles"; ruled: painted by code per area, one continuous, non-repeating texture,
  seeded by the case, in the palette): `floorPixel` gives each art pixel of an area's floor from
  its kind and the area's box and seed (`stableHash('<case id>:floor:<area>')`), ported from the
  round-3 recipes (`output/prompts_style/floors_by_code.py`) and widened so nothing repeats from
  square to square. `PaintedFloors` paints every such area of a grid into one picture on the
  art grid (32 a square), once per case and kept with it, and the painter lays it over the board
  in one draw (whole art pixels, the nearest-pixel filter). Painted (19 since section 10 added the path and the forest): **wood** and **deck**
  (planks along the area's longer side, each row of its own length and start, a knot or nails),
  **tile** (8, grout from half a tile in, a speck in one tile of five), **stone** (flagstones in
  courses of 12, 12 to 23 long), **concrete** (slabs of 16, pores), **carpet** (stitches in one
  cell of three), **festive carpet** (small red and green crosses), **metal** (plates of 16,
  rivets, tread), **roof tiles**, **grass** and **meadow** (tufts, flowers), **sand** (grains and
  broken waving ripples), **soil** (broken furrows, clods), **straw** (stalks), **snow** (drifts,
  sparkles), **ice** (cracks, skate marks), **water** (plain, its waves above). Joints start half
  a tile in from the area's corner, so none doubles a grid line. **Kept as drawings** (6, the
  organic AI floors the code cannot make convincingly): snowy path, cobble, snowy forest, rock
  (path and forest painted by code since the second phone review, section 10): laid a square at a time, mirrored left to right by column and top to bottom by row
  (`stitchFlips`), which keeps every edge joined and breaks the repeat. The grid lines and walls
  are drawn over the floors as before. The period's floor folders are not read for a painted
  floor.
- **The waterfall falls** ("In Case 86 Easy we should have an animation for the waterfall"): its
  drawn frames `objects/waterfall_f1`... when they exist (150 ms each, looping); meanwhile four
  frames made at load from its own drawing (`fallFrames`): a lit streak (`#dff6fb`) a quarter of
  a period long moves down each column of its water pixels (light blues, never the rocks or the
  foam), a quarter period a frame, the columns a little out of step. A board with a waterfall
  or a fountain is drawn every 40 ms while it lives.
  Its drawings (owner, 2026-12-12): one square, or two lying across since that day (GEN-046);
  until the two-square drawings reach `assets/` the one-square drawing is laid over both squares,
  still (`Art.long`). When the new drawings land, the old v1, the cliff at the side, is used
  only where the waterfall is beside an area's separator line or a wall (owner: "old v1 only if
  it's adjacent to an area separator line / wall"); elsewhere the new ones (docs/ArtSpecPixelLab.md
  section 4).
- **Tops on blank tables** ("leave the table empty and generate the plates to be placed on top of
  the generic table"; "The counter should be generic"; TODO 332): a kind of `tableKinds` with a
  blank drawing (`objects/<name>_blank`, or `wide/<name>_<way>1_blank`, else the first way's
  `_h1_blank` / `_ne1_blank` turned) is drawn blank, and the room's top (`tableTops`, else
  `defaultTops`) laid on it, upright, half a square, at the middle of the drawing's visible part
  a little up from it; the n-th table of a room takes the n-th top of the room's list, among those
  drawn. Where no blank or no top is drawn the table keeps its own drawing. A top casts its
  shadow with its table. (Laid otherwise since the second phone review, section 10.)

**The cost**: the painted floors are made once per case (147,456 art pixels on a board of 12 x 12,
each a few hashes; one picture, one draw a frame); the waves are two rectangles each, about 2 a
square of water, under one clip an area; the sway redraws the floors, once more clipped to each
car, and the shadows clipped, only on a train; a train is drawn every 100 ms (the slow step).

## 10. The second phone review (owner, 2026-12-11, evening)

The owner's words are in TODO.md ("The second phone review"). Tests:
`test/widgets/board_review2_test.dart` and `test/widgets/board_ground_test.dart`; pictures and
GIFs in `output/scratch/more26/` (`before/`, `after/`, `compare_*.png`, `*_before.gif`,
`*_after.gif`, `water_prototypes/`), made by `test/explore/review2_render.dart` (`RUBY_GIF=60`
for frames).

- **The water** ("water looks not good, perhaps the wave should move slightly left and right,
  please research better water effects"). Researched (Slynyrd's Pixelblog 10, "Water in Motion";
  pixel-art forum notes on calm ponds; Mark Ferrari's colour cycling): a still pond in pixel art
  moves mostly by its sparkles and by a few short wave marks rolling on a sine; colour cycling
  suits running water, and on a board of small squares it reads as blinking. Three prototypes were
  made for the owner (`water_prototypes/`: A the swaying arcs alone, B the arcs with a lit shore,
  still streaks and soft glints, C a colour cycle of ripple bands); **B is built**: about two waves
  a square, each in its own cell of 16 by 16 (none bunch), an arc of 6 to 8 pixels (a `#aee6f5`
  crest whose ends dip a pixel in a paler blue, a darker blue line under its middle), swaying 1 to
  1.8 pixels left and right on a sine of 3.5 to 6 s of its own and drifting right at 0.2 to 0.3 a
  second, half a pixel up and down; under them, still streaks of `#53aedc` (a fifth of the way to
  the light blue), level, two rows deep; a rim of that blue one pixel inside every edge where the
  water meets another area, a wall or the board's edge, with a broken second line three pixels in
  that breathes over 6 s; in each square now and then (3 to 6 s) a white glint that brightens and
  fades over 1.2 s with its two neighbours at half. Sub-pixel smooth; a wave goes round outside its
  area's box. Still: the waves and rim at rest, no glint. *Why B:* the owner asked for the sway;
  the shore and the streaks give the water an edge and a depth without moving (the sway and the
  glints went in section 11, the owner's ruling on these pictures); the glints are the
  calm pond's own motion in every reference, kept rare and faded, never switched.
- **Reflections on water** ("objects (boat) should have a reflection in the water"): they existed
  but began at the bottom of the float's box, 6 pixels under its hull (the water line of the
  guide), so only a few faint rows showed: now from the visible bottom of the drawing (`Art` measures
  the floats', the plank bridges', the tops' and the blanks' visible boxes at load), darker and
  longer (section 4).
- **The bird** ("bird should not fly backwards"): the sparrow's drawing faces right; arriving it
  flies in from the right, so it is mirrored then; leaving to the right it is as drawn.
- **Snails** ("snail could appear anywhere on the grass outdoors"; "on rock / concrete / pavement
  outdoors too after it rains"): see section 5. The rain's snail comes 2 to 5 s into a shower and
  stays 25 to 40 s after it.
- **Drawn frames and the flicker** ("the fountain on 4,4 should have a small animation too"; "the
  candle should have a small animation, and flicker effect on the light"): any object drawing with
  `objects/<name>_f1.png`, `_f2`... (the same canvas) plays them: the flames (`fireKinds`) at random,
  a new frame every 40 to 200 ms unevenly; the fountain and the waterfall in order; without them
  the still drawing (the flames their palette swap). The art agent draws `candle_f1..f3` and
  `fountain_f1..f3`; until they land the candle flickers by its palette and the fountain is still.
  Tried with temporary frames, not committed (`candle_easy-108_with_temporary_frames.gif`). The
  light of every flame (candle, fireplace, lantern, stove, campfire) glides between 0.90 and 1.06
  of itself, its glow and half as much its reach (`flameLightAt`, `paintShade`'s `flame`).
- **The tops** ("i don't understand what is under the table": the plates were drawn under the
  tabletop between the legs; "the same pixel size as the rest of the drawing, not just smaller, but
  less pixels too ... in a weird position at the bottom of the countertop"; "I cannot tell what's
  on the long desk"; "the objects on the countertop in the galley are too small"). The contract
  agreed with the art agent: a top is a canvas of one square (32 by 32) with the thing at its real
  size; the view lays it at one square, at the board's art pixel, never scaled down. Where: on the
  table's top face, measured at load from the blank drawing's own pixels (`topFaceOf`: the first
  run of rows under the outline whose middle third keeps one colour, as wide as that colour runs;
  on a cornered one, in its elbow's quarter), its visible part's upper half where not measured;
  the thing's foot (the bottom middle of its visible part) a fifth of the way up from the face's
  front edge; one a square along a straight table (a long counter carries two things), one on a
  cornered table's elbow; turned and mirrored with the table, upright. A top that is not 32 wide
  (none since the redraw) keeps half a square.
- **The diving board** ("the jumping ramp makes no sense because it has no ground underneath";
  ruled: its foot paved, the board over the water): the end of the board farther from the middle
  of its water gets pool-side paving (slabs of 8 in the taupes, a darker coping where it meets
  the water); no wave, rim or reflection on it (`pavedSquares`, `pavingPixel`).
- **Floors** ("The path tiles look a bit odd"; "the floor on the Evergreens looks weird"; the
  ground and the paving changed again in section 11): the
  path is painted by code as gravel (rounded pebbles lit on top, shaded at the foot, on a pale
  taupe), the forest floor as moss and needles (`#215c2f` ground, soft dithered patches of
  `#2c7a34`, short slanted needles of brown), one texture across the area like the others.
- **The train** ("trains should have less bobbing"): 0.4 of an art pixel over 5 s.
- **The plank bridge** ("the plank bridges are off-center"): laid on the art grid with its visible
  part centred on its square both ways.
- **Shadows** (Easy 80: "the shadow under the apple tree looks off. It should start from the tree
  trunk, it currently has the tree trunk offset"; Normal 98: "the shadow of the hedge looks off"):
  the push of step 3 (docs/ArtStyle.md 10.2) grows with the height, so a shadow starts at the foot
  of what casts it (pushed whole before, a trunk's shadow began 2 pixels right of the trunk and 3
  below it); a thing stands on the bottom of its drawing's visible part; a cornered drawing is cut
  where its foot steps (`Art.feet`, the lowest pixel of each column), each arm casting from its own
  foot (the L-shaped hedge's top arm cast from the other arm's foot, a square too low); any other
  long thing whose squares end on different rows casts column by column. The hedge's corner
  drawings themselves are the art agent's.

## 11. The rulings on the second review's pictures (owner, 2026-12-11, late evening)

Pictures and GIFs in `output/scratch/more33/` (`water_pond_easy-026_after.gif`,
`water_pool_easy-070_after.gif`, each beside its `_before.gif` of section 10; `after/`). Tests:
`test/widgets/board_review2_test.dart`, `board_ground_test.dart`.

- **Waves that live** ("short waves are okay perhaps but make them appear and dissapear. so they
  go left and right. when these reach their rightmost point they should dissappear rather than
  starting to go the other way around left. similar when they go left. they should appear
  gradually small move and then dissappear. Let's see how this looks"): each wave lives: born small and faint, it grows to its 6 to 8 pixels as it travels 3 to 6 pixels one way (left or right, its own), then shrinks and fades at the end of its travel, never turning back; it rests unseen and is born again in another cell, the waves out of step (`waveAt`,
  a life of 3 to 5 s, unseen a fifth of its cycle). About two a square; a still board shows each
  at the middle of its life, at rest. The lit shore and the still streaks stay. **The glints are
  gone** (the waves carry the motion now; the owner did not ask to keep them). The sway of
  section 10 went with this.
- **The forest floor two steps lighter** (so the dark pines stand out): its ground `#2c7a34`, its
  moss `#56ad3f` with a fleck of `#a3d65e`, the same needles.
- **Paving in towns** (by multiple choice): a path floor is gravel in nature and on the land, and
  stone paving in a built place (`pavedPathPlaces`, `pathOf`): slabs of 10 by 8 in courses half
  a slab apart, two stones by slab, a darker joint. Paved: the school (Yard), the Flower Market
  (Canal Side), Paris (Kiosk Corner), the Cairo Bazaar (Old Gate), the Indian Street (Tea Stall),
  London (Bus Stop), and their copies in another period. Gravel: the park and the forest (Path),
  the farm and the cats' farm (Yard), the camp (Fire Ring), the music festival (Food Court, Ticket
  Gate), the desert oasis (Well Yard), the jungle (Riverbank).
- **The tops**: one a square of a straight table, as section 10 built them (kept).
- **The open door** (GEN-097; owner, 2026-12-11: the open door wider, at 60 degrees): a door or
  window drawing is laid in a box of its width over 32 of a square (0.66 for the 21-pixel door
  and window, a whole square for the open door's 32 by 32, its wall between rows 15 and 16),
  centred on its wall's middle, turned a quarter on a wall that runs down; where an open door's
  drawing is drawn, the wall is not drawn across its doorway (the closed door's width, 21 of 32,
  left open), so the gap shows (`BoardGround.doorways`, `wallLine`). Tried with a temporary copy
  of the art branch's drawing (`more33/doors_with_temporary_open_door/`), not committed.
- **Drawn frames tried again**: the temporary candle frames of section 10 never reached the
  board (the test's asset bundle is made again only when `pubspec.yaml` changes); tried again
  with it touched (`more33/candle_easy-108_with_temporary_frames.gif`).

## 12. The emulator audit of build 309ad73 (2026-12-12)

The audit's pictures are in `output/scratch/more36/`; its findings in TODO.md ("The emulator
audit of build 309ad73"). Tests: `test/widgets/board_audit_test.dart`,
`board_order_test.dart`, `board_review2_test.dart`. Pictures, before and after, in
`output/scratch/more40/` (`before/`, `after/`, `compare_*.png`), made by
`test/explore/review2_render.dart` (now also `christmas-<level>:<n>`, `cat-<level>:<n>` and
`RUBY_SWAP=<row>:<col>:<row>:<col>`, which swaps two people or moves one, to show wrong pieces).

- **Doors and windows before the heads** (an open door's plank over Ginger's head, Christmas
  Easy 5 R3C5; a window frame over Ben's chin, Normal 98): the openings are drawn after the
  shade and what a hint lights, before every head; the names stay over them (owner,
  2026-12-10). *Why:* the heads are drawn last so that nothing hides a person (docs/ArtStyle.md
  9); the openings were the one thing left over them.
- **The X of a wrong piece over everything** (hidden behind a counter's front, Normal 10): the
  board draws every piece without its X, and the X of each wrong one after the names, the glass
  and the counter's front drawn again over a chin. Under the glass (the lens's ring clips what
  it holds) it stays where it was.
- **A name over a head** (Anna under "Woods", Normal 98): the rule of R45 still moves a name off
  a head to its area's bottom wall where it may; where it may not (no bottom wall of its own,
  someone there, another name hanging from that wall), the whole tab, name and all, is drawn at
  **45%** (`tabOverHead`) where its name (not only its slanted end) covers a head's 90%. *Why
  faint and not moved* (the agent's choice of the two the main session offered): every other
  corner of an area is mid-area or beside another area's name, both against APP-UX-008's rules
  (owner, 2026-12-09 and 2026-12-10), and a name that jumped round the area as pieces are
  placed would be harder to find; at 45% the face reads through and the name still reads.
- **The tops** (a bread basket and a fruit bowl over the wall into the room above, Christmas
  Easy 5 and Easy 1; a cake wider than its bar, Easy 70; a plate under "Restaurant", Normal
  94), `BoardObjects._topRects`:
  - a top is cut at its table's own squares (never the table's rise, never over a wall);
  - it steps down towards the front edge of the table's face (its foot never past it) until it
    is under the top of its squares and out of the box of an area's name (the tabs as laid
    with nobody placed, `BoardObjects.labels`, so a top never moves as a piece is placed), then
    aside along its part out of the name;
  - each place takes the first of its tops (its own, then the room's others in order) that is
    no wider than its part of the face and stands clear so; else, of them all, the one least
    hidden, drawn smaller where it is wider than the face: its art pixel a whole number of
    device pixels fewer (`shrunkPixel`), so it stays on the device's pixel grid. On Normal 94
    the plates, too wide for the small table, are drawn smaller, below the name; on Normal 10
    the bar's cake gives way to the teapot; on Christmas Easy 5 and Easy 1 the bread basket to
    the fruit bowl.
  - On a table standing down the board (two squares or more in one column: Easy 70's
    worktop and bar) the face is about 10 art pixels wide and every top of its list wider:
    there the place takes the narrow tops instead (owner, 2026-12-12: "Small items for
    them"; `narrowKindTops`, `narrowTops`, `defaultNarrowTops` in `table_tops.dart`), the
    same way, drawn one square at the board's full art pixel, never smaller. A one-square
    table keeps its own tops, smaller where need be (the plates of a cafe table): the
    agent's choice, the owner asleep, so that the plates asked for on 2026-12-11 stay.
  - The shadows, made once per case, lay the tops without the names: a top stepped down out of
    a name casts its shadow a few pixels higher than it stands.
- **Snails** (on the gravel path in dry weather, Easy 26; on a blueberry bush, Easy 108):
  a snail comes only on a free square (no object): on the grass, the three squares of an area
  are picked among its free ones; a plant's snail creeps on the free square of its area beside
  it (right, else left, else below), never over the plant's drawing; a plant on a hard floor
  (stone, concrete, path, gravel, paving, cobble) and on sand gets none; the shower's snail
  comes on a free square of a hard floor 2 to 5 s into the spell and leaves 1 to 3 s after it
  (`rainSnailStays`), fading over its last second, as the floors dry (they lighten over 3 s; it
  stayed 25 to 40 s after until then). **The see-through body is the drawing's**: the snail's
  frames (`assets/art/life/snail_f1`, `_f2`) are wholly opaque, but its body is drawn in
  `#bfae9a` and `#8c7a6b`, the gravel's own taupes, so on the path it reads as a hole; an art
  task (a darker or warmer body), not the view's.
- **The candle** ("subtle"): its light glides between 0.84 and 1.10 of itself (0.90 to 1.06
  before); its frames (drawn, or the palette swap) change at random every 80 to 240 ms, always
  to another frame (`flameFrameAt`; before, 40 to 200 ms, and a third of the changes picked the
  same frame again, so many did not show). A frame walks from the board's start (a cache keeps
  where each flame was, so a frame costs a step or two).
- **The sparrow flies**: it flies in and off for 1.2 s over 30 art pixels, slowing to land and
  speeding up as it leaves, flapping (0.6 s over 18 before: gone before the eye found it; the
  audit's six pictures caught none), from or to the left or the right by the visit, mirrored
  whenever it flies left so it always faces its way. A visit still lasts 8 to 20 s, one every 10
  to 30 s a slot: a bird arrives and leaves once a visit.

## 13. The station (2026-12-12, GEN-100)

The three trains are stations (owner, 2026-12-11, night, on the mock boards). What the board
draws for them, by code (`lib/widgets/station_paint.dart`; docs/ArtStyle.md 20): the rails
on every track square, the cars' shells with their windows and couplers over the people
inside (drawn a little smaller, 0.78 of a square), the runner down each car's aisle, the
platforms' yellow line and the buffer stops; the engine's nose is a drawing two squares wide
that heads away from its cab (`Art.trainNose`). Every car is two squares wide since
2026-12-12 (the owner's option A). The cars bob, gently (section 9, `trainCars`,
`trainBobOf`): the shells and runners take each car's bob (`paintTrack`, `paintShells`,
`shift`); a board with a train is drawn again every 100 ms (`lifeStep`). The order of the board (section
1): the rails over the floors and under the lines and walls; the shells after the grid lines and
under the shadows, the objects inside and the people (owner, 2026-12-13, input/train_inside.png:
"The objects inside of the train should be drawn on top of the train"; after the people and before
the weather until then), a head inside a car drawn over its shell.

## 14. The art install of 2026-12-12: critters, drawn scenes, water, seesaw, lights on the tops

The owner, 2026-12-12: "not all the animations and graphics seems to be in", ruled the same
day: the drop-ins (docs/Art.md 14) and their code. The critters follow docs/drafts/Critters.md
as the owner answered it (TODO.md, "Critters ... owner's answers"). Tests:
`test/widgets/critters_test.dart` (and `board_life_test`, `board_review2_test`,
`board_ground_test`, updated). Pictures before and after (a Beach, a City, a Farm, a Christmas
village, the Cats' rooftops, still and alive): `output/scratch/more58/` (`before/`, `after/`,
`compare_*.png`).

**The critters** (`critters.dart`):

- **Who, where** (`critterPlaces`, per place id; a copy in another period takes its base's):
  the draft's section 1 with the areas the places have today. Home: hedgehog and ladybird in
  the Garden, a mouse in the Garage or Hall (rare), the kitchen beetle in the Kitchen (rare;
  "the cockroach as a cartoon beetle"). Beach: crab (Sand, Rocks), gecko (Rocks, Dunes),
  seagull (Pier, Sand), fish (Sea). Forest: squirrel (Pines, Clearing), owl on a pine (rare),
  frog (Stream, Lake), dragonfly (Lake), bat (Cave, rare). City: pigeons (Square, Street),
  ladybird (Park). Farm: hen (Yard), mouse (Barn), rabbit (Field, Orchard), hedgehog
  (Orchard, rare), frog (Pond, Stream), dragonfly (Pond). School: ladybird, pigeon (Yard).
  Train: pigeons on the platforms and the forecourt, a mouse among the parcels (rare). Ship:
  seagulls (Deck, Bow), a mouse in the Hold (rare). Camp: squirrel (Woods), frog, fish and
  dragonfly (Lake). Hotel: ladybird (Garden), dragonfly (Pool). Park: squirrel (Lawn, Rose
  Garden), frog, fish (rare), dragonfly, heron (rare) at the Pond and Stream, pigeons on the
  Path. Museum: ladybird (Garden), a mouse (Hall, Dino Room, rare). Cats: the cats' Home
  (ladybird, hedgehog, a spider in the Garage, rare), the cats' Farm (as the Farm, no mouse),
  the Flower Market (ladybird, dragonfly, frog, pigeon), Paris (pigeons), the Apartment
  Building (pigeon, ladybird, a spider in the Cellar), the Cat Cafe (ladybird), the Rooftops
  (pigeons, a seagull, rare). Christmas: the robin in every place's snowy areas, the snow
  hare, a mouse with a crumb indoors, the owl and the fox in the Stable's Pine Wood, the fox
  at the Ski Slope and the Frozen Lake, the seal at an ice hole of the Open Ice (rare), the red
  squirrel in the Winter Town and the Winter Park, pigeons in the towns. The sparrow,
  butterfly, bee and snail come as before at their plants and floors; the robin takes the
  sparrow's crowns on a snowy floor. **Not built:** the ants (by code) and the History places
  (the scarab, snake, parrot, rat, koi and ibis are drawn and wait for them).
- **Cats** (owner: "no mouse, rat, fish or cat critters in Cats"): `Critter.notInCats` is
  left out of every Cats case, the five places Cats shares with Detective included.
- **The squares** (`critterSquares`): a walker, a flier, a stayer under a roof or the
  dangler on a free square (no object) of its areas, never water or ice; a swimmer or the
  dragonfly on a free water square (the seal also on an ice hole); a wader on a water square
  at its shore; the frog on a free dry square beside its water; the owl on a tree's crown. A
  critter never stands on a square with a head or a hint's mark (a tall one, the sparrow's
  rule, not in the square above a head either).
- **Never where an object is drawn** (owner, 2026-12-12 23:38, input/bird_hover.png, a farm
  case: "Bird seems to hover above that bush"; a bird stood at the foot of the square just
  above a hedge, and in the front-on camera it read as floating over it). A free square is
  one no object covers (a long or cornered object covers every square it spans) and whose
  square below holds no object either, whatever that object's height: its top meets the
  critter's feet (`critterRoom`, used by `critterSquares`, the snails on grass and after rain
  and the snail beside its plant). Kept on purpose: the sparrow and the robin in a tree's
  crown, the butterfly and the bee on their flowers, the owl on its crown, the seal in its
  ice hole. A person is kept off at draw time, as before (the board's `blocked`). Test:
  `critters_test.dart`, every case with a hedge and a tree, all modes.
- **Their shadows** (APP-UX-077, since 2026-12-18; owner, the mouse in the Hall: "the mouse
  shadow is too far under the mouse so the mouse looks like it's floating"): a critter on the
  ground (a walker, the frog, the snail) stands with the lowest opaque pixels of its current
  frame on its foot (`critterPlant`, from the table `critter_feet.dart` that
  `tool/make_critter_feet.py` measures on the drawings; run it again after a redraw), and its
  soft shadow (an oval in the shadows' ink, 0.3 at its middle, its outer ring half that, 0.7
  of the drawn body's width; `critterShadow`, painted by `paintCritter` before the critter)
  has its middle on the bottom of those pixels, touching them, across the middle of the body.
  A sitting bird (the sparrow, the robin, the parrot, on the ground or a perch) has a faint
  one (0.12) at its feet the same way; a flyer in the air has none (owner: "no shadow for
  flyers": the butterfly, the bee, the dragonfly, a bird flying, the ladybird's flight, the
  frog at the top of its hop); the swimmers (their ripples), the waders, the owl, the bat and
  the spider none. What was true before: docs/History.md.
- **How often** (owner: "critters now and then (one every 20-40 s, gone in a few seconds)"):
  one at a time, a new one every 20 to 40 s (start to start), staying 4 to 7 s
  (`critterVisits`), picked by weight (common 3, now and then 1, rare a quarter and at most
  once every 3 minutes a board). The three slots of 8 to 20 s visits ended that day
  (docs/History.md). A snail still comes in a shower; since 2026-12-13 a critter's visit that
  would meet it is left out (`LifePlan.oneAtATime`; owner: "At most one critter at a time per grid"):
  never two at once on a grid, each grid of a two-grid case its own, and `critterFrames`
  draws one at most.
- **The weather** (owner: "critters hide in the rain"): a visit in the open that meets a
  shower is left out, but the frog's, the hen's and the snail's; in falling snow only the
  robin, the snow hare, the fox, the squirrel and the seal come. Indoors nothing changes.
- **How each moves** (`critterNow`, facing right as drawn, mirrored going left): a walker
  comes in at one side of its square, stops in the middle with its second motion (a sniff, a
  peck, a look, the crab's claws) and goes off at the other side, fading in and out; the robin
  flies in, hops and flies off as the sparrow does; the dragonfly hovers over the water; a fish
  or the seal rises, plays its frames once and sinks; the frog croaks on the bank and hops off;
  the heron stands in the shallows dipping its head; the owl blinks on its crown, the bat
  stretches under its cave's roof, the spider lets itself down on its thread and climbs back.
- **Size** (owner: "critters 1.5 x life size"): `Critter.pixel`, one and a half times the
  draft's size in life at 64 a square over the drawing's visible width (a mouse about 0.42 of
  a square across, a fox 0.66, a ladybird 0.14). The four first creatures keep their size.
- **A placed piece** (owner: "a placed piece makes a critter scurry away (no game effect)"):
  a critter seen on a square that a piece then takes runs (a walker), flies (a flier) or sinks
  (a swimmer) off over 0.5 s, fading (`scurryTime`); one never seen there does not come
  (`CritterStir`, kept per case and grid, forgotten when the board's seconds start again).
  Since 2026-12-13 (owner: "critters should not appear in squares which have characters
  placed in them") the square its resting foot lies in counts too: a bird perched on a crown
  in the square above, a bat under the top, keeps off a square a person holds and leaves when
  one is placed there (`CaseGrid._footSquare`).
- **A tap** (owner: "a tapped critter reacts a little (a hop or flap, a tiny sound; the
  switches respected)"): `CaseGrid` finds the critter under the finger (its drawing's box, at
  least a third of a square), it hops 3 art pixels over 0.45 s (a flier flaps), and the case
  screen plays `Sfx.critter` (a two-blip chirp at half its loudness, made by
  `tool/make_sounds.py`, with the tick of a tap; silent with the Sound switch off, no buzz with
  Vibration off). The tap then goes on to its square as any tap does: a tap is never lost.
- **Reduce motion** (section 6): no critter at all; none in a lesson, the glossary or a book.

**The drawn scenes** (the 59 scene animations of `sprites/pixellab/anim/`, laid as drawn frames,
docs/Art.md 14): every one-square drawing with `_f1`... plays them as before; since that day the
long and cornered ones too (`wide/<name>_h1_f1`..., the blank drawing of a table none), each
kind at its pace (`frameMs` and `frameEvents` in `board_life.dart`):

| Kind | Frames | Pace |
|---|---|---|
| swing | 8 | 180 ms, round and round |
| reeds, beach grass, flower bed, flower stall | 8 | 220 ms (a gentle sway) |
| palm | 8 | 240 ms |
| tent, deckchair, washing line, stall | 8 | 170 ms (a flutter) |
| umbrella | 8 | 160 ms |
| kiosk (and the Vintage kiosk) | 8 | 180 ms |
| clock | 8 | 250 ms |
| ship wheel | 8 | 200 ms |
| washer | 8 | 120 ms |
| wrapping table (lying; standing kept, too wide) | 8 | 200 ms |
| ski lift (the chairs sway) | 8 | 220 ms |
| chocolate fountain | 9 | 160 ms |
| cow, pig (a tail's swish), diving board (a spring), cat tree (a pom-pom), duck (a dip) | 8 or 9 | once through every 4 to 8 s, 120 to 180 ms a frame |
| seesaw | 8 | 300 ms, only while someone stands on it (below) |
| the coffees (a top) | 5 | 180 ms (the steam) |
| the flames (fireplace, campfire, candle, lantern, stove, bread oven; the lantern and candle tops) | 4 to 5 | at random, 80 to 240 ms (section 12) |

A board with any of these kinds is drawn every 40 ms while it lives (`lifeStep`), as one with a
flame.

**The water** (owner: "the new water waves ... replacing the painted waves on water floors"):
every water square is laid from `floors/water_f1`... (PixelLab's nine tile-safe frames), all in
step, a new one every 200 ms (`waterFrameMs`); still, the first. The painted waves and shore of
sections 9 to 11 stay behind `drawnWater` (a board without the frames, and the tests that read
the waves). The reflections and the floats' bob are unchanged.

**The seesaw** (owner: "persons standing on seesaws should bob up and down together with the
seesaw"): its tilt frames play only while someone stands on it (`BoardObjects.layout`'s
`ridden`); a person on an end rises and falls by `seesawEndLift` (art pixels of the grid of 64
per frame, after `sprites/pixellab/anim/seesaw_ends.json`: the left end lying across, the far
end standing; the other end against it; mirrored with the drawing): `BoardObjects.seesawLift`,
the head moved by it in the painter. Still: level.

**The floats and who is on them** (owner, 2026-12-13 09:11, input/morning_surfboard.png: "The
surfboard and other floating objects should bob like the boat when on the water. People standing
on them should bob too together with the object"; the same morning: "Objects in the water should
not bob synchronous"): every kind a pack lays on water that floats is in `floatKinds` (the
surfboard and the beach ball joined it; the rocks, the reeds, the footbridges, the lane rope and
the diving board stay still). Each float bobs on its own pace and phase (`bobPeriodOf`, `bobAt`,
seeded by its first square), so no two keep step; `floatBob` gives an object's lift, and a head on
any square of a float (and its reflection) is lifted by its float's, in step with that float only
(`_floatLift` in the painter). Reduced motion stops both. Tests: `test/widgets/board_life_test.dart`
(two floats out of step; a head's offset equals its boat's).

**The lights on the tops** (owner, review 2: "make sure this emits light effect too with a
small animation"): a lantern or a candle on a table (`lightTops`: lantern, candle,
narrow_candle) plays its flame's frames at random and gives a small light, glowing and
flickering as a candle's (`paintShade`'s `tops`, 0.6 of a lamp's reach and glow,
`topLightShare`; `flameLightAt`); where each stands is read from the laid tops
(`BoardObjects.topLights`). **The coffees** (the narrow top drawn as two cups, "no longer salt
and pepper"): `tops/narrow_coffees` everywhere in the code and the art, its steam playing.

**The ski lift** sways by its drawn frames as any one-square drawing (220 ms).

## 15. Perches: where a perching critter lands on an object (owner, 2026-12-13 morning)

Owner, on the phone (main 2973a4a1): "Bird lands on top of square not on top of object itself.
Should define bird landing point coordinates on objects. An object can have several bird landing
points, for example a tree can allow bird to land in it in several places"; and on his
screenshot (input/morning_square_bird.png) a sparrow sat on the board's top frame over column 1:
a critter never lands outside the board, on its frame or on its numbers.

- **The data**, next to the art: `assets/art/perches.json`, by kind and then by drawing (each
  variant `_2`, each lie `_h1`/`_v2`, each corner `_ne1`..., each period's own `vintage/...`),
  each point in the drawing's own art pixels from its top left, where the critter's foot is.
  Written by `tool/make_perches.py` from the drawings themselves: on a crown (trees, the palm,
  bamboo, a bush, a hedge, a flowering bush) points along its rounded top and two inside the
  foliage; on anything else points on its topmost part only (a fence's posts, a bench's back
  rail, a lamp's head, a stall's awning, a rock's top), square by square across a long one.
  28 kinds, 110 drawings, looked at on output/scratch/more69/perches/sheet.png.
- **Who lands**: the sparrow (and the robin in its place on snow) on any kind with perches in an
  area in the open; the butterfly and the bee on a flowering plant with perches; the owl on a
  crown with perches; the robin and the parrot on an object's square too, should a visit put
  them there. A kind with no perches gets no landing (`landsOn`; the plan leaves it out). With
  the art not loaded the first rule holds (the sparrow on a crown, the butterfly and the bee on
  a flower), which the tests without art rely on.
- **Where**: a critter picks one of the drawing's points by its visit's number (those over its
  own square first, on a long object), as the drawing is laid on the board (its turns and
  flips), and sits exactly there: the sparrow without its little hop, the butterfly and the bee
  still on their flower; it flies in and off as before. A point outside the board's squares
  (half a wall in from the edge: the frame, the numbers, a tall drawing of row 1 rising over
  them) is never used. `perchFinder`, `perchesOn` (`lib/widgets/perches.dart`), used by the
  painter and by a tap on a critter; `test/widgets/perches_test.dart` (a landing equals a perch
  of its object, inside the board; a kind without perches gets none).

## 16. The ski lift: cables, hanging chairs, the Piste's poles (2026-12-13, GEN-103)

The owner, 2026-12-13, concept C of `output/scratch/more76/ski_resort.png`: "the cable drawn by
code between them; the chairs hang still at their places, slightly bobbing up and down like the
trains ... a new area "Piste" (groomed stripes, orange edge poles)". In
`lib/widgets/ski_lift_paint.dart`:

- **The line** (`LiftLine.of`) is read from the case's pylons and ski chairs, from the Summit's
  end; the view makes no line of its own (the engine decides, the view draws).
- **The cables** (`paintLiftCables`): two thin lines (one art pixel) of the pylons' dark steel,
  only between each pair of consecutive pylons (`LiftLine.spans`), from the pulley wheels
  (`cableDrop` 17 art pixels below the drawing's top, `cableSpread` 15 either side of its
  middle). Down a column they run either side of the pylons; along a row both run across, the
  far one 3 art pixels higher. Drawn after the objects and the room's lips, before the shade,
  the doors and every head: over the floors and the objects, under the people. Decor only.
- **The chairs hang**: on a lift down a column each chair is moved to its cable's side, the
  chairs taking turns (up one cable, down the other: `LiftLine.sideOf`); along a row they hang
  in their square's middle. Their clamp meets the cable.
- **The chairs bob** as the floats do (`floatBob`, `bobAt`: one art pixel of 32, each on its own
  pace and phase, so out of step), anywhere, not only on water; whoever sits on one rides with it
  (`_floatLift`). Still (reduced motion, a still board): no bob. A board with a chair is drawn
  again at the slow step (`lifeStep`). The cable stays still.
- **The Piste** has its drawn floor (`floors/piste.png`, stripes top to bottom), turned a
  quarter where the Piste lies across the grid (`board_ground.dart`). Its short orange edge
  poles (`paintPistePoles`) were taken away on 2026-12-14 (owner, input/19.jpeg: "the Piste needs
  no orange poles around it now that the Summit has its rope line"); the Summit's rope on posts
  (docs/Borders.md 15) is the slope's one marked edge.

Tests: `test/widgets/ski_lift_view_test.dart` (the line, the spans only between pylons, the
chairs' sides, no poles on the Piste), `test/widgets/board_life_test.dart` ("GEN-103 a
head on a ski chair bobs with it ..."). Pictures: `output/scratch/more77/` (ten Ski Slope cases
from 4 x 4 to 12 x 12, still and at two moments, `contact_sheet.png`).
