# Art specification: the whole game drawn with PixelLab, front-on 3/4 top-down (DRAFT)

**Status: draft for the owner, 2026-12-12. Nothing here is built.** It replaces
docs/ArtStyle.md (the 32-pixel guide) once the owner approves it; until then ArtStyle.md
stays in force for the art in use.

*Why:* the owner, 2026-12-12, after a five-object test (`poc_pixelart/pixellab/`): the drawings
from ChatGPT, Gemini and by hand were "terrible ... a lot of extra work"; PixelLab's were "okay
from the start". Rulings of that day: PixelLab for every drawing including the heads; **64 art
pixels a square**; objects may stand taller than today's one-third rise. On the board's angle the
owner first asked for "the same angle to the whole board", saw three mockups
(`output/scratch/more51/`: isometric, isometric with the row and column lit, a tilted square
grid) and ruled: **"Let's use the Front-On (3/4 Top-Down Orthographic) ... Just use it
consistently."** The isometric board was dropped: its squares get too small to tap on a 10x10 to
12x12 board (about 37 screen pixels at 12x12) and its rows and columns run diagonally.

## 1. The view: front-on 3/4 top-down, orthographic

- **Projection: orthographic, front-on.** The board is today's square grid, seen from the front
  and above: every square is a square, rows run left to right, columns top to bottom. Every
  object shows its **front face parallel to the bottom edge** of the screen with its **top face
  above it**; no perspective, no corner view, nothing turned. *Why:* the owner's ruling; it keeps
  rows and columns straight and the squares as big as today.
- **One camera for everything:** floors, walls, objects, heads, finds. A drawing in a corner view
  (PixelLab's default for objects) is refused.
- **Light: from the upper left**, on every drawing. Top faces lightest, front faces one step
  darker, the right side (where shown) darkest. Shadows are not drawn in the files: the view lays
  them (as today, APP-UX-037).
- **Row and column numbers once each** (owner, 2026-12-12: "perhaps we need only to display rows
  and columns on a single side rather than both"): row numbers on the left, column numbers along
  the bottom. *Why:* today's board repeats them on all four sides; once is enough.
- **Walls: tall and see-through** (owner, 2026-12-12: "drafted somehow a bit tall and
  transparent"). A wall stands about half a square high; walls along the top of a room and its
  sides are drawn solid at their top edge and see-through (about 35-50%) over the room's squares,
  so nothing behind them is hidden. Walls along the bottom of a room are drawn as a low lip.
- **What stands in front:** a tall object can cover part of the square above it; people are
  always drawn on top, and a tall object over the selected square fades to 40% (the view decides,
  not the art).

## 2. Sizes (art pixels; the view shows an art pixel as a whole number of screen pixels)

| What | Canvas | Notes |
|---|---|---|
| floor tile | 64 x 64 | seamless with itself and its variants |
| one-square object | 64 wide, up to 128 tall | its base fills 80-90% of the square; may rise up to one square above it |
| long object, two squares | 128 x up to 128 lying; 64 x up to 192 standing | lying and standing are separate drawings (front-on is not symmetric) |
| long object, three squares | 192 x up to 128 lying; 64 x up to 256 standing | as above |
| corner object (L of three) | 128 x up to 192 | four turns, each its own drawing; left and right turns may be mirrors |
| wall | 64 per square edge, about 32 high, two kinds (top/side, bottom lip) | see-through over the room (section 1) |
| door, window | in their wall | open and closed doors (GEN-097) |
| head | 64 x 64 | facing the camera |
| look over a head (hat, glasses, scarf) | 64 x 64 | on the head chart (section 7) |
| thing to find, lost thing | 48 x 48 | an icon |
| tabletop item (a top) | 32 x 32 | laid on a table's top face |

*Why 64:* the owner's ruling. On a phone a square is about 90-170 screen pixels across a 6-12
board; the view picks the board's scale so an art pixel is 1 or 2 screen pixels, never a fraction.

## 3. Palette

- One master palette of at most **48 colours**, forced on every PixelLab call (its `palette`
  parameter), so all drawings share colours. It is built from the approved keystone drawings
  (section 5) and checked against the three modes' recolours (APP-UX-015).
- Per material, a ramp of 3-4 steps: wood (warm brown), painted wood (green, red, blue, cream),
  metal (grey-blue), brass, stone, glass (pale cyan with one white glint), water (two blues and a
  light rim), foliage (three greens), fabric (red, blue, cream), skin tones (six ramps), hair.
- **Outline: a dark warm brown-black (one colour)** around every part, as PixelLab draws; inner
  lines one step darker than the material, not the outline colour.

## 4. Look and detail

- PixelLab "cozy game" look: bold outline, flat colours with 1-2 shade steps, medium detail.
- **The telling part drawn big**: the till on a checkout counter, the glass on a bank counter, the
  water in a trough, the keys on a piano. A drawing must be named by a stranger at phone size
  (section 9).
- **No props unless the kind is that prop** (owner, 2026-12-12: "the checkout counter should have
  no other objects than the cash register"; "the glass display counter should have no other
  objects"). No text, letters or numbers on anything.
- **Variants:** every good candidate is kept as a variant of its kind (owner, 2026-12-12, on the
  keystones: "keep all, all are beautiful, the duplicates can be kept as separate variants").
- **Glass is see-through** (the bank counters' screens; owner, 2026-12-12): glass pixels at about
  45% opacity so what stands behind shows.
- **Height:** objects stay low enough not to hide the square above; if most turn out too tall,
  the squares grow rather than the objects shrink (owner, 2026-12-12). The keystones rise at most
  half a square.
- **Owner's notes per kind** (go into each kind's prompt):
  - the round rug: blue and green, never concentric red and cream rings (owner, 2026-12-12: "it
    looks like a target").
  - the waterfall (owner, 2026-12-12): one square (new v3, v4, the rocks round it whole) or two
    squares lying across only (new lying v1, v2; GEN-046 as amended the same day), all animated.
    The old v1, the cliff at the side, only where the waterfall is beside an area's separator
    line or a wall (owner: "old v1 only if it's adjacent to an area separator line / wall"),
    since its cliff then stands against that line; the game chooses among the variants by that
    rule when the new drawings land in assets.
  - the six straight counters where staff stand (shop, sales and bar counters, bank teller
    counter, reception desk, coffee bar) need no standing drawings: they lie only across since
    2026-12-12 (owner, on a mockup; GEN-046, kept when GEN-099 was retired on 2026-12-13). Their
    drawings lying across, and the corner café counter's L, only.
- Nobody stands on a counter since 2026-12-13 (GEN-099 retired: owner, "Make sure nobody can be
  placed behind, only beside"); the staff counters keep their drawings, the open side away from
  the room's door.
- Objects of one place are generated together (one call, section 6) so they share a hand.
- A drawing fits the style of every area it stands in (owner, 2026-12-13: "In principle, the
  objects design must be representative of the design specific in their compatible destined
  areas", after the carriage seat in the station's Waiting Room). Where one drawing cannot fit
  all its areas, the kind gets an area variant chosen by the area (`areaDrawings`,
  lib/widgets/art.dart; docs/ArtPipeline.md L35): since 2026-12-14 the Waiting Room's station
  seats, the Arena's stadium seats, the summer market stall and the office desk.

## 5. Style references (the keystones)

- **The style example is the front-on test sheet** (`poc_pixelart/pixellab/front/frame_0..15.png`,
  sheet `front_sheet.png`): owner, 2026-12-12, "please use the front_sheet as a style example,
  it's absolutely wonderful". It replaces the anchor winch as the first style reference (the
  anchor is a corner view). Every object call passes four of its drawings as `style_images`
  (the wardrobe, bookcase, flower bush and armchair: wood, a full front, foliage, fabric), or its
  prompt's wording where a tool takes no style image; the round rug is not used (it is to be
  redrawn, section 4).
- Further keystones (a counter with glass, a metal machine, a vehicle) are generated first in
  the same style and approved by the owner before the run.
- Heads: the sixteen keystone heads of 2026-12-12 (`poc_pixelart/pixellab/keystones/head_*.png`),
  approved by the owner "as they are", set the style for the whole cast.

## 6. How a drawing is made (PixelLab MCP)

| Drawing | Tool | Per call |
|---|---|---|
| objects (one square) | `create_1_direction_object`, size 85, `item_descriptions`, `style_images`, `palette` | 16 different objects, 15 generations |
| objects (two or three squares, corners) | the same at 128 | 4 objects, 10 generations |
| floors | `create_topdown_tileset` or `create_image_pixflux` (a seamless 64 x 64 texture, high top-down) | 1 generation |
| walls, doors, windows | `create_image_pro_from_style` (or `create_1_direction_object`) at 128 | 4 candidates, 10 generations |
| heads, looks, finds | `create_1_direction_object`, size 64, `item_descriptions`, head keystones | 16 heads, 10 generations |
| tops | the same at 32 | 64 items, 10 generations |
| fixes | `inpaint_image`, `edit_image`, `pixelart_workbench` (free) | |

Each description follows one template:

> `<object>, <material and colour>, <its telling feature>, <state: open/closed, full/empty>,
> front-on 3/4 top-down orthographic view, front face parallel to the bottom edge, top face visible, not isometric, light from the upper left, bold dark outline,
> flat colours with one shade step, cozy game pixel art, single object, no text`

with a negative of the kind's usual misreadings (e.g. the trough: "aquarium, glass tank, pool
table, legs"). The prompts live in one data file, one entry per kind, written next to the kind
in `lib/data/` names so nothing is missed (a generator writes the call lists; a test checks every
kind has a prompt).

## 7. Heads and the looks over them

- 64 x 64, upright, facing the camera; face style C (docs/ArtStyle.md 13) carried over: eyes,
  nose and mouth clearly shaped; the same eye line on every head so glasses and hats fit.
- The head chart: eye line, head top, ear line at fixed rows; hats, glasses and scarves are drawn
  to the chart and checked on every head.
- The cast: the 44 detective names, the cats' owners and the twelve Christmas characters.

## 8. Orientation and mirrors

- Front-on, a long object lying along a row and standing along a column are two different
  drawings (its front shows in one, its end in the other); left and right turns of a corner object
  may be mirrors. A one-square object facing the camera needs one drawing.

## 8b. Recurring faults, and the rule against each (owner's two reviews, 2026-12-12)

Since 2026-12-13 these eleven rules are lessons L1 to L11 of docs/ArtPipeline.md, which adds the
later ones (L12 to L33: tall drawings over row 1, L-shaped objects whole, staff counters' props
from behind, floors, walls, looks, perch points, floating objects, banners, the raft, History's
periods) and the order of work with a gate per stage.

*Why:* the owner, after the second review: "try to identify the recurrent issues reported ... add
them in the docs/ prompts as instructions in order to prevent reoccurring". Each rule goes into the
description of every prompt it applies to (`tool/pixellab/README.md`, "Prompt rules") and, where a
machine can see it, into the checks of section 9.

| # | Fault seen | Examples | Rule |
|---|---|---|---|
| 1 | Another clue object drawn inside or on an object | stools at bar and service desks, crates in lifeboats, a cat on a sofa and a window seat, luggage and a window by the train seats | Draw only the kind named. Never add an object that is a clue kind of its own (stool, crate, cat, suitcase, window, lamp, candle, plant, rug) or anything cat-themed. Negative prompt: "stool, crate, cat, luggage, window, lamp, candle". |
| 2 | Light sources on objects that are not lights | candles on a piano, a lamp on a vanity unit | Only the light kinds (candle, lantern, lamps, fireplace, campfire, stove...) carry a flame or a bulb. |
| 3 | Props crowding a surface | cafe and reception counters, toy counters, desks | One telling part at most (a till, one coffee machine); the 17 surface kinds also get blank-top variants, which the game fills (section 4). |
| 4 | Drawn at an angle, trapezoid, or upright | standing counters and desks in a slant, a locker turned, a fallen tree or tunnel standing like a tower, lying tables drawn standing | Lying = along a row; standing = still lying on the floor, running from the top of the picture to the bottom; square edges, never a corner view, never a tower. A file whose long side does not match its orientation is refused (check 5). |
| 5 | Holes cut inside a drawing | a rug, a bus, a pool table's felt, a suitcase, a trunk | PixelLab's background removal cuts out inner areas of a similar colour. Check every file for enclosed transparent areas over 3% of the object (check 6) and fill the false ones; glass is the only see-through surface. |
| 6 | Ground drawn under an object | grass under a park bench, banks and water under bridges | No floor, grass, water or shadow in the file: the board draws the floor; a bridge is its planks and rails only. |
| 7 | Wrong count or shape | a boat with three oars, a C-shaped worktop, a beach ball with its bottom missing | Say the count ("exactly two oars, one on each side") and the shape ("one straight piece") in the prompt; check the whole object is inside the canvas. |
| 8 | Wrong kind or facing | the lantern drawn as a hand lantern, a desk monitor facing the wrong way | Name the kind's form ("a lantern on a lamp post"); state which way it faces (a desk's screen faces the person behind it, away from the viewer). |
| 9 | A look drawn on a body | scarves drawn round a neck | Looks are drawn alone on the head chart (section 7), checked over three heads. |
| 10 | Objects that live drawn still | fountains, campfire, chocolate fountain, ski lift, seesaw, candle and lantern tops, coffee steam, water waves (drawn as drops) | The kinds that move are listed in docs/features/BoardLife.md; each gets frames (the object itself still, only its moving part changes), checked by a difference map. |
| 11 | Doors drawn ajar | door_open_* pieces | An open door is a plain gap in the wall; only a closed door is drawn (owner, 2026-12-12). |

## 9. Checks before a drawing ships

Checks 3, 5 and 6 (and more: leftover background, halo, specks, ground under an object, floor
brightness) are automatic since 2026-12-13: `tool/pixellab/check_art.py`, stage 5 of
docs/ArtPipeline.md. Check 6's 3% flagged every handle on calibration; the checker warns at 5%.

1. **The blind test**: shown alone at phone size, ChatGPT and Gemini name it (as since 2026-12-12).
2. **The owner's review page** (`output/review/art_redraw/`): before, after, OK, comment; the
   prompt it writes goes back into the next round.
3. Palette (every pixel in the master palette), outline (closed), canvas and base position (the
   square's middle), whole pixels (no half-transparent pixels but the shadow).
4. A board picture per place with the drawings in place, at phone size.
5. Orientation: a standing file's object is taller than wide, a lying one wider than tall
   (section 8b, fault 4); a one-square object fits its square.
6. Holes: no enclosed transparent area over 3% of the object unless the kind has glass, nets,
   rails or gaps by nature (section 8b, fault 5).
7. The review page lists only problems: one row per set, a "not OK" tick per version (owner,
   2026-12-12).

## 10. What changes in the code (after the owner approves the mockups)

The board's view only (the engine and the cases do not change): drawings at 64 a square, taller
objects drawn back to front (rows from the top down), see-through walls, row and column numbers
once, the fade of a tall object over the selected square, and the new drawings' sizes in
sizes.json. The tutorial pictures and the books keep a
face-on grid unless the owner says otherwise (the books are printed in black and white).

## 11. Cost (PixelLab's tiers, confirmed by its help tool on 2026-12-12)

Tier 1 $12 a month, 2,000 generations, 8 jobs at once; Tier 2 $24, 5,000, 10 jobs; Tier 3 $50,
10,000, 20 jobs.

| Part | Drawings | Generations (3 candidates each) |
|---|---|---|
| objects, one square (all modes) | ~200 | ~570 |
| objects, two or three squares and corners | ~165 | ~1,240 |
| heads (~150) and looks (52) | ~200 | ~380 |
| floors, walls, doors, windows | ~60 | ~300 |
| finds, lost things, tops, board life | ~70 | ~140 |
| keystones and style trials | | ~300 |
| **total, before retries** | | **~2,900** |
| **with one round of redraws after review** | | **~5,500-6,000** |

**Budget: one month of Tier 3 ($50)** covers it with room (10,000 generations; 20 jobs at once
makes it a few days of work), then Tier 1 ($12) for a month of touch-ups if needed: **$50-$65 in
all**. Two months of Tier 2 ($48) also fit but run at half the speed.
