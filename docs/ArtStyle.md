# Art style guide: the drawings of the board

The rules every drawing of the board follows: objects, long objects, heads, floors,
overlays (the looks) and the things to find. Written 2026-12-11 from the owner's rulings of
that day (TODO.md, "A style guide for the drawings"), the art in use (`assets/art`), the
owner's references (`input/farm_example/`, the look to aim for; `input/heroes3_example/`, too
detailed) and a pilot of the Home drawn to these rules (section 18). `docs/Art.md` keeps the
history of every sheet; this file says how a drawing must look from now on. The interface
(icons, panels, the place tops, `assets/art/ui/`) is not covered: it is drawn at its own sizes.

**Status (2026-12-11): a guide, not yet applied.** No file of `assets/art` follows it yet; the
pilot is AI drafts under `output/` for the owner's look (round 1, then round 2 to the owner's
rulings on round 1: "a bit richer", the palette widened by the colours the heads were missing,
heads on 48 pixels with a drawn blink, textured code floors, one view, magenta sheets, every
drawing touched up by hand; section 18). Section 17 lists what the view must change before the
first drawing to this guide goes into `assets/art`.

The owner's problem, in his words (2026-12-11): "the drawings that we have are inconsistent
... Some items are too pixelated (big pixels) while others have higher resolution ... keep
the level of detail more minimalistic like in the farm_example, when in doubt." Measured the
same day: today's drawings sit on grids of about 30 to over 96 art pixels a square, with a
median of 131 to 212 colours a drawing (`output/concepts/art_audit_2026-12-11.md`).

## 1. The grid: 32 art pixels a square

| What | Canvas (art pixels, width x height) |
|---|---|
| a one-square object, a thing to find | 32 x 32 |
| a head, a look over a head, a head's blink frame | 48 x 48, shown on one square (section 13) |
| a tall one-square object (section 8) | 32 x 42 (the square and a rise of 10) |
| a long object lying (two squares; three squares) | 64 x 32; 96 x 32 |
| a long object standing (two; three) | 32 x 64; 32 x 96 |
| a tall long object (wardrobe, bookcase) | 64 x 42 lying, 32 x 74 standing |
| a corner object (L of three squares) | 64 x 64, the empty quarter clear |
| a floor | 32 x 32, seamless |

- **One grid for every drawing** (owner, 2026-12-11, by multiple choice). *Why:* the mix of
  grids is what reads as inconsistent; at 32 a drawing is still readable on the phone
  (`output/scratch/more16/pixel_grids.png`: at 16 they turn to mush, at 24 the details go),
  and 32 is the farm pack's 16 doubled, so its look carries over with room for the clue
  objects' distinguishing parts.
- **The view draws an art pixel as a whole number of device pixels** (3 or 4 on the middle
  grids; 128 device pixels a square shows 4). *Why:* a 32-pixel drawing scaled by 3.4 gets
  uneven pixels, the "some big, some small" look the owner named.
- **The canvas is the squares, the margins are in the drawing.** The view lays a drawing on
  its squares as it is (no 0.88 fit, no (n - 0.1) by 0.95 fit as today). *Why:* one rule for
  every file; a margin drawn by the artist is a margin the artist chose, and a fit by the view
  changes the pixel size per drawing.

## 2. Placement inside the canvas

- **Every object stands on its squares' bottom**: its lowest pixel on row 31 of the square or
  row 30 (one pixel left for the contact shadow's lip, section 9). *Why:* in a front-and-above
  view a thing stands where its feet are; the contact shadow sits under the feet.
- **Side margins: at least 1 pixel each side; top margin at least 2 pixels** unless the kind is
  on the overflow list (section 8). *Why:* two drawings in neighbouring squares must not touch,
  or they read as one object.
- **How much of its square a drawing fills, by class:**

| Class | Width (of 32 a square) | Height | Examples |
|---|---|---|---|
| small thing | 12 to 20 | 12 to 20 | a vase, a cardboard box, a bin, a basket, the things to find |
| seat | 18 to 26 | 22 to 28 | chair, stool, armchair, camp chair, driver seat |
| furniture | 24 to 30 | 22 to 30 | small table, shelf, washstand, stove, safe, cat tree |
| plant, tree | 22 to 30 | 26 to 32, a tree up to 42 | plant, rose bush, tree, apple tree, fir tree |
| flat on the floor | 26 to 30 | 18 to 28 | round rug, mat, ice hole, towel |
| long furniture sat or stood at | the length less 2 | 14 to 16 deep (half a square) | long table, kitchen worktop, counters, desks (owner, 2026-12-10, docs/Art.md 12.61) |
| long furniture against a wall | the length less 2 | 24 to 30 | sofa, bed, piano, wardrobe, bookcase |
| bench | the length less 2 | 10 to 12 deep (a third) | long bench, park bench, corner bench (12.55) |
| vehicle, boat | the length less 2 | 24 to 30 | car, bus, boat, sleigh |
| head (of 48) | 40 to 46 | 42 to 46, neck at the bottom | every head (0.9 of a square, APP-UX-014) |

*Why:* the size of a drawing tells its kind as much as its shape (a vase is small, a cupboard
fills its square), and the owner's ruling of 2026-12-10 that things sat at leave floor beside
them (12.61) is kept as a number.

## 3. The view

- **Three-quarter top-down, from the front and above, looking up the screen**: the top of a
  thing and its front face (the face toward the bottom of the screen); the top drawn at about
  half its true depth, the front at about half its true height. **Never a side face, never a
  corner view, no perspective.** *Why:* it is the view of most of today's art (the sofas, the
  piano, the wardrobes, the counters, docs/Art.md section 1 and 12.11) and of the farm pack.
  Today's one-square tables, crates, boxes and chairs are drawn from a corner (an isometric
  look): those are the exceptions to remove in the redraw, because two views side by side are
  part of what reads as inconsistent. **One view everywhere** (owner, 2026-12-11, on round 1,
  where the chair, the small table, the crate and the cardboard box still came from a corner):
  in round 2 they are drawn front-and-above. A thing that faces a side (the chair, Back.left in
  `drawnBacks`) is the same camera with the thing turned: the chair's ladder back stands upright
  along its left edge, its seat a flat rectangle, its legs straight down, so the view can still
  mirror it to put its back on a wall.
- **Straight from above**: what lies flat (rugs, mats, blankets, towels, a ladder on the
  floor, ice holes) and the bed (docs/Art.md section 1, 2026-12-01).
- **A standing long object** (the `_v` drawings) is the same object turned a quarter and seen
  by the same camera: its top as a long block, its face toward the room as a strip on the side
  away from its back; a sofa standing shows its backrest along one side and its seats facing
  the room. Its back is on the side the facing table says (`drawnBacks`, APP-UX-016, docs/Art.md
  12.23). *Why:* the view mirrors a backed drawing to put its back on the wall; a drawing whose
  back is not on a side cannot be mirrored.
- **A corner object** is named by its empty quarter (`ne` = top right empty); its backs, if any,
  along its outer edges (12.23).

## 4. The outline

- **A 1-pixel outline round every drawing's silhouette, in ink `#1c0f1a`.** Inner lines (a
  door's split, a cushion's seam) in the material's dark step, never in ink. (Round 1 allowed a
  selective outline in the material's darkest step; in round 2 the reduction gave mixed rings of
  ink and dark steps that read as gaps, so the outline is ink only, 2026-12-11.) *Why:* the farm pack's look; the
  outline keeps an object apart from any floor (a brown table on a wood floor); a black inner
  line at 32 pixels turns every part into a cartoon cell.
- **Floors have no outline**; the things to find and the heads do. Flat things on the floor
  (rugs) have one. *Why:* a floor is a background, the rest sits on it.

## 5. The palette: 114 colours (round 2)

One palette for the whole board, in ramps by material, dark to light
(`output/prompts_style/palette.py`; swatches `output/scratch/more18/palette_r2.png`):

| Ramp | Steps | Colours | For |
|---|---|---|---|
| ink | 2 | `#1c0f1a` `#3b2a33` | the outline; the deepest shade |
| grey | 5 | `#6e6871` `#8e8790` `#c2bcbf` `#e0dcdc` `#ffffff` | porcelain, paper, white goods, pillows (white is the light end) |
| taupe | 4 | `#8c7a6b` `#a8967f` `#bfae9a` `#e3d9cc` | stone, concrete, plaster, grey-brown floors |
| wood | 7 | `#4a2420` `#63301f` `#7c3f26` `#ad6534` `#c47f45` `#d99a5b` `#e8b57c` | furniture wood, doors, frames, wood floors |
| pine | 4 | `#a87440` `#c08b4c` `#e8c487` `#f4dcaa` | light wood, crates, cardboard, straw |
| metal | 6 | `#2e3542` `#414b5e` `#55617a` `#8b9bb3` `#c9d4e3` `#e6edf5` | steel, glass, taps, tools, car trim, cool white |
| brass | 5 | `#7a4a12` `#a06a16` `#c98a1e` `#f5c94a` `#fbe38a` | brass, gold, lamp light, a lampshade's lit edge |
| red | 5 | `#6e1420` `#911a26` `#b5212e` `#e8504a` `#f28a78` | red fabric, the ruby, cars, apples, roses |
| rose | 4 | `#a65a64` `#c97a7e` `#e8a3a3` `#f6cfc8` | pink fabric, carpet, blossom |
| brick | 4 | `#5a2010` `#7a2e1a` `#b85a2c` `#d27a45` | brick, terracotta pots, roof tiles |
| orange | 2 | `#d9731f` `#f29a3c` | orange fabric, fruit |
| blue | 5 | `#1c2f6b` `#26479a` `#2f62b0` `#4a84cf` `#7fb0e6` | blue fabric, denim, navy |
| teal | 5 | `#0f5048` `#196b5f` `#23897a` `#6ccbb2` `#a6e6d2` | teal fabric, sofas, tiles |
| green | 6 | `#173f2a` `#215c2f` `#2c7a34` `#56ad3f` `#a3d65e` `#cbe88a` | foliage, grass, hedges |
| olive | 4 | `#434c28` `#5e6b3a` `#7c8a4e` `#9aa865` | forest floor, dry grass, khaki |
| sage | 2 | `#7d9a7a` `#a3bd9c` | kitchen cupboards, muted green fabric |
| plum | 4 | `#4a2550` `#6a3574` `#8a4a96` `#ad6fb8` | purple fabric, flowers (heads and purple things only, see below) |
| skin | 3 | `#b0704a` `#e3a77d` `#f8d5b8` | round 1's skin; leather on a head's collar |
| water | 5 | `#123f66` `#1f5a8a` `#3fa2d6` `#aee6f5` `#dff6fb` | water, ice, glass shine, light blue |
| cream | 1 | `#fff4d6` | lampshades, linen |
| skin_deep | 8 | `#452d27` `#51332d` `#633f2d` `#693f39` `#7b4b39` `#7b5745` `#87573f` `#a56f51` | measured: dark and brown skin, a dark cat's fur |
| skin_warm | 7 | `#b78757` `#c9936f` `#c99969` `#d5ab87` `#e79f87` `#e7bd99` `#f9c9a5` | measured: medium and light skin, light fur |
| ginger | 5 | `#81392d` `#99452d` `#b76345` `#e1934b` `#eda55d` | measured: red hair, ginger fur |
| blond | 2 | `#815d39` `#cfab63` | measured: blond and fair hair |
| fur | 9 | `#272121` `#333333` `#514b51` `#69635d` `#6f7b8d` `#87939f` `#93938d` `#ababa5` `#e1d5e1` | measured: black hair, grey hair, grey and blue-grey fur |

The interface's own colours (the ruby red of the marks `#c8102e`, the hint's yellow, the
tick's green, the wrong piece's red X) are not in sprites and not in this table.

**How it was made (2026-12-11, three rulings of the owner that day).** Round 1 had 48 colours
(`palette_r1.py`), 3 steps a material. On round 1 the owner asked for "a bit richer" and "More
colours, e.g. 128"; then, on the palette test: "please use the proper color for people's skin
faces, e.g. the dark colored skin people and cat. If there is no need for 128, if we are able to
capture that exact colors missing". So the palette did not grow to 128 for its own sake:

1. round 1's 48 colours, all kept;
2. one more step (two for wood, metal, blue, green) in the ramps that carry the objects, for the
   4 to 5 shades of section 6, and the small ramps orange, sage and cream for what round 1 had to
   borrow (83 colours; `palette_base.py`);
3. the colours **measured** from today's heads (`build_palette.py dominant`, list in
   `output/prompts_style/measured.txt`): each head's most common colours (its skin's light, mid
   and shadow, its hair, its fur) that step 2 missed by more than dE 7, then the 30 that bring the
   most of them within dE 6 (88% of the missed pixels), plus a neutral black for black hair. Each
   is an exact colour of a drawing in use; they form the ramps skin_deep, skin_warm, ginger, blond
   and fur.

*Why:* the measured colours are what the owner saw missing (the dark-skinned people and the dark
cat turned reddish in round 1's test); measured, they are the art's own colours and no more than
needed (114, not 128).

- **The head ramps are for heads, fur and hair.** skin, skin_deep, skin_warm, ginger, blond,
  fur and plum are not offered to an object's reduction (`style_tools.HEAD_ONLY`). *Why:* in
  round 2's first cut, snapped freely, a plant's dark greens fell into plum and fur, a pot's
  browns and a table's wood into skin (2026-12-11).
- **At most 24 colours in an object, 28 in a head, 8 in a floor** (the outline included).
  *Why:* 4 to 5 shades of 3 to 5 materials; the farm pack has 6 to 17 a drawing; round 2's 80
  drawings came at 3 to 24, median 10.
- **The palette is tested** (`output/prompts_style/palette_test_r2.py`, picture
  `output/scratch/more18/palette_test_r2.png`, the layout of round 1's test plus a row of the
  dark-skinned people and the dark cats): mean colour error (CIE Lab dE) round 1 -> round 2:
  floors 8.4 -> 6.3, people 7.7 -> 4.9, cats 9.1 -> 4.5, Christmas 8.1 -> 4.6, the owner's dark
  cases 10.3 -> 4.5. Looked at by eye: the dark cat stays brown, the dark-skinned people keep
  their skin.
- **A colour is added only by changing `palette.py` and this table**, never in one drawing.

## 6. Shading and light

- **Light from the top left. Each material in 4 to 5 steps** (deep shadow, shadow, base, light,
  a highlight) (owner, 2026-12-11, "a bit richer" than round 1's 3 steps). *Why:* round 1 read
  flat beside today's art; one more step gives form without texture.
- **Flat fills, no gradients, no dithering, no anti-aliasing, no half-transparent pixels.**
  Every pixel is fully opaque or fully clear. *Why:* gradients and dithering are the "texture
  noise" ruled out; a half-transparent edge turns to a fringe on any floor not the one it was
  drawn on (the white fringe of the plank bridge, docs/Art.md 12.63).
- **The top face is the light step, the front face the base step, the underside or a recess
  the dark step.** *Why:* the same reading of form in every drawing, so a table and a cupboard
  are shaded alike.

## 7. Detail: what to draw, what to leave out

At 32 pixels a drawing has room for its silhouette and two or three parts, and since round 2 a
little more inner detail (owner, 2026-12-11, "a bit richer": handles, knobs, cushions, leaf
clumps, piano keys, drawer lines). **Draw the parts that say what it is, and the small parts that
make it read as made (a handle, a knob, a seam); leave out everything that is texture.**

| Draw | Leave out |
|---|---|
| a bookcase's 3 shelves, each with 3 or 4 flat coloured blocks for books | book spines, titles, lines on books |
| a wardrobe's door split and two 1-pixel knobs | wood grain, panels' bevels |
| a sofa's cushion split (one line), its armrests | fabric weave, buttons, stitching |
| a tree's 3 to 5 round leaf clumps, its trunk | single leaves, speckled pixel noise |
| roses, apples, tulips as single 2-pixel dots of colour | petals |
| a kitchen worktop's hob (4 dark dots) and one thing on it | knobs, a full set of utensils |
| a car's windows, two wheels, its lights | badges, handles, reflections |
| checks and stripes of 4 pixels | fine checks that become noise |
| a head (48 pixels, section 13): eyes with a white, an iris, a pupil and a 1-pixel highlight; brows; a nose by its shadow; a mouth with a lip tone; hair in a few big locks in 4 to 5 steps | single strands of hair, pores, more than 3 or 4 freckles |
| a piano's keys (a white strip, a black key every 2 pixels); a drawer's line and knob | wood grain on any of them |

*Why:* the owner, 2026-12-11: "more minimalistic like in the farm_example, when in doubt"; and
docs/Art.md section 1, "an object must be nameable at a glance": detail that does not tell
the kind is noise at phone size. Crowded tops (docs/Art.md 12.38) stay forbidden: one or two
big things on a top, not many small ones; the tops laid on blank tables by the view (12.62) are
small drawings of their own.

## 8. Readability: the look-alike families

Clues name kinds ("beside a small table"), so each kind must be told from its neighbours at
32 pixels. The families found in the kinds of the packs (`lib/data/settings.dart`,
`cats.dart`, `christmas.dart`, 187 kinds on 2026-12-11) and the feature each member keeps:

| Family | Members | The feature to keep |
|---|---|---|
| benches | long bench, park bench, garden bench, corner bench, window seat | long bench: ONE bench, a single seat board a third deep with a low back rail on short posts, straight wooden legs, no arm-ends (owner, 2026-12-11: "redrawn as one bench", not round 1's two planks); park bench: a backrest and iron arm-ends; garden bench: one square, a backrest, painted; corner bench: the L; window seat: a cushion against a wall's window |
| tables | small table, dining table, long table, school desk, long desk, corner desk, work table, wrapping table, seat pair table, pool table | small table: one square, bare top; dining table: a cloth; long table: plates in a row; school desk: a slanted top and a chair joined; long and corner desk: a screen; work table: tools; wrapping table: a paper roll and ribbon; seat pair table: two seats; pool table: green felt and pockets |
| sofas and seats | two-seat sofa, long sofa, corner sofa, armchair, chair, stool, train seat, driver seat, camp chair, deckchair, sunbed | two-seat: 2 cushions; long: 3; corner: the L; armchair: 1 cushion and high arms; chair: a ladder back; stool: no back; train seat: a headrest cloth; deckchair: striped canvas; sunbed: flat and long |
| counters | sales counter, shop counter, service counter, serving counter, bank teller counter, bar counter, coffee bar, reception desk, toy counter, praline counter, pastry case, display case, corner counter, corner cafe counter, kitchen worktop | the thing on top decides: a till (sales), goods (shop), a bell (service), trays (serving), a glass screen (bank), stools (bar), a coffee machine (coffee bar), a screen and a bell (reception), toys, pralines, cakes under glass, a jewel under glass; the worktop's hob |
| shelves and cupboards | shelf, bookshelf, bookcase, toy shelf, sweet jar shelf, larder shelves, luggage rack, wardrobe, safe | the contents: blocks of books (bookshelf, bookcase), toys, jars, food tins, suitcases; wardrobe: closed doors; safe: a round dial; shelf: a box and one thing |
| lamps and lights | floor lamp, reading lamp, street lamp, lantern, candle | floor lamp: a pole and a shade at the top; reading lamp: on a bedside table; street lamp: a post with a lantern head, outdoors; lantern: hangs or stands, a handle; candle: a stick and a flame. **A lampshade is a trapezoid, wider at the bottom, with its warm-yellow lit edge; never a round cream blob**: in the pilot a shade drawn round read as a HEAD next to the pieces (output/scratch/more17/style_one_B_review.png) |
| boxes | crate, cardboard box, trunk, suitcase, cargo pallet, barrel, feed bin, bin | crate: slats; cardboard box: open flaps; trunk: a domed lid and straps; suitcase: a handle and wheels; pallet: low slats with goods; barrel: hoops; feed bin: a lid and a scoop; bin: a pedal lid |
| plants | plant, planter, bush, rose bush, hedge, flower bed, tree, apple tree, pine tree, fir tree, palm, bamboo, reeds, beach grass | pot or soil (plant, planter, flower bed); dots of colour (rose bush red, apple tree red on a trunk, flower bed in rows); the outline of the crown (round tree, cone pine, cone fir with snow or baubles, fan palm); stalks (bamboo, reeds, beach grass) |
| rugs and flat things | round rug, long rug, mat, picnic blanket, towel, air mattress | round rug: rings; long rug: a border; mat: plain with a fringe; picnic blanket: 4-pixel checks and a basket; towel: stripes; air mattress: puffed tubes |
| rocks | small rock, big rock, rock pool, stalagmites, dune, snow pile, snow bank | size and colour; rock pool: water inside; stalagmites: points up |

*Why:* docs/Art.md section 1 (a player who cannot tell a table from a desk cannot solve the
case) and the owner's rename of vague names the same day (TODO.md, "No vague object names").
A redraw is checked against its family on one sheet (section 16).

## 9. Tall things may rise into the square above

A fixed list may rise **up to 10 art pixels (just under a third of a square) into the square
above, never sideways, never below** (owner, 2026-12-11, by multiple choice). *Why:* a tree or
a wardrobe squeezed into one square looks like a toy; the rise gives height without changing
the squares a kind takes (the rules see only its squares).

| Rise | Kinds |
|---|---|
| up to 10 | tree, apple tree, pine tree, fir tree, palm, bamboo, street lamp, floor lamp, ski lift, waterfall |
| up to 8 | wardrobe, bookcase, bookshelf, larder shelves, toy shelf, sweet jar shelf, clock, mannequin, statue, cat tree, plant, kiosk, fireplace, chimney |
| up to 6 | clothes rack, umbrella, stall, flower stall, tent, slide, swing, volleyball net, washing line, haystack, fountain (its jet) |

Every other kind stays wholly in its squares. The list is **approved as listed** (owner,
2026-12-11, on round 1).

**The drawing order on the board** (owner, 2026-12-11, on round 1's mock board: "please draw
objects in order - first floor, then grid lines, then objects from top to bottom, so objects
below appear on top of objects above"): the floor; then the grid lines and the walls; then
everything standing on the board from the top row down, an object or a head by the row its
bottom stands on, and in one row the objects first, then the heads (a person stands in front of
the thing in their square); the room names last; the player's marks over all. *Why:* a thing
lower on the board is nearer the camera and covers what stands behind it; it is the order of
the farm pack and of any top-down game. A rise therefore covers the floor of the square above
and may cover the lower edge of a head standing there (in round 2's mock board the plant covers
Adam's chin, the wardrobe Carl's): **an open question for the owner** (section 18), as round 1's
guide had the pieces drawn last, over every rise, so that a rise never hides a piece.

## 10. No shadow in a drawing; the game's contact shadow

- **No shadow in any drawing**: no ground shadow, no cast shadow, no glow (owner, 2026-12-11).
  *Why:* a drawn shadow points one way per sheet and lies on the floor of the sheet it was
  drawn on; the cutters have been removing them by hand (docs/Art.md 12.61).
- **The game draws one contact shadow under every standing object**: an ellipse of ink
  `#1c0f1a` at 25% opacity, as wide as 0.8 of the drawing's bottom row, 0.14 of a square tall,
  centred on the bottom row and reaching 0.04 of a square below it; hard-edged on the art
  pixel (drawn on the 32 grid, no blur). None under flat things (rugs, mats, blankets, ice
  holes, the plank bridge), none under a head. *Why:* one shadow, the same for every object,
  grounds the drawings without breaking the palette; under flat things it would lift them.
- Today's light and shade of the rooms (APP-UX-037: 8%, 20%, 32%, the wall shadows) stays: it
  is the view's, over the floors, under the drawings.

## 11. Animations

**Code-made ambience** (no drawn frames; the view changes colours or draws small shapes):

| Effect | On | How | Timing |
|---|---|---|---|
| water shimmer | the water floor, the fountain's basin, the rock pool | the water ramp's light pixels swap with its base pixels in a fixed pattern | 2 states, 700 ms each |
| ice glint | ice floor, ice hole, ice sculpture | a 3-pixel diagonal of `#ffffff` crosses the square | once every 6 to 9 s, 400 ms |
| fire and candle flicker | fireplace, campfire, candle, lantern, stove, bread oven | the flame's pixels cycle brass light -> red light -> brass base (a palette swap of the flame's own pixels) | 3 states, 120 to 200 ms each at random |
| lamp glow | floor lamp, reading lamp, street lamp, lantern, the fir tree's lights | the light of APP-UX-037 breathes by plus or minus 3% | 3 s a breath |
| chimney smoke | chimney, fireplace (outdoors), the sleigh shed's stove | 2 x 2 grey puffs rise 8 art pixels and fade | a puff every 1.5 s, each lives 2 s |

**Frame animations** (drawn frames, the same canvas, named `<name>_f1.png`, `_f2`...):

| Kind | Frames | Timing |
|---|---|---|
| fountain | 4 (the jet's crest moves) | 160 ms each, looping |
| duck | 2 (head down to drink, up) | 600 ms each, a dip every 4 to 8 s |
| a cat's tail (the cat on the cat bed, the cat tree) | 3 (tail flick) | 180 ms each, every 4 to 8 s |
| a flag (on a stall's or a ship's pole) | 3 (waving) | 200 ms each, looping |
| waterfall | 3 (the white lines move down) | 150 ms each, looping |

**The pieces come alive**: a head **blinks** (a second drawn frame per head, `<name>_blink.png`,
on the same 48 canvas, the eyes closed as a lid line on the skin, everything else the same
pixels so the frame swaps in place; drawn by hand on the touched-up head, owner 2026-12-11: "a
drawn frame per head"; round 2 drew the four pilot heads' blinks), shown 120 ms every 3 to 7 s
at random, never two heads at once, and
**bobs** 1 art pixel up and back when the board has been idle for 5 s (period 2.4 s, each
piece its own phase). All motion stops when the player's Motion switch says so (APP-UX-020).
*Why:* the owner, 2026-12-11 ("Maybe to include some small animations too?"), ruled code
ambience, a few frame animations and living pieces; frames cost drawings, so only where code
cannot do it; motion must never compete with the puzzle, hence idle-only bobs and rare blinks.

## 12. Floors

- **A floor is 32 x 32, seamless, quiet**: at most 8 colours, low contrast, no feature larger
  than 8 pixels. *Why:* things, pieces and names sit on it (docs/Art.md section 2).
- **A light texture** (owner, 2026-12-11, on round 1's flat code floors: "floors with a light
  texture (planks, grout lines)"): planks with a dark seam under each, staggered joints, a little
  shade per plank and a knot in one plank of three; tiles with a 1-pixel grout line; carpet with a
  few 2-pixel stitches; concrete with its slab joints and a few pores; grass with short tufts;
  water with ripples and their troughs. Never noise: every mark is placed by rule or by a fixed
  hash, at most a few per square. A lit edge on each tile was tried and read too busy on the
  board (2026-12-11).
- **A tiled or planked floor has a pitch that divides 32**: 4 pixels (8 repeats a square:
  small tiles, planks, flags) or 8 pixels (4 repeats: slabs, big flags). *Why:* the floor is
  tiled square by square, so the pattern must close on 32; the owner's rule "six repeats or so,
  never three or fewer" (2026-12-10, 12.60) becomes 4 or 8 on this grid.
- **Geometric floors are drawn by code**, organic ones may stay AI (owner, 2026-12-11: path,
  cobble, forest floor). Tile, carpet, wood, concrete,
  stone, metal, deck, roof tiles: `output/prompts_style/floors_by_code.py` (palette colours,
  exact pitch, seamless by construction). Grass, water, sand, soil, snow, path, rock, forest,
  meadow, straw: AI-drawn and reduced, then checked for seams by tiling 3 x 3. *Why:* the
  pilot's AI floors came at 9 to 11 tiles a cell, a pitch that does not divide 32; reduced,
  their joints fell unevenly (output/scratch/more17/style_floors_review.png, first version).

## 13. Heads, looks and things to find

- **A head is a 48 x 48 canvas shown on one square** (owner, 2026-12-11, by multiple choice
  after round 1: heads "portrait-like (towards Heroes 3) on a bigger canvas (48 or 64 px, shown
  at the same size)"; settled on 48). The board stays one grid of 32; only the head is finer.
  The head and a little collar fill 40 to 46 pixels, seen from the front, **portrait-like**
  (towards `input/heroes3_example`'s portraits, but cosy): the face in 4 to 5 skin steps lit from
  the top left, the hair in a few big locks in 4 to 5 steps, readable eyes (a white, an iris, a
  pupil, a 1-pixel highlight), brows, a nose drawn by its shadow, a mouth with a lip tone; the
  ink outline; the skin, hair and fur from the measured ramps (section 5). *Why:* at 32 a face
  has room for two dots and a line; the pieces are what the player looks at most.
- **Whole device pixels:** a square of 32n device pixels shows a 32-grid drawing at n and a head
  at 2n/3, so both are whole only when n is a multiple of 3 (squares of 96, 192 ... pixels); on
  a square of 128 (n = 4) a head shows at 2.67 device pixels a pixel, slightly uneven. The mock
  boards of round 2 use squares of 96. Which square sizes the view allows is for the main
  session and the owner (section 18, questions).
- **A blink frame per head** (`<name>_blink.png`, 48 x 48, section 11): the eyes closed as a lid
  line on the skin, all else the same pixels; drawn by hand on the touched-up head (not by the
  model: a second AI picture of a face never matches the first pixel for pixel).
- A look (hat, glasses, scarf) is drawn on the same 48 grid over the same head outline, in its
  own file, so any look fits any head.
- A thing to find is a small thing (12 to 20 pixels), the strongest colour on its square, the
  ruby in the red ramp with a 1-pixel `#ffffff` glint.
- Cats' heads and the Christmas cast follow the same rules.

## 14. Periods and era looks

A drawing belongs to a period folder when its look depends on the period
(`assets/art/<period>/<folder>/<name>.png`, docs/Art.md 12.65; one name in every period).
The palette is shared; an era changes **materials and which ramps lead**, not the colours.

| Era (period folder) | Materials | Ramps that lead | Leave out |
|---|---|---|---|
| Today (`today/`, the 2010s and 2020s; the everyday places) | white goods, plastic, chrome, fabric sofas, screens | grey, metal, teal, blue | brass, claw feet, oil lamps |
| Storybook (`storybook/`, Christmas) | warm wood, red and green cloth, brass, candles, snow | wood, red, green, brass, grey white | screens, plastic |
| Vintage (`vintage/`, about 1900 to 1970) | dark wood, brass, leather, bottle green, cream enamel | wood dark, brass, olive, skin (leather) | screens, plastic, chrome |
| Medieval (no folder yet) | timber, rough stone, iron, wool, rushes, straw | wood, taupe, brick, olive | glass panes, shine on metal |
| Ancient Egypt (no folder yet) | sandstone, reed, linen, lapis, gold | pine, taupe, brass, blue | wood furniture of later times |
| Ancient Rome (no folder yet) | marble, terracotta, bronze, painted plaster, mosaic | grey, taupe, brick, red, brass | glass, paper |

*Why:* the owner's periods of 2026-12-11 (APP-AST-006) and "The Vintage and historical places'
art is drawn straight to the guide" (TODO.md); the last three need a period of their own, which
is the owner's to rule.

## 15. Drawing with the AI: the procedure

The local MCP (`py -3 tool/review_mcp.py image`, docs/Art.md 12.59; Gemini first, ChatGPT after
two failed tries, at most five tries a sheet, the spend ledger and its cap: the owner raised it
to 35 USD on 2026-12-11; the tool reads it from `IMAGE_SPEND_CAP` or `--cap`, default 20).

**The sheet background is magenta `#FF00FF`** (owner, 2026-12-11: "use magenta backgrounds"),
never white; the cutter removes it exactly. *Why:* a white background leaves light fringes
the owner had to crop, and white is a colour of the drawings (pillows, porcelain).

**15.1 The method, tested on one sheet (2026-12-11, output/scratch/more17/method_test_ABC.png).**
The same 16 one-square Home kinds were drawn three ways and reduced the same way:

| Try | Asked | The model drew (art pixels a cell, measured) | After the reduction to 32 |
|---|---|---|---|
| A | "clean pixel art", with a reference picture of today's drawings already brought to 32 and enlarged 8 times | about 39 | clean, designs and sizes kept |
| B | the same and "each cell exactly 32 x 32 art pixels, big pixels" | about 40 | the same as A |
| C | B's words, no 32-grid reference (the farm pack only) | about 82 | flattest drawing, but sizes and placement ignored, grid lines drawn though forbidden, a glow; reduced, thin parts (lamp poles, chair legs) broke |

**What works: ask for 32 directly (B's words) WITH the 32-grid reference picture, then reduce.**
No model draws a true 32-pixel grid: the words "32 x 32" change nothing (A = B), the reference
picture sets the pixel (about 39 a cell, close to 32), and the reduction makes it exactly 32
with little loss. From the model's own fine pixel (C, about 82) the reduction loses the
1-pixel lines the guide relies on. *Why the reference matters most:* the model follows the
picture more than the words (also found on 2026-12-10, 12.61).

**15.2 The reference picture** (`output/prompts_style/make_refs.py`): the sheet's cells, each
with the brief (the modern draft of `output/generated/modern/tiles/` where there is one, else
the drawing in use) cropped to its box, fitted to the class's room (section 2), brought to 32
(box average, palette snap) and enlarged 8 times by whole pixels, on magenta `#ff00ff`; the
farm pack enlarged 4 times (`output/scratch/more16/farm_example_x4.png`) as the second picture.
**The model copies the reference's noise**: a speckled hedge or a fine check in the reference
came back speckled twice in a row (the standing sheet, tries 1 and 2); clean such a cell in the
reference, or leave it empty and describe it in words. **Round 2** (`round2.py refs`) used
round 1's tiles as picture 1 (already on the 32 grid and the palette) and left EMPTY the cells
round 1 drew wrong (the corner-view chair, table, crate and box, the round lampshade, the
washstand, the speckled hedges, the two-plank bench, the corner sofas, the L fence), described in
words only: all came back in the asked view and shape but the corner sofa (15.7). The heads'
picture 1 is round 1's heads at 1.5 times, picture 2 a hero portrait of `input/heroes3_example`
(`r2/portraits_ref.png`).

**15.3 The prompt blocks** (written by `output/prompts_style/write_prompts.py`, round 2 by
`round2.py prompts` into `output/prompts_style/r2/`; reuse as they are): LAYOUT (cols x rows of equal cells, no grid lines, no text, flat magenta, nothing
magenta in a drawing, never white), STYLE (the farm pack "a little richer", 1-pixel outline
`#1c0f1a`, 4 to 5 shades, a little inner detail, light top left, no texture, no shadow, no
glow; foliage as big clumps; books as blocks; checks of 4 pixels; white pillows; lampshades as
trapezoids), VIEW (one view for every drawing, section 3), PIXELS (the canvas in art pixels), PLACE (the square
and the rise; only TALL cells use it), REF (keep each design from picture 1), and one line a
cell. No file name or header in the prompt: the model writes it under the drawing (12.62).

**15.4 Sheet shapes that keep cells even** (the cell's ratio must be the canvas's): one-square
with rise 32 x 42: 4 x 4 at 3:4; two squares lying with rise 64 x 42: 2 x 4 at 3:4; two
squares standing with rise 32 x 74: 8 x 2 at 16:9 (at 2K); three lying 96 x 32: 1 x 5 at 9:16;
three standing: 5 x 1 at 16:9; corners 64 x 64: 3 x 3 at 1:1 (2K); heads of 48: 2 x 2 at 1:1
(the round-2 prompt: `output/prompts_style/r2/r2_heads.txt`, with a hero portrait of
`input/heroes3_example` as the style picture).

**15.5 The reduction** (`output/prompts_style/style_tools.py`, `cut_pilot.py`): split the sheet
evenly, shave a drawn grid line; clear the magenta (and, for an OpenAI picture, alpha under 224:
OpenAI drew a transparent sheet with a dark glow); a long object's drawing box is fitted to its
room (section 2) so it fills its length; each target pixel takes the MOST COMMON palette colour
of the middle of its block (no averaging: averages make new colours); at most 15 colours, the
rarest merged into their nearest; a lone pixel takes its four neighbours' colour; the outline
pass turns every silhouette pixel into ink. Floors: the ink rule (a joint line that is 30% of a
block stays) and no outline. **Round 2's additions** (`style_tools.py`, `round2.py`; round 1's
cutter kept as `style_tools_r1.py`): an object snaps only to the material ramps (section 5); at
most 24 colours (a head 28, a floor 8); a long object may stretch along its length up to 1.6
times its other axis to fill "the length less 2" (the model drew the beds, wardrobes and
bookcases squat; the piano, about 1.5 squares by design, does not stretch); a drawing that
crossed the even split gets its own crop of the sheet (`round2.CROPS`: the long bench's legs
had fallen into the fence's cell); a size set by hand where the class demands it
(`round2.BOX`: the long bench 94 x 20, a third deep and its back rail).

**15.6 The hand touch-up** (owner, 2026-12-11: "Since the objects are smaller, is it possible
for you to manually check the images and draw individual pixels to make the shape more
correct?", settled by multiple choice: **every drawing**). After the reduction, each drawing
is looked at enlarged 10 times on a grid numbered every 4 pixels (`touch.py show`), read as a
grid of palette letters (`touch.py grid NAME [box]`), and fixed by its own script
`output/prompts_style/fixes/<name>.py` (a `fix(t)` of small operations: set pixels, fill a
rectangle, recolour within a box, mirror one half onto the other, merge specks, clear strays,
close the outline, move a part, flip; `touch.py apply` writes the tiles and the log
`fixes/LOG.md`, every edit with its reason and the pixels changed). What to look for: outline
gaps; legs and edges not straight; stray pixels and specks (1 to 3 pixels of a fifth shade);
symmetric things not symmetric (a rug, a crate, a sofa, a car from the front); a material in the
wrong ramp (a wooden frame gone red); checks that are not 4 pixels; parts the reduction turned
to mush (a chair's ladder back, a hob, a vanity's doors); a drawing that reads as something else
(round 1's reading lamp read as a head); anything in the empty quarter of a corner object; the
model's own errors (a corner drawn the wrong way round, mixed views). A fix keeps the model's
design and changes the fewest pixels that make it right; where a part is mush it is redrawn by
hand in the model's colours. *Why:* the reduction is a machine's guess at each block; at 32
pixels one wrong pixel is a broken leg.

**15.7 What the models did** (the pilot, section 18): Gemini kept the cells and the designs and
was the workhorse; it drew grid lines in about half the sheets though asked not to (shaved by
the cutter); OpenAI's one try drew the cleanest, flattest set (closest to the farm pack) but on
a transparent dark glow and at its own size in each cell (the fit handles both). In round 2
Gemini drew all eight sheets at the first try but one (9 pictures, no OpenAI needed); it drew the
L-shaped corner sofa the wrong way round in both tries of the corner sheet (fixed by a flip),
and it still draws book spines and plank grain when the words forbid them (merged by hand).

## 16. Review steps

1. Write the prompt and the reference (`write_prompts.py`, `make_refs.py`); say the period in
   the prompt file and the progress note (12.65).
2. Generate; **look at the sheet** before cutting. Reject a try for: a drawing across two
   cells, a missing or extra cell, text, speckle noise, a changed design, a side or corner view,
   a shadow or glow the cutter cannot remove.
3. Cut (`cut_pilot.py` or the round's cutter, `round2.py cut`) to tiles named like the files
   they replace.
4. **Touch up every drawing by hand** (15.6) and draw each head's blink frame; keep the enlarged
   before-and-after sheet (`touch.py before_after`).
5. Review sheet, old beside new at 110 device pixels a square on a mid floor
   (`review.py sheet <name> <tiles>`): readable? the same kind? its family told apart?
6. Measure: every tile on the 32 grid (a head on 48), at most 24 colours (a head 28, a floor
   8), outline share 1.0, no half-transparent pixel, palette error 0.
7. A mock board of the place, today beside new (`mock_board.py`), at phone size.
8. The owner on the phone; only then into `assets/art/<period>/...` (section 1 of Art.md: no
   AI drawing is final until the owner has seen it).

## 17. What the view must change first (for the main session)

Not done here (the guide only). Before the first drawing to this guide goes into `assets/art`:
the view lays a drawing on its squares at a whole number of device pixels an art pixel (no
0.88 or (n - 0.1) by 0.95 fit) and knows the canvas taller than its squares (the rise), drawing
in the owner's order (section 9: floor, grid and walls, then objects and heads by row, the room
names last); lays a 48-pixel head on one square and swaps in its blink frame (sections 11, 13); draws the contact shadow (section 10);
`tool/normalise_art.py` and `sizes.json` know 32 as the target and the rise; `test/widgets/
art_test.dart` checks the 32 grid, the palette and opaque pixels. Today's drawings and the new
ones can live side by side during the rollout only if the view keeps the old fit for 80-pixel
files: one rule by file size.

## 18. The pilot: the Home (2026-12-11)

AI drafts under `output/` only; nothing in `assets/`. Sheets, tries and the review pictures:
`output/generated/style/` (sheets), `output/generated/style/tiles/` (80 tiles named like the
files they would replace), `output/prompts_style/` (prompts, references, scripts),
`output/scratch/more17/` (`home_pilot.png` and `home_pilot_phone.png`, today beside the pilot
on a mock 7 x 7 house; `style_*_review.png`, one per sheet; `method_test_ABC.png`;
`palette_test.png`; `palette.png`). The whole account, tries and costs: 
`output/concepts/art_audit_2026-12-11.md`, section "Pilot".

**Round 2 (2026-12-11, to the owner's rulings on round 1).** The same 80 Home drawings (71
objects and 4 heads from 8 AI sheets, 9 floors) plus 4 blink frames: 84 tiles in
`output/generated/style2/tiles/` (the automatic reduction in `.../style2/raw/`, the sheets in
`output/generated/style2/`). Pictures: 9, all Gemini, 1.14 USD by the ledger (5.75 before,
6.89 after; the round held itself to 6 USD by `--cap 11.70`). Every sheet taken at try 1 but the
corners, retried once (both tries drew the corner sofa the wrong way round; each cell taken
from try 1 except that sofa, from try 2 flipped). The heads came portrait-like at the first try.
Path and cobble re-reduced from round 1's AI sheet (no new picture); the other seven floors by
code with a light texture. Every drawing touched up by hand (`output/prompts_style/fixes/`,
80 scripts, log `fixes/LOG.md`). Measured: all 84 on their grid, 3 to 24 colours (median 10),
every colour from the palette, no half-transparent pixel. Review pictures in
`output/scratch/more18/`: `home_pilot_r2.png` (today, round 1, round 2 side by side in the
owner's draw order, squares of 96), `home_pilot_r2_phone.png` (round 2 and today at a phone's
1080 pixels), `r2_*_review.png` (one per sheet: today, round 1, round 2),
`touchup_before_after.png` (every drawing before and after its touch-up, the heads beside their
blink frames), `palette_test_r2.png`, `palette_r2.png`, `floors_3x3.png` (the seam check).

**Open questions for the owner (round 2):** (1) the draw order lets a rise cover the chin of a
head in the square above (section 9): keep, or draw heads last as round 1's guide said? (2) the
48-pixel head is whole only on squares of a multiple of 96 device pixels (section 13): allow
those sizes only, or accept 2.67 on squares of 128? (3) a standing two-square wardrobe and
bookcase came as tall fronts, not as the turned object of section 3 (as in round 1): accept for
those two kinds (they stand against a wall), or redraw turned? (4) the long bench now has a back
rail (as ruled); it must still be told from the park bench (iron arm-ends) and the corner bench
(the L): look at `r2_long3_h_review.png`.

## 19. Checklist for one drawing

- [ ] 32 art pixels a square (a head 48 on one square); canvas as section 1 (a rise only for a kind of section 9)
- [ ] stands on the bottom row; margins of section 2; fill of its class
- [ ] front and above (or straight above if flat or a bed); no side face, no corner view
- [ ] 1-pixel outline on the silhouette; inner lines in the material's dark step
- [ ] palette colours only (an object: the material ramps only); at most 24 (a head 28, a floor 8); no half-transparent pixel
- [ ] 4 to 5 steps a material, light from the top left; a little inner detail; no gradient, dithering, texture, glow
- [ ] touched up by hand: looked at enlarged, read as a grid, its fix script and log (15.6); a head has its blink frame
- [ ] no shadow drawn
- [ ] the parts that name it, nothing more (section 7); told apart from its family (section 8)
- [ ] a backed kind has its back where `drawnBacks` says
- [ ] the period's materials (section 14); named like the file it replaces, in its period folder
- [ ] reviewed old beside new, measured, on a mock board, then by the owner on the phone
