# Art

What the game (working title "Ruby Detective Sudoku" since 2026-12-02, to be renamed: TODO 49) needs
drawn, in what format, and how a drawing becomes an asset. Written 2026-11-24;
every rule carries its reason.

**State (2026-12-04):** everything asked up to 12.31 is drawn, cut and accepted (the
train's second objects came on 2026-12-04, 12.33, with the new app icon, the question
mark and ruby). The eleven prompts of `output/prompts/all_art_prompts.txt` came back the same
day (`input/new20`, 12.39): the icons, the Engine's desks, seats and console, the train
drawings again and five of the seven finer redraws are cut; `objects_variants_7_fine`,
`things_2_fine`, the air mattress and three drawings of `objects_long_fine_1` were refused
and their old files stay. What follows
in this paragraph is the state of the night of 2026-12-01. Eighty-two
sheets from the owner are in `sprites/` (section 6). `tool/cut_sheets.py` cuts
all of them into `assets/art/` except the first interface sheet, `ui`, whose
place the six `ui_*` sheets took (12.10). `output/prompts/all_art_prompts.txt` says
"Nothing outstanding", and the `awaited` sets of `test/widgets/art_test.dart`
are empty. The screens are drawn with the interface art since 2026-12-01
(APP-UX-012, `lib/widgets/ui_art.dart`); drawings not used yet are TODO 149,
what is still Material TODO 150. `output/prompts/every_prompt.txt` holds the
prompt of every image in use. Sound has a doc of its own, `docs/Sound.md`.
How the art got here, day by day, is in sections 11 and 12 and in
`docs/History.md`.

The pipeline is pushy's (`pushy/docs/Art.md` sections 6, 8 and 8a), reused
because it already paid for its lessons: the owner generates sheets from
prompts written here, accepted sheets are tracked with their prompts, and
tools cut them into assets.

## 1. Direction

- **Top-down pixel art, 16-bit RPG look.** Crisp square pixels, a dark 1-2
  pixel outline, a limited warm palette. Reason: it is the studio's look
  (pushy), the owner chose it on 2026-11-24, and low-resolution art stays
  readable at the 30-56 px a square gets on a phone.
- **Cosy and bloodless.** No blood, weapons or bodies anywhere, including the
  victim marker and the icon. Reason: the tone decision of 2026-11-24, and a
  store rating that stays low (`docs/strategy/RiskAnalysis.md`).
- **An object must be nameable at a glance.** Clues name objects ("beside a
  table"), so a player who cannot tell a table from a desk cannot solve the
  case. This is a recorded complaint about a competitor whose realistic art
  hid the clue objects (`docs/strategy/MarketResearch.md`). Reason enough to
  prefer a plain icon-like drawing over a pretty one.
- **Objects a person can be on must read differently from objects that
  block.** The first group (chair, rug, bed...) is drawn light, warm, low and
  rounded, with a flat middle that leaves room for a token. The second
  (table, tree, shelf...) is drawn tall, solid and full, filling its square,
  in the same medium warm colours as the rest of the furniture: never darker
  (owner, 2026-12-06, by multiple choice: "As light as the rest"; 12.56).
  Reason: "can I put someone here?" is the first question about every square,
  and the answer must not depend on memorising a list; and the drawings
  asked "darker" came back near-black and stood out in the map as dark blots
  (until 2026-12-06 this rule said "tall, dark and solid": docs/History.md).
  Above all, darkness cannot mean "blocks" any more (owner, 2026-12-07, on
  why the rule went: "because we have catmode that has non-blocking
  objects"): in Cats mode a cat can sit on things that block a person (the
  object card's "Cats can sit on it"), so a dark drawing would tell a cat
  player the wrong thing.
- **Wide objects span two squares**, left-right or top-bottom, and a person
  can be on either half. Since 2026-12-01 each way is its own drawing and the
  game turns nothing (12.6), and every vehicle and boat is to be seen from
  the front and above like the small objects (12.11); only what lies flat on
  the floor, and the bed, are seen from straight above. (From 2026-11-25 to
  that day they were drawn once, lying left-right and seen from straight
  above, and turned by the game: the seven drawings of `objects_wide`. Every
  vehicle and boat among them was drawn again from the front and above on
  2026-12-01, 12.12.)
- **Icons over portraits.** People are small, plain pixel heads in a ring
  (since 2026-12-01, 12.1; board-game pawns before), never painted faces.
  Reason: see section 9.

## 2. The scene: floors

Every square has a floor; an area uses one floor on all its squares. Sixteen
floor tiles cover the 12 everyday settings (the Christmas places add six:
festive carpet, snow, straw, ice, snowy forest, snowy path), because many areas share a material and a
floor only has to say "indoors, wood" or "water", not "this is the Library"
(the area's name is written on it by the game).

| # | Floor | Areas that use it |
|---|---|---|
| 1 | wood | Attic, Bar, Barn, Bridge, Cabin, Cafe, Classroom, Gallery, Gym, Hall, Living Room, Second Class |
| 2 | tile | Bathroom, Canteen, Dining Car, Galley, Gift Shop, Kitchen, Shop |
| 3 | carpet | Bank, Bedroom, First Class, House, Library, Sleeper, Suite |
| 4 | stone | Dino Room, Lobby, Square (6 x 6 small flags since 2026-12-10, 12.60; 3 x 2 before) |
| 5 | concrete | Garage (6 x 6 faint slabs since 2026-12-10, 12.60; 2 x 2 before) |
| 6 | cobble | Street |
| 7 | deck | Bow, Deck, Pier |
| 8 | metal | Engine, Hold, Luggage Car (6 x 6 riveted plates since 2026-12-10, 12.60; 2 x 2 before) |
| 9 | grass | Clearing, Garden, Lawn, Park, Tents |
| 10 | meadow | Orchard, Rose Garden |
| 11 | soil | Field |
| 12 | forest | Pines, Woods |
| 13 | sand | Dunes, Playground, Sand |
| 14 | rock | Cave, Rocks |
| 15 | path | Fire Ring, Path, Yard |
| 16 | water | Lake, Pond, Pool, Sea |

The mapping lives in `floorOfArea` in `lib/data/floors.dart` (the Christmas
and the waiting places in `christmasFloorOfArea` and `moreFloorOfArea`, and
`floorOf` reads all three); `tool/write_sprite_prompts.py` reads it as
`FLOOR_OF` and refuses to run when an area in `lib/data/settings.dart` has no
floor. This table is a copy for reading; `floors.dart` is the authority. (The
Dunes have the sand floor since the room audit of 2026-12-01,
`docs/Settings.md`.)

Known weakness: two neighbouring areas of one case can draw the same floor
(Hall and Living Room are both wood). The wall and the name label still
separate them; whether that is enough is an owner review item on the phone.

Floors must be quiet (low contrast, no large features) because objects,
tokens, notes and labels all sit on top of them.

A tiled or planked floor (tiles, plates, flags, slabs, boards) must be fine: six
repeats or so to a square, never three or fewer (owner, 2026-12-10, night: plates
two to a square "have too big squares" and pass for the map's grid; section 12.60).
`py -3 tool/measure_floors.py` measures every floor's pitch and names the coarse ones.

## 3. The scene: walls, doors, windows, outside

- **Walls are drawn by the game, not sprited**: a thick dark line along every
  border between two areas and around the grid. Reason: areas have any shape,
  including the cut corners of irregular grids, and a line drawn in code is
  exact at every size, where a wall tileset needs a piece for every join
  (pushy's terrain page failed on exactly that, `pushy/docs/Art.md` 8a).
- **Door** and **window**: one sprite each, a short bar laid over a wall line,
  rotated by the game for vertical walls. They are flat and seen from straight
  above, so rotation is safe here. They sit on the `objects_outdoor` sheet.
- **Outside the grid** (squares cut out of an irregular grid, and the margin):
  the screen background, drawn by code as a plain dark colour. No sprite.
  Reason: a missing square must look like nothing, so it is never mistaken
  for a blocked one.

## 4. The scene: objects

Forty kinds across the 12 settings, read from `lib/data/settings.dart`.
An object shared by several settings is drawn once. These tables are the
first list, of 2026-11-24; the places now list many more objects (the lists
of today are in `docs/Settings.md`; the objects of several squares in 12.6,
the one-square objects of the room audit in 12.8), and since 2026-12-01 an
object of several squares has a drawing for each way it lies, so the game
turns nothing (12.6).

**A person can be on these (one square), 11:**

| Object | Settings |
|---|---|
| chair | home, beach, forest, city, farm, school, ship, camp, hotel, park, museum |
| seat | train |
| rug | home, forest, train, ship |
| mat | school |
| towel | beach |
| sunbed | beach, hotel |
| log | forest, camp |
| bench | city, school, park, museum |
| hay bale | farm |
| tent | camp |
| swing | park |

**A person can be on these (two squares), 7, drawn once and turned by the game
until 2026-12-01:**

| Object | Settings |
|---|---|
| bed | home, farm, train, ship, hotel |
| car | home, city |
| boat | beach, forest, park |
| tractor | farm |
| lifeboat | ship |
| canoe | camp |
| sofa | hotel |

**These block their square, 22:**

| Object | Settings |
|---|---|
| table | every setting |
| desk | school, hotel |
| shelf | home, city, school, train, museum |
| plant | home, hotel, museum |
| lamp | city |
| bin | city, school |
| trunk | train |
| suitcase | train |
| crate | ship |
| barrel | ship |
| vase | museum |
| statue | museum |
| skeleton | museum |
| tree | home, forest, city, farm, school, camp, hotel, park |
| palm | beach |
| bush | forest, park |
| rock | beach, forest, farm, camp |
| umbrella | beach |
| campfire | camp |
| fountain | park |
| cow | farm |
| pig | farm |

Sheets are grouped by what an object does, not by setting. Reason: most
objects are shared, so per-setting sheets would draw the chair eleven times in
eleven slightly different ways, and the "light and low" against "solid and
tall" rule of section 1 is easiest to hold when all of one group is on one
page, drawn in one go.

The settings table in `docs/Settings.md` and this list both come from
`lib/data/settings.dart`. Adding an object there makes the prompt writer stop
until the object has a description and a sheet cell.

## 5. People, marks and interface

**Since 2026-12-01 the screen shows a person as a head in a ring or as a
letter, never as a whole token** (12.1). The token sheets below stay in
`sprites/` and are still cut: they give the drawings of the things to find
and the lost things, and a head cut out of the whole figure for a bundle that
lacks a head file. What follows describes the tokens as drawn.

**People** (sheet `people`, 12 cells):

- Suspect tokens: woman and man, each plain, with a hat, with glasses, and
  with both: 8 tokens. These are the only things about a person a clue can
  mention (gender, hat, glasses), so they are the only things a token shows.
- All suspect tokens are the same neutral cream. Reason: colour and letter
  come from the case, not from the drawing, so 8 sprites serve every cast.
- Victim marker: the pawn in pale lilac, fainted, **lying on its side on the
  floor, head to the left, no stars** (owner, 2026-11-26: a standing pawn under
  stars did not read as the victim). Nothing gory.
- **No letter is drawn on a token.** From 2026-11-26 the game laid a spot of
  the person's colour with the letter over it on the pawn (`letterSpot`, in
  the code until it was removed on 2026-12-01; `docs/History.md`). The rule
  that stays is the prompts' (`letter_rule` in `tool/write_sprite_prompts.py`):
  **a token has no disc, medallion or plate at all**; head, face, hat and
  beard lie entirely in the upper half and the body below is plain. Reason
  (owner, 2026-11-26): a drawn plate was asked for twice that day and came
  back small, then in a different size on people, cats and the Christmas
  cast. The books put the letter on a disc of the person's colour at the
  lower right of the head (`.badge` in `tool/book_style.css`, the letter as text since
  2026-12-08; `avatar` in `tool/make_book.py` drew it into the picture until then).
- **The victim is drawn standing, like the others, and the cutter turns it**
  (owner, 2026-11-26: so that it looks just like the other pawns). `cut_tokens`
  lays a victim that is taller than wide on its side, head to the left, and
  drops anything floating above it; a sheet whose victim already lies is left
  as it is. The game still shows it lying (APP-AST-004).
- Unknown person: a grey silhouette, for card slots not yet revealed.
- Caught: the pawn behind bars, for the reveal when a case is solved.

**Cats** (sheet `cats`, 12 cells, added 2026-11-25): the same eleven tokens
for cat mode (`docs/features/Modes.md`), cell for cell, so the game swaps one
atlas for the other. Fur colour says she or he (owner ruling 2026-11-25):
she-cats are ginger, he-cats blue-grey, because clues can say "women" and
"men" and the token must show it. The two differ in lightness as well as hue,
so they stay apart for a colour-blind player. Hat and glasses as on the
people. The ninth cell is a **mouse** (owner, 2026-11-26: cat mode is cats
finding a mouse; it was a missing kitten); the reveal is a cat sitting beside
the mouse, friends. The twelfth cell is a paw print, the sign for cat mode in
the menu.

**Christmas** (added 2026-11-26, `docs/features/Modes.md`): sheet
`things` (asked for and drawn on 2026-11-26) holds what a case can be about
besides a victim or a mouse: wallet, gun, necklace, kitten, fish, ball of wool, on a
3 by 2 grid. They are objects, with no medallion and no letter. The file names are the
keys of the finds in `lib/engine/wording.dart`; the cutter writes them to
`assets/art/things/`, which is listed in `pubspec.yaml`. The style rule "no
weapons" has this one exception, written into the prompt: the gun is a small revolver
drawn as a board-game prop (owner asked for a gun as a find, 2026-11-26). A thing whose
drawing is missing is a dark disc with "?".

`christmas_people` holds the eight cast pawns (Santa, Mrs Claus, two elves, a
snowman, a gingerbread man, a penguin, a nutcracker), with no medallion since
the night of 2026-11-26, and the four lost things (reindeer, present, star,
sleigh bell; the reindeer is no longer lost, 12.5). `christmas_objects` holds the twelve one-square objects the everyday
places lack, `christmas_wide` the sleigh on its own, `christmas_terrain` six
floors (festive carpet, snow, straw, ice, snowy forest, snowy path).

**Marks and interface** (sheet `ui`, 16 cells): cross ("not here"),
candidate dot ("maybe here"), tick, ring highlight, hint button, plus button,
close button, empty check box, case-solved stamp, magnifying glass, undo,
eraser, clue card panel, button and pressed button, star. The coin, the coin
stack and the watch-an-ad icon were removed from the prompt on 2026-11-25
(owner ruling: no ads and no coins); plus, close and the empty check box of
the statement checklist took their cells. The sheet is in `sprites/` and is
not cut: since 2026-12-01 the screens are drawn with the six `ui_*` sheets
(12.10, 12.12; APP-UX-012).

**Drawn by the game, not sprited:** the area-name tabs on the walls (a
trapezoid in the wall colour with white text, 2026-11-25). Reason: the tab
carries text and must fit any name at any size.

**Drawn by the font, not sprited:** the column and row numbers around the
grid (numbers both ways since 2026-12-01, a square is "column 2, row 3":
APP-UX-010, APP-GAM-014), the suspect letters, area names, and all clue text.
Reason: text in a sprite cannot be translated or resized, and the coordinates
are the fix for the genre's top complaint (ambiguous rows and columns), so
they must be the sharpest thing on screen. The fonts are four fixed pixel
faces (APP-UX-009, `lib/theme/faces.dart`, `docs/Licences.md`).

**Store art:** the app icon (since 2026-12-04 `icon_question`, a question mark over a
ruby, 1254 x 1254 on a transparent ground; `tool/cut_icon.py` makes every launcher, iOS,
web and store icon from it, APP-AST-005, 12.33; before it `icon_ruby` and `icon`, kept
as history) and the store banner
(`feature_graphic`, 1024 x 500). Neither carries text; the name is added on
the banner by hand, so it can change without a new drawing. A third, the
television home-screen banner (`tv_banner`, 16:9, shown at 320 x 180), is
only needed if the game goes to TV (TODO 74 and 75).

## 6. Sheets

Eighty-two sheets are in `sprites/`, their prompts written by
`tool/write_sprite_prompts.py` (table brought up to date on the night of
2026-12-01, when the last of them had come back). "Drawn" means the sheet is
in `sprites/` and cut into `assets/art/`. The background column says what the
prompt asks for; most sheets of 2026-12-01 came back with the background
already transparent, the rest on white, which the cutter clears (12.4, 12.8).

| Sheet | Grid | Cells used | Background | Holds | Drawn |
|---|---|---|---|---|---|
| `terrain` | 4 x 4 | 16 | butted, magenta lines | the 16 floors | yes |
| `objects_sit` | 4 x 3 | 11 | white, black lines | one-square objects a person can be on | yes |
| `objects_indoor` | 4 x 3 | 12 | white, black lines | indoor blocking objects | yes |
| `objects_outdoor` | 4 x 3 | 12 | white, black lines | outdoor blocking objects, door, window | yes |
| `objects_wide` | 4 x 4 | 14 (7 slots of 2) | white, black lines | wide objects, left-right, from straight above | yes |
| `people` | 4 x 3 | 11 | white, black lines | tokens | yes |
| `cats` | 4 x 3 | 12 | white, black lines | the tokens as cats, paw print | yes |
| `things` | 3 x 2 | 6 | white, black lines | wallet, gun, necklace, kitten, fish, ball of wool | yes |
| `ui` | 4 x 4 | 16 | white, black lines | marks and interface, the first try | in `sprites/`, not cut: the `ui_*` sheets took its place |
| `christmas_people` | 4 x 3 | 12 | white, black lines | the eight Christmas cast, the four lost things | yes |
| `christmas_objects` | 4 x 3 | 12 | white, black lines | Christmas objects of one square | yes |
| `christmas_wide` | single, 2:1 | 1 | white, no lines | the sleigh, from straight above | yes |
| `christmas_terrain` | 3 x 2 | 6 | butted, magenta lines | the six Christmas floors | yes |
| `places_objects_1` | 4 x 3 | 12 | white, black lines | objects of the places that wait (`docs/Settings.md`) | yes |
| `places_objects_2` | 3 x 3 | 9 | white, black lines | more of the same, all blocking | yes |
| `places_wide` | single, 2:1 | 1 | white, no lines | the rickshaw, from straight above | yes |
| `heads_women_1` | 4 x 3 | 12 | white, black lines | bare heads of Anna to Lena, at the head chart's place | yes |
| `heads_women_2` | 4 x 3 | 10 | white, black lines | bare heads of Mia to Zoe | yes |
| `heads_men_1` | 4 x 3 | 12 | white, black lines | bare heads of Adam to Leo | yes |
| `heads_men_2` | 4 x 3 | 11 | white, black lines | bare heads of Max to Zak, and the lilac victim's (retired) | yes |
| `heads_victims` | 4 x 2 | 8 | white, black lines | bare heads of the eight victims, ordinary people | yes |
| `heads_cats_1` | 4 x 3 | 12 | white, black lines | the heads of twelve she-cats, with bows | yes, cut over by `heads_cats_3` |
| `heads_cats_2` | 4 x 4 | 13 | white, black lines | the heads of twelve tom-cats, and the first mouse | yes, cut over by `heads_cats_4` but the mouse |
| `heads_cats_3` | 4 x 3 | 12 | white, black lines | the same twelve she-cats without bows | yes |
| `heads_cats_4` | 4 x 3 | 12 | white, black lines | the same twelve tom-cats | yes |
| `heads_mice` | 4 x 2 | 8 | white, black lines | eight mice, one per victim name | yes |
| `heads_christmas` | 4 x 2 | 8 | white, black lines | the heads of the Christmas cast, with their hats | yes, cut over by `heads_christmas_2` |
| `heads_christmas_2` | 4 x 3 | 12 | white, black lines | the cast bare, and four reindeer | yes |
| `overlays` | 3 x 2 | 6 | white, black lines | two hats, a scarf, three pairs of glasses, each alone in its cell | yes |
| `overlays_2` | 4 x 2 | 8 | white, black lines | eight more hats | yes, one hat cut, and cut over by `overlays_4` (12.8) |
| `overlays_3` | 4 x 3 | 12 | white, black lines | six more pairs of glasses, six more scarves | yes, the glasses; the scarves not cut (12.8) |
| `overlays_4` | 4 x 2 | 8 | white, black lines, a lime-green mannequin head in each cell | the eight hats again, as worn | yes |
| `overlays_5` | 3 x 2 | 6 | the same | the six scarves again, as worn | yes |
| `christmas_lost` | 3 x 2 | 6 | white, black lines | six more lost things: mitten, candy cane, snow globe, stocking, wreath, toy train | yes |
| `christmas_lost_2` | single, square | 1 | white, no lines | the toy drum | yes |
| `objects_long` | 6 x 6, in slots | 26 (9 slots) | white, black lines round each slot | nine objects of two and three squares, lying; the first drawing of each | yes |
| `objects_long_2` to `_6` | 3 x 3 | 9 | white, black lines | three line objects already drawn per sheet: standing drawing, second variant lying and standing | yes |
| `objects_long_7`, `_8` | 4 x 2 | 7 | white, black lines | a corner object already drawn: its other three ways round, and a second variant four ways round | yes |
| `objects_long_9` to `_23`, `_28` | 4 x 2 | 8 | white, black lines | new objects: two line objects per sheet (lying and standing, two variants) or one corner object (four ways round, two variants); section 12.6 | yes |
| `objects_long_24` | 4 x 2 | 7 | white, black lines | bus and rickshaw, from above | no: came back flat and was superseded by `_31` and `_33` (12.11) |
| `objects_long_25` | 3 x 3 | 7 | white, black lines | second tries (12.8) | yes |
| `objects_long_26`, `_27` | 4 x 2 | 8 | white, black lines | fence and hedge as corner pieces | yes |
| `objects_long_29` to `_33` | 4 x 2 | 8 | white, black lines | the vehicles and boats again, from the front and above (12.11) | yes |
| `objects_long_34`, `_35` | 2 x 2 | 4 | white, black lines | diving board; bus and tractor lying, longer (12.12) | yes |
| `objects_nature` | 4 x 2 | 8 | white, black lines | eight one-square objects of the room audit (12.8) | yes |
| `objects_shelf` | single, square | 1 | white, no lines | the shelf of stores | yes |
| `ui_magnifier`, `ui_icons_1`, `ui_icons_2`, `ui_marks`, `ui_panels`, `ui_solved` | see 12.10 | | white, black lines | the interface | yes |
| `floor_tile` | single, square | 1 | filled, no lines | the tile floor with small tiles | yes |
| `floor_festive_carpet` | single, square | 1 | filled, no lines | the festive carpet, pale and muted | yes |
| `icon` | single | 1 | filled | app icon | yes |
| `feature_graphic` | single | 1 | filled | store banner | yes |
| `tv_banner` | single | 1 | filled | TV home-screen banner | yes |

The slots of `objects_long`, from the top (2026-12-01; `LONG_BANDS` in the
prompt writer is the authority and the cutter reads it):

| Rows | Slots | Slot size in cells | Holds |
|---|---|---|---|
| 1 | 3 | 2 x 1 | long table, counter, bookcase |
| 2 | 3 | 2 x 1 | hedge, empty, empty |
| 3 | 2 | 3 x 1 | long sofa, long bench |
| 4 | 2 | 3 x 1 | fence, empty |
| 5-6 | 3 | 2 x 2 | corner sofa, kitchen corner counter, empty |

Every slot of a band has the same size, and the sheet is square. Reason: a
band of equal slots is easy to describe to the image model, and a square image
is what it draws best. The price is four empty slots.

The lamp is on `objects_outdoor`, not `objects_indoor` (2026-11-25). Reason:
since the Train's lamp became a suitcase, the lamp is only the City's street
lamp, and moving it freed the indoor cell the suitcase needed without a larger
grid. Both object sheets that block are now full; the next blocking object
needs a new sheet or a 4 x 4 grid.

Format rules, all taken from pushy with their reasons:

- **A sheet cell is 192 x 192 px**; no sheet has more than 16 cells. Reason:
  pushy's small object sheets (4 x 3 and 4 x 4 at this size) came back with a
  regular grid; its larger grids drifted.
- **Object sheets: thin black grid lines on plain white**, each drawing
  centred with a 10 % margin, no pure white inside a drawing. Reason: the
  cutter finds the lines rather than assuming them, and removes white by
  flood fill from the cell edge, which the dark outline stops.
- **Terrain: butted edge to edge, with 2 px pure magenta (#FF00FF) lines.**
  Reason: a floor must tile, so it cannot have a margin, and a floor is too
  dark for black lines to be found against; magenta is found exactly however
  far the cells drift.
- **A wide object's two halves share one slot with no line between them.**
  Reason: a line through the middle invites the model to draw two objects.
- **Assets are cut at 128 px per square, then stored at their own resolution**
  (section 7 says why not pushy's four sizes). Since 2026-12-05 every drawing of the
  board, the faces, figures, finds and looks is written at about 80 pixels a square, or
  on its own coarser grid (12.44): the cutter still fits a piece into 128, and
  `tool/normalise_art.py` (called by `save_png`) brings it down as it is written.

## 7. Asset tree

```
sprites/                  accepted sheets, <name>.png        (tracked)
sprites/prompts/          the prompt of each accepted sheet  (tracked)
assets/art/
  sizes.json              each drawing's squares, pixels a square and how it was
                          made (tool/normalise_art.py; not shipped, 12.44)
  floors/<floor>.png      N x N, opaque (N: the drawing's pixels a square, 12.44)
  objects/<kind>.png      N x N, also door.png and window.png
  wide/<kind>.png         the first drawing of an object of several squares:
                          2N x N lying left to right, 3N x N for three
                          squares, 2N x 2N for an L (top-right quarter empty)
  wide/<kind>_h1.png, _h2 lying, variants 1 and 2 (h1 is <kind>.png again)
  wide/<kind>_v1.png, _v2 standing: N x 2N or N x 3N
  wide/<kind>_ne1.png, _nw1, _se1, _sw1, _ne2 ...
                          an L each way round, 2N x 2N; the letters name the
                          EMPTY quarter (ne = top right). Section 12.6
  people/<token>.png      N x N, all tokens cut with one box
  cats/, christmas/       the same for the cats and the Christmas cast
  things/<find>.png       N x N
  ui/                     the interface: icons, marks, panels, paper,
                          the magnifying glass, panels.json (12.10)
  christmas/lost_<thing>.png
                          N x N, what is lost: four from christmas_people
                          (lost_reindeer.png is no longer used), six from
                          christmas_lost, lost_toy_drum from christmas_lost_2
  people_heads/<name>.png N x N: anna.png ... zak.png (the 44 names in
                          lower case), vera.png ... val.png (the eight
                          victims), victim.png (the lilac head, retired). Every head is moved onto the head chart
                          by its eyes when it is cut (section 12.4)
  cats_heads/             woman_01.png ... woman_12.png, man_01.png ...
                          man_12.png, mouse_vera.png ... mouse_val.png,
                          victim.png (the first mouse); the same
  christmas_heads/<name>.png
                          santa.png ... noel.png, dasher, comet, blitzen,
                          vixen; the same
  overlays/<piece>.png    N x N, transparent, each where it lies on a head
                          of the chart: hat_01 ... hat_10, glasses_01 ...
                          glasses_09, scarf_01 ... scarf_07 (all drawn; see
                          12.9). The six
                          drawn ones also under their first names: people_hat,
                          cats_hat, people_glasses, cats_glasses,
                          christmas_glasses, christmas_scarf
input/                    raw sheets the owner drops in      (ignored)
output/prompts/           draft prompts                      (ignored)
output/shots/             pictures of drawn cases            (ignored)
```

`assets/art/` is written by `tool/cut_sheets.py` and never edited by hand. One
size per drawing, 128 px, scaled by the game (2026-11-25). The first plan was
atlases at 24, 32, 40 and 48 px; dropped because a square is 30 to 170 real
pixels across the phones and tablets the game runs on, and one sharp source
scaled down with filtering looked right at all of them in the first build.
Revisit if the owner finds the art soft on the phone.

**Each drawing at its own resolution** (since 2026-12-05, 12.44): the sizes above are
in N pixels a square, N = 80 for most drawings (the faces, figures, overlays, floors and
the finer board drawings) and 16 to 59 for the coarse ones, kept on their own grid; the
ball baskets stay at 128. Reason: the owner's "decrease sprite size" (2026-12-04, "Yes,
at the end, as tried"): 128 pixels held no more detail than the drawing's own pixel, and
the art took 31 MB. The game draws every drawing whole into its square with the nearest
pixel (APP-UX-019), so it needs no size of its own. `ui/` keeps its sizes (only
recompressed).

## 8. Pipeline

1. `py -3 tool/write_sprite_prompts.py` writes every outstanding prompt to
   `output/prompts/<name>.txt`. That folder is therefore the list of art
   still to make. Today it holds no draft: nothing is outstanding (last run
   2026-12-01), and `all_prompts.txt` says so. The script builds every
   prompt before it deletes the old drafts, so a failed check leaves the
   folder as it was. It also writes `output/prompts/README.md`: the order to
   generate the sheets in (small objects first, because they set the look;
   the icon and banners last) and what to check before accepting one.
2. The owner pastes a prompt into the image generator and drops the result in
   `input/`.
3. The sheet is cut and previewed (step 5's tools) and the owner reviews the
   preview at real size, on a floor, with a token on it.
4. An accepted sheet moves to `sprites/<name>.png`. The next run of step 1
   then writes its prompt to `sprites/prompts/<name>.txt` and stops writing a
   draft, so the prompt that worked is kept beside the art it made. A sheet
   that needs changes has its prompt changed in the script, never in the
   `.txt`, because the `.txt` is rewritten on every run.
5. The cutter builds `assets/` from `sprites/`.

**Step 5 is `tool/cut_sheets.py`** (2026-11-25), written for ruby and not
copied from pushy, whose cutter is built around creature animation sheets.
It reads which drawing is in which cell from `write_sprite_prompts.py`, so
the prompt and the cut cannot disagree. It finds the grid lines (black on
the object sheets, magenta on the floors), refuses a sheet whose cell count
is wrong or whose white background was not removed, crops each object to
its drawing and fits it in its tile, cuts all tokens with one shared box so
they keep one size, and writes the Android launcher icons from `icon.png` (since
2026-12-04 it hands the icons to `tool/cut_icon.py`, which makes them from
`icon_question.png`, 12.33).
Until 2026-12-01 the owner removed the white background before dropping a
sheet in; since then the cutter clears it itself, and a sheet may come
either way (`without_white`, 12.8).

Lessons carried over from pushy's cutter, to apply when porting:

- Find grid lines, never assume equal spacing; generated rows drift.
- Remove background by flood fill from the cell edge, not "white means
  transparent", or pale objects are eaten.
- Generated art is not true pixel art; it is pixelated down to the target
  size, and the light fringe along outlines is dropped first.

## 9. The risk: art that looks machine-made

Players of this genre punish art they read as AI-generated: one competitor
lost a star in a featured review over it and another drew a one-line "AI art"
review (`docs/strategy/MarketResearch.md`). Our sheets are generated from
prompts, so the risk applies to us directly and is not solved by this
document.

What is done about it, and why each helps:

- **One consistent pixel style on every sheet**, with the same outline, light
  and palette rules in every prompt. The tell of generated art is
  inconsistency between pieces more than any single piece.
- **Icons, not portraits.** Suspects are small plain pixel heads in a ring,
  or a letter (12.1; pawns with a letter until 2026-12-01). Painted suspect
  portraits are where the complaints landed, and they add nothing a clue uses.
- **Pixelated to a small fixed size by our own tool.** Art cut to 128 px and
  shown at a few dozen pixels a square leaves little room for the smeared
  detail people recognise.
- **Owner review of every sheet before it is accepted**, at real size, with
  redrawing or hand correction of anything that looks off. Nothing reaches
  `sprites/` unreviewed.

What is not decided: whether to say in the store listing how the art is made.
That is an owner decision (section 10). The rule that already holds is risk R3
in `docs/strategy/RiskAnalysis.md`: say nothing false about how the art is made.

## 10. Open points for the owner

Answered 2026-11-25: wide objects are strict top-down and turned by code (no
longer so since 2026-12-01: 12.6 and 12.11); the
fainted pawn with stars is the victim marker; cats show she and he by fur
colour; no special font for now (the platform font stays, TODO 79; overtaken
on 2026-12-01: four fixed pixel fonts, APP-UX-009).

Answered 2026-12-01 (TODO 37): suspect colour as a disc under a neutral
token, or tokens drawn in several colours, was overtaken by a head of one's
own in a dark ring, or a lettered disc (12.1).

Still open: whether the store listing says how the art is made (section 9,
TODO 42).

## 11. Additions of 2026-11-26

- **Every floor is light**: mean brightness at least 115 of 255 (APP-AST-004). Reason:
  on the first sheet the forest floor measured 72 and hid the pawn and the log on it;
  soil 83, metal 98 and carpet 99 were close to it, while everything the owner called
  fine was 116 or more. The terrain prompt now says so and names the four that failed.
- **Two stopgaps in `tool/cut_sheets.py`** keep the present sheets usable until the new
  ones arrive; each is to be removed with its sheet (TODO 91). `MIN_FLOOR_LIGHT`: a floor
  darker than 115 is blended toward a pale tone until it reaches 128; the tool prints
  which. `VICTIM_STANDS`: the standing victim loses its stars (everything but the
  largest connected drawing is cleared) and is turned to lie head-left.
- **Sheets to be redone** are named in `REDO` in `tool/write_sprite_prompts.py`: their new
  prompt is a draft in `output/prompts/` while `sprites/prompts/<name>.txt` keeps the
  prompt that made the sheet in use.
- **`output/prompts/every_prompt.txt`** holds the prompt of every image, accepted or not,
  for making the whole set again in one go; `all_art_prompts.txt` holds only what is owed.
- **Christmas assets**: tokens go to `assets/art/christmas/` (`santa.png`, `mrs_claus.png`,
  ..., `lost_star.png`); objects, the sleigh and floors go beside the others. When the
  first Christmas token is cut, `assets/art/christmas/` must be added to `pubspec.yaml`
  (a folder that does not exist yet cannot be listed there). In cat mode the same holds
  for `assets/art/cats/`.
- **Evening of 2026-11-26: the new sheets arrived.** `REDO` is empty and
  `VICTIM_STANDS` is off; the floor check stays as a guard and lifted nothing.
  `assets/art/cats/` and `assets/art/christmas/` are in `pubspec.yaml`. The
  letter was then drawn on the middle of each token's medallion; where that was
  differed by sheet and, at Christmas, by character, and was written down in
  `letterSpot` (`lib/widgets/art.dart`; removed on 2026-12-01, section 5). The
  game's spot was larger than the drawn medallion on purpose: the letter had to
  be readable on an 8 by 8 grid.
- **Night of 2026-11-26: the letter moved down, three sheets asked for again.** The
  `things` sheet arrived and is cut. The owner found the letter covering the faces, so
  the game's spot is a little smaller (0.17 of the token's box, was 0.2) and lower (its
  top below every chin), and `REDO` holds `people`, `cats` and `christmas_people`. Their
  prompts first asked for a large plate in the lower half; two rounds of sheets (kept in
  `input/new2`, not used) had plates of differing sizes, so the prompts now ask for no
  disc at all and for a standing victim. Those sheets arrived the same night
  (`input/new4`) and are in the game: `REDO` is empty, the cutter laid the victim down,
  `letterSpotRadius` was set to 0.19 and `letterSpot` measured on them (both removed
  on 2026-12-01, with the letter on the token; `VICTIM_STANDS` is no longer in the
  cutter either).

## 12. Additions of 2026-12-01

Twelve images were asked for that morning: `heads_women_1`, `heads_women_2`,
`heads_men_1`, `heads_men_2`, `heads_cats_1`, `heads_cats_2`, `heads_christmas`,
`overlays`, `christmas_lost`, `objects_long`, `floor_tile`,
`floor_festive_carpet`. All twelve came back the same evening, with the three
sheets of the places that wait, and are cut (section 12.4). The owner then
ruled on what she saw (12.5 and 12.6), and thirty-one more images were asked
for. Sixteen of those came back the same day (`input/new6/`) and are cut;
what the owner saw in them, what was cut and how, and what was asked for
then is in 12.8. Eleven of the 23 images then asked for came back the same
evening (`input/new7/`): 12.9. Six sheets of interface art and the magnifying
glass were then asked for: 12.10. Nine more sheets came back and the owner
ruled that every vehicle is drawn again (12.11); the last fifteen images came
back that night and are cut (12.12). Nothing is outstanding now:
`output/prompts/all_art_prompts.txt`, the one file of what is still to generate,
says "Nothing outstanding". Sound effects have a doc of their own,
`docs/Sound.md`.

Sections 12.1 to 12.3 are written as they hold NOW. What they said that
morning and no longer holds is in `docs/History.md`, under the late evening of
2026-12-01 (moved there from 12.7 the same day).

### 12.1 Heads

- **A person is shown as a head in a ring, or as a letter**; which of the two is
  chosen in the menu. Reason (owner, 2026-12-01): a picture and a letter together
  on one square were hard to read. A head carries no letter, no disc and no ring:
  the game draws them.
- **Every name has its own head** (owner, 2026-12-01, evening: "We can use
  variations of characters hair, hair color, and skin color, shirt color etc.
  We can use a dark circle around them, just like the grid border line color.
  This should make the characters easier to read."). The 22 women and 22 men of
  `_names` in `lib/gen/gen_scene.dart` each have one head, always the same, so
  Anna is known by her head and nobody in a case looks like anybody else. This
  replaces the first plan of that morning (one woman and one man, each drawn
  plain, with a hat, with glasses and with both). The prompt writer stops when a
  name of `_names` has no head.
- **The ring is dark**, the colour of the grid's walls, and no longer the
  person's colour: with distinct heads the colour is not needed to tell people
  apart. A head must therefore read on its own, on a pale disc inside a dark
  ring: it has a dark outline and no coloured outline, glow or halo. The
  silent piece (victim, mouse, thing) has a gold ring, and a placed piece a
  green or red one (APP-GAM-015; `lib/widgets/piece.dart`). Only a head cut
  out of a whole figure, which several people can share, has a ring of the
  person's colour.
- **A victim is an ordinary person** (owner, the evening of 2026-12-01: "the
  victim should not be the purple dude, just use a regular person"). Each of
  the eight names of `_victims` in `lib/gen/gen_scene.dart` has a head of its
  own, drawn like everybody else's: eyes open, alive, friendly, nothing that
  marks a victim. The game marks the victim by its ring and its card. Sheet
  `heads_victims`, files `people_heads/vera.png`, `victor.png`, `viola.png`,
  `vince.png`, `vicky.png`, `vlad.png`, `vanda.png`, `val.png`: in the game
  since 2026-12-01 (12.8). The lilac head on `heads_men_2` is retired; it is
  still cut to `people_heads/victim.png`, which nothing needs any more.
- **Woman or man shows on every head**, because statements count women and
  men: a woman's hair falls at least to her jaw, or she wears earrings; a man's
  ears are free, his hair never comes below them, and he wears no earrings.
  Reason for this pair of signs: the hat hides the top of the hair and the
  glasses the eyes, so the sign must be at the sides and below.
- **Four sheets of people, 4 x 3 cells each, and not two of 22.** Reason: no
  sheet has more than 16 cells (section 6), the 4 x 3 sheets are the ones that
  came back with a regular grid, and on these sheets the place of a drawing in
  its cell matters more than on any other. Cell 11 of `heads_men_2` holds the
  lilac victim's head, retired since the victims have a sheet of their own.
- **Twelve she-cats and twelve tom-cats**, differing in fur colour and pattern,
  ear shape and eye colour. A cat stands for a person by the place of the
  person's name in `_names`, modulo twelve, so the files are numbered:
  `woman_01.png` to `woman_12.png`, `man_01.png` to `man_12.png`.
- **No cat wears anything; a she-cat is told by her face, gently** (owner, the
  evening of 2026-12-01: "They have a pink bow, where the scarf should be.
  Perhaps for cats we can lose the bow altogether", and, asked how she-cats
  are then told from tom-cats: "Don't need to tell cats apart, just use more
  feminine features or proportions for female cats like eyelashes or smiles,
  and more masculine features for male cats, i guess. We can't use collar or
  bows because of the scarves"). Sheets `heads_cats_3` (she-cats: a softer,
  rounder face, eyelashes, a small smile) and `heads_cats_4` (tom-cats: broad
  cheeks, a heavier brow, whiskers set wide) draw the same twenty-four cats
  again, cell for cell, and are cut over the first two. They arrived on
  2026-12-01 (12.8): no cat of the game has a bow or a collar. The token
  sheet `cats` keeps its fur-colour rule: it is what the books and the
  fallback use.
- **Eight mice** (the same evening: "Perhaps we could make a grid only with
  mice, to have more variety"). In the cats' telling the one who is found is a
  hidden mouse, so each victim name has a mouse: sheet `heads_mice`, files
  `cats_heads/mouse_vera.png` to `mouse_val.png`, in the game since
  2026-12-01 (12.8). The grey mouse of `heads_cats_2` stays as
  `cats_heads/victim.png`.
- **The Christmas cast is twelve, and bare** (owner, the same evening: "we can
  include reindeer so that the same cast count is in Christmas as elsewhere.
  Perhaps we could regenerate the christmas cast without hats, scarves or
  glasses so that they are compatible with the mechanics from the different
  modes"). Sheet `heads_christmas_2`: Santa, Mrs Claus, Tinsel, Juniper,
  Frosty, Ginger, Pebble and Noel without any hat, each known by its face,
  hair, beard, ears, nose or beak; and four reindeer, Dasher, Comet, Blitzen
  (he) and Vixen (she), with short antlers set wide so that a hat fits between
  them, and brown, black or pink noses (no red nose: that is somebody else's
  reindeer). The reindeer have a head only: no whole figure is drawn for them,
  and where the game falls back to whole figures it has none for a reindeer.
  The sheet arrived on 2026-12-01 and all twelve heads are bare (12.8);
  the hatted heads of `heads_christmas` are replaced. `CHRISTMAS_CAST`,
  which made the token sheet, is unchanged.
- **How a head is found** (`Art.head` in `lib/widgets/art.dart`): the game
  looks for `people_heads/<name>`, `cats_heads/<woman|man>_<nn>` or
  `christmas_heads/<name>` first. A victim is looked for by name
  (`people_heads/vera`, `cats_heads/mouse_vera`), else the one head of its
  folder (`victim`). Without a head file an everyday person or a cat is shown
  as the head cut out of the whole figure; one of the Christmas cast as a
  lettered disc, because the whole figures show looks no case gives. Every
  head file exists since 2026-12-01 (the `awaitedHeads` set of
  `test/widgets/art_test.dart` is empty), so those ways out are for a broken
  or partial bundle; they let sheets be accepted one at a time.

Who looks how (a copy for reading; `HEADS_WOMEN`, `HEADS_MEN`, `HEADS_SHE_CATS`
and `HEADS_TOM_CATS` in `tool/write_sprite_prompts.py` are the authority). Skin
tones and hair colours are spread evenly on purpose: of each 22 people, six are
pale, six light tan, five medium brown and five dark brown.

**Women** (`heads_women_1` cells 1-12, `heads_women_2` cells 1-10):

| Sheet, cell | File | Skin | Hair | Marks | Collar |
|---|---|---|---|---|---|
| 1, 1 | `anna.png` | pale | long straight blonde hair with a centre parting, falling to the chin | - | blue |
| 1, 2 | `bea.png` | medium brown | a round cloud of tight black curls | big gold hoop earrings | yellow |
| 1, 3 | `cora.png` | light tan | a chestnut-brown bob with a straight fringe, cut at the jaw | - | red |
| 1, 4 | `dana.png` | dark brown | black hair in two round buns, one low at each side of the head | - | green |
| 1, 5 | `eva.png` | pale | long wavy ginger-red hair falling past the chin | freckles across the cheeks | teal |
| 1, 6 | `faye.png` | light tan | short curly silver-grey hair, an older lady | rosy cheeks and round red earrings | purple |
| 1, 7 | `gina.png` | medium brown | dark-brown hair in one thick plait hanging over her left shoulder | - | orange |
| 1, 8 | `hana.png` | pale | a sleek black bob with a fringe, cut at the chin | - | pink |
| 1, 9 | `ida.png` | dark brown | very short cropped silver-grey hair, an older lady | round gold earrings | navy blue |
| 1, 10 | `jade.png` | light tan | black hair pulled back, with a ponytail showing at the right side of her head down to the jaw | - | green |
| 1, 11 | `kira.png` | pale | a short light-brown pixie cut | freckles and round blue earrings | yellow |
| 1, 12 | `lena.png` | medium brown | shoulder-length auburn curls, wide at the sides | - | teal |
| 2, 1 | `mia.png` | dark brown | many thin black braids falling to the chin, with small gold beads at their ends | - | red |
| 2, 2 | `nora.png` | pale | grey hair drawn up into a bun on top, an older lady, with a strand down each side to the jaw | - | navy blue |
| 2, 3 | `olga.png` | light tan | blonde hair in two plaits, one hanging at each side | - | red |
| 2, 4 | `pia.png` | medium brown | short loose black curls round the face, down to the jaw | a small beauty spot on one cheek | pink |
| 2, 5 | `rosa.png` | dark brown | a big round dark-brown afro | round gold earrings | yellow |
| 2, 6 | `sara.png` | pale | long wavy dark-brown hair with a side parting, a lock across one side of the forehead | - | green |
| 2, 7 | `tina.png` | light tan | a curly ginger-red bob, cut at the jaw | - | blue |
| 2, 8 | `uma.png` | medium brown | long straight black hair with a centre parting, falling past the chin | small gold earrings | purple |
| 2, 9 | `wanda.png` | dark brown | straight silver-grey hair to the chin, an older lady | - | teal |
| 2, 10 | `zoe.png` | light tan | a short spiky blonde pixie cut | round green earrings | orange |

**Men** (`heads_men_1` cells 1-12, `heads_men_2` cells 1-10):

| Sheet, cell | File | Skin | Hair | Marks | Collar |
|---|---|---|---|---|---|
| 1, 1 | `adam.png` | pale | short dark-brown hair with a side parting | - | blue |
| 1, 2 | `ben.png` | dark brown | close-cropped black curls | - | yellow |
| 1, 3 | `carl.png` | light tan | a bald top with grey hair at the sides, an older man | a grey moustache | green |
| 1, 4 | `dan.png` | medium brown | black hair cut in a square flat top | - | red |
| 1, 5 | `eli.png` | pale | a mop of ginger-red curls | freckles across the cheeks | teal |
| 1, 6 | `finn.png` | light tan | blonde hair with a floppy fringe swept to one side | - | orange |
| 1, 7 | `gus.png` | dark brown | a completely bald head | short black stubble along the jaw | purple |
| 1, 8 | `hugo.png` | pale | black hair slicked straight back | a thin black moustache | navy blue |
| 1, 9 | `ivan.png` | medium brown | short grey hair, an older man | a short grey beard close along the jaw | red |
| 1, 10 | `jack.png` | light tan | spiky dark-brown hair | - | green |
| 1, 11 | `karl.png` | pale | a pale-blond crew cut | a square jaw | yellow |
| 1, 12 | `leo.png` | dark brown | short black dreadlocks standing up and out, ears showing | - | orange |
| 2, 1 | `max.png` | medium brown | wavy chestnut-brown hair, a little longer on top | - | blue |
| 2, 2 | `ned.png` | pale | thin grey hair combed across the top, an older man | bushy grey eyebrows | brown |
| 2, 3 | `otto.png` | light tan | a completely bald head | a big brown moustache | teal |
| 2, 4 | `paul.png` | dark brown | short grey curls, an older man | - | cream |
| 2, 5 | `rex.png` | pale | a ginger-red crew cut | a short red beard close along the jaw | green |
| 2, 6 | `sam.png` | medium brown | a wavy black quiff standing up at the front | - | yellow |
| 2, 7 | `tom.png` | light tan | light-brown curls | long sideburns | red |
| 2, 8 | `uri.png` | dark brown | shaved sides and a short strip of black hair along the top | - | pink |
| 2, 9 | `will.png` | medium brown | wavy black hair with a centre parting | - | purple |
| 2, 10 | `zak.png` | light tan | black hair with a long fringe down over the forehead | a small black tuft of beard on the chin | navy blue |

**She-cats** (`heads_cats_1` cells 1-12, drawn again cell for cell on
`heads_cats_3`):

| Cell | File | Fur | Ears | Eyes |
|---|---|---|---|---|
| 1 | `woman_01.png` | plain ginger-orange fur with a cream muzzle | pointed ears | green |
| 2 | `woman_02.png` | plain cream fur all over, slightly darker cream at the ears | pointed ears | blue |
| 3 | `woman_03.png` | plain black fur | pointed ears | yellow |
| 4 | `woman_04.png` | grey tabby: mid-grey fur with three darker stripes on each cheek | pointed ears | green |
| 5 | `woman_05.png` | calico: cream fur with one large orange patch over the left cheek and one large black patch over the right cheek | pointed ears | amber |
| 6 | `woman_06.png` | siamese: cream fur with a dark-brown mask round the nose and dark-brown ears | tall pointed ears | blue |
| 7 | `woman_07.png` | plain blue-grey fur with a cream muzzle | pointed ears | amber |
| 8 | `woman_08.png` | brown tabby: warm-brown fur with three darker stripes on each cheek | pointed ears | yellow |
| 9 | `woman_09.png` | tuxedo: black fur with a cream muzzle and a cream stripe up the nose | pointed ears | green |
| 10 | `woman_10.png` | plain sandy-gold fur | small ears folded forward and down | brown |
| 11 | `woman_11.png` | tortoiseshell: black fur mottled with many small orange flecks | pointed ears | amber |
| 12 | `woman_12.png` | long fluffy silver-grey fur with wide fluffy cheeks | pointed ears with tufts | blue |

**Tom-cats** (`heads_cats_2` cells 1-12, drawn again cell for cell on
`heads_cats_4`):

| Cell | File | Fur | Ears | Eyes |
|---|---|---|---|---|
| 1 | `man_01.png` | plain blue-grey fur with a cream muzzle | pointed ears | yellow |
| 2 | `man_02.png` | orange tabby: orange fur with three darker stripes on each cheek | pointed ears | green |
| 3 | `man_03.png` | cow-patched: cream fur with two big black patches, one over each eye | pointed ears | amber |
| 4 | `man_04.png` | cream fur with one ginger patch over the right ear and eye | pointed ears | blue |
| 5 | `man_05.png` | plain dark chocolate-brown fur | pointed ears | amber |
| 6 | `man_06.png` | plain mid-grey fur with broad round cheeks | small rounded ears | orange |
| 7 | `man_07.png` | spotted: sandy-beige fur with small dark-brown spots on the cheeks and forehead | pointed ears | green |
| 8 | `man_08.png` | black fur with a cream chin | pointed ears | blue |
| 9 | `man_09.png` | bicolour: ginger on the top half of the head, cream on the bottom half, the border running under the eyes | pointed ears | brown |
| 10 | `man_10.png` | charcoal tabby: dark-grey fur with three black stripes on each cheek | pointed ears, the right one with a small notch | yellow |
| 11 | `man_11.png` | long fluffy pale-ginger fur with wide fluffy cheeks | pointed ears with tufts | green |
| 12 | `man_12.png` | russet red-brown fur with a cream stripe down the nose | pointed ears | amber |

The other cells: `heads_men_2` cell 11 is `people_heads/victim.png` (the lilac
head, retired) and cell 12 is empty; `heads_women_2` cells 11 and 12 are empty;
`heads_cats_2` cell 13 is `cats_heads/victim.png` (the first mouse) and cells
14 to 16 are empty. `heads_christmas`, cells 1 to 8: `santa.png`,
`mrs_claus.png`, `tinsel.png`, `juniper.png`, `frosty.png`, `ginger.png`,
`pebble.png`, `noel.png` in `christmas_heads/`; `heads_christmas_2` has the
same eight in cells 1 to 8 and `dasher.png`, `comet.png`, `blitzen.png`,
`vixen.png` in cells 9 to 12.

**The victims** (`heads_victims`, cells 1-8; `HEADS_VICTIMS`):

| Cell | File | Skin | Hair | Marks | Collar |
|---|---|---|---|---|---|
| 1 | `vera.png` (woman) | pale | a platinum-blonde bob, almost white, with one bright pink streak at the front, cut at the jaw | - | purple |
| 2 | `victor.png` (man) | pale | neat short white hair, an older man | a neat white moustache and a small white pointed beard on the chin | burgundy |
| 3 | `viola.png` (woman) | dark brown | black hair in two round puffs high on the head and short at the sides | big round TURQUOISE earrings | cream |
| 4 | `vince.png` (man) | light tan | short ash-brown hair brushed up in a small wave | a short full brown beard close along the jaw | teal |
| 5 | `vicky.png` (woman) | light tan | long straight honey-brown hair with a thick straight fringe, falling past the chin | rosy cheeks | red |
| 6 | `vlad.png` (man) | dark brown | a very short bleached-blond cropped cut | - | blue |
| 7 | `vanda.png` (woman) | medium brown | wavy blue-black hair to the jaw with one broad white streak at the front, an older lady | pearl earrings | green |
| 8 | `val.png` (man) | medium brown | a completely bald head, an older man | a short WHITE beard close along the jaw and white eyebrows | orange |

**The mice** (`heads_mice`, cells 1-8; `HEADS_MICE`):

| Cell | File | Look |
|---|---|---|
| 1 | `mouse_vera.png` | pure white fur, big round ears pink inside, a pink nose |
| 2 | `mouse_victor.png` | dark grey fur with a pale grey muzzle, big round ears |
| 3 | `mouse_viola.png` | warm sandy-gold fur with a cream muzzle, small neat round ears |
| 4 | `mouse_vince.png` | chocolate-brown fur; the left ear has a small nibbled notch in its rim |
| 5 | `mouse_vicky.png` | pale cream fur with one brown patch over the right eye and ear |
| 6 | `mouse_vlad.png` | a chubby mouse: very plump round cheeks, mid-grey fur with a white blaze down the nose |
| 7 | `mouse_vanda.png` | silver-grey fur, a slim face and very large thin ears |
| 8 | `mouse_val.png` | russet red-brown fur with a cream chin, dark tips on the ears and a little tuft of fur on top of the head |

### 12.2 Overlays and the head chart

- **Hat, glasses and scarf are separate pieces that the game lays on a head**
  (owner, 2026-12-01: "Overlays placed by the game", chosen over drawing each
  head in every version). Reason: any character can take any look, and 44 people
  in four versions each would be 176 heads. They are cut to
  `assets/art/overlays/<name>.png`.
- **All three looks in every telling, and every piece fits every head** (owner,
  the evening of 2026-12-01: "Hat, glasses and scarf in every mode"). A person,
  a cat, a mouse, Santa or a reindeer can each wear a hat, glasses or a scarf.
  That is why every head of the game is bare (12.1), and why there is no
  people's hat and cats' hat any more: a piece follows the chart and nothing
  else.
- **A piece is one of a numbered series** (owner, the same evening: "please
  generate also a grid with more varied hats, glasses and scarves, it's good
  how it's generated but i would like even more variety"). `hat_01` to
  `hat_10`, `glasses_01` to `glasses_09`, `scarf_01` to `scarf_07` are the
  numbers, and since the evening of 2026-12-01 every one of them is a file
  (12.9); the game still picks among the files that exist. The game
  gives a character who has a look one piece of that series, by the
  character's letter, purely for variety: a hat is a hat whatever its style.
  The six pieces of the first sheet are the first of each series, and are also
  saved under the names of that morning's design, so that code written for it
  finds them: `people_hat` = `hat_01` (brown band), `cats_hat` = `hat_02` (red
  band), `christmas_scarf` = `scarf_01`, `people_glasses` = `glasses_01`
  (charcoal), `cats_glasses` = `glasses_02` (brown), `christmas_glasses` =
  `glasses_03` (navy). The rest were asked for on `overlays_2` (eight hats:
  flat cap, straw sun hat, bowler, woolly bobble hat, beret, cowboy hat, short
  top hat, baseball cap) and `overlays_3` (six glasses: square, cat-eye, small
  oval, thick black round, red round, aviator-shaped; six scarves: red and
  cream stripes, blue with dots, plain yellow, purple zigzag, orange check,
  teal and grey stripes). The glasses in the game are from `overlays_3`; the
  hats and the scarves were drawn again as worn, on `overlays_4` and
  `overlays_5`, and those are the ones in the game (12.8, 12.9).
- **Glasses have clear lenses, never sunglasses** (owner, the same evening).
  Reason: the eyes tell the faces apart and must stay visible. The cutter also
  needs each lens to be a closed ring with nothing inside: it finds the two
  holes and lays their middles on the eye points.
- **One chart for every head and every piece** (`HEAD_TEMPLATE` in
  `tool/write_sprite_prompts.py`; the game's copy is `LookTemplate` in
  `lib/widgets/art.dart`). All values are fractions of the 128 x 128 tile: x
  from the left edge, y from the top. The numbers were set on the evening of
  2026-12-01 from the sheets that came back (12.4): the eyes are closer
  together than the morning's chart said, and a head with a hat on must fit
  the round window the game shows it in.

  | What | Value |
  |---|---|
  | Eye line | y 0.56 |
  | Eye offset from the centre | x 0.11 left and right (eyes at x 0.39 and 0.61) |
  | Face, as the prompts describe it | a circle 0.58 across round (x 0.50, y 0.53): skull top y 0.24, chin y 0.82 |
  | Hair, ears: limits in the prompts | not above y 0.04, not beyond x 0.06 and 0.94, not below y 0.96 |
  | Glasses | the middles of the two lenses on the two eye points; drawn so, the first three are 0.43 wide and 0.17 tall (x 0.29 to 0.72, y 0.48 to 0.65) |
  | Hat | centred on x 0.50, its LOWEST edge on y 0.38, 0.66 wide (the first two: x 0.17 to 0.83, top at y 0.05); never taller than from y 0.04 to that edge |
  | Scarf | centred on x 0.50, its TOP edge on y 0.76, at most 0.42 wide and never below the tile (the first one: x 0.32 to 0.68, y 0.76 to 1.00) |

- **The chart is met when a sheet is cut, not when it is drawn** (the evening
  of 2026-12-01; `cut_heads`, `cut_overlays`, `on_chart`). A head's two eyes
  are found on the sheet and the head is scaled and moved so that they land on
  the two eye points; a piece is scaled and moved by its kind (glasses by
  their lenses, a hat by its width and lower edge, a scarf by its width and
  upper edge). Reason: the first sheets did not follow the chart (12.4), and
  no prompt will make a generated sheet follow it to the pixel. After the cut
  every head tile and every piece tile agree, so **the game lays tile on tile
  and needs no offset per head**.
- **Only the eyes of a head are measured.** Reason: where the eyes are,
  glasses fit; and a head is as tall as its eyes are far apart (the three bald
  heads measured 1.51 to 1.54 eye spacings from the eye line up to the top of
  the skull), so a hat laid a fixed distance above the eyes sits on every
  head, and a scarf a fixed distance below them lies under every chin. The
  price: a head whose eyes are far apart for its size comes out small (the
  penguin of the first Christmas sheet), which the new Christmas prompt
  avoids by asking for the same face.
- **Eyes the cutter cannot find** go into the table `EYES` in
  `tool/cut_sheets.py`, measured by hand as fractions of the cell. On the
  sheets of people and cats a head without found eyes takes the place the
  others of its sheet have theirs (they are drawn on one base); at Christmas,
  where every head is its own shape, such a head is left out with a message.
- **Folders for `pubspec.yaml`**: `assets/art/people_heads/`, `cats_heads/`,
  `christmas_heads/` and `overlays/` exist since the evening of 2026-12-01 and
  are listed there since the same evening; a test fails when a folder of
  `assets/art/` is not.

### 12.3 The rest

- **No letter is laid on a token any more** (2026-12-01). On the screen a
  square shows a head or a letter, never a letter on a pawn, and the books
  show the head with the letter on a disc beside it (`Book.card` in
  `tool/make_book.py`). `letterSpot`, which placed the letter on each token,
  was removed from the code the same day. The token sheets stay in `sprites/`
  and are still cut (section 5).
- **The snowman is Frosty** (2026-12-01; he was Frost). The cutter writes his
  token to `assets/art/christmas/frosty.png`.
- **Long and L-shaped objects** (`objects_long`). Nine objects of two or three
  squares: long table, counter, bookcase and hedge (two squares, block); long
  sofa and long bench (three squares, a person can be on them); fence (three
  squares, blocks); corner sofa (an L, a person can be on it) and kitchen corner counter
  (an L, blocks). Reason (owner, 2026-12-01): more variety in the places. They
  were asked for from straight above like the wide objects, because the game
  turned them; most came back seen from the front and above, and since the
  evening of that day the game turns nothing (12.6). An L is drawn with its corner at the bottom left: it fills the top-left,
  bottom-left and bottom-right squares of a 2 x 2 block and leaves the top-right
  one empty. Each square of an object must hold an equal part of it, because the
  game treats every square separately; an object a person can be on has a free
  flat place on every square. Until this sheet, every blocking object filled one
  square; a blocking object seen from straight above cannot be tall, so these
  say "blocked" by being dark and having their whole top taken up.
- **How long objects are cut** (`cut_long`): a slot's lines are looked for near
  where the layout says they are, and the most complete line found there is
  taken. Reason: the slots have three sizes, so a line does not cross the whole
  sheet, and the straight dark outline of a long object would pass for a line
  under the rule the other sheets use. Files go to `assets/art/wide/`: 256 x 128
  for two squares, 384 x 128 for three, 256 x 256 for an L. The cutter says so
  when more than a tenth of an L's top-right quarter is drawn on.
- **The tile floor with small tiles** (`floor_tile`). One square image, six by
  six small cream and pale-blue tiles, low contrast, filled edge to edge. Reason
  (owner, 2026-12-01): "The square white-blue tiles are too big and make me
  confuse the game tiles with the kitchen tiles. The tiles pattern should be
  denser, smaller squares." Six is even, so the check runs on across the edge
  when the image is repeated. It is one image and not a sheet because only this
  floor is wanted; `cut_floors` cuts it as a grid of one cell, after the terrain
  sheet, so it replaces `assets/art/floors/tile.png` and passes the same
  brightness check (section 11). The line for `tile` in `FLOORS` is unchanged,
  because `sprites/prompts/terrain.txt` records the prompt that made the sheet
  in use; if the terrain is drawn again, the new look moves there.
- **Six more lost things for Christmas** (`christmas_lost`, 3 x 2 cells):
  mitten, candy cane, snow globe, stocking, wreath, toy train. Reason (owner,
  2026-12-01): the Christmas pack was to grow from 100 cases to several hundred
  (it has 600 since the night of 2026-12-01) and four things to lose are too
  few. Same style and scale as the reindeer, present, star and
  bell, and cut the same way (each cropped to its drawing and fitted in its
  tile), to `assets/art/christmas/lost_mitten.png`, `lost_candy_cane.png`,
  `lost_snow_globe.png`, `lost_stocking.png`, `lost_wreath.png` and
  `lost_toy_train.png`: the rule of `christmasTokenName` in
  `lib/widgets/art.dart`. The prompt writer stops when `lostThings` in
  `lib/engine/model.dart` names a thing with no drawing; a drawing for a thing
  the game cannot lose yet is allowed, because art is asked for first.
- **The festive carpet again, pale and muted** (`floor_festive_carpet`). One
  square image: a dusty-rose carpet (near #DDB0AA) with six by six small motifs,
  stars and dots in turn, only a little lighter than the carpet. Reason (owner,
  2026-12-01): "its red color is too bright so that you can't see clearly
  objects placed on top of it." The carpet in use measures (209, 82, 79):
  brightness 120, which passes the check of section 11, but a saturation of
  0.62, a strong red on which the red sack, Santa and the fireplace are lost. So
  brightness alone was not the right test for this floor: the cutter also says
  so when this image comes back with a brightness under 150 or a saturation over
  0.35 (`say_if_loud`). Six is even, so stars and dots run on across the edge.
  It is cut like `floor_tile`, as a grid of one cell, after the Christmas
  floors, so it replaces `assets/art/floors/festive_carpet.png`. The line for it
  in `CHRISTMAS_FLOORS` is unchanged, because `sprites/prompts/christmas_terrain.txt`
  records the prompt that made the sheet in use.
- **The prompt writer reads `shape: Shape.two`** (and three, ell) as well as the
  older `wide: true` when it asks `lib/data/` whether an object covers more than
  one square (2026-12-01). Reason: the places changed to shapes that day and
  the writer stopped, taking every bed and boat for a one-square object.

### 12.4 What came back on 2026-12-01, and how it was cut

Fifteen images, in `input/new5/`, copied to `sprites/` under their sheet names.
Every sheet holds what its prompt listed, cell for cell; none had a drawing
missing, doubled or in the wrong cell.

| Image | Sheet | Cut to |
|---|---|---|
| women heads (12) | `heads_women_1` | `people_heads/` anna ... lena |
| women heads (10, two cells empty as asked) | `heads_women_2` | `people_heads/` mia ... zoe |
| men heads | `heads_men_1` | `people_heads/` adam ... leo |
| character heads | `heads_men_2` | `people_heads/` max ... zak, victim (lilac) |
| cat heads | `heads_cats_1` | `cats_heads/` woman_01 ... woman_12 |
| tom-cat and mouse | `heads_cats_2` | `cats_heads/` man_01 ... man_12, victim (mouse) |
| Christmas cast | `heads_christmas` | `christmas_heads/` santa ... noel |
| clothing sprites | `overlays` | `overlays/` hat_01, hat_02, scarf_01, glasses_01 ... 03 |
| Christmas pixel art sheet | `christmas_lost` | `christmas/` lost_mitten ... lost_toy_train |
| Christmas carpet | `floor_festive_carpet` | `floors/festive_carpet.png` |
| floor tile | `floor_tile` | `floors/tile.png` |
| game objects sheet | `places_objects_1` | `objects/` beanbag ... cart |
| object sheet (3 x 3) | `places_objects_2` | `objects/` speaker ... postbox |
| object sheet (slots) | `objects_long` | `wide/` long_table ... kitchen_corner_counter |
| auto rickshaw | `places_wide` | `wide/rickshaw.png` |

- **The sheets have a transparent background and thin black lines.** An image
  viewer shows them as black with grey lines, which is what they were first
  taken for. They are cut as they are; nobody removed a background. The cutter
  can also clear a sheet that really is on solid black (`without_black`: what
  is black and reached from the rim, and large black holes; grid lines as long
  thin runs; cells from the lines, or from an even split where a line is not
  found, and it says which). That path was tried only on the first sheets
  flattened onto black, not on a sheet delivered so.
- **The heads did not follow the morning's chart**, as expected. Measured, as
  fractions of the cell (eye spacing; eye line):

  | Sheet | Eye spacing | Eye line y | Eyes found by the cutter |
  |---|---|---|---|
  | `heads_women_1` | 0.24 to 0.25 | 0.53 | 12 of 12 |
  | `heads_women_2` | 0.21 to 0.22 | 0.53 to 0.54 | 9 of 10 (Nora as the others) |
  | `heads_men_1` | 0.23 to 0.24 | 0.54 to 0.55 | 12 of 12 |
  | `heads_men_2` | 0.25 | 0.54 | 9 of 11 (Ned and the victim as the others) |
  | `heads_cats_1` | 0.26 to 0.27 | 0.52 | 7 of 12 (five as the others) |
  | `heads_cats_2` | 0.27 to 0.29 | 0.52 to 0.57 | 7 of 13 (six as the others) |
  | `heads_christmas` | 0.21 (Santa) to 0.31 (Pebble) | 0.53 to 0.64 | 6 of 8 (Santa and Ginger by hand, `EYES`) |

  The morning's chart said 0.26 and 0.55. Within a sheet the heads agree to a
  hundredth; between sheets they differ by a fifth in size. The top of a bald
  skull is 1.51 to 1.54 eye spacings above the eye line (Gus, Otto, the lilac
  victim); a person's drawing ends 1.3 to 1.7 spacings below it (chin and
  collar), a cat's about 1.0 below without its bow. The eyes of cats with
  orange or brown fur are not found (iris and fur are alike in colour); those
  cats take the place of the others on their sheet, which the pictures confirm.
- **The pieces were drawn large in the middle of their cells**, not at the
  chart's places: the hats 0.78 of the cell wide (the chart said 0.70, at the
  top), the glasses 0.73 wide (0.46), the scarf 0.56 wide and low in its cell.
  The lenses were transparent inside as they came.
- **So everything is moved onto the chart when it is cut** (12.2), and the
  chart was set from these measurements: eyes 0.22 apart on y
  0.56. Reason for the size: the game shows a head in a round
  window whose radius is 0.47 of the tile (`lib/widgets/piece.dart`: the ring
  is 0.12 of the radius and the tile is laid into the circle inside it). With
  eyes 0.22 apart a head with a hat on reaches from y 0.05 to 0.96 and fits;
  at the morning's 0.26 the hats and the big hair were cut off.
- **Checked by pictures**: `output/shots/art_2026-12-01/heads_*.png` show every
  head as the game draws it (pale disc, dark ring) bare, with glasses, with a
  hat, with a scarf, with hat and glasses and with all three, at 128 and at 40
  pixels. On all 44 people, 24 cats, the mouse and the lilac head the glasses
  sit on the eyes and the hat on the head. At Christmas the glasses sit on the
  eyes of all eight; a hat laid over a character's own hat looks wrong, which
  is why the cast is drawn again bare; the penguin and the snowman come out
  small.
- **The long objects are not all seen from straight above.** The corner sofa,
  the hedge, the long bench and the rickshaw are; the long table shows its
  legs; the counter, the bookcase, the long sofa, the fence and the lower arm
  of the kitchen corner counter are seen from the front. All nine fill their squares
  (256 x 128, 384 x 128, 256 x 256 with the top-right quarter empty). The
  frames of the slots were drawn one inside the other in places, so the cutter
  clears every thin black line with nothing drawn on either side before it
  cuts (`cut_long`).
- **Both floors pass and replaced the old ones.** `tile.png`: six by six small
  tiles to a square, brightness 225 (115 wanted): it reads as a fine texture,
  not as a second grid. `festive_carpet.png`: brightness 194 (150 wanted),
  saturation 0.21 (0.35 or less wanted; the old one 0.62): a red sack, Santa
  and the fireplace stand out on it. A floor drawn again on its own now
  replaces the one in use only when it passes (`cut_floors`, `alone`), and is
  not trimmed at its rim, so that it still runs on into its copies.
- **The prompt that made a sheet is kept** in `sprites/prompts/<name>.txt` and
  is no longer rewritten when the script changes (it was until this day, so
  the record followed the script).

### 12.5 The lost things after the evening of 2026-12-01

- **The lost reindeer is retired; a toy drum takes its place** (owner, the same
  evening). Reason: reindeer are characters now. `lost_reindeer.png` stays on
  disk, unused. The drum is one drawing on a sheet of its own,
  `christmas_lost_2`, cut to `assets/art/christmas/lost_toy_drum.png` the same
  day (12.8). The ten things to lose are: present, star, bell, mitten, candy
  cane, snow globe, stocking, wreath, toy train, toy drum (`lostThings` in
  `lib/engine/model.dart`), and all ten are drawn (`drawnLostThings` is 10).

### 12.6 Objects of several squares: catalogue, plan, sheets

Three rulings of the owner on the evening of 2026-12-01:

- "can you please ensure that each room type has several L-shaped, or multiline
  objects that can be used?" So there is a catalogue of such objects and a plan
  that gives every area of the sixteen places in the packs at least three of
  them. The plan is a proposal from the art side; `lib/data/` is changed from
  it by whoever owns `lib/`. It is `LONG_OBJECTS` and `LONG_ADD` in
  `tool/write_sprite_prompts.py`, checked on every run (an area with fewer
  than three stops the script) and written to
  `output/prompts/long_objects_plan.json`. The sixteen places that wait
  (`lib/data/more_settings.dart`) have a plan of their own since 2026-12-01
  (12.13).
- "Please differentiate between horizontal and vertical." Until then an object
  was drawn once, lying left to right, and the game turned the picture. That
  looks wrong for anything not seen exactly from above, and most of what came
  back is seen from the front. So every line object has a lying drawing and a
  standing one, and a corner object one drawing for each of its four ways
  round. **The game turns nothing**; where a drawing is missing it may fall
  back to `wide/<name>.png` turned, as before.
- "We can have two variants for each object type, for variety." Both variants
  are the same kind of thing in other colours; the player reads the same word.

The catalogue: 45 objects (29 of two squares, 10 of three,
6 corner pieces), 27 of them new; `big rock` (two squares, blocks) was added
on 2026-12-01 by the room audit and is the 46th (12.8). One name has one
shape, EXCEPT fence and hedge, which are a line and also a corner piece
(owner, 2026-12-01; 12.8); a name is either to be on or blocking,
everywhere. A landmark stands at most once in an area.
"Areas" counts the areas of the plan it stands in (the rickshaw belongs to a
place that waits). "Drawing" says whether the object had a drawing when the
plan was made ("drawn") or was new; since the night of 2026-12-01 all 46 are
drawn, each way they lie and in both variants (12.8 to 12.12; every object
has its files in `assets/art/wide/`).

| Object | Shape | A person | Landmark | Drawing | Areas | Variant 1; variant 2 |
|---|---|---|---|---|---|---|
| bed | two | on it | - | drawn | 8 | a blue quilt and a mid-brown frame; a red-and-cream checked blanket and a dark frame |
| car | two | on it | yes | drawn | 2 | bright red; sky blue with a cream roof |
| boat | two | on it | yes | drawn | 6 | plain brown wood; painted cream with a blue rim |
| tractor | two | on it | yes | drawn | 3 | green; red with grey wheels |
| lifeboat | two | on it | yes | drawn | 2 | orange with a cream rim; yellow with a dark-blue rim |
| canoe | two | on it | yes | drawn | 5 | golden-yellow wood; red with cream ends |
| two-seat sofa | two | on it | - | drawn | 8 | teal; warm orange with brown arms |
| sleigh | two | on it | yes | drawn | 7 | red with green seats; dark green with red seats |
| rickshaw | two | on it | yes | drawn | 0 | a yellow body with a green roof; a black body with a yellow roof |
| long table | two | blocks | - | drawn | 26 | dark brown wood, cream plates, two candles and a bowl of fruit; a pale-green tablecloth, a soup tureen and a cake on a stand |
| till counter | two | blocks | - | drawn | 22 | a grey stone top with a brass till, jars and a bread board, on dark wood; a pale wooden top with a cake stand, a coffee machine and cups, on a dark-blue cabinet |
| bookcase | two | blocks | - | drawn | 9 | a mid-brown wooden frame; a cream-painted frame, with a globe and a small plant among the books |
| hedge | two | blocks | - | drawn | 15 | dark green with small red berries; lighter green with small cream flowers |
| long sofa | three | on it | - | drawn | 7 | mustard yellow; plum purple with cream piping |
| long bench | three | on it | - | drawn | 44 | pale honey-coloured wood; park-green painted slats on dark iron ends |
| fence | three | blocks | - | drawn | 24 | dark brown wood; painted cream-white |
| corner sofa | ell | on it | - | drawn | 5 | soft coral pink; olive green |
| kitchen corner counter | ell | blocks | - | drawn | 19 | a grey stone top on dark wood; a cream top on a red cabinet, with a cooker ring in the corner cell instead of the sink |
| wardrobe | two | blocks | - | new | 14 | dark walnut wood; painted pale blue with brass knobs |
| long rug | three | on it | - | new | 18 | warm red with a cream border; blue with a sand-coloured zigzag border |
| picnic blanket | two | on it | - | new | 14 | red-and-cream check; blue-and-cream check |
| log pile | three | blocks | - | new | 21 | brown bark with pale ends; birch logs with cream-white bark and a little moss |
| ladder | three | blocks | - | new | 14 | pale wood; red-painted metal |
| clothes rack | two | blocks | - | new | 6 | a dark metal rail with coats of many colours; a wooden rail with cream and blue clothes |
| piano | two | blocks | yes | new | 5 | glossy black; warm brown wood |
| pool table | two | blocks | yes | new | 3 | green cloth; blue cloth |
| bathtub | two | in it (since 2026-12-07, problem 118; blocked until then) | yes | new | 1 | a cream tub with pale-blue water; a copper-coloured tub with pink foam |
| display case | two | blocks | - | new | 6 | a dark wooden base; a cream base with gold trim |
| blackboard | two | blocks | yes | new | 1 | a dark-green board; a black board |
| trough | two | blocks | - | new | 5 | made of wooden planks; made of grey stone |
| wagon | two | on it | yes | new | 9 | plain wood; painted green with red wheels |
| raft | two | on it | - | new | 5 | brown logs; pale bamboo with a small red flag at one corner |
| footbridge | three | on it | yes | new | 7 | brown wood; grey planks with red-painted rails |
| fallen tree | three | on it | - | new | 7 | brown bark with patches of moss; pale birch bark |
| volleyball net | three | blocks | yes | new | 4 | a cream net on red posts; a net with a yellow top band on blue posts |
| surfboard | two | blocks | - | new | 3 | yellow with a red stripe; turquoise with cream flowers |
| air mattress | two | on it | - | new | 2 | blue and cream stripes; bright pink |
| diving board | two | on it | yes | new | 1 | a pale-blue plank on a grey base; a cream plank on a red base |
| slide | two | on it | yes | new | 1 | a red chute with blue steps; a yellow chute with green steps |
| seesaw | two | on it | yes | new | 1 | a green plank with red seats; a blue plank with yellow seats |
| bus | three | on it | yes | new | 2 | red; cream with a green stripe along each side |
| corner desk | ell | blocks | - | new | 13 | oak wood; a cream-white desk with a green lamp |
| corner bench | ell | on it | - | new | 29 | honey-coloured wood; painted teal, with a striped cushion on each seat |
| flower bed | ell | blocks | - | new | 9 | red and yellow tulips; purple and cream flowers with a brick edge |
| reeds | ell | blocks | - | new | 5 | green stalks with brown heads; golden autumn stalks, with one lily pad at their foot |

The plan: what stands in each area. The objects an area listed in `lib/data/`
that day come first; the rest is added. `lib/data/` was changed from it, and
then by the room audit of the same day (`docs/Settings.md`, which has the
lists as they are); where the two differ, the data holds. The Hotel's "Room 1"
and "Room 2" of the plan are the Suite and the Attic since that audit
(`LONG_ADD` still says "Room 1" and "Room 2"). Every area has at least three; three
storerooms have nothing a person can be on (Pantry, Store Room, Stalls), which
suits them. Where three plausible objects were hard: the Garage (car, ladder,
log pile), the Cave (log pile, ladder, picnic blanket), the Rocks of the beach
(picnic blanket, canoe, log pile as driftwood), the Hold of the ship (ladder,
log pile as timber, canoe), the Engine of the train (corner desk as the
driver's desk, log pile as fuel, long bench), the Hay Loft and the Frozen Pond
(a long bench for skaters, a footbridge, frozen reeds, the sleigh).

| Place | Area | Objects of several squares |
|---|---|---|
| home | Kitchen | long table, counter, kitchen corner counter, corner bench |
| home | Bedroom | bed, bookcase, wardrobe, long rug, corner desk |
| home | Bathroom | bathtub, long rug, wardrobe |
| home | Living Room | long table, bookcase, corner sofa, sofa, long sofa, piano, long rug |
| home | Hall | bookcase, long rug, wardrobe, clothes rack, long bench |
| home | Garden | hedge, flower bed, picnic blanket, fence, long bench |
| home | Garage | car, ladder, log pile |
| beach | Sand | picnic blanket, surfboard, volleyball net, boat |
| beach | Sea | boat, raft, canoe, air mattress, surfboard |
| beach | Pier | long bench, corner bench, fence |
| beach | Cafe | counter, kitchen corner counter, long table, corner bench |
| beach | Dunes | fence, picnic blanket, surfboard, log pile |
| beach | Rocks | picnic blanket, canoe, log pile |
| forest | Clearing | fence, log pile, picnic blanket, fallen tree |
| forest | Pines | log pile, fallen tree, fence |
| forest | Lake | boat, canoe, raft, footbridge, reeds |
| forest | Cabin | bed, long table, corner bench, wardrobe |
| forest | Path | fence, fallen tree, footbridge, log pile |
| forest | Cave | log pile, ladder, picnic blanket |
| city | Street | car, long bench, bus, fence, hedge |
| city | Shop | counter, kitchen corner counter, bookcase, clothes rack, display case, long bench |
| city | Cafe | counter, kitchen corner counter, long table, corner bench |
| city | Square | hedge, long bench, flower bed, corner bench, bus |
| city | Bank | counter, kitchen corner counter, long bench, corner desk |
| city | Park | hedge, long bench, flower bed, picnic blanket, fence |
| farm | Barn | tractor, ladder, trough, wagon |
| farm | Field | tractor, fence, wagon, trough, picnic blanket |
| farm | Yard | tractor, fence, trough, log pile, wagon |
| farm | House | bed, long table, wardrobe, corner bench, sofa |
| farm | Pond | boat, raft, footbridge, reeds |
| farm | Orchard | fence, ladder, wagon, picnic blanket |
| school | Classroom | bookcase, corner desk, blackboard, long table, long bench |
| school | Library | bookcase, long table, corner desk, long sofa |
| school | Gym | long bench, corner bench, volleyball net |
| school | Hall | long bench, clothes rack, long rug, corner bench |
| school | Canteen | long table, counter, corner bench, long bench |
| school | Yard | hedge, long bench, fence, flower bed, volleyball net |
| train | Engine | corner desk, log pile, long bench |
| train | First Class | long sofa, sofa, long table, long rug |
| train | Second Class | long bench, corner bench, long rug |
| train | Dining Car | counter, long table, kitchen corner counter, corner bench |
| train | Sleeper | bed, wardrobe, long rug |
| train | Luggage Car | clothes rack, ladder, wardrobe, long bench |
| ship | Deck | lifeboat, long bench, corner bench, ladder |
| ship | Bridge | corner desk, long table, long bench |
| ship | Cabin | bed, wardrobe, corner desk, long rug |
| ship | Galley | counter, kitchen corner counter, long table, corner bench |
| ship | Hold | ladder, log pile, canoe |
| ship | Bow | long bench, corner bench, lifeboat |
| camp | Fire Ring | long bench, fallen tree, log pile, picnic blanket |
| camp | Tents | picnic blanket, log pile, fallen tree |
| camp | Lake | canoe, boat, raft, footbridge, reeds |
| camp | Woods | fallen tree, log pile, fence |
| camp | Field | long table, picnic blanket, volleyball net, fence |
| camp | Kitchen | long table, counter, kitchen corner counter, corner bench |
| hotel | Lobby | sofa, kitchen corner counter, corner sofa, long sofa, piano, long rug |
| hotel | Suite | bed, wardrobe, corner desk, long rug |
| hotel | Attic | bed, wardrobe, sofa, long rug |
| hotel | Bar | sofa, counter, long sofa, piano, pool table, kitchen corner counter |
| hotel | Pool | air mattress, diving board, hedge, long bench |
| hotel | Kitchen | kitchen corner counter, counter, long table, corner bench |
| hotel | Garden | hedge, flower bed, long bench, picnic blanket |
| park | Lawn | hedge, long bench, picnic blanket, flower bed, fence |
| park | Playground | slide, seesaw, long bench, fence |
| park | Pond | boat, raft, footbridge, reeds |
| park | Path | hedge, long bench, fence, flower bed, footbridge |
| park | Rose Garden | hedge, flower bed, long bench, corner bench |
| park | Cafe | counter, kitchen corner counter, long table, corner bench |
| museum | Hall | long bench, corner bench, long rug, display case |
| museum | Gallery | long bench, display case, corner bench, long rug |
| museum | Dino Room | display case, long bench, corner bench |
| museum | Gift Shop | counter, bookcase, display case, kitchen corner counter, long bench |
| museum | Cafe | counter, kitchen corner counter, long table, corner bench |
| museum | Garden | hedge, flower bed, long bench, fence |
| cabin | Parlour | corner sofa, sofa, long sofa, piano, long rug |
| cabin | Bedroom | bed, wardrobe, long rug, corner desk |
| cabin | Kitchen | long table, counter, kitchen corner counter, corner bench |
| cabin | Hall | bookcase, long rug, clothes rack, long bench |
| cabin | Pantry | counter, ladder, wardrobe |
| cabin | Porch | long bench, corner bench, log pile |
| cabin | Snowy Yard | sleigh, fence, log pile, hedge |
| workshop | Toy Bench | long table, corner desk, long bench |
| workshop | Paint Room | long table, corner desk, ladder, long bench |
| workshop | Wrapping Room | long table, counter, long rug, kitchen corner counter |
| workshop | Store Room | ladder, bookcase, wardrobe |
| workshop | Mail Room | counter, kitchen corner counter, corner desk, long bench |
| workshop | Break Room | long table, long bench, sofa, corner sofa, pool table |
| workshop | Loading Bay | sleigh, wagon, ladder, log pile |
| stable | Stalls | trough, fence, ladder |
| stable | Hay Loft | ladder, log pile, long bench |
| stable | Tack Room | long bench, clothes rack, corner bench, wardrobe |
| stable | Sleigh Shed | sleigh, ladder, log pile, wagon |
| stable | Paddock | fence, trough, hedge, log pile, wagon |
| stable | Frozen Pond | long bench, footbridge, reeds, sleigh |
| stable | Pine Wood | fence, fallen tree, log pile, sleigh |
| village | Market | wagon, long table, long bench, counter |
| village | Square | long bench, corner bench, hedge, sleigh |
| village | Bakery | counter, kitchen corner counter, long table, display case, corner bench |
| village | Post Office | counter, kitchen corner counter, corner desk, long bench |
| village | Ice Rink | long bench, corner bench, fence |
| village | Snowy Lane | sleigh, fence, hedge, log pile, wagon |
| village | Inn | long table, corner sofa, long sofa, piano, pool table, counter |

The sheets, in the order they were asked for (all are drawn and cut but
`objects_long_24`, which came back flat and was superseded: 12.11). The first
seven complete the objects already in the game; the others bring new objects,
those that serve most areas first. Later sheets (`objects_long_25` to `_35`)
are in 12.8 to 12.12. Every cell is a square holding one drawing: a lying drawing
is a wide strip, a standing one a tall strip, a corner piece fills three
quarters. Reason for square cells in a plain grid: that is what came back
regular. The files are in `assets/art/wide/`; a new object's first drawing is
also saved as `<name>.png`.

| Sheet | Grid | Cells cut to |
|---|---|---|
| `objects_long_2` | 3 x 3 | `long_bench_v1`, `long_bench_h2`, `long_bench_v2`, `hedge_v1`, `hedge_h2`, `hedge_v2`, `fence_v1`, `fence_h2`, `fence_v2` |
| `objects_long_3` | 3 x 3 | `long_table_v1`, `long_table_h2`, `long_table_v2`, `counter_v1`, `counter_h2`, `counter_v2`, `bookcase_v1`, `bookcase_h2`, `bookcase_v2` |
| `objects_long_4` | 3 x 3 | `bed_v1`, `bed_h2`, `bed_v2`, `sofa_v1`, `sofa_h2`, `sofa_v2`, `long_sofa_v1`, `long_sofa_h2`, `long_sofa_v2` |
| `objects_long_5` | 3 x 3 | `boat_v1`, `boat_h2`, `boat_v2`, `canoe_v1`, `canoe_h2`, `canoe_v2`, `lifeboat_v1`, `lifeboat_h2`, `lifeboat_v2` |
| `objects_long_6` | 3 x 3 | `car_v1`, `car_h2`, `car_v2`, `tractor_v1`, `tractor_h2`, `tractor_v2`, `sleigh_v1`, `sleigh_h2`, `sleigh_v2` |
| `objects_long_7` | 4 x 2 | `kitchen_corner_counter_nw1`, `kitchen_corner_counter_se1`, `kitchen_corner_counter_sw1`, `kitchen_corner_counter_ne2`, `kitchen_corner_counter_nw2`, `kitchen_corner_counter_se2`, `kitchen_corner_counter_sw2`, - |
| `objects_long_8` | 4 x 2 | `corner_sofa_nw1`, `corner_sofa_se1`, `corner_sofa_sw1`, `corner_sofa_ne2`, `corner_sofa_nw2`, `corner_sofa_se2`, `corner_sofa_sw2`, - |
| `objects_long_9` | 4 x 2 | `log_pile_h1`, `log_pile_v1`, `log_pile_h2`, `log_pile_v2`, `picnic_blanket_h1`, `picnic_blanket_v1`, `picnic_blanket_h2`, `picnic_blanket_v2` |
| `objects_long_10` | 4 x 2 | `long_rug_h1`, `long_rug_v1`, `long_rug_h2`, `long_rug_v2`, `wardrobe_h1`, `wardrobe_v1`, `wardrobe_h2`, `wardrobe_v2` |
| `objects_long_11` | 4 x 2 | `corner_bench_ne1`, `corner_bench_nw1`, `corner_bench_se1`, `corner_bench_sw1`, `corner_bench_ne2`, `corner_bench_nw2`, `corner_bench_se2`, `corner_bench_sw2` |
| `objects_long_12` | 4 x 2 | `ladder_h1`, `ladder_v1`, `ladder_h2`, `ladder_v2`, `clothes_rack_h1`, `clothes_rack_v1`, `clothes_rack_h2`, `clothes_rack_v2` |
| `objects_long_13` | 4 x 2 | `corner_desk_ne1`, `corner_desk_nw1`, `corner_desk_se1`, `corner_desk_sw1`, `corner_desk_ne2`, `corner_desk_nw2`, `corner_desk_se2`, `corner_desk_sw2` |
| `objects_long_14` | 4 x 2 | `wagon_h1`, `wagon_v1`, `wagon_h2`, `wagon_v2`, `trough_h1`, `trough_v1`, `trough_h2`, `trough_v2` |
| `objects_long_15` | 4 x 2 | `footbridge_h1`, `footbridge_v1`, `footbridge_h2`, `footbridge_v2`, `raft_h1`, `raft_v1`, `raft_h2`, `raft_v2` |
| `objects_long_16` | 4 x 2 | `fallen_tree_h1`, `fallen_tree_v1`, `fallen_tree_h2`, `fallen_tree_v2`, `volleyball_net_h1`, `volleyball_net_v1`, `volleyball_net_h2`, `volleyball_net_v2` (the two `_v` deleted 2026-12-12: the net lies only across, GEN-046) |
| `objects_long_17` | 4 x 2 | `flower_bed_ne1`, `flower_bed_nw1`, `flower_bed_se1`, `flower_bed_sw1`, `flower_bed_ne2`, `flower_bed_nw2`, `flower_bed_se2`, `flower_bed_sw2` |
| `objects_long_18` | 4 x 2 | `piano_h1`, `piano_v1`, `piano_h2`, `piano_v2`, `pool_table_h1`, `pool_table_v1`, `pool_table_h2`, `pool_table_v2` |
| `objects_long_19` | 4 x 2 | `display_case_h1`, `display_case_v1`, `display_case_h2`, `display_case_v2`, `blackboard_h1`, `blackboard_v1`, `blackboard_h2`, `blackboard_v2` |
| `objects_long_20` | 4 x 2 | `reeds_ne1`, `reeds_nw1`, `reeds_se1`, `reeds_sw1`, `reeds_ne2`, `reeds_nw2`, `reeds_se2`, `reeds_sw2` |
| `objects_long_21` | 4 x 2 | `surfboard_h1`, `surfboard_v1`, `surfboard_h2`, `surfboard_v2`, `air_mattress_h1`, `air_mattress_v1`, `air_mattress_h2`, `air_mattress_v2` |
| `objects_long_22` | 4 x 2 | `bathtub_h1`, `bathtub_v1`, `bathtub_h2`, `bathtub_v2`, `diving_board_h1`, `diving_board_v1`, `diving_board_h2`, `diving_board_v2` |
| `objects_long_23` | 4 x 2 | `slide_h1`, `slide_v1`, `slide_h2`, `slide_v2`, `seesaw_h1`, `seesaw_v1`, `seesaw_h2`, `seesaw_v2` |
| `objects_long_24` | 4 x 2 | `bus_h1`, `bus_v1`, `bus_h2`, `bus_v2`, `rickshaw_v1`, `rickshaw_h2`, `rickshaw_v2`, - |

The cutter (`cut_long_sheet`) fits a lying drawing into N x 1 squares, a
standing one into 1 x N, a corner piece into 2 x 2, and says so when a drawing
lies the wrong way, is too short for its squares, or has its empty quarter in
the wrong place. Every such sheet was cut on 2026-12-01 (12.8 to 12.12). Whether a
drawing is a corner piece is read from its name (`_ne1` ...), not from its
object, since a fence and a hedge are both.

### 12.7 What section 12 said on the morning of 2026-12-01 and no longer holds

Moved to `docs/History.md` ("The late evening of 2026-12-01") on 2026-12-01.

### 12.8 The second batch of 2026-12-01: what arrived, what was cut, what is asked for again

Sixteen images, in `input/new6/`, copied to `sprites/` under their sheet
names. Every sheet holds what its prompt listed, cell for cell. Looked at on
the contact sheets of `output/shots/art_round3/` (`shots.py` there makes
them).

| Image | Sheet | Cut to | Not cut, or short |
|---|---|---|---|
| Christmas cast heads | `heads_christmas_2` | `christmas_heads/` santa ... noel (replaced), dasher, comet, blitzen, vixen | - |
| character heads | `heads_victims` | `people_heads/` vera ... val | - |
| mouse heads | `heads_mice` | `cats_heads/` mouse_vera ... mouse_val | - |
| she-cat heads | `heads_cats_3` | `cats_heads/` woman_01 ... woman_12 (replaced) | - |
| tom-cat heads | `heads_cats_4` | `cats_heads/` man_01 ... man_12 (replaced) | - |
| hat sheet | `overlays_2` | `overlays/hat_04` (straw hat) | the other seven hats |
| glasses and scarves | `overlays_3` | `overlays/glasses_04` ... `glasses_09` | all six scarves |
| toy drum | `christmas_lost_2` | `christmas/lost_toy_drum.png` | - |
| large objects | `objects_long_2` | `wide/` long_bench_h2, hedge_v1, hedge_h2, hedge_v2, fence_h2 | long_bench_v1, _v2, fence_v1, _v2 |
| game objects | `objects_long_3` | `wide/` long_table, counter, bookcase: _v1, _h2, _v2 | - |
| furniture | `objects_long_4` | `wide/` bed, sofa, long_sofa: _v1, _h2, _v2 | long_sofa_h2 is short |
| boat sprites | `objects_long_5` | `wide/` boat, canoe, lifeboat: _v1, _h2, _v2 | - |
| object sprite sheet | `objects_long_6` | `wide/` car, tractor, sleigh: _v1, _h2, _v2 | - |
| kitchen corner counter | `objects_long_7` | `wide/kitchen_corner_counter_` nw1, se1, sw1, ne2, nw2, se2, sw2 | - |
| corner sofa | `objects_long_8` | `wide/corner_sofa_` nw1, se1, sw1, ne2, nw2, se2, sw2 | - |
| log pile and picnic blanket | `objects_long_9` | `wide/` log_pile, picnic_blanket: _h1, _v1, _h2, _v2, and `log_pile.png`, `picnic_blanket.png` | log_pile_h1, _h2 are short |

Thirty-two files were replaced (the 24 cats and the 8 hatted Christmas
heads); every other file that existed before is byte for byte what it was.

- **The sheets came on white, and the cutter now clears white itself**
  (`without_white`, `load`). Fifteen of the sixteen were opaque, white with
  black lines (the victims' sheet was transparent, like the first batch).
  Until this day a sheet on white was refused. White is background where it
  belongs to a large white region (a cell, the margin, the gutter between two
  frames) and where a drawing closes in a large patch of it (a lens, the gap
  between two pickets); the pale edge next to it goes too. On a sheet of heads
  only a very large closed patch is cleared. Reason: white hair has pure
  white lights in it, and Santa lost a patch of his hair to the rule for
  objects. The mouse sheet has a thick black frame, so a sheet is on white
  when a third of it is white, asked before its rim is looked at.
- **The owner then saved fourteen of the sheets again with the background
  removed** (16:36 to 16:39 that day: "i've updated the input/new6 so that
  they now have alpha removed, i think we need to re-cut them"). Both versions
  were cut and compared tile by tile (`compare_sources.py`): they agree to a
  few edge pixels on every tile (at most 0.8% of a tile's pixels), with two
  exceptions in favour of the first version: the cream fence (`fence_h2`)
  keeps white between its pickets in the second version, where the floor
  must show through, and Juniper's eyes are not found on it. So the game's
  files are cut from the first, opaque version, which is what is in
  `sprites/`; nothing needs cutting again, and a sheet may be handed over in
  either form.
- **The Christmas cast is truly bare: all twelve.** No head has a hat,
  glasses or a scarf drawn in. Santa keeps the edge of his red collar and the
  two elves a collar edge, as asked; nothing else is at any neck. So no
  character of the cast "always wears" anything. Santa, Mrs Claus and Noel
  have eyes the cutter does not find (brown, with a light, under dark brows):
  measured by hand, `EYES`.
- **No cat has a bow or a collar** (`cats_old_new.png`). The she-cats have
  eyelashes; the tom-cats broader faces.
- **The victims have longer faces than the other people**: fitted by the eyes
  like everybody, their heads are as wide as the others (0.62 of the tile)
  but reach from y 0.12 to the bottom of the tile where the men of
  `heads_men_1` end at 0.88, so a scarf lies across the chin of Victor,
  Vince, Vlad, Vanda and Val. They are in the game as they are; it shows on
  `heads_victims.png`.

**Hats and scarves are drawn AS WORN, on a mannequin** (owner, 2026-12-01, on
the two sheets: "please check the scarves generated. I don't think these can
be added on top of the character profile images. Perhaps we need to generate
differently these scarves so that they can be attached on the bottom of the
heads. Same goes for some of the hats. These should not appear empty like
the christmas hat or the french carmine red bonnet.").

- What came back: a piece drawn ALONE is drawn as an object lying on a table.
  The six scarves are closed loops seen from above, with the hole for the
  neck showing; the bobble hat and the beret show their hollow inside; the
  other hats are seen from above and are tall for their width.
- So `overlays_4` (the same eight hats, `hat_03` to `hat_10`) and
  `overlays_5` (the same six scarves, `scarf_02` to `scarf_07`) draw each
  piece on a plain MANNEQUIN HEAD that has the size and the eye points of
  the head chart: an egg-shaped head in one flat colour with two dark eye
  dots. A hat sits on the skull with its lower edge across the forehead and
  nothing of its inside showing; of a scarf only the FRONT is drawn, a band
  that comes from behind the jaw, crosses under the chin and hangs down with
  one end, with no ring behind the neck. Reason: the image tool then fits the
  piece to a head, and the piece is drawn as it is seen on one.
- **The mannequin is lime green** (#7FD858; `MANNEQUIN`), not grey. Reason:
  the cutter tells mannequin from piece by colour alone, and the pieces use
  grey (the teal-and-grey scarf, the charcoal bowler, tweed). No hat or scarf
  has that green; the prompts forbid green on these sheets, and the flat cap,
  grey-green on the first sheet, is grey-brown there.
- **How such a sheet is cut** (`off_mannequin`, `cut_overlays`): the green is
  found, then the two dark dots that lie in it, level with each other; the
  cell is scaled and moved so that the dots land on the chart's eye points,
  exactly as a head is; green, dots and their soft greenish edge are erased;
  what is left is the piece. Tried on made-up sheets with mannequins of
  different sizes and places (`test_mannequin.py`, `test_mannequin.png`), and
  on the drawn sheets `overlays_4` and `overlays_5` the same evening (12.9).
- **A piece that looks wrong on a head is not in the game** (`OVERLAY_UNUSABLE`).
  Reason: the game picks among the files that exist. Not cut: `hat_06`
  (bobble hat) and `hat_07` (beret), hollow; `scarf_02` to `scarf_07`,
  rings; and `hat_03`, `hat_05`, `hat_08`, `hat_09`, `hat_10`, which fail the
  check below. `overlays_rejected.png` shows them on heads. The numbers are
  kept: `overlays_4` and `overlays_5` draw the same kinds under the same
  numbers, and are cut over the earlier sheets, so `hat_04` was replaced too
  when `overlays_4` came (12.9).

**The registration check** (owner, the same day: "please make sure that the
characters and glasses are scaled so that the distance between their eyes is
consistent with the glasses size. Same goes for the hats and scarves").

- Moving every head and piece onto the chart was a rule (12.2); it is now
  also measured. After a tile is made, its anchors are measured ON THE TILE:
  the two eyes of a head (found again on the tile where the cutter found them
  on the sheet), the middles of the two lenses of a pair of glasses, the
  middle, the lower edge and the width of a hat, the top edge of a scarf and
  whether it reaches below the chin line.
- **An anchor more than 5% of the tile off its target fails**: the tile is
  not written, the reason is printed, and the cutter ends with an error
  after everything else is cut (`registered`, `LIMIT`). Reason for 5%: at 40
  pixels that is two pixels, the most a pair of glasses can be off and still
  sit on the eyes.
- **A hat must be at least as wide as the skull** (0.58 of the tile).
  Reason: a hat is fitted between the top of the tile and the hat line, so a
  hat that is tall for its width comes out narrow, a toy hat on a head. Five
  hats of `overlays_2` failed on this (0.52, 0.51, 0.51, 0.43, 0.37 wide);
  the flat cap missed by 0.007.
- The table is written on every run to
  `output/shots/art_round3/registration.txt`. On 2026-12-01: 130 heads, worst
  offset 0.013 (Tinsel's left eye); 9 glasses, worst 0.008; 3 hats, worst
  0.025; 1 scarf, 0.002; none failed. 24 heads have no eyes the cutter finds
  (12.4) and are placed like the others of their sheet: the table says "as
  the others" for them, and their numbers are assumed, not measured.

**Fence and hedge: a line and a corner under one name** (owner, the same day,
on `objects_long_2` and on two screens of the game, `input/problem12.jpeg`
and `problem13.jpeg`: "the generated vertical fences look like railroad
tracks. In case of fences or bushes we should have an L-shape too i guess",
and "please note that the vertically rotated objects look wrong, that is why
we should generate separately the vertical objects").

- **One name may have several shapes.** `fence` and `hedge` are a line (three
  and two squares) and also a corner piece of three squares, four ways round,
  two variants: `wide/fence_ne1.png` ... `fence_sw2.png`, `wide/hedge_ne1.png`
  ... (`LONG_CORNER_TOO`; sheets `objects_long_26` and `objects_long_27`).
  Reason: a fence and a hedge run round a garden, and the player reads the
  same word for the run and for the corner. Every other object keeps one
  shape.
- **Every standing drawing was looked at beside its lying partner**
  (`long_pairs_1.png` to `long_pairs_5.png`, `long_pairs_40px.png`): does it
  read as the same object the other way? Yes: bed, car, boat, tractor,
  lifeboat, canoe, sofa, sleigh, long table, counter, hedge, long sofa, picnic
  blanket, log pile; the bookcase too, as a tall bookcase seen from the front (named the "large bookcase" since
  2026-12-18, owner: one small, the other big).
  No: the fence (a railway track or a ladder lying on the ground) and the long
  bench (a slatted crate or a door on two legs). Those four drawings are not
  in the game (`LONG_UNUSABLE`); the second try, `objects_long_25`, gave the
  standing fence and long bench the same evening (12.9).
- **Three lying drawings are too short**: `long_sofa_h2`, `log_pile_h1` and
  `log_pile_h2` are twice as long as thick where three squares need three
  times. They read as their object, so they are in the game (they cover the
  middle square and half of each end square) and are asked for again
  (`LONG_SHORT`). `bed_h2` (1.5 for two squares) and `bookcase_h2` (1.4) are
  a little short and are kept.
- **The second try** is one sheet, `objects_long_25`: fence and long bench
  standing, both variants; long sofa lying, variant 2; log pile lying, both.
  The standing fence is asked for as a fence seen ALONG its length: posts with
  caps one behind the other, a narrow band of picket tops between them, a
  narrow ground shadow to one side, and in so many words not a railway track
  or a ladder.

**One-square objects from the room audit** (2026-12-01).

- **A pine tree** (owner, on a forest whose area "Pines" showed the round
  bush: "if it's called Pines then it should be a pine tree"): a dark pointed
  conifer on a bare trunk, with no snow and nothing on it, so that one
  drawing serves the summer forest and the snowy wood. It must not be taken
  for `tree` (round leafy crown), for `fir tree` (decorated, in a tub) or for
  `bush` (low, round, berries).
- **Seven more**, proposed by the room audit of that day and approved by the
  owner on 2026-12-01: apple tree, flower bush, dune, duck, swim ring (the only
  one a person can be on), beach ball, paint pot. All eight are on one sheet
  of 4 x 2 cells, `objects_nature` (`NATURE_OBJECTS`), cut to
  `assets/art/objects/pine_tree.png`, `apple_tree.png`, `flower_bush.png`,
  `dune.png`, `duck.png`, `swim_ring.png`, `beach_ball.png`, `paint_pot.png`.
- **The shelf is drawn again** (audit, approved 2026-12-01): a plain shelf
  unit of boxes, jars and tins. Reason: it was drawn full of books, the same
  thing as the two-square `bookcase`. Sheet `objects_shelf`, one drawing; it
  arrived the same day and replaced `assets/art/objects/shelf.png` (12.9).
- **A big rock** of two squares (audit, approved 2026-12-01): one long mossy
  boulder in the style of `rock`, lying and standing, two variants, sheet
  `objects_long_28`. It is in the catalogue (`LONG_OBJECTS`,
  `long_objects_plan.json`: "new"); which areas it stands in is the audit's
  to say in `lib/data/`.
- **`fir tree` is called "Christmas tree" in the game's text** (owner,
  2026-12-01). The file stays `assets/art/objects/fir_tree.png`.
- The prompt writer's checks against `lib/data/` were loosened that day,
  because the data was changed from the plan while the drawings were still
  asked for: an object in the data need not have its drawing yet, an object
  drawn for one set of places may stand in another (the stove in everyday
  kitchens), the cast may be the twelve, and an area the plan names that the
  data has renamed is a note, not a stop.

**The one file of prompts** (2026-12-01).

- **A sheet is asked for in 16:9, 1:1, 4:3, 3:4 or 9:16 and in no other
  shape** (`RATIOS`, `sheet_ratio`). Reason: the owner's image tool refused
  the 2:1 that 4 x 2 square cells need ("The supported aspect ratios are
  16:9, 1:1, 4:3, 3:4, and 9:16."). 4 x 2 cells are asked for as 16:9, 3 x 2
  and 4 x 3 as 4:3, 3 x 3, 2 x 2 and a single drawing as 1:1. The cells are
  then not always square, and every prompt says so: the cells must be equal
  and the lines straight, and a drawing keeps its true shape and is never
  stretched to its cell; the head chart is a square inside the cell. The
  cutter assumes square cells nowhere (it finds the lines and crops each
  drawing to itself); the 4 x 2 sheets of this batch came back as 16:9 with
  cells of 672 x 756 and cut correctly.
- **`all_prompts.txt` tells the image tool to work one by one** (owner: "please
  update the prompt and state in the prompt to generate these one by one";
  she pastes the whole file). The top says so, every heading repeats
  "Generate this ONE image now, by itself (image n of N). Aspect ratio: ...
  Save as ...", and the last line closes the list. The file also says that
  it is complete and replaces every earlier list. All of this is written by
  the builder, never by hand.

What was still awaited after this batch (23 images) is in `docs/History.md`;
all of it arrived the same day, and nothing is awaited now (end of 12.12).

### 12.9 The third batch of 2026-12-01: the mannequin sheets and nine more

Twelve images, in `input/new7/`; eleven are in `sprites/` and cut. Contact
sheets in `output/shots/art_round3/`.

| Image | Sheet | Cut to | Not cut, or kept short |
|---|---|---|---|
| hats on mannequin | `overlays_4` | `overlays/hat_03` ... `hat_10` (`hat_04` replaced) | - |
| scarves on mannequins | `overlays_5` | `overlays/scarf_02` ... `scarf_07` | - |
| fence sheet | `objects_long_26` | `wide/fence_` ne1 ... sw2 | - |
| hedge sheet (a JPEG) | `objects_long_27` | `wide/hedge_` ne1 ... sw2 | - |
| objects (4 x 2) | `objects_nature` | `objects/` pine_tree, apple_tree, flower_bush, dune, duck, swim_ring, beach_ball, paint_pot | - |
| object sheet (3 x 3) | `objects_long_25` | `wide/` fence_v1, fence_v2, long_bench_v1, long_bench_v2; long_sofa_h2, log_pile_h1, log_pile_h2 and log_pile.png replaced | the last three are still short |
| store shelf | `objects_shelf` | `objects/shelf.png` (replaced) | - |
| rug and wardrobe | `objects_long_10` | `wide/` long_rug, wardrobe: .png, _h1, _v1, _h2, _v2 | - |
| ladder and clothes | `objects_long_12` | `wide/` ladder, clothes_rack: the same five each | - |
| corner desk | `objects_long_13` | `wide/corner_desk.png` and `corner_desk_` ne1 ... sw2 | - |
| wagon and trough | `objects_long_14` | `wide/` wagon, trough: the same five each | - |
| corner bench | (`objects_long_11`) | nothing | all eight: flat plans |

Every empty quarter of the twenty-four corner drawings is where its name
says. Five files were replaced (`hat_04`, `shelf`, `long_sofa_h2`,
`log_pile_h1`, `log_pile_h2`, with `log_pile.png`, the copy of h1); every
other earlier file is byte for byte what it was.

**What the first real mannequin sheets taught** (`overlays_4`, `overlays_5`;
`worn_hats.png`, `worn_scarves.png`, `worn_enlarged.png`).

- **The mannequin path works on drawn sheets.** The dummy and its two eye
  dots are found in all fourteen cells, and no green is left on any piece:
  0 lime pixels on thirteen tiles, 2 on the bobble hat.
- **The eye dots give a piece its SIZE and its place left to right; its
  HEIGHT on the tile is set by the piece itself** (`HEAD_TEMPLATE`:
  `hat_worn_low` 0.42, `scarf_worn_top` 0.80; `edge_between`). Reason: placed
  by the dots alone, the hats sat on the eyebrows and the brims lay across
  the glasses (their lower edge between the eyes at y 0.42 to 0.48, the
  glasses begin at 0.47), because the image tool drew them pulled low; and
  the scarves lay round the dummy's chin, which is lower (0.85) than the
  chin of the game's heads (0.82). So:
  - **a worn hat**: the lower edge of the hat where it crosses the forehead,
    measured between the eyes, lies on y 0.42. Moved up by 0.00 to 0.06 of
    the tile (flat cap 0.015, straw 0.016, bowler 0.062, bobble 0.047, beret
    0.00, cowboy 0.062, top hat 0.060, baseball cap 0.030). 0.42 and not the
    0.38 of the first hats: a worn hat is pulled down, and its crown needs
    the room above.
  - **a hat too tall for the window is made smaller**, about the middle of
    its lower edge: nothing rises above y 0.02 (the round window ends at 0.03
    in the middle of the tile). The bobble hat is 0.88 of its size, the top
    hat 0.98.
  - **a worn scarf**: the top edge of the band where it crosses under the
    chin, measured between the eyes, lies on y 0.80, just above the chin
    line, so that no gap shows between a chin and its scarf. All six moved up
    by nearly one amount, 0.045 to 0.059 of the tile. The band then lies from
    y 0.67 (its sides, beside the jaw) to the bottom of the tile; **the end
    that hangs from the knot runs off the tile and is cut** (by the dots it
    would reach y 1.24). 86 to 88% of what is left on the tile is inside the
    round window of radius 0.47; the first scarf has 92%.
- **A worn hat is held against the head it was drawn on**, not against the
  skull of the chart (`piece_anchors`). Reason: the dummy came back narrower
  than the chart's skull (0.50 of the tile at the scale of its eye dots,
  against 0.58), and a hat that fits it is right. The check of 12.8 for a
  worn hat is: middle x 0.50, lower edge between the eyes 0.42, not above
  y 0.02, at least as wide as the dummy's head; for a worn scarf: top edge
  between the eyes 0.80, reaching below the chin. All fourteen pass (worst
  0.027, the beret's middle, which droops to one side as asked). The rule
  "at least as wide as the skull" stays for a hat drawn alone.
- **The new straw hat replaces the first `hat_04`.** Reason: it is the same
  kind of hat, drawn as worn like the other seven, and sits like them; the
  first was a hat seen from above. `hat_01` and `hat_02`, the two felt hats,
  stay: no sheet draws them again.
- **Do they read?** On people, cats, a mouse, Santa, the snowman and a
  reindeer, at 128 and at 40 pixels: every hat sits on the head and leaves
  the eyes free; every scarf is a band under the chin with its knot, the
  hanging end hidden by the ring. On the round heads without a chin (the
  snowman, the cats) the scarf lies across the bottom of the face, as the
  first scarf does.
- `registration.txt` on this day: 130 heads (worst 0.013), 9 glasses (0.008),
  11 rows of hats (0.027; the straw hat is measured on both of its sheets),
  7 scarves (0.011); none failed.

**The other sheets.**

- **The standing fence reads as a fence** (`long_pairs_4.png`): square posts
  with caps one behind the other, a narrow rail between them and a ground
  shadow to the right. It is no railway track. **The standing long bench** is
  a narrow plank of slats on short legs with no cross-bars: it reads as a
  bench seen along its length, well enough to be in the game.
- **The three short drawings came back short again** (`long_sofa_h2` 2.1,
  `log_pile_h1` and `_h2` 2.2 times as long as thick, where three squares
  need 3). They are in the game as they are and are NOT asked for a third
  time. Reason: the image tool draws these objects at their natural shape
  whatever the prompt says, and they read correctly; the end squares are
  half covered.
- **A JPEG can be cut** (the hedge sheet came as one, 1344 x 756): it is
  saved as PNG into `sprites/` and its white is cleared like any other; the
  soft edge the compression leaves is taken with the pale rim. A PNG at the
  usual size is still better: this sheet has a quarter of the pixels.
- **A single drawing is cut without looking for lines** (`cut_objects`, a
  grid of 1 x 1). Reason: the dark upright of the shelf passed for a grid
  line. **A margin outside a sheet's frame is not a row** (`cells_of`,
  `without_margin`). Reason: the corner desk sheet has its frame inside the
  image, and the margin above and below counted as two more rows.
- **The pine tree** is a dark pointed conifer with cones and a bare trunk; it
  is not taken for `tree`, `apple_tree` or `fir_tree` at 40 pixels
  (`objects_nature.png`). **The shelf** holds boxes, jars, tins and a sack,
  and no book.

**The view of furniture** (owner, 2026-12-01, on the corner bench: "please
check the corner bench, it's shown from above, while the others are shown
from perspective. Please provide prompt to regenerate corner benches from
correct perspective.").

- The fault was the prompt, which said "seen from straight above". The flat
  benches are not in the game; `objects_long_11` was asked for again under its
  own name (`LONG_SHEET_AGAIN`; it came back right that night, 12.12), seen
  from the front and above, with a front
  face below the seats and a backrest that stands up, "not a flat floor plan,
  a tray or a picture frame", with the corner sofa and corner desk sheets as
  references.
- **Rule** (`LONG_VIEWS`; widened to the vehicles later the same evening,
  12.11): what lies FLAT on the floor (long rug, ladder on the ground,
  surfboard, air mattress, diving board, footbridge, picnic blanket, flower
  bed) is seen from above; FURNITURE AND THINGS WITH HEIGHT that stand among
  the game's furniture are seen from the front and above, with a front face.
  Changed for that reason: corner bench, corner
  desk, pool table, bathtub, trough, slide, seesaw. Of these, the corner desk
  and the trough had already come back seen from the front and above, as had
  the wagon's lying drawing; they fit.

What was still awaited after this batch (12 images of objects) is in
`docs/History.md`; it arrived the same day (12.11, 12.12; the bus and
rickshaw sheet came back flat and was superseded), and nothing is awaited
now.

### 12.10 The interface in pixels and the magnifying glass (asked for on 2026-12-01)

Owner, 2026-12-01: "let's also generate a magnifying glass ... Also please
help me generate also the UI elements, that we could add in the game, in the
same pixelated style". Asked which, she chose all four groups: buttons and
icons, marks and badges, panels and frames, the solved flourish. All six
sheets arrived and were cut on 2026-12-01 (12.12); every file of the table
below is in `assets/art/ui/`, which `pubspec.yaml` lists, and the screens are
drawn with them since that night (APP-UX-012; "In the game" below).

- **No text in any of it.** Reason: eight languages; the game writes every
  word. Two icons are the exception and say so: the digits 1 2 3 on the icon
  for numbers on the map, and the letter A on the icon for letters, which the
  game shows on its pieces in every language.
- **The conventions of the sheets that came back well**: white background,
  thin black grid, no pure white inside a drawing (light parts are cream),
  one of the five ratios, the palette of the objects (`UI_PALETTE`).

| Sheet | Ratio, grid | Files in `assets/art/ui/` |
|---|---|---|
| `ui_magnifier` | 1:1, one drawing | `magnifier.png`, 256 x 256 |
| `ui_icons_1` | 4:3, 4 x 3 | `icon_hint`, `icon_restart`, `icon_menu`, `icon_back`, `icon_close`, `icon_next`, `icon_more`, `icon_zoom_reset`, `icon_dice`, `icon_glossary`, `icon_language`, `icon_licences`: 128 x 128 each |
| `ui_icons_2` | 4:3, 3 x 2 | `icon_grid_numbers`, `icon_heads`, `icon_letters`, `icon_sound_on`, `icon_sound_off`: 128 x 128 each |
| `ui_marks` | 1:1, 3 x 3 | `mark_badge_tick`, `mark_badge_cross` (on placed pieces), `mark_check_tick`, `mark_check_cross`, `mark_check_open` (the checklist), `mark_wrong_place`, `mark_solved` (the case list), `mark_lock`, `mark_star`: 128 x 128 each |
| `ui_panels` | 4:3, 4 x 3 | `panel_card`, `panel_card_selected`, `panel_card_done`, `panel_hint`, `panel_solved`, `panel_button`, `panel_button_pressed`, `panel_tab_selected`, `panel_tab`, `panel_bar`: longer side 192, no margin; `paper.png`, 128 x 128, opaque; `panels.json` |
| `ui_solved` | 16:9, 4 x 2 | `stamp_red`, `stamp_green` (256 x 128), `burst_1` ... `burst_4` (128 x 128), `ribbon` (128 x 128) |

- **Icons and marks are 128 x 128, like every tile.** Reason: one size for
  everything the cutter makes; the game scales down. An icon is asked for as
  a bold shape with a cream fill and a dark outline, so that it reads on the
  pale paper bar and on the dark wooden bar alike, at 24 pixels; a mark must
  read at 16. Seventeen icons are on two sheets because no sheet has more
  than 16 cells (section 6).
- **The magnifying glass has an EMPTY lens, asked for in the mannequin's lime
  green.** Reason: the game lays the glass over a square so that what is
  under it shows through (a head, a wallet, a lost star, or the empty last
  square); on a white sheet an empty lens cannot be told from a white one,
  and a glass asked for as transparent comes back pale blue. The cutter finds
  the green disc, scales and moves the whole drawing so that the lens lies at
  one fixed place, and clears the green (`cut_magnifier`). One glass for
  every telling: no candy-cane or paw-print variant is asked for. Reason: one
  drawing to get right first; a variant is one more prompt later.
- **The geometry of `ui/magnifier.png`, for the game** (`MAGNIFIER`): the
  image is 256 x 256 and stands for 2 x 2 squares of the map (128 pixels to a
  square). As fractions of the image: **lens middle (0.35, 0.35), inner
  radius 0.275**; in squares: middle (0.70, 0.70), inner radius 0.55. The rim
  is asked for 0.05 of the image thick, so the glass is about 1.3 squares
  across, and the handle runs down and to the right towards the corner. So
  the head window (radius 0.47 of a square) fits inside the lens with 0.08 of
  a square to spare. To put the glass over a square of side S: draw the image
  2 S wide with its top-left corner 0.20 S to the left of and above the
  square's top-left corner (the lens middle then lies on the square's
  middle). The cutter prints the lens it measures on the tile; on the made-up
  sheet it landed at (0.352, 0.348), radius 0.273.
- **Panels are nine-slice images, and their borders are measured.** Each is
  drawn as one square with a narrow decorated border and a completely plain
  middle; the game keeps the border and stretches the middle. The cutter
  crops each to the panel with no margin, makes its longer side 192, and
  measures from each side where the plain middle begins (`border_of`: the
  middle is the colour of the centre; every line is walked inwards to the
  first four pixels of that colour; the widest, and one pixel more, is the
  border, so a corner ornament, a fold or a pin widens it).
- **`assets/art/ui/panels.json`**, written by the cutter:

  ```json
  {
   "panel_card": {"width": 192, "height": 192,
                  "left": 6, "top": 6, "right": 9, "bottom": 9},
   "paper": {"width": 128, "height": 128, "tile": true}
  }
  ```

  One entry per file, the key being the file name without `.png`. `width` and
  `height` are the image's pixels; `left`, `top`, `right`, `bottom` are the
  nine-slice insets in those pixels (the centre rectangle is what is left
  between them). `"tile": true` marks an image that is repeated, not
  stretched: `paper`. The numbers above are an example; the measured ones
  are in 12.12.
- **A panel's grid lines are looked for only near an even split**
  (`even_cells`). Reason: the dark straight borders of three panels in a
  column are a line for most of the sheet's height and passed for a grid line
  on the made-up sheet, which cut every border off.
- **The pin of the hint note is in its corner**, not in the middle of its top
  edge. Reason: the edges of a nine-slice are stretched.
- **The stamp is an empty frame** (red and green), and the game writes the
  words into it in its own font and language. **The burst is four frames**
  played once; all four are cut with one square box round the middle of
  their cells, so they lie on each other without a jump.
- **In the game** (switched in on 2026-12-01, APP-UX-012; the game's agent;
  `UiArt` in `lib/widgets/ui_art.dart` names the files):
  `paper` tiled behind the list, the case and the glossary; `panel_bar` for the
  bar at the top of every screen and the bar under the list; `panel_tab` /
  `panel_tab_selected` for the tabs of the list; `icon_back`, `icon_hint`,
  `icon_restart`, `icon_menu`, `icon_zoom_reset` in the bars at 28 px (on the dark
  wood, where the weak ones read); the menu's icons at 28 px; `mark_solved` (32
  px) and `icon_next` (20 px) at the end of a list's row; `panel_card`,
  `panel_card_selected`, `panel_card_done` for a person's card, `icon_hint` for
  its "one more statement" button (was `icon_more`, a "+", until 2026-12-01, owner), `mark_wrong_place` before "Incorrectly placed."; the `mark_check_*`
  at 20 px (at 16 the empty ring was faint on pale paper); `panel_hint` for the
  bar of a hint, a notice and the card of a lesson's step, with `icon_close` at
  28 px; `panel_button` / `panel_button_pressed` for Next, Next case and the
  random case (`icon_dice`); `icon_filter` on a list's bar and the Book page's (APP-UX-040, a
  funnel drawn by the agent on 2026-12-12 by a script in the icons' palette, 32 x 32 art
  pixels at 4 x 4, until the owner supplies one); `mark_started` at the end of a list's row of a case left half done (APP-GAM-012, an hourglass over a question mark, drawn by `tool/draw_started_icon.py` on 2026-12-13, until the owner supplies one); `mark_last` in its place for the case played last (APP-GAM-012, a magnifying glass over the same question mark, drawn by `tool/draw_last_icon.py` on 2026-12-16, until the owner supplies one); `icon_book` on a book case's bar and the menu's "Book code" (APP-UX-036, one closed book drawn the same way by `tool/draw_book_icon.py` on 2026-12-13, until the owner supplies one); `panel_solved`, `ribbon`, `stamp_green` (the words
  written over it at -14.5 degrees, measured on the image) and `burst_1` to
  `burst_4` (80 ms each, once) for the solved card; `panel_card` for the list of
  languages; `mark_badge_cross` on a wrong placed piece
  (APP-GAM-015; `mark_badge_tick` no longer shown since 2026-12-01, owner: "we should not
  show the green ticks on the characters placed"); `magnifier` for the magnifying glass (APP-GAM-016). Panels at
  a third of their pixels, nearest pixel; icons smoothed when shrunk. Not used
  yet: `stamp_red`, `mark_lock` (cases behind the purchase; no use since 2026-12-07, the game is paid once at the store and nothing is locked),
  `mark_star` (TODO 149).

### 12.11 The fourth batch of 2026-12-01, and every vehicle drawn again

Ten images, in `input/new8/`; nine are in `sprites/` and cut
(`long_pairs_7.png` to `long_pairs_9.png`, `corners.png`).

| Image | Sheet | Cut to `wide/` (each object: `.png`, `_h1`, `_v1`, `_h2`, `_v2`) | Not cut |
|---|---|---|---|
| objects sheet | `objects_long_15` | footbridge, raft | - |
| objects game sheet | `objects_long_16` | fallen_tree, volleyball_net | - |
| flower bed | `objects_long_17` | flower_bed: `.png` and ne1 ... sw2 | - |
| piano and pool | `objects_long_18` | piano, pool_table | - |
| display case | `objects_long_19` | display_case, blackboard | - |
| reeds | `objects_long_20` | reeds: `.png` and ne1 ... sw2 | - |
| bathtub, diving board | `objects_long_22` | bathtub | the four cells of the diving board: they hold a second, empty bathtub |
| slide and seesaw | `objects_long_23` | slide, seesaw | - |
| big rock | `objects_long_28` | big_rock | - |
| bus and rickshaw | (`objects_long_24`) | nothing | all seven: flat from above (the ruling below) |

No earlier file changed. The empty quarters of the flower beds and the reeds
are where their names say.

- **A ground shadow is removed in the cut** (`without_ground_shadow`). The
  four pool tables and the four bathtubs came back standing on a flat pale
  grey shadow although the prompt forbids one. A shadow is a large patch of
  cool pale grey (measured 183 to 194, 187 to 197, 192 to 202) that lies
  open to the background; pale grey closed in by an outline (a stone, a pane
  of glass, piano keys) stays. Reason for removing and not rejecting: the
  drawings are good, and the patch is 11 to 21% of each. Run over every
  earlier sheet, the rule changed no file.
- **Short for their squares, and kept**: the footbridge lying (2.1 times as
  long as thick, three squares), the piano and the blackboard lying (1.1 and
  1.2, two squares: both are things seen from the front, as wide as they are
  tall), the display case lying and the pool table standing (1.5). They read
  as what they are. Same decision as for the log pile (12.9).
- **The raft came back top-down**, like the wagon of 12.9; both were drawn
  again on the vehicle sheets below and replaced that night (12.12).
- **The diving board was asked for again** on a sheet of its own,
  `objects_long_34` (`LONG_WRONG_CELL`), and came back that night (12.12).

**Every vehicle and boat is drawn again, from the front and above** (owner,
2026-12-01, on the bus and rickshaw sheet: "The vehicles I would like to
regenerate because they are shown from different perspective (top-down) than
the other images." Asked which: "Every vehicle, boats too". Of the flat
things: "Leave the flat floor things").

- **Which**: car, tractor, bus, rickshaw, wagon, sleigh, boat, canoe,
  lifeboat, raft. Each lying across and standing, two variants. **What stays
  seen from above**: long rug, picnic blanket, ladder lying down, surfboard,
  air mattress, diving board, footbridge, flower bed, and the bed (not
  chosen).
- **The view** (`LONG_VIEWS`, `_VEHICLE`, `_BOAT`): the view of the game's
  furniture. Lying across, a vehicle shows its top from above and, below it,
  its whole near side with its wheels, front to the left; a boat shows its
  inside and, below its near rim, its near hull side, and stands on nothing
  (no water: the floor is the game's). The delivered piano and pool table
  sheet and the corner desk sheet are the references for the view;
  `objects_wide` only for what the vehicles are and their colours.
- **The standing drawing points TOWARDS the viewer**: the vehicle is turned
  so that its front is at the bottom of the cell, and shows its top and its
  front face. Reason: a windscreen with two headlights, a tractor's grille,
  the curls of a sleigh's runners and the bow of a boat are what names a
  vehicle at 40 pixels; from behind most of them are a box. It is a drawing
  of its own, not the lying one turned.
- **A vehicle a person can be on keeps a free place for a head on each of its
  squares**: the roof of the car, the bus and the rickshaw, the seat and
  bonnet of the tractor, the seats of the sleigh and the boats, the bed of
  the wagon, the top of the raft.
- **The sheets**, two vehicles to a sheet of 4 x 2 cells (16:9), each h1, v1,
  h2, v2, the most seen first: `objects_long_29` car and boat,
  `objects_long_30` tractor and sleigh, `objects_long_31` bus and canoe,
  `objects_long_32` lifeboat and wagon, `objects_long_33` raft and rickshaw
  (`LONG_VEHICLE_SHEETS`). A sheet cuts over the files in use,
  `wide/<name>.png` and the series; all five arrived that night and replaced
  the top-down drawings (12.12). The top-down bus and rickshaw of this batch
  are not cut, and `objects_long_24`, which asked for them, is asked for no
  longer (`LONG_SUPERSEDED`); the bus got its drawing from `objects_long_31`
  and `objects_long_35`.

**Asked for after this batch** (14 images; all arrived the same evening,
12.12, which has what is awaited now):

| Sheet | What |
|---|---|
| `ui_magnifier`, `ui_icons_1`, `ui_icons_2`, `ui_marks`, `ui_panels`, `ui_solved` | the interface (12.10) |
| `objects_long_11` | corner bench, second try |
| `objects_long_34` | diving board, second try |
| `objects_long_29` | car, boat: drawn again |
| `objects_long_30` | tractor, sleigh: drawn again |
| `objects_long_31` | bus, canoe: drawn again |
| `objects_long_32` | lifeboat, wagon: drawn again |
| `objects_long_33` | raft, rickshaw: drawn again |
| `objects_long_21` | surfboard, air mattress: never arrived |

### 12.12 The fifth batch of 2026-12-01: the interface, and the vehicles from the front

Fourteen images, in `input/new9/`, all copied unchanged to `sprites/` under
their sheet names and cut (`py -3 tool/cut_sheets.py`, exit 0). Every one
came with its background already transparent (not on white as asked), with
thin dark grid lines; the cutter takes that as it is. Contact sheets in
`output/shots/art_round3/` (`ui_magnifier.png`, `ui_magnifier_tile.png`,
`ui_icons.png`, `ui_marks.png`, `ui_panels.png`, `ui_paper_4x4.png`,
`ui_solved.png`, `vehicles_old_new.png`, `vehicles_40px.png`,
`new9_objects.png`; made by `ui_shots.py` and `new9_shots.py`).

| Image | Sheet | Cut to | Not cut, or kept short |
|---|---|---|---|
| magnifying glass | `ui_magnifier` | `ui/magnifier.png` | - |
| button icons sheet (4 x 3) | `ui_icons_1` | `ui/icon_` hint, restart, menu, back, close, next, more, zoom_reset, dice, glossary, language, licences | - |
| game UI button icons (3 x 2) | `ui_icons_2` | `ui/icon_` grid_numbers, heads, letters, sound_on, sound_off | - |
| UI marks | `ui_marks` | `ui/mark_` badge_tick, badge_cross, check_tick, check_cross, check_open, wrong_place, solved, lock, star | - |
| interface panels | `ui_panels` | `ui/panel_*` (ten), `ui/paper.png`, `ui/panels.json` | - |
| flourish sheet | `ui_solved` | `ui/` stamp_red, stamp_green, burst_1 ... burst_4, ribbon | - |
| corner bench | `objects_long_11` | `wide/corner_bench.png`, `corner_bench_` ne1 ... sw2 | - |
| diving board | `objects_long_34` | `wide/diving_board` .png, _h1, _v1, _h2, _v2 | - |
| large objects | `objects_long_21` | `wide/` surfboard, air_mattress: the same five each | - |
| car and boat | `objects_long_29` | `wide/` car, boat: the same five each (replaced) | - |
| tractor and sleigh | `objects_long_30` | `wide/` tractor, sleigh (replaced) | tractor lying: 1.3, asked again; replaced by `objects_long_35` |
| bus and canoe | `objects_long_31` | `wide/` bus (new), canoe (replaced) | bus lying: 1.8 of 3, asked again; replaced by `objects_long_35` |
| bus and tractor (`input/new10`) | `objects_long_35` | `wide/` bus, tractor: `.png`, `_h1`, `_h2` (replaced) | - |
| lifeboat and wagon | `objects_long_32` | `wide/` lifeboat, wagon (replaced) | - |
| vehicle drawings | `objects_long_33` | `wide/` raft (replaced), rickshaw (`.png`, `_h1` replaced; `_v1`, `_h2`, `_v2` new) | raft h2 1.4, rickshaw lying 1.3: kept |

**Replaced**: 42 files, the top-down drawings of car, boat, tractor, sleigh,
canoe, lifeboat, wagon and raft (`.png`, `_h1`, `_v1`, `_h2`, `_v2` each)
and `rickshaw.png`, `rickshaw_h1.png`. The whole of `wide/` as it was before
this batch was copied first (the session's scratchpad, `old/wide_before_new9`).
**New**: 78 files, 46 in `ui/` and 32 in `wide/` (bus, corner bench, diving
board, surfboard, air mattress: five or nine each; rickshaw `_v1`, `_h2`,
`_v2`). Every other file in `assets/art/` is byte for byte what it was
(sha1 of all 592 files before and after).

**The interface: can the game use it as it is?** Yes, every file; the notes
are for the code.

- **The magnifying glass** came with an empty lens already (no green: the
  background and the lens were removed by the tool), so the cutter takes
  the largest hole closed in by the rim as the lens (`cut_magnifier`).
  Measured on the tile: **lens middle (0.350, 0.350), inner radius 0.275**,
  exactly the documented geometry; 8 greenish pixels of 11 888 left on the
  rim, none visible. The handle runs down and to the right, as documented,
  and reaches the corner of the image. Laid over a head, a mouse and a
  wallet at 128 and 56 pixels a square (`ui_magnifier.png`): the head window
  fits inside the lens; a wallet, which fills its whole tile, runs under the
  rim at its corners, so the game should clip what it shows to the lens
  circle (or draw a thing smaller under the glass).
- **The icons**: the seventeen are the right symbols in the right cells; no
  text but 1 2 3 and A. At 24 pixels all read on the dark wooden bar; on the
  pale paper bar two are weak: `icon_zoom_reset` (four corners and four
  arrows become a speckle) and `icon_grid_numbers` (the digits are lost, a
  grid remains). Drawn at 32 or more they read. The die shows six pips on
  top, not five: no matter.
- **The marks**: the badges read at 16 pixels on pale, green and red;
  `mark_check_open` (a cream ring) is faint on the pale paper at 16;
  `mark_solved` reads as a medal at 16, its tick only from 32.
- **The panels**: insets measured by `border_of` (below). Stretched to a
  card (320 x 90), a button (200 x 44) and the hint bar (320 x 120) with the
  border drawn at a third of its pixels, none shows a stretching artefact:
  the pin and the dog-ear of the hint note stay in their corners, the four
  corner ornaments of the certificate stay whole, the tab without a bottom
  border joins what is below. `border_of` was changed for this sheet (its
  docstring says why): read strictly everywhere, the soft shading in the
  middle of the generated buttons gave borders of 83 of 192 pixels.
- **The paper tile** repeats without a visible seam (`ui_paper_4x4.png`, 4 x
  4 at 2x): the step across a tile edge is 2 to 3 of 255 against 0.4 inside;
  a faint cluster of specks where four tiles meet repeats every 128 pixels
  and is seen only when looked for.
- **The stamps** are empty tilted frames with a worn rubber-stamp edge, no
  text, 256 x 128. **The burst**: four frames of 128, centred on one point
  (centres of mass within one pixel of each other), growing outwards and
  thinning to specks in the fourth: they animate without a jump. **The
  ribbon**: a red rosette with a brass middle.

`assets/art/ui/panels.json` as written (`left`, `top`, `right`, `bottom` in
pixels of the image; every panel is 192 x 192 but `panel_card_selected`,
192 x 191):

| Panel | left | top | right | bottom |
|---|---|---|---|---|
| `panel_card` | 11 | 10 | 10 | 23 |
| `panel_card_selected` | 20 | 19 | 19 | 19 |
| `panel_card_done` | 11 | 10 | 11 | 23 |
| `panel_hint` | 32 | 44 | 41 | 6 |
| `panel_solved` | 36 | 36 | 36 | 36 |
| `panel_button` | 14 | 23 | 14 | 23 |
| `panel_button_pressed` | 10 | 14 | 10 | 27 |
| `panel_tab_selected` | 6 | 10 | 6 | 1 |
| `panel_tab` | 6 | 11 | 6 | 6 |
| `panel_bar` | 19 | 24 | 19 | 19 |
| `paper` | tile, 128 x 128 | | | |

The bottom of the cards (23) is wider than their sides: their shadow strip
lies along the bottom. The hint note's top (44) and right (41) take in its
pin and dog-ear, as intended.

**The objects** (`new9_objects.png`, `vehicles_old_new.png`,
`vehicles_40px.png`).

- **The corner bench is now seen from the front and above** (a backrest
  standing up, a front face and legs under the seats), like the corner sofa
  and the corner desk; four ways round, two variants, every empty quarter
  where its name says. On the four whose empty quarter is at the bottom
  (`se`, `sw`), 12 to 13% of that quarter is drawn on: the legs and front
  face of the arm above it, which is right for this view.
- **The diving board, surfboard and air mattress** are seen from above as
  the rule says (flat floor things); each fills its two squares, and the air
  mattress has a free place for a head on each.
- **Every vehicle now matches the furniture.** Lying and standing read as
  the same vehicle for all ten: a car, a rowing boat, a tractor, a sleigh, a
  bus, a canoe, a lifeboat, a wagon, a raft and an auto-rickshaw, lying with
  the front to the left, standing with the front towards the viewer. Seen
  at 40 pixels a square with a head on every square, all ten are still
  named. A head can sit on each square of all of them but two lying ones:
- **Short, asked again, and replaced the same evening**: the lying bus (1.8
  times as long as tall over three squares: the end squares were more than
  half bare, a head there sat on the floor beside the bus) and the lying
  tractor (1.3 over two: a third of each square bare). A vehicle a person is
  on needs a place on every square, so these two were asked for again,
  longer, on a sheet of their own, `objects_long_35` (`LONG_SHORT_AGAIN`),
  1:1, 2 x 2. It came back in `input/new10/` and is cut: the lying bus is
  now 2.5 times as long as tall (it covers 81% of its three squares' width,
  a head sits on the bus on each square), the lying tractor 1.8 (88% of its
  two). Same vehicles, colours and view as their standing drawings, which
  are kept from `objects_long_30` and `_31`. Replaced: `wide/bus.png`,
  `bus_h1`, `bus_h2`, `tractor.png`, `tractor_h1`, `tractor_h2` (the short
  ones copied first to the scratchpad, `old/wide_before_new10`); no other
  file changed. Contact sheet: `bus_tractor_old_new.png`
  (`new10_shots.py`). **The grid of this sheet is read near an even split**
  (`even_cells`, spec `short`). Reason: the dark roof and sill lines of two
  long buses side by side run across the whole sheet and passed for grid
  lines ("2 x 4 cells"). **Short and kept, not asked
  again**: the raft `h2` (1.4) and the lying rickshaw (1.3), which still
  read and carry a head on each square, and the rickshaw is in no area of
  the plan. Same decision as for the piano and blackboard (12.11).

**Still awaited after this batch: nothing.** Every image that had a prompt
was in `sprites/` and cut. Since 12.13 the six sheets of the places that wait
are asked for. The sound effects (`all_sfx_prompts.txt`) are a separate list.

### 12.13 The sixteen waiting places (2026-12-01)

The sixteen places of `lib/data/more_settings.dart` (office, police, arena,
flats, paris, flowers, festival, desert, jungle, cairo, india, london,
wintertown, wintercity, ski, frozenlake) had every one-square object and floor
drawn, but not what the other places got that day: objects of several squares
in every room (they had 0 to 2 per whole place) and the room audit. The
owner's ruling, asked how to proceed: "Prepare them, add later: run the room
audit and plan their multi-square objects now, give you the prompts for the
drawings they need, and add them to the packs once those drawings arrive (one
pack remake)." Reason: one pack remake instead of two, and no place reaches a
player before its drawings.

- **The audit**: `output/room_audit_waiting_2026-12-01.md` (for the owner:
  ten questions, each with a recommendation) and `.json` (the schema of the
  approved audit, plus `rename`). Same rules as the first audit: GEN-048
  musts, at least three objects of several squares and two of one square per
  room, something to be on but in a store room. 112 rooms; 35 fixed under the
  ruling, all gain long objects; four names proposed for change (Flat 1 and
  Flat 2 to Living Room and Bedroom, Lamp Shop to Pottery Shop, Fir Forest to
  Pine Forest). The most kinds in one place is 32 of 36 (Music Festival).
- **The plan of objects of several squares**: `WAITING_LONG` in
  `tool/write_sprite_prompts.py`, written to the key `waiting` of
  `output/prompts/long_objects_plan.json` (the keys `objects` and `areas`
  stay the places in the packs). Checked on every run against
  `more_settings.dart` (`check_waiting`: same areas, nothing an area lists
  today lost, at least three per area, the shapes of the data). Existing long
  objects first; the most used are the long bench (46 rooms), the corner
  bench (26), the counter and the long rug (23).
- **New objects, one square** (`WAITING_ONE`, all block): basket (7 rooms;
  it replaces Santa's toy sack in a market and a shed), waterfall, clock, ski
  lift (each what a named room must show, each a landmark).
- **New objects of several squares** (`WAITING_OBJECTS`, all seen from the
  front and above, 12.11): long desk (two, blocks, 11 rooms), planter (two,
  blocks, 10), barrier (three, blocks, 9), steps (three, on it, 3), fallen
  pillar (three, on it, 2), bamboo (two, blocks, 3), ski rack (two, blocks,
  3), tram (three, on it, a vehicle drawn like the bus, 1).
- **Drawn again if the owner agrees** (Q1 of the audit): the stall, as a
  plain market stall; today it is a Christmas stall with presents and stands
  in four everyday markets of these places.

The sheets, in the order of `all_prompts.txt` (`WAITING_ORDER`), the most
useful first. Same conventions as 12.6 to 12.12: one image per prompt, square
cells in a plain grid, lying and standing drawings, two variants, only the
five ratios, references named above each prompt.

| Sheet | Grid, ratio | Cells cut to | Attach |
|---|---|---|---|
| `objects_long_36` | 4 x 2, 16:9 | `wide/long_desk_` h1, v1, h2, v2; `planter_` the same | objects_long_18, _13, _17 |
| `objects_long_37` | 4 x 2, 16:9 | `wide/barrier_` ...; `steps_` ... | objects_long_18, _13, _2 |
| `objects_waiting` | 2 x 2, 1:1 | `objects/basket`, `waterfall`, `clock`, `ski_lift` | objects_outdoor, places_objects_2 |
| `objects_stall` | one drawing, 1:1 | `objects/stall.png` (over the Christmas one) | christmas_objects |
| `objects_long_38` | 4 x 2, 16:9 | `wide/tram_` ...; `fallen_pillar_` ... | objects_long_18, _13, _31, places_objects_2 |
| `objects_long_39` | 4 x 2, 16:9 | `wide/bamboo_` ...; `ski_rack_` ... | objects_long_18, _13 |

The first drawing of each new long object is also saved as `wide/<name>.png`,
as for every new object (`cut_long_sheet`). The one-square sheet is 2 x 2 and
not 4 x 2 because it holds four objects (as `objects_nature` was sized by its
count). The stall is on a sheet of its own so that it can be skipped if the
answer to Q1 is no. `tool/cut_sheets.py` cuts all six (a sheet not in
`sprites/` is skipped); run on 2026-12-01 with none of them delivered it
exited 0 and every file in `assets/` was byte for byte what it was (sha1 of
all 625 files before and after).

Nothing in `lib/` changes until the drawings are in. What the pack remake
must do then is listed at the end of the audit.

### 12.14 Second variants, the service desk and the bookshelf (2026-12-01)

**The owner's rulings.** On variety: "when having multiple objects of the
same kind in the same room, it is preferred to use both variants of that
object for more visual variety"; asked about the objects of one square:
"generate drawings of the one-square objects". On problems 21 and 23 of the
same day: the `counter` is drawn as a kitchen counter (cake, coffee) and the
`shelf` as a pantry shelf (jars, tins), so both look wrong in banks, post
offices, libraries and halls; another agent takes them out of those rooms
now, with "new drawings later". Reason for both: a room with two chairs
looked copied, and a bank counter with a cake on it reads wrong.

**The naming rule (for the app).** Variant 1 of a one-square object stays
`assets/art/objects/<name>.png`; variant 2 is
`assets/art/objects/<name>_2.png`, the name with its spaces as underscores
(`pine_tree_2.png`, `hay_bale_2.png`). Every one-square object of the packs
gets one: 54 objects, every `KindSpec` of `lib/data/settings.dart` and
`christmas.dart` without a shape of several squares (door and window are not
objects). A variant is the same kind of thing at the same size, view,
footprint and pose, in other colours and with one or two other details; each
look is written in `VARIANTS` of `tool/sprite_prompts_variants.py`, from the
drawing in use (looked at on 2026-12-01). Until a variant arrives the game
has only variant 1, so the app must fall back to `<name>.png` when
`<name>_2.png` is missing.

**The bookshelf** (new, one square, blocks): a LOW shelf of books, unlike
the two-square `bookcase` and the `shelf` of stores. Files
`objects/bookshelf.png` and `objects/bookshelf_2.png`. Meant for the
Library, the Hall, the Classroom and a Study. **The service desk** (new,
two squares, blocks): a bank, post office or shop counter with a till, a
bell, a ledger and parcels, no food. Files `wide/service_desk_h1.png`,
`_v1`, `_h2`, `_v2` and `wide/service_desk.png` (the first drawing), as
every long object (12.6). Meant for the Bank, the Post Office, the Mail Room
and the tills of the Shop and the Gift Shop; it is in the plan
(`long_objects_plan.json`, those five areas, `SERVICE_ROOMS`). `lib/data/`
is changed to use both when the drawings arrive, not before.

**The sheets**, first in `all_prompts.txt` and in this order (the variant
sheets by the most used object on each, counted in the cases of the packs on
2026-12-01: shelf 538 squares, pine tree 478, hay bale 434, crate 425, sack
337, rug 281, duck 88). All one image per prompt, white background, thin
black grid, and each with the sheets that hold variant 1 attached:

| Sheet | Grid, ratio | Cells | Attach |
|---|---|---|---|
| `objects_long_40` | 2 x 2, 1:1 | service desk h1, v1, h2, v2 | objects_long_18, _13, _3 |
| `objects_variants_1` | 4 x 2, 16:9 | bookshelf, bookshelf_2, chair, table, shelf, stool, armchair, desk | objects_indoor, objects_sit, objects_shelf, christmas_objects |
| `objects_variants_2` | 4 x 2, 16:9 | pine tree, tree, plant, flower bush, bush, apple tree, fir tree, palm | objects_nature, objects_outdoor, objects_indoor, christmas_objects |
| `objects_variants_3` | 4 x 2, 16:9 | rock, hay bale, ice hole, campfire, fountain, lamp, postbox, the last cell empty (the dune moved to `objects_dune`, 12.15) | objects_outdoor, objects_sit, christmas_objects, places_objects_2 |
| `objects_variants_4` | 4 x 2, 16:9 | crate, barrel, bin, paint pot, suitcase, trunk, vase, statue | objects_indoor, objects_nature |
| `objects_variants_5` | 4 x 2, 16:9 | sack, sledge, stall, lantern, stove, workbench, fireplace, the last cell empty (the snow pile moved to `objects_snow_pile`, 12.15) | christmas_objects |
| `objects_variants_6` | 4 x 2, 16:9 | rug, bench, seat, log, tent, mat, towel, sunbed | objects_sit |
| `objects_variants_7` | 4 x 2, 16:9 | cow, pig, duck, skeleton, swim ring, beach ball, swing, umbrella | objects_outdoor, objects_nature, objects_indoor, objects_sit |

`tool/cut_sheets.py` cuts a variant sheet like every one-square sheet
(cropped to the drawing, fitted into 128 x 128) to `objects/<name>_2.png`,
and the bookshelf to its own two files; it writes no file that exists
today. No second variant shows a thing a Christmas case is about (present,
star, stocking, toy train...), so that it is never taken for the lost thing.
The objects of the sixteen waiting places do not get variants yet: they are
in no pack (cheap to add later as one more sheet).

**What came back the same evening (input/new12).** Two of the sheets of
12.13: `objects_long_36` (long desk, planter) and `objects_long_37`
(barrier, steps), both transparent with a grid. In `sprites/` and cut,
contact sheet `output/shots/art_round3/new12_contact.png`:

- long desk, planter, barrier: all twelve drawings ACCEPTED (front and
  above, both variants, standing drawings the same object turned) and cut
  to `wide/<name>_h1 ... _v2.png` and `wide/<name>.png`. These sheets carried
  stray specks of grid line in the cell corners and a near-white fringe;
  the cutter drops both for the sheets from 12.13 on (`without_specks`),
  and only for those, so no older asset changes.
- steps: NOT cut (`NOT_CUT` in `sprite_prompts_variants.py`): the flight
  came back as a deep block 1.8 times as long as wide, not 3, so over three
  squares it would fill less than two. Asked again on `objects_long_41`
  (2 x 2, 1:1, attach objects_long_37, _18, _13), longer and shallower, with
  the reason in its heading.

Run on 2026-12-01: both scripts exit 0, and every file of `assets/` and the
launcher icons that existed before is byte for byte what it was; the only
new files are those of the long desk, the planter and the barrier.

### 12.15 The dune and the snow pile drawn again (problem 28, 2026-12-01)

**What was wrong** (`input/problem28.jpeg`, `problem29.jpeg`): the `dune`
blocks (`sit: false` in `lib/data/settings.dart`), but its drawing, a low
mound of pale sand with tufts of beach grass, stands on the pale sand floor of
the Dunes and reads as more sand a piece can be put on. **The owner's
ruling**: "Redraw as a dune with cacti". Same object, still blocks, the packs
do not change; the drawing gets two or three SMALL cacti on a taller, darker-
outlined sand mound, so that it reads as "not here". Reason: the one rule
the player reads off a drawing is "low, flat and light: on it; tall, solid
and dark: beside it" (section 4), and the old dune broke it.

- **One sheet, both variants**: `objects_dune`, 2 x 1 at 16:9 (a supported
  ratio; each cell a little taller than wide), FIRST in `all_prompts.txt`.
  Attach `objects_nature` (the old dune), `objects_outdoor` and
  `places_objects_2` (the game's own tall cactus, which the dune must not be
  taken for: the mound is the main shape, the cacti no taller than half of
  it). Prompt: `REDRAWS` and `redraw_prompt` in
  `tool/sprite_prompts_variants.py`.
- **The snow pile, the same night.** The look at the other blockers (below)
  found the dune's fault in the snow pile; the owner: "Yes, redraw". Sheet
  `objects_snow_pile`, 2 x 1 at 16:9, SECOND in `all_prompts.txt`: a tall
  packed heap with a dark blue-grey outline and a darker shaded side, a
  snow shovel stuck in its top (variant 1), a bare branch, stones and two
  snowballs (variant 2). Never a snowman (no face, hat, carrot or stacked
  balls). Reason: Frosty the snowman is one of the Christmas cast. Attach
  `christmas_objects`, `christmas_terrain`, `christmas_people`.
- **Cut to** `objects/<name>.png` (over the one cut from `objects_nature` or
  `christmas_objects`) and `objects/<name>_2.png` (`cut_redraw` in
  `tool/cut_sheets.py`, run after both). Before the first cut writes over
  it, the cutter copies the old drawing to `output/old/<name>_before.png`;
  both copies (`dune_before.png`, `snow_pile_before.png`) were also made on
  2026-12-01.
- **The snow pile's cell on `objects_variants_5` is left empty** too.
- **The dune's cell on `objects_variants_3` is left EMPTY** (the prompt says
  so; the cutter skips it), so that its second variant is not drawn twice.
  Reason: the variant asked there was the old look in other colours.
- **Other one-square objects that block**, looked at the same night for the
  same fault: the **snow pile** (Christmas, and three waiting places) had the
  dune's fault: a low pale heap on a pale snow floor (drawn again, above).
  The **ice hole** is flat but open water
  reads as "not here". The duck, beach ball, paint pot, campfire, rock,
  bushes, trees and furniture that block are tall or solid and read as
  blockers. Every flat floor thing (rug, mat, towel, swim ring, log, hay
  bale) is one a piece can be on, as drawn.

Run on 2026-12-01 with none of these sheets delivered (12.15, 12.16): both
scripts exit 0 and every file of `assets/`, `sprites/` and the launcher
icons is byte for byte what it was (sha1 of 818 files before and after).

### 12.16 Ornaments for Christmas mode and cat mode (2026-12-01)

**Asked**: "update the theme for Christmas mode and for cat mode. We should
change the background / border colours and add some kind of ornaments". The
investigation, with the three ways and their costs, is
`output/progress/theme_investigation_2026-12-01.md`. **The owner's choices,
2026-12-01**:

- **Approach (c)**: colours plus a few ornament sprites laid OVER the drawn
  interface of 12.10, not a second interface. Reason: both halves of the
  request (colours and ornaments) for two images, and one kit to keep.
- **Christmas**: snowy pale-blue paper; holly and snow on the wooden top bar;
  fairy lights. **Cats**: cream paper with faint paw prints, a ginger accent,
  a cat peeking over a corner. **Detective**: unchanged.
- **Where**: the top bar and the top corners of the hint note and of the
  solved card; never over the grid, a statement or a button. **Still**: no
  animation.
- **No yarn** (a ball of wool is a cat find), and **the grid's border and
  crosses do not change with the mode** (they stay dark for reading).
- **No ornament shows a thing a case is about**: the ten Christmas lost
  things; a mouse, kitten, fish or ball of wool. Reason: the player looks
  for the find on the screen.

**The sheets**, fourth and fifth in `all_prompts.txt` (third and fourth until
the kitchen worktop of 12.18 went before them on 2026-12-02), after the dune,
the snow pile and the worktop; prompts in `tool/sprite_prompts_ornaments.py`:

| Sheet | Grid, ratio | Cells | Attach |
|---|---|---|---|
| `ui_ornaments_christmas` | 4 x 2, 16:9 | holly_left, holly_right, snow_cap (strip), lights (strip), snow_left, snow_right, holly_sprig, paper | ui_panels, ui_icons_1 |
| `ui_ornaments_cats` | 4 x 2, 16:9 | peek_left, peek_right, peek_bar, paw, paws_corner, paw_trail (strip), tail_left, paper | ui_panels, cats |

**Cut** (`cut_ornaments` in `tool/cut_sheets.py`) to
`assets/art/ui/ornaments/<mode>/<name>.png`, `<mode>` the mode's name in
`lib/engine/story.dart` (`christmas`, `cat`), with `ornaments.json` beside
them (width, height; for a strip its nine-slice insets; `"tile": true` for
the paper). A **piece** is cropped to its drawing, longer side 128, not
centred in a box, so a corner piece's corner is the image's corner. A
**strip** (snow on the bar, the lights, the trail of paws) is cropped,
longer side 384; its ends, a quarter of its width each, are kept and its
middle stretched (to be checked by eye when it arrives). The **paper** is
cut as `ui/paper.png` is: inside its edge, 128 x 128, opaque. Corners are
drawn for the left and the right separately and never mirrored. Reason: the
light comes from the top left.

**The mode looks are built** (APP-UX-015, `lib/theme/mode_look.dart`): a
`ModeLook` per mode (paper, ink, accent) and an ornament layer that takes no
touches, which shows a piece once its file and its line in `ornaments.json`
exist. Since the peeking cats of 12.21 were cut (2026-12-02), cat mode shows
`peek_bar` on the bar and `peek_left` and `peek_right` on the hint note; the
trail of paws is cut but no slot of `mode_look.dart` names it yet. (Until
2026-12-02 this paragraph said the code waited for the drawings; the code was
built on 2026-12-01 once the Christmas sheet was cut.)

### 12.17 Which end is fixed: connection points of the long objects (2026-12-01)

**Asked** (owner, `input/problem33.jpeg`, of a diving board whose bolted plate stood in
the middle of the pool): "that thing to jump in the pool must be drawn upside down if the
connection point is not on the pool edge. It makes no sense, or just not draw it at all.
Please determine connection points for the kind of objects and make sure they make sense."

**Every multi-square drawing was looked at** (`wide/<name>_h1/_h2/_v1/_v2`). An object has
a **fixed end** only where the wrong end reads as nonsense; the list is kept short on
purpose, since each entry constrains where the generator may put it (GEN-050).

| Kind | Fixed end | In the drawings | Why |
|---|---|---|---|
| diving board | **Yes**: the bolted plate | left end (h), top end (v) | A plate bolted to open water, or a board bridging the pool with nothing to dive into, makes no sense. |
| bed | no | headboard left (h), top (v) | Usually against a wall, but a bed out in a room (hotel, hospital) reads fine. Its v drawing is a front view of the headboard: mirrored it would stand on its head, so it could not be turned anyway. Since 2026-12-02 its h drawings turn the headboard to the nearer wall (12.23, APP-UX-016); that moves no end, so it is not a fixed end. |
| sofa, long sofa, corner sofa, piano, wardrobe, bookcase, blackboard, clothes rack, display case | no, they face a side | front views, back to the top (h) or to the left (v) | A piece of furniture out in a room is ordinary, so it fixes nothing for the generator. Since 2026-12-02 the sofa, long sofa and piano lying down turn their back to the nearer wall (12.23, APP-UX-016). |
| bathtub | no | taps left (h), top (v) | A claw-foot tub stands free. Since 2026-12-02 its taps turn to the nearer wall when it lies across (12.23). |
| slide, seesaw, volleyball net, ladder, footbridge, long bench, long table, counter, kitchen worktop (12.18), kitchen corner counter, corner desk, long rug, picnic blanket, air mattress, pool table, trough, log pile, fallen tree, big rock, hedge, fence, flower bed, reeds | no | symmetric, or free-standing | Stands anywhere in its area. A footbridge would ideally span from bank to bank, but its areas are not water and bank, so there is nothing to check. |
| boat, canoe, lifeboat, raft, surfboard, car, bus, tractor, wagon, rickshaw, sleigh, barrier, planter, long desk | no | bow or front at one end | A vehicle or a boat points either way; nothing fixes it. |

**The rule** (GEN-050): the fixed end is the end square whose square beyond, along the
object's length, is outside its area (another area or off the grid); the free end's square
beyond is in the area. The generator lays a diving board only where exactly one end is
fixed, `checkShipped` refuses any other, and the game draws the plate on that end: every
board drawing has it first (left or top), so when the fixed end is the bottom or right one
the drawing is **mirrored along its length** (`lib/widgets/anchors.dart`, `Art.long`).

**Why a mirror and not a half turn**: a mirror keeps the light from the left (a board
lying down) or from the top (a board lying across); a half turn would put it bottom right.
The board is flat and evenly lit, and the mirrored drawings were checked by eye on
2026-12-01: plate and bolts are symmetric and read as the same board. So **no new drawing
is needed**. Unlike the corner ornaments of 12.16, which are never mirrored because their
shading shows, this mirror leaves the light looking the same.

### 12.18 The kitchen worktop (2026-12-02)

**What was wrong**: the `counter` (two squares, blocks; `wide/counter_h1.png`) is
drawn with a brass cash register, jars, scales and a bread board, and its second
variant with a cake stand and a coffee machine: a shop or cafe counter. It stood in
the home Kitchens and in the ship's Galley, where a till reads wrong. **The owner's
ruling, 2026-12-02**: the counter is taken out of those rooms now (another agent,
in `lib/data/`), and "a prompt for a plain kitchen worktop (hob, chopping board, no
till); when drawn, kitchens get it". Reason: a kitchen is a place to cook; a till
says "shop".

- **The object**: `kitchen worktop`, two squares in a line, blocks, seen from the
  front and above like the other long objects. On its top a small hob of two
  rings, a chopping board with vegetables and a knife, a kettle and a pot of
  wooden spoons; NO till, scales, shop goods, cake or coffee machine, and no sink
  (the sink is the kitchen corner counter's, so that the two are told apart).
- **It matches the kitchen corner counter** (`objects_long_7`, `wide/kitchen_corner_counter_*`),
  which stands in the same kitchens: the same depth of top, wooden upstand along
  the back and cupboard front with knobs. Variant 1 has the colours of the first
  kitchen corner counter (grey stone top on dark wood), variant 2 those of the second
  (cream top on a dark-red cabinet). Reason: the two stand side by side in one
  room and must read as one set of cupboards.
- **The sheet**: `objects_long_42`, 2 x 2 at 1:1 (h1, v1, h2, v2), like the
  service desk's (12.14). Attach `objects_long_7` (match it),
  `objects_long_18` and `objects_long_13` (the view) and `objects_long_3` (the
  shop counter it must NOT look like). Third in `all_prompts.txt`, after the dune
  and the snow pile and before the ornaments of 12.16. Prompt: `KITCHEN_WORKTOP`
  and `WORKTOP_REFERENCE` in `tool/sprite_prompts_variants.py`.
- **Cut** by `cut_long_sheet` (no new cutter code; the sheet is marked `service`
  so that stray specks and the white fringe are dropped, 12.14) to
  `wide/kitchen_worktop_h1.png`, `_v1`, `_h2`, `_v2` and `wide/kitchen_worktop.png`
  (the first drawing).
- **The plan** (`long_objects_plan.json`): the worktop is added to every Kitchen
  of `settings.dart` and `christmas.dart` (home, camp, hotel, cabin) and to the
  ship's Galley (`WORKTOP_ROOMS`; the script stops if a Kitchen is added to the
  data and not to that list). `LONG_ADD` no longer adds the `counter` to a
  Kitchen (camp, hotel, cabin). `lib/data/` gets the worktop when the drawings
  arrive, not before. Not changed: the counter of the cafes, bars, the Canteen,
  the cabin's Pantry and the shops, and the plans of the sixteen waiting places
  (the office Kitchen there listed `counter`; later the same day
  `more_settings.dart` gave it the worktop and the shops the service desk,
  and `WAITING_LONG` follows, 12.19).

Run on 2026-12-02 with the sheet not delivered: both scripts exit 0 and every
file of `assets/`, `sprites/` and the launcher icons is byte for byte what it was.
The sheet arrived the same morning (12.19) and is cut.

### 12.19 The batch of 2026-12-02 (input/new13)

**What came**: eighteen images, every prompt of `all_prompts.txt`, under tool
names; each was matched to its sheet by looking, every cell checked against
its prompt. Accepted sheets were copied to `sprites/<sheet>.png` and cut;
contact sheets are in `output/shots/art_round4/new13_*.png`.

| Sheet | Verdict |
|---|---|
| `objects_dune`, `objects_snow_pile` | Accepted, both variants: tall, dark-outlined, plainly not ground. Dune 2's saguaros are taller than the half-mound asked, still read as a dune. Over the old ones (`output/old/<name>_before.png`). |
| `objects_long_42` kitchen worktop | Accepted, all four; matches the kitchen corner counter (contact sheet, last row). |
| `ui_ornaments_christmas` | Accepted, all eight. The snow cap carries its own short wooden beam: to be checked on the bar. |
| `ui_ornaments_cats` | paw, paws_corner, tail_left, paper accepted (the lone `paw` was never placed by `lib/theme/mode_look.dart` and was deleted on 2026-12-13, stage 5; its entry in `ornaments.json` stays, unused). **Not cut**: the three peeking cats (each drawn onto a black line of its own, a card's edge or the bar, running into the grid lines) and the paw trail (its first print cut in half by the grid line). Asked again: `ui_ornaments_cats_2`, 2 x 2. |
| `objects_long_40` service desk | Standing v1, v2 accepted. **Lying not cut**: a deep block seen at a slant with a side face, 1.5 and 1.4 times as long as deep; the furniture is seen square from the front. Asked again: `objects_long_43`, 2 x 1. |
| `objects_variants_1` to `_7` | All 54 drawings accepted (bookshelf and 52 second variants; the dune's and snow pile's cells empty as asked). |
| `objects_waiting` | Accepted: basket, waterfall, clock, ski lift. |
| `objects_stall` | Accepted (generating it was the answer to Q1 of the room audit): `objects/stall.png` is now a plain market stall; the old one is `output/old/stall_before.png`. Its variant 2 (`stall_2.png`) is the Christmas stall with a green awning. |
| `objects_long_38` tram, fallen pillar | Pillar all four accepted; tram standing accepted. **Tram lying not cut**: with its pantograph up it is 1.7 times as long as tall, not 3. Asked again: `objects_long_44`, 2 x 1. The files `wide/tram_h1.png`, `tram_h2.png`, `tram.png` of the first cut that morning stayed on disk (no file is deleted while tests run) but were refused; deleted on 2026-12-13 with `tram_v1`, `tram_v2` (stage 5: no place has a tram, `test/assets_used_test.dart`). |
| `objects_long_39` bamboo, ski rack | Accepted, all eight. The sheet's two inner grid lines were drawn in the top row only; they were moved to a column empty in both rows and drawn full height before cutting (`sprites/` copy only). |
| `objects_long_41` steps (second try) | **Rejected**: standing flights twice as tall as wide, not three times; every drawing runs into the grid lines; the lying flight reads as a bench between two posts. Asked a third time. |

**Cutter changes** (reasons in the code): every file under `assets/` is written
to a temporary file and renamed over the old one (other agents' tests read the
assets while the cutter runs; `tool/cut_sheets_extra.py`); a sheet can take its
cells from an even split (`even`, the worktop: its standing outlines passed for
grid lines) or demand lines the full height (`share`, `objects_long_38`: the
standing tram and pillar did the same); ornaments have `NOT_CUT`, a sheet of
second tries of another grid (`GRID`) and an `ornaments.json` that is merged.

**Still outstanding** after this batch: `ui_ornaments_cats_2`,
`objects_long_41` (steps, third try), `objects_long_43` (service desk
lying), `objects_long_44` (tram lying); then the sheets of 12.20. (All but
the tram arrived in input/new14 and are cut: 12.21.)

### 12.20 New objects for the rooms left thin (2026-12-02)

**Why**: the generator agent took every misfit out of the rooms of the packs
(`output/progress/gen_misfits_2026-12-02.md`); eleven rooms were left below the
minimum of kinds (three more wait for the service desk lying, 12.19). **The
owner's ruling**: "New drawings, allow fewer meanwhile": the rooms stay thin
for now and get these when they are drawn (`lib/data/` then).

| Object | Squares | On it? | Rooms | Sheet |
|---|---|---|---|---|
| cargo pallet (sacks and crates on a pallet) | 2 | blocks | ship Hold | `objects_long_45` |
| cargo net (cargo under a rope net) | 3 | blocks | ship Hold | `objects_long_45` |
| haystack (loose, low, flat-topped) | 2 | **a person can be on it** | stable Hay Loft | `objects_long_46` |
| tool bench (garage bench, vice, pegboard) | 2 | blocks | home Garage | `objects_long_46` |
| work table (a toymaker's table, no food) | 2 | blocks | workshop Toy Bench, Paint Room | `objects_long_47` |
| drying rack (painted toys drying) | 2 | blocks | workshop Paint Room | `objects_long_47` |
| coal heap (coal in an iron bunker) | 2 | blocks | train Engine | `objects_long_48` |
| stalagmites | 2 | blocks | forest Cave | `objects_long_48` |
| rock pool | 2 | blocks | beach Rocks | `objects_long_49` |
| beach grass (on a sand ridge) | 2 | blocks | beach Dunes | `objects_long_49` |
| lane rope (fat floats, from straight above) | 3 | blocks | hotel Pool | `objects_long_50` (2 x 2) |
| ball basket (a wheeled basket of balls) | 1 | blocks | school Gym | `objects_ball_basket` (2 x 1) |

**Sizes**, from the drawings round them: two squares for what is as big as a bed
or a long table; three for what runs the length of a room (as the long rug and
the fence); one square for the ball basket, beside the gym mat. Everything
blocks but the haystack, which is low and flat like the hay bale a person can
be on. Each long object is drawn lying and standing in two variants (h1, v1,
h2, v2), two objects to a 4 x 2 sheet at 16:9, in the view of the furniture
(front and above; the lane rope from straight above, as a thing floating
flat). Each sheet attaches `objects_long_18` and `objects_long_13` for the view
and one sheet with the object it must match or must not look like (the log
pile, the big rock, the long table, the Christmas workbench, the dune...).

**Cut**: the long sheets by `cut_long_sheet` like the service desk's (stray
specks and white fringe cleared) to `wide/<name>_h1 ... _v2.png` and
`wide/<name>.png`; the ball basket like the dune to `objects/ball_basket.png`
and `ball_basket_2.png`. Prompts and plan: `tool/sprite_prompts_rooms.py`.

**The plan** (`long_objects_plan.json`) adds each object to its rooms, and a
key `one_square` names the ball basket's room. The same day the plan stopped
adding back what the generator removed as misfits (the ladder of the Cave and
the Deck, the long table of the Bridge, Classroom, Toy Bench and Paint Room,
the log pile of the Hold, the ladder of the Paint Room).

**In `all_prompts.txt`**: after the four second tries of 12.19, in the order of
the rooms that need them most (the Hold and the Hay Loft have one kind).
Run on 2026-12-02 with none delivered: both scripts exit 0 and no file of
`assets/`, `sprites/` or the launcher icons changed.

### 12.21 The batch of 2026-12-02 evening (input/new14)

**What came**: eleven images, every prompt of `all_prompts.txt` of that
afternoon, under tool names; each was matched to its sheet by looking, every
cell looked at on a light checker and measured by the cutter (a dry run into
a scratch folder first). Accepted sheets were copied to `sprites/<sheet>.png`
(written to a temporary name and renamed) and cut; contact sheets are in
`output/shots/art_round5/` (`new14_long_accepted.png`, `new14_long_partial.png`,
`new14_ball_basket.png`, `new14_ornaments_cat.png`, `_pieces.png`; the script
that makes them is beside them). Ratios are the cutter's, long side over short.

| Sheet | Verdict |
|---|---|
| `ui_ornaments_cats_2` | Accepted, all four. The cats carry no line of their own now; on a mock card the corner cats sit with a paw on each edge. The left cat's face is a little crowded. The trail's six prints are whole (no dark outline, as paw marks). Cut to `peek_left`, `peek_right`, `peek_bar` (128 x 62), `paw_trail` (a strip, 384 wide) in `ui/ornaments/cat/`, merged into `ornaments.json`; the trail refused in 12.19 is replaced (old copy `output/old/paw_trail_before.png`). |
| `objects_long_41` steps (third try) | Accepted, all four: lying 2.9 and 2.5, standing 2.4 and 2.4 (three asked; the cutter's floor is 2.25). The lying flight has stepped side walls and no posts; at 40 pixels it reads as steps, a little like a long seat. Cut with an even split (`even`): the side walls of the standing flights ran down the whole sheet and passed for grid lines. |
| `objects_long_43` service desk lying | Accepted, both: square to the camera, 2.2 and 2.1. The image tool drew each counter TWICE in its cell, one above the other; the lower ones were cleared in the `sprites/` copy only (`even` split). The service desk is now drawn in all four ways, with `wide/service_desk.png`. |
| `objects_long_44` tram lying (second try) | **Rejected**: each tram at a slant, running up to the right, pantograph up, two poles and overhead wires running into the grid lines, rails under it; 1.5 times as long as tall, not 3. Not in `sprites/`; asked a third time (the tram's look no longer asks for a pole on its roof). The refused `wide/tram_h1.png`, `tram_h2.png`, `tram.png` of 12.19 were deleted on 2026-12-13. |
| `objects_long_45` cargo pallet, cargo net | Accepted, all eight (pallet 1.8 / 2.1, net 2.8 / 2.6). |
| `objects_long_46` haystack, tool bench | Haystack accepted, all four (1.7 lying, 1.5 standing: short but soft at the ends; low, light, flat-topped, a person reads as standing on it). Tool bench standing accepted (1.9); **lying not cut**: a front view of the bench with legs and pegboard, 1.1. |
| `objects_long_47` work table, drying rack | Work table accepted, all four (1.6 / 2.0; tools and toys, no food). Drying rack standing accepted (1.9); **lying not cut**: a front view of a tall rack, 1.2, a bookcase of toys. Its variant 1 has small red paint drips; the second try asks for no red. |
| `objects_long_48` coal heap, stalagmites | Standing accepted (coal 1.65 / 1.6, stalagmites 1.6 / 1.7). **Lying not cut**: front views of tall things, 1.2 to 1.4. |
| `objects_long_49` rock pool, beach grass | Accepted, all eight (pool 1.6 / 1.8, grass 1.9 / 2.1). The grass's sand has no dark outline; the grass is the shape and has one. |
| `objects_long_50` lane rope | Accepted, all four: 5.3 long, about half a square thick once fitted (the prompt asked a third); seven floats lying, nine (v1) and seven (v2) standing. |
| `objects_ball_basket` | Accepted, both: a wheeled wire basket seen from a corner, like the crate and the washer; cut with an even split (`cut_objects(even=True)`: the wire passed for grid lines). |

**Cutter changes**: the sheets of 12.20 take their lines at `share` 0.8 (the
outlines of a pallet base, a table top and a bunker rim lined up across a row
at the usual half); `objects_long_41` and `_43` are cut on an even split; a
lying drawing refused here is in `sprite_prompts_rooms.NOT_CUT`, merged into
the list the cutter reads. Both scripts exit 0; no tracked file of `assets/`
changed but `ui/ornaments/cat/paw_trail.png` and `ornaments.json`.

**Now fully drawn** (all of h1, v1, h2, v2 and the base file, or both
one-square variants): service desk, steps, cargo pallet, cargo net,
haystack, work table, rock pool, beach grass, lane rope, ball basket.
**Standing only**: tool bench, drying rack, coal heap, stalagmites (asked
again lying on `objects_long_51`), tram (`objects_long_44`, third try).

### 12.22 The long bench, a reception desk and the standing fence (2026-12-02)

**Asked** (owner, 2026-12-02, through the coordinator): "Redraw" the LONG
BENCH: people can stand on it, but its upright drawing reads as a long table
(which blocks) and its second drawing is the green iron park bench (wrong
indoors). A new indoor wooden bench, lying and standing, two variants, both
fit for indoors, cut over `wide/long_bench_*` with the old files kept. A HOTEL
RECEPTION DESK (the hotel uses the school pupil's desk): two squares, blocks,
a polished counter with a bell, a guest book, keys, a small lamp. And the
upright FENCE reads as a row of poles (posts with a grey strip): a second try
of the standing fence with its pickets seen. All three after the second tries.

| Sheet | Grid | What | Cut to |
|---|---|---|---|
| `objects_long_52` | 2 x 2, 1:1 | long bench: low backrest, seat planks, short legs; honey wood; dark walnut with a red cushion | over `wide/long_bench_h1 ... _v2` and `long_bench.png` (spec `replace`) |
| `objects_long_53` | 2 x 2, 1:1 | reception desk: bell, guest book, lamp, keys on a board; mahogany with a marble top; oak with green leather | `wide/reception_desk_h1 ... _v2`, `reception_desk.png` |
| `objects_long_54` | 2 x 1, 16:9 | fence standing, v1 and v2, pickets overlapping up the cell | over `wide/fence_v1.png`, `fence_v2.png` |

**Kept**: the old bench and standing fence files are in `output/old/`
(`long_bench*_before.png`, `fence_v1_before.png`, `fence_v2_before.png`). The
long bench also stands outdoors in the data (Garden, Square, Yard, Street,
Pier, Playground and more; docs/Settings.md), so the green park bench is kept
as a kind of its own should the data want one: `wide/park_bench_h1.png`,
`park_bench_v1.png` and `park_bench.png` (one variant; copied from the old
`long_bench_h2` and `_v2`, not made by the cutter).

**Code**: prompts in `tool/sprite_prompts_rooms.py` (the bench's new look
replaces `LONG_OBJECTS["long bench"]`; the record of the old prompt is kept);
the plan puts the reception desk in the hotel Lobby (`more_settings.dart`'s
Reception and Front Desk could take it too). A sheet of second tries
(`retry`) now redraws cells refused elsewhere (`LONG_UNUSABLE`), and its
variant 1 keeps the colours of the drawing on its reference sheet. Run with
none delivered: both scripts exit 0.

### 12.23 Objects with a back: which side the back is on (2026-12-02)

**Asked** (owner, `input/problem36.png`, a book page with a sofa whose back faced the room
and whose seat faced the grid's edge, a bed with its headboard away from the wall, and a
Second Class seat facing the wall): "The sofa placed towards the wall makes less sense,
than a sofa flipped horizontally in this case. So does the bed. The bed should be flipped
horizontally too. And so does the chair in second class. Perhaps we can flip horizontally
certain objects, to look more realistic." Asked how: "Back to the nearest wall".

**Every candidate drawing was looked at** on 2026-12-02, each beside its mirror (a contact
sheet of `wide/<name>_h1/_h2/_v1/_v2` and `objects/<name>`, `<name>_2`). Where the back is
on the left or right of a drawing, a mirror left to right brings it to the other side;
where it is at the top (a front view), no mirror moves it.

| Kind | Back in the drawings | Mirrorable | Verdict |
|---|---|---|---|
| bed | headboard left (h1, h2); top (v1, v2, front views) | h only | backed |
| bunk | headboard right (one drawing) | yes | backed |
| two-seat sofa | backrest top (h, front views); left (v1, v2) | v only | backed |
| long sofa | backrest top (h); left (v1, v2) | v only | backed |
| piano | body top (h, keyboard to the front); body left, keys and stool right (v1, v2) | v only | backed |
| bathtub | taps left (h1, h2); top (v1, v2) | h only | backed: taps go to a wall |
| kitchen worktop | splashback top (h, front views); left, doors right (v1, v2) | v only | backed |
| chair | backrest left, facing right (both drawings); gone since 2026-12-11 with the kind (owner: "A stool instead"; the round stool has no back) | - | - |
| train seat | blue: back left, facing right; red (`train_seat_2`): back right, facing left | yes | backed |
| garden bench | green: back right, facing down left; orange (`garden_bench_2`): back left, facing down right | yes | backed |
| armchair | front views, back at the top (both) | no | not backed: cannot be fixed by mirroring |
| bookcase, bookshelf, wardrobe, locker, shelf, fireplace, stove, server, washer, printer, phone box | front views, back at the top | no | not backed: cannot be fixed by mirroring |
| corner sofa, corner bench, corner desk, kitchen corner counter | backs along the outer sides, already | no (a mirror changes the shape) | not backed |
| sunbed | raised back top left (1), top right (2) | yes | not backed: it stands on a beach or by a pool, where a wall means nothing |
| long bench, park bench (its second drawing) | slats seen from above, no backrest that reads | - | not backed |
| desk, table, counter, service desk, long desk, display case, clothes rack | free-standing or front views | - | not backed |

**Mirrored, every backed drawing still reads**: the shading of the sofas and the worktops
moves to the other edge, the piano's music sheet is too small to read either way, the
seats' and benches' three-quarter views simply face the other way. None looked wrong; no
new drawing is needed.

**The rule** (APP-UX-016, `lib/widgets/facing.dart`): a wall is the area's border or the
grid's outline. On each row of the object, its area's squares are counted leftwards from
its leftmost square and rightwards from its rightmost; each side takes its fewest; the
drawing is mirrored when its back (`drawnBacks`) is on the side with more. As many each
way: drawn as it is. The kinds are `backedKinds` in `lib/data/settings.dart`. A new drawing
of a backed kind is added to `drawnBacks` (a test fails on a one-square drawing missing
from it).

### 12.24 The ruby round: stolen things, cat things, winter things, a ruby on the icon (2026-12-02)

**Asked** (owner, 2026-12-02, `output/ruby_story/decisions_2026-12-02.md`): "No murder
anywhere: a thing is stolen; the person alone with it is the thief." Ten things per mode,
"All things in equal turn": Detective ruby, wallet, "necklace (redrawn without a red
jewel)", crown, pocket watch, painting, gold coin, diamond ring, keys, piggy bank; Cats
mouse, kitten, fish, ball of wool, toy bird, collar bell, feather toy, cat treat bag,
sardine tin, sock. Twelve places per mode: "About 10 new cat things and a roof-tile floor";
Christmas "New drawings: toboggan, snow bank, ice sculpture, feed bin"; "Redraw the
Christmas objects that show a lost thing, fir tree without the star, workbench with tools
only, sack tied shut". "App icon and store banner: keep the picture, the magnifying glass
looks at a small red ruby on the floor instead of a detective (new prompt)." Sizes, "on
it" and rooms of the new kinds are those of `output/places_per_mode/spec_2026-12-02.md`
section 4. Reason for each: the game now tells of a theft, and every mode has its own
places and finds.

**The sheets**, first in `all_prompts.txt` in this order (the coordinator's: things, cat
finds, cat things, winter things, redraws, icon and banner), prompts and plan in
`tool/sprite_prompts_ruby.py`, cut by `tool/cut_sheets_ruby.py`:

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 1 | `things_2` | 4 x 2, 16:9 | ruby, crown, pocket watch, painting, gold coin, diamond ring, key (one ornate old key), piggy bank | things | `things/<name>.png` |
| 2 | `things_3` | 4 x 2, 16:9 | necklace (pearls, gold heart locket, no red), toy bird, collar bell, feather toy, cat treat bag, sardine tin, sock, a second ruby (oval) | things, things_2 | `things/<name>.png`, `ruby_2.png`; necklace OVER the old |
| 3 | `objects_cats_1` | 4 x 2, 16:9 | scratching post, cat bed (a cat can be on it), food bowl, cardboard box, two variants each | objects_sit, objects_indoor, objects_variants_1 | `objects/<name>.png`, `_2.png` |
| 4 | `objects_cats_2` | 2 x 1, 16:9 | chimney, two variants | objects_indoor, objects_outdoor | `objects/chimney.png`, `_2.png` |
| 5 | `objects_long_57` | 4 x 2, 16:9 | cat tree (2, blocks), window seat (2, on it) | long_18, long_42, long_4, long_25 | `wide/<name>_h1 ... _v2.png`, `wide/<name>.png` |
| 6 | `objects_long_58` | 4 x 2, 16:9 | cat tunnel (3), washing line (3) | long_18, long_42, long_10, long_2 | the same |
| 7 | `objects_long_59` | 2 x 2, 1:1 | skylight (2) | long_18, long_42, objects_outdoor | the same |
| 8 | `floor_roof_tiles` | one, 1:1 | pale terracotta roof tiles | terrain, floor_tile | `floors/roof_tiles.png` (if bright enough) |
| 9 | `objects_long_55` | 4 x 2, 16:9 | toboggan (2, on it, landmark), snow bank (2) | long_18, long_42, christmas_objects, objects_snow_pile | `wide/...` |
| 10 | `objects_long_56` | 4 x 2, 16:9 | ice sculpture (2, landmark), feed bin (2) | long_18, long_42, christmas_terrain, objects_variants_3 | `wide/...` |
| 11 | `objects_christmas_redraw` | 2 x 2, 1:1 | fir tree v1 and v2 without the star, workbench v1 tools only, sack v1 tied shut | christmas_objects, objects_variants_2, objects_variants_5 | OVER `objects/fir_tree.png`, `fir_tree_2.png`, `workbench.png`, `sack.png` |
| 12 | `icon_ruby` | 1:1 | today's icon, a ruby under the lens, both detectives outside it | icon | the launcher icons (`icon_ruby` wins over `icon`) |
| 13 | `feature_graphic_ruby` | 16:9 | today's banner, a ruby under the lens | feature_graphic | cropped about its middle to 1024 x 500, OVER `sprites/feature_graphic.png` |

**Later the same day** (owner, 2026-12-02): the stolen "keys" become a single "key", one old key, singular: one ornate brass key, cut to `things/key.png`. Reason: one thing, one word.

**Choices, with their reasons.** The finds in the game are one drawing each (no
`_2`), so the new things are too; the eighth cell of `things_3` gives a second ruby to
choose from. The ruby is the one red gem: the crown has blue and green stones, the ring
a pale-blue diamond, the sock green stripes, the collar is blue. The pocket watch is
silver so that it is not taken for the gold coin. The sardine tin is closed and the treat
bag shows a paw, never a fish: the fish is a cat find of its own. No new drawing shows a
find of its mode (places spec 2.2); each prompt says so. The long sheets keep the places
spec's numbers (55 to 59); the market hut and the snowy cobble are skipped (spec A1). The
store banner is asked for at 16:9 (the image tool makes nothing wider) with its top and
bottom 7% plain, and cropped.

**Replaced files are kept**: before a sheet of this round first writes over a file, the
file is copied once to `output/old/<name>_before.png` (`necklace`, `fir_tree`,
`fir_tree_2`, `workbench`, `sack`, `ic_launcher_<density>`, `feature_graphic`); every
write is atomic (12.19). The launcher icons are now written atomically too.

**The plan** (`long_objects_plan.json`, key `ruby_round`): every new kind with its shape,
"on it", landmark, `on_ice` (toboggan, snow bank, ice sculpture), its rooms in the places
spec and its file names; the roof-tile floor; the things; the redrawn files. The winter
kinds are also added to the plan of the Christmas places now in `christmas.dart` (Ice
Rink, Skating Rink, Open Ice, Sledge Hill, the Frozen Ponds, Stalls, Hay Loft), with the
tool bench in Grandma's Garage and the coal heap in the Snow Train's Engine. `lib/data/`
decides; nothing is in the packs before its drawing comes.

**The checks of the prompt writer follow the data's move** (the waiting places joined
`christmas.dart` and the new `cats.dart` the same day): a place gone from
`more_settings.dart` is a note, not a stop; the objects of the places that waited have no
second variant yet (a note: clock, mannequin, ski lift); one-square kinds drawn in both
variants on a sheet of their own (the ball basket, the cat things) pass; the silent piece's
names are read from `_silentNames`. The `GAME` text of every prompt speaks of a stolen ruby
and a thief, not of a victim and a murderer (records of accepted sheets are not
rewritten). Run on 2026-12-02 with none delivered: both scripts exit 0 and every file of
`assets/`, `sprites/` and the launcher icons is byte for byte what it was. Not drawn again
in this round: the TV banner (`tv_banner`, no detective under its lens), the retired gun
and victim drawings (left on disk, spec 6).

### 12.25 The batch of 2026-12-02 night (input/new15)

**What came**: seventeen images for the eighteen prompts of 12.22 and 12.24 (the standing
fence, `objects_long_54`, did not come). Each was matched to its sheet by looking, every
cell looked at against its prompt and the rules of 12.19 to 12.24, then measured by the
cutter in a dry run into a scratch folder. Every sheet came TRANSPARENT (no white, no
black), with loose specks of noise in its empty cells. The accepted sheets were copied to
`sprites/<sheet>.png` by `output/shots/art_round6/prep_round6.py` (atomic), which also
makes the touch-ups listed below; contact sheets are beside it (`new15_things.png`,
`new15_one_square.png`, `new15_long_accepted.png`, `new15_icon_banner.png`,
`new15_refused.png`; made by `contact_round6.py`). Ratios are the cutter's.

| Sheet | Verdict |
|---|---|
| `things_2` | Accepted, all eight. The crown's fifth stone was red (asked: blue and green only, the ruby is the one red gem): its red and blue channels were swapped in the `sprites/` copy, so it is blue like the first and third. |
| `things_3` | Accepted, all eight: the necklace has no red (pearls, a gold heart), over the old one (`output/old/necklace_before.png`); the sardine tin and the treat bag show no fish; the sock is a plain striped sock. `ruby_2` (oval) is cut beside `ruby` (cushion) for the owner to choose; the game uses `ruby.png` (the owner chose it, 12.26). |
| `objects_cats_1` | Accepted, all eight. The cat beds are light and open; the boxes are cardboard, not crates. |
| `objects_cats_2` | Accepted, both chimneys. The smoke of the first is pale and partly lost to the white rule; it still reads as a chimney. |
| `objects_christmas_redraw` | Accepted, all four, over the old (`output/old/<name>_before.png`): both fir trees end in a plain green tip, the workbench carries a hammer, a saw, a vice and a pot of nails, the sack is tied shut with nothing poking out. |
| `objects_long_59` skylight | Accepted, all four (two panes; one pane propped open). Cut on an even split: its frames passed for grid lines. |
| `objects_long_58` | Cat tunnel accepted, all four. **Washing line not cut**: socks hang on the line (a find of cat mode), the lying lines 2.4 and 1.9 instead of 3, the standing ones a post with the washing bunched over it (a coat stand). Asked again: `objects_long_62`. Cut on an even split (its grid lines were broken). |
| `objects_long_57` | Cat tree and window seat standing accepted. **Lying not cut**: the cat tree a front view, 1.1; the window seat's window stands up above the seat, 1.3. Asked again: `objects_long_60`. |
| `objects_long_55` | Snow bank accepted, all four; toboggan standing accepted (seen from above, curled front, light slats). **Toboggan lying not cut**: drawn from the side on two long runners, a sledge. Asked again: `objects_long_60`. |
| `objects_long_56` | Ice sculpture and feed bin standing accepted. **Lying not cut**: the swan's neck and the dolphin stand high, 1.2 and 1.3; the feed bin a chest at a slant with its lid up, 1.1 and 1.4. The sheet came with no grid lines and the swan across the even split: lines were drawn in the empty stretches between the drawings (`sprites/` copy only). Asked again: `objects_long_60`, `_61`. |
| `objects_long_44` tram lying (third try) | Accepted, both: a side view, red and cream, green and gold. The pantograph stood up again; what stood above the roof line over it was cleared in the `sprites/` copy (its base stays on the roof), so each tram is 2.6 times as long as tall. Over the refused files of 12.19 (`wide/tram_h1.png`, `tram_h2.png`, `tram.png`). Cut on an even split. |
| `objects_long_51` lying second tries | Tool bench and drying rack accepted, all four (no red drips; the toys are red, blue, green, yellow). **Coal heap and stalagmites not cut** (third time): the shovel stands up, 1.4 and 1.3; tall columns, 1.4. Asked a third time: `objects_long_61`. |
| `objects_long_52` long bench | Lying v1, v2 and standing v2 accepted, over the old (12.22). **Standing v1 not cut**: its seat is framed pale panels with knobs along its side, a cupboard door at game size; the old `long_bench_v1.png` (seen from above) stays until `objects_long_61` brings it. |
| `icon_ruby` | Accepted: a ruby under the brass lens, readable at 48 px. The picture is redrawn, not copied (stone walls between the cells, the boards across the top), and both detectives stand on the TOP row, which a solved grid never allows; asked again for that (12.26). The launcher icons are cut from it at every density; the old ones are `output/old/ic_launcher_<density>_before.png`. |
| `feature_graphic_ruby` | Accepted: the same banner with a ruby under the lens in the garden. Cropped about its middle to 1024 x 500 over `sprites/feature_graphic.png` (old: `output/old/feature_graphic_before.png`): the map stays whole, the book loses a sliver top and bottom. |
| `floor_roof_tiles` | **Refused**: its top and bottom do not join (a straight break every copy) and one row of tiles is twice as tall as the others, so laid on every cell it reads as stripes. Asked again with a second-try line. |
| `objects_long_53` reception desk | **Refused**: a board of room KEYS on the desk, and a key is a find of Detective mode (12.24: no drawing shows a find of its mode). Asked again with a rack of pigeon-holes instead. |

**Now fully drawn**: the things ruby (and `ruby_2`), crown, pocket watch, painting, gold
coin, diamond ring, key, piggy bank, necklace (redrawn), toy bird, collar bell, feather
toy, cat treat bag, sardine tin, sock; the one-square scratching post, cat bed, food
bowl, cardboard box, chimney (both variants each); the fir tree, workbench and sack
redrawn; the long cat tunnel, skylight, snow bank, tram, tool bench, drying rack (h1,
v1, h2, v2 and the base file). **Standing only**: cat tree, window seat, toboggan, ice
sculpture, feed bin, coal heap, stalagmites. **Not drawn**: washing line, reception desk,
the roof-tile floor. **Long bench**: new except its standing v1. **Fence**: standing
drawings still the old poles. (That was the state after input/new15; 12.27 says what
input/new16 changed.)

**The standing fence** (owner: "the vertical fence is quite hard to generate by AI, can
we try once more? if it doesn't work this time, maybe we can choose a different object
altogether"): `objects_long_54` is now a LAST try on 2 x 2 cells, in two ways, one per
row: row 1 the fence from straight above as on a map (post caps as small squares, the
rails one narrow strip, the picket tips a dashed line along it); row 2 three short
front views stacked, one per square, as the standing barrier of `objects_long_37` (which
reads well). Row 1 is cut over `wide/fence_v1.png`, `fence_v2.png`, row 2 to
`fence_va1.png`, `fence_va2.png`; the owner keeps the row that reads. If neither does,
the fence (in no room a must; outdoor areas of Home, Beach, Forest, City, Farm, School,
Camp, Park, Museum, ten Christmas places and five cat places) can be replaced by a kind
that stands up well: the HEDGE (drawn, standing and corners), a LOW STONE WALL (a strip
of stones reads the same from every side), a row of PLANTERS (the planter is drawn), or
the BARRIER outdoors.

### 12.26 The ruby chosen, the icon asked again (2026-12-03)

**The ruby**: the owner chose `things/ruby.png`, the cut cushion gem of `things_2`, over
`things/ruby_2.png`, the oval of `things_3`. The game already uses `ruby.png`; nothing
changes. `ruby_2.png` stays on disk, in no list of the game. Reason: the owner's choice
after seeing both (12.25).

**The icon, asked again** (owner, 2026-12-03: the new icon "reads well", but the two
detectives stand in the same ROW of the little map, which the game's first rule, one
person per row and per column, never allows: "Ask again"). The prompt is
`icon_prompt` of `tool/sprite_prompts_round6.py`, under the same sheet name `icon_ruby`
(in `REDO` of the prompt writer, so it is listed although `sprites/icon_ruby.png`
exists), attaching the accepted icon, last in `all_prompts.txt` (after the fence). It
names every cell of the 3 x 3 map, rows and columns counted from the top left: detective
B (glasses) stays on the boards of row 1, column 2; detective A moves down from row 1,
column 1 to the grass of row 2, column 1; the ruby stays under the lens in row 3, column
3. Reason for this layout: the thing takes the square that is left (docs/GameRules.md 1),
so the ruby too needs a row and a column of its own; with the ruby in the corner, two
rows below detective one is the ruby's row, and the centre and the other free middle
cells are water or the tree. Moving one detective one cell is the smallest change to a
picture the owner likes. The icon of 12.25 stayed in use until the new one came; it
came on 2026-12-03 and is in use (12.27), the old `icon_ruby.png` copied to
`output/old/icon_ruby_before.png` and the launcher icons cut again. Run with nothing
delivered: the prompt writer exits 0, `all_prompts.txt` holds 7 prompts, and no file of
`assets/`, `sprites/` or the launcher icons changed.

**Code**: `tool/sprite_prompts_round6.py` holds the cells refused (`NOT_CUT`, merged
into the list the cutter reads), the sheets cut on an even split, the second-try sheets
`objects_long_60` (toboggan, cat tree, window seat, feed bin lying), `_61` (ice sculpture,
coal heap, stalagmites lying, long bench v1 standing), `_62` (washing line), the fence's
last try, the desk's new look and the "Second try" lines; `sprite_prompts_ruby.py`'s roof
prompt takes a second-try sentence. `all_prompts.txt` holds six prompts. Both scripts
exit 0.

### 12.27 The batch of 2026-12-03 (input/new16)

**What came**: eight images for the seven prompts of 12.26 (owner: "i've updated the
icon and banners too"): the six sheets, the icon, and a new store banner. Each was matched
to its prompt by looking, every cell looked at against its prompt and the rules of 12.19 to
12.26, then measured by the cutter in a dry run into a scratch folder. The accepted images
were copied to `sprites/<sheet>.png` by `output/shots/art_round7/prep_round7.py` (atomic;
the files they replace kept in `output/old/`), which also makes the two touch-ups below;
the prompts that made them are now the records in `sprites/prompts/`. Contact sheets are
beside it, made by `contact_round7.py`: `new16_long.png` (each cut file, full and at 40 px
a square), `new16_game_1/2/3.png` (at game size on a floor), `new16_roof.png`,
`new16_icon_banner.png`, `new16_fence_refused.png`, `new16_refused.png`. Ratios are the
cutter's, long side over short (its floor: 0.75 times the squares).

| Image | Verdict |
|---|---|
| `objects_long_61` | Accepted, all seven: the ice sculptures lying (swan 2.2, dolphin 2.6), the coal heaps lying with the shovel flat on the coal (2.1, 2.0; the bucket of v2 small at one end), the stalagmites lying as a low ridge of short rounded columns (2.3, 2.1; v2's puddle is a separate small shape), and the standing long bench v1 (3.2): plain honey planks up the cell, backrest on the left, legs at the bottom, no panels and no knobs. It replaces the old seen-from-above `wide/long_bench_v1.png` (old copy `output/old/long_bench_v1_before.png`, 12.22). |
| `objects_long_60` | Cat tree and window seat lying accepted (1.6 and 1.65: under the 2 asked, over the cutter's floor; at game size each reads at once, the cat tree with its hidey box and two platforms, the window seat as a cushioned bench with a strip of window behind). **Toboggan lying not cut** (third time): again a sledge from the side on curled runners with posts under it, so close to the one-square SLEDGE of Christmas mode that the two would be confused. **Feed bin lying not cut** (third time): again a chest with its lid standing open, 1.1. Asked again: `objects_long_63`. |
| `objects_long_62` washing line | Accepted, all four: no socks (shirts, towels, a dress, a pillowcase); lying 3.6 and 3.2; standing 3.9 and 4.2. Standing v1 has the washing pegged at its middle and spread both ways down the line; standing v2 has it hanging off to the left of the line (asked: not to one side), but line, pegs and posts read at game size as a washing line, not a coat stand. |
| `objects_long_53` reception desk | Standing v1 and v2 accepted (1.8, 1.9): the counter with bell, guest book and lamp at the bottom, the rack of pigeon-holes with letters behind it; no keys. **Lying not cut**: the rack of pigeon-holes stands up above the counter, so the desk is 1.3 times as long as tall, not 2. Asked again on `objects_long_63` with a flat tray of letters instead of the rack. No `wide/reception_desk.png` is written until a lying drawing comes (the cutter writes it from h1). |
| `floor_roof_tiles` | Accepted, with one touch-up: pale (brightness 219), quiet, fish-scale tiles; the left and right edges join, but the top rows have tiles of other heights, so the image still did not join top to bottom. From row 768 down it repeats every 512 rows to within a few levels; the `sprites/` copy is one clean period (rows 1024 to 1536) laid four times, the same pixels, seamless both ways. Cut to `floors/roof_tiles.png`. At 40 px a cell shows about four tiles across: fine and even, a roof, not a board. |
| `objects_long_54` fence, last try | **Refused, both rows; not in `sprites/`, not asked again.** Row 1 (from above) is a thin stick with a row of small knobs along one side: at game size a pole or a chain, not a fence. Row 2 is not three stacked front views but ONE short section stretched over the three squares (a post with knobs), on a broken grid. The standing fence stays the old poles (`wide/fence_v1.png`, `fence_v2.png`). |
| `icon_ruby` (the icon asked again) | **Accepted**, over the icon of 12.25 (old: `output/old/icon_ruby_before.png`; the launcher icons of 12.25 are `output/old/ic_launcher_<density>_round6.png`). The rule holds: detective with glasses on row 1, column 2; detective without on row 2, column 1; the ruby under the lens on row 3, column 3: three rows, three columns. The picture is redrawn rather than copied: a dark navy ground instead of the red frame, the game's own HEADS (hat, glasses) instead of pawns, no stone walls, the tree moved to row 3, column 1 (row 2, column 3 is plain grass). At 48 px it reads better than the old one: a grid, two hatted faces, a big red gem under a brass lens. The lens reaches the bottom-right corner (asked: inside the middle 66%); the launcher icons are square, so nothing is lost, but a round mask would clip the lens rim and a corner of the gem. |
| `feature_graphic_ruby` (the banner, updated by the owner) | **Accepted**, over the banner of 12.25 (old: `output/old/feature_graphic_ruby_before.png`, `feature_graphic_round6.png`): the same table, book and house map, now with the game's heads instead of pawns. It came 2048 x 1216, not 16:9; cropped to the 1000 rows of the map (rows 82 to 1082) in the `sprites/` copy, so that the cutter's 1024 x 500 keeps the whole map and the lens; the book loses a sliver top and bottom. **Note for the owner**: the banner's six heads break the rule the icon was redrawn for: in the kitchen two stand on one row, in the bedroom two more, and the left head of each room stands in one column. Asked again (owner's ruling below). |

**Now fully drawn** (h1, v1, h2, v2 and the base file): ice sculpture, coal heap,
stalagmites, cat tree, window seat, washing line, and the long bench all new (its old
standing v1 replaced); the roof-tile floor (`floors/roof_tiles.png`). **Standing only**:
toboggan, feed bin, reception desk (asked lying on `objects_long_63`). **Fence**: lying
and corners only; its old standing files (poles) are not used, a hedge stands instead
(owner's ruling below).

**The owner's rulings on this batch (2026-12-03, through the coordinator).**
- **Fence: "Hedge instead".** No standing (upright) fence drawing will be used: where a
  fence would run up the map, the data puts a hedge (the data agent changes the rule in
  `lib/data/`). The fence stays a lying object with its corner pieces; its old standing
  files stay on disk, unused. No fence prompt is in the list (`DROPPED` in
  `tool/sprite_prompts_round7.py`). Reason: three tries never gave an upright fence that
  reads, and the hedge is drawn and reads well.
- **Banner: "Ask again".** One prompt, `feature_graphic_ruby` at 16:9 as before
  (`banner_prompt` in `tool/sprite_prompts_round7.py`, in `REDO`), attaching the accepted
  banner: the same book, house map, heads and lens, but the map named as a 6 x 6 grid of
  squares (each room 3 x 3) with five heads and the ruby on six rows and six columns, one
  each: row 1 column 2, row 2 column 5, row 3 column 1, row 4 column 3, the ruby on row 5
  column 6 under the lens, row 6 column 4. Reason: the game's first rule, as for the icon
  (12.26). The banner of input/new16 stays in use until the new one is accepted; then take
  the name out of `REDO`.

**The standing fence: the options that were put to the owner** (before the ruling above).
The last try failed, as the owner foresaw ("if it doesn't work this time, maybe we can
choose a different object altogether"). The fence is in no room a must (12.25). What
could stand in its place where a fence would run up the map:
1. the HEDGE: drawn, standing and corners, reads well outdoors;
2. a LOW STONE WALL: a strip of stones reads the same from every side (a new prompt);
3. a row of PLANTERS: the planter is drawn;
4. the BARRIER outdoors: its standing drawing (three stacked panels) reads well;
5. keep the fence lying only: the data places it only across (left to right), never up.
`new16_fence_refused.png` shows both refused rows beside the lying fence, the hedge and the
barrier at game size, and a MOCK (`mock_fence_stacked_1/2.png`, three one-square pieces
of the lying fence in use stacked, the way row 2 asked for): made from the owner's own
pixels for the owner to look at, never cut into `assets/`.

**Code**: `tool/sprite_prompts_round7.py` (wired in by `sprite_prompts_round6.py`) holds
the cells refused (`NOT_CUT`, merged into the list the cutter reads), the third tries on
`objects_long_63` (toboggan seen from straight above, feed bin with its lid closed,
reception desk with a flat tray of letters; their looks change for the drafts only) and
`DROPPED` (the fence sheet, left out of the list), and the banner asked again (`REDO`,
which `round6.REDO` now takes: the icon came and is no longer in it). `all_prompts.txt`
holds two prompts: the banner and `objects_long_63`. Both scripts exit 0; the files of `assets/`,
`sprites/` and the launcher icons that changed are exactly those named above (checked by
hash before and after).

### 12.28 The train's own objects, the ruby like the icon's, the tops of the bars (2026-12-03)

**Asked** (owner, 2026-12-03, `output/round_1203/decisions.md`): problems 52 and 60, "no
sofa, double bed, rugs or long wooden bench in the train. New train objects (prompts for the
owner): bunk berths (sleeper), paired seats with a little table, luggage rack / suitcase
pile, dining car table"; problem 58, "The ruby looks like the icon's (the cut square gem)":
"New prompt matching the icon"; problems 55 and 56, "Snow; roof tiles + cat; hat + glass":
Christmas white snow above the garland (brown wood showed above it), cats a strip of roof
tiles with a cat peeking, detective a band with a detective hat and a magnifying glass, and
the doors of the home page the same tops. Reason for each: the owner's pictures of the game.

**The sheets**, FIRST in `all_prompts.txt` (the owner asked for new prompts first), prompts
in `tool/sprite_prompts_round8.py` (wired in by `sprite_prompts_round6.py`), cut by
`tool/cut_sheets_round8.py` (wired in by `cut_sheets_ruby.py`; `objects_long_64` by
`cut_long_sheet` like every long sheet):

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 1 | `objects_long_64` | 4 x 2, 16:9 | bunk berth, seat pair table: h1, v1, h2, v2 each | long_18, long_42, objects_sit, objects_long | `wide/bunk_berth_h1 ... _v2.png`, `wide/seat_pair_table_...`, and the base file from h1 |
| 2 | `objects_train_1` | 2 x 2, 1:1 | luggage rack, dining table, two variants each | objects_indoor, objects_sit, objects_variants_1 | `objects/luggage_rack.png`, `_2`, `objects/dining_table.png`, `_2` |
| 3 | `things_ruby` | one, 1:1, on white | the ruby as the icon's gem | icon_ruby, feature_graphic_ruby, things_2 | OVER `things/ruby.png` (old kept in `output/old/ruby_before.png`) |
| 4 | `ui_tops` | 2 x 2, 16:9 | snow band, roof-tile band, tweed band, hat and glass | ui_panels, ui_ornaments_christmas, ui_ornaments_cats_2, floor_roof_tiles, icon_ruby | `ui/top_christmas_snow.png`, `top_cat.png`, `top_detective.png` (strips, 384 wide), `top_detective_mark.png` (a piece, longer side 128) |

**Footprints, the art side's proposal** (`lib/data/` decides; kind ids are the names with
underscores): the bunk berth is two squares like the bed, a person can be on it, its back
the carriage wall (top when lying, left when standing: a backed kind, 12.23); the facing
seats are two squares, a seat in each square and the table across the join, a person can be
on it, the window side its back like the berth's; the luggage rack and the dining table fill
one square and block. Reason: the berth is a bed's length; a pair of seats with a table
between them cannot be drawn readably in one square at 40 px; a rack and a table for two
are one square of furniture. Risks named in the prompts: the rack must not read as the
suitcase or the trunk (it is a brass rack with small cases in it), the dining table not as
the plain table (a cloth and a lamp).

**The ruby**: the gem of the icon and the banner is the classic cut-gem outline (flat top,
widest a third of the way down, a point at the bottom), not the rounded cushion of
`things_2` that the game shows; the prompt describes and attaches it. Reason: one gem
everywhere (owner).

**The tops**: strips repeated WHOLE along the band on top of the bar, as the fairy lights
are (`lights.png`, 384 x 136, `ModeLook.bandHeight` 32): each cut to its drawing, 384 wide;
the cutter prints how far its two ends differ (0 = they join), to be looked at repeated when
it arrives. The snow is a deep band with a straight top, lying above the lights; the roof
tiles carry no cat, because the peeking cat already drawn (`ornaments/cat/peek_bar.png`) is
laid over them; the tweed band carries no hat, the hat and glass are one piece laid once in
the middle of the band. Reason: a motif inside a repeated strip would repeat four or five
times across a phone. The doors on the home page need no other size: a strip repeated fits
any width.

**Removed 2026-12-08 at the owner's ruling** ("Delete both", TODO 229 and 232):
`ui/top_detective.png` (the tweed band) and `ui/top_detective_mark.png` (the hat and glass)
are deleted from `assets/art/`, with the code that laid them (`ModeLook.mark`, `stripe`,
`markRect`, `Art.opaqueBox`). Reason: no screen had drawn the tweed since "C Deep mode
colour" or the hat since "Everywhere in Detective" (both 2026-12-04, APP-UX-015). The rows
of `ui_tops` above and the prompts in `tool/sprite_prompts_round8.py` are kept as history.

Run with nothing delivered: the prompt writer exits 0, `all_prompts.txt` holds six prompts
(these four, then the banner and `objects_long_63`); the cutter run on made-up sheets in a
scratch folder wrote every file named above at its size; no file of `assets/`, `sprites/`
or the launcher icons changed.

### 12.29 The batch of 2026-12-03 afternoon (input/new17)

**What came**: the four images of 12.28, the toboggan, feed bin and reception desk lying
(`objects_long_63`), a new store banner and three sounds. The image tool's file names do
not say what is on them; each was matched by looking (`output/shots/art_round8/prep_round8.py`
copies them to `sprites/<sheet>.png`, atomic, and cuts only these sheets). Contact sheets
beside it (`contact_round8.py`): `new17_one_square.png`, `new17_train_long.png`,
`new17_long_63.png` (each on grey and on a dark ground, to show a fringe) and
`new17_strips.png` (each strip three times end to end on the bar's brown).

| Image | Verdict |
|---|---|
| `things_ruby` | Accepted: the gem of the icon (flat top, widest a third of the way down, a point), over `things/ruby.png` (old: `output/old/ruby_before.png`). |
| `objects_train_1` | Accepted, all four: brass and green racks packed with cases (not a suitcase, not a bookcase), tables for two with a cloth and a lamp. |
| `objects_long_64` | Accepted, all eight. The facing seats read at once both ways. The standing berths read as a berth with its ladder. The **lying berths are short** (1.2 and 1.3 times as long as tall: a front view of both tiers): cut and in use, asked again on `objects_long_65`. |
| `objects_long_63` | Accepted, all six; its two empty cells are what the prompt asked. The toboggan lying is seen from above at last; the feed bin lying has its lid closed (1.65); the reception desk lying (1.5) carries the tray of letters, no rack. |
| `ui_tops` | Accepted, all four. The bands ran right across their cells: the cutter now keeps only the longest run of drawn rows (specks at the cell's edges doubled the box) and cuts each band at the column, in its last fifth, most like its first, so that it repeats on a whole tile or check. Ends differ by 2 (snow), 10 (tiles), 9 (tweed) of 255; repeated, no join shows. Sizes: snow 384 x 76, tiles 384 x 108, tweed 384 x 104, hat and glass 128 x 48. The snow sits on a thin brown beam line. |
| banner | **Refused by the owner** ("Ask again, stricter prompt"): generic men in caps, not the game's heads; two pairs in one column; pocket watches on the table (a find). Not installed. Asked again FIRST in the list: a 5 x 5 grid drawn on the floor, Anna, Ben, Cora and Dan as the game's bare heads and the ruby, numbered, on five rows and five columns, said twice. |
| sounds | `random_ready`, `zoom_in`, `zoom_out` converted to `assets/sounds/`; `--check` says 27 of 27. `tool/convert_sounds.py` read only effects written `name('file')` and missed those with arguments (`right('right', volume: 0.8, ...)`): fixed; the other 24 files came out byte for byte the same. |

**Now fully drawn**: toboggan, feed bin, reception desk (h1, v1, h2, v2, base); bunk berth
and seat pair table (all four ways, the berth's lying ones short); luggage rack, dining
table (both variants).

**The reeds by hand**: the owner cleared white specks from `wide/reeds.png`. That file is
the base file, a copy of the first corner drawing `reeds_ne1.png`; the other seven corners
(`nw1`, `se1`, `sw1`, `ne2`, `nw2`, `se2`, `sw2`) are separate drawings. `reeds_ne1.png`
was made again from the edited file (old: `output/old/reeds_ne1_before.png`), and
`HAND_EDITED` in `tool/cut_sheets_extra.py` keeps any cut from writing over the two.
The other seven still show white specks between their stalks (most in `ne2` and `nw2`) and
a pale fringe along their outlines; left as they are for the owner.

### 12.30 The batch of 2026-12-03 evening (input/new18)

- **`objects_long_65`, the lying bunk berths**: accepted, both. The upper berth's
  mattress fills the drawing, the lower berth a strip below it, the ladder at the right
  end; 1.6 times as long as tall (the first try 1.2 and 1.3), like the cat tree and the
  window seat accepted at 1.6. Cut over `wide/bunk_berth_h1.png`, `_h2.png` and
  `bunk_berth.png` (the short ones kept in `output/old/<name>_before.png`). Transparent,
  no fringe on grey or dark.
- **The store banner**: accepted (the coordinator, for the owner): the game's own heads
  (Anna, Ben, Cora, Dan) and the ruby on a 6 x 6 floor grid, at row 1 column 2, row 2
  column 6, row 3 column 1, row 4 column 4, the ruby at row 5 column 5: five rows and five
  columns, one each; nothing else on the table. Copied to `sprites/feature_graphic_ruby.png`
  and cropped about its middle to 1024 x 500 over `sprites/feature_graphic.png`, the file
  `docs/marketing/StoreListing_Draft.md` names; the whole map and the lens stay, the
  handle's end is cut. The banners they replace: `output/old/feature_graphic_ruby_round7.png`,
  `feature_graphic_round7.png`. `REDO` is empty again.
- **The reeds**: the owner cleared the specks from all eight corner drawings by hand.
  `HAND_EDITED` (`tool/cut_sheets_extra.py`) now holds `wide/reeds.png` and all eight
  `reeds_{ne,nw,se,sw}{1,2}.png`: no cut writes over them. `reeds.png` and `reeds_ne1.png`
  are byte for byte the same.

`all_prompts.txt` said "Nothing outstanding" after this batch; since 12.31 it holds two
prompts.

### 12.31 More of the train's own objects: trunks, mail sacks, a bar, a trolley (2026-12-03)

**Asked** (owner, 2026-12-03 evening, by multiple choice): "add train objects so train
rooms reach three long kinds (two squares or more) per room; prompts now, the rule waits
for the drawings". Chosen: for the Luggage Car "a row of stacked trunks (2 squares, blocks:
cannot stand on it) and a heap of mail sacks (2 squares, can stand on it)"; for the Dining
Car "a long bar counter with stools (2 squares, blocks) and a serving trolley (1 square)";
the same objects in both trains (the Train and the Snow Train). Reason: since the sofa,
beds, rugs and long bench left the trains (12.28) their rooms are below the minimum of three
long kinds (`docs/Settings.md`, Train).

**The sheets**, FIRST in `all_prompts.txt`, prompts in `tool/sprite_prompts_round9.py`
(wired in by `sprite_prompts_round6.py` like round 8), the trolley cut by
`tool/cut_sheets_round9.py` (wired in by `cut_sheets_ruby.py`), the long sheet by
`cut_long_sheet` like every long sheet. Drafts in `output/prompts/` until each arrives;
then the prompt is kept in `sprites/prompts/<sheet>.txt`.

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 1 | `objects_long_66` | 4 x 3, 4:3, one object per row | trunk stack, mail sacks, bar counter: h1, v1, h2, v2 each | long_64, long_42, objects_indoor, objects_christmas_redraw, long_3 | `wide/trunk_stack_h1 ... _v2.png`, `wide/mail_sacks_...`, `wide/bar_counter_...`, and the base file from h1 |
| 2 | `objects_train_2` | 2 x 1, 16:9 | serving trolley, two variants | objects_train_1, objects_indoor, objects_variants_1 | `objects/serving_trolley.png`, `_2` |

**Footprints**: as the owner chose them; kind ids are the names with underscores. The
trunk stack blocks: two stacks of two or three trunks, one per square, strapped together,
its back the carriage wall (top when lying, left when standing, as the berth's: a backed
kind, 12.23). The mail sacks are to be on: a low heap, light and flat in the middle of each
square, no back. The bar counter blocks: the bar with two stools in front, one per square,
its back the wall behind the bar (top lying, left standing), the stools at the front. The
serving trolley is one square; the owner did not say whether it blocks, and it is drawn
blocking (nobody stands on a trolley), for `lib/data/` to follow or overrule. Risks named
in the prompts: the stack must not read as the single trunk or the luggage rack, the sacks
not as the red Christmas sack, the bar not as the shop counter (a till, no stools), the
trolley not as the dining table; no find of any mode on any of them; and, from the berths
of input/new17, every lying drawing mostly seen from above and twice as long as tall.

**Sheet option `even`** on `objects_long_66`: a made-up sheet of this layout, cut in a
scratch folder, lost its grid to the standing drawings' outlines (columns 2 and 4 line up
over three rows) and cut 12 of 12 with it.

**Not yet in `lib/data/`** (owner: "the rule waits for the drawings"; GEN-064): the four
kinds join both trains' Luggage Car and Dining Car when their drawings are accepted, and
the packs are made again then. The plan (`long_objects_plan.json`) lists them already.
(They came on 2026-12-04 and joined both trains: 12.33.)

Run with nothing delivered: the prompt writer exits 0, `all_prompts.txt` holds these two
prompts; no file of `assets/`, `sprites/` or `lib/` changed. (Since 12.32 it holds three.)

### 12.32 The vibration and undo icons: one sheet, `ui_icons_3` (2026-12-03)

**Asked** (owner, 2026-12-03 evening): "The other small icons please add them to the
all_prompts". The two interface icons that had no prompt: `icon_vibration`, for the
"Vibration" switch next to Sound in the menu (APP-UX-018, TODO 222; Material's vibration
icon stands in), and `icon_undo`, for the undo button of the case bar (APP-GAM-005, TODO
192; `PixelUndo` stands in). Reason: both are the last Material or code-drawn icons of
the bars and the menu (APP-UX-012).

**The sheet**: prompt 3 of `all_prompts.txt`, after the two train sheets of 12.31 (the
owner asked for it to be added to the list, not ahead of it); prompt in
`tool/sprite_prompts_round9.py` (section 3, `ICONS`), cut by `cut_icons` in
`tool/cut_sheets_round9.py`. Draft `output/prompts/ui_icons_3.txt` until it arrives.

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 3 | `ui_icons_3` | 2 x 2, 1:1, the fourth cell empty | vibration on, vibration off, undo | ui_icons_1, ui_icons_2 | `ui/icon_vibration.png`, `ui/icon_vibration_off.png`, `ui/icon_undo.png`, 128 x 128 |

**Drawn like the seventeen icons in the game**: cream fill, dark 2-pixel outline, one
darker shade, about 70% of the cell, read at 24 px on paper and on wood; both icon sheets
attached and to be matched. Reason: they sit beside them (vibration under sound in the
menu, undo beside start again and back in the bar). The variants follow the partners:
sound has on and off, so vibration has **on** (a phone upright, plain teal screen, two
upright marks each side) and **off** (the same phone, no marks, the red bar of sound off);
start again and back have one drawing each, so undo has one (TODO 192's hook: head
pointing left at the upper left, the shaft curling down and back, never the circle of
start again).

**Names**: `icon_vibration` is the name `UiArt.vibration` loads now, so the ON drawing
shows with no code change, as `icon_undo` does for `UiArt.undo`. `icon_vibration_off`
waits for `lib/` to show it when the switch is off, as the sound entry swaps
`icon_sound_on` and `icon_sound_off`; until then the menu's tick alone says off.

**Cutter**: `cut_objects` on an even split (`even`: a phone's long straight sides must not
pass for grid lines), the empty fourth cell skipped. Tried on a made-up 2 x 2 sheet in a
scratch folder, with and without `even`: 3 of 3 cut, each 128 x 128, nothing written to
`assets/` or `sprites/`.

Run with nothing delivered: the prompt writer exits 0, `all_prompts.txt` holds three
prompts ("FOR THE OWNER: 3 prompts"); `output/prompts/icon_prompt.md` (the app icon,
kept apart by the owner's wish) untouched; no file of `assets/`, `sprites/` or `lib/`
changed.

### 12.33 The batch of 2026-12-04 (input/new19): the train's second objects, the new app icon

**What came** (owner, 2026-12-04): three images. Each was matched by looking (the image
tool's names say little): "Pixel_art_train_objects_sheet" is `objects_long_66` (trunk
stack, mail sacks, bar counter, one per row, h1 v1 h2 v2), "Train_serving_trolley" is
`objects_train_2` (two trolleys), "Pixel Question Mark and Ruby Gem" is the app icon.
`output/shots/art_round9/prep_round9.py` copies them to `sprites/objects_long_66.png`,
`objects_train_2.png` and `icon_question.png` (atomic) and cuts only these two sheets;
`--dry DIR` cuts into a scratch folder first. Contact sheets beside it
(`contact_round9.py`): `new19_long_a.png`, `new19_long_b.png` (each cut file on grey and
on dark, its box outlined), `new19_game.png` (at 40 px a square on the wooden floor, the
squares outlined). Both sheets came with a transparent ground and black grid lines; no
white or black fringe shows on grey or dark; the glass domes and glasses are partly
see-through, as drawn.

**The long sheet's grid is not even**: its columns are 720, 480, 720 and 480 pixels wide
(the lying cells wider), so the `even` option of 12.31 would have cut the lying drawings
in two. It was taken off (`long_sheet()` in `tool/sprite_prompts_round9.py`): the sheet's
own grid lines are found whole (12 of 12 cut).

| Image | Verdict |
|---|---|
| `objects_train_2` | Accepted, both: a two-tier trolley on four wheels with a handle, brass and wood with a teapot, cups and a cake stand; green frame and pale trays with a copper pot, glasses and fruit. Not the dining table (no cloth, no lamp). Cut to `objects/serving_trolley.png`, `_2.png`. |
| `objects_long_66` mail sacks | Accepted, all four. Lying (h1, h2) 2.3 times as long as tall: a low heap of canvas sacks, tags and a bundle of letters, filling both squares. **Standing (v1, v2) short**: 1.2 times as tall as wide, a pile, so about two fifths of each end square is bare. |
| `objects_long_66` bar counter | Accepted, all four. Standing (v1, v2) 1.7: the bar up the left with its brass rail, two stools at the right (its back at the left: `drawnBacks`). **Lying (h1, h2) short**, 1.3: the bar is drawn from the front corner, a third of each end square bare; it reads at once as a bar with stools. |
| `objects_long_66` trunk stack | Accepted, all four, **all short**, 1.3: two piles of strapped trunks seen from the front corner, a third of each end square bare (lying) or two fifths (standing). They read at once as trunks and not as the single trunk or the luggage rack. No side of them reads as a back, so the trunk stack is NOT a backed kind (the prompt asked for the carriage wall at the back; the drawing does not show one). |
| the app icon | **Accepted** (owner: "there is the new app icon to use, similar to the icon of amethyst with a questionmark, easier to see if it's small"): a cream pixel question mark with a dark brown outline over a red cut gem, 1254 x 1254, transparent. In use (below). |

**The short ones** are cut and in use, as the first lying berths were (12.29): each reads
as its object at game size, and a square left partly bare is the floor showing. For the
owner: ask again for trunk stacks lying and standing, mail sacks standing and the bar
lying, drawn twice as long as thick, or keep them.

**Now fully drawn** (h1, v1, h2, v2 and the base file): trunk stack, mail sacks, bar
counter; the serving trolley (both variants). All four joined both trains on 2026-12-04
(`trainKinds`, `docs/Settings.md` Train; GEN-064) and the packs were made again.

**The app icon** (APP-AST-005; TODO 225). `tool/cut_icon.py` makes every icon from
`sprites/icon_question.png` the way the sibling project amethyst has its own (its
`flutter_launcher_icons` settings: `adaptive_icon_background "#FFFFFF"`, the foreground
16% inset, `remove_alpha_ios`), without adding the package:
- Android: `mipmap-<density>/ic_launcher.png` (48 dp, transparent, the drawing 88% of
  the height) for Android 7 and older; the adaptive icon `mipmap-anydpi-v26/ic_launcher.xml`,
  a white `@color/ic_launcher_background` (`values/colors.xml`) under
  `drawable-<density>/ic_launcher_foreground.png` (108 dp), scaled so that its farthest
  drawn pixel is 32 dp from the middle: inside the 66 dp circle every launcher mask keeps,
  so neither the top of the mark nor the point of the gem is clipped. No round icon
  (amethyst has none).
- iOS: every size of `AppIcon.appiconset/Contents.json`, on white, no alpha.
- Web: `Icon-192`, `Icon-512` (transparent), the two maskable ones (white, inside the 40%
  safe circle) and `favicon.png`.
- The Play Store icon, 512 x 512 on white, opaque: `sprites/store_icon.png`.
Looked at: `output/shots/art_round9/icon_preview.png` (circle, rounded square, legacy and
the safe circle drawn, at 192 and 48 px): at 48 px the question mark and the red gem read
at once, which the little map of `icon_ruby` did not. White because amethyst's plate is
white; the dark outline keeps the cream mark clear on it. `cut_icon` of
`tool/cut_sheets.py` hands over to `cut_icon.py` whenever the source exists, so a full
cut never brings the old icon back.

**The old icon retired**: `sprites/icon_ruby.png` (12.26, 12.27) and `sprites/icon.png`
stay as history; the launcher icons cut from `icon_ruby` are in
`output/old/icon_ruby_launcher/` (Android, iOS, web).

`all_prompts.txt` holds one prompt after this batch: `ui_icons_3` (12.32); since 12.34 two.

### 12.34 The Engine, modern: a control desk and a driver's seat (2026-12-04)

**Asked** (owner, 2026-12-04, problem 66, `output/round_1203/decisions.md`): "the stove
doesn't make sense to be inside the locomotive ... modern locomotive controls in 1 tile,
several variants, display with joystick, some panel with buttons, a train driver chair".
Rulings: "Control desk + driver seat" (the control desk blocks, three variants: screen with
joystick, buttons and dials, levers and gauges; the driver's seat can be stood on; the
Engine must show the control desk) and "Modern in both trains" (the stove, the coal heap
and the log pile leave both Engines). "Prompts now; the data changes when the drawings
arrive" (`docs/Settings.md`, Train).

**The sheet**: prompt 2 of `all_prompts.txt`, after `ui_icons_3`; prompt in
`tool/sprite_prompts_round9.py` (section 4, `ENGINE`), cut by `cut_engine` in
`tool/cut_sheets_round9.py`. Draft `output/prompts/objects_train_3.txt` until it arrives.

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 2 | `objects_train_3` | 3 x 2, 4:3, the sixth cell empty | control desk v1 (screen and joystick), v2 (buttons and dials), v3 (levers and gauges); driver's seat v1, v2 | objects_train_1, objects_train_2, objects_sit, objects_indoor | `objects/control_desk.png`, `_2`, `_3`; `objects/driver_seat.png`, `_2` |

**Drawn as**: a modern electric or diesel cab, never steam (no firebox, coal, boiler or
shovel, named in every cell); the desk a low console with a sloping top, solid and
blocking; the seat a padded chair with armrests on one pedestal, its back at the top, NOT
the game's seat or chair and not an office chair on wheels. The screen shows no letters
or numbers. Kind ids `control desk` and `driver seat` (files with underscores; the English
name "driver's seat" is for the wording layer when the kind joins).

**Three variants**: the game draws two of a one-square object (`objectName`,
`lib/widgets/art.dart`: variant 1 is `_2`); `control_desk_3.png` is cut and waits for the
app to show a third (a change in `lib/widgets/art.dart`, outside this round).

**Cutter**: `cut_objects` on an even split (a console's straight edges must not pass for
grid lines), the empty sixth cell skipped. Tried on a made-up 3 x 2 sheet in a scratch
folder: 5 of 5 cut, 128 x 128, nothing written to `assets/` or `sprites/`.

Run: the prompt writer exits 0, `all_prompts.txt` holds two prompts ("FOR THE OWNER: 2
prompts"); no file of `assets/`, `sprites/` or `lib/` changed by this section.

### 12.35 The owner's rulings on input/new19: names, the short drawings again, the Engine's console (2026-12-04)

**Asked** (owner, 2026-12-04, by multiple choice; `output/round_1203/decisions.md`,
"Problems 65 and 66"):
- **Names**: '"pile of trunks" / "mail bags"'. The kind ids, codes and files stay
  (`trunk stack`, `mail sacks`, `wide/trunk_stack_*`, `wide/mail_sacks_*`); English shows
  the owner's names (`docs/Settings.md`, Train). The prompts below call them so.
- **Short drawings**: "Ask again". Sheet `objects_long_67` (prompt 3 of `all_prompts.txt`),
  4 x 2 on 16:9: the pile of trunks h1, v1, h2, v2; the mail bags v1, v2 (standing); the
  bar counter h1, h2 (lying); each exactly twice as long as thick, attaching
  `objects_long_66` (keep everything but the proportions), `objects_long_64` and
  `objects_long_42` for the view. The pile of trunks is now asked as a LOW ROW of trunks
  at most two high, not two tall piles (its description in `OBJECTS` changed; the prompt
  kept in `sprites/prompts/objects_long_66.txt` is the record of the first one). Spec
  `retry` and `replace`: `cut_long_sheet` writes over exactly those eight files and the
  base files `trunk_stack.png` and `bar_counter.png` (from h1); nothing else of
  `objects_long_66` is touched. The short ones are kept in
  `output/old/<name>_short.png` (ten files). Not `even`: `objects_long_66` came with
  unequal columns; if this sheet comes even and the standing outlines pass for grid lines,
  set `even` (both behaviours measured on made-up sheets).
- **The Engine**: "Long control console". Sheet `objects_long_68` (prompt 4), 2 x 2 on
  1:1: the CONTROL CONSOLE (kind id `control console`, two squares, blocks), h1, v1, h2,
  v2: a long low driver's desk along the front window, its sloping top covered with
  screens, buttons, dials, a joystick and a lever, its back the window (top lying, left
  standing), a modern cab with nothing of steam. New files `wide/control_console_h1 ...
  _v2.png` and the base file. Data waits for the drawings (GEN-064, `docs/Settings.md`).
- **Looks**: "Keep 15, fix the generator" (GEN-042; not art).

Both new sheets cut on made-up sheets in a scratch folder: 8 of 8 (exactly the files
named above and the two base files) and 4 of 4. `all_prompts.txt` holds four prompts
("FOR THE OWNER: 4 prompts"; prompt 3 is marked as asked again); `every_prompt.txt`
holds them too.

### 12.36 One pixel size: the pass tried and not applied, the face on the art's pixel, crisp (2026-12-04)

Problem 65 (owner, 2026-12-04: "The objects and UI elements are pixelated differently,
can we choose the lowest resolution one, e.g. the first class facing chairs and then
pixelate all the others to match"). Measured with `tool/pixel_pass.py measure` (the
period of each drawing's colour edges): the first-class facing seats, the bunk berth and
the lane rope have the coarsest pixel, a 34th of a square on screen; the objects are
about 59 to a square, the floors 71, the finds 66, the faces 69; the screens' drawings
about 1.1 logical pixels each.

- **The pass redraws a drawing on one grid** (`python tool/pixel_pass.py run --dst DIR`):
  34 art pixels to a square, faces 64 ("All but faces finer"), the screens' drawings at
  the grid's pixel on a 40-pixel square. Ported from pushy's `prepare_sprites.py`
  (`pixelate`); Lanczos, the drawing's own palette, dark ink kept, and one art pixel of
  outline where the drawing is thicker than that, each chosen by looking. Files keep
  their pixel sizes (the panels' insets stay valid). `check` tells whether every file is
  flat blocks on its grid. Run it once on the originals: a second pass draws a second
  outline.
- **Not applied** (owner, 2026-12-04, "Don't apply", after `output/pixel_try/compare_*.png`
  and `look/most_changed.png`): at 34 to a square drawings of many small parts turn to
  mush (the dining counter, tables laid with dishes, the dinosaur skeletons, the ball
  basket, the drum kit, the necklace's beads) and the floors lose their rivets and grain.
  The trial copy is `output/pixel_try/art/`; `assets/art` is as it was. A drawing made
  from now on can be asked for at the seats' pixel instead.
- **What was done instead** (APP-UX-019): the Tiny face of the margin numbers and area
  names is set so that its pixel is the seats' pixel, 8/34 of a square; and the grid's
  drawings, the pieces and the icons are drawn with the nearest pixel ("Yes, crisp").

### 12.37 The detail of a drawing: 80 art pixels a square, the coarse ones drawn again (2026-12-04)

The owner, 2026-12-04: "please analyze the whole sprite set, and identify the ones that
are lower resolution than the others? perhaps we could regenerate some of them to look
better in slightly higher resolution rather than regenerating everything. See for example
the table, one variant is higher res, another is lower res"; then "Could we try to
determine what would be the optimal resolution to display in each tile? Then we could
judge the images if they have lower or higher resolution, and simply redraw the ones that
deviate too much"; and, on the result, "All seven sheets" and, of the prompts' style
line, "Change it". The audit is `output/lowres_1204/list.md`.

- **The target: about 80 art pixels across one map square, band 60 to 120**, for the
  board's drawings, the faces and the finds alike. Why: a square is 27 to 61 dp (grids
  of 6 to 12 on phones 360 and 411 dp wide), 70 to 210 device pixels, about 110 on the
  middle grids; at 80 an art pixel is 1.2 to 1.6 device pixels there, crisp and with all
  its detail shown. Above 120 it is under one device pixel on every grid of 8 and more
  (the detail cannot show); the trial at 34 lost detail (12.36, "Don't apply"); 80 is the
  median of the drawings in the game (board 79, faces 79, finds 86). This replaces the
  last sentence of the "Not applied" point of 12.36 (a new drawing asked at the seats'
  pixel): new sheets are asked at 80.
- **How it is measured:** on the SHEET, not on the 128-pixel file, where the cutter's
  shrink blurs it (`tool/pixel_pass.py measure` had the table pair backwards).
  `output/lowres_1204/trace_cut.py` runs the cutter into a scratch folder and records
  which sheet piece made each file and at what scale; 876 of 888 files come out the same
  as those in use. Art pixels a square = 128 / (the sheet's pixel x the scale).
- **What is coarse:** 48 drawings under 50 and 64 from 50 to 60, nearly all board
  drawings; no face, figure, floor or overlay. Most visible: the train's facing seats and
  standing berths (34 to 40), the lane rope (35), the haystack, the long bench, the air
  mattress (39 to 46), the finds of `things_2` and the toy drum (42 to 59), and the second
  variants of `objects_variants_1`, `_6` and `_7` (41 to 62), each about half the detail
  of its first variant (the table 112, table_2 56).
- **Drawn again: seven sheets** (tool/sprite_prompts_round9.py section 7), each the same
  drawings at pixels half the size, cut over exactly the files they list:
  `objects_variants_1_fine`, `objects_variants_7_fine`, `objects_variants_6_fine`,
  `things_2_fine` (cut_sheets_round9.cut_fine, the old files kept in output/old/ as
  `<folder>_<name>_before_fine.png`), `objects_long_fine_1` (the seats and the standing
  berths), `_2` (lane rope, haystack), `_3` (air mattress, long bench) (cut_long_sheet,
  `retry` and `replace`).
- **Left as they are:** the second tier (hedges 47, the corner bench, the cat things,
  the cat tunnel, objects_long_61, the standing sofas, tram and fence, 47 to 59) until
  the owner asks; the drawings over 120 (the train's lying berths, trunks and bar, the
  places' drum kit, phone box and bicycle, the cat heads), which look smooth but not out
  of place.
- **The style line of every prompt** (STYLE in tool/write_sprite_prompts.py) said
  "low-resolution retro RPG pixel art" and sheets kept coming back at half the detail of
  the rest; since 2026-12-04 it says "Crisp, detailed pixel art at about 80 pixels per
  map square, clean hard edges, in the spirit of a classic 16-bit RPG".

### 12.38 Crowded drawings: few big things on a top, not many small ones (2026-12-04)

The owner, 2026-12-04: "some of the objects e.g. counters with things on it are way too
detailed, perhaps we can lessen the details, maybe we should regenerate some of those, as
they are too crowded". The audit is `output/crowded_1204/list.md`.

- **The rule from now on: a drawing reads at 40 pixels a square.** Whatever stands on or
  in an object is at most two or three things, each drawn BIG with its own outline and a
  little bare surface round it (a till and one cake dome, not a till, jars, scales, cups
  and a bread board). Why: a square is 27 dp on a 12 x 12 grid on a small phone, about 40
  to 70 device pixels, and there a crowd of small things melts into speckle and the object
  can no longer be named; the clues name objects. Detail of the object itself (planks,
  stitching, the frame of a shelf) is not clutter and stays (12.37: about 80 art pixels a
  square).
- **This refines 12.3** ("a blocking object ... say[s] blocked by being dark and having
  its whole top taken up", 2026-12-01), which the prompts carried as "so that no part of
  its top is free" and which made the tops crowded: a blocking object's top is still taken
  up, every square of it carrying one of the big things, but by few big things.
- **How it was found:** every board drawing (530, base copies left out) measured for
  clutter at phone size (`output/crowded_1204/clutter.py`: edges inside the drawing,
  small patches of a colour foreign to the object, colour spread) and then LOOKED AT on
  contact sheets at 40 pixels a square (`contact_rank_*.png`, `contact_kinds_*.png`,
  `contact_phone_shortlist.png`): the measure puts regular textures (log piles, bamboo,
  ladders, fences) as high as the crowded tops, so the eye decided.
- **Drawn again simpler: five sheets** (tool/sprite_prompts_round9.py section 8, cut by
  `cut_simple` in tool/cut_sheets_round9.py over exactly the files listed, the old ones
  kept as `output/old/<folder>_<name>_before_simple.png`): `objects_simple_1` (shelf,
  luggage racks, serving trolleys, ball baskets, both dinosaur skeletons, drum kit, market
  stall), `objects_long_simple_1` (counter, long table, kitchen worktop),
  `objects_long_simple_2` (work table, drying rack, tool bench), `objects_long_simple_3`
  (kitchen corner counter), `objects_long_simple_4` (corner desk). Each asks for the same object,
  colours and shape, with the two or three things it keeps named.
- **Left as they are** (detailed but legible at 40 pixels): the bookcases and bookshelves
  (the books are the object), clothes racks, ski racks, display cases, service and
  reception counters, long desks, the bar counter, the trunks, the cargo pallets, the
  flower beds, reeds and planters (a regular texture), the dining tables of the train, the
  laundry basket, the desks.

### 12.39 The batch of 2026-12-04 (input/new20): the eleven prompts of all_prompts.txt

The owner dropped eleven sheets with generated names in `input/new20` (2026-12-04), one
for each prompt of `output/prompts/all_prompts.txt` (TODO 226). Each was matched to its
prompt by looking at it (not by its name), copied to `sprites/<sheet>.png`, cut into a
scratch folder first, every cut file looked at (native size, on a dark ground for white
fringe, at 60 and 110 pixels a square) and measured (art pixels a square on the sheet,
`output/lowres_1204/blocks.py`, 12.37), then cut for real; the files replaced are kept in
`output/old/` (`<folder>_<name>_before_fine.png` for the one-square redraws,
`<name>_before_new20.png` for the long ones). Driver and contact sheets:
`output/new20_check/`. No sheet had a white fringe or blobs (transparent sheets).

- **Accepted and cut:** `ui_icons_3` (`icon_vibration`, `icon_vibration_off`, `icon_undo`:
  TODO 192, 222); `objects_train_3` (the three control desks, about 85 a square, and the
  two driver's seats, 88); `objects_long_68` (the control console, four drawings, 2.2 to
  2.5 times as long as thick, its back the window: top lying, left standing); 
  `objects_long_67` (the pile of trunks all four, the mail bags standing, the bar counter
  lying: 1.6 to 2.1, 1.5 and 1.5 times as long as thick, against 1.2 to 1.3 before; 68 to
  95 a square, against 155 to 203); `objects_variants_1_fine` (78 to 128 a square, against
  45 to 62); `objects_variants_6_fine` (91 to 113, against 46 to 65); from
  `objects_long_fine_1` the seats with a table lying (both) and standing (variant 1), 88 to
  94 against 35 to 40; `objects_long_fine_2` (the lane rope 47 to 54 against 35, the
  haystack 69 to 86 against 41 to 43); from `objects_long_fine_3` the long bench (44 to 72
  against 39 to 51).
- **Refused, the old files kept:** `objects_variants_7_fine` and `things_2_fine` came back
  at the same pixel as the drawings they were to replace (40 to 59 and 46 to 57 a square,
  against 41 to 61 and 42 to 68), and the painting and the key changed their shape; the
  air mattress of `objects_long_fine_3` came back coarser (33 to 39 against 42 to 44) and
  lost its ridges; from `objects_long_fine_1` the standing seats of variant 2 were drawn
  lying, and both standing bunk berths are a lying bunk bed seen from the side, 1.2 times
  as tall as wide.
- **How the sheets were cut** (the cutter's line finder needs help on some): the cells of
  `objects_long_67`, `_68` and `objects_long_fine_1` are equal and were split evenly
  (`even`: the trunks' lids, the consoles' edges and the seat backs line up and passed for
  grid lines); `objects_long_fine_3` came with unequal columns and was cut with the line
  share at 0.9 (the bench rails passed for lines); `objects_long_fine_2` came with unequal
  columns and was cut by its lines as it is.
- Still short for their squares, as the cutter warns, but better than the drawings they
  replace: the bar counter lying (1.5 with its stools), the mail bags standing (1.5), the
  haystack standing (1.5, as before).
- **In the cutter since the same day** (tool/sprite_prompts_round9.py section 9): the
  grid settings (`NEW20_EVEN`, `NEW20_SHARE`) and the refusals (`FINE_REFUSED`, skipped by
  `cut_fine`; `LONG_REFUSED` in `variants.NOT_CUT`). With all eleven sheets back in
  `sprites/`, a full run of `tool/cut_sheets.py` into a scratch folder
  (`output/new20_check/full_cut.py`) writes 898 files, 888 byte for byte those in
  `assets/art/`; the others are the hand-edited reeds (the guard looks for the real path)
  and `wide/fallen_tree_v1.png`, changed in the working tree on 2026-12-03 by someone
  else (the cut equals the committed file).
- **Asked again** (`output/prompts/all_prompts.txt`, prompts 6 to 8, after the five
  simpler sheets of 12.38): `objects_variants_7_fine_2` and `things_2_fine_2` (cut by
  `cut_fine` over the same files), `objects_long_fine_4` (the air mattress, the red seats
  standing, both bunk berths standing). Each says first why the first try was refused and
  that the image tool copied the PIXEL SIZE of the attached old sheet: the finer models are
  attached FIRST and named as the pixel to copy, the old sheet only for the object; the
  long sheet spells out what a standing berth and standing seats look like.

### 12.40 The batch of 2026-12-04 (input/new21): seven images for the eight prompts of all_art_prompts.txt

The owner dropped seven sheets with generated names in `input/new21` (2026-12-04) for the
eight prompts of `output/prompts/all_art_prompts.txt` (TODO 226). Each was matched to its
prompt by looking at it (content and grid), copied to `sprites/<sheet>.png`, cut into a
scratch folder first (`output/new21_check/cut_new21.py`, which also measures art pixels a
square on the sheet, 12.37), every cut file looked at beside the one in use at 128, on a
dark ground, and at 40 and 60 pixels a square (`output/new21_check/contact_*.png`), then
cut for real by `tool/cut_sheets.py`: 51 files changed, each byte for byte the one looked
at in the scratch cut; the hand-edited reeds and `wide/fallen_tree_v1.png` kept. The old
files are in `output/old/` (`<folder>_<name>_before_simple.png`; the replaced air
mattresses were kept as `_before_new20` by the last cut). No sheet had a white fringe or
blobs (transparent sheets). **Not come: prompt 5, `objects_long_simple_4` (the corner
desk)**; it stays first in the list.

- **Accepted and cut:**
  - `objects_simple_1`, all eleven (shelf, both luggage racks, both serving trolleys, both
    ball baskets, both skeletons, drum kit, market stall): two or three big things each,
    each object nameable at 40 pixels where the old ones were speckle; 101 to 130 art
    pixels a square. Its long-necked skeleton (126) also replaces the coarse `skeleton_2`
    that `objects_variants_7_fine` was to make finer, so that drawing is no longer asked
    at finer pixels.
  - `objects_long_simple_1` (counter, long table, kitchen worktop) and
    `objects_long_simple_2` (work table, drying rack, tool bench), all 24: few big things,
    readable at 40 where the old tops melted. Still short for their squares, as the cutter
    warns, but a part in every square: the counter lying (1.45 times as long as thick,
    the old 2.3 and 1.6) and the tool bench lying (1.44, the old 1.7); the drying rack
    keeps five toys a shelf, each big and readable.
  - From `objects_long_simple_3`, variant 1 of the kitchen corner counter (all four ways round; 64
    to 65 art pixels a square, the same shape as before).
  - From `objects_long_fine_4`, the four air mattresses: 70 to 89 art pixels a square,
    against 42 to 44, with their ridges and pillow end.
- **Refused, the old files kept:**
  - `objects_variants_7_fine_2` and `things_2_fine_2`, a second time at the same pixel as
    the drawings they were to replace (45 to 61 against 41 to 61; 47 to 61 against 42 to
    68: blocks of 10 to 11 sheet pixels in cells 688 wide); `things_2_fine_2` also came
    with no line between its rows and no frame (the cutter finds 4 x 1 cells), measured by
    hand. The shapes were right this time (the painting lying wide, the key flat). Not put
    in `sprites/`: kept in `output/new21_check/held/` and asked a third time under the same
    names (`NEW21_REFUSED`).
  - Variant 2 of the kitchen corner counter: its cooker rings are not in the corner square (the
    first drawing has none, two pans instead; the second two more rings on an arm) and the
    fourth has its top left quarter empty instead of the bottom left. Asked again alone on
    `objects_long_simple_3_2` (2 x 2), variant 1 attached as the model.
  - From `objects_long_fine_4`, the red seats standing (they read, but the window wall runs
    from grid line to grid line and passed for a line: the cut lost the window) and both
    bunk berths standing, a second time a bunk bed seen from the side. Asked again on
    `objects_long_fine_5` (2 x 2). The berth's own description says "two narrow fold-down
    berths one above the other" (right for the lying drawings); that sheet's prompt lends it
    a standing look (`BERTH_STANDING`: one mattress seen from straight above, not two beds),
    so the prompt no longer says both.
- **How the sheets are cut** (`tool/sprite_prompts_round9.py` section 10): the sheets came
  with cells of unequal width, the lying drawings in wide cells and the standing in narrow,
  and on `objects_long_fine_4` row 1 split unequally and row 2 evenly. A new grid,
  `cells_by_row` in `tool/cut_sheets.py` (spec `by_row`): the rows from the lines near an
  even split (the mattresses' lower edges line up and passed for a line), the columns of
  each row from that row's own lines; on `objects_long_simple_1` and `_2` with the line
  share at 0.9, since the standing worktops' upstands and benches' pegboards are long
  dark lines too (`NEW21_BY_ROW`). `objects_long_fine_5` is not in LONG_SHEETS: it is lent
  for its prompt and its cut (`lent_third`, `cut_third` in `tool/cut_sheets_round9.py`),
  as the simpler sheets are.
- **Asked now** (`output/prompts/all_art_prompts.txt`, five prompts): 1
  `objects_long_simple_4`; 2 `objects_variants_7_fine_2` (seven drawings, the skeleton left
  out) and 3 `things_2_fine_2`, third tries that spell out the size of a block on the
  sheet and ask for a closed box round every cell; 4 `objects_long_simple_3_2`; 5
  `objects_long_fine_5`. If the third tries come back no finer, the next step is the
  owner's: not attaching the coarse sheet at all (twice the image tool copied its pixel).

### 12.41 The X button's icon and a top for every place (2026-12-04)

**Asked** (owner, 2026-12-04): for the X button, "I think we need graphics for the new X
button active or inactive. Maybe the icon should be a pencil drawing an X, to be more clear
in the meaning." For the places, "in cat mode, christmas mode and detective mode we should
have a separate decoration at the top of the screen depending on which setting we are in,
e.g. boat, jungle, school etc... The idea is to improve visual variety"; ruled **"Case
screen only, per place"**; the case's title is no longer in the bar and shows when the
place's strip is tapped. Reason: every case of a mode wears the same bar today; a strip per
place says where the case is at a glance and varies the screen from case to case.

**The sheets**: prompts 6 to 14 of `output/prompts/all_art_prompts.txt`, after the five
still owed of 12.40; prompts in `tool/sprite_prompts_round10.py`, joined to the list by
section 11 of `tool/sprite_prompts_round9.py` (that file nears its cap, and
`write_sprite_prompts.py` is at its cap).

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 6 | `ui_icons_4` | 2 x 1, 16:9 | X mode off, X mode on | ui_icons_1, _2, _3 | `ui/icon_x_mode.png`, `ui/icon_x_mode_on.png`, 128 x 128 |
| 7-9 | `place_tops_detective_1` to `_3` | 1 x 4, 16:9 | home, beach, forest, city; farm, school, train, ship; camp, hotel, park, museum | ui_tops, ui_panels | `ui/place_tops/<id>.png` |
| 10-11 | `place_tops_cats_1`, `_2` | 1 x 4, 16:9, the last row of `_2` empty | home_cat, farm_cat, flowers, paris; flats, catcafe, rooftops | ui_tops, ui_ornaments_cats_2, ui_panels | `ui/place_tops/<id>.png` |
| 12-14 | `place_tops_christmas_1` to `_3` | 1 x 4, 16:9 | cabin, workshop, stable, village; wintertown, wintercity, ski, frozenlake; grandma, snowtrain, winterpark, school_xmas | ui_tops, ui_ornaments_christmas, ui_panels | `ui/place_tops/<id>.png` |

**The icon**: a pencil lying diagonally, its tip at the lower left touching the end of a
smaller bold X; the pencil is the big shape so that it never reads as the lone X of
`icon_close`. **Off** (`icon_x_mode`) cream like the icons at rest; **on**
(`icon_x_mode_on`) the same outline lit as the hint's bulb is (golden pencil, brick-red X,
three cream rays from the tip). Reason: the game's pairs (sound, vibration) are one object
in one place with the marks and colours changed, and the two must be told apart at 24 px.
Not a red bar for off: the button turns a way of tapping on and off; nothing is muted.

**The places**: 31 strips, every SettingDef of `settings.dart` (12), `cats.dart` (7) and
`christmas.dart` (12) once. The five Detective places the cats share as they are (park,
city, school, ship, beach) are drawn once, on the Detective sheets, warm enough for the
caramel bar too. Reason: one SettingDef, one top; the owner may ask for cat versions later.
Palettes: Detective sober (browns, brass, muted greens), Cats cosy (cream, peach, honey),
Christmas snowy (pale blue-white snow, warm lights, pine and berry). `check_places` in the
prompt module stops the prompt writer when a place of those files has no strip (or a strip
no place), so a place added to a pack asks for its top.

**How a strip is drawn**: about eight times as wide as tall, drawn ONCE across the width of
the case screen (about 45 dp tall on a 360 dp phone; the mode band is 32), not repeated as
the mode tops are. Reason: its motifs (a life ring, an anchor) would repeat four times in a
repeated strip (12.28). One continuous base (rail, fence, shelf, sand, snow, garland) from
end to end, its ends cut straight as if it ran past the screen's edges; three to five big
motifs on it, seen from the front; nothing behind them, so the bar's colour shows through;
no people, faces or animals (the cats are the people of Cats mode), no find of any mode,
no text. The prompt names each sheet's bar colour (oxblood, caramel, pine) so that the
motifs are light and middle tones with a dark outline.

**To cut when they come** (no cut code yet; agent): a place sheet is 1 column x 4 rows;
rows split on the three horizontal lines, near an even split (`even`: a rail or a shelf is a
long straight dark line and must not pass for a grid line); each row's drawing cleared of
white or black ground and cropped to its drawing (alpha box); scaled to 768 pixels wide
with nearest-neighbour, its height following its own ratio (no stretching); written to
`assets/art/ui/place_tops/<setting id>.png` in the order of the table; an empty row (the
fourth of `place_tops_cats_2`) skipped; the cutter prints each strip's ratio and warns
outside 6:1 to 11:1, and writes `place_tops.json` (width, height per id). The icon sheet is
cut as `ui_icons_3` is (`cut_objects`, folder `ui`, 2 x 1, `even`, 128 x 128). **Wiring**
(agent, after the cut): the case screen lays its place's strip along the top of its bar,
over the full width, in place of the mode's band there (the lists and doors keep the mode's
top); a tap on it shows the case's title; no strip, no change. The X button swaps
`icon_x_mode` and `icon_x_mode_on` with its state, as the menu swaps the sound icons.

Run with nothing delivered: the prompt writer exits 0, `all_art_prompts.txt` holds 14
prompts ("FOR THE OWNER: 14 prompts"), the five of 12.40 first; no file of `assets/`,
`sprites/` or `lib/` changed. (Since 12.42 it holds 15.)

### 12.42 No boat on the Ship's decks: a coil of rope and an anchor winch (2026-12-04)

**Asked** (owner, 2026-12-04, problem 79, `input/problem79.jpeg`: a lifeboat drawn in the
Ship's Bow, Romanian "Provă"): "for the decks i think we shouldn't show boats, maybe for
"prova"/"pupa" in Romanian we could use different objects that normally stay on the deck,
like rope". Ruled **"No boat; add deck things"**: the lifeboat leaves the Bow; two new deck
objects for the Bow and the Deck, a **coil of rope** (one square, one can be on it) and an
**anchor winch** (a windlass; one square, blocks). Reason: a whole boat standing on a ship's
deck reads as a boat in the sea, not as a thing on board; rope and a winch are what a deck
holds, and with them the open decks keep enough kinds without the lifeboat.

**The sheet**: prompt 15 of `output/prompts/all_art_prompts.txt`, after the fourteen still
owed of 12.40 and 12.41; prompt in `tool/sprite_prompts_round10.py` (section 3, `DECK`),
joined to the list by that module's `SHEETS`, `prompts` and `notes`.

| # | Sheet | Grid, ratio | Cells | Attach | Cut to |
|---|---|---|---|---|---|
| 15 | `objects_deck` | 2 x 2, 1:1 | rope coil v1, v2; anchor winch v1, v2 | objects_indoor (crate, barrel), objects_long_45 (cargo pallet, cargo net), objects_long_12 (ladder), objects_sit | `objects/rope_coil.png`, `_2`; `objects/anchor_winch.png`, `_2` |

**Since 2026-12-11 the deck hatch** takes the rope coil's place on both ships (owner: "The
rope still looks like shit. Maybe we can draw something else instead?", then by multiple
choice the deck hatch): the files moved to `objects/deck_hatch.png` and `_2`, holding the
rope's drawings until the deck hatch is drawn (prompt in `tool/write_sprite_prompts.py`).
What follows is the rope coil as it was drawn.

**Drawn as**: the rope coil a FLAT spiral of thick twisted hemp rope, its loose end lying
out, light and low with a plain middle (an object to be on, 12.3); variant 2 cream rope
with a blue marker strand. The winch a heavy iron drum between two side frames on a low
base, a chain wound round it, a gear wheel and crank handles, dark and full (it blocks);
variant 2 bottle green with a brass lever. Two variants each because every one-square
object has two (`objectName`, `lib/widgets/art.dart`: variant 1 is `_2`). Risks named in
the prompt: the coil must not read as the cats' BALL OF WOOL (the Ship is a place of Cats
too: a flat spiral of thick rope, never a round ball of soft yarn), a rug or a basket; the
winch not as the barrel, a cannon or the ship's wheel; no boat; no find of any mode. Kind
ids `rope coil` and `anchor winch` (files with underscores), let pass by the prompt
writer's check of `settings.dart` (`ruby.ONE_KINDS`) so that `lib/data/` may name them.

**To cut when it comes** (agent): `cut_objects`, folder `objects`, 2 x 2, `even` (the
winch's straight frames must not pass for grid lines), 128 x 128, as `objects_train_3`
(`cut_engine` in `tool/cut_sheets_round9.py`); since 12.43 `cut_deck` there.

**The data change, once drawn** (GEN-064: the data waits for the drawings; made on
2026-12-04, 12.43): in the `ship` SettingDef of `lib/data/settings.dart` two new one-square
kinds, the rope coil (`sit: true`) and the anchor winch (`sit: false`); the **Bow** allows
the rope coil and the winch **instead of** the lifeboat; the **Deck** gains both (whether
the lifeboat also leaves the Deck: the owner's words say "the decks"; to ask); names in
every language (English to approve); `docs/Settings.md` Ship. The Ship cases of
**Detective and Cats** are made again then (the Ship is in both packs), and the books.
TODO 239.

Run with nothing delivered: the prompt writer exits 0, `all_art_prompts.txt` holds 15
prompts ("FOR THE OWNER: 15 prompts"), `objects_deck` last; no file of `assets/`,
`sprites/` or `lib/` changed.

**Rulings after the prompt (owner, 2026-12-04):** the lifeboat leaves the Deck too ("Yes, no boat on any deck"); the players read the two objects as "rope" and "anchor" (Romanian "frânghie" / "ancoră"), not "coil of rope" / "anchor winch"; the file names `rope_coil` and `anchor_winch` stay.

### 12.43 The batch of 2026-12-04 (input/new23): the six object sheets

The owner dropped fifteen images with generated names in `input/new23` (2026-12-04) for
the fifteen prompts of `output/prompts/all_art_prompts.txt`; the icon and the eight place
sheets are 12.43b. The six object sheets were matched by look (12.40's way): copied under
their prompt names to a scratch `sprites/`, cut into a scratch folder and measured
(`output/new23_objects/cut_new23.py`, art pixels a square on the sheet, 12.37), every file
looked at beside the one in use at 128, on a dark ground and at 40 and 60 pixels a square
(`output/new23_objects/contact_*.png`), then the accepted ones copied to `sprites/` and cut
for real by `tool/cut_sheets.py`: 19 files, each byte for byte the one looked at; nothing
else of `assets/art/` changed. Old files in `output/old/` (`things_<name>_before_fine.png`,
`christmas_lost_toy_drum_before_fine.png`; the kitchen corner counter, seats and berths were kept by
earlier cuts). No white fringe or blobs (transparent sheets).

| Image | Prompt | Verdict |
|---|---|---|
| `Pixel_art_game_sprite_sheet_59daf860_2K.png` | 3 `things_2_fine_2` | accepted |
| `Corner_counter_pixel_art_sheet_6ee0ea68_2K.png` | 4 `objects_long_simple_3_2` | accepted |
| `Pixel_art_game_objects_sheet_aed2c3a4_2K.png` | 5 `objects_long_fine_5` | accepted |
| `Create_pixel_art_ship_objects_b763bfa1_2K.png` | 15 `objects_deck` | accepted |
| `Pixel_art_sheet_drawings_b0c717ac_2K.png` | 2 `objects_variants_7_fine_2` | refused |
| `Corner_desk_pixel_art_sheet_6e91fd4c_2K.png` | 1 `objects_long_simple_4` | refused |

- **Accepted and cut:**
  - `things_2_fine_2`, the third try, all eight (crown, pocket watch, painting, gold coin,
    diamond ring, key, piggy bank, the lost toy drum): 98 to 129 art pixels a square, against
    42 to 68, blocks of about 5 sheet pixels; the grid closed this time. The key lies flat.
    Noted, not refused: the painting is a framed landscape propped up at a slant, nearly as
    tall as wide (the old one lies wide); it reads as a painting at 40 pixels.
  - `objects_long_simple_3_2`, variant 2 of the kitchen corner counter, all four ways round: the
    three cooker rings in the corner square, one pan on one arm, the loaf on its board on the
    other, each empty quarter where asked; the same shape and view as variant 1. 48 art
    pixels a square, coarser than variant 1 (64), but not seen to matter at 40 and 60.
  - `objects_long_fine_5`, the red seats standing and both bunk berths standing: 102 to 120
    art pixels a square (against 35 to 40), the berths at last one mattress seen from above,
    pillow at the top, ladder at the foot; the window and carriage walls kept. Cut `even`
    (`lent_third`): the window wall of the seats, a long dark line from the top of its cell,
    passed for a grid line and the first cut lost it, as in input/new21.
  - `objects_deck`, all four: two flat spirals of twisted rope (hemp; cream with a blue
    strand), light, low, a plain middle, not a ball of wool; two dark iron winches on a red
    base with a chain (the second green with a brass handle), not a barrel or a cannon. 97
    to 103 art pixels a square. Cut by `cut_deck` (`tool/cut_sheets_round9.py`, 2 x 2,
    `even`) to `objects/rope_coil.png`, `_2`, `objects/anchor_winch.png`, `_2`.
- **Refused, the old files kept** (not in `sprites/`; in `output/new23_objects/held/`):
  - `objects_variants_7_fine_2`, a third time at the same pixel (47 to 61 art pixels a
    square, blocks of 10 to 11 sheet pixels, against 41 to 61). Asked a fourth time with
    `things_2_fine_2`, which came right under the same words, attached first as the pixel to
    copy (`NEW23_REFUSED_FINE`, section 12 of `tool/sprite_prompts_round9.py`). Not done
    without the owner: leaving out the coarse `objects_variants_7` (12.40's next step).
  - `objects_long_simple_4`, the corner desk (its first coming): all eight in a diagonal,
    isometric view with slanting edges, not the game's view from the front and above; arms a
    third of the square thick, so the L is not three equal squares (the cutter: a third of
    the empty quarter drawn on in the two "top right empty" drawings, a wedge 1.6 times as
    wide as tall); one drawing with two screens. Asked again with the accepted corner
    counter (`objects_long_simple_3`) attached first as the model of shape and view
    (`NEW23_DESK_REFUSED`, `NEW23_DESK_WORDS`).
- **The data** (12.42; owner 2026-12-04, "Yes, no boat on any deck"): the `ship` SettingDef
  has `rope coil` (code `p`, one can be on it) and `anchor winch` (code `a`, blocks); the Deck
  and the Bow allow both; the lifeboat left both and the ship (its drawings stay;
  `RETIRED_KINDS` lets the prompt writer pass it). English "rope" / "anchor", Romanian
  "frânghie" / "ancoră" (owner); French "corde" / "ancre", Spanish "cuerda" / "el ancla",
  Polish "lina" / "kotwica", Portuguese "corda" / "âncora" (agent drafts, TODO 142). The cat
  table: a cat can be on the rope, not on the anchor. The Deck and the Bow keep two long kinds
  (`fewLong` in `test/data/mapping_test.dart`, `FEW_LONG` in the prompt module). Packs made
  again: 48 Detective cases (the 8 Ship cases of each level) and 47 of the 48 Ship cases of
  Cats changed; Christmas unchanged; the books of Detective and Cats made again (5 cases each).

Run with all this: the prompt writer exits 0 and `all_art_prompts.txt` holds 3 prompts: the
corner desk (second try), `objects_variants_7_fine_2` (fourth try) and
`place_tops_christmas_3` (12.43b).

### 12.43b The batch of 2026-12-04 (input/new23), the X icon and the place tops

The owner dropped fifteen images in `input/new23` (2026-12-04) for the fifteen prompts of
`output/prompts/all_art_prompts.txt`. This part is prompts 6 to 14 (12.41); the object
sheets (prompts 1 to 5 and 15) are another agent's (12.43). Each was matched to its prompt
by looking at it (all nine came on a transparent ground with black grid lines), copied to
`sprites/<sheet>.png`, cut into a scratch check first (`output/new23_check/check.py`:
every strip laid on its bar colour at 360 dp, `strips_<mode>.png`), then cut for real by
`tool/cut_sheets_round10.py`, run from `tool/cut_sheets.py` through `cut_sheets_ruby.py`.

| Image in input/new23 | Sheet | Verdict |
|---|---|---|
| `Pixel_art_button_icons_384b38d8_2K` | `ui_icons_4` | accepted, both |
| `Pixel_art_detective_game_strips_403b4f96_2K` | `place_tops_detective_1` | accepted, all four |
| `Pixel_art_detective_game_strips_c1f35999_2K` | `place_tops_detective_2` | accepted, all four |
| `Pixel_art_decorative_strips_sheet_cf25f0a8_2K` | `place_tops_detective_3` | accepted, all four |
| `Pixel_art_game_strips_sheet_33342aaf_2K` | `place_tops_cats_1` | accepted, all four |
| `Pixel_art_game_strips_86c1b477_2K` | `place_tops_cats_2` | accepted, three (the fourth row empty, as asked) |
| `Christmas_pixel_art_strips_sheet_c677e193_2K` | `place_tops_christmas_1` | accepted, all four |
| `Pixel_art_Christmas_strips_sheet_eecc9904_2K` | `place_tops_christmas_2` | accepted, all four |
| `Christmas_pixel_art_strip_sheet_b9f6da10_2K` | `place_tops_christmas_3` | **refused whole** |

- **The icon** (`ui/icon_x_mode.png`, `icon_x_mode_on.png`, 128 x 128, cut as
  `ui_icons_3`): the pencil big, the X small at its tip, never the lone X of `icon_close`;
  off cream, on a golden pencil, a brick-red X and three cream rays. Both read apart at 24
  and 28 px on the oxblood bar (`output/new23_check/icons.png`). Each drawing is fitted to
  its tile, so the lit one (rays included) stands a little smaller than the off one; not
  seen to matter at 28 px.
- **The strips accepted** (27, `ui/place_tops/<setting id>.png`, 768 px wide,
  `place_tops.json`): ratios 7.39:1 (hotel) to 10.28:1 (ship), none outside 6:1 to 11:1;
  no text, no people or animals, nothing that reads as a find of any mode, the base from
  end to end. Noted, not refused: the Paris strip has no Eiffel Tower (the bistro awning,
  the iron balcony and the croissant say "café street"); the cats' farm strip is two bands
  (barn eaves over a fence) in one row; the hotel's burgundy valance is close to the oxblood
  bar but its gold rail, fringe and tassels carry it; the cat café's wicker basket has cat
  ears, as asked, and no face; the porthole of the Ship sits in a square brass plate (not a
  pocket watch).
- **Refused: `place_tops_christmas_3`** (grandma, snowtrain, winterpark, school_xmas): every
  strip drawn on a painted band of dark green behind its motifs (the bar's colour copied as
  a rectangle), and soft pale glow discs round the lamps; on the real pine bar the band
  shows as a box of another green and the glows as pale blots (the prompt: "ONLY the base
  and the motifs ... no frame", no gradients). Not put in `sprites/`: kept in
  `output/new23_check/held/` and asked again under the same name (`TOPS_REFUSED` in
  `tool/sprite_prompts_round10.py`, the "Second try" line). Until it comes those four
  places keep the mode's top.
- **How a place sheet is cut** (`tool/cut_sheets_round10.py`, the spec of 12.41): the rows
  from the lines near an even split (`even_cells`), each row's drawing cropped to its alpha
  box (8 px in from the lines), scaled to 768 wide nearest-neighbour at its own ratio, an
  empty row (under 1% drawn) skipped, each ratio printed with a warning outside 6:1 to
  11:1; a strip refused on a sheet otherwise taken goes in its `TOPS_REFUSED` and is not
  cut.
- **Wired** (APP-UX-022, APP-UX-015): the case screen lays its place's strip on top of its
  bar, in place of the mode's top, over the whole width at the strip's own ratio
  (`placeTopOf`, `placeTopHeight`, `PlaceTopStrip` in `lib/widgets/ui_art.dart`;
  `caseBarLook` in `lib/screens/case_bar.dart`): 35 to 49 dp tall at 360 wide, 40 to 56 at
  411, at most 64 (`placeTopMax`; a wider screen gets the strip centred at that height). It
  lies in the band above the buttons' row and never on it; it takes no touch, so a tap on
  it falls to the bar and shows the title. The lists and the doors keep the mode's top. The
  X button draws the cut icons; `XModeStandIn` stays for when they are not loaded.
  Pictures: `output/shots/place_tops/` (13 places, X off and on and the title, 360x780 and
  411x914), contact sheets `output/shots/place_tops_contact_a.png` (off), `_b.png` (on).
- **Run note**: the cut files vanished once from `assets/art/ui/` while another agent
  worked in the tree (2026-12-04); cut again by `cut_sheets_round10.cut_all`. A full run
  of `tool/cut_sheets.py` makes them again from `sprites/`.

### 12.44 Each drawing at its own resolution: the normalise run (2026-12-05)

The owner, 2026-12-04: "decrease sprite size" (each drawing at its own resolution); on the
trial (`output/normalise_try/`), "Yes, at the end, as tried"; 2026-12-05: "yes, run the
normalise now", before the last sheets of TODO 226 are cut, so that the cutters' hook
matters: a later cut comes out at its own size.

- **Run on `assets/art`** by `tool/normalise_art.py run` from the backup
  `output/art_backup_2026-12-05/` (the 128-a-square files), then `check` (934 files, 0
  wrong). 31.0 MB to 7.2 MB (77 % smaller): board art 24.3 to 3.1 MB, faces 1.29 to 0.22,
  figures 0.47 to 0.08, finds 0.66 to 0.09, floors 0.41 to 0.13, overlays 0.16 to 0.03,
  `ui/` 3.76 to 3.49 (lossless only, `place_tops/` among them). Settings as tried:
  - a drawing under 60 art pixels a square is stored on its own grid (16 to 59 a square;
    145 board drawings and 6 finds); the rest at 80 a square. Reason: between 60 and 84
    the 128 file cannot give the grid back (the wood floor lost its seams, the glasses
    came out jagged, trial of 2026-12-04);
  - the ball baskets kept at 128 (`KEEP`): their wire mesh aliases at 80 into a tangle;
  - floors not snapped to their colours: their straws and seams are not flat colours;
  - no zopfli: ten times slower, no smaller; oxipng (`pyoxipng`) at level 6;
  - the hand-edited reeds and `wide/fallen_tree_v1.png` (`HAND_EDITED`) brought down
    from their files as they are.
  - The measure of each drawing's pixel is `output/lowres_1204/measure.csv` (taken on the
    sheets); a file cut again since it (96, by bytes against the trial's snapshot) is
    measured on itself.
- **`assets/art/sizes.json`**: each file's squares, pixels a square, how it was made and
  how close it is to the 128 file. Not shipped (pubspec lists only the folders).
- **The cutters' hook**: `save_png` in `tool/cut_sheets_extra.py` calls
  `normalise_art.on_save` for every file of the board, the faces, figures, finds and looks
  (not `ui/`, not files outside `assets/art`); `fit`, `on_chart` and `cut_floors` in
  `tool/cut_sheets.py` note the piece's pixel on the sheet (`note_source`) before it is
  shrunk; `main` merges what it wrote into `sizes.json`. The other cutters
  (`cut_sheets_round8`, `_round9`, `_round10`, `_ruby`) write through `save_png` and so
  get the hook; their own writes are `ui/` drawings (icons, panels, place tops) or files
  outside `assets/art` (launcher icons, the store banner). `tool/cut_icon.py` is not
  board art.
- **The game is unchanged**: every painter draws the whole image into its rectangle with
  the nearest pixel (APP-UX-019). `test/widgets/art_test.dart` checks the shapes (a square
  per square, an L of 2 x 2 under `wide/`, 16 to 128 a square).
- **Pictures** (411 x 914 at 2.625, before left or above): `output/normalise_run_2026-12-05/`
  `compare_*.png`, `crop_*.png` (the grid at 1:1), `zoom_train_wood.png`. At phone size
  the two are hard to tell apart. Seen worse at 2x: the wood floor's plank seams fainter
  (as in the trial), and the second-class seat's cushion seams gone
  (`wide/seat_pair_table_v1.png`, own grid at 56); the owner to judge on the phone
  (TODO 220).

### 12.45 The batch of 2026-12-05 (input/new24): three images for the three prompts

The owner dropped three images in `input/new24` (2026-12-05) for the three prompts of
`output/prompts/all_art_prompts.txt`, matched by look. Rulings by question the same day.

| Image | Prompt | Verdict |
|---|---|---|
| `Pixel_art_corner_desk_sheet_4d363ae9_2K.png` | 1 `objects_long_simple_4` | oak row accepted, cream row refused |
| `Pixel_art_objects_sheet_c0500b95_2K.png` | 2 `objects_variants_7_fine_2` | refused |
| `Pixel_art_Christmas_strips_a608bcf3_2K.png` | 3 `place_tops_christmas_3` | refused |

- **The corner desk** (owner: "Cut oak, re-ask cream"): the oak row is drawn as asked
  this time, from the front and above with every edge straight, one screen, one lamp and
  one stack of books; its upright arm is about a third of the square thick (the flat arm
  half), taken as it is. Cut over `wide/corner_desk.png` and `corner_desk_*1.png` (80 a
  square, through the cutters' hook of 12.44) via a scratch cut
  (`output/new24_check/cut_new24.py`, looked at in `desk_old_new.png` and at 40 pixels a
  square in `desk_old_new_40px.png`), the old files kept in `output/old/`. The cream row
  is refused (two drawings slanted, one with two screens, two with none: `NOT_CUT`,
  section 13 of `tool/sprite_prompts_round9.py`) and asked again on a 2 x 2 sheet of its
  own, `objects_long_simple_4_2`, with the oak row as the model.
- **objects_variants_7_fine_2** (owner: "Refuse both, re-ask"): a sheet of OTHER objects
  came back (control desks and pilot seats in a slanted view). Asked a fifth time, saying
  to draw only the seven drawings named.
- **place_tops_christmas_3** (same ruling): four generic garlands came back, none of the
  four places, with stars, stockings, a wreath and figures with faces, all on the
  forbidden list. Asked a third time (`TOPS_REFUSED_AGAIN`,
  `tool/sprite_prompts_round10.py`).
- The two refused sheets are kept in `output/new24_check/held/`; `sprites/` holds only
  `objects_long_simple_4.png`.

### 12.46 The batch of 2026-12-05 (input/new25), and new shop and room objects

**input/new25.** The owner dropped three images (2026-12-05) for the three prompts of
12.45 and accepted all three the same day. Matched by look, scratch-cut and looked at first
(`output/new25_check/cut_new25.py`, `fine_old_new.png`, `desk_oak_cream.png`,
`tops_on_bar.png`), then copied to `sprites/<prompt>.png` and cut for real by
`output/new25_check/cut_real.py`: it points the cutter at a folder holding only these three
sheets, so that no other sheet is cut again, runs `cut_fine`, `cut_simple`
(`tool/cut_sheets_round9.py`) and `cut_place_tops` (`tool/cut_sheets_round10.py`) through the
cutters' hook (12.44), and merges the 11 board files into `assets/art/sizes.json` as
`cut_sheets.main` does. A hash of every file of `assets/art/` before and after: exactly the
15 files below and the two tables changed, nothing else; `py -3 tool/normalise_art.py check
--src assets/art`: 934 files, 0 wrong. A full run of `tool/cut_sheets.py` makes the same
files from `sprites/`.

| Image | Prompt | Cut to |
|---|---|---|
| `Pixel_art_sheet_creation_356bf1c1_2K.png` | `objects_variants_7_fine_2` (fifth try) | `objects/cow_2`, `pig_2`, `duck_2`, `swim_ring_2`, `beach_ball_2`, `swing_2`, `umbrella_2`: 91 to 127 art pixels a square on the sheet (against 41 to 61), stored at 80 |
| `Christmas_pixel_art_strips_sheet_0a01d5c1_2K.png` | `place_tops_christmas_3` (third try) | `ui/place_tops/grandma` (7.69:1), `snowtrain` (6.64:1), `winterpark` (8.08:1), `school_xmas` (7.89:1), 768 wide; `place_tops.json` |
| `Pixel_art_corner_desk_sheet_ff34d23f_2K.png` | `objects_long_simple_4_2` (third try, cream only) | `wide/corner_desk_ne2`, `nw2`, `se2`, `sw2`: 47 to 48 art pixels a square, stored on their own grid (12.44) |

- Old files in `output/old/` (`objects_<name>_2_before_fine.png`,
  `wide_corner_desk_<w>2_before_simple.png`). The refusals of the earlier rounds name the
  earlier sheets (`FINE_REFUSED`; `NEW24_LONG_REFUSED` of `objects_long_simple_4`;
  `TOPS_REFUSED` of the cutter is empty), so none stopped these cuts (section 14 of
  `tool/sprite_prompts_round9.py`).
- Noted, not refused (owner: "Accept it"): the cream desk is coarser than the oak one (47
  against 80 a square) and its screen is edge-on in three of the four drawings; the Snow
  Train strip is the tallest (116 of 768) with a solid red carriage side.
- Pictures: `output/new25_check/contact_objects_40.png` (old above new, 40 and 60 a square,
  grass and sand), `contact_desk_40.png` (oak, old cream, new cream), `contact_tops_360.png`
  (on the pine bar at 360 dp); the game's screens at 411 x 914
  (`output/new25_check/render_test.dart`, `shots/`, composed in `shots_tops.png`,
  `shots_desks.png`, `shots_objects_a.png`, `_b.png`): the four strips lie on the case bar;
  the brown cow (`cow_2`) shows beside the first cow on a farm. No rendered case happened to
  draw the cream desk; it is seen in the contact sheet only.
- **For lib/ and test/** (not this round's to change): `test/screens/place_tops_test.dart`
  still lists grandma, snowtrain, winterpark and school_xmas as refused (no strip) and uses
  grandma as the place without a strip; with the strips cut, that test fails until it is
  brought up to date (no place of the packs is now without a strip).

**New shop objects** (owner, 2026-12-05, problems 82 to 84: "chocolate shop has a counter with
bread which doesn't make sense ... coffee house has a counter with bread ... there are two
display cases in the toy store and in the chocolate shop. There is also an old stove in the
chocolate shop ... we should use specific objects"; ruled "New shop objects"). Reason: the
general counter (a till and a loaf; a cake dome and a coffee machine) and the display case
stood in every shop, so the shops did not read as themselves.

**New room objects** (owner, 2026-12-05: "Approve all" on the room audit,
`output/audit_1205/objects_by_area.md`, its table "New objects to draw (one list)"; the audit
itself under the ruling "Yes, all modes"). Reason: the same, room by room in all three modes;
the audit also found the display case holding a crown (a find of Detective mode), so every
new prompt carries the full forbidden-finds list of 12.41 (`NO_FIND`).

Both are in `tool/sprite_prompts_round11.py`, wired in by section 14 of
`tool/sprite_prompts_round9.py`; seven prompts in `output/prompts/all_art_prompts.txt`:

| Sheet | Objects | Squares, footprint | Cut to |
|---|---|---|---|
| `objects_long_shops_1` | shop counter (a till and paper bags, no bread), praline counter, coffee bar (espresso machine and grinder) | 2, block | `wide/<name>_h1 ... _v2` |
| `objects_long_rooms_1` | pastry case, canteen counter (canteens), bank teller counter | 2, block | `wide/<name>_h1 ... _v2` |
| `objects_long_rooms_2` | vanity unit, larder shelves, wrapping table (nothing wrapped: a present is a find) | 2, block | `wide/<name>_h1 ... _v2` |
| `objects_long_rooms_3` | corner cafe counter (cake dome, coffee machine, cups; no hob, no sink) | 3 round a corner, block | `wide/corner_cafe_counter_ne1 ... sw2` |
| `objects_shops_1` | chocolate fountain, sweet-jar shelf, coffee-bean sacks (one can be on them), cake stand, toy shelf (boxes only, no toy) | 1 | `objects/<name>.png`, `_2` |
| `objects_rooms_1` | bread oven, bread rack, flower stall, spice sacks, safe (shut), ship's wheel (`ship_wheel`) | 1, block | `objects/<name>.png`, `_2` |
| `objects_rooms_2` | deckchair, camp chair (one can be on them), saddle rack, washstand | 1 | `objects/<name>.png`, `_2` |

- House style of the earlier object prompts: two variants each, the view from the front and
  above, about 80 art pixels a square (`objects_long_22`, `_60` attached first for the long
  sheets; `objects_deck`, `objects_variants_7_fine_2` for the one-square ones), few big
  things, and each object told apart from the general one it replaces (the counter, the
  service desk, the display case, the bar counter, the plain shelf, the stove, the red
  sack, the mail sacks), all attached as what NOT to draw.
- The spice sacks are on the room sheet, not beside the coffee-bean sacks (the audit allowed
  either): there they fill the sheet's twelve cells, and each sheet's Why line names one
  ruling. Their footprints differ too (the coffee sacks lie flat and can be sat on, the
  spice sacks stand open and block).
- The coffee-bean sacks' "one can be on them" is the art side's choice (the owner named no
  footprint), as for the serving trolley (12.31): lib/data/ follows or overrules.
- The data waits for the drawings (GEN-064). The long kinds are proposed for their rooms in
  `long_objects_plan.json` (`LONG_ADD` of the module: the Toy Shop the shop counter, the
  Chocolate Shop the praline counter, the Coffee House the coffee bar; the audit's rooms for
  the rest); the one-square kinds' rooms are in each sheet's Why line.
- Cutting: the long sheets are `LONG_SHEETS` entries (`service`, `even`) cut by
  `cut_long_sheet`; the one-square sheets by `cut_shops` in `tool/cut_sheets_round10.py`
  (`even`, an empty cell skipped). New files only.
- More objects (a later audit) go in a new entry of `BATCHES` with its own sheets, never into
  a sheet that has arrived (the module's docstring).

### 12.47 The toy counter (2026-12-05)

**Why** (owner, 2026-12-05, problem 85: "The museum display case for the toy store still
doesn't make sense"; ruled "Out now + toy counter"): the display case is drawn as a museum
case, a vase and a crown on velvet (`objects_long_19`), so it left the Toy Shop and every
other room that is not a museum's at once, in all three modes (docs/Settings.md, "The display
case leaves the shops"). The Toy Shop's counter is the service desk until this drawing
comes; then the toy counter is its own kind and its must (TODO 244).

**The prompt:** batch `toys` of `tool/sprite_prompts_round11.py` (`TOYS_LONG`), a sheet of its
own, `objects_long_toys_1`, so that no sheet already written changes; in
`output/prompts/all_art_prompts.txt`.

| Sheet | Object | Squares, footprint | Cut to |
|---|---|---|---|
| `objects_long_toys_1` | toy counter: a wooden shop counter with a till, two closed toy boxes (one plain shape each) and three plain wooden blocks | 2, block | `wide/toy_counter_h1`, `_v1`, `_h2`, `_v2` |

- **2 x 2 cells** (h1 v1 / h2 v2, aspect 1:1): the writer has no 4 x 1 sheet, and a sheet of
  one straight object is laid out this way (`_long_grid`); the cutter reads the grid from the
  sheet's spec.
- **Nothing that looks like a find.** The boxes are closed plain cardboard, not presents (no
  ribbon, bow, paper or tag); no toy is shown (no train, drum, teddy, doll, ball: Christmas
  finds include toys, the toy train, the drum, presents, stars, stockings); the full
  forbidden-finds list (`NO_FIND`) follows, with a line saying the closed boxes and the plain
  blocks are the only toy things allowed. Told apart from the display case, the counter, the
  service desk and the plain shop counter of `objects_long_shops_1`.
- Two variants: honey wood with a red front and a brass till; pale wood with a sky-blue front
  and a cream till.
- The same run brought the writer back to a clean exit: the trunk (out of the Detective trains
  since the room audit, drawn for the cats' Rooftops) is let pass as retired from
  `settings.dart`; the Snow Train's Second Class and Dining Car are on the art plan's
  `FEW_LONG`; the waiting London Pub's plan has the bar counter (all three left behind by the
  room audit of 2026-12-05; before, `tool/write_sprite_prompts.py` stopped with "disagree").

### 12.48 The UI icons again, all on one sheet, as bold pixel glyphs (2026-12-05)

**Why** (owner, 2026-12-05: "Ui icons should be clear and easy to understand when seen from far
away. They should have very few details and be more minimalistic. Regenerate ui icons all in
one grid for visual consistency."; ruled "Bold pixel glyphs"): the icons came on four sheets
over four days (`ui_icons_1` to `_4`; 12.10, 12.41), each with its own amount of
detail; at 24 to 32 pixels on a phone the shading and small parts of the older ones turn to
speckle. One sheet drawn at once gives one line weight and one size.

**The prompt:** `ui_icons_bold` in `tool/sprite_prompts_round12.py` (joined at the end of
`tool/sprite_prompts_round11.py`, so that `tool/write_sprite_prompts.py`, at its line cap,
does not change); in `output/prompts/all_art_prompts.txt`.

- **Every icon and mark the game shows, 28 on a 6 x 5 sheet** (aspect 6:5, square cells, the
  last two empty): the 23 `icon_*` names of `UiArt` (`lib/widgets/ui_art.dart`), among them
  `icon_about`, which is not drawn yet, and the five marks of the checklist and the list
  (`mark_check_tick`, `_cross`, `_open`, `mark_wrong_place`, `mark_solved`). Left out: the
  panels, paper, bars, tops, ornaments and place tops, the stamps, bursts and ribbon, the
  magnifying glass (a picture laid on the grid, not a glyph), the badges (not drawn by the
  game since 2026-12-03), the lock and the star (no screen shows them); fonts are not art.
- **The style:** the same square-pixel art, each icon one thick cream shape with one dark
  outline 2 to 3 art pixels thick, two colours and three at most (the green tick, the red
  cross, bars and triangle, the gold medal), no shading, no small parts, every stroke at least
  an eighth of the icon; readable at 24 x 24 from arm's length. The meanings are those of the
  icons in use (the four old sheets are attached); each pair ON and OFF differs by one thing.
- White background, thin black grid, no pure white inside an icon, as the earlier sheets.
  No text but the letter A, the digits 1 2 3 and the i of About. No icon from another game,
  app, icon set or book.
- **Cut** (once it has come and the owner accepts it): over the files named in the prompt's
  note. It came and was cut on 2026-12-05, on its own grid rather than at 128: see 12.49.

### 12.49 The batch of 2026-12-05 (input/new26): the bold icons and the shop and room objects

**Why:** the owner dropped the nine images for the prompts of 12.46 to 12.48 (2026-12-05) and
ruled the same day: icons **"All 28"** (every icon of the sheet as it is), objects **"Cut all"**.
Matched by look and cell layout, scratch-cut and looked at first, then cut for real by
`output/new26_check/cut_new26.py` (`check` into `output/new26_check/art/`, `real` into
`assets/art/`): it copies the sheets to `sprites/<prompt>.png` and to a folder holding only
them, and runs `cut_long_sheet`, `cut_shops` and the new `cut_bold_icons`
(`tool/cut_sheets_round10.py`, last of the icon cutters in a full run) through the cutters'
hook (12.44). Hash of `assets/art/` before and after: 89 new files, the 27 icons and marks
and `sizes.json` changed, nothing else; `tool/normalise_art.py check`: 1022 files, 0 wrong.

| Image | Prompt | Cut to |
|---|---|---|
| `Pixel_art_button_icon_sheet_c43282ee_2K.png` | `ui_icons_bold` | the 28 `ui/icon_*` and `mark_*` of 12.48 (`icon_about` new) |
| `Pixel_art_shop_counter_sheet_83b758b9_2K.png` | `objects_long_shops_1` | `wide/shop_counter`, `praline_counter`, `coffee_bar` (`_h1 _v1 _h2 _v2`) |
| `Pixel_art_shop_objects_sheet_933d7a0a_2K.png` | `objects_shops_1` | `objects/chocolate_fountain`, `sweet_jar_shelf`, `coffee_sacks`, `cake_stand`, `toy_shelf`, `_2` |
| `Create_pixel_art_toy_counter_7bb984c7_2K.png` | `objects_long_toys_1` | `wide/toy_counter_*` |
| `Pixel_art_counter_sprite_sheet_fa4b4d62_2K.png` | `objects_long_rooms_1` | `wide/pastry_case`, `canteen_counter`, `bank_teller_counter` |
| `Pixel_art_object_sheet_523ead85_2K.png` | `objects_long_rooms_2` | `wide/vanity_unit`, `larder_shelves`, `wrapping_table` |
| `Pixel_art_corner_cafe_counter_623a3753_2K.png` | `objects_long_rooms_3` | `wide/corner_cafe_counter_ne1 ... se2` (not `sw2`) |
| `Pixel_art_room_objects_sheet_217c013c_2K.png` | `objects_rooms_1` | `objects/bread_oven`, `bread_rack`, `flower_stall`, `spice_sacks`, `safe`, `ship_wheel`, `_2` |
| `Pixel_art_room_objects_sheet_baf98dd4_2K.png` and its `(1)` | `objects_rooms_2` | `objects/deckchair`, `camp_chair`, `saddle_rack`, `washstand`, `_2` |

- **The icon sheet came 4:3, not the 6:5 asked for** (2400 x 1792): its cells are not square
  and not even (368 to 414 sheet pixels wide, 352 to 356 high). Cut by the drawn lines, which
  lie within 4 % of an even split (`even_cells`). Reason: an assumed square cell would cut
  through the glyphs.
- **The icons on their own grid**: each glyph is read back one stored pixel per art pixel
  (`icon_on_grid`: the period of its colour edges, 9.4 sheet pixels; the phase; each art
  pixel at its middle half; colours snapped to its flat ones), 26 to 38 art pixels long, set
  in a square of its longer side and made a whole number of times larger with the nearest
  pixel until it is 128 or more (128 to 155 pixels a side). Reason: the faint light fringe of
  the cut-away white goes, the edges stay hard at every size (APP-UX-019); and not stored at
  the bare grid (12.44's rule for the board) because an icon is drawn by `RawImage`, whose
  default fit never draws an image larger than its file: a 32-pixel file in a 48 box would
  draw at 32. The old icons are in `output/art_backup_2026-12-05_icons/`.
- **The `(1)` image is not a duplicate**: it is the same size, transparent but for one
  drawing, the washstand's variant 2, in the last cell, which the sheet left empty. It is
  laid over the sheet. The sheet's right frame line runs down its top row only, too short to
  pass for a grid line, so the even split put it inside the last cell (the camp chair's
  variant 2 came with a black bar): the cutter clears the frame first.
- **Two long sheets came with uneven columns** (the lying cells about 740 to 770 sheet pixels,
  the standing ones 430 to 475): `even` cut the standing drawings with a grid line and a piece
  of the next drawing in them. Their spec now takes the cells from the lines that run the
  whole sheet (`UNEVEN_COLUMNS` of `tool/sprite_prompts_round11.py`: share 0.9, no counter
  edge runs that far).
- **Held back by the agent, for the owner to confirm** (`NEW26_HELD`, read as `NOT_CUT`): the
  corner cafe counter's variant 2 sw is drawn as a U of four squares (58 % of the quarter that
  must be empty drawn on); laid in the game it would lie over a square a person can stand on.
  **Asked again** (owner, 2026-12-05: "Ask again"; reason: the one drawing variant 2 lacks):
  `objects_long_rooms_3_sw2` in `tool/sprite_prompts_round12.py`, prompt 1 of
  `output/prompts/all_art_prompts.txt`: ONE drawing on a 1:1 image, no grid, the L of
  `_sw1` (the top-right drawing of `objects_long_rooms_3`: the top arm across the top half,
  the right arm down the right half, the bottom-left quarter empty) in the colours of the
  variant-2 row (cream-white marble top, mint-green panelled front), cups top-left, the copper
  espresso machine in the corner square, the cake dome bottom-right. When it comes it is cut
  over `wide/corner_cafe_counter_sw2.png` by `cut_cafe_sw2` (`tool/cut_sheets_round10.py`),
  which warns if the south-west quarter is drawn on. The same day the art plan of the places
  that wait took the shop counter that the data side put in India's Sweet Shop and London's
  Bookshop (the prompt writer stopped at its last step without it).
  **Cut 2026-12-05** from `input/new27` (`Pixel_art_café_counter_sheet_916ea79a_2K.png`,
  kept as `sprites/objects_long_rooms_3_sw2.png`): an L of three squares, the south-west
  quarter empty (no warning), 160 x 160 like `_sw1`; looked at beside `_sw1`
  (`output/new26_check/sw_pair.png`). Variant 2 now has all four corners.
- Noted, cut as ruled: most long counters are 1.2 to 1.5 times as long as deep (60 to 75 % of
  their two squares, like the counters in use); the larder shelves lying are square (one of
  two squares filled) and standing slanted; the pastry case standing is a tall glass cabinet,
  near the display case; the deckchair and camp chair are drawn from the side; at 24 px the
  globe reads as a melon (no level line), the digits of the grid numbers are faint and the
  About ring's i is small.
- Pictures: `output/new26_check/contact_icons.png` (old above new, 24 and 32 px on paper and
  on a bar), `contact_objects.png`, `contact_long.png`, `contact_corner.png` (40 and 60 px a
  square), `icons_native.png`.
- **For lib/**: the kinds, their rooms and footprints in `output/new26_check/placement.md`
  (lib/data/ is another agent's this round); `UiArt.about` already names `icon_about`, and the
  menu's About entry now draws it (its doc comment still says "not drawn yet").

### 12.50 Fixed by hand: leftover white, and the list no tool writes over (2026-12-05)

**Why** (owner, 2026-12-05, problem 96: "Wheels contain white. Should check all images for this
situation. Please tell me where can i find the images and fix them myself, manually"): the
sheets come on white, and the cutters clear only the white joined to the outside of a
drawing; white closed in by the drawing (between a wheel's spokes, inside a handle or an
arch) stays as opaque white patches. The owner fixes them by hand, so no later cut or
normalise run may bring the white back over his fix.

- **The scan:** `py -3 output/white_check/scan_white.py` lists every opaque patch of at
  least 3 pixels whose every channel is 232 or more, in `output/white_check/white_patches.md`
  (largest share first), and paints each patch magenta in `output/white_check/contact_*.png`
  (`wheels.png`: the wheels). Some white is meant (snow, plates, paper, sinks, Frosty):
  look at the contact sheet before fixing.
- **Where the files are:** `assets/art/<folder>/<name>.png` as the list names them: board
  drawings in `objects/` (one square) and `wide/` (several squares; `<name>.png` is a copy of
  `<name>_h1.png` or `_ne1.png`, so fix both), floors in `floors/`, finds in `things/` and
  `christmas/`, the screens' drawings in `ui/`.
- **How to fix:** in any pixel editor (Aseprite, Pixelorama, GIMP with the pencil, no
  smoothing), erase the white that should show the floor to TRANSPARENT (alpha 0, not
  white, not a soft edge). Keep the SAME size in pixels (most board files are 80 a square:
  80 x 80, 160 x 80, 240 x 80; do not scale), save as PNG with transparency, same name, same
  place. White that is part of the object (a plate, a sink) is painted cream instead, if at
  all.
- **Then put it on the list:** `py -3 tool/hand_fixed.py add objects/cart.png` (paths
  relative to `assets/art`; several at once). `py -3 tool/hand_fixed.py changed` lists the
  drawings that differ from git HEAD and are not on the list, with the add command to paste
  (it also shows what a cutter wrote: add only those fixed by hand); `list` shows the list.
- **The list:** `assets/art/hand_fixed.txt`, one path per line, `#` for comments; not
  bundled (pubspec lists only the folders). The cutters' shared save hook (`save_png` of
  `tool/cut_sheets_extra.py`, through which `tool/cut_sheets.py` and every round write),
  `tool/normalise_art.py run` (keeps the file and its line of `sizes.json`; in a trial
  elsewhere it copies the file as it is) and `tool/pixel_pass.py run` skip a listed file and
  print "kept as it is (fixed by hand)". Only the real `assets/art` is protected: a scratch
  cut under `output/` is not. To cut a listed drawing again from its sheet, take its line
  out first. The older hand edits (the reeds, the fallen tree, 2026-12-03 and -04) stay in
  `HAND_EDITED` of `tool/cut_sheets_extra.py`.
- **A rerun of `tool/normalise_art.py run` on the normalised tree** (found while testing the
  list, 2026-12-05): it stopped in `png_bytes` (`IndexError`) on the files of the first run,
  which are stored indexed. Fixed the same day so that a rerun leaves them alone: `png_bytes`
  reads any mode as RGBA; a file that the source's `sizes.json` lists at its own resolution,
  at the size listed, keeps its bytes and its manifest line (shrinking it again would take 80
  a square for 128); a lossless file (ui/, `KEEP`) keeps its bytes unless re-encoding saves 1 %.
  Trial `--src assets/art --dst output/normalise_rerun_check/art`: of 1034 files, every board,
  face, figure, find, floor and look byte for byte the same; 32 differ, all `ui/` drawings cut
  after the first run and never compressed (the 28 bold icons, four Christmas place tops),
  now 13 % smaller with the same visible pixels (only the colour under fully transparent
  pixels zeroed); `check`: 1028 files, 0 wrong. Not run on `assets/art` itself.

### 12.51 The corner bench and the long bench drawn again, slim (problems 98 and 99, 2026-12-05)

**Asked** (owner, 2026-12-05): problem 98 (`input/problem98.jpeg`, the corner bench in a
Sports Hall, columns 5-6, rows 3-4), "The bench is too big, and we should perhaps regenerate
it"; problem 99 (`input/problem99.jpeg`, the standing long bench at column 3, rows 3 to 5),
"this other bench also appears too big and we should regenerate it".

**What is wrong** (the screenshots and the drawings in use, looked at the same day):

- **Corner bench** (`wide/corner_bench_*`, from `objects_long_11`): each arm fills its
  square edge to edge and the back stands as tall as a wardrobe, so the L is a solid block
  of three squares with no floor showing; at game size it reads as a cupboard. In the two
  drawings with a top quarter empty (`ne`, `nw`) the back runs along ONE outer side only
  and the bottom outer side is a front face with legs: the seats face out of the L. Since
  the same day the generator puts at least one of the L's two outer sides along a wall
  (GEN-079, `cornerBackKinds` in `lib/data/settings.dart`, ruled "One back on a wall"), so
  the back belongs on BOTH outer sides, the seat inside, facing the empty quarter.
- **Long bench** (`wide/long_bench_*`, from `objects_long_fine_3`): lying it is a whole
  square deep (stored 138 x 46, 3:1), standing a whole square wide; in problem 99 it fills
  column 3 like a door or a table top.

**Asked for** (`tool/sprite_prompts_round13.py`, joined at the end of
`tool/sprite_prompts_round12.py`, so it is also in `output/prompts/all_art_prompts.txt` when
`tool/write_sprite_prompts.py` runs; the two prompts alone, ready to paste, are in
`output/prompts_1205/bench_prompts.txt`, one file per sheet beside it):

| Save as (in `sprites/`) | Grid | What | Cut over |
|---|---|---|---|
| `objects_corner_bench_slim.png` | 4 x 2, 16:9, white | the corner bench slim: each arm half a square deep, backrest included; the backrest along both OUTER edges, the seat inside facing the empty quarter; inside the L an empty square one and a half squares wide; honey wood, then teal with a striped cushion; cells in the order ne, nw, se, sw | `wide/corner_bench_ne1 ... sw2` and `corner_bench.png` |
| `objects_long_bench_slim.png` | 2 x 2, 1:1, white | the long bench slim: six times as long as deep, lying (backrest along the top) and standing (backrest along the right); pale honey wood, then dark walnut with a red cushion | `wide/long_bench_h1`, `_v1`, `_h2`, `_v2` and `long_bench.png` |

Both keep the woods and colours in use and ask for the view of the corner sofa
(`objects_long_8`), the model of an L with its back along both outer sides. The long
bench's second look stays the walnut with a red cushion, the drawing in use since
`objects_long_fine_3`. The second drawing has not been the green iron park bench since
12.22; `FirstOnly.indoor` in `lib/data/settings.dart` says so since the same day and is kept
until the slim drawings come (whether it is still needed then: TODO 249).

**The cut** (`cut_all` of `tool/sprite_prompts_round13.py`, called last from `cut_all` of
`tool/cut_sheets_round10.py`, so after the long sheets that wrote the old drawings): a sheet
not in `sprites/` is skipped (0 cut). Cells from lines near an even split (`even`: a
backrest is a long straight dark line), stray specks and a ground shadow removed; a corner
piece fitted into 2 x 2 squares, a long one into 3 x 1 or 1 x 3, never stretched, stored at
its own resolution by the shared save hook. It warns when the empty quarter is drawn on
(over 10 %), when the floor inside the L (1.5 x 1.5 squares) is drawn on over 15 %, and when
a long bench is deeper than 0.65 of a square: it still cuts, the owner judges. The files
replaced are kept once as `output/old/<name>_before_slim.png`. Tried on two made-up sheets
in a scratch folder: 8 and 4 files, no warning. A drawing on `assets/art/hand_fixed.txt` is
not written over (12.50).


### 12.52 The hint's lightbulb, cut again from the owner's sheet (2026-12-05)

**Asked** (owner, 2026-12-05): "please see new28/use_just_lightbulb_from_this.png from which
please cut only the lightbulb". The sheet (`input/new28`, 1200 x 896) is every bold icon of
12.48 drawn again, with the one cell to cut filled black. Its bulb has the rays filled cream
and outlined, and a base under the glass; the bulb of `ui_icons_bold` in use had thin dark
rays. Only that cell is cut; every other icon stays as 12.49 cut it.

**The cut** (`cut_hint_bulb`, in `cut_all` of `tool/sprite_prompts_round13.py`, so after the
bold icons): the owner's file copied to `sprites/ui_icon_hint_bulb.png`; the cell inside the
white lines (sheet pixels 386-600 x 0-180); the black round the bulb made clear by a fill from
the cell's rim over pixels no channel of which is above 6 (the outline is a dark brown, 8 to
20, and stops the fill); made twice as large with the nearest pixel, since the sheet is half
the size of `ui_icons_bold` and `icon_on_grid` looks for an art pixel of 8 to 11 sheet pixels;
then read on its own art grid and stored as the bold icons are: 34 x 38 art pixels, set in a
square, 4 times, 152 x 152 (`ui/icon_hint.png`). The first try without the doubling read two
art pixels as one (15 x 16, blurred grey edges) and was not kept. Seen on the same day beside
the bulb in use (`output/round_1205e/bulb_before_after.png`).

### 12.53 The standing window seats moved onto their wall (2026-12-05)

**Asked** (owner, 2026-12-05, problem 108, ruling on the window seat): "make sure the object is
placed exactly where it is supposed to be, i.e. directly on the edge and on a wall from the
interior towards the outside". The generator sets a window seat's window on an outer wall
(GEN-080) and the view mirrors a standing one towards it (APP-UX-016). Measured the same day,
the lying drawings (`wide/window_seat_h1`, `_h2`, 160 x 80) leave 1 pixel above the window, but
the standing ones (`_v1`, `_v2`, 80 x 160) left 7 and 6 pixels of floor between the square's
edge and the window, a strip seen between the seat and the wall.

**Fixed by hand**: both standing drawings moved left by 6 and 5 pixels, so the window starts 1
pixel from the edge as the lying ones do; nothing else changed, the size is the same. The
drawings before are kept as `output/old/window_seat_v1_before_flush.png` and `_v2_`; both files
are on `assets/art/hand_fixed.txt` (12.50), so no cutter writes over them.

### 12.54 The benches, second try cut, a third asked (2026-12-06)

**The second try** (owner, 2026-12-06, `input/new29`: `Create_pixel_art_corner_bench_...png`,
2752 x 1536, and `Pixel_art_long_wooden_bench_...png`, 2048 x 2048, both on a transparent
background) was copied to `sprites/objects_corner_bench_slim.png` and
`objects_long_bench_slim.png` and cut the same day by `cut_corner` and `cut_long` alone (12.51):
8 + 4 files over the drawings in use, those kept as `output/old/<name>_before_slim.png`. The
cutter warned that every corner bench draws on 26 % to 40 % of the floor inside the L (15 %
allowed) and that the lying long bench is 0.82 of a square deep. Seen on a square grid
(`output/round_1206/benches_old_new.png`): all slimmer; the teal corner benches and the
wooden se1 and sw1 have the backrest along both outer edges, but the wooden ne1 and nw1 have
it along the side only, with a seat front and legs along the bottom; the standing long bench
is 0.62 deep, the lying one hardly slimmer than before. Shown the two points
(`explain_corner_bench.png`, `explain_long_bench.png`), the owner: "Redo the whole benches.
Make them slightly more narrow" and "Redo everything".

**The third try** (`tool/sprite_prompts_round13.py`, sheets `objects_corner_bench_slim2` and
`objects_long_bench_slim2`, prompts in `output/prompts_1206/bench_prompts.txt` and first in
`output/prompts/all_art_prompts.txt`): the second-try sheets attached first as the look; every
arm and the long bench two fifths of a square deep (a fifth narrower than asked before); the
backrest along both outer edges in all eight corner drawings, the bottom edge a backrest seen
from behind where the top quarter is empty; the lying bench as thin as the standing one. The
cutter warns above 0.5 of a square deep (0.65 until then). Until the third sheets come, the
second-try drawings stay in the game (slimmer than the first, if not yet right).

### 12.55 The benches, third try (2026-12-06, input/new30)

The third try came the same day: `unnamed.png` (1376 x 768, the corner bench) and
`Pixel_art_long_bench_drawings_...png` (2048 x 2048), both transparent, copied to
`sprites/objects_corner_bench_slim2.png` and `objects_long_bench_slim2.png` and cut by
`cut_corner` and `cut_long` over the second try. Seen on a square grid
(`output/round_1206/benches_third_try.png`): **the eight corner benches are right**: slim, the
backrest along both outer edges in all eight (the wooden ne1 and nw1 now show a backrest from
behind along the bottom). **The long benches are still deep**: 0.75 to 0.79 of a square lying,
0.68 to 0.69 standing (the cutter's warnings), where two fifths were asked. Owner: "Keep, draw
it thinner": the drawings stay, and the game draws the long bench squeezed across to 0.45 of a
square, its length unchanged (`drawnDepth`, `lib/widgets/case_grid.dart`; APP-UX-013); seen in
`output/round_1206/facing_long_bench.png`. No further bench sheets are asked (TODO 249).

### 12.56 The dark drawings drawn anew, lighter (2026-12-06)

**Ruled** by the owner on 2026-12-06, by multiple choice: **"As light as the rest"**: a
blocking object is no darker in tone than the other furniture (medium warm colours like the
wardrobe, the shelf, the stool; no near-black, no deep maroon, no dark walnut), still solid and
full; the rule "draw it DARKER, solid and heavy" / "a strong DARK silhouette" / "objects that
block look dark and full" is dropped (section 1; the old wording in `docs/History.md`).
**"Only the dark drawings"**: only the drawings measured dark are asked again. **"Fresh
drawings"**: each is drawn anew from its description (same kind, size in squares, shape, view
and variant, so the player reads the same word), not recoloured; the old sheet is attached for
kind, view, size and pixel style only, never for its colours. Reason: the prompts asked every
blocking object "darker", and many came back near-black, deep maroon or dark walnut; measured
(mean brightness of the opaque pixels, 0 to 255; the median drawing of the game is about 108),
the wide counters, desks and tables below were 51 to 111 where their other variants were
83 to 178, and ten second drawings of one square 41 to 63 where their first drawings are 65 to
114 (the anchor winch 52 and 38, both asked).

The rule was changed the same day in every generator that carried it:
`tool/write_sprite_prompts.py` (`BLOCK_RULE`, the Christmas and new-places objects, the long
objects' "IT BLOCKS ITS SQUARES" line and final check, the drafts README), and
`tool/sprite_prompts_variants.py`, `_ruby.py`, `_round9.py`, `_round10.py`. The records of
accepted prompts in `sprites/prompts/` keep their words.

The prompts (`tool/sprite_prompts_round14.py`, wired in at the end of `_round13.py`; first in
`output/prompts/all_art_prompts.txt`, and on their own in
`output/prompts_light/light_prompts.txt`):

| Sheet | Grid | Cells | Cut over |
|---|---|---|---|
| `objects_light_1` | 4 x 4, 1:1 | coffee bar h1 v1 h2 v2; reception desk h1 v1 h2 v2; counter h1 v1, bar counter h1 v1; kitchen worktop h1 v1, shop counter h1 v1 | `wide/<name>_<way>.png`, and `wide/<name>.png` from h1 |
| `objects_light_2` | 4 x 3, 4:3 | service desk h1 v1, bank teller counter h1 v1; display case h1 v1, praline counter h1 v1; long table h1 v1, two empty cells | the same |
| `objects_light_3` | 4 x 3, 4:3 | crate_2, chair_2, bush_2, table_2; barrel_2, workbench_2, trunk_2, saddle_rack_2; stove_2, bookshelf_2, anchor_winch, anchor_winch_2 | `objects/<name>.png` |

- All eleven wide objects are two squares long (`Shape.two`), so the two wide sheets keep one
  scale; lying and standing are separate cells. Where only variant 1 is asked, the prompt names
  variant 2 as it stays in the game, so that the new variant 1 differs from it.
- The new looks carry nothing that is a find (12.41): no bell on the reception desk or the
  service desk, no crown in the display case, no toy on the workbench. The backs stay where
  the game expects them (`drawnBacks`): the bar counter's bar and the kitchen worktop's upstand
  at the left standing, at the top lying; the chair's backrest at the left.
- Cut by `cut_all` of round 14 (called from round 13's, so from
  `tool/cut_sheets_round10.py`): even cells, specks and ground shadow cleared as in 12.51,
  fitted into two squares or one; the files replaced are kept once in
  `output/old/<name>_before_light.png`. The cutter warns when a cut drawing is still dark (mean
  brightness of its opaque pixels below 95) and when a wide drawing is less than 1.7 times as
  long as thick.

**What came back** (input/new31, 2026-12-06; copied to `sprites/objects_light_1` to `_3`):
- All three sheets came with UNEVEN columns (the lying cells about half again as wide as the
  standing ones, 5 to 6% off an even split, beyond the 4% `even_cells` looks within), so
  round 14 now reads the drawn grid lines (`cells_of`) and falls back to the even split.
- **Accepted** (owner, by multiple choice: "Accept, redo the bank one"): all twelve of
  `objects_light_3`; of `objects_light_2` all but the standing bank teller counter; of
  `objects_light_1` the eight STANDING drawings. All plainly lighter (`output/art_audit/light_before_after.png`).
- **Refused** (owner: "Keep old, ask again"): the eight LYING drawings of `objects_light_1`,
  drawn SEEN FROM A CORNER with a side face, 1.2 times as long as deep (some 60% of their two
  squares), where the game's furniture is seen square from the front; and the standing bank
  teller counter of `objects_light_2`, its glass screen one thin diagonal line. They are in
  `NOT_CUT` of round 14 (never cut from those sheets); the old drawings stay until the second
  try, `objects_light_4` (3 x 3, 1:1), which attaches the two accepted sheets FIRST so that
  each lying drawing takes the colours of its accepted standing one.
- A full run of `tool/cut_sheets.py` also rewrote 128 drawings unrelated to this round
  (later fixed by other passes that the cutter does not repeat) and the launcher colours;
  they were restored from git, and only the 34 accepted drawings were kept.

**The second try** (`objects_light_4`, input/new31/lastone.png, 2026-12-06, on a
transparent background): its grid lines were not found (the cut fell back to the even 3 x 3
split, which fits it). The eight lying counters came square from the front, 1.1 to 1.5 times
as long as deep (with their tall things on top, as the old ones were), in the colours of
their accepted standing drawings: all cut. The standing bank teller counter is still drawn
a little at a slant, but its glass screen is now a framed panel: cut, and said to the owner
(`output/art_audit/light4_before_after.png`). The round is done: all 47 dark drawings are
lighter, and `assets/art/sizes.json` holds their new entries only.

### 12.57 The standing washing line, its washing on one side (2026-12-07, problem 129)

**Asked** by the owner on 2026-12-07, of a page of the Cats book (`input/problem129.png`, the
Rooftops, the washing line standing in column 6, rows 7 to 9): "The thing on which clothes are
dried has clothes on both left and right sides. Clothes should be on only one side. I think we
should regenerate that image." The drawing is `wide/washing_line_v1.png`, the standing
variant 1 of `objects_long_62` (12.27): its shirts and towels are pegged at their middle and
spread both ways down the line, as that second try asked so that it would not read as a coat
stand (the old ask in `docs/History.md`). Reason for one side: washing hangs from a line on
one side; spread both ways it reads as a fishbone, not as clothes drying. The other three
drawings stay: the two lying ones hang below their line, and the standing variant 2 already
hangs all its washing to the left.

The prompt (`tool/sprite_prompts_round15.py`, wired in at the end of `_round14.py`; in
`output/prompts/all_art_prompts.txt`, and on its own in
`output/prompts_washing_line/objects_washing_line_1.txt`):

| Sheet | Grid | Cells | Cut over |
|---|---|---|---|
| `objects_washing_line_1` | 1 x 1, 1:1 | washing line, variant 1, standing | `wide/washing_line_v1.png` |

- Three squares standing (`Shape.three`), the rope down the right part of the drawing and
  every piece of washing to its LEFT, as variant 2 hangs; four or five big pieces, blue shirts
  and yellow towels alternating, so each square holds an equal part.
- The colours of the lying variant 1, which stays (blue shirts, yellow towels, wooden
  posts), the posts in a medium honey-brown: no darker than the game's honey-wood furniture
  and not darker than the drawing it replaces (12.56). The light from the top left, no cast
  shadow, no ground, on plain white with a thin black frame so the cut can lift it out; no
  sock or anything else that is a find (12.41).
- Cut by `cut_all` of round 15 (called from round 14's, so from
  `tool/cut_sheets_round10.py`), with round 14's cleaning, fitted into one square by three;
  the file replaced is kept once in `output/old/washing_line_v1_before_one_side.png`. The
  cutter warns when the drawing is still dark or less than 2.5 times as tall as wide.
  Nothing is cut until the sheet is in `sprites/`.
- **Cut 2026-12-10** from `input/clothes.png` (copied to `sprites/objects_washing_line_1.png`;
  `round15.cut_all` run on its own, 121 pixels of white fringe cleared): a pole with five
  pieces, yellow, blue, red, green and white, all hanging to the left, stored 48 x 144 on
  its own grid (12.44). The sheet drew the line thin: it takes half the square's width,
  where the old drawing and the standing variant 2 fill it. The owner saw the three side
  by side and ruled **"Keep it"** (TODO 226 closed). The Cats book's Rooftops pictures
  show it from the build of TODO 300.
- The same day the prompt writer's catalogue of objects of several squares (`LONG_OBJECTS` in
  `tool/write_sprite_prompts.py`) takes the bathtub as a seat, as `lib/data/` has had it since
  problem 118 earlier that day; until then the writer stopped on "the plan of objects of several
  squares is not sound" and wrote no prompt.

### 12.58 The lamps indoors: a floor lamp, a reading lamp and a candle asked (2026-12-10, evening)

The rooms indoors lie in shade since 2026-12-10 (APP-UX-037) and a lamp lifts the shade round
it; but the game has no lamp that stands indoors (the City's lamp is a street lamp post, the
lantern, the stove and the fireplace are Christmas things), and 79% of the rooms indoors had
no light at all (`output/concepts/light_sources_2026-12-10.md`). The owner, that evening:
"Please let's add some indoor lamps objects too, Especially to dark areas"; by multiple choice
"Floor lamp (new drawing)", "Reading lamp (new drawing)", "Candle or candlestick (new drawing)",
and the rule "Every room with no window gets one lamp" (GEN-088).

**Asked** (`tool/sprite_prompts_round16.py`, joined at the end of round 15; the prompt in
`output/prompts_lamps/objects_lamps.txt` and first in `output/prompts/all_art_prompts.txt`):
one sheet, `objects_lamps` (4 x 2, 16:9), six drawings of one square, all lit, two of each
kind so that two rooms do not look the same, and two empty cells:

| cell | drawing | file |
|---|---|---|
| 1, 2 | floor lamp: brass pole and cream shade; green tripod and sage shade | `objects/floor_lamp.png`, `floor_lamp_2.png` |
| 3, 4 | reading lamp on a small side table: blue base, cream shade; brass stem, coral shade | `objects/reading_lamp.png`, `reading_lamp_2.png` |
| 5, 6 | candle: one cream candle in a brass candlestick; three in a green holder | `objects/candle.png`, `candle_2.png` |

Each blocks its square (`sit: false`), in the medium warm colours of the indoor furniture
(12.56), with a small warm glow that stays inside its cell. When the sheet arrives
`round16.cut_all` (through `cut_sheets.py`) writes the six files, the three kinds join the
everyday places' rooms (Home, Hotel, Cat Cafe, Apartment Building, Museum, School, Train, Ship,
the cafes; the candle the Cabin, the Cave, the Barn, the Attic and the Christmas rooms) as
light kinds (`lightKinds`, `lib/data/settings.dart`), every language gets their names, and the
packs are made again. Not registered as awaited kinds (GEN-064) yet: four places (`home_cat`,
`flats`, `grandma`, `village`) have used every one of the 36 kind codes, so the code alphabet
must grow first (a decision for the owner, TODO 328).

### 12.59 Drawings generated through the local MCP (2026-12-10, night)

Until now every sheet was drawn by the owner from a prompt (section 1). The owner's ruling of
2026-12-10, so that sheets can be drawn overnight: the agent may generate them itself through
the local MCP server `tool/review_mcp.py` (the one of the translation reviews,
docs/features/Translation.md), which has a tool `generate_image` since that night, and a
command-line twin:

```
py -3 tool/review_mcp.py image --provider gemini --prompt-file output/prompts_lamps/objects_lamps.txt \
    --aspect 16:9 --ref sprites/objects_indoor.png --save output/generated/test.png
```

**What it is:** one call draws one picture. `provider` is `gemini` (the Gemini API's image
models, `gemini-3.1-flash-image` by default, "Nano Banana 2", through `generateContent` with an
IMAGE response; reference pictures go inline) or `openai` (the Images API, `gpt-image-2.6-sunburst`
by default; `generations`, or `edits` when reference pictures are given; a transparent
background is asked for and came back as RGBA on the smoke test). `aspect` is one of the sheets'
ratios, 16:9, 1:1, 4:3, 3:4 or 9:16 (OpenAI draws 1536x1024, 1024x1024 or 1024x1536; Gemini the
ratio at 1K, 2K or 4K through `quality`). Reference pictures are project paths under `sprites/`,
`assets/`, `output/`, `input/` or `docs/`. The PNG is saved under `output/generated/<yyyymmdd>/`
unless `--save` names a path under `output/`; a taken name is never written over (`_2`, `_3`).
The result is one line: path, size in pixels, provider, model, estimated cost. The models are
chosen by `GEMINI_IMAGE_MODEL` and `OPENAI_IMAGE_MODEL` if set.

**The cap and the ledger:** every call appends one line (time, provider, model, size, estimated
USD) to `output/generated/spend.txt`, and the sum of that file is the running total. When the
total plus the coming picture's estimate would pass the cap (`IMAGE_SPEND_CAP`, default 20.00
USD; `--cap` on the command line for one call) the call is refused before anything is sent.
The estimates are the providers' published prices of 2026-12-10 (a table in the script); where
the answer reports its tokens the ledger line is the cost computed from them instead. The smoke
test of that night: one 1K Gemini picture 0.08 USD, one low-quality OpenAI picture 0.025 USD;
a 16:9 sheet at OpenAI's high quality is about 0.17 USD, at Gemini's 1K about 0.07.
A transport error or a 5xx is tried three times with a pause; a 4xx is final at once.

**The owner's rule for the overnight run (2026-12-10):** five tries per sheet, no more; bundle
several drawings in one picture (one sheet, as the prompts already do), not one call per
drawing; Gemini first, ChatGPT when Gemini's tries are spent; the drafts are cut in and
committed as drafts (section 1's rule stands: nothing is called final art until the owner has
seen it on the phone); backgrounds are left to the owner (no automatic removal of a white
background; the owner cuts or redraws what the model got wrong).

### 12.60 The coarse floors measured and drawn again finer (2026-12-10, night; TODO 333)

The owner, 2026-12-10, night, on the trains: "The baggage car/engine car floors have too
big squares. Those kind of tiles should be finer like in the restaurant for instance. I
think we need to redraw those." Ruled: measure every floor's tile pitch, redraw the coarse
ones, generated through the local MCP (12.59) as drafts for the morning review.

**The measure.** `py -3 tool/measure_floors.py` (new) reads the 23 files of
`assets/art/floors/` (80 x 80, one square each) and estimates, along a row and down a
column, how many times the pattern repeats in a square, in two ways: the autocorrelation
of the mean-luminance profile (the smallest circular shift at a local peak of at least 0.4
is the pitch; the first version took the smallest shift above half the best match and read
3 repeats into every smooth floor, so it was changed to a peak) and the count of dark seam
lines (one standard deviation under the profile's mean, dark lines within six pixels one
seam, so that a joint's shadow, its highlight and a rivet beside it count once). The larger
of the two counts stands per axis, because a half-square symmetry gives a false low peak
more often than noise gives a false seam. A floor is coarse when it is a tiled or planked
material (tile, metal, stone, concrete, cobble, deck, wood, roof tiles) and the smaller
count is 3 or less; the other materials (grass, snow, water, sand, soil, carpet, straw,
bare rock, a path) have no pitch and are "textureless". The areas come from the four
floor maps of `lib/data/` read as text. The table, saved to
`output/floors_measure_2026-12-10.md`:

| file | areas using it | repeats across (autocorr / seams) | repeats down (autocorr / seams) | verdict |
|---|---|---|---|---|
| carpet.png | Bank, Bedroom, Bookshop, Carpet Shop, Chill-Out Tent, Commentary Box, First Class, House, Library, Lounge, Nap Room, Open Office, Play Room, Practice Room, Reading Nook, Sleeper, Suite, Tea Room, Trading Tent | 40.0 / 1 | 40.0 / 1 | textureless |
| cobble.png | Alley, Avenue, Boulevard, Christmas Market, Flower Rows, High Street, Main Road, Market, Spice Lane, Street | 2.0 / 6 | 8.9 / 8 | fine |
| concrete.png | Back Yard, Backstage, Boat House, Car Park, Cellar, Cells, Garage, Print Room, Rental Hut, Sleigh Shed, Stands, Store Room | - / 2 | - / 2 | coarse |
| deck.png | Bow, Deck, Jetty, Pier, Porch, Roof Terrace, Sun Terrace | 8.0 / 7 | - / 5 | fine |
| festive_carpet.png | Break Room, Department Store, Living Room (grandma), Parlour, Warming Hut, Wrapping Room | 6.2 / 0 | 6.2 / 0 | textureless |
| forest.png | Pines, Thicket, Woods | - / 1 | - / 1 | textureless |
| grass.png | Base Camp, Campsite, Clearing, Field (camp), Garden, Green, Lawn, Park, Tea Garden, Tents | - / 6 | - / 4 | textureless |
| ice.png | Frozen Pond, Ice Rink, Open Ice, Skating Rink | - / 1 | - / 1 | textureless |
| meadow.png | Crowd Field, Orchard, Palm Grove, Rose Garden | - / 1 | - / 1 | textureless |
| metal.png | Balcony, Engine, Evidence Room, Hold, Luggage Car, Server Room | - / 2 | - / 2 | coarse |
| path.png | Bus Stop, Bus Stop (london), Canal Side, Fire Ring, Food Court, Kiosk Corner, Old Gate, Path, Riverbank, Tea Stall, Ticket Gate, Well Yard, Yard | - / 1 | - / 1 | textureless |
| rock.png | Cave, Rocks, Waterfall | - / 3 | - / 3 | textureless |
| roof_tiles.png | Roofs | 4.0 / 4 | 8.0 / 8 | fine |
| sand.png | Caravan Camp, Dunes, High Dunes, Playground, Sand | - / 1 | - / 3 | textureless |
| snow.png | Loading Bay, Paddock, Playground (winterpark), Rooftop Garden, Shore, Sledge Hill, Slope, Snowy Garden, Snowy Lane, Snowy Lawn, Snowy Park, Snowy Yard, Summit | - / 1 | - / 4 | textureless |
| snowy_forest.png | Pine Point, Pine Forest, Pine Wood | 2.0 / 4 | 2.0 / 5 | textureless |
| snowy_path.png | Bus Stop, Ski Lift, Snowy Path | - / 2 | 2.0 / 5 | textureless |
| soil.png | Field, Tulip Beds | - / 4 | 5.3 / 5 | textureless |
| stone.png | Carol Hall, Clock Square, Courtyard, Dino Room, Entrance, Front Desk, Ghat, Hall (catcafe), Lobby, Plaza, Reception, Ruins, Square, Stairwell, Station Hall, Temple, Temple Steps, Terrace | - / 3 | 2.0 / 2 | coarse |
| straw.png | Hay Loft, Stalls | - / 3 | 11.4 / 9 | textureless |
| tile.png | Bakery, Bathroom, Canteen, Chocolate Shop, Dining Car, Galley, Gift Shop, Greenhouse, Interview Room, Kitchen, Lamp Shop, Laundry, Paint Room, Pantry, Shop, Snack Bar, Sweet Shop, Tube Station | 6.2 / 6 | 6.2 / 6 | fine |
| water.png | Canal, Lake, Pond, Pool, River, Sea, Spring | - / 1 | - / 2 | textureless |
| wood.png | Attic, Bar, Barn, Bistro, Bridge, Cabin, Cafe, Cafe Room, Chalet, Classroom, Coffee House, Detectives, Fishing Hut, Gallery, Gym, Hall, Inn, Living Room, Mail Room, Main Stage, Meeting Room, Post Office, Potting Shed, Pub, Second Class, Stage, Tack Room, Tailor, Tea House, Town Hall, Toy Bench, Toy Shop, Tree House | - / 4 | 8.0 / 7 | fine |

So three floors were coarse, as the eye says on a contact sheet: `metal.png` 2 x 2 riveted
plates (the Engine, the Hold, the Luggage Car, the Balcony, the Evidence Room, the Server
Room), `stone.png` 3 x 2 flags (18 areas, the Lobby, the Square, the Station Hall among
them) and `concrete.png` 2 x 2 faint slabs (12 areas, the Garage among them). `cobble.png`'s
autocorrelation says 2 across (a symmetry) and its seams 6; `rock.png` is one boulder shape
a square but a natural material, left alone. Every other tiled floor has 4 to 10 repeats;
`tile.png`, the restaurant's, 6 x 6 (12.44).

**The drawing.** One sheet, `floors_fine_1` (`tool/sprite_prompts_round17.py`, chained at
the end of round 16 as round 16 is in round 15; `tool/write_sprite_prompts.py` carries it
and the prompt is in `output/prompts_floors_fine/`): 2 x 2 equal square cells at 1:1, each a
seamless tile filled edge to edge, 6 x 6 riveted steel plates in cool grey, 6 x 6 small
warm-grey stone flags, plain concrete with 6 x 6 faint slabs, and a second metal of 8 x 8
plates for the owner's choice; the current `metal`, `stone` and `concrete` floors attached
for their colours, `tile.png` and `sprites/floor_tile.png` for the pitch wanted. Generated
with `py -3 tool/review_mcp.py image --provider gemini --aspect 1:1` and those five
references, cap 3 USD for this work:

- try 1 (21:37, Gemini, 1024 x 1024, 0.1032 USD): four good cells, but the first metal
  carried a diagonal sheen that tiled into bands, and the concrete came as 4 x 4 slabs
  with cracks that repeated as a motif; the measure read the concrete as coarse (3 / 4).
- try 2 (21:39, Gemini, 1024 x 1024, 0.0967 USD), after the cells said "every plate the
  SAME flat grey, no light streak" and "SIX across and SIX down, no cracks": all four flat
  and even, taken. No OpenAI try was needed. The ledger stood at 0.34 USD after (the
  lamps' 0.1376 of the same night before it).

**The cut.** `cut_floors_fine` in round 17 (also run by `cut_all` through the chain when
`sprites/floors_fine_1.png` is there): each cell by the black grid, shaved of the line,
box-averaged to 80 x 80 (a floor is one square, 12.44), written over
`assets/art/floors/metal.png`, `stone.png` and `concrete.png` once it passes the brightness
floor of 115 (184, 196 and 198); the old files kept in `output/old/<name>_before_fine.png`;
the 8 x 8 metal in `output/generated/floors_fine/metal_2.png`, in no pack. Measured
again, all three are 5.7 repeats by autocorrelation (80 / 14) and 5 seams (the sixth seam
lies on the edge and is counted once round the wrap), verdict fine;
`output/floors_measure_2026-12-10_after.md`. `test/widgets/art_test.dart` passes (names,
80 x 80, brightness).

**For the morning review.** These are AI-drawn drafts (section 1's rule): the stone is now
a mosaic of small square flags where it was large irregular ones, so a Lobby reads more like
a tiled hall; the concrete's slabs are faint hairlines on a speckle; the metal's plates sit
on a one-pixel joint with a rivet at each corner. If the owner wants the stone's irregular
flags back at a finer pitch, or the 8 x 8 metal, the sheet is drawn again with the same
round and cut. The rule in section 2 stands: a tiled floor has six repeats or so to a
square.

### 12.61 The wide drawings measured, the standing counters drawn narrower, the bar bigger (2026-12-10, night; TODO 332)

The owner, 2026-12-10, evening, on `more4/home-23-rect`: "The vertical kitchen object is
too wide and gives the impression that no-one can sit beside it, perhaps it should be
slightly smaller, narrower. Maybe there are other objects in this situation. Please
analyze." And on `hotel-7` and `train-4`: "the bar object with two stools could be drawn
bigger." Done overnight as the floors were (12.59, 12.60): measured, asked again through
the local MCP, cut in as AI-drawn drafts for the morning review.

**The measure.** `py -3 tool/measure_widths.py` (new) reads every long drawing of
`assets/art/wide/` (`_h1`, `_h2` lying, `_v1`, `_v2` standing; the bare copy of h1 and
the corner L's left out) and every one-square drawing of `assets/art/objects/`, finds the
box of what is drawn (alpha over 40, as the cutter's `drawing_box`) and states it AS THE
PLAYER SEES IT: the files are stored at their own art resolution (a long bench 93 x 31),
so the squares come from `assets/art/sizes.json` and the box is put through the view's
fit (`lib/widgets/case_grid.dart`: a long drawing into (n - 0.1) squares by 0.95,
keeping its proportions; a one-square drawing into 0.88 of its square; the long bench's
`drawnDepth` 0.45 since 12.55). Lying, the width share is of the n squares together and
the height share of the one square it is deep; standing, the other way round. Wide: a
standing drawing over 0.65 of its square's width or a lying one over 0.65 deep (the
cutter's old bound for the long bench, 12.51). The verdict tells apart the furniture
people SIT OR STAND AT (counters, tables, desks, worktops) from what fills its squares by
nature (a bed, a bathtub, a car, a hedge) and from what stands against a wall by rule or
is a cupboard (APP-UX-016: a sofa, a bookcase, a wardrobe). The whole table, 92 long
objects and 199 one-square drawings, is `output/widths_measure_2026-12-10.md` (before)
and `..._after.md`; the rows of the kinds sat at, before the redraw:

| name | lying w/h share (h1; h2) | standing w/h share (v1; v2) | verdict |
|---|---|---|---|
| kitchen_worktop | 0.73 / 0.95; 0.83 / 0.95 | 0.90 / 0.95; 0.95 / 0.90 | wide (standing 0.95); sat at: narrower |
| counter | 0.64 / 0.95; 0.68 / 0.95 | 0.87 / 0.95; 0.82 / 0.95 | wide (standing 0.87); sat at: narrower |
| long_table | 0.76 / 0.95; 0.84 / 0.95 | 0.95 / 0.86; 0.95 / 0.79 | wide (standing 0.95); sat at: narrower |
| coffee_bar | 0.60 / 0.95; 0.60 / 0.95 | 0.90 / 0.95; 0.90 / 0.95 | wide (standing 0.90); sat at: narrower |
| reception_desk | 0.67 / 0.95; 0.66 / 0.95 | 0.91 / 0.95; 0.89 / 0.95 | wide (standing 0.91); sat at: narrower |
| shop_counter | 0.63 / 0.95; 0.65 / 0.95 | 0.78 / 0.95; 0.79 / 0.95 | wide (standing 0.79); sat at: narrower |
| service_desk | 0.92 / 0.95; 0.95 / 0.89 | 0.84 / 0.95; 0.71 / 0.95 | wide (standing 0.84); sat at: narrower |
| bank_teller_counter | 0.82 / 0.95; 0.74 / 0.95 | 0.87 / 0.95; 0.85 / 0.95 | wide (standing 0.87); sat at: narrower |
| display_case | 0.72 / 0.95; 0.70 / 0.95 | 0.93 / 0.95; 0.75 / 0.95 | wide (standing 0.93); sat at: narrower |
| praline_counter | 0.83 / 0.95; 0.73 / 0.95 | 0.88 / 0.95; 0.76 / 0.95 | wide (standing 0.88); sat at: narrower |
| pastry_case | 0.72 / 0.95; 0.77 / 0.95 | 0.89 / 0.95; 0.89 / 0.95 | wide (standing 0.89); sat at: narrower |
| canteen_counter | 0.79 / 0.95; 0.77 / 0.95 | 0.95 / 0.93; 0.95 / 0.88 | wide (standing 0.95); sat at: narrower |
| long_desk | 0.72 / 0.95; 0.72 / 0.95 | 0.85 / 0.95; 0.87 / 0.95 | wide (standing 0.87); sat at: narrower |
| work_table | 0.83 / 0.95; 0.83 / 0.95 | 0.90 / 0.95; 0.90 / 0.95 | wide (standing 0.90); sat at: narrower |
| wrapping_table | 0.69 / 0.95; 0.69 / 0.95 | 0.95 / 0.95; 0.95 / 0.95 | wide (standing 0.95); sat at: narrower |
| tool_bench | 0.68 / 0.95; 0.68 / 0.95 | 0.84 / 0.95; 0.83 / 0.95 | wide (standing 0.84); sat at: narrower |
| bar_counter | 0.54 / 0.95; 0.70 / 0.95 | 0.95 / 0.72; 0.95 / 0.82 | wide; sat at: asked BIGGER (owner) |
| control_console | 0.95 / 0.87; 0.95 / 0.87 | 0.78 / 0.95; 0.79 / 0.95 | wide; sat at, left: the Engine's console, against its wall |
| park_bench | 0.85 / 0.95; - | 0.95 / 0.95; - | wide; sat at, left: one drawing, outdoors, its back on a wall or a path's edge |
| pool_table | 0.77 / 0.95; 0.77 / 0.95 | 0.95 / 0.67; 0.95 / 0.68 | wide; sat at, left: a table as wide as it is by nature |
| seat_pair_table | 0.72 / 0.95; 0.72 / 0.95 | 0.95 / 0.81; 0.95 / 0.92 | wide; sat at, left: the train's two seats with a table between |
| toy_counter | 0.95 / 0.94; 0.95 / 0.95 | 0.59 / 0.95; 0.63 / 0.95 | wide lying only; standing 0.59 and 0.63 already |
| vanity_unit | 0.74 / 0.95; 0.74 / 0.95 | 0.78 / 0.95; 0.78 / 0.95 | wide; sat at, left: a bathroom's, against its wall |
| long_bench | 0.97 / 0.72; 0.97 / 0.77 | 0.65 / 0.97; 0.64 / 0.97 | the view squeezes it to 0.45 (12.55); slim as seen |

So the kitchen worktop is not alone: of the long furniture people sit or stand at,
SIXTEEN kinds stand 0.78 to 0.95 of their square wide (a standing counter fills its
column like a wall), six more are wide but left for the owner with the reason beside
them, thirteen wide ones stand on a wall or are cupboards (a person is in front, not
beside) and forty-nine fill their squares by nature. Lying, nearly every long drawing is
0.95 deep (the view's cap), which was not asked about. Of the one-square drawings
(each blocks its square whatever its width) seventeen fill over 0.85 both ways; they are
listed in the file and nothing is done with them.

**The drawing** (`tool/sprite_prompts_round18.py`, chained at the end of round 17 as 17
is in 16; prompts in `output/prompts_narrow/`): two sheets of 8 x 2 tall cells at 16:9,
`objects_narrow_1` (the v1 and v2 of the first eight kinds above) and `objects_narrow_2`
(the next eight), each standing drawing asked two fifths to a half of a square wide, the
floor showing on both sides, the same colours and things on top as its drawing in use;
and `objects_bar_big`, 2 x 2 at 1:1, the bar counter's h1, h2, v1 and v2 filling their
two squares' length with the stools in front. Generated with
`py -3 tool/review_mcp.py image --provider gemini --quality 2K` (cap for this work 6
USD):

- `objects_narrow_1` try 1 (23:40, 0.1682 USD): the reference was the drawings in use laid
  in the same cells (`output/round_1210/objects_narrow_1_refs.png`) and the model COPIED
  THEIR WIDTH, 0.65 to 0.8 of a square, whatever the words said. Try 2 (0.1678) was a
  wasted repeat of the same prompt (a failed edit script, the shell went on). Try 3
  (0.1491): the reference picture remade with the drawings in use SQUASHED to 0.45 of a
  square wide (`make_refs`, the model follows the picture more than the words) and the
  prompt saying "draw the things on top properly, not squashed": all sixteen narrow, the
  plates round again, taken.
- `objects_narrow_2` try 1 (0.1501): all sixteen narrow; the long desk's second drawing
  came with computer screens. Try 2 (0.1370): long desks with a lamp and a book, but the
  canteen counter's first drawing with empty trays. Taken: try 1 with the long desk's two
  cells pasted in from try 2 (`output/generated/narrow/objects_narrow_2_composed.png`;
  the tries beside it). The display case's second drawing keeps the CROWN on a cushion
  that its drawing in use has had since `objects_long_19`, a find by the rule of section
  1: for the owner.
- `objects_bar_big` try 1 (2K, 0.1364): an 8 x 8 lattice drawn over the whole image and
  the stools on long legs, bar and stools 1.5 squares deep. Try 2 (1K, 0.1055): a 4 x 4
  lattice again, 1.4 times as long as deep. Try 3 (1K, 0.0935): no lattice, the standing
  bars right (a square wide with their stools, 0.94 and 0.95 long), the lying ones still
  on legs, 1.5 times as long as deep: taken, the best of the three. Try 4 at OpenAI (high,
  0.0640, `objects_bar_big_try4_openai.png`): the proportions RIGHT at last (the stools
  tucked under the bar, 2 : 1 both ways) but on a dark brown glow with a half-transparent
  alpha, not a background the cutter can take; kept in `output/generated/narrow/` for the
  owner, who cuts backgrounds (12.59).

**The cut** (`cut_narrow`, `cut_bar` in round 18, run by `cut_all` through the chain):
the cells by the black lines or an even split (`round14.pieces`), specks and ground
shadows removed, each standing piece fitted into 1 x 2 squares and each lying one into
2 x 1, written OVER `wide/<name>_v1.png` and `_v2.png` (32 files) and over the bar's
five files; the old ones kept once in `output/old/<name>_before_narrow.png` and
`<name>_before_big.png`. The cutter prints each drawing's width share and warns above
0.55 (none) and when the bar is under 0.85 of its length. Measured again
(`output/widths_measure_2026-12-10_after.md`): all 32 standing drawings are 0.40 to
0.48 of a square wide (the tool bench 0.46 to 0.48); the bar lying 0.54 and 0.70 ->
0.67 and 0.67 of its two squares (h1 longer, h2 a touch shorter), standing 0.94 and
0.95 long and a square wide with its stools. Two of the new drawings are dark
(`work_table_v2` 70, `tool_bench_v2` 61 of 255, the cutter's note): their drawings in
use were the dark-wood second looks already. Before and after on a square grid:
`output/round_1210/narrow_before_after_v1.png` and `bar_before_after.png`.

**For the morning review.** AI-drawn drafts (section 1's rule). Left to the owner: the
six wide kinds "left" in the table; the lying drawings, 0.95 deep everywhere, if a
lying counter should also show floor above or below it; the bar's lying drawings, still
only two thirds of their length, and whether the OpenAI try is worth a cut by hand; the
crown in the display case. Nothing in the generator or the view changed: the drawings
are narrower in the same squares.

### 12.62 Blank tables and the tops laid on them by room (2026-12-10, night; TODO 332)

The owner, 2026-12-10, evening, on `more4/hotel-7` and `train-4`: "Objects such as the
tables, kitchen counters, or similar, should be drawn blank, so that we can add different
objects on top of them depending on which room we're in. I know this means generating
more objects." Ruled by multiple choice the same evening: the things on top are drawn by
the VIEW on a blank table, chosen by the room; no new kinds. This section is the
drawings and the data; the view is wired later (TODO 332).

**The blank drawings** (`tool/sprite_prompts_round19.py`, chained at the end of round 18;
prompts in `output/prompts_blank/`): one sheet `objects_blank_1`, 3 x 3 at 1:1, of the
table kinds that carry things today, found in `lib/data/settings.dart`, `cats.dart` and
`christmas.dart`: the table, the dining table and the desk (one square); the long table,
the counter, the kitchen worktop, the work table and the long desk (lying, asked HALF a
square deep so that turned standing they are half a square wide, the ruling of 12.61);
the kitchen corner counter (an L, empty quarter top right). Cut to NEW files beside the drawings
in use, which stay until the view switches: `objects/table_blank.png`,
`dining_table_blank.png`, `desk_blank.png`, `wide/long_table_h1_blank.png`,
`counter_h1_blank.png`, `kitchen_worktop_h1_blank.png`, `work_table_h1_blank.png`,
`long_desk_h1_blank.png`, `wide/kitchen_corner_counter_ne1_blank.png` (one way each: the view
turns a first drawing to the other ways). Tries (Gemini, 2K): try 1 (0.1492), the files
attached one by one, drew the lying ones 1.2 squares deep; try 2 (0.1509), with a
reference picture of the drawings in use in the same cells and the lying ones squashed
to half a square (`output/round_1210/objects_blank_1_refs.png`, as in 12.61), got the
depth right but wrote each cell's FILE NAME under its drawing (the prompt's header named
them); try 3 (0.1364), the header left off the prompt and "NO caption, no file name",
clean: taken. The one-square tables are drawn from a corner as the game's own
`table.png`, `dining_table.png` and `desk.png` are. Measured: the lying blanks are 0.41
to 0.51 of a square deep; the kitchen corner counter's arms are a full square deep, as the one
in use (not the half asked: for the owner).

**The tops**: one sheet `objects_tops_1`, 4 x 3 at 4:3, twelve small things each alone on
white at about half its cell: a teapot and cups, a stack of books, a cake on a stand, a
vase of flowers, a bowl of fruit, papers and a pen, a lantern, a bread basket, a toolbox,
a sewing basket, a chess board, a candle. Gemini, 1K, one try (0.1042), all twelve
readable. Cut with the cutter's `fit` to one square into a NEW folder
`assets/art/tops/<name>.png` (128 x 128: `tool/normalise_art.py` does not know the
folder yet, so the shared save hook keeps the cutter's tile; the view draws a top at
about half a square and decides the size). `pubspec.yaml` does not list the folder yet
(it is not shipped until the view reads it); `test/widgets/art_test.dart`'s check that
every folder of `assets/art/` is in `pubspec.yaml` fails on it until the line
`- assets/art/tops/` is added, which is the main session's to do with the view.

**The data**: `lib/data/table_tops.dart` (new, data only, nothing reads it): `topNames`
(the twelve), `tableKinds` (the kinds that get a top), `defaultTops` and
`tableTops`, room name -> the tops it may carry, the first preferred, for the 54 rooms of
the three data files that list a table kind (the places of `more_settings.dart` are in no
pack and not listed). The owner's examples came first (Kitchen: a teapot, a bread basket,
a fruit bowl; Library: books, a candle, papers; Cafe: a cake, a teapot; Living Room: a
vase, a chess board; the workshop rooms: a toolbox; Bedroom: books, a candle); the rest
follow their sense (a Bakery: a bread basket, a cake; a Bank, a Post Office, a Mail Room:
papers; a Cabin, a Fishing Hut: a lantern and a candle). None is a find.

**Spent tonight on 12.61 and 12.62:** thirteen pictures, 1.71 USD by the ledger
(`output/generated/spend.txt`, 23:40 to 23:53: twelve Gemini lines of 0.09 to 0.17 and
one OpenAI line of 0.06; the ledger stood at 0.34 before and 2.05 after; the cap for
this work was 6 USD). `test/widgets/art_test.dart` after the cut: 25 tests pass, one
fails, the pubspec check on the new `tops/` folder named above.

### 12.63 The plank bridge over the stream (2026-12-11, morning; TODO 338, GEN-094)

The owner, 2026-12-11: "go ahead, make the AI draft of the plank bridge". A bridge of ONE
square over a stream one square wide, its two ends on the banks. One sheet
`objects_plank_1`, 2 x 2 at 1:1 (prompt `output/prompts_plank/objects_plank_1.txt`, written
by hand; reference `output/prompts_plank/plank_refs.png`: the footbridge in use lying and
standing, the water and ice floors), drawn by Gemini through the local MCP (12.59) in
three tries, 0.31 USD: try 1's snowy bridges were white blotches, try 2 drew the water
behind the bridges and could not be cut, try 3 clean
(`output/generated/plank/objects_plank_1_try3.png`). Cut to 80 x 80 tiles, the long side
76 pixels: `objects/plank_bridge_v.png` (runs top to bottom, for a stream running left to
right), `plank_bridge_h.png` (runs left to right), `plank_bridge_snow_v.png`,
`plank_bridge_snow_h.png` (a little snow on the posts and rails), and
`objects/plank_bridge.png` (the `_v` drawing, what the glossary shows). The white fringe
at the posts removed by hand-written script the same morning (opaque pixels above 232 on
every channel beside a clear one). The board picks the drawing by the banks
(`Art.plankBridgeName`: banks left and right, `_h`; on ice, `_snow`). AI-drawn drafts.

### 12.64 The art no longer used, taken out (2026-12-11; owner)

The owner, 2026-12-11: "we can remove the ...\assets\art\people because we don't use it
anymore, similarly ...\assets\art\things\ruby_2", then "Please check old art stuff that we
don't use anymore and just remove it". Read off the code (`Art.head`, `Art.token`,
`pieceOf`): a person shows as a head (`people_heads/`, `cats_heads/`, `christmas_heads/`)
or a lettered disc, and every head file exists, so the whole figures were reached only by
a broken bundle. Taken out, 39 files: `people/` (11 whole figures, the folder and its
pubspec line); the Christmas cast's whole figures in `christmas/` (8: Frosty, Ginger,
Juniper, Mrs Claus, Noel, Pebble, Santa, Tinsel; the lost things stay); the cats' whole
figures in `cats/` (11; the mouse, `cats/victim.png`, stays: the list of cases and the
rules show it); the un-numbered overlays (`people_hat`, `people_glasses`, `cats_hat`,
`cats_glasses`, `christmas_glasses`, `christmas_scarf`: the looks are the numbered series);
`things/ruby_2.png` and `things/gun.png` (from the murder theme of before GEN-059);
`ui/mark_lock.png` (nothing is locked since the game is paid, 2026-12-07). Their entries
left `sizes.json`. Kept, as drawn but placed nowhere, for the owner to place: in `wide/`
the bamboo, the coal heap, the fallen pillar, the lifeboat, the long desk (with its blank,
12.62), the park bench and the tram; in `objects/` the waterfall. `ui/stamp_red` and
`ui/mark_star` wait on TODO 149.

### 12.65 The art per period: a folder per period over the shared drawings (2026-12-11; owner)

The owner, 2026-12-11, by multiple choice (TODO.md, "Modern objects, a period for the
game"; APP-AST-006): three periods, **Today** (the 2010s and 2020s: the everyday Detective
and Cats places), **Storybook** (timeless: the Christmas places) and **Vintage** (about 1900
to 1970: an archive of the old drawings, kept for historic levels to come); a FOLDER PER
PERIOD; what no period changes drawn once, in the shared folders; ONE fixed period per
place. *Why:* the redraws of today's round must not throw away the old drawings, and
Christmas keeps its sleighs and lanterns whatever the everyday places become.

**The folders.** `assets/art/today/`, `assets/art/storybook/`, `assets/art/vintage/`, each
with `objects/`, `wide/`, `floors/` and `tops/`, listed one by one in `pubspec.yaml` (a
folder of assets is not read into its folders). Until its first drawing each holds a
README.md only, since git keeps no empty folder and Flutter fails on a listed folder that
is missing; the game reads the .png files alone. Another folder (`things/`, say) is added
the same way, with its pubspec line, when a period needs it; the finds are not looked up
by place today.

**The fallback.** `lib/data/periods.dart` gives each place its period (`placePeriods`,
`periodOf`; an id that is no place's, a glossary picture, is Today). `Art.inPeriod(key,
period)` answers `<period>/<key>` where it is drawn, else the shared `<key>`; with no
period, the shared drawing only. The board (`CaseGrid`), the drawings on an object's card
(`drawingsOfObject`) and the books' maps (drawn by `CaseGrid`) pass their case's period
to `Art.object`, `Art.objectName`, `Art.wide`, `Art.long` and the doors and windows;
`Art.floor` and `Art.plankBridge` take it from the place; `Art.top` takes it for the tops
that nothing lays yet (12.62). The override is per file: a period that redraws
`wide/bed_h1` and not `wide/bed_h2` shows its own first bed and the shared second, so a
round redraws a whole series. A drawing's name stays the shared one whichever folder it
comes from (`LongArt.name`, `objectName`), so the facing and the window seats (APP-UX-016)
read a period's drawing as they read the shared one: a period drawing faces as the shared
drawing of its name.

**One name in every period.** A kind keeps its name; only its picture follows the period
(a Today `crate` may be drawn as a cardboard box, under `today/objects/crate.png`,
and is still a crate to the rules and the statements). The generator never reads a
period: a period drawing changes no pack (checked on 2026-12-11, `generate_cases.dart
--dry-run`, every pack unchanged).

**How a drawing round names its period.** A round says its period in its prompt file and
its progress note ("period: today"), and its cut writes to `assets/art/<period>/<folder>/`
under the shared name; `sizes.json` takes the file under that path. A drawing that is the
same in every period goes to the shared folder, as before. A shared drawing is moved into
a period folder only when another period draws its own (the old crate to
`vintage/objects/crate.png` when Today's box arrives, if the owner keeps it for the
archive). No drawing was moved or made on 2026-12-11: the mechanism only.


### 12.66 The board drawn to the style guide; the creatures' drafts (2026-12-11; owner)

The view's part of docs/ArtStyle.md (sections 1, 9, 10, 11; its section 17) is built:
the objects row by row from the top and every head after them, a drawing on the art grid
of 32 known by its size and laid as it is with its rise (no drawing in use is on it yet:
today's keep their fit), the shadows shaped from each drawing and lit by its room's
windows and lamps, the reflections on ice and water (heads too), the floats' bob, the
flames' flicker and the water's shimmer from the drawings' own colours, the ice glint, the
lamps' breath, chimney smoke, the creatures round the plants outdoors and the weather on
the areas in the open, all still with the phone's reduced motion. The account:
[features/BoardLife.md](features/BoardLife.md) (APP-UX-038).

**`assets/art/life/`** (listed in `pubspec.yaml`): the pilot's round-3 drawings of the
creatures, `bird_f1` to `_f3`, `butterfly_f1`, `_f2`, `bee_f1`, `_f2`, `snail_f1`, `_f2`,
and of `duck_f1`, `_f2` and `swim_ring` for the redraw (not used: today's duck and swim
ring stay), copied from `output/generated/style3/tiles/`. **AI drafts**, 32 x 32 canvases
with the creature at the foot, on the guide's palette. **The bee is to be redrawn with a
dark stripe in its middle** (owner, on round 3). Not in `sizes.json` (the tools' manifest
of the 80-pixel drawings) and not checked by the 80-pixel rules of `test/widgets/art_test.dart`:
they are on the new grid.

**What the view still lacks for the redraw** (ArtStyle.md 17): the blink swapped in
(`Art.blinkOf` finds `<head>_blink.png`; none is drawn), the 48-pixel head's square sizes
(the owner's), the turned standing wardrobes in `drawnBacks` (a comment in `facing.dart`
says which; not before the drawings land), `tool/normalise_art.py` and `sizes.json` knowing
32, and `test/widgets/art_test.dart` checking the 32 grid and the palette.

### 12.67 The Detective redraw in the game, as drafts; the phone review's points drawn again (2026-12-11; owner)

**In the game.** The fifteen Detective places drawn to the guide (docs/ArtStyle.md 18; the
owner looked at them on the phone, preview on 39148a8) are copied over `assets/art` under
the names they replace: `objects/`, `wide/`, `floors/`, `people_heads/`, `vintage/objects/`,
`vintage/wide/`, and `tops/`, from `output/generated/redraw/tiles/` (654 files: 570
replaced, 84 new: the blanks and tops below, the four heads' blink frames, the waterfall's
frames, the Steam Train's coal heap under `vintage/wide/`). **They are AI drafts touched up
by hand** (every drawing its fix script and a line in a log under
`output/prompts_style/fixes_rd/`), not final art: art.md section 1 still holds (no AI
drawing is final until the owner rules). *Why now:* the owner reviews the board on the
phone, and the view knows the 32 grid by file size since 12.66 (`gridRise`), so the old
80-pixel drawings of the other modes and the new ones live side by side. The chair's files
are not taken (the stool is the kind), nor the standing bookcase (never stood up).

- `assets/art/sizes.json` has a row for every file copied in: `"how": "grid32"`,
  `"per_square": 32` (a head 48), `"squares"`, `"rise"` (the art pixels above its squares,
  0 to 10), `"size"`, the old size and bytes in `"before"`, `"bytes_before"`, a `"note"`;
  the door and window are `"grid32_wall"` (below). `test/widgets/art_test.dart` checks a
  `grid32` drawing on its grid (width 32 a square, height 32 a square plus a rise of 0 to
  10) and every other drawing by the old rule; it counts the people's heads without their
  blink frames (`<name>_blink.png`, docs/ArtStyle.md 11), each blink beside its head.
- Two floors lifted: the redraw's `forest` and `soil` (mean brightness 86 and 89) failed
  APP-AST-004 (over 115); every colour two steps lighter along its own ramp (145 and 135),
  the pattern kept. *Why:* the rule keeps a piece readable; the floors are to be painted
  by code per area anyway (TODO.md, the phone review).

**The phone review's points drawn again** (owner, 2026-12-11, TODO.md "The phone review of
the Detective redraw and the new board"; pipeline `output/prompts_style/redraw/pr.py`,
`pr_fixes.py`, `review_pr.py`; fixes and log `output/prompts_style/fixes_rd/pr/`; sheets
`output/generated/redraw/pr/`; the tiles before this round kept in
`output/generated/redraw/tiles_before_pr/`; review sheets `output/scratch/more24/pr_*.png`,
old beside new). 14 pictures, all Gemini, 1.73 USD (ledger 15.78 -> 17.51, `--cap 22`):

1. **Adam** ("looks like a stereotypical girl"): round 2's prompt had described his cell as
   "a young woman with long straight blond hair", a mix-up of the cells. Drawn again from
   the drawing in use (short dark-brown hair) with the approved Anna and Eli as the style:
   short hair, a square jaw, thick brows, a blue collar. **Carl** had the same kind of
   fault: round glasses drawn into his head, which the case's glasses look (GEN-042) then
   contradicts; drawn again bare-faced. Anna and Eli read as drawn. Both new heads have a
   blink frame drawn by hand.
2. **The bushes told apart** ("The berry bush has no visible berries. I can't tell what the
   plants bushes are"): the guide's line for the bush said "no flowers", so it had no
   berries. The berry bush now carries clusters of round red berries (its second drawing
   blueberries), drawn by hand on Gemini's leaves; the hedge is a clipped box (its two
   lying, two standing and four corner drawings; the corners turned the wrong way by the
   model made by hand from the straight ones); the reeds have big brown cattails in a
   water patch; the beach grass is tufts of blades on sand. The flower bush (big roses),
   the plant (a pot), the flower bed and the bamboo were told apart already.
3. **Boats** ("regenerate the boats without the paddles"): the boat, canoe and lifeboat,
   lying and standing, two variants each, from straight above with no oar or paddle.
4. **The deckchair** ("a horizontal line between the back area and the seat area"): a seam
   and the frame's crossbar between the back and the seat, both variants, by hand. The
   sunbed has its line already.
5. **Counters and tables** ("The counter should be generic ... to be able to place any
   objects on it"; the museum table's "illegible plates"): every counter and table kind of
   the Detective places has a **blank** drawing beside every drawing, `<file>_blank.png`
   (the sales, shop, service, serving and bank counters, the bar counter, the reception
   desk and the old one, the kitchen worktop, the long table, the long desk, each lying
   and standing in two variants; the kitchen corner counter, corner cafe counter and corner desk
   in their eight corners; the second variants of the small table, the train table, the
   school desk and the old dining-car table). Gemini drew the blanks simple, half a square
   deep (the standing ones it drew wrong twice are the bank counter it drew right,
   recoloured by hand). The **normal drawings are made simpler**: each is its blank with the
   kind's one or two things laid on its top by hand from `tops/` (a till on the sales
   counter, a card terminal on the shop counter, a bell, plates in a row, a screen, the
   bank's glass screen and the worktop's hob drawn by hand). The **tops** are drawn again in
   the guide's style at about half a square on a 32 x 32 canvas (the twelve of 12.62 with
   their names, and new: `cash_register`, `pos_device`, `plates_set`, `bell`, `screen`;
   the cake, the plates, the chess board and the vase drawn by hand: the reduction lost
   them). `lib/data/table_tops.dart` (the main session's) does not list the five new tops
   yet.
6. **Doors and windows** ("have not been pixelated"): `objects/door.png` and `window.png`
   drawn by hand at **21 x 21**: the view lays them in a box of 0.66 of a square, which
   shows a 21-pixel canvas at the board's art pixel (0.66 x 32 / 21 = 1.01).
7. **The waterfall's animation**: `objects/waterfall_f1.png` to `_f3`, streaks of foam
   moving down the fall two rows a frame over a period of six (the loop closes in three
   frames), by hand on the redraw's waterfall; `waterfall.png` is the first frame.
8. **The bee**: a dark stripe across its middle, both frames (`life/bee_f1`, `_f2`).

**Open:** the view does not yet lay the tops on the blanks (`table_tops.dart` is data
only), nor swap the blinks in; the other modes' places and the Vintage strip are not
redrawn; the beach grass standing is weak (small tufts) and the hand-made hedge corners
show their join.

### 12.68 The second phone review's drawings, by hand (2026-12-11, evening; owner)

The owner's second look at the board on the phone (TODO.md, "The second phone review", build
f14b534) named drawings that did not read; the rulings of that evening (multiple choice) settled
the flower bush, the tops' contract and the open doors. **Every drawing below is drawn by hand,
pixel by pixel, on the guide's grid** (docs/ArtStyle.md: 32 art pixels a square, the 114-colour
palette, the material ramps only, the ink outline, no shadow), each by a small script of
primitives and single pixels (`output/pr2/`: `px.py` the tools, one script per drawing,
`install.py`, `review.py`), looked at enlarged and fixed by hand until it read. No AI picture
this round: at this size a hand drawing is clearer than a reduced one (docs/ArtStyle.md 15.7:
small things turned to mush below 14 pixels), and every point was a matter of a few dozen
pixels. **They are drafts**, like the redraw of 12.67, until the owner's verdict on the phone.
Review sheets, each new drawing beside the old at the board's size (4 device pixels an art
pixel) and enlarged, on the floor it stands on: `output/scratch/more27/` (1 to 10, and two GIFs
of the frames). The drawings they replaced: `output/pr2/before/`.

1. **The open door**, `objects/door_open.png` (owner: "We should make a second batch of doors
   that are open, at an angle e.g. 45 degrees"): the closed door's 21 x 21 canvas and laying
   (the wall along row 10, turned a quarter by the view for a wall that runs down), its two
   posts where the closed door has them, the doorway between them clear, the leaf hanging on
   the left post and swung about 40 degrees toward the canvas's bottom (9 rows down, 12 across,
   so the leaf is nearly the doorway's width; at 45 degrees on this canvas it was a stub). The
   closed `door.png` is unchanged; the two read as a pair. `sizes.json`: `"grid32_wall"`.
2. **The flower bush**, `objects/flower_bush.png` and `_2` (owner: "the rose bushes look odd,
   let's call them flower bushes, or make the roses more obvious"; ruled: the flower bush, big
   simple blooms): the rose bush's 32 x 42 canvas, a low light-green mound of round leaf
   clumps lit at the top left, with seven big blooms of five round petals round a 2 x 2 yellow
   heart, each edged in the leaves' dark green (an inner line, not ink); pink (the rose ramp),
   white in the second. Told from the berry bush (a dark dome with small round berries) by the
   light leaves, the bloom's size and its yellow heart. `rose_bush.png` and `_2` deleted (the
   kind's rename is the rules' and the code's).
3. **The tops**, all 17 (`tops/`: teapot, books, cake, vase, fruit_bowl, papers, lantern,
   bread_basket, toolbox, sewing_basket, chess_board, candle, cash_register, pos_device,
   plates_set, bell, screen), to the new contract (docs/ArtStyle.md 1.1, owner: "should have
   the same pixel size as the rest of the drawing, not just smaller, but less pixels too, it is
   also drawn too small ... I cannot tell what's on the long desk, whether it's a monitor or
   not"; the galley's tops "too small"): one board square at the game's pixel, the thing at its
   real size (12 to 24 pixels across), centred across, its lowest pixel on row 24, the foot
   line the view lays on the middle of the table's top. The monitor a dark frame with a blue
   screen, a window on it, its stand and a keyboard in front; the till a grey body with a raised
   display, a sloping keyboard and a cash drawer; the card terminal with a card in its slot, a
   screen and keys; the plates a plate with a fork and a knife; the teapot white with a blue
   band; the rest each by its two or three telling parts.
4. **The stool**, `objects/stool.png` and `_2` (owner, Easy 70: "The stool looks too big"):
   16 x 21 art pixels, was 22 x 30: a round seat seen from above and in front, its edge, two
   splayed front legs, a back leg and a foot ring; plain wood, and a red cushion in the second.
5. **The deckchair**, `objects/deckchair.png` and `_2` (owner, Normal 143: "the deck chairs i
   don't understand that they are chairs"; and earlier: "a horizontal line between the back area
   and the seat area"): front and above, the wooden frame (side rails, the top bar, the crossbar
   that is the line between back and seat, the front bar, two splayed front legs and the back
   legs behind), the striped canvas hanging from the raised back, lit at its top, and sagging in
   the seat, its belly curving under the front bar; red and white, blue and white.
6. **The rope coil**, `objects/rope_coil.png` and `_2` (owner, Normal 143: "the rope looks
   weird"): flat on the floor, two turns with a dark groove between and round the dark middle,
   short slanted strokes all leaning one way for the twist, lit at the top left, the loose end
   running out to the right with a frayed tip; hemp, and a pale rope.
7. **The driver seat**, `objects/driver_seat.png` and `_2` (owner, Normal 98: "the chairs in
   the engine room look too dark"; the redraw's were two near-black colours): a padded seat on
   an iron post and foot, a headrest, a seam across the back, the cushion's lit top; brown
   leather (the wood ramp's middle) and olive leather. The train seat (blue, red) was not dark
   and is unchanged.
8. **The reeds**, `wide/reeds.png` and the eight corners (owner, Normal 138: "The lake contains
   reeds but these have weird background, I don't understand"; the redraw drew a blue water patch
   with its own ink edge behind them): one clump on each of the L's three squares on transparent
   ground, so the lake's own water shows, green blades of two shades leaning out, three brown
   cattails on their stems, a broken ring of ripples in the water's light step at the foot (no
   ink: a mark on the water), and a lily pad on one square.
9. **The L hedge**, `wide/hedge_ne1` ... `hedge_sw2` (owner, Normal 98: "The hedge looks weird,
   like two hedges combined", "the shadow of the hedge looks off"; the redraw's corners were two
   straight pieces side by side, each with its outline, ends and a side face): made by a script
   from the straight hedges in use (`hedge_h1`, `_h2`, their colours and their front's leaf
   texture) as one clipped box with one outline: in each square the top rows 1 to 11 and the front
   12 to 28 as in the straight hedge; where two squares lie one above the other the top runs on
   through both, so the turn is one surface; a front that meets the other arm's top takes a dark
   crease, never a side face. The game's shadow follows the outline, so one outline gives one
   shadow.
10. **The frames** (owner: "the candle should have a small animation, and flicker effect on the
    light e.g. the flame should have 2-3 frames that change randomly and look like fire"; "the
    fountain on 4,4 should have a small animation too"), named for the view's drawn frames
    (`<key>_f1`...): `objects/candle_f1`..`f3`, the candle and holder of `candle.png` with the
    flame upright, leaning left and short, leaning right and tall, each a pale core, a yellow body
    and an orange edge; `candle.png` is now the first frame (the redraw's candle had lost its
    flame when its glow was cropped, 12.67: only the wick's ink was left).
    `objects/fountain_f1`..`f3`, the fountain of `fountain.png` (unchanged) with its jet's crest
    at three heights and its drops falling out and down. The second variants' frames: 12.69.

`assets/art/sizes.json` has a row for each (`"how": "grid32"`, the door `"grid32_wall"`, a note
naming this section; the rose bush's rows taken out). **Left to the code** (the board's and the
rules' sessions): the view lays the tops by the new contract (one square, the foot line on the
table's top) and draws `door_open` for an open door; the kind "rose bush" renamed "flower bush"
(art name `flower_bush`). Until then the art test lists "rose bush" as awaited (`test/widgets/art_test.dart`), to take out with the rename. **Seen on the before renders and not redrawn** (to list, not this
round): the corner bench on the ship's deck (Normal 143) reads more like a fence, a tall bare
post at one end and a dense slatted rail; the berry bush's red berries are drawn as small
plus-shaped dots that read as little flowers (the guide asks round 3 x 3 berries); the stream's
plank bridges are drawn off the square's middle (the owner's "off-center"); the reading lamp's
shade on the bedside table is small and dark; the bunk berth's ladder and the platform's trunk
stack are dense and dark against the farm pack's flat look; the bunk
(`objects/bunk.png`) is still an 80-pixel drawing.

### 12.69 The owner's rulings on 12.68's sheets (2026-12-11, night; owner)

On the sheets of 12.68 (`output/scratch/more27/`) the owner kept the flower bush (pink and white
as drawn) and the tops' place (the foot line), and asked for the five changes below, drawn by
hand in the same way (`output/pr2/`: `door.py`, `berry_bush.py`, `anim2.py`, `deck_hatch.py`;
review sheets `output/scratch/more32/`, the door closed beside open on walls across and running
down, at the board's size and enlarged). Drafts until the owner's verdict.

1. **The open door at 60 degrees** (owner: "It looks like shit. Please draw wider, 60
   degrees"). A 60-degree leaf as long as the doorway is wide reaches 0.87 of its length past the
   wall; the closed door's 21 x 21 canvas holds 10 rows on each side, so the first try's leaf was
   a stub. **`objects/door_open.png` is now 32 x 32, one board square, and the view lays it in a
   box of ONE square centred on the wall's middle** (door.png keeps its 21 x 21 in 0.66 of a
   square; both are then the board's art pixel), turned a quarter for a wall that runs down as
   before. The wall runs between rows 15 and 16; the posts as the closed door's (ink, wood, ink,
   7 rows over the wall), 18 pixels apart with the doorway clear between them; the leaf three
   pixels thick seen from above, hung on the left post, 14 rows down and 8 across (60 degrees,
   16 pixels long, the doorway's width), its free edge a darker step, the handle near it.
   `sizes.json`: `"grid32_wall"`, 32 x 32. **The view must change**: the open door's box is one
   square, not 0.66 (or, for both: a box of width/32 of a square, which gives 0.66 for 21 and 1
   for 32), and the wall is not drawn in the doorway.
2. **The berry bush's berries round** (on the sheet the plus-shaped dots read as flowers beside
   the flower bush): `objects/bush.png` and `_2` keep their leaves; the old berries painted over
   with the leaf colour round them and five clusters of three round 4 x 4 berries laid on the
   dome, each lit at its top left, a darker lower edge, the leaves' darkest green round it; red,
   and blue in the second.
3. **The second candle's and fountain's frames**: `objects/candle_2_f1`..`f3` (the candelabra
   with three small flames, each frame leaning each flame its own way so they never move
   together; `candle_2.png` is now f1, its flames had been cropped with the glow like the
   candle's) and `objects/fountain_2_f1`..`f3` (the round basin's jet at three heights, its drops
   falling out, a ring of light moving out on the pool).
4. **The deck hatch in place of the rope coil** (owner: "The rope still looks like shit. Maybe we
   can draw something else instead?", then the deck hatch by multiple choice; people stand on
   it): `objects/deck_hatch.png` and `_2`, on the rope coil's 32 x 42 canvas (the rise unused),
   straight from above like everything flat: a square hatch 26 x 24 set in the deck, an iron rim
   with a bolt at each corner, four planks across with their seams and staggered joints, two iron
   straps with rivets, an iron ring handle on the middle; dark oak, and painted teal in the second.
   Readable on the deck, wood and metal floors (`4_deck_hatch_*.png`). `rope_coil.png` and `_2`
   deleted; the kind's rename is the rules' (until it lands the art test lists "rope coil" as
   awaited, like the rose bush).
### 12.70 The audit of every drawing (2026-12-11, evening; owner)

**Asked.** The owner, in words (TODO.md, "The audit of every drawing"): "please use a
subagent to audit the objects, how they look like, whether they have easy recognizable
shapes, colors and pixels ... Please ensure visual quality, easy recognizable shapes and
homogenous style across all objects, Some hedges for instance i noticed that they fill only
half of the square, leaving room (theoretically) for people to be there ... Please have one
more look on the objects and people faces etc.. The artwork at the top looks fine for the
moment". The same evening, three refinements: **contours first** ("ensure that the contour
of the objects are recognizable"); **fill is not edge to edge** ("It's ok for some shapes
like counter tops for instance to fill only 80-90% for instance of the space"); **leave out
what is under work** ("The image audit could leave out for now the images under work or
subject to change").

**The fill rule (owner, 2026-12-11, by multiple choice).** *Why:* a square that looks half
empty reads as a square a person could stand on, the owner's hedge.

- (a) **Things that act like a wall** (hedges, fences, walls, rock walls and similar
  barriers) **fill their squares edge to edge**, a long one continuous across its squares.
- (b) **Things people can be on**, "Depends on object": rugs and mats fill most of the
  square, stools and chairs smaller, sofas and beds as now; only clear outliers are fixed.
- (c) **Counters, desks and other furniture: open** ("85-90%"; the owner wants visual
  options first, and maybe people behind counters). Not changed; measured and listed.

**How it was audited** (agent; scripts and pictures in the worktree's
`output/scratch/more29/`: `tools/`, `audit/`, `fixes/`, `boards/`): 974 files measured
(colours, colours off the palette, half-transparent pixels, the ink share of the outline,
detached specks, fill of each square, halos, leftover grid lines), 623 on contact sheets
with each drawing's filled black silhouette beside it (the contour test: named from the
outline alone?), and real boards rendered. Left out of the fixes: the files another agent
is redrawing (door, window, rose and flower bush, tops, stool, deckchair, rope coil, driver
and train seat, reeds, the hedge corners, candle, fountain) and those under work (every
table, counter and desk kind with a blank, the plank bridge, the boats, the berry bush, the
waterfall, the life frames).

**What it found, in short.** The 32-grid drafts of the Detective places are clean as pixels
(no colour off the palette, no half-transparent pixel, the outline ink) — what remains is
shape, view and fill. The other modes' 80-pixel drawings (Cats, Christmas, the finds, the
people's heads but the four redrawn, all cats, the Christmas cast) are the old style (no ink
outline, 100 to 200+ colours, corner views) and wait for their redraw to the guide.

**The hand fixes** (every one by `output/scratch/more29/tools/fixes.py`, a function per
fix with its reason; before and after at 1x and 4x in `output/scratch/more29/fixes/`; all
23 files added to `hand_fixed.txt`; canvases unchanged, `sizes.json` bytes updated). They
are touch-ups of drafts, not final art:

| Files | Was | Now |
|---|---|---|
| `wide/hedge_v1`, `_v2` | the standing hedge 18 of 32 pixels wide (0.52 of each square): the owner's example | drawn again by hand full width (0.93), from the lying hedge's pixels: its top face light down the two squares, its front with the lying hedge's two leaf clumps at the bottom end, leafy steps in the outline; `_v2` in the lying second's colours (rule (a)) |
| `wide/fence`, `_h1`, `_h2` | pickets 19 (or 24) rows high, half the square (0.46) | the pickets taller (rows 2 to 30, 0.71 and 0.77), plain picket rows repeated, posts, rails and tips kept (rule (a)); the white fence's single-pixel specks merged into their pickets |
| `objects/round_rug`, `_2` | a squashed ellipse (a 3/4 view), 0.42 of the square | a circle 28 across seen straight from above, the old rings read along its middle, the ink outline, a lit arc top left (0.60; rule (b), ArtStyle.md 3) |
| `objects/mat`, `_2` | a plain box lid, 17 rows (0.46), no fringe | 27 rows (0.68), the guide's fringe as ink tassels at its short ends (rule (b), ArtStyle.md 8) |
| `wide/air_mattress`, `_h1`, `_h2`, `_v1`, `_v2` | lying: small (0.34) and in a 3/4 view; standing: from above, 7 rows off centre | lying = the standing one mirrored on the diagonal (pillow left, lit edge top), 0.78 each square; standing centred (rule (b)) |
| `objects/vase_2` | a 7 x 8 blob, unreadable | the first vase's silhouette and shading glazed red (a small thing is 12 to 20 pixels, ArtStyle.md 2) |
| `objects/pine_tree_2` | its trunk in the red ramp (read as a red pot) | the trunk in the wood ramp |
| `wide/fallen_tree`, `_h1` | a cutter's grid line through the drawing | cleared |
| `vintage/wide/mail_sacks_v2` | a cutter's grid line down its left | cleared |
| `objects/campfire`, `tent`, `wide/clothes_rack_v1` | detached specks of ink | cleared |
| `christmas/lost_star` | a cream sticker rim 4 pixels wide round the star (from a white sheet) | cleared to the star's own outline |

**Needs a redraw (listed for the owner; not pixel work):** the standing whiteboard and
volleyball net (seen edge-on they are a bare pole; unnamable from the outline), the control
console lying and standing (a slanted corner view, dark mush), the standing clothes rack
(reads as a feather), the safe and its second (a corner view with a side face), the second
washstand (a tilted wall basin, unnamable), the sunbed (reads as a fridge), the park bench
(a corner view), the Vintage crate, trunk, suitcase and serving trolley (corner views), the
roll cage of parcels (`wide/mail_sacks`, two separate cages with a gap, not one long
object), the larder shelves of the other modes (one square of drawing in a two-square
canvas); and all the 80-pixel drawings of the other modes, to the guide. The heads, found
mixed (four at 48 pixels filling the square, 49 at 80 pixels, smaller and softer), are drawn
again below.

**The heads (owner, 2026-12-11, the same evening).** On all 53 people's heads at board size:
"Lena has red eye on the left. Victim we don't use any more. Eli looks off, Zak has a goatee
but I don't quite understand. The eyes look odd for almost all of them. Please give them a
uniform style of the eyes, and clearly recognizable shapes for nose and mouth areas"; "Eli: A
teenager is fine"; then "Please ensure uniform head styles and eye position so they fit the
glasses/eyewear/hats/scarf". Three face styles were shown on one sheet. The owner chose C, the
template ("Looks good, but please check every character ... some of the characters ... have
weird ears") and the scarves moved down (docs/ArtStyle.md 13.1).

- `people_heads/victim.png` deleted (unused since GEN-059; `cats_heads/victim` stays, the
  cats' mouse). The art test counts 52 heads.
- **A first redraw by rule** (`output/scratch/more29/tools/heads.py`, sheets
  `heads_after.png`, `cast_after.png`; the files kept in `output/scratch/more29/heads_v1_files/`,
  not in `assets/art`): every head brought to 29 x 29 with its hair from the drawing in use
  and its face drawn again on the template's rows; the looks at 29. **Rejected by the
  validator** (51 of 52 heads: faces, or the collar lost in the reduction; 7 of the cast; 22
  of 26 looks: hats too small or plain, glasses lopsided, scarves read as collars with no
  knot). The owner then: "I think 29 pix, but might need to regenerate all of them using
  chatgpt and gemini" (and raised the image budget to 30 USD).
- **Heads v2, from AI sheets** (`output/generated/heads29/`). Gemini and ChatGPT each drew
  the four head sheets, every person described from its description and its drawing in
  use, and ChatGPT drew one sheet of looks; 0.92 USD in all. ChatGPT's set was the more
  even (one head size, one eye line) and was taken for every head. Each head was brought to
  29 x 29 (27 rows high, foot on row 28) and the model's inner ink lines were cleared. The
  model's eyes became style C on the template's rows, and the outline was drawn again round
  the silhouette. Each blink frame was made from its final head
  (`output/scratch/more29/tools/heads2.py`, `build_v2.py`).
- **The cast and the looks of v2:** Santa, Mrs Claus, Noel, Juniper, Tinsel and Blitzen
  were drawn the same way. Frosty is ChatGPT's drawing, its coal eyes centred and its
  carrot whole. Comet, Dasher, Vixen, Ginger and Pebble keep the files that passed in v1.
  The flat cap, the straw hat (a full brim), the bobble beanie (head-wide), the beret, the
  cowboy hat and the cap (with its peak) were drawn again, and so were the seven scarves (a
  band from row 21, a knot, a hanging end). Hats 01, 02, 05 and 09 are kept from v1, and
  the glasses are v1's with the left lens mirrored about x 14. The validator passed the
  cast, all looks and the cats' looks.
- **The cats keep their 80-pixel looks** (`overlays/cats/`): the people's looks are 29 and
  the cats' heads 80, and one piece must not show two pixel sizes (the owner, 2026-12-11:
  "Some items are too pixelated ... while others have higher resolution"). `Art.looks(person,
  cat:)` picks the `cats/` series in Cats mode; test in `test/widgets/standing_test.dart`.
- **Heads v3** (`output/scratch/more29/tools/fix_v3.py`; sheet `heads_v3.png`). The
  validator's second round passed 30 of the 52 heads; 22 were rejected, nearly all for
  skin taken from the wrong ramps. Jade and Zak had a pine yellow, which on East Asian
  characters is a stereotype the game must not ship. Five dark skins had been lightened,
  and eight faces had turned orange from the wood and brick ramps. Each rejected face was
  put back on its original tone's skin ramp (base, light and shade read from the drawing
  in use on main), and the blotches were cleared: Ivan's and Victor's grey, Gus's scalp,
  Vince's yellow, Vicky's blocks and strands, Vera's streak as one rose band, and Bea's
  skin tongue. Their blinks were made again.
- `sizes.json` rows `"how": "head29"`; every file in `hand_fixed.txt`.

**Listed for rule (c) (not changed):** every counter, desk and table measured per square
(the worktree's `output/scratch/more29/audit/fill_table.md`): the counters lying 0.54 to 0.71
of each square, standing 0.53 to 0.57; the long table 0.59, the long desk 0.50 to 0.58, the
piano 0.42 to 0.44 (about 1.5 squares by design), the small table 0.37, the dining table
0.36, the school desk 0.44.

### 12.71 The owner's rulings on 12.69's sheets (2026-12-11, night; owner)

On the sheets of 12.69 (`output/scratch/more32/`) the owner approved the open door at 60 degrees,
swinging as drawn, and asked for three changes, drawn by hand in the same way (`output/pr2/`:
`deck_hatch.py`, `berry_bush.py`, `anim2.py`; review sheets `output/scratch/more34/`, old beside
new at the board's size and enlarged). Drafts until the owner's verdict.

1. **The deck hatch in metal** (owner: "Please make it metal grey with a clearly visible
   handle"): `objects/deck_hatch.png` and `_2`. The same square hatch in its dark iron rim with a
   bolt at each corner, now a steel lid lit along its top and left edges, and a big bar handle
   across its middle: a dark iron U, 12 x 5, its top edge in the metal's lightest step, on two
   feet. `deck_hatch` is mid steel with a row of rivets round the lid; `deck_hatch_2` is a paler,
   plain grey lid.
2. **The berry bush** (the owner picked all three: "Smaller, many berries", "Hanging bunches",
   "Different leaves"): `objects/bush.png` and `_2` drawn again from scratch.
   - A dark glossy mound with a serrated outline of small points, and pointed leaves inside drawn
     as lit strokes with a dark vein (holly or bramble), so its outline is spiky where the flower
     bush's is round.
   - Seventeen small 2 x 2 shiny berries, each lit at its top left.
   - Four grape-like bunches hanging at its edges: rows of three, two and one berry, a pixel
     apart, under a short stalk.
   - Red berries, and blue in the second.
3. **The candelabra in light brass** (owner: "lighter brass with highlights"; the drawing in use
   was nearly all ink): `objects/candle_2.png` and its three frames, `candle_2_f1`..`f3`. A
   round foot, a stem with a knob, two arms curving up, three cups and three cream candles (the
   middle one higher), all in brass in four steps lit at the top left. The three small flames
   still lean their own ways in each frame; `candle_2.png` is the first frame. It stays inside
   its square: the candle has no rise (docs/ArtStyle.md 9).

### 12.72 Round 4: the audit's redraws, the simpler drawings, the mode doors (2026-12-11, night; owner)

**Asked** (TODO.md, batches 2, 3, 7 and 10 of the owner's answers; the coordinator's emulator
audit, `output/scratch/more36/`): the flower bush with fewer, bigger blooms and leaves between;
what the audit of 12.70 found pixel work cannot fix; the crowded drawings simpler; the three mode
doors (item 206); the unused UI art deleted (item 149); and, from the emulator audit, every
hedge's top told from the grass and the corner bench's standing arm read as a bench. All are
**drafts** until the owner's verdict on the phone. Scripts in the worktree's `output/a4/`
(`cut.py` the reduction, `hand/*.py` one per hand drawing, `install.py`, `review.py`); before |
after sheets, each drawing at 1x on its squares and at 4x: `output/scratch/more38/` (01 to 12).

**How the AI sheets were made.** Four sheets, each asked of both models on magenta with the farm
pack as the style picture and the prompt blocks of docs/ArtStyle.md 15.3 (one view, no corner
view, every edge horizontal or vertical, no shadow): twelve one-square things (4 x 3), six long
things lying (2 x 3), eight standing (4 x 2), the three doors (1 x 3). **ChatGPT was the better
for every object sheet** (Gemini drew the cells out of place on the first, a roll cage in
perspective and a console with curved screens on the others); its transparent dark glow was cut
at alpha 224. For the doors Gemini drew the magnifier knocker and the cat flap, ChatGPT the snowy
door. One try a sheet sufficed. Each drawing was reduced by `output/prompts_style/style_tools.py`
(the mode of each block of palette-snapped colours, the object ramps only, at most 24 colours, the
ink outline) into a box set by its class (docs/ArtStyle.md 2). **Cost 0.80 USD** (8 pictures; the
ledger at 19.23 of 30).

| Files | Was | Now | How |
|---|---|---|---|
| `objects/flower_bush`, `_2` | seven blooms of 7 x 6 close together | five blooms of 9 x 9 (five round petals lit at the top left, a 2 x 2 yellow heart, a dark-green edge), pointed leaf sprigs showing between them; pink, white | by hand (`flower_bush.py`) |
| `wide/blackboard_v1`, `_v2` (the whiteboard) | edge-on, a bare pole | **facing the camera** on its two squares: a tall white board in its frame (grey; teal), a red circle, a blue house and a green line in marker, a pen tray, two legs on castor feet | by hand (`standing.py`) |
| `wide/volleyball_net_v1`, `_v2` | edge-on, a bare pole | **facing the camera** down its three squares: a post at each end on a foot (red; blue), the white tape down the left, the cord down the right, the mesh as open squares the floor shows through, the ball. **Deleted 2026-12-12** (owner, art round 4: "no vertical nets please, just use something else instead"): the net lies only across since (`acrossOnly`, GEN-046) | by hand |
| `wide/control_console` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2` | a slanted corner view, dark mush | lying: a low desk front and above, three screens, four big buttons, a plain front with vents (light grey; steel blue with green screens); standing: turned, the screens along the LEFT (its back, `drawnBacks`) facing right, a column of buttons, the end panel toward us | AI (ChatGPT) |
| `wide/clothes_rack_v1`, `_v2` | read as a feather | facing the camera: a chrome frame with two rails, three garments on each | AI |
| `wide/mail_sacks` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2` (the parcels' roll cage) | two separate cages with a gap | ONE wheeled wire cage with shelves of parcels (silver; yellow) | AI |
| `wide/larder_shelves` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2` | 80-pixel drawings, one square of shelf in a two-square canvas | on the 32 grid (64 x 42, 32 x 74), filling the length: three shelves of big jars and a cheese lying, five shelves standing (honey pine; dark wood with pale jars and a crock) | AI |
| `objects/safe`, `_2` | a corner view with a side face | front and above: a round dial, a lever, hinges, feet (steel; navy with a brass dial) | AI |
| `objects/washstand_2` | a tilted wall basin | the first washstand's pedestal basin glazed cream and stone with a brass tap (the family's one form, docs/ArtStyle.md 8) | by hand (`simplify.py`) |
| `objects/sunbed`, `_2` | read as a fridge | a lounger running up the square, its back raised at the top, a striped cushion, a white frame (teal; orange) | AI |
| `wide/park_bench` (h1 copy), `_h1`, `_v1` | a corner view | lying: two back boards on iron posts, the seat's slats, iron arm-ends; standing: the slats down the squares, the back edge-on along the left, the iron ends across | by hand (`park_bench.py`) |
| `vintage/objects/crate`, `_2`, `trunk`, `_2`, `suitcase`, `_2`, `serving_trolley`, `_2` | corner views | front and above: the crate's slats and brace; the trunk's domed lid, straps, brass corners and lock (brown; green); the suitcase on its edge with handle and clasps (tan; teal); the two-tier trolley with ONE thing on top (a white teapot; a copper kettle) | AI |
| `wide/long_desk` (h1 copy), `_h1`, `_h2` | a monitor, papers and clutter | the blank desk and its monitor only | by hand |
| `wide/service_desk_v2` | a cloche hanging over both edges | a small brass service bell, 9 wide, inside the top | by hand |
| `wide/display_case_h2` | a bowl and a vase, speckled drawer fronts | the vase alone under the glass, three plain drawers | by hand |
| `objects/dining_table`, `_2`, `vintage/objects/dining_table`, `_2` (the train's) | a lamp that read as a head, a cup, a candle | the blank table with one small cup on its top; the Vintage blanks' leftover speck cleared | by hand |
| `wide/hedge` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2`, the eight corners | the top the grass's own green (the emulator audit: "an outline with two dark boxes") | one mapping per variant for every piece: the top teal (#23897a; the second #196b5f), the front dark green (#215c2f; #173f2a), still lighter on top than in front; leaf clumps on the top every 16 pixels across, staggered every 8 rows, so neighbouring pieces' clumps line up | by hand (`hedges.py`) |
| `wide/corner_bench` (ne1 copy), `_ne1`, `_ne2`, `_nw1`, `_nw2` | the standing arm a plain upright plank | the arm as a bench from above: the back edge-on along the outer edge with three rails to the seat, the seat's short boards across it (wood), or a cushion with the lying arm's red stripes (the second); nw the mirror; the se and sw corners (a cushioned seat seen from above already) unchanged | by hand (`corner_bench.py`) |
| `ui/door_detective`, `ui/door_cats`, `ui/door_christmas` (new, 192 x 128) | (each door built from the kit) | a dark panelled study door with a brass magnifier knocker in green wallpaper and wainscot; a cream cottage door with a hinged cat flap in a brick wall, four paw prints walking to it; a plank door with a holly wreath and a red bow, snow on its lintel and step, in a snowy stone wall under a winter sky; no words, no lost things. On the main page from 2026-12-12 (owner: "the three mode doors wired into the main page") to 2026-12-14, when board scenes took their place (APP-UX-017); kept in the bundle, unused | AI, reduced to 96 x 64 on the palette (at most 32 colours), the flap and the paws by hand, enlarged twice |

**Deleted (item 149):** `ui/stamp_red.png` and `ui/mark_star.png` (no screen shows them; the
lock was gone already; `stamp_green` stays, the solved card's stamp). Their rows left
`sizes.json`.

**Left to the code** (a later screens task): the three doors are under `assets/art/ui/` with
`sizes.json` rows (`"how": "drawn"`) and are not wired into the home screen. The larder shelves
are now grid32 files (64 x 42, 32 x 74), laid by `gridRise` like every redrawn drawing.

**Questions for the owner.** The standing larder shelves and clothes rack are drawn facing the
camera like the whiteboard and the net (the turned view of docs/ArtStyle.md 3 reads as a strip at
32 pixels): is that the rule for every standing shelf? The hedges' top teal: or a darker green?
(Answered 2026-12-12, 12.73: every standing shelf, rack and board faces the camera; the teal kept.)

### 12.73 Round 5: the owner's verdict on round 4, by hand and minimal (2026-12-12; owner)

**Asked** (the owner on `output/scratch/more38/`, TODO.md "Art round 4 ruled"): kept the hedges'
teal top; ruled that every standing shelf, rack and board faces the camera; and "Look again at
tiny farm, how minimalistic it is and aim for something like that" (`input/farm_example`: flat
fills in two or three shades, one dark contour round every part, few parts). **Every drawing of
this round is drawn by hand** (`output/a4/hand/round5.py`): each part (a button, a jar, its lid, a
cup's handle, a teapot's spout) is drawn on its own canvas and outlined in ink before it is laid on
the drawing, so every part has its own contour. No AI picture (0 USD). Before | after sheets at 1x
and 4x: `output/scratch/more41/` (01 to 08). Drafts until the owner's verdict.

| Files | The owner | Now |
|---|---|---|
| `objects/flower_bush`, `_2` | "flower petals need to be better defined" | four big blooms, each of five round petals drawn one by one with its own dark ring (rose; grey for the white), so the seams between petals show; the bloom's outline ink; a 3 x 3 heart; the leaves between the blooms |
| `wide/control_console` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2` | "all buttons should have contours clearly defined" | the four buttons each a colour block lit along its top in a full ink frame (red, yellow, green, blue); the rest of round 4's console kept |
| `wide/clothes_rack_v1`, `_v2` | "some black at the top of the clothes ... identical t shirts" | a chrome frame with two rails, two identical T-shirts on each (blue; red), each with its contour and a lit left side, on grey hangers (no ink above the shirts) |
| `objects/safe`, `_2` | "contours ... like the safe" | a body with a lit top, the door as a panel in a dark line, a round dial with its contour and a mark, a bar handle, two hinges, feet; grey, navy with brass |
| `objects/washstand_2` (the sink) | "same for the sink" | a cream basin, its water bowl in a taupe line, a stone pedestal and foot, a brass tap, each part outlined |
| `objects/sunbed`, `_2` | "the green-white dashes are too high in contrast ... dimmer color with contour" | the raised back with a cream pillow and the long bed, each a white frame's rails round a cushion in two close tones (teal; orange and sand), legs |
| `wide/park_bench` (h1 copy), `_h1` | "the horizontal benches are seen from below, should be seen from top" | seen from the top: the back as a strip along the top, three seat slats, the iron ends, small feet; the standing one kept ("almost ok") |
| `vintage/objects/serving_trolley`, `_2` | "the tea pots look weird ... clearly defined details and less details" | two trays on two legs, two wheels, a handle; a round teapot with a lid and knob, a spout and a handle loop with its hole (white; copper on the green trolley) |
| `wide/larder_shelves` (h1 copy), `_h1`, `_h2`, `_v1`, `_v2` | "basic jar lids, and use contour also for cheese ... needs to be re-done" | a cabinet with three shelves lying, five standing; jars 6 x 8 with a plain lid (brass; grey) and the jam's colour, a glint; cheese wedges with a sloped top, rind and two holes, each outlined |
| `wide/long_desk` (h1 copy), `_h1`, `_h2` | "the monitor should be slightly up" | the screen 5 rows higher on a longer stem, its base on the top, a keyboard |
| `wide/service_desk_v2` | "should be a bell not a triangle" | a round brass dome (rows 5, 7, 9, 9 wide) on a dark plate, a knob on a short stem |
| `wide/display_case_h2` | "ok to have two objects, but defined better with contour" | a bowl of red fruit and a teal vase, each outlined |
| `objects/dining_table`, `_2`, `vintage/objects/dining_table`, `_2` | "the coffee cups should be clearly defined with contour especially the holder" | a cup 5 x 4 with its tea, a handle loop with a hole, a saucer, each outlined |
| `life/snail_f1`, `_f2` | (the coordinator's emulator audit: on a path the snail read as see-through, its body in the gravel's own taupes) | the body in the rose ramp (#c97a7e, its shade #a65a64), warmer and darker than gravel, stone and sand and apart from grass; an ink line where the shell meets the body, so the shell has its whole contour; canvas and frames unchanged |

**Narrow tops** (owner, 2026-12-12, by multiple choice: "Small items for them"): a counter that
runs down the board (a worktop or a bar standing) shows a top only about 10 art pixels wide, and
every top of `tops/` is wider, so the view draws them at half size. Eight new tops at the board's
pixel, each at most 10 pixels wide with its contour, on the tops' contract (docs/ArtStyle.md 1.1:
32 x 32, centred across, the lowest pixel on row 24), drawn by hand
(`output/a4/hand/narrow_tops.py`): `tops/narrow_cup` (a cup on its saucer, a handle loop),
`narrow_vase` (a teal vase with one red flower), `narrow_phone`, `narrow_salt_pepper` (a white
and a brown shaker; since 2026-12-12 the PixelLab drawing of two cups, renamed `narrow_coffees`,
section 14), `narrow_plant` (a round plant in a clay pot), `narrow_candle` (on a brass
dish, lit), `narrow_mug` (red, a handle loop), `narrow_books` (two books stacked, their pages
showing). `sizes.json` rows `"group": "top"`. **Left to the view:** pick from them for a narrow
counter.

**The standing volleyball net** ("no vertical nets please, just use something else instead"):
not drawn here: another agent makes the generator lay the net only across a row and deletes
`wide/volleyball_net_v1`, `_v2` with their `sizes.json` rows (the coordinator, 2026-12-12).

### 12.74 The engine's nose, three looks in four headings (2026-12-12; DRAFTS, awaiting the owner)

For the station (GEN-100; owner, 2026-12-11, night: "the engine's front square its drawn
nose (an object, nobody on it)"; "the Steam Train with a steam engine's nose"). The front
square of a train's engine is drawn as an object nobody stands on, seen from straight
above, 32 x 32 in four headings (`train_nose_{n,s,e,w}.png`, `n` heading up; the plain
`train_nose.png` is a copy of `_n` for the glossary). There are three looks. In
`objects/` is the modern electric engine: a red shell 26 px wide (the station mock's red,
to meet the code-drawn cab), rounded at the front, with a yellow end panel, two lamps in
dark rims, a dark windscreen band in two panes, and a grey roof with grilles and a
pantograph shown as a diamond. In `storybook/objects/` (the Snow Train) the same nose has
snow drifted on its roof, along the windscreen top and on the front's crown, with a holly
sprig on the yellow panel. In `vintage/objects/` (the Steam Train) is a steam engine's
front: a red buffer beam with two buffers and a hook, dark running plates, a black
round-fronted smokebox, a dark green boiler with brass bands, the chimney as a dark ring
and a brass dome. Drawn by an agent by hand, pixel by pixel in Python and Pillow
(`output/scratch/more45/noses/draw_noses.py`, the sheet `noses_sheet.png` beside it), no
AI image (cost 0). Each look is drawn once and turned for the four headings (down a flip,
not a half turn), the light from the top left laid on after turning. **Drafts**: the
pantograph and the holly are a few pixels and may want the owner's hand; the kind was
named `train nose`, not "engine nose", because it stands in the area "Engine" (the
area-names rule).

### 12.75 The train seat from the side, the roll cage without its mesh (2026-12-12; DRAFTS, awaiting the owner)

From the board review of the morning of 2026-12-12 (the night check's subagent; the owner:
"fix the board problems"). **The train seat** (`objects/train_seat.png`, `_2`) read as a blue
standing figure on Hard 7: the AI draft of 2026-12-11 showed it from the front, its back
upright the height of the square. Drawn again by hand from the side: a back half a square
tall with its white headrest cover, the seat cushion (its top and its darker front), a grey
pedestal and foot, on the 32 x 42 canvas without using the rise; blue with its back on the
left facing right, red mirrored (the colours of the old drafts). **The roll cage**
(`wide/mail_sacks.png`, `_h1`, `_h2`, `_v1`, `_v2`, the modern trains' Parcels and Baggage
Van) cluttered under the crosses on Very hard 52: the wire mesh of thin ink lines inside its
frame taken out, the frame, the shelves, the parcels and the wheels kept, with a thin bar at
the thirds (lying) or the middle (standing) in the frame's colour. The Steam Train's mail
sacks (`vintage/wide/`) are untouched. Both by an agent in Python and Pillow
(`output/scratch/more47/tools/seat.py`, `cage.py`; sheets `output/scratch/more47/art/`), no AI
image. **Drafts** until the owner's verdict.

### 12.76 The engine's nose two squares wide (2026-12-12; DRAFTS, awaiting the owner)

For the cars two squares wide (GEN-100 as amended on 2026-12-12; the owner's option A of
`output/scratch/more48/`): the nose of 12.74 spans both lanes of the engine's front line,
one object of two squares. Three looks in four headings, moved from `objects/` to `wide/`:
`wide/train_nose_{n,s}.png` 64 x 32 (heading up, down), `_e`, `_w` 32 x 64 (right, left), and
`train_nose.png` and `_h1.png`, copies of `_n` (the first drawing a long kind has, for the
glossary and the art test). In `wide/` the modern red electric engine (a shell 58 px wide, as
the cars' shells stand in 3 px from the lanes' outer sides; the yellow end panel across, a
lamp before each lane, a windscreen of two panes with wipers, the grey roof with grilles and
the pantograph in the middle); in `storybook/wide/` the same under snow, the holly sprig in the
panel's middle; in `vintage/wide/` the steam front: a buffer beam across both lanes with a
buffer before each, the smokebox, chimney, dome and a boiler 24 px wide in the middle,
running plates with sand boxes either side. The one-square files are deleted. Drawn by an
agent by hand in Python and Pillow (`output/scratch/more49/tools/draw_noses2.py`, the sheet
`output/scratch/more49/noses_sheet.png`), no AI image (cost 0). **Drafts** until the owner's
verdict.

## 13. The PixelLab art in the game (2026-12-12; DRAFTS, awaiting the owner on the phone)

*Why:* the owner, 2026-12-12: put the new PixelLab art into the game "so I can see it on the
phone". The drawings of the full run (docs/ArtSpecPixelLab.md, `sprites/pixellab/`) are laid
into `assets/art/` by `py -3 tool/pixellab/install_art.py` (report in
`output/pixellab_install.json`). Drafts: most were reviewed by the owner on the review pages,
the rest are fixed drafts; none is final.

**What went in (983 files):** for every entry of `tool/pixellab/prompts.json` its v1, v2... (from
`sprites/pixellab/corners/` first, else `raw/`) under the entry's `target_files`, the four
renamed counters under their new names (kitchen corner counter, till counter, service desk,
canteen counter); a blank-top variant (`<id>_blank_v<n>`) under the target's `_blank` name;
the first drawing of a long or cornered kind (`wide/<name>`, what the glossary shows) from its
lying or ne v1; a mirror entry (nw, sw, the nose heading west) drawn from its source turned
left to right, unless PixelLab drew it after all. Objects 290, long and cornered 443, Vintage
33, Storybook 2, heads 96 (52 people, 32 cats and mice, 12 Christmas), looks 52 (people and
cats), finds 29, tops 25, floors 13. The drawn frames of the flames, the fountain and the
waterfall (`sprites/pixellab/anim/<id>_v<n>_f0..`) as `objects/<name>[_2]_f1..` on the same
canvas as their still; the old frames of a replaced drawing are taken out (they showed the old
drawing between the new stills).

**How the drawings are laid (64 art pixels a square):** each object is cut round what it shows
(with its frames, one box for all) and set on a canvas 64 a square wide, centred across it,
its foot 2 art pixels above its squares' bottom (today's grid-32 drawings stand 1 above), the
canvas higher by what rises above the squares (at most one square). Flat and floating kinds
(rugs, mats, boats, the plank bridges) keep PixelLab's centring. Heads, looks and finds are
copied as they are (64 x 64 on the head chart, 48 x 48): the view draws a head and each look
over it in the same 0.9 of a square. A top (32 x 32) sits in the middle of a canvas of one
square, 64 x 64, so that it is half a square on its table. Every file is in
`assets/art/sizes.json` as `"how": "pixellab64"`, `"per_square": 64`, its squares and rise.

**The view** (`lib/widgets/board_objects.dart`): `artGridOf` tells a drawing's grid by its width
over its squares (32 or 64 a square) and its rise; `artPixelOf` takes the grid; one-square,
long and cornered objects, the plank bridges, the engine's nose and the tops are laid at
their own grid's art pixel. On the grid of 64 a rise may be most of a square, so any kind is
drawn smaller (one square) or cut at its squares' top where the square above may not take a
rise (`mayRise`: an object there, the grid's edge, the rails); on the grid of 32 only the tall
kinds, as before. Floors (`lib/widgets/floor_paint.dart`): the painted floors whose PixelLab
tile went in (`pixelLabFloors`: concrete, grass, ice, metal, path outside built places, sand,
snow, stone, straw, tile) are laid square by square from the tile instead of painted; the
water stays painted (its waves and shore).

**Kept as before, and why:**

- Wider than its squares (more than 4 art pixels over: PixelLab drew them in a 128 canvas
  wider than one column), 45 standing drawings: bamboo, bank teller counter, bed,
  blackboard, bus v2, clothes rack v2, fallen tree, footbridge v2, haystack, lifeboat, log
  pile, park bench v2, planter v2, pool table, rock pool, ski rack, skylight v1,
  snow bank, steps, tractor, trunk stack, wagon v2, wrapping table (Vintage: trunk stack,
  mail sacks v1), and the engine's nose heading east in all three looks (drawn lying).
  Redrawn narrow and in since the night of 2026-12-12 (section 16).
- Another kind inside (docs/ArtSpecPixelLab.md 8b, fault 1): the luggage rack (suitcases),
  the cargo net (crates, sacks), the cargo pallet (sacks), raft standing v2 (a backpack),
  drying rack lying v1 (a toy train).
- The window seat: the view lays it onto its wall by the measured window band of its
  80-a-square drawings (`windowBands`, `windowSeatShift` in facing.dart), and its window is a
  wall piece; it waits for the walls.
- No picture: the till counter lying and standing (and its Vintage pair), the Vintage
  reception desk lying, car lying v1 (so the car's h1 to h3 are v2 to v4).
- Floors too dark for a pawn (APP-AST-004, mean brightness over 115): carpet, cobble, deck,
  festive carpet, forest, meadow, rock, roof tiles, soil, wood. Drawn lighter and in since
  the night of 2026-12-12 (section 16).
- Not yet put in (their code is not ready): walls, doors, windows, banners, screens,
  surroundings, critters, scene animations, board life (`life/`: only a first frame each).
  Since 2026-12-12 the banners, screens, critters and scene animations are in (section 14).

**Seen on the board pictures** (`output/scratch/more56/before`, `after`): objects on their
squares, heads and looks aligned (hats, glasses, scarves over people and cats), floors
seamless. Mixed: where one variant went in and the other was kept, a room may show a
PixelLab drawing beside a grid-32 one of the same kind. The cars are small on their two
squares (PixelLab drew them 91 of 128 wide).

**The raft, a raft of logs only** (owner, 2026-12-12, input/6.jpeg, "6: not a raft": the board
and the object card showed the Detective redraw's pedal boat as the "raft", Romanian "Plută";
the pedal boat becomes its own kind after bravo). The kind now draws four files, all PixelLab
log rafts on the grid of 64: `wide/raft` and `raft_h1` (raw/raft_lying_v1), `raft_h2`
(raw/raft_lying_v2, its barrel, crate, lantern and canvas taken off with one PixelLab
edit_image_pro_flash), `raft_v1` (raw/raft_standing_v1 narrowed by hand from six logs and an
oar to four logs, 57 wide, so that it fits its column). `raft_v2` is gone: the standing raft
has one drawing (v2 holds a sail, a backpack and an anchor; its edit lost the top logs). The
four pedal boats are set aside as `sprites/pixellab/unused/pedal_boat_as_raft_*.png`, and
`test/widgets/raft_art_test.dart` fails if the raft's files change or one of them is a pedal
boat, byte for byte or pixel for pixel.
## 14. The drop-ins of 2026-12-12 (DRAFTS, awaiting the owner on the phone)

The owner, 2026-12-12: "not all the animations and graphics seems to be in"; ruled the same day:
the scene animations as drawn frames, the place banners, the screen panels, buttons, tabs and
paper, the mode doors and tops, and the critters. `tool/pixellab/install_dropins.py` (it reuses
`install_art.py`'s laying) wrote them, each in `assets/art/sizes.json`, its report in
`output/pixellab_dropins.json`. The code that plays them: docs/features/BoardLife.md 14.

- **Scene animations** (`sprites/pixellab/anim/<id>_v<n>_f0..fN.png`): for every prompts.json
  entry with frames, its still (corners/ or raw/) and its frames laid together on the grid of 64
  (one canvas cut round all of them, so the still and the frames stand alike) and written to the
  entry's target and `<target>_f1`... (frame f0 is `_f1`; the old frames removed first, 94):
  swing, reeds (all four corners: the nw and sw from their own drawings, `wide/reeds_nw1`...),
  flower beds (likewise), tent, umbrella, clock, ship wheel, cow, pig, washer, stall, flower
  stall, kiosk (and `vintage/objects/kiosk`), cat tree, palm, beach grass, deckchair, diving
  board, washing line, wrapping table (lying), seesaw, ski lift, chocolate fountain, duck, the
  flames, fountain and waterfall again, and the tops' lantern, narrow candle and coffees. **Kept
  still:** the wrapping table standing (71 and 84 of 64 wide). **Not put in:** the spinning top
  (no kind of that name yet), the waterfall lying across (`waterfall_lying_v*`: no prompts entry;
  the owner's rule for the old v1 beside a wall is not built), the life drafts' new frames
  (`life_bird_v2`, `life_duck_v*`, `life_snail_crawl`: the creatures keep their frames).
- **The water**: `anim/water_anim_v2_f0..f8` to `floors/water_f1..f9` (64 x 64, tile-safe).
- **The critters**: `sprites/pixellab/critters/<name>.png` to `life/<name>.png` and
  `anim/critter_<name>_<motion>_f<n>.png` to `life/<name>_<motion>_f<n+1>.png`, as drawn (32 or
  48 canvases): 28 critters, 61 motions' frames.
- **The place banners**: `banners/x2/<place>_v1.png` (768 wide) over
  `ui/place_tops/<place>.png`, all 31; `place_tops.json` given their heights (75 to 116, ratios
  6.6:1 to 10:1). They are whole scenes, sky and all, where the old strips were cut out.
- **The screens**: `screens/<id>_v1.png` over `ui/<id>.png` at today's sizes: the ten panels
  (card, selected, done, hint, solved, button, pressed, tab, selected tab, bar), the paper, the
  three mode doors and the two mode tops (`top_cat`, `top_christmas_snow`); the button and the
  pressed button from their v2 (v1's face kept its cream label at 2.98:1, under the 3:1 of
  APP-UX-012's large labels; v2 3.11:1). `panels.json` is
  kept: the new frames measured at their middle are no thicker than its insets (the selected
  tab's bottom row is half-transparent as before).
- **Renamed**: `tops/narrow_salt_pepper` is `tops/narrow_coffees` (owner, review 2: "these are
  no longer salt and pepper"); `install_art.py`'s `RENAMES` and `table_tops.dart` follow;
  prompts.json and sprites/pixellab keep the old id.
- Seen on the board pictures in `output/scratch/more58/` (`before/`, `after/`, `compare_*.png`,
  `screens_before_after.png`, `banners_before_after.png`, `water_frames.png`).

**The decor hills, the rowing boat and the dune** (owner, 2026-12-12, input/9.jpeg and
11.jpeg). PixelLab (`create_1_direction_object`, 80 generations): decor hills for the hills
areas (docs/ArtStyle.md 22), sand 1 x 1 (4), 2 across (2), 2 down (2; one composed from two
1 x 1 mounds), snow 1 x 1 (3), 2 across (2), 2 down (2, composed); the dune redrawn as a
tall golden dune without the cactus ("no cactus on a beach"); the rowing boat ("boat")
redrawn with its two oars inside along its sides, the lying drawings 128 x 64 within one row
(the old v1's oars reached a square above and below: "it reads as 2x2"), and the standing
ones to match. Sources in `sprites/pixellab/decor/` and `raw/` with their .md; the old
files in `sprites/pixellab/replaced/*_2026-12-12b.*`. Laid by
`py -3 tool/pixellab/install_hills.py` (install_art's `lay`, only these targets).
**The bicycle** stands a tenth of a square above its square's bottom edge (`kindLift`,
board_objects.dart; owner, input/10.jpeg: its wheels sat on the edge).
## 15. The counters where staff stand, seen from the customer's side (2026-12-12, night; DRAFTS)

The owner, 2026-12-12 22:18 (input/behind_1-3.png): "it's unclear what "behind the counter"
means because the objects on the counter are facing the opposite way." Ruled: keep "behind"
(GEN-099 unchanged) and redraw the staff counters' props facing away from the camera. The
board's camera looks from the south, front-on: the counter's front panel faces the player (the
customer's side), its staff side is at the top of the drawing, behind its top. So what serves
the staff faces up the board, away from the player, and what serves the customer faces the
player. Reason: whoever stands on the counter's square (her head over its top) then reads as
standing behind it, at the till.

- **Tops** (`assets/art/tops/`, laid by the view on the blank counters, `kindTops` in
  `lib/data/table_tops.dart`): `cash_register_back` (the till from its back: a plain panel, the
  crank, a small customer display) on the till and shop counters; `screen_back` (a monitor's
  back casing) on the bank teller counter and the reception desk. Both PixelLab
  `edit_image_pro_flash` edits of the front views, held to their palettes; drafts
  `sprites/pixellab/raw/top_*_back_v1.png` with their .md. The card terminal (`pos_device`)
  keeps its face to the customer, on the face's near edge where the view sets every top; the
  bell and the papers read either way. The desks people sit at (long desk, corner desk) keep
  the front-view screen.
- **Drawings with their props** (the object cards, the glossary): `wide/till_counter`,
  `_h1`, `_h2` and the vintage three, the blank counter with the board's two tops laid on it
  by hand (Pillow, halved to the drawing's 32 a square); `wide/shop_counter`, `_h1`, `_h2`
  (their cash registers) and `wide/coffee_bar`, `_h1`, `_h2` (the espresso machine and the
  grinder, which the board draws as they are: the coffee bar has no blank) PixelLab edits of
  the drawings, the counters themselves unchanged; their raw drafts under the same ids, so a
  rerun of `install_art.py` keeps them. The old drawings in `sprites/pixellab/replaced/*_r8`.
- **Checked and left**: the blank counters themselves (front panel to the player, top behind,
  every way they lie across); the bank teller counters' glass (reads either way); the corner
  café counter (blank, the room's tops); the bar counter's taps on its drawings with props (thin
  handles that read either way; the board draws it blank); the reception desks' drawings with
  props (their monitors already show a dark back). The standing (down the board) drawings are
  not laid for these kinds since 2026-12-12 (`acrossOnly`, settings.dart).
- 6 PixelLab edits (34 generations). Pictures: `output/scratch/more65/`.

## 16. The standing redraws, the lighter floors and the minor fixes installed (the night of 2026-12-12; DRAFTS)

*Why:* the owner, 2026-12-12 ("not all the animations and graphics seems to be in"; ruled:
"lighten the 10 dark floors; redraw the 45 standing objects narrow enough for one column"),
and the round 7 minor fixes (`sprites/pixellab/minor_fixes.md`). The drafts were committed in
`sprites/pixellab/` (old pictures in `replaced/*_r6`, `*_r7`); this section is their install.

- **How:** `py -3 tool/pixellab/install_art.py`, then `py -3 tool/pixellab/install_dropins.py`
  again, because install_art lays an animated drawing's still alone while the drop-ins lay
  the still and its frames on one canvas (without the second run the seesaw, ski lift, pig,
  beach grass, washing line and wrapping table would have stood off their frames).
- **In:** the 41 standing redraws (bamboo, bank teller counter, bed, blackboard, bus v2,
  clothes rack v2, fallen tree, footbridge v2, haystack, lifeboat, log pile, park bench v2
  (its first file), planter v2, pool table, rock pool, ski rack, skylight v1, snow bank
  standing, steps, tractor, trunk stack, wagon v2, wrapping table (v1 now with its eight
  frames; v2's frames are still 83 wide, so it stands still), Vintage trunk stack and mail
  sacks v1); the east train noses (today, Vintage, Storybook) and log pile v2; the ten
  lighter floors, each over APP-AST-004's 115, eight of them now laid from their tiles in
  place of the painted floor (`pixelLabFloors`, floor_paint.dart: carpet, deck, festive
  carpet, forest, meadow, roof tiles, soil, wood), cobble and rock stitched from theirs as
  before; and the minor fixes that reach a file of the game (heads without collars, closed
  sacks, the duck without its water ring, the toy songbird, flower beds and reeds without
  props or water, troughs and steps without grass, the narrow cup without steam, the
  concrete tile evened, and more: see minor_fixes.md).
- **Kept as they were, on purpose:** the raft (owner, input/6.jpeg: logs only;
  `raft_art_test.dart`); the boat (owner, input/11.jpeg; section 14); the coffee bars and
  the shop counters (Behind, section 15: their raw drafts are the minor-fix edits, older than
  the turned props); the bank teller counters lying, the long benches standing, the snow
  piles, the snow banks lying and the toy counter standing (the gameplay audit's own fixes
  of 2026-12-12, laid after the drafts: straight benches and banks, visible glass); the
  desks' `tops/screen` (round 7 turned it to its back, but section 15 keeps the front view
  on the desks people sit at; its back is `tops/screen_back`, for the staff counters). The
  kitchen corner counter's se blanks did go in (bare, where the audit's still held a sink).
  The hills decor and the till counters were not touched by the install.
- **Seen:** fourteen cases before and after, still and alive (farm, cats' farm, cabin, city,
  hotel, forest, stable, ship, park, winter city, rooftops, snow train, school, workshop):
  `output/scratch/more67/` (`before/`, `after/`, `compare_*.png`, `audit_overlap.png`). The
  new floors are darker and more textured than the painted ones they replace (a deep red
  carpet in the Suite and the Bank, a brown deck); to judge on the phone.
- **The critters** (owner, 2026-12-12 23:38, input/bird_hover.png: "Bird seems to hover above
  that bush"): no critter on an object nor on the square just above one, and a soft shadow
  under the walking ones (docs/features/BoardLife.md 14).

## 17. Fixes of the second gameplay audit (2026-12-13; DRAFTS, awaiting the owner on the phone)

The emulator audit of main at f11bf34d (`output/audit_2026-12-13/report.md`, pictures in its
`shots/` and `render/`) found three art faults that needed no new drawing:

- **The east train noses** (`wide/train_nose_e.png`, `storybook/`, `vintage/`): the install of
  section 16 laid PixelLab's "east" drafts, which show a nose seen from the front with its
  windscreen at the bottom; on a train lying across (Detective Very hard 55) the nose pointed
  down the board, away from its track. The hand-drawn east noses of 12.76 are back (their
  outline the west ones' mirrored, `test/widgets/train_nose_art_test.dart`), `sizes.json` with
  them; the six drafts' .md now say `matches_name: no`, so `install_art.py` keeps them out.
  A nose drawn heading east in the PixelLab style is a question for the owner (report Q5).
- **The kitchen corner counter, first look** (`wide/kitchen_corner_counter_{se1,sw1}[_blank]`):
  navy cabinets and a green-grey top beside the ne and nw turns' brown cabinets and grey top;
  a Bakery held one of each. Recoloured by lightness onto ne1's ramp (an agent's script, no
  AI); the old ones in `sprites/pixellab/replaced/*_r8.png`;
  `test/widgets/corner_counter_look_test.dart`. Not touched: their round basin (ne has a steel
  sink) and the second look, whose se and sw cabinets are a lighter orange wood than ne's.
- **The tops** (code, `BoardObjects._topRects`): a kind's own top (`kindTops`: the till, the
  bell, the screen, the papers) is laid once a table; two tills, two bells or two papers on
  one counter are gone, a part with no other top that fits stays bare
  (`test/widgets/kind_tops_once_test.dart`). Since the owner's ruling of the same day every
  top is laid once a table: one of each item per counter, no two teapots.

## 18. The owner's morning findings of 2026-12-13 (DRAFTS, awaiting the owner on the phone)

- **The stone and the tile floors** (owner: "Square tiles in the square are hard to tell apart
  from the grid lines ... Basic asphalt should be ok"; docs/drafts/Borders.md R5): `floors/stone`
  (the Square, the Plaza, the Clock Square, the platforms, the lobbies and halls) is plain light
  asphalt, a fine aggregate and soft patches, mean brightness 148; `floors/tile` (the kitchens,
  shops, bathrooms) a plain cream floor with a faint grain, no joints. Both seamless, 64 a
  square, by `tool/redraw_floors.py` (Pillow, no generation). No variant of either exists.
- **The hills**: the thin dark outline of the sand decor mounds (`decor/hills_sand_*`) recoloured
  to the sand's own darker tone, so no line crosses the floor; the clue `objects/dune` and
  `dune_2` redrawn low and rounded (58 and 54 wide, 24 and 20 high), golden so that they read
  apart from the pale decor, with olive beach grass, front-on 3/4, transparent; by
  `tool/draw_dune.py` (Pillow). The snow mounds are not touched.
- **The beach's place top** (owner: "The design at the top with a beach, above the menu icons, is
  hardly legible. Please regenerate it"): `ui/place_tops/beach.png`, same 768 x 88, now strong
  bands of sky, sea and sand with three palms, three striped huts and two umbrellas, each about
  40 art pixels tall, drawn by PixelLab create_image_pro (48 x 48, the farm's top as the style,
  3 calls, 30 generations) and composed by `tool/pixellab/beach_top.py`. Before and after:
  output/scratch/more69/banner/before_after.png.
- **The perches** (`assets/art/perches.json`, `tool/make_perches.py`): docs/features/BoardLife.md
  15.

## 19. The decor, the dune and the ladybird of 2026-12-13 afternoon (DRAFTS, awaiting the owner on the phone)

- **The decor mounds** (owner, 11:08, input/decor_beachgrass.png): the `sand` set with beach
  grass tufts (a beach kind) is gone (`sprites/pixellab/replaced/hills_sand_*_r13`). The beach's
  Dunes get `decor/hills_beach_*` (6 + 4 + 4): low mounds of the floor's own sand with
  seashells, a starfish, a sand castle, a toy bucket and spade, flip-flops; the desert's High
  Dunes `decor/hills_desert_*` (6 + 4 + 4): rippled mounds with a tumbleweed, a dry twig,
  lizard tracks. PixelLab create_1_direction_object, 6 calls, 60 generations (all candidates in
  `sprites/pixellab/decor/r13/`); the sand recoloured to `floors/sand` and the mound's outer
  outline softened into it by `tool/pixellab/sand_tones.py --soft`. The snow mounds of the
  Sledge Hill are kept: smooth low swells, not the lumpy `snow pile` (an open question for the
  owner, TODO.md). ArtStyle 22; `decorShows`; `test/widgets/decor_hills_test.dart`.
- **The dune** (owner, 11:13, input/dune.png): `objects/dune` and `dune_2` a low dune in the
  floor's own sand with a driftwood trunk and a brushwood sand fence (PixelLab, 1 call, 10
  generations, `sprites/pixellab/raw/dune_r13_c*.png`; v1 = c0, v2 = c6; sand by
  `sand_tones.py`), laid by `install_hills.py` (which no longer lays the protected boat).
  `tool/draw_dune.py` drew the heap it replaces: do not run it again.
- **The ladybird's flight** (owner: "She is flapping her red wing covers rather than her
  wings"): `life/ladybird_fly_f1..f8` in place of the four `hop` frames, drawn by
  `tool/draw_ladybird_flight.py` from the resting frame: the covers lift once and stay still,
  the thin clear hind wings beat under them, at rest covers closed and no wings. The other
  winged critters were checked: the kitchen beetle and the scarab have no flight frames, the
  dragonfly beats wings with no covers, the bee and the butterfly are fine (owner), the birds'
  wings are feathers.


## 20. The ski resort of concept C: pylon, ski chair, piste, snowy asphalt (2026-12-13; DRAFTS, awaiting the owner)

The owner, 2026-12-13 (TODO.md, "on the options (output/scratch/more76)"): concept C, the ski
lift redraw ("make this object bigger, like two squares tall, show the cable") folded into it.
Through the pipeline (docs/ArtPipeline.md): 35 generations (balance 3,449 before).

| Drawing | Call | Kept | Laid as |
|---|---|---|---|
| `objects/pylon.png`, `pylon_2.png` | `create_1_direction_object` 128 (4 candidates, `raw/pylon_cand0..3`) | candidate 0, hand cut: 12 bar-only columns out each side (the wheels 15 art pixels from the middle, so a chair hung from either cable stays in its square) and 34 pole rows out (one square and 10 pixels tall); v2 its mirror | 64 x 74, rise 10 |
| `objects/ski_chair.png`, `ski_chair_2.png` | `create_1_direction_object` 64 (16, `raw/ski_chair_cand0..15`) | candidates 12 and 13 (9 and 14 were under the brightness floor of 50) | 64 x 64, its hanger's clamp at the top, where the cable passes |
| `floors/piste.png` | `create_tiles_pro` 64, top-down, no outline (16 tiles, one call for both floors) | tile 0 (v2: tile 4, `tiles/piste_v2.png`) | stripes top to bottom; turned by the board on a Piste across |
| `floors/snowy_asphalt.png` | the same call | tile 9 (v2: tile 13) | the ski resort's Car Park (`placeFloorOfArea`) |

check_art.py: no failure (`output/pixellab/check_ski_resort.json`); the pylon's warnings
(canvas 64 x 74, the arm at the top edge) are its laid form. Every PNG has its `.md`. The cable
is drawn by code (docs/features/BoardLife.md 16). The one-square ski lift's drawings
(`objects/ski_lift*.png`) stay in `assets/art`, used by no place. Status: drafts for the owner's
look (stage 8); board pictures in `output/scratch/more77/`.

## 21. The border pieces in the game (2026-12-13; DRAFTS, branch `bravo-borders`, awaiting the owner on the phone)

The walls, low edges and their doors and windows of docs/Borders.md (APP-UX-043). The PixelLab
drafts in `sprites/pixellab/borders/` (185, each with its .md; 10 wall materials x 8 pieces, 26 low
edges x 4) stay as drawn; `tool/pixellab/fix_borders.py` makes the 153 pieces the board lays in
`assets/art/borders/`, with Pillow only (no generation spent), fixing the faults the owner named on
2026-12-12 ("strips too tall, castle openings too wide, railings without posts") and the faces of 34
to 37 px against the rule's 34:

- per material (`brick`, `car`, `castle`, `cave`, `glass`, `house`, `log`, `plank`, `ship`,
  `stone`): `_face`, `_face_window`, `_face_door` (64 x 39: the 5 px cap and the 34 px face),
  `_door_leaf` (the closed door alone), `_face_jamb`, `_lip`, `_lip_window`, `_lip_door`,
  `_lip_jamb` (18 px), `_cap` (8 x 64); the castle's `_face_window_shuttered`;
- per low edge: `_row` (at most 16 px tall) and `_col` (at most 16 px wide); posts every square on
  `wood_railing` and `iron_railing`;
- the edges of every cap and the top of every face and lip in the material's darkest step.

Not used: the drafts' corner, T-join and end pieces (the caps overlap where walls meet). The soft
edges between grounds are not pieces: the code mirrors the giver's floor (R1). Pictures before and
after for every place: `output/scratch/more68/` (`sheet.png`, `sheet_<mode>.png`, `pairs/`). Draft
art until the owner has seen it on the phone; fixing a piece is editing the script, not the PNG.

Round 4 (2026-12-13, the owner's findings 12 to 16; docs/Borders.md 9): `door_<kind>` (56 x 24,
ten kinds) by `tool/pixellab/draw_doors.py` and `<strip>_round_out`, `_round_in` (20 x 20, twelve
strips) by `tool/pixellab/round_corners.py`, both Pillow; the noses heading up and down
(`wide/train_nose_n`, `_s` in today's look, vintage and storybook, 128 x 64, two squares wide) cut
by `tool/pixellab/wide_noses.py` from PixelLab drafts (`sprites/pixellab/raw/train_nose_wide_*`,
30 generations). The checker (stage 5) flags all of them on `canvas` (it expects square objects)
and the noses on `background` (the body is cut at the nose's line on purpose): triaged as by
design (stage 7).

## 22. Calm floors, floor styles, every lamp alive, the apartment stairs (2026-12-14; DRAFTS, the owner's findings 18 to 25)

- **Calm floors** (input/18 and 19.jpeg; ArtPipeline L36): the snowy path (the platforms of the Snow
  Train) and the snowy forest (the Woods, Pine Point) redrawn by PixelLab (`create_tiles_pro`,
  "calm ... very low contrast, very little detail") and dimmed a little under the snow (222, 218);
  the cobbles from the same sheet; straw, meadow, metal, rock and forest, the busiest of the rest,
  at half their contrast round their mean (`tool/pixellab/calm_floors.py`; the old drawings kept as
  `sprites/pixellab/tiles/r11/was_*.png`). Every floor over 115 (APP-AST-004) and seamless.
- **Floor styles** (input/22, 23 and 25.jpeg): `floors/wood_2` (pale ash planks), `wood_3` (oak
  herringbone), `carpet_2` (blue), `carpet_3` (sage), `tile_2` (small terracotta hexagons),
  `stone_2` (sandstone), `deck_2` (pale teak), `straw_2` (hay), `metal_2` (the calmed tread plate in
  green-grey, by code), `festive_carpet_2` (green with red and gold dots, lifted to 128). Two
  touching areas of one floor take different drawings (`floorStyles`); the first keeps its own.
  The grounds of the open air keep one drawing (a shade and, on grass, a bush line part them).
- **Every lamp flickers** (input/18.jpeg: the lanterns at R2C1 and R4C4 did not): every light kind
  is a fire kind (its glow on the floor flickers); a drawing with too little flame (the black
  lantern had four flame pixels; the street, floor and reading lamps none) has its light pixels
  tinted warmer in three frames (`glowFrames`, `lightFrames`).
- **The apartment stairs** (input/24.jpeg): the Stairwell's steps are a plain building staircase,
  `wide/steps_apartment_h1` (the grey terrazzo flight with iron rails), `_h2` (the same in warm
  beige, by code), `_v1` (PixelLab, pro flash 64 x 192, stretched over its three squares), `_v2`
  (the cream flight with a wooden rail); the red-carpet grand stair `wide/steps_stairs_*` stays in
  the folder, unused. Two lying side views drawn by PixelLab came out a third of their width and
  were not used (`sprites/pixellab/raw/steps_flat_lying_v*.png`).

PixelLab this round: two tile sheets (30 generations) and three pro flash objects (18).
Pictures: `output/scratch/more93/`.

**The four first critters (2026-12-14, owner: "why are the old critters shown (bird, snail)
instead of the new generated ones?").** `tool/pixellab/install_first_critters.py` installs
`life_bird_v2`, `life_snail_crawl`, `life_butterfly_v1` and `life_bee_v1` (left out on
2026-12-12), each set moved down to the canvas's foot; drawn at half a 32nd a pixel, so they
keep the old size on the board ("Small, like now"). Drafts.

## 23. Area variants: a kind drawn for the area it stands in (2026-12-14, 2026-12-16 and 2026-12-18; DRAFTS)

The standing rule (owner, 2026-12-13 13:39, after the station chair: "In principle, the objects
design must be representative of the design specific in their compatible destined areas";
docs/ArtPipeline.md L35): a kind whose drawing misfits an area it stands in gets drawings of its
own for that area, `objects/<name>_<style>` and `_<style>_2` (one square) or
`wide/<name>_<style>_h1`... (long), chosen by the area's name in `areaDrawings`
(lib/widgets/art.dart). The kind and its rules stay one: no pack changes. Elsewhere the kind
keeps its own drawings; a way with no area drawing (a long kind drawn lying across only) shows
the kind's own.

| Kind | Style | Areas | Drawings |
|---|---|---|---|
| steps | apartment | Stairwell | a plain building staircase (section 22) |
| train seat | station | Waiting Room | linked wooden seats, a station bench (2026-12-14) |
| train seat | stadium | Stands | plastic stadium seats (2026-12-14) |
| stall | market | Spice Lane, Tea Stall, Food Court | summer market stalls, no garlands (2026-12-14) |
| school desk | office | the office, police, post-room and arena areas | office desks with their blanks (2026-12-14) |
| clock | station | Ticket Hall, Waiting Room | a longcase regulator, a pedestal clock; still (no frames) |
| barrier | station | Platform 1 to 3 (the Christmas station), Station Hall | a line of station ticket gates: grey steel cabinets with turnstiles; pale cabinets with glass flaps (2026-12-16, more100; the green barrier before them in replaced/) |
| reading lamp | cafe | Cafe, Bistro, Bookshop, Rental Hut, Chocolate Shop | a table lamp on a cafe sideboard (green glass shade; cream shade over a shelf of cups) |
| wardrobe | backroom | Laundry, Basement, Store Room, Tack Room | a plain pine cupboard, a grey-green metal cabinet; standing, the wardrobe's own recoloured to match, mirrored as the wardrobe's so its doors face the room (`drawnBacks`, since 2026-12-16: the owner saw one with its doors to the Laundry's right wall) |
| clothes rack | hall | Hall, Landing | a dark coat board with brass hooks, an oak hall stand; lying across only (standing, its own coat-tree drawings) |
| fence | stable | Stalls | stall boards; a barred stall front |
| fence | pier | Pier, Jetty | a wooden rail on posts; a rope swag on posts |
| volleyball net | gym | Gym | the net on blue steel posts without guy ropes; on grey steel posts; lying across only, as its own |
| floor lamp | public | Station Hall, Bakery, Post Office, Shop, Gift Shop, Toy Shop, Bank, Lobby | a polished brass lamp with a white frosted globe; a slim brass lamp with a cream globe (2026-12-18) |
| bookcase | shop | Shop, Gift Shop, Toy Shop, Store Room | low pine shop shelving stocked with boxes and jars; white metal shelving with boxes and folded goods; lying across only, as its own |
| corner bench | outdoor | Pier, Deck, Tea Garden, Terrace, Roof Terrace, Porch, Rooftop Garden, Sun Terrace, Jetty | a slatted teak bench, no cushions, one drawing each way round its corner (`_nw1`, `_sw1` the `_ne1`, `_se1` mirrored) |
| small table | outdoor | Garden, Tea Garden, Terrace, Sun Terrace, Food Court | a round green wrought iron cafe table; a round white metal garden table; drawn bare, so the blanks are the same pictures |
| long table | trestle | Market, Christmas Market, Tea Garden | a plank table on A-frame trestles, two looks each way, with their blanks (`Art.longBlank` takes the area's style since 2026-12-18) |
| stool | garden | Garden, Tea Garden, Terrace, Roof Terrace, Porch, Sun Terrace, Tea Stall | a green metal and a white wrought iron garden stool |
| stool | station | Waiting Room | a round wooden stool on a cast iron foot; a slatted station seat for one on green iron legs |
| corner desk | office | Bank, Bridge | a mahogany desk with brass handles and a green leather top, one drawing each way (`_nw1`, `_sw1` mirrored), with its blanks |

The round of 2026-12-16 (owner: the seven clearest of the fourteen misfits of
output/scratch/more89/area_fit.md now, the other seven after bravo; output/scratch/more99): 3
PixelLab calls, 30 generations (the clocks, the cafe lamps, the cupboards and coat racks lying
across). To stay within the owner's cap of about 30, the rest are free: the station barriers, the
gym nets and the cupboards standing are the kinds' own PixelLab drafts recoloured by script (the
nets' guy ropes cut, the railing's lower rail drawn); the stable and pier fences are drawn by the
agent in code (`output/scratch/more99/make_variants.py`), plainer than PixelLab's, to redraw if
the owner wants. The four standing candidates (cupboards, coat racks) came out turned or as front views and
were not used. Every long one was then stretched over its squares by `tool/pixellab/fill_footprints.py --only` (footprint_art_test: no free-looking floor on a blocked square). The coat racks rise 35 and 47 art pixels over their row (taller than the
shop rail they replace). Raw drafts and their .md in `sprites/pixellab/raw/`
(`*_station_*`, `*_cafe_*`, `*_backroom_*`, `*_hall_*`, `*_stable_*`, `*_pier_*`, `*_gym_*`).

The round of 2026-12-18 (owner, TODO: "the other 7 area variants", "Now"; output/scratch/more112):
the last seven rows of area_fit.md, so all fourteen are drawn. 7 PixelLab calls of
create_1_direction_object, 70 generations: one at 64 (sixteen candidates: the lamps, outdoor
tables, garden and station stools), and six at 128 (four each: the shop shelving and trestle
tables lying, the corner desks, the corner benches, two for the trestle table standing). The first
standing try drew the table a square and a half wide and was refused; the second, with the old
`long_table_v1_blank` as its style image, drew it one column wide but on straight legs, so its
near legs were redrawn by script as the A-frame trestle the lying ones show
(`output/scratch/more112/trestle.py`). The corners' `_nw1` and `_sw1` are the `_ne1` and `_se1`
mirrored left to right (their light then falls from the right). The benches drew their inner
corner off the squares' line (by 13 art pixels), so their L was fitted by remapping columns and
rows (`output/scratch/more112/fit_ells.py`; ell_footprint_art_test); the shop shelving was
stretched over its two squares by fill_footprints.py (footprint_art_test). The Toy Shop takes the brass lamp
too (a shop, as the Gift Shop). Every good candidate, chosen or not, went to
`output/scratch/more112/to_sapphire/` (35, list.txt); the refused ones were deleted. Raw drafts
and their .md in `sprites/pixellab/raw/` (`*_public_*`, `*_shop_*`, `*_outdoor_*`, `*_trestle_*`,
`*_garden_*`, `stool_station_*`, `*_office_*`); `output/scratch/more112/make_install.py` lays them.

The station barrier redrawn as a ticket gate (2026-12-16, output/scratch/more100). The owner, on
more99/compare_barrier_christmas-hard-094.png: "what happened to the barrier ... why is it
green???": the road-works barrier painted green read as a green plank on the platform. His choice
by multiple choice, "Ticket barrier": the four `wide/barrier_station_*` are now PixelLab drafts of
a line of station ticket gates, two looks each way (grey steel cabinets with chrome turnstiles;
pale grey cabinets with glass flaps and green readers). 2 calls at 128 (four candidates each), 20
generations: the first drew the two standing ones straight (cabinets seen along their fronts, one
behind the other down the column, the last one's front at the bottom) but its lying ones slanted
(each cabinet in an oblique view, refused by fault 4); the second, with the two standing
candidates as style images, drew the lying ones straight. Drawn two squares long, each was made
three long by repeating one whole gate module of its own (`output/scratch/more100/extend.py`; no
pixel redrawn), laid on the grid and the lying ones stretched by fill_footprints.py (1.04x). The
green recolours are kept in `sprites/pixellab/replaced/barrier_station_*_2026-12-16g.png`.
Standing, a line of gates seen front-on looks a little like a rack of shelves at a large size;
lying it reads at once.

The wine rack redrawn (2026-12-16, more100). The owner, on more99/compare_wardrobe_cat-easy-178.png:
"The wine cellar racks don't look like wine cellar racks, they look like walls": the R26-6 draft
(a dark lattice with the bottle ends as dots) is now two PixelLab drafts, `objects/wine_rack`
(a light oak cabinet of lying bottles with four upright bottles on its top) and
`objects/wine_rack_2` (an open pine ladder rack of lying bottles), green and dark red glass, necks
and corks drawn; one call at 64 (sixteen candidates), 10 generations. The R26-6 draft is in
`sprites/pixellab/replaced/wine_rack_r26_2026-12-16.png`. Both fill about 95% of the square's
width (the spec asks 80-90%).

## 24. The service desk's standing blanks and four other cut standing drawings redrawn whole (2026-12-17; DRAFTS)

*Why:* found 2026-12-17 (output/scratch/more102/cut_tops_raw_vs_installed.png): PixelLab's
drafts of the service desk standing bare (`raw/service_counter_standing_blank_v1`, `_v2`) ran
off the top of their canvas, so `wide/service_desk_v1_blank` and `_v2_blank` (the blank the
board lays tops on) showed a counter cut flat at its far end. The owner's choice by multiple
choice: "Redraw standing" (no pack change; the desk still stands down a column).

- **How:** two `create_object_pro_flash` tries at 64 x 144 with a crop of each lying blank as
  style image drew a person behind a desk and a potted plant (not used, 12 generations); then one
  `create_1_direction_object` call at 128 (10 generations, four candidates: two per look) with
  the two lying blanks as style images. Kept: the honey-wood desk with iron corner brackets and a
  studded end panel (v1) and the pale cream top over dark red-brown slats between corner posts
  (v2), each the lying blank's own look, front-on along the column with empty canvas above. Laid
  by `output/scratch/more104/install_desks.py` (install_art.lay), then
  `tool/pixellab/fill_footprints.py --only` (1.16x down the column). The cut drafts are in
  `sprites/pixellab/replaced/*_2026-12-17cut` with their .md.
- **Not touched:** the desk's standing drawings with things on them (`_v1`, `_v2`, whole), and
  the toy counter's standing drawings: whole since the audit of 2026-12-12.
- **Guard:** `test/widgets/standing_top_art_test.dart`: no standing drawing of `wide/` whose
  sizes.json source is a raw draft may show a draft that starts on its canvas's first row; eleven
  more found that day, judged and redrawn the same evening (next point).
- **The other eleven (owner, 2026-12-17: "Redraw the 11 cut ones"):** judged by eye
  (`output/scratch/more105/work/raw_sheet.png`). *Cut by fault, redrawn whole:* `planter_v1`,
  `seesaw_v1` (a log running off the top that read as a log; now a wooden plank seesaw with
  handles and tyres, as the lying v1), `wagon_v1` and `footbridge_v1` (planks off both ends, no end
  posts). Two `create_1_direction_object` calls at 128, each with two lying v1 drawings as style
  images and two candidates per kind (20 generations); the footbridge drawn two squares long and
  made three by repeating one span of its own; the seesaw padded to 128 x 140 and its eight tilt
  frames made by script from the new picture (`output/scratch/more105/work/seesaw_frames.py`, the
  lifts of `seesaw_ends.json`), since PixelLab's frames were of the old log. Laid by
  `output/scratch/more105/work/install_cut.py`, then `fill_footprints.py --only` (planter,
  footbridge stretched). Cut drafts and old frames in `sprites/pixellab/replaced/*_2026-12-17cut`.
  *Not a fault, kept:* bamboo v1, v2 and beach grass v1, v2 (leaf tips and blades touch the top,
  nothing is cut flat). *Cut but never shown, kept:* reception desk v1, shop counter v1, v2 (both
  kinds in `acrossOnly`, so they never stand down a column; no generations spent). These seven stay
  on the test's `stillCut` with their reasons. Pictures: `output/scratch/more105/`
  (`old_vs_new_standing_cut.png`, `compare_*` of eight pack cases).
- **Seen:** five cases before and after (Cats Tutorial 69, Christmas Tutorial 54, Easy 10, Normal
  14, Hard 126): `output/scratch/more104/` (`compare_*.png`,
  `old_vs_new_service_desk_standing_blanks.png`). The unused good candidate (a cream desk with
  bracketed corners) is in `output/scratch/more104/to_sapphire/`.

## 25. The rope coil redrawn (2026-12-17; DRAFT)

*Why:* the owner on the phone, 2026-12-17 (the Ship's Deck): "The rope coil looks like shit.
Would you please regenerate it?" The draft of 2026-12-15 was a small grey-brown spiral, squashed
low in its square, that melted into the deck planks.

- **How:** one `create_1_direction_object` call at 64 (16 candidates, 10 generations), the barrel
  and the life ring as style images; prompt: a flat coil of thick golden hemp rope, twisted
  strands, a neat spiral, its loose end trailing a little, low and flat (one can be on it).
  Kept: slot 14 (`sprites/pixellab/raw_r27/rope_coil_v14.png` and .md), four golden turns, 56 art
  pixels wide (88% of the square), whole, no shadow baked in. Laid by install_art.lay (flat,
  centred). The old draft is `sprites/pixellab/replaced/rope_coil_2026-12-17.png`.
- **Seen:** Easy 68 before and after, `output/scratch/more106/` (`easy-068_before_after.png`,
  `rope_coil_old_new_2x.png`, `_4x.png`). A front wall across below the coil's row still hides its
  lowest turn; the board draws every object that way (the wall stands in front).
- Ten good candidates not used (golden, pale, dark tarred, white) are in
  `output/scratch/more106/to_sapphire/`; five (grey tangle, green, red, orange, thin grey) deleted.

## 26. The stone floor's second style redrawn (2026-12-18; DRAFT)

*Why:* the owner, 2026-12-18, on Platform 1 (`output/scratch/more108/q2_bottom_book-detective-07-61.png`):
"the platform 1 terrain has z-racing-like effect, lighter yellow patches, the grid of tiles seems
broken"; his choice: "Regenerate with PixelLab". Not z-fighting: the sandstone of `floors/stone_2`
(section 22) had a few light-yellow bricks that repeated once per square in rows of bright patches,
and its brick bond broke at every tile edge. (`floors/stone`, the plain asphalt of 2026-12-13, is the
first style and stays.)

- **How:** one `create_tiles_pro` sheet (16 candidates, 15 generations), square_topdown, top-down,
  64, segmentation (no dark rim), an eight-colour warm sandstone palette. Kept: slot 1
  (`sprites/pixellab/tiles/r12/stone_c1.png` and .md), slabs of 64 x 40 between courses of 32 x 22
  in a running bond, mean brightness 176, no bright or dark stone; seamless (the wrapped step 0.1
  across and 0.7 down against the tile's own 2.2), checked tiled 4 x 4 by eye. The old drawing is
  `sprites/pixellab/replaced/floor_stone_2_2026-12-18.png`; `tool/pixellab/calm_floors.py` now
  takes the new one.
- **Seen:** `output/scratch/more109/` (`stone_2_old_vs_new_4x4.png`; before and after of
  book-detective-07-61, easy-031, christmas-tutorial-125, cat-tutorial-058, cat-easy-129, the four
  places where a stone area takes the second style). Three other good candidates (spotted slabs,
  smaller bricks, pale cream) are in `output/scratch/more109/to_sapphire/`; twelve (broken seams,
  dotted slabs, crazy paving, mottled) deleted.

## 27. The dark bookcase and bookshelf redrawn light (2026-12-18; DRAFTS)

*Why:* the owner, 2026-12-18 07:54, on a phone screenshot of normal-006 (a school: Gym, Classroom,
Hall, Library, Yard): "The two dark bookcases small and wide should be redone. The new ones should
be like the small lighter one". The light one is `objects/bookshelf.png` (bookshelf v1, honey oak,
kept); the dark ones were `objects/bookshelf_2.png` (v2, walnut) and the bookcase lying across,
`wide/bookcase_h1.png` (mahogany) and `wide/bookcase_h2.png` (grey-brown), both dark.

- **How:** three `create_1_direction_object` calls (30 generations) with bookshelf v1 as the style
  image (for the bookcase, two copies side by side on 128 x 128). Kept: a pale birch bookshelf
  (56 x 58, the old footprint) as v2, a second light look beside v1; a honey bookcase of three neat
  shelves (120 x 78) as h1 and a light oak one with a few books leaning (124 x 77) as h2, each
  rising a quarter square at most (rise 16 and 15; owner, 2026-12-13). Laid by
  `install_art.py --only`; `fill_footprints.py` found nothing short. The old drafts are in
  `sprites/pixellab/replaced/` (`bookshelf_v2`, `bookcase_lying_v1`, `bookcase_lying_v2`, suffix
  `_2026-12-18`, with their .md).
- **Where:** every room with a bookcase or bookshelf outside the shops (the Shop, Gift Shop, Toy
  Shop and Store Room draw the shop shelving, section 23): home, school, museum, home_cat, paris,
  flats, catcafe, rooftops, cabin, wintertown, grandma, school_xmas, and London (in no pack).
- **Seen:** `output/scratch/more115/` (`old_vs_new_sheet.png`; before and after of normal-006 and
  cat-normal-029). Four other good candidates are in `output/scratch/more115/to_sapphire/` with
  list.txt; the rest (four too tall for a quarter square, one untidy) deleted.
