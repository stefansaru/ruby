# Art style guide: the drawings of the board

The rules every drawing of the board follows: objects, long objects, heads, floors,
overlays (the looks) and the things to find. Written 2026-12-11 from the owner's rulings of
that day (TODO.md, "A style guide for the drawings"), the art in use (`assets/art`), the
owner's references (`input/farm_example/`, the look to aim for; `input/heroes3_example/`, too
detailed) and a pilot of the Home drawn to these rules (section 18). `docs/Art.md` keeps the
history of every sheet; this file says how a drawing must look from now on. The interface
(icons, panels, the place tops, `assets/art/ui/`) is not covered: it is drawn at its own sizes.

**Status (2026-12-11, evening): applied to Detective mode as drafts.** The fifteen Detective
places drawn to this guide are in `assets/art` as AI drafts touched up by hand (docs/Art.md
12.67; section 18, its last paragraph); the other modes' drawings are still the 80-pixel ones.
Before that, the pilot was AI drafts under `output/` for the owner's look (round 1, then round 2 to the owner's
rulings on round 1: "a bit richer", the palette widened by the colours the heads were missing,
heads on 48 pixels with a drawn blink, textured code floors, one view, magenta sheets, every
drawing touched up by hand; section 18; then round 3 to the owner's verdict on round 2: the chair's
view, the basin without its towel, bigger roses, the piano without its stool, the long bench back to
its old form, the standing wardrobe and bookcase turned, heads drawn last, shadows shaped like their
objects and lit by the light sources, small life, floats that bob, reflections and weather). Section 17 lists what the view must change before the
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

### 1.1 The tops laid on blank tables (2026-12-11, evening)

A top (`assets/art/tops/<name>.png`: the teapot, the screen, the till... that the view lays on a
blank table or counter, docs/Art.md 12.62, 12.67) follows the same grid as every other drawing:

- **The canvas is exactly one board square: 32 x 32 art pixels, laid by the view at one square,
  so its art pixel is the board's.** Never scaled down by the view, but for one case: since the
  emulator audit of 2026-12-12 (a cake wider than its bar), a table takes the first of its room's
  tops that is no wider than its face and stands clear of its squares and of an area's name; only
  when none does is one drawn smaller, by a whole number of device pixels an art pixel
  (docs/features/BoardLife.md 12). A top never crosses its table's squares (it is cut there).
- **The thing is drawn at its real size on that grid**: most 12 to 22 pixels across (a card
  terminal 12, a monitor with its keyboard 22), front and above like everything else (section 3),
  so a monitor shows its screen and stand, a teapot its spout, handle and lid.
- **Centred across; its lowest pixel on row 24, the foot line.** The view lays the canvas so the
  foot line lies on the middle of the table's top face (the thing stands on the top and may rise
  above the table's back edge); rows 25 to 31 stay clear.
- Transparent around, the 1-pixel ink outline (section 4), the palette's material ramps only
  (section 5), no shadow (section 10).

*Why:* the owner, 2026-12-11, on the phone (the tops of 12.67 were 32 x 32 files laid at half a
square): "should have the same pixel size as the rest of the drawing, not just smaller, but less
pixels too, it is also drawn too small, and in a weird position at the bottom of the countertop.
I cannot tell what's on the long desk, whether it's a monitor or not"; and on the galley, "the
objects on the countertop ... are too small". Laid at half a square, a top's art pixel was half
the board's, the mix of pixel sizes section 1 forbids; at its real size on the board's grid it
reads at a glance. The foot line puts every top on the table, not at its front edge.

## 2. Placement inside the canvas

- **Every object stands on its squares' bottom**: its lowest pixel on row 31 of the square or
  row 30 (one pixel left under the feet, section 10). *Why:* in a front-and-above
  view a thing stands where its feet are; its shadow starts at the feet (section 10).
- **Side margins: at least 1 pixel each side; top margin at least 2 pixels** unless the kind is
  on the overflow list (section 8). *Why:* two drawings in neighbouring squares must not touch,
  or they read as one object.
- **How much of its square a drawing fills, by class:**

| Class | Width (of 32 a square) | Height | Examples |
|---|---|---|---|
| small thing | 12 to 20 | 12 to 20 | a vase, a cardboard box, a bin, a basket, the things to find |
| seat | 18 to 26 | 22 to 28 | chair, stool, armchair, camp chair, driver seat |
| furniture | 24 to 30 | 22 to 30 | small table, shelf, washstand, stove, safe, cat tree |
| plant, tree | 22 to 30 | 26 to 32, a tree up to 42 | plant, flower bush, tree, apple tree, fir tree |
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
  `drawnBacks`) is the same camera with the thing turned, so the view can still mirror it to put
  its back on a wall. **Its back is then seen EDGE-ON** (owner, 2026-12-11, on round 2's chair:
  "wrong perspective, looks off": round 2 drew the ladder back seen flat, a side view's back on a
  front view's seat): the backrest, a slab running front to back along the chair's left side,
  shows as a narrow upright strip (its top edge lit, its near end a darker block at the strip's
  foot); the seat a flat rectangle seen from above with a thin front band and a rail under it; the
  two near legs straight to the floor, the far two as short dark stubs just inside them. No rails
  of a ladder back are seen on a turned chair. *Why:* that is what the one camera sees of a turned
  chair, and it matches the turned sofa (its backrest a strip along one side) and the small table.
- **Straight from above**: what lies flat (rugs, mats, blankets, towels, a ladder on the
  floor, ice holes) and the bed (docs/Art.md section 1, 2026-12-01).
- **A standing long object** (the `_v` drawings) is the same object turned a quarter and seen
  by the same camera: its top as a long block, its face toward the room as a strip on the side
  away from its back; a sofa standing shows its backrest along one side and its seats facing
  the room. Its back is on the side the facing table says (`drawnBacks`, APP-UX-016, docs/Art.md
  12.23). *Why:* the view mirrors a backed drawing to put its back on the wall; a drawing whose
  back is not on a side cannot be mirrored. **The standing wardrobe and bookcase too** (owner,
  2026-12-11, by multiple choice on round 2, which drew them as tall front views): the top a long
  block running down the two squares, the doors (or the shelves with their book blocks) as a strip
  on the side away from the wall, the end panel toward us at the bottom; drawn with the back on the
  LEFT like the other backed drawings (to add to `drawnBacks`: `wide/wardrobe_v1`, `_v2`,
  `wide/bookcase_v1`, `_v2`, Back.left; the main session's).
- **Every standing shelf, rack and board faces the camera** (owner, 2026-12-12, on round 4's
  sheets, docs/Art.md 12.73): a standing whiteboard, clothes rack, larder shelf or roll cage is
  drawn front on, tall and narrow on its squares, never turned edge-on. *Why:* turned, a board or a
  rack is a bare strip at 32 pixels and cannot be named. A net never stands (the rules lay it only
  across a row). The PixelLab larder shelves standing (`wide/larder_shelves_v1`, `_v2`) are drawn
  from the side all the same, the back at the left and the jars open to the right: since
  2026-12-16 they are backed and listed in `drawnBacks`, so they open to the room, as the wardrobe
  (looked at when the owner saw a back-room cupboard with its doors to a wall, more99/
  compare_wardrobe_cat-easy-178.png). An area drawing of a backed kind (`areaDrawings`) is
  listed as the kind's own are (facing_test).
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
| apples, tulips as single 2-pixel dots of colour; **a flower bush's blooms few and BIG, about 12 x 12 pixels**: five round petals, each with its own darker ring so the seams show, lit at the top left round a 3 x 3 yellow heart, the bloom outlined in ink, four on a bush with leaves showing between them (owner, 2026-12-12: "flower petals need to be better defined"; 2026-12-11, night: "fewer, bigger blooms"; before, six or seven of 6 x 6; until 2026-12-11 roses of 5 x 5, a dark curl inside) | single petals' lines, small dots of colour for flowers |
| a kitchen worktop's hob (4 dark dots) and one thing on it | knobs, a full set of utensils |
| a car's windows, two wheels, its lights | badges, handles, reflections |
| checks and stripes of 4 pixels | fine checks that become noise |
| a head (48 pixels, section 13): eyes with a white, an iris, a pupil and a 1-pixel highlight; brows; a nose by its shadow; a mouth with a lip tone; hair in a few big locks in 4 to 5 steps | single strands of hair, pores, more than 3 or 4 freckles |
| a piano's keys (a white strip, a black key every 2 pixels); a drawer's line and knob | wood grain on any of them |

*Why:* the owner, 2026-12-11: "more minimalistic like in the farm_example, when in doubt"; and
docs/Art.md section 1, "an object must be nameable at a glance": detail that does not tell
the kind is noise at phone size. The roses are the exception that proves it (owner, 2026-12-11, on
round 2: "flower bush should have bigger roses, easier to understand what species of flower is
there"): where the kind IS the flower, the flower is drawn big enough to be named. Crowded tops (docs/Art.md 12.38) stay forbidden: one or two
big things on a top, not many small ones; the tops laid on blank tables by the view (12.62) are
small drawings of their own.

## 8. Readability: the look-alike families

Clues name kinds ("beside a small table"), so each kind must be told from its neighbours at
32 pixels. The families found in the kinds of the packs (`lib/data/settings.dart`,
`cats.dart`, `christmas.dart`, 187 kinds on 2026-12-11) and the feature each member keeps:

| Family | Members | The feature to keep |
|---|---|---|
| benches | long bench, park bench, garden bench, corner bench, window seat | long bench: the form of the drawing in use (`assets/art/wide/long_bench_*.png`; owner, 2026-12-11, on round 2: "The long wooden bench in the hall looked better before"): a thin back rail on three posts (the ends and the middle) over a thicker seat board, three short legs, straight ends, plain honey wood; standing, the seat a long strip with the rail along its right side; no arm-ends; park bench: a backrest and iron arm-ends; garden bench: one square, a backrest, painted; corner bench: the L; window seat: a cushion against a wall's window |
| tables | small table, dining table, long table, school desk, long desk, corner desk, work table, wrapping table, seat pair table, pool table | small table: one square, bare top; dining table: a cloth; long table: plates in a row; school desk: a slanted top and a chair joined; long and corner desk: a screen; work table: tools; wrapping table: a paper roll and ribbon; seat pair table: two seats; pool table: green felt and pockets |
| sofas and seats | two-seat sofa, long sofa, corner sofa, armchair, chair, stool, train seat, driver seat, camp chair, deckchair, sunbed | two-seat: 2 cushions; long: 3; corner: the L; (the piano is drawn WITHOUT its stool: owner, 2026-12-11, "the piano chair is almost invisible, let's remove it altogether"); armchair: 1 cushion and high arms; chair: a ladder back; stool: no back; train seat: a headrest cloth; deckchair: striped canvas; sunbed: flat and long |
| counters | till counter, shop counter, service desk, canteen counter, bank teller counter, bar counter, coffee bar, reception desk, toy counter, praline counter, pastry case, display case, kitchen corner counter, corner cafe counter, kitchen worktop | the thing on top decides: a till (sales), goods (shop), a bell (service), trays (serving), a glass screen (bank), stools (bar), a coffee machine (coffee bar), a screen and a bell (reception), toys, pralines, cakes under glass, a jewel under glass; the worktop's hob |
| shelves and cupboards | shelf, bookshelf, bookcase, toy shelf, sweet jar shelf, larder shelves, luggage rack, wardrobe, safe | the contents: blocks of books (bookshelf, bookcase), toys, jars, food tins, suitcases; wardrobe: closed doors; safe: a round dial; shelf: a box and one thing; standing (`_v`), the wardrobe and bookcase are turned (section 3), the doors or the books a strip along the side |
| basins | washstand, sink, kitchen sink | the washstand a white basin on one pedestal with a tap, nothing hung on it (owner, 2026-12-11: "no towel on its right") |
| lamps and lights | floor lamp, reading lamp, street lamp, lantern, candle | floor lamp: a pole and a shade at the top; reading lamp: on a bedside table; street lamp: a post with a lantern head, outdoors; lantern: hangs or stands, a handle; candle: a stick and a flame. **A lampshade is a trapezoid, wider at the bottom, with its warm-yellow lit edge; never a round cream blob**: in the pilot a shade drawn round read as a HEAD next to the pieces (output/scratch/more17/style_one_B_review.png) |
| boxes | crate, cardboard box, trunk, suitcase, cargo pallet, barrel, feed bin, bin | crate: slats; cardboard box: open flaps; trunk: a domed lid and straps; suitcase: a handle and wheels; pallet: low slats with goods; barrel: hoops; feed bin: a lid and a scoop; bin: a pedal lid |
| plants | plant, planter, bush, flower bush, hedge, flower bed, tree, apple tree, pine tree, fir tree, palm, bamboo, reeds, beach grass | pot or soil (plant, planter, flower bed); dots of colour (apple tree red on a trunk, flower bed in rows); the flower bush (the rose bush until 2026-12-11, owner: "the rose bushes look odd, let's call them flower bushes, or make the roses more obvious") a low light-green mound on the ground with four big blooms of five outlined petals and a yellow heart, leaves showing between them (pink, or white in its second drawing), never in a pot (that is a plant); the bush (the BERRY bush, its English name) a dark mound of pointed, jagged leaves (holly or bramble: a serrated outline, so it is told from the flower bush's round one) with many small 2 x 2 shiny berries and grape-like bunches hanging at its edges (red, or blue in its second drawing; never plus-shaped dots, which read as flowers: owner, 2026-12-11, docs/Art.md 12.69, 12.71), never without them (owner, 2026-12-11, on the phone: "The berry bush has no visible berries. I can't tell what the plants bushes are"); the hedge a clipped box (a flat top, a straight front), its top a teal green with leaf clumps, never the grass's own green (2026-12-11, night, the emulator audit: a top in the grass's green read as "an outline with two dark boxes"; docs/Art.md 12.72); the outline of the crown (round tree, cone pine, cone fir with snow or baubles, fan palm); stalks (bamboo; reeds as clumps of blades with big brown cattail heads on transparent ground, a broken ring of ripples at their foot and now and then a lily pad, never a water patch of their own (owner, 2026-12-11: "these have weird background"); the L hedge one clipped box with one outline, its top running on through the turn (12.68); beach grass as tufts of blades on sand) |
| rugs and flat things | round rug, long rug, mat, picnic blanket, towel, air mattress | round rug: rings; long rug: a border; mat: plain with a fringe; picnic blanket: 4-pixel checks and a basket; towel: stripes; air mattress: puffed tubes |
| rocks | small rock, big rock, rock pool, stalagmites, dune, snow pile, snow bank | size and colour; rock pool: water inside; stalagmites: points up |

*Why:* docs/Art.md section 1 (a player who cannot tell a table from a desk cannot solve the
case) and the owner's rename of vague names the same day (TODO.md, "No vague object names").
A redraw is checked against its family on one sheet (section 16).

## 9. Tall things may rise into the square above

*The board's one z-order, bottom to top, the whole of it, is docs/Borders.md 12.1 (owner, 2026-12-13; brought up to date 2026-12-15): floors, soft edges, grid lines, shadows; then row by row the back walls, the objects, the critters, the walls down the board and the front walls; the shade; what a hint lights; the heads; the weather, crosses, marks, glass, tabs.*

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
2026-12-11, on round 1); the view holds it as `risingKinds` (`lib/widgets/board_objects.dart`).

**Drawn whole wherever it stands** (owner, 2026-12-13 morning, on the phone: "The tall objects
on the top row shouldn't be cut at the top of the border"; and on the question asked: "draw them
as they are overlapping the top part on top of the column numbers"): a tall drawing is laid at
its size and never shrunk or cut. In row 1 it rises over the board's top edge and over the
column numbers, drawn over them (the numbers are drawn first); where it rises higher than the
numbers' margin, the case screen leaves that much more room above the grid (`GridHeadroom`,
`headroomOf`, `lib/widgets/grid_headroom.dart`), so that the zoom view does not cut it. Inside
the board a drawing at a room's top rises over the wall at its back and into the square above
as it is, over an object there too; the drawing order below still holds (a lower row over a
higher one, each wall across among the objects, the heads last). *Why:* the owner's ruling; the
earlier rules (below, kept in docs/History.md) cut a sofa and a wardrobe at the board's top
edge. `test/widgets/tall_top_row_test.dart`, `test/widgets/wall_order_test.dart`,
`test/widgets/station_board_test.dart`; before and after in output/scratch/more69/.

**Round a corner, over its inner square** (owner, the same morning: "The corner object should be
drawn on top of the square from row 2 col 5"): an object of three squares in an L (a corner
sofa, a corner bench, a corner counter, a hedge or a flower bed round a corner) is drawn whole
over its 2 by 2 box, over the floor of the inner square its drawing reaches. Until then it was
clipped to its own three squares (2026-12-02: a towel on that square). *Why:* the corner sofa on
the Pier was cut along the inner square's edges.

**The drawing order on the board** (owner, 2026-12-11, on round 1's mock board: "please draw
objects in order - first floor, then grid lines, then objects from top to bottom, so objects
below appear on top of objects above"; and on round 2, by multiple choice: **heads drawn last**):

1. the floors (and on ice and water the reflections, section 11);
2. the grid lines;
3. the shadows of every standing object, one layer (section 10);
4. the objects, row by row from the top, each by the row its bottom stands on (in one row from
   the left), **each wall drawn among them**: a wall across after the objects of the rows above it,
   before those of the rows below it (since 2026-12-12); a wall down the board after the objects
   of its row, before those below (since 2026-12-15; under every object until then); **the
   critters among them**, each after the walls and objects of its foot's row (since 2026-12-15,
   R26-2);
5. the shade of the rooms; what a hint lights; the doors and windows the walls do not draw (since
   2026-12-12);
6. **every head** (and its look), after all the objects and the openings, in depth order capped at
   its lowest quarter (docs/Borders.md 12.3, since 2026-12-14);
7. the weather, the player's marks, the glass; the room names (faint over a head they cannot
   leave); the X of a piece on a wrong square over all.

The full list, with every layer's reason and date, is docs/Borders.md 12.1.

*Why:* a thing lower on the board is nearer the camera and covers what stands behind it (the farm
pack's order, any top-down game's). The heads come last so that **a rise never hides a person**:
in round 2's mock board, which drew each head with its row, the plant's rise covered Adam's chin
and the wardrobe Carl's (output/scratch/more18/home_pilot_r2.png); the pieces are what the player
reads first. The cost: a head may cover the top of a tall thing in the square below it, which is
the lesser evil (the thing is still named by its square). **The doors and windows go before the
heads** since the emulator audit of 2026-12-12 (an open door's leaf drawn over Ginger's head on
Christmas Easy 5, a window frame over Ben's chin on Normal 98): until then they were drawn over
the people. **The X of a wrong piece is drawn last** (the same audit: it was hidden behind the
front of the counter its person stood behind, on Normal 10), and **a room name over a head it
cannot leave is drawn at 45%** (Anna under "Woods"; docs/features/BoardLife.md 12).

**A wall at the top of a room is behind its objects** (owner, 2026-12-12, input/7.jpeg, "7: draw
couch on top of wall": the green sofa at the top of the Living Room of Cats book 1, case 8,
looked pushed under the wall between it and the Hall). The ruling refines the border round's
"walls drawn on top of the objects behind them": "a wall at the top of a room (behind its
objects) is covered by the objects; only the low lip at a room's bottom, in front of them,
covers objects". So the board draws every wall across the board (an area's top or bottom edge,
the grid's top and bottom edges) with the objects: the line between rows r and r + 1 after
every object standing on row r or above (it is the lip at the bottom of their room, in front
of their feet) and before every object standing on row r + 1 or below (it is the wall at the
back of their room, and their rise covers it). The walls down the board stood under every
object until 2026-12-15; since then each is drawn after the objects of its row (owner: "The garden
bench appears to be overlaping the wall. It should be displayed behind the wall"; docs/Borders.md
12.1). Since 2026-12-13 every drawing rises whole over that wall (above). A head is still drawn over it (heads last), and the doors and
windows in a wall still go over it. `wallLineOf` (`lib/widgets/case_grid.dart`),
`test/widgets/wall_order_test.dart`; before and after in
output/scratch/more57/. *Why:* in a front-on view the wall behind a thing is farther from the
camera than the thing, the lip in front of it nearer.

## 10. No shadow in a drawing; the game's shadow, shaped and lit

- **No shadow in any drawing**: no ground shadow, no cast shadow, no glow (owner, 2026-12-11).
  *Why:* a drawn shadow points one way per sheet and lies on the floor of the sheet it was
  drawn on; the cutters have been removing them by hand (docs/Art.md 12.61).
- **The game makes each shadow from the drawing's own outline, flattened and pushed away from the
  nearest light** (owner, 2026-12-11, on round 2: "is it possible to use the shadow in the same
  shape as the object and to take into consideration the lightsources too", ruled by multiple
  choice "Shaped, lit by sources"). It replaces round 2's contact ellipse. None under flat things
  (rugs, mats, blankets, ice holes, the plank bridge), none under a head, none on ice or water
  (the reflection takes its place, section 11). *Why:* a shadow of the object's own shape and of
  the room's light grounds a drawing the way the eye expects; one rule, made by code, keeps every
  drawing free of drawn shadows. Demonstrated in `output/scratch/more19/home_pilot_r3.png` and,
  step by step, `shadow_steps.png` (`output/prompts_style/mock_board_r3.py`, `shadow()`).

**10.1 The light sources.** Per room (an area): its **windows** (each a point at the middle of the
window in its outer wall: the game already places them, GEN-087) and its **lamps** (floor lamp,
reading lamp, table lamp, candle, lantern, the fireplace, the stove's fire, the fir tree's lights:
each a point at its light, e.g. the floor lamp's shade at 16, -4 art pixels from its square's top
left, the reading lamp's at 16, 12). A source lights only its own room (walls stop it). **Outdoors,
and in a room with no source**, the light comes from the top left: the shadow goes along
SUN = (0.55, 0.835) (right and down).

**10.2 The algorithm** (art pixels; the board is N x 32 by N x 32; done once per board, the shadows
do not move):

1. M = the drawing's opaque pixels, as the view lays it (mirrored if it is mirrored); yb = its
   lowest opaque row (where it stands); B = the middle of that row on the board.
2. The nearest source of the room to B; u = the unit vector from it to B; the push k = 4.
   Outdoors or with no source: u = SUN, k = 3.
3. Every pixel (x, y) of M, at height t = yb - y above the foot (tmax = the drawing's height), goes
   to **(x + (8 + k) (t / tmax) u.x, yb - 0.5 t + k (t / tmax) u.y)**, rounded to the art pixel:
   the outline flattened to half its height over the object's own foot, its tip leaning up to 8
   pixels away from the light's side and pushed k more. The push grows with the height since the
   second phone review of 2026-12-11 (owner, on an apple tree: "It should start from the tree
   trunk, it currently has the tree trunk offset"): the shadow starts where the thing touches the
   ground (the whole pushed k, it began 2 pixels beside a trunk and 3 below it). So the shadow
   peeks out on the side away from the light (a window on the left: on the right). A cornered
   thing (an L of hedge) casts each arm from its own foot, the drawing cut where its lowest pixel
   steps (same review: "the shadow of the hedge looks off").
4. Alpha: **0.34 x (1 - 0.45 t / tmax)** of ink `#1c0f1a`, darkest at the foot, fading to the tip
   (where two pixels of one shadow land on one spot, the larger).
5. Soft on the art pixel: a shadow pixel with an empty 4-neighbour takes 0.6 of its alpha. No
   blur: whole art pixels, two or three alpha steps.
6. Clipped to the object's room (a shadow never crosses a wall).
7. All shadows go into one layer (the larger alpha where two overlap, so overlaps do not double),
   drawn over the floors and walls and under every object (section 9).

*Why these numbers:* a shadow thrown the full height of a tall thing (tried first) fell into the
square below, mostly another room, and was clipped away; flattened onto its own foot and pushed
4 pixels, it shows beside the thing in its own square. At 0.34 it reads on the light floors and
stays under the 0.40 where the wood floor's planks start to vanish under it. The lean is capped (8
pixels) because a two-square wardrobe lit from the side otherwise threw a long diagonal across the
room.
- Today's light and shade of the rooms (APP-UX-037: 8%, 20%, 32%, the wall shadows) stays: it
  is the view's, over the floors, under the drawings and their shadows.

## 11. Animations

**Code-made ambience** (no drawn frames; the view changes colours or draws small shapes):

| Effect | On | How | Timing |
|---|---|---|---|
| calm waves (since 2026-12-11; a shimmer of 2 swapped states until then, which the owner saw blink: "There is no need to blink the water, we should show some kind of calm waves motion"; on the second review's pictures: "make them appear and dissapear ... they should appear gradually small move and then dissappear") | every water floor | about two arcs a square (a `#aee6f5` crest of 6 to 8 pixels whose ends dip a pixel, a darker line under it); each wave lives: born small and faint, it grows to its 6 to 8 pixels as it travels 3 to 6 pixels one way (left or right, its own), then shrinks and fades at the end of its travel, never turning back; it rests unseen and is born again in another cell, the waves out of step; sub-pixel smooth; still streaks of `#53aedc` under them and a lit shore (features/BoardLife.md 11) | a life of 3 to 5 s, unseen a fifth of the cycle; a half-pixel rise on a 5 s sine |
| falling water (2026-12-11, until the waterfall's frames are drawn) | the waterfall | a lit streak moves down its own water pixels | 4 states, 150 ms each |
| ice glint | ice floor, ice hole, ice sculpture | a 3-pixel diagonal of `#ffffff` crosses the square | once every 6 to 9 s, 400 ms |
| fire and candle flicker | fireplace, campfire, candle, lantern, stove, bread oven | its drawn frames (below) where they exist, else the flame's pixels cycle brass light -> red light -> brass base (a palette swap of the flame's own pixels); its light glides between 0.84 and 1.10 of itself (the second phone review: "flicker effect on the light"; 0.90 to 1.06 until the emulator audit of 2026-12-12: "subtle") | 3 states, 80 to 240 ms each, unevenly, always another state than the last (since 2026-12-12; 120 to 200 ms, the same again one time in three, before); the light a new level every 30 to 210 ms, eased |
| lamp glow | floor lamp, reading lamp, street lamp, lantern, the fir tree's lights | the light of APP-UX-037 breathes by plus or minus 3% | 3 s a breath |
| chimney smoke | chimney, fireplace (outdoors), the sleigh shed's stove | 2 x 2 grey puffs rise 8 art pixels and fade | a puff every 1.5 s, each lives 2 s |

**Frame animations** (drawn frames, the same canvas, named `<name>_f1.png`, `_f2`...):

| Kind | Frames | Timing |
|---|---|---|
| fountain | 3 (`fountain_f1`..`f3`, `fountain_2_f1`..`f3`: the jet's crest at three heights, its drops falling; 2026-12-11) | 160 ms each, looping |
| candle, candelabra (and any flame) | 3 (`candle_f1`..`f3`, `candle_2_f1`..`f3`: the flame upright, leaning left and short, leaning right and tall, each with a pale core; owner, 2026-12-11: "the flame should have 2-3 frames that change randomly and look like fire") | at random, 80 to 240 ms each, unevenly, never the same frame twice running (since the emulator audit of 2026-12-12; 40 to 200 ms, a third of the changes to the same frame, before) |
| duck | 2 (`duck_f1` swimming, `duck_f2` head dipped to drink; round 3) | 600 ms each, a dip every 4 to 8 s; it also bobs (below) |
| a cat's tail (the cat on the cat bed, the cat tree) | 3 (tail flick) | 180 ms each, every 4 to 8 s |
| a flag (on a stall's or a ship's pole) | 3 (waving) | 200 ms each, looping |
| waterfall | 3 (the white lines move down) | 150 ms each, looping |

**Floats bob** (owner, 2026-12-11: "things like boats, canoes, ducks, as well as other floating
things could have a small animation like in input/farm_example"): every thing that floats (boat,
canoe, rowing boat, pedal boat, raft, duck, swim ring, air mattress, lifeboat) moves **1 art pixel
up and down**, a sine of period **2.4 s**, each its own phase (a fixed hash of its square), always
(not only when idle); its wavy reflection (below) moves with it. The duck also has its drawn dip
frame (above, 2 frames: `duck_f1`, `duck_f2`). A float's drawing sits with its base 6 art pixels up
its square (the water line), so the bob never leaves the square. Code, no frames.

**Small life round the outdoor plants** (owner, same day: "For the plants outdoors we could use like
birds, insects, snails, stuff like that"): few-frame sprites on the board's pixel (a 32 x 32 canvas,
the creature drawn small at its foot; round 3 drew them, `output/generated/style3/tiles/`):

| Creature | Size (art px) | Frames | Where and how | Timing |
|---|---|---|---|---|
| sparrow | 14 x 11 | 3: sitting, wings up, wings down | sits on a tree's or a hedge's crown top; hops 1 px now and then, flaps (f2, f3, f2, f3, f1) before it hops; flies in and off flapping, from or to either side by the visit, facing the way it flies | a hop every 6 to 12 s; a flap 4 x 100 ms; a flight 1.2 s over 30 px (since 2026-12-12; 0.6 s over 18 before, unseen in the audit) |
| butterfly | 12 x 9 | 2: open, closed | flies a slow figure-eight round a flowering plant (flower bush, flower bed, flower stall), about 11 x 6 px | wings 120 ms a frame; a loop in 4 s |
| bee | 11 x 9 | 2: wings up, down | hovers beside the flowers of a flowering plant, a 1-pixel jitter | wings 80 to 100 ms; jitter every frame |
| snail | 15 x 9 | 2: drawn in, stretched | creeps on a free square (never on a plant or an object): beside a hedge, a fence or a plant, or on the grass; on a hard floor (stone, concrete, path, gravel, paving, cobble) only in a shower and up to 3 s after it (since the emulator audit of 2026-12-12); one pixel at a time, and turns back at its square's edge | 1 px every 0.8 s, the frames in turn |

- At most **one creature per outdoor area at a time and three on the board**; each appears for
  8 to 20 s then leaves (the bird flies off its square's edge, the snail fades), a new one after
  10 to 30 s; never on a square with a head, never over a clue mark. Only on outdoor places and
  only near their plants (Garden, Park, Farm, Woods... not on a Beach's sand for the snail).
- **Under the Motion switch** like everything here: off, no creature is drawn at all.
- *Why:* the owner asked for life round the plants; few frames and few creatures keep the board
  quiet, and they never stand where the player reads.

Demonstrated in `output/scratch/more19/life.gif` (a garden corner: the sparrow, the butterfly
and the bee at the flower bush, the snail, the duck and the swim ring bobbing with their reflections).

**Reflections on ice and water** (owner, 2026-12-11: "maybe on the ice we can get a reflection of
the object placed on top of it?", ruled by multiple choice: ice and water). Code-made, no drawing:

- **On ice**: every object standing on an ice square gets the drawing **flipped top to bottom about
  its lowest row**, laid just under it, alpha **0.30** at the foot fading to 0 over **16 art
  pixels**, clipped to the ice squares; still. No shadow on ice (it replaces it). Heads get none
  (a head is a portrait, not a body standing on the floor).
- **On water**: every float gets the same flipped copy from its water line (the bottom of its
  visible part), darkened toward the deep water's blue, alpha **0.45** fading over **16 pixels**
  (0.30 over 12 from the bottom of its box until the second phone review of 2026-12-11, hardly
  seen; owner: "objects (boat) should have a reflection in the water"),
  each row shifted sideways by round(1 x sin(2 pi (row / 5 + time / 1.2 s))) art pixels, and every
  third row left out (the ripple); clipped to the water squares; it bobs with its float.
- Drawn with the floors (section 9, step 1), before the shadows and the objects.
- *Why:* still for ice and wavy for water is what tells the two floors apart at a glance; 0.30
  reads without looking like a second object. `output/scratch/more19/ice_reflection.png`.

**Weather, by mode, now and then** (owner, 2026-12-11: "maybe ocasional rain effects or snow
effects for outdoor areas?", ruled by multiple choice: by mode, now and then; the floors change a
little; under the Motion switch, no new entry):

| Mode | What | How often | How long |
|---|---|---|---|
| Christmas | gentle snow | often: in about two cases of three, from the case's start | the whole case, in spells of 20 to 40 s with 10 to 20 s of calm |
| Detective, Cats | a light shower, or light snow on a place whose period or setting is wintry | about one case in five (a fixed hash of the case id, so a case always has the same weather) | a few seconds at a time: spells of 6 to 12 s, every 40 to 90 s |

- **Outdoor areas only**: the particles are clipped to the outdoor squares (an area the place marks
  as open air, APP-UX-037's 8% level); the rooms of a house stay dry.
- **Rain**: streaks of 2 x 4 art pixels (a 1-pixel line leaning one pixel right over 3 down), the
  water ramp's `#aee6f5` at alpha 0.70, **8 per square** at once, falling **6 art pixels a frame
  of 80 ms** (about 2 squares a second), from fixed hashed starts. The outdoor floors **darken by
  10%** while it rains (in over 1 s, out over 3 s after), and **puddle glints**: about one 2 x 1
  pixel of `#dff6fb` per square, each lit for one frame, at fixed hashed places, about one every
  1.2 s per square.
- **Snow**: flakes of 1 x 1 (70%) and 2 x 2 (30%) pixels, `#ffffff` at alpha 0.86, **5 per
  square**, falling **1 art pixel a frame of 100 ms** with a sideways sway of 1.5 pixels (a sine of
  period 2 s, each flake its own phase). A **light dusting** of single white pixels on the outdoor
  floors, at fixed hashed places, growing to **4%** of the floor's pixels over the first 8 s of a
  fall and melting over 8 s after it. Never on the drawings (only the floors).
- Drawn over the objects and the heads but under the room names and the player's marks, and
  not over the walls' bands (since 2026-12-14, docs/Borders.md 16), at the
  same art pixel as the board (whole pixels, no blur). The Motion switch off: no weather at all,
  no darkening, no dusting.
- *Why:* now and then, outdoors only and a little: the owner's ruling; the weather is mood, not
  information, so it must never hide a piece or a mark (thin, sparse particles; the marks drawn
  over it). `output/scratch/more19/weather_rain.gif`, `weather_snow.gif`.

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
- **On the board a floor is painted per area, not tiled per square** (owner, 2026-12-11, on the
  phone: "Perhaps we could use a single image for flooring, that spans across the relevant
  tiles. If we put one tile per square it would look kind of weird"; ruled by multiple choice:
  painted by code per area). The view paints 19 floors by code as one continuous texture across
  each area, seeded by the case, in this palette: the recipes above, widened so that nothing
  repeats at the square (planks of random lengths along the area's longer side, joints from half
  a tile in). Snowy path, cobble, snowy forest and rock keep their drawing (path and forest are
  painted since the second phone review of 2026-12-11: a gravel path, a forest floor of moss and
  needles; owner: "The path tiles look a bit odd", "the floor on the Evergreens looks weird"),
  mirrored by row and column. The pitch rule above stays for any floor drawn as a tile.
  features/BoardLife.md 9.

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

**13.1 The head template and face style C (owner, 2026-12-11, evening).** This section
replaces the 48 canvas above for every head: **a head is 29 x 29**, the board's own pixel on a
head shown at 0.9 of a 32-pixel square (the view lays any head file over its tile). The
looks (`overlays/`) are drawn at 29 x 29 too. The owner on the options sheet: style "C but please
check that frosty's eyes are off-centered"; the template: "Looks good, but please check every
character"; the scarves moved down; the hats: "the hat looks a bit small for adam's head",
so every hat covers the whole width (x 0 to 28), its crown from row 0, its brim's foot on
row 11, in its own ink outline.

**Style C, on the template's rows:** a lid line of 3 pixels in the skin's darkest step
(row 14); under it a white at the outer side and a 2 x 2 iris (rows 15 and 16): a white
catchlight at its top left, the pupil in ink at its top right, the eye's colour below; brows
of 3 pixels in the hair's colour on row 12; the nose an L of shade (x 15 on row 17, x 14 and
15 on row 18: its side and underside, lit from the top left); the mouth a 3-pixel lip line
(row 20) over a 3-pixel lower lip (row 21) in two lip tones of the skin, nothing below; the
ears one rounded C (skin rows 15 to 18 with a shade on 16 and 17, in an ink frame, its
corners open), mirrored, on both sides. A blink frame per head is the same pixels with the
eyes shut: the lid line on row 16, skin above. Four skin tones, each with its shade, lips
and lid (`output/scratch/more29/tools/heads.py`, `SKIN`).

The rows in other canvas sizes, for a drawing that keeps one: The owner, on all 53 people's heads at board size: "The eyes look odd
for almost all of them. Please give them a uniform style of the eyes, and clearly
recognizable shapes for nose and mouth areas"; then: "Please ensure uniform head styles and
eye position so they fit the glasses/eyewear/hats/scarf as well as think of the people /
character heads from other storylines like historical, or storyline (christmas) to have some
kind of consistent style for these with clearly recognizable face shapes." **Every human
head, of every cast to come, follows one template.** That covers the people, the Christmas
cast and the historical places to come (Rome, Egypt, the castle). Snow folk follow it too.
Animals (cats, reindeer, mice) keep their own shape but take the same outline and eye style.
The rows are those the looks already assume (`overlays/`, laid over the whole head canvas):

| Line | Board head (29 px, 0.9 of a square) | 48 canvas | 80 canvas (today's heads, looks) |
|---|---|---|---|
| hair top | 1 to 4 | 2 to 7 | 3 to 11 |
| hat brim (a hat's lower edge) | 9 to 11 | 15 to 19 | 25 to 31 |
| brows | 12 | 20 | 33 |
| lid line | 14 | 23 | 39 |
| eyes (2 rows) | 15 to 16, x 10-11 and 17-18 | 25 to 27, x 16-19 and 28-31 | 41 to 46, x 28-31 and 47-50 |
| glasses | 14 to 18 | 23 to 30 | 38 to 52 |
| nose | 17 to 18, at x 14 | 28 to 31, at x 23-24 | 47 to 52, at x 39-40 |
| mouth | 20 | 33 | 55 |
| chin | 22 | 36 to 37 | 61 |
| scarf top | 21 (it was 19, over the mouth: moved down 2) | 35 | 61 (it was 55) |
| collar foot | 28 | 47 | 79 |

- **One head size.** Every head with its collar is 27 rows of 29 high, its foot on the last
  row but one. *Why:* the four 48-pixel heads of the redraw filled their square where the 49
  80-pixel heads left a margin. On one board they looked like two casts.
- **The face shape tells the person.** Round, long or square, older (cheek lines beside the
  mouth, a lower jaw), younger (smaller nose, freckles at most). These shapes live in the
  silhouette and the jaw, never in moved eyes. A beard or moustache is drawn round the mouth
  line: a goatee is a moustache line and a chin patch joined at the mouth's corners. *Why:*
  the eyes and mouth must stay on their rows for the looks to fit with no nudging per head.
- **The face style: C**, chosen from three options (A dot eyes, B line eyes with brows, C the
  guide's eye made small; the audit's `output/scratch/more29/face_styles.png`). Animals and
  snow folk keep their own drawing and take only style C's eyes on the eye rows, centred.
- **The collar band** on rows 25 to 27 in the person's colour, under the neck. *Why:* the
  validator found the first redraw's heads without one (the old collars lost in the
  reduction), and a collar is what tells the head from a floating mask.
- **Status (2026-12-11, night):** a first redraw by rule from the old drawings was rejected
  by the validator (faces, lost collars, lopsided glasses, scarves without a knot); the
  owner: "I think 29 pix, but might need to regenerate all of them using chatgpt and
  gemini". All 52 people's heads and their blinks, the Christmas cast and the looks are now
  in `assets/art` at 29 x 29, drawn from AI sheets and touched up to this section (docs/Art.md
  12.70, v2 and v3). They are drafts until the owner's verdict; the cats keep their
  80-pixel looks (`overlays/cats/`).
- **Skin comes from the skin ramps of the person's own tone** (skin, skin_warm, skin_deep),
  never from the wood, brick or pine ramps. *Why:* the validator found faces turned orange
  or yellow by the reduction (2026-12-11); a yellow skin on an East Asian character is a
  stereotype the game must not ship, and the owner asked for proper dark skin.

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
**Round 3** (2026-12-11): a turned object is the models' weak spot. Asked for a turned chair, a
turned wardrobe and bookcase with a flat BLOCKING in picture 1 (`round3.py`: plain colour shapes
giving the view and the proportions; round 1 and 2 had only words and drew front views), Gemini
drew the wardrobe and bookcase in a slanted corner view twice, even when told "every edge
horizontal or vertical", and the chair once in a corner view, once as a pure side profile; OpenAI,
third try, followed the blocking exactly (the wardrobe and bookcase taken from it, on its
transparent dark glow as before). **For a turned object: give a blocking, and go to OpenAI after
two Gemini failures as the rule says**; a chair at 32 pixels is quicker drawn by hand from the
blocking (`fixes3/_chair.py`). Gemini kept the bench's form from a picture of the drawing in use
at the first try (the right reference beats any words), and drew good roses and small animals that
the reduction then turned to mush below about 14 pixels (the flower bush and the derived frames
redrawn by hand).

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
names last); lays a 48-pixel head on one square and swaps in its blink frame (sections 11, 13); draws the heads after all the objects (section 9); makes the shaped, lit shadows (section 10.2:
it needs each room's windows and lamps as points); draws the reflections, the bob of floats, the
small life and the weather of section 11 under the Motion switch; mirrors the turned wardrobe and
bookcase (`drawnBacks`, section 3);
`tool/normalise_art.py` and `sizes.json` know 32 as the target and the rise; `test/widgets/
art_test.dart` checks the 32 grid, the palette and opaque pixels. Today's drawings and the new
ones can live side by side during the rollout only if the view keeps the old fit for 80-pixel
files: one rule by file size.

**Built on 2026-12-11** ([features/BoardLife.md](features/BoardLife.md), APP-UX-038): the order
with the heads last, the art grid known by file size with its rise and the whole art pixel (the
80-pixel drawings keep their fit), the shaped and lit shadows, the reflections (heads too), the
bob, the flicker, the shimmer, the glint, the breath, the smoke, the drawn frames' timings, the
small life and the weather, under the Motion switch. **Still to do:** the 48-pixel head (its
square sizes are the owner's), the blink swapped in (`Art.blinkOf` finds the frame; none is
drawn), the turned wardrobes in `drawnBacks` (once drawn; the bookcase is never stood up, owner
on round 3), `tool/normalise_art.py`, `sizes.json` and `art_test.dart` for 32.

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

**Round 2's open questions, answered by the owner (2026-12-11):** (1) heads drawn last (section
9); (2) the square sizes for the 48-pixel head: still open; (3) the standing wardrobe and bookcase
redrawn turned (section 3); (4) the long bench back to the form of the drawing in use (section 8).
The code floors' texture: "just right", kept.

**Round 3 (2026-12-11, to the owner's verdict on round 2).** 22 tiles in
`output/generated/style3/tiles/` (the cuts in `.../style3/raw/`, the sheets in
`output/generated/style3/`; scripts `output/prompts_style/round3.py`, `gen3.sh`, `touch3.py`, fixes
in `output/prompts_style/fixes3/`, log `fixes3/LOG.md`, every drawing with its own fix):

| Drawing | What changed | From |
|---|---|---|
| chair, chair_2 | turned to face right with the back seen edge-on (section 3) | drawn by hand on try 2's proportions and colours (Gemini: try 1 corner view, try 2 side profile) |
| washstand | the towel and its rail removed | round 2's tile, by hand |
| flower_bush | five leaf clumps and six big 5 x 5 roses, on the ground | drawn by hand after try 1's design (try 2 put it in a pot) |
| piano_h1, piano_v1 | the stool removed | round 2's tiles, by hand |
| long_bench_h1, long_bench_v1 | back to the drawing in use's form, in the palette | Gemini try 1 (picture 1: the drawing in use on the grid) |
| wardrobe_v1, bookcase_v1 | turned (section 3) | OpenAI try 3 (Gemini tries 1 and 2: corner views) |
| bird (3 frames), butterfly, bee, snail, duck (2 each), swim ring | new: small life and floats (section 11) | Gemini try 2 (try 1 returned no picture); the second frames drawn by hand from the first |

Pictures: 8 (Gemini 7, one answered with no picture and cost nothing; OpenAI 1), **0.85 USD** by the
ledger (6.89 before, 7.74 after; held under 4 USD by `--cap 10.85`). Measured: all 22 on their grid,
5 to 17 colours, every colour from the palette, no half-transparent pixel. Review pictures in
`output/scratch/more19/`: `home_pilot_r3.png` (round 2 | round 3 | round 3 with its light sources
circled; heads last, the turned wardrobe and bookcase, the shaped lit shadows),
`home_pilot_r3_phone.png`, `shadow_steps.png` (the algorithm of 10.2 step by step on three
objects), `r3_one_review.png`, `r3_long2_v_review.png`, `r3_piano_h_review.png`,
`r3_bench_review.png`, `r3_life_review.png` (today, round 2, round 3 on their squares),
`touchup_before_after_r3.png`, `life.gif`, `weather_rain.gif`, `weather_snow.gif`,
`ice_reflection.png` (`output/prompts_style/mock_board_r3.py`, `anim_r3.py`, `review_r3.py`).

**Open questions for the owner (round 3):** (1) the turned chair: its back seen edge-on as a strip
(the one camera) reads less as "a chair" than a back seen flat; keep, or draw chairs facing the
camera (back at the top, a ladder seen flat) and let the view not turn them? (2) the shadow's
strength (0.34) and push (4 pixels): right on the phone? (3) a head on ice: no reflection (it is a
portrait), agreed? (4) small life: at most one creature an outdoor area and three on the board, a
few seconds each: too much or too little? (5) the weather's rates (Christmas snow in about two cases
of three; Detective and Cats one case in five, spells of 6 to 12 s): as ruled in words, the numbers
are the agent's. (6) still open from round 2: the square sizes for the 48-pixel head.

**The full redraw, Detective (2026-12-11, after round 3's verdict; TODO.md "The full redraw").**
AI drafts under `output/` only, nothing in `assets/`. The eleven places of today after the Home and
the three Vintage places, place by place, each kind drawn by the first place that lists it and
reused after; the Home's missing files (its second variants, its other ways and corners) drawn in
the spare cells of the places' sheets. Pipeline `output/prompts_style/redraw/` (`inventory.py`,
`rd.py`, `descs.py`, `mock_rd.py`, `review_rd.py`, `floors_rd.py`), fixes and logs
`output/prompts_style/fixes_rd/<place>/` (every drawing its script, `LOG.md` per place), tiles
`output/generated/redraw/tiles/` named like the files they replace (Vintage ones under `vintage/`),
review pictures `output/scratch/more20/<place>_redraw.png` and `<place>_review.png`. 66 pictures,
8.04 USD (ledger 7.74 -> 15.78). Clarifications this round settled (agent, dated, for the owner to
confirm):

- **The chair's files become `objects/stool.png`, `stool_2.png`** (the owner's "a stool instead");
  no `chair.png` is drawn. *Why:* the kind is renamed; the files follow the name.
- **No upright or cornered fence and no standing bookcase is drawn** (`fence_v*`, `fence_ne*`...,
  `bookcase_v*`). *Why:* the fence lies only across (acrossOnly, GEN-046) and the owner ruled the
  bookcase "never stood up"; those files are never shown.
- **A three-square drawing is 96 x 32 (32 x 96), or 96 x 42 (32 x 106) for a kind that rises**
  (the volleyball net, the bamboo is two squares); the pilot's long sofa, bench and rug kept 96 x 32.
  *Why:* the canvas is its squares plus the rise only where the kind may rise (section 1, 9).
- **The `nw` and `se` corners are the `ne` and `sw` drawings mirrored** after their touch-up.
  *Why:* the same L turned the other way; the light then falls from the top right, as on every
  drawing the view already mirrors (drawnBacks).
- **A turned drawing the models fail at is made by hand from its first variant** (recoloured: the
  wardrobe, piano, long sofa and bench, bunk berth, bar counter, pool table, diving board standing;
  or drawn from scratch: the volleyball net and whiteboard standing, the gym mat). *Why:* section
  15.7; two Gemini failures would otherwise send them to OpenAI one by one.
- **Gemini drew sheets off the asked grid about one time in four** (6 or 10 columns where 8 were
  asked, rows shifted, extra cells): the cutter takes the grid the model drew, a cell map or a crop
  per drawing (`rd.cut(grid=, cellmap=, crops=)`), never the even split blindly. Thin grid lines the
  model drew are cleared by `clear_lines()` in every fix.

**The Detective redraw in the game, and the phone review's points (2026-12-11).** The owner
looked at the redraw on the phone (preview on 39148a8) and named what to draw again (TODO.md,
"The phone review of the Detective redraw and the new board"). Done the same day, every
drawing touched up by hand (`output/prompts_style/redraw/pr.py`, fixes and log
`output/prompts_style/fixes_rd/pr/`, 231 drawings; review sheets
`output/scratch/more24/pr_*.png`, old beside new); then the whole redraw copied into
`assets/art` as drafts (docs/Art.md 12.67). What each point became, and the rules it adds:

- **A head is described from its drawing in use, never from memory.** Round 2's prompt had
  Adam as "a young woman with long blond hair" (the owner: "Adam looks like a stereotypical
  girl"); redrawn as a man from his drawing in use. **No look is drawn into a head** (glasses,
  hat, scarf): Carl had round glasses drawn in, which the case's glasses look (GEN-042)
  contradicts; redrawn bare-faced. *Why:* the looks are laid over a head by the case.
- **The bush-like kinds keep their features** (section 8's plants row): berries on the berry
  bush, a clipped box for the hedge, cattails for the reeds, tufts for the beach grass.
- **Boats are drawn from straight above with nothing sticking out** (no oars, no paddles;
  owner: "The paddles in the boat look barely visible").
- **A deckchair shows where its back ends and its seat begins**: a seam and the frame's
  crossbar (owner: "a horizontal line between the back area and the seat area").
- **Counters and tables are generic**: every drawing of a counter or table kind has a blank
  twin `<file>_blank.png` (nothing on its top), and its normal drawing is the blank with the
  kind's one or two things from `tops/` laid on it (section 8's counters row: "the thing on
  top decides"); a top is a 32 x 32 canvas, one board square, with the thing drawn **at its
  real size on that grid** (a teapot about 12 pixels across), standing in the middle on row 30;
  the view lays it at one square, at the board's art pixel, never scaled down, its foot on the
  table's top face (since the second phone review of 2026-12-11: "the same pixel size as the
  rest of the drawing, not just smaller, but less pixels too"; until then the view drew a top at
  half a square, its pixels half the drawing's). A straight table takes one thing a square, a
  cornered one one on its elbow. A standing counter, half a square wide, takes one thing only.
  (Owner: "The counter has too many details. The counter should be generic ... to be able
  to place any objects on it"; on the museum table: "leave the table empty and generate the
  plates to be placed on top".)
- **The door and window are 21 x 21**: the view lays them in a box of 0.66 of a square, and
  21 pixels there are the board's art pixel (owner: "Notice how the windows and doors have
  not been pixelated").
- **The waterfall has its three frames** (section 11), streaks moving down two rows a frame
  over a period of six, so the loop closes; **the bee has its dark middle stripe**.
- What the models did: Gemini drew 14 pictures, 1.73 USD (ledger 15.78 -> 17.51). It drew
  the standing counters wrong twice (stacked, L-shaped, lying, from a corner; made by hand
  from the one it drew right, recoloured), four lying counters from a corner (right at try
  2 with a picture 1 of a counter it had drawn right), the boats lying twice in each cell
  (a top view and a side view; the top view cropped), the hedge's corners turned the wrong
  way (made by hand from the straight hedges); its pink cake icing lay so near the sheet's
  magenta that the cutter's fringe rule cleared it (drawn by hand). **A pink close to
  magenta does not survive the cutter**: draw pink things on a sheet with a check, or by
  hand.

## 19. Checklist for one drawing

- [ ] 32 art pixels a square (a head 48 on one square); canvas as section 1 (a rise only for a kind of section 9)
- [ ] stands on the bottom row; margins of section 2; fill of its class
- [ ] front and above (or straight above if flat or a bed); no side face, no corner view
- [ ] 1-pixel outline on the silhouette; inner lines in the material's dark step
- [ ] palette colours only (an object: the material ramps only); at most 24 (a head 28, a floor 8); no half-transparent pixel
- [ ] 4 to 5 steps a material, light from the top left; a little inner detail; no gradient, dithering, texture, glow
- [ ] touched up by hand: looked at enlarged, read as a grid, its fix script and log (15.6); a head has its blink frame
- [ ] no shadow drawn (the game makes it from the outline, section 10)
- [ ] the parts that name it, nothing more (section 7); told apart from its family (section 8)
- [ ] a backed kind has its back where `drawnBacks` says
- [ ] the period's materials (section 14); named like the file it replaces, in its period folder
- [ ] reviewed old beside new, measured, on a mock board, then by the owner on the phone

## 20. The station: rails, shells, couplers (2026-12-12)

*Why (owner, 2026-12-11, night):* the Train "looks kinda shitty"; a station "with railroad
tracks design and platforms and station buildings", ruled on the mock boards
(`output/scratch/more35/`, GEN-100). The view draws the station by code
(`lib/widgets/station_paint.dart`), on the art grid of 32, from the mock's own drawing
(`station_mock.py`):

- **Rails** on every track square (a square the grid lacks, and under each car): ballast
  (#8a8078, specks #6e655e), a wooden sleeper 4 pixels deep every 8 (#7a5634, its lower
  pixel #55391f) from pixel 3 to 29 across, two steel rails 2 pixels wide at 8 and 22
  (#c4c8ce, their shaded half pixel #6e737d). Under a car the ballast and the sleepers'
  ends (drawn there from edge to edge) show beside its shell, so that it reads as a train
  on rails (the board review of 2026-12-12: "No rails show under the cars, only a pink/red
  fill"). The car's floor is opaque since 2026-12-13 (owner, 14.jpeg: "the in-train floor
  not see-through (no tracks under it)"); the rails showed through it at 28% for a day.
- **A car's shell** over its squares, two lanes wide since 2026-12-12 (2 x 3, or 2 x 2;
  the engine's over its cab line), 3 pixels in from the track's outer sides and 1.5 from its
  ends: a rounded body (radius 5) with a rim 3 pixels wide in the train's colour between an
  ink line outside and the colour's shade inside, lit on its top and left; the car's floor
  shows through the roof. The Train and the Snow Train are red (#a83632, lit #ce604e, shade
  #702022, the noses' red); the Snow Train has snow along its roof's top; the Steam Train
  green (#2e5e3e, #4e8a5a, #1c3a26). The engine's shell covers its cab and runs open into
  the nose, which is its drawing, two squares wide across the engine's front line
  (`wide/train_nose_*`, 64 x 32 heading up or down, 32 x 64 left or right; Art.md 12.76).
- **The aisle**: a runner 8 pixels wide down the middle of each car but the engine, over
  the line between its lanes, from end to end inside the shell: carpet (#7a2e3a; #8a2f2a on
  the Steam Train) with a pale line (#c9a55a) a pixel in from each edge (option A of
  `output/scratch/more48/`, the owner, 2026-12-12).
- **Windows** are pale strips (#9ccde6) on the rim of a car's long side, where the case has
  a window (GEN-087): the case's windows, drawn on the shell, not on the wall.
- **Couplers**: one dark bellows across both lanes where two cars meet (5 pixels deep,
  ink round grey, folds every 4 pixels, short of the shells' sides by 11 pixels each side),
  in place of the wall; no wall is drawn between cars or from a car to
  the bare rails.
- **People inside a car** are drawn at 0.78 of a square (0.9 elsewhere) under the shell's
  rim, so they read as sitting inside it. Still so with the cars two wide (checked on the
  pictures of 2026-12-12, `output/scratch/more49/`): each square of a car has the rim on its
  outer side, and a head of 0.9 ran under it.
- **The platform's edge**: a pale strip 2 pixels deep (#e2dccb) on the side by the track,
  and the yellow safety line (#e8be2c) 1.5 pixels deep, 4 pixels in.
- **The buffer stop**: a red and white beam (#c0392b and #f2eee4, an ink rim) across an
  empty track where it meets the building, and across the train's last car where it stands
  against the building (since 2026-12-12: the train stands as at a terminus, its engine at
  the far end facing out, GEN-100).
- **The Engine's name** keeps to its cab, off the nose's drawing (the board review of
  2026-12-12: "Engine" over the nose on Easy 127 and Christmas Expert 74), where it holds
  there whole; a name that would be cut on the cab's squares takes the nose's squares too, as before (a cut name is the rarer evil the
  tabs' rules allow, APP-UX-008: Romanian had 269 cuts, 32 at most, kept to the cab).
- **The train seat** is drawn from the side, a low back and its cushion on a pedestal
  (blue: back left, facing right; red: mirrored), a draft by hand (2026-12-12; the AI
  draft's upright front view read as a standing figure on Hard 7). **The roll cage**
  (`wide/mail_sacks_*`) keeps its frame, shelves, parcels and wheels with one or two thin
  bars between, its wire mesh taken out by hand so that it reads under the crosses.
- **The bob** (owner, 2026-12-12: "bob the cars slightly up and down, less intense as the
  boat/duck water bobbing"): each car with everything in it (floor, runner, objects, people,
  shell, windows) moves straight up and down by one device pixel at most, a sine of 3.6 s
  (a float: an art pixel, 2.4 s), each car 0.9 rad behind the one before, as a train standing
  with its engine running; a coupler by the mean of its two cars. The rails, the buffer
  stops, the platforms and everything on them stay still; a still board (reduced motion,
  APP-UX-020) has no bob (docs/features/BoardLife.md, the table of motions).

## 22. Decor hills on a hills area's floor (2026-12-12)

*Why (owner, 2026-12-12, input/9.jpeg):* "Hills: decor hills drawn on the floor (not clue
objects) in three sizes, 1 square, 2 across, 2 down, spread over the area by code, a few
variants per place; no cactus on a beach." The beach's Hills showed one dune with a cactus on
bare sand.

- **Where:** the areas of `decorHillAreas` (`lib/widgets/board_decor.dart`): the beach's
  Dunes ("Hills"), the desert's High Dunes (sand), the Christmas Sledge Hill ("Slope", snow).
  No place in a pack has grassy hills, so none are drawn yet.
- **What:** since 2026-12-13 no mound (owner, input/hills_mounds.png: "remove the pale round
  mounds under the decor; give the Hills area (and the desert's dunes) a rippled dune floor"):
  the Hills and the High Dunes are drawn on `floors/dunes`, the sand floor's own four colours
  with soft wind ripples (seamless, mean brightness 213, over the 115 of APP-AST-004;
  `decorFloorDrawing`; the floor is still sand for every rule), and the decor is **small flat
  things lying straight on it**, which a person may stand on, since decor lies on free squares
  (owner, the same day: "if the objects are like flip-flops or sand toys, then characters can
  be on them. If the objects are like driftwood then characters can't be on them"): only
  seashells, a starfish, flip-flops, a toy bucket and spade, footprints, lizard tracks
  (`decorFlatThings`, checked by the test); never driftwood, a log, a rock, a fence, a
  tumbleweed, a twig or a sand castle. Decor only: no statement names it, no rule reads it, it
  casts no shadow. **A decor never shows a clue kind of its place** (owner, 2026-12-13 11:08,
  input/decor_beachgrass.png: "careful with these objects as sandy areas non-beach related
  might not get these kind of objects"): the beach's things are no kind of the beach (never
  the beach ball, the towel, the swim ring, a rock or the beach grass); the desert gets tracks
  in the sand (never a cactus, a palm, a rock, nor anything of a beach). No lake or pond shore
  has decor. What each drawing shows is `decorShows`, read by the test against the kinds of
  every place with that area. Sizes 1 x 1 (64 x 64), 2 across (128 x 64), 2 down (64 x 128),
  two to five variants each (`assets/art/decor/hills_<ground>_<across>x<down>_<n>.png`). The
  beach's things are cut out of the mound drawings of the morning (kept as
  `sprites/pixellab/replaced/decor_hills_*_r14.png`) by `tool/pixellab/flat_decor.py`, which
  also draws the dunes floor and the desert's tracks (Pillow, no PixelLab generation). Until
  2026-12-13 the decor was low mounds with the things on them, the desert's with a tumbleweed
  or a dry twig.
- **How they are spread:** on the area's free squares only (no object), from the case's id
  (a stable hash), so the same case always shows the same hills: about 30% of the free
  squares stay bare; each other square takes one square, or two across or two down where the
  neighbour is free and in the same area. Never on an object, never across two areas.
- **When they are drawn:** after the floors and the water, before the grid lines, the walls,
  the shadows, the objects and the people, so a head on a hill is never hidden.
- **The dune object** (a clue object of the beach, blocked: "Nobody can be here.") is a low
  dune in the sand floor's own colours with a weathered driftwood trunk and a brushwood sand
  fence across it: the obstacles say nobody can be here, and no clue kind is inside it (no
  rock, a beach kind) (owner, 2026-12-13 11:13, input/dune.png: "Dunes should have the same
  shade of sand. If they're inaccessible then they should show obstacles like tree trunks
  rocks shipwreck etc.", ruled by multiple choice). A golden heap from 2026-12-12 until then.
- Tested by `test/widgets/decor_hills_test.dart`. Pictures: `output/scratch/more61/`.
