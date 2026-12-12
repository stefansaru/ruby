# Art specification: the whole game drawn with PixelLab, at an angle (DRAFT)

**Status: draft for the owner, 2026-12-12. Nothing here is built.** It replaces
docs/ArtStyle.md (the 32-pixel, face-on guide) once the owner approves it; until then ArtStyle.md
stays in force for the art in use.

*Why:* the owner, 2026-12-12, after a five-object test (`poc_pixelart/pixellab/`): the drawings
from ChatGPT, Gemini and by hand were "terrible ... a lot of extra work"; PixelLab's were "okay
from the start". Rulings of that day: PixelLab for every drawing including the heads; **64 art
pixels a square**; **"apply the same angle to the whole board ... show the board at an angle, to
give a bit more depth perception"**; objects may stand taller than today's one-third rise.

## 1. The view: an isometric board

- **Projection: isometric 2:1 (dimetric).** A board square is a diamond **64 px wide and 32 px
  tall**. Its edges run at 2 pixels across for 1 down: the only line angle PixelLab and pixel art
  draw cleanly. *Why:* it is the angle of PixelLab's objects (the corner 3/4 view of the test),
  so floors, walls, objects and heads share one camera.
- **Camera:** looking from the south-east corner down at about 30 degrees. Rows run from the
  left corner to the bottom corner; columns from the bottom corner to the right corner. Row
  numbers sit along the lower-left edge, column numbers along the lower-right edge.
- **Light: from the upper left (north-west)**, on every drawing. Top faces are lightest, left
  faces middle, right faces darkest. Shadows are not drawn in the files: the view lays a soft
  oval shadow under each object (as it does today).
- **Readability of rows and columns** (the puzzle is one person per row and per column): the row
  and the column under the player's finger are lit; the row and column numbers stay visible on
  every board size; mockups of how this looks: `output/scratch/more51/` (owner to choose).
- **What stands in front:** objects in the rows nearer the camera can hide squares behind them.
  A tall object in front of the selected square fades to 40% (the view decides, not the art).

## 2. Sizes (art pixels; the view shows an art pixel as a whole number of screen pixels)

| What | Canvas | Notes |
|---|---|---|
| floor tile | 64 x 32 diamond (+ 8 px of thickness at the board's edge) | seamless with itself and its variants |
| one-square object | 64 wide, up to 96 tall | base fills the diamond's middle 80-90%; may rise up to 64 px above its diamond |
| long object, two squares | 96 wide x up to 112 tall | lies along a row or along a column; one drawing, the other way is its mirror |
| long object, three squares | 128 x up to 128 | as above |
| corner object (L of three) | 128 x up to 128 | four turns: two drawn, two mirrored |
| wall segment | 32 x 80 per square edge, two facings (mirror) | cut down to a low wall (16 px) where it would hide the room |
| door, window | in their wall segment | open and closed doors (GEN-097) |
| head | 64 x 64 | upright, facing the camera, the same for every board angle |
| look over a head (hat, glasses, scarf) | 64 x 64 | on the head chart (section 7) |
| thing to find, lost thing | 48 x 48 | an icon, upright |
| tabletop item (a top) | 32 x 32 | laid on a table's top face |

*Why 64:* the owner's ruling. On a phone a square is about 96-130 screen pixels across a 6-12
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
- Counters leave room for a person behind them (GEN-099): the open side faces away from the room's
  door.
- Objects of one place are generated together (one call, section 6) so they share a hand.

## 5. Style references (the keystones)

- **First style image: the owner's PixelLab anchor winch** (`input/anchor/`, recovered at its own
  pixel size as `poc_pixelart/pixellab/style_anchor_native.png`), the owner's choice of
  2026-12-12.
- Then **four keystones**, one per material family, generated first and approved by the owner:
  a wooden piece of furniture, a counter with glass, a plant, a metal machine. From then on every
  call passes the anchor plus the keystones as `style_images` (up to 4 at canvases up to 170 px).
- Heads have their own keystones: four approved heads (two women, two men) that every head call
  uses.

## 6. How a drawing is made (PixelLab MCP)

| Drawing | Tool | Per call |
|---|---|---|
| objects (one square) | `create_1_direction_object`, size 85, `item_descriptions`, `style_images`, `palette` | 16 different objects, 15 generations |
| objects (two or three squares, corners) | the same at 128 | 4 objects, 10 generations |
| floors | `create_isometric_tile`, size 64, thin tile | 1 tile, 1 generation |
| walls, doors, windows | `create_image_pro_from_style` (or `create_1_direction_object`) at 128 | 4 candidates, 10 generations |
| heads, looks, finds | `create_1_direction_object`, size 64, `item_descriptions`, head keystones | 16 heads, 10 generations |
| tops | the same at 32 | 64 items, 10 generations |
| fixes | `inpaint_image`, `edit_image`, `pixelart_workbench` (free) | |

Each description follows one template:

> `<object>, <material and colour>, <its telling feature>, <state: open/closed, full/empty>,
> isometric corner view from the south-east, light from the upper left, bold dark outline,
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

- An object lying along a row is mirrored to lie along a column (isometric symmetry), so each
  long object needs one drawing, not four.
- Asymmetric fronts (a counter's open side, a sofa's seat) need two drawings (front-left and
  front-right) and their two mirrors.

## 9. Checks before a drawing ships

1. **The blind test**: shown alone at phone size, ChatGPT and Gemini name it (as since 2026-12-12).
2. **The owner's review page** (`output/review/art_redraw/`): before, after, OK, comment; the
   prompt it writes goes back into the next round.
3. Palette (every pixel in the master palette), outline (closed), canvas and base position (the
   diamond's middle), whole pixels (no half-transparent pixels but the shadow).
4. A board picture per place with the drawings in place, at phone size.

## 10. What changes in the code (after the owner approves the mockups)

The board's view only (the engine and the cases do not change): an isometric layout of squares,
the tap mapping from screen to square, row and column numbers along the two lower edges, the area
tabs, the crosses, the lit row and column, objects drawn back to front, the fade of tall objects
in front of the selected square, the shadows and lights (APP-UX-037) in diamonds, and the board
life (ducks, boats, trains) moving along the diagonals. The tutorial pictures and the books keep a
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
