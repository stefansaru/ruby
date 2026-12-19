# Borders without black lines

**Status: the spec, built 2026-12-13 on branch `bravo-borders` (not on main until the owner judges
it on his phone; owner, bravo plan, 2026-12-12).** Written as a draft on 2026-12-12 (rounds 1 and 2,
`docs/drafts/` until 2026-12-13), with the owner's rulings built in; section 0 says what was built
and what differs from the draft. It replaces, while the switch `drawnBorders`
(`lib/widgets/border_paint.dart`) is on, the one dark line (`boardInk`, 0.09 of a square) that
`lib/widgets/case_grid.dart` drew on every area border; off, the old look comes back (the tests of
the old look turn it off). Requirement: APP-UX-043.

*Why:* the owner, 2026-12-12: "let's think of ways to draw borders without using the black lines.
E.g. for buildings we can use brick, for cabin we can use wood, at the intersection between woods
and lake we can have a shoreline border, we could create a table of connections between area types
or room types, and ensure at each combination we have compatible type of wall."

Owner's answers of the same day, built in below:

1. **Inner walls** between rooms of one building are in that building's own material (brick
   shop or bank, plaster house, logs in a cabin); trains and boats get their own (the car's
   partition with its door; a riveted bulkhead or ship panelling with a porthole).
2. ~~**The board's outer edge**: each area ends in its own edge~~ (replaced the same day by
   ruling R6 below: nothing on the outer edge).
3. **Soft natural edges** (grass/sand, meadow/field): decided the same day, R1 below.

### The owner's rulings on the first mockups (2026-12-12, on `output/scratch/more53`)

- **R1 Soft edges between natural grounds: natural only** (option a): no seam, no pebbles on the
  line. *Why:* the owner chose (a) on mockup A's insets. Same-ground pairs are open (Q3 below).
- **R2 Walls like mockup B, a little taller** (now a 34 px see-through face, was 26; an 18 px
  bottom lip, was 14). **An open door is only an opening**: a gap in the wall, no frame, no
  threshold, no door drawn. **Only a closed door is drawn**, closed, standing in the wall (the
  face or the lip). *Why:* owner, "Like B. I like it", and on the doors of mockup B.
- **R3 Walls are drawn over the objects behind them**: an object's rise never covers a wall (in
  B the wall between the kitchen and the living room covers the top of the red armchair). The
  people (heads) stay over the walls, as a piece the player places must always show. *Why:* owner,
  on the armchair in B's living room.
- **R4 Behind a see-through wall the floor is the area behind's**: under the face of the wall
  between the living room and the kitchen, the kitchen's tiles show, not the living room's
  planks; under an outer wall's face, the street's cobbles. *Why:* owner, same remark.
- **R5 No big square floor tiles.** Square tiles only small (8 px at 64 a square, eight to a
  square side); otherwise planks, pavers in running bond, small mosaic, cobbles. *Why:* owner,
  big square tiles "confuse the player with the grid". The PixelLab floors `tile` and `stone` (two
  tiles to a square side) are therefore out for indoor floors until redrawn small.
- **R6 Nothing on the board's outer edge**: no wall, fence, hedge, rope, float line or shore.
  In A the hedge only separates the pines from the garden and the beach (not around the pines);
  no west or south garden fence, no east edge of the beach, no east or south edge of the lake. A
  room at the edge simply ends; the surroundings continue its ground, dimmed. *Why:* owner; this
  replaces "each area's own edge" (answer 2 above). **Amended 2026-12-13 for rooms** (owner, on
  the walls build r2: "The light parallelograms look weird, I think we should take them out. There
  should be walls on the edges of the grid"; asked rooms only or every area, he chose rooms only):
  a room (an indoor area) at the board's edge has its outer wall along that edge, as its other
  outer walls; the outdoors stays open to the edge as above. Section 10.

Revised mockups: `output/scratch/more54/A_outdoor_r2.png`, `B_town_r2.png` (made by
`borders_r2.py` in the same folder). B was rearranged so that its buildings have walls facing
outdoors (the street now runs above them, the garden below), since the top edge no longer has
walls: the shop's, kitchen's and cabin's top walls carry the windows and doors.

Mockups: `output/scratch/more53/borders_A_outdoor.png`, `borders_B_town.png`,
`borders_C_today.png`, side by side in `borders_options.png` (made by `borders_mock.py`; the
borders are hand-drawn stand-ins in the intended style, not art). The counts below come from
`inventory.dart` and `classify.py` in the same folder, over the 3,600 cases of the shipped packs
(Detective, Cats, Christmas) on 2026-12-12.

## 0. As built (2026-12-13)

*Why this section:* the owner asked for the borders code in bravo (bravo plan, the night of
2026-12-12), and for the pieces to be fixed first; what follows is how the code reads this spec,
and where it chose.

**The owner's answers on round 2** (2026-12-12, TODO "Owner's answers on the round-2 border
options"), built: Q1 grid lines on the floor only, "a thin light line between two thin dark lines"
(drawn after the floors and the soft edges, before the walls and objects, which break them; none on
the outline); Q2 windows "b Opening with a sill", with sunlight on the floor inside; Q3 two areas on
one ground "b Slightly different shade" (the floor multiplied by a warm grey, two colours over the
neighbours of one ground, so no marker is drawn on the RISK pairs of section 4; since 2026-12-14 two
areas on one *grass* ground are also parted by the low bush line, section 15); Q4 a one-row room
kept as is, its objects drawn over the wall behind them (the lip in front still covers their foot).

**The pieces** (`assets/art/borders/`, made by `tool/pixellab/fix_borders.py` from the PixelLab drafts
in `sprites/pixellab/borders/`, which stay as drawn): every low edge cut to at most 16 px (the rows
most like their neighbour removed; hedges and bush lines halved and laid twice), every column strip
to at most 16 px wide; the wall faces 34 px under a 5 px cap (the same rows removed from the plain
wall, its door and its window so their courses line up; the drafts were 34 to 37); the lip 18 px
(the cap and the face's foot; with a window, the rows down to its sill; with a closed door, its
foot); the closed door alone as a leaf drawn solid over the see-through face; the jambs of a gap
from the end piece; the side caps laid out to 8 px (so a party wall splits 4 + 4); posts every
square on the wood and iron railings; the castle's openings narrowed to slits (6 px, 10 shuttered).
The edges of every cap and the top of every face and lip are redrawn in the material's darkest step
(section 1: "Every border is drawn in its own material's darkest step"), so a wall reads without a
dark line. The corner, T-join and end pieces are not used: where walls meet, the caps overlap (a
post was the draft's plan, section 5.1). No PixelLab generation was spent (Pillow only).

**The planner** (`lib/widgets/border_plan.dart`, pure Dart; the classes in `lib/data/borders.dart`,
ported from the draft's classifier): one decision for every edge of a grid (`BorderKind`): `outer`
on the outline and beside a missing square of the outdoors (nothing drawn, R6; a room has its
wall there since 2026-12-13, section 10), `wall` (a room's face, lip or side
cap; inside the room against anything but a room, on the line between rooms, the cap split between
two buildings), `car` (the station draws the cars' shells as before, GEN-100), `low` (a strip on its
owner's side), `blend` (`fringe`, `shore`, `bank` on the lower or wetter side) and `shade` (one
ground). Doors and windows come from the case's openings; an open door is a gap, a window seat's own
window is left to the seat (GEN-080).

**The pairs outdoors, as the code reads section 3** (`outdoorRule`): a deck owns a deck edge (an
iron railing against a roof or a street; the ship's rail between two decks of different floors); a
yard a low brick wall (a post-and-rail fence on a farm's soil, a snow fence on snow); ice against a
street or square rink boards; a square bollards against a street, a quay edge against water, a kerb
otherwise (sett band between two squares of different floors); a platform a station railing (a quay
edge at water); a roof a gutter; a forest a bush line (snowy on snow) on its side except at water and
ice; a street a picket fence on the grass, soil or meadow side, a kerb against a path, a quay edge at
water; then the soft edges: the shore on the water, the snowy bank on the ice, the trodden edge on a
snowy path, a fringe on the lower ground otherwise. *Choices for the owner:* the street's kerb and
the stone footing beside walls (section 3's extras) are not drawn; the quay edge stands on the land
side, not as a shore on the water's.

**The painter** (`lib/widgets/border_paint.dart`) at 64 art px a square: on the floors the
same-ground shade and the soft edges (the giver's floor mirrored across the line into a ragged band,
by code from the two floors, R1; the shore a darkened bank and two lines of foam; the snowy bank a
blue shadow); the new grid lines; then the walls and low edges with the objects (each with its line
across the board, as `wallsAcross` already drew the dark line: a face before the objects of its row,
a lip after the objects above it); the face 62% opaque over the floor of the area behind (R4) with a
two-pixel shadow at its foot; the heads last (the windows' sunlight on the floor, drawn here until
2026-12-13, is gone: section 10). Doors on the outline (no wall to stand in, R6) and openings on a low edge or a blend keep
the old door and window drawings; a closed door in a side wall is the old door drawing turned.

**Seen and left** (pictures in `output/scratch/more68/`, the smallest and largest case of every place
of the three modes, before and after): the walls down the board are thin (8 of 64 px) and can be
hard to tell on a floor of their own colour (brick on red carpet, stone on a grey platform), and
the plaster faces are pale; the sunlight is the only mark of a window on the outline (as approved on
the mockup). See section 8, round 3.

## 1. The rules every border keeps

- **On the square edge, always.** A border is drawn on the line between two squares, so the
  puzzle's areas stay exactly where the case puts them; the area tabs stay as today. *Why:* the
  areas are the puzzle; a border that wanders off the line changes what the player reads.
- **Each border belongs to one side** (the "owner side" column). *Why:* a person or an object on
  the other side must never be covered. The rules for who owns it:
  - a **room owns its walls**, but every wall stands centred on its line, one wall per boundary
    (owner, 2026-12-13, rounds 6 and 7, sections 11 and 13): its side cap on the line, its top
    wall's see-through face over the floor of the area behind (R4), its bottom wall a solid low
    lip; only on the board's edge and against a car's shell does a wall stand inside its room.
    Until round 7 a side cap stood 7 px inside the room against the outdoors;
  - between **two rooms**, the cap sits centred on the line and the face hangs into the lower
    room (as the pilot, `output/scratch/more52/pilot_front.png`); between two **buildings** the
    cap is one, in the lower (or west) room's material (split 4 + 4 px until round 7);
  - between two **outdoor** areas the transition lies on the **lower or wetter** side (sand under
    grass, water under any land, path under grass, ice under snow), so the land with people on it
    keeps its whole square; a hedge or bush line belongs to the forest;
  - a **half-open** area (deck, yard, square) owns its low edge (rail, yard wall, kerb).
- **Three kinds:** a **tall wall** (blocks the view; drawn see-through over the room as the spec
  says), a **low wall** (fence, hedge, rail, kerb, rink boards: drawn solid, never higher than
  16 px so it hides no head), a **soft transition** (tufts, shore, snowy bank: no height).
- **No black line.** Every border is drawn in its own material's darkest step (brick's dark red,
  logs' dark brown, the hedge's dark green), never in the outline brown-black or `boardInk`.
- **Grid lines** are the menu's switch (Grid numbers / lines), not part of the borders: off, the
  board shows no line at all; on, one of the styles of Q1 below. The area borders are what the
  material says, not a thicker line.
- **Walls over objects, people over walls** (R3); **nothing on the outer edge for the outdoors, a
  room's own wall there** (R6 as amended 2026-12-13).
- Thickness is in **art pixels at 64 a square** (shown at 1x or 2x on a phone, never a fraction).

## 2. The area classes (27)

Every area of every place in Detective, Cats and Christmas mode (260 areas in 34 places) maps to
one class. Indoor classes are named by the **wall material** of their building (the floor says
nothing about the wall: a tiled kitchen and a tiled shop have different walls); outdoor classes by
the ground. "(unused)" marks an area no shipped case uses.

Indoor, a tall wall (9): HOUSE (plaster), BRICK, STONE (station buildings), LOG, PLANK (barns,
sheds, beach and park kiosks), GLASS (the greenhouse), CAR (train cars), SHIP, CAVE.
Half-open, a low edge (3): DECK, YARD, SQUARE. Outdoor (15): GRASS, MEADOW, SOIL, FOREST, SAND,
ROCK, WATER, SNOW, SNOWFOREST, ICE, PATH, SNOWPATH, STREET, PLATFORM, ROOF.

- **BRICK (41)**: city:Shop, city:Cafe, city:Bank, school:Classroom, school:Library, school:Gym, school:Hall, school:Canteen, hotel:Lobby, hotel:Suite, hotel:Attic, hotel:Bar, hotel:Kitchen, museum:Hall, museum:Gallery, museum:Dino Room, museum:Gift Shop, museum:Cafe, hotel_vintage:Lobby, hotel_vintage:Suite, hotel_vintage:Attic, hotel_vintage:Bar, hotel_vintage:Kitchen, paris:Bakery, paris:Bistro, paris:Bookshop, rooftops:Bakery, village:Bakery, village:Post Office, village:Inn, wintertown:Town Hall, wintertown:Toy Shop, wintertown:Chocolate Shop, wintertown:Carol Hall, wintercity:Department Store, wintercity:Coffee House, school_xmas:Classroom, school_xmas:Library, school_xmas:Gym, school_xmas:Hall, school_xmas:Canteen
- **CAR (18)**: train:Engine, train:1st Class, train:2nd Class, train:Buffet, train:Sleeper, train:Baggage Van, train_vintage:Engine, train_vintage:1st Class, train_vintage:2nd Class, train_vintage:Buffet, train_vintage:Sleeper, train_vintage:Baggage Van, snowtrain:Engine, snowtrain:1st Class, snowtrain:2nd Class, snowtrain:Buffet, snowtrain:Sleeper, snowtrain:Baggage Van
- **CAVE (1)**: forest:Cave
- **DECK (10)**: beach:Pier, ship:Deck, ship:Bow, ship_vintage:Deck, ship_vintage:Bow, flats:Roof Terrace, rooftops:Balcony, cabin:Porch, ski:Sun Terrace, frozenlake:Jetty
- **FOREST (2)**: forest:Pines, camp:Woods
- **GLASS (1)**: flowers:Greenhouse
- **GRASS (14)**: home:Garden, forest:Clearing, city:Park, train:Garden, camp:Tents, camp:Field, hotel:Garden, park:Lawn, museum:Garden, train_vintage:Garden, hotel_vintage:Garden, home_cat:Garden, flowers:Tea Garden, catcafe:Garden
- **HOUSE (35)**: home:Kitchen, home:Bedroom, home:Bathroom, home:Living Room, home:Hall, home:Landing, home:Garage, farm:House, home_cat:Kitchen, home_cat:Bedroom, home_cat:Bathroom, home_cat:Living Room, home_cat:Hall, home_cat:Landing, home_cat:Garage, farm_cat:House, flats:Stairwell, flats:Living Room, flats:Bedroom, flats:Laundry, flats:Cellar, catcafe:Cafe Room, catcafe:Reading Nook, catcafe:Kitchen, catcafe:Hall, catcafe:Nap Room, catcafe:Play Room, rooftops:Attic, grandma:Kitchen, grandma:Bedroom, grandma:Bathroom, grandma:Living Room, grandma:Hall, grandma:Landing, grandma:Garage
- **ICE (7)**: stable:Frozen Pond, stable:Frozen Stream(unused), village:Ice Rink, wintercity:Skating Rink, frozenlake:Open Ice, winterpark:Frozen Pond, winterpark:Frozen Stream
- **LOG (19)**: forest:Cabin, camp:Kitchen, cabin:Parlour, cabin:Bedroom, cabin:Kitchen, cabin:Hall, cabin:Pantry, workshop:Toy Bench, workshop:Paint Room, workshop:Wrapping Room, workshop:Store Room, workshop:Mail Room, workshop:Break Room, stable:Tack Room, ski:Chalet, ski:Rental Hut, frozenlake:Fishing Hut, frozenlake:Boat House, frozenlake:Warming Hut
- **MEADOW (3)**: farm:Orchard, park:Rose Garden, farm_cat:Orchard
- **PATH (5)**: forest:Path, camp:Fire Ring, park:Path, flowers:Canal Side, paris:Kiosk Corner
- **PLANK (9)**: beach:Cafe, farm:Barn, park:Cafe, farm_cat:Barn, flowers:Potting Shed, stable:Stalls, stable:Hay Loft, stable:Sleigh Shed, winterpark:Cafe
- **PLATFORM (9)**: train:Platform 1, train:Platform 2, train:Platform 3, train_vintage:Platform 1, train_vintage:Platform 2, train_vintage:Platform 3, snowtrain:Platform 1, snowtrain:Platform 2, snowtrain:Platform 3
- **ROCK (1)**: beach:Rocks
- **ROOF (1)**: rooftops:Roofs
- **SAND (3)**: beach:Sand, beach:Dunes, park:Playground
- **SHIP (8)**: ship:Bridge, ship:Cabin, ship:Galley, ship:Hold, ship_vintage:Bridge, ship_vintage:Cabin, ship_vintage:Galley, ship_vintage:Hold
- **SNOW (11)**: stable:Paddock, village:Snowy Lane, wintertown:Snowy Park, ski:Slope, ski:Summit, frozenlake:Shore, grandma:Snowy Garden, snowtrain:Garden, winterpark:Snowy Lawn, winterpark:Playground, winterpark:Sledge Hill
- **SNOWFOREST (3)**: stable:Pine Wood, ski:Pine Forest, frozenlake:Pine Point
- **SNOWPATH (4)**: wintercity:Bus Stop, ski:Ski Lift, snowtrain:Forecourt, winterpark:Snowy Path
- **SOIL (3)**: farm:Field, farm_cat:Field, flowers:Tulip Beds
- **SQUARE (7)**: city:Square, paris:Terrace, paris:Plaza, village:Market, village:Square, wintertown:Christmas Market, wintertown:Clock Square
- **STONE (16)**: train:Ticket Hall, train:Waiting Room, train:Station Cafe, train:Parcels, train:Cloakroom, train_vintage:Ticket Hall, train_vintage:Waiting Room, train_vintage:Station Cafe, train_vintage:Parcels, train_vintage:Cloakroom, wintercity:Station Hall, snowtrain:Ticket Hall, snowtrain:Waiting Room, snowtrain:Station Cafe, snowtrain:Parcels, snowtrain:Cloakroom
- **STREET (7)**: city:Street, train:Forecourt, train_vintage:Forecourt, flowers:Flower Rows, paris:Boulevard, rooftops:Alley, wintercity:Avenue
- **WATER (13)**: beach:Sea, forest:Lake, forest:Stream, farm:Pond, farm:Stream, camp:Lake, hotel:Pool, park:Pond, park:Stream, hotel_vintage:Pool, farm_cat:Pond, farm_cat:Stream, flowers:Canal
- **YARD (9)**: farm:Yard, school:Yard, farm_cat:Yard, flats:Courtyard, rooftops:Back Yard, cabin:Snowy Yard, workshop:Loading Bay, wintercity:Rooftop Garden, school_xmas:Snowy Yard

Choices worth a look by the owner: the hotel, school and museum are BRICK (public buildings), the
cat cafe and the apartment building HOUSE; the beach, park and winter park cafes PLANK (kiosks);
Santa's workshop and the stable's tack room LOG; Paris's Plaza (stone, outdoor) is a SQUARE.

## 3. The connection table

**146 pairs of classes occur** (889 pairs of areas in their places). "Edges" counts square edges
in all 3,600 cases, "Cases" the cases where the pair meets at least once. Same-class rooms are
split into "same building" (an inner wall) and "other building" (a party wall): the city, Paris,
the village, Winter Town, Winter City, the Frozen Lake, the ski slope and the rooftops have one
building per room; a train has one car per room.

| # | Pair (classes) | Edges | Cases | Border | Owner side | Art px | Kind | Risk | Example |
|---|---|---:|---:|---|---|---|---|---|---|
| 1 | HOUSE / HOUSE (same building) | 9103 | 2673 | inner wall in plaster (skirting inside, rendered outside) | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | catcafe:Cafe Room / Hall |
| 2 | BRICK / BRICK (same building) | 9010 | 2555 | inner wall in brick | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | hotel:Attic / Bar |
| 3 | DECK / SHIP | 3290 | 1005 | outer wall in riveted steel bulkhead (Liner: wood panelling) with a porthole, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | ship:Bow / Bridge |
| 4 | LOG / LOG (same building) | 3268 | 983 | inner wall in logs | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | cabin:Bedroom / Hall |
| 5 | CAR / PLATFORM | 3041 | 1263 | car shell rim  /  platform edge strip + yellow line | each its own side | 3 rim  /  2+1.5 | solid  /  low |  | snowtrain:1st Class / Platform 1 |
| 6 | PATH / WATER | 2576 | 480 | shoreline: sandy/pebbly, foam line | water | 8-12 + 2 foam | soft |  | camp:Fire Ring / Lake |
| 7 | BRICK / STREET | 2547 | 851 | outer wall in brick, doors and windows; kerb on the street side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | city:Bank / Street |
| 8 | BRICK / SQUARE | 2396 | 751 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | city:Bank / Square |
| 9 | BRICK / YARD | 2103 | 583 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | rooftops:Back Yard / Bakery |
| 10 | BRICK / BRICK (other building) | 1852 | 516 | party wall: two brick walls back to back | half each side | 4+4 cap + face | tall, see-through |  | city:Bank / Cafe |
| 11 | BRICK / GRASS | 1610 | 493 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | city:Bank / Park |
| 12 | GRASS / HOUSE | 1599 | 484 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | catcafe:Cafe Room / Garden |
| 13 | PLATFORM / STONE | 1586 | 790 | outer wall in dressed stone, doors and windows; platform edging | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | snowtrain:Cloakroom / Platform 1 |
| 14 | SHIP / SHIP (same building) | 1388 | 410 | inner bulkhead: riveted steel / panelling, porthole door | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | ship:Bridge / Cabin |
| 15 | GRASS / WATER | 1146 | 324 | shoreline: rocky, foam line | water | 8-12 + 2 foam | soft |  | camp:Field / Lake |
| 16 | SQUARE / STREET | 1061 | 297 | kerb + bollards every 32 px | square | 4 + bollards | low | RISK grey cobble vs grey stone: bollards always drawn | city:Square / Street |
| 17 | SAND / WATER | 1029 | 298 | shoreline: sandy, foam line | water | 8-12 + 2 foam | soft |  | beach:Dunes / Sea |
| 18 | BRICK / SNOW | 1022 | 341 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | village:Bakery / Snowy Lane |
| 19 | ICE / SNOW | 1021 | 304 | snowy bank: a raised snow lip, blue shadow on the ice | snow side | 6 | soft | watch: white on pale blue; the shadow line keeps it | frozenlake:Open Ice / Shore |
| 20 | LOG / SNOW | 975 | 308 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | frozenlake:Boat House / Shore |
| 21 | HOUSE / YARD | 965 | 302 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:House / Yard |
| 22 | PLANK / WATER | 949 | 270 | outer wall in weatherboard planks, doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | beach:Cafe / Sea |
| 23 | LOG / YARD | 947 | 279 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | cabin:Bedroom / Snowy Yard |
| 24 | DECK / LOG | 934 | 281 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | cabin:Bedroom / Porch |
| 25 | GRASS / PATH | 861 | 224 | grass fringe over the path | path | 6 | soft |  | camp:Field / Fire Ring |
| 26 | ICE / SNOWPATH | 851 | 157 | snowy bank: a raised snow lip, blue shadow on the ice | snow side | 6 | soft | watch: white on pale blue; the shadow line keeps it | wintercity:Bus Stop / Skating Rink |
| 27 | STONE / STONE (same building) | 793 | 636 | inner wall in dressed stone | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | snowtrain:Cloakroom / Parcels |
| 28 | CAR / CAR (other building) | 756 | 378 | coupler bellows between two cars (today's) | line, both | 5 | solid |  | snowtrain:1st Class / 2nd Class |
| 29 | SNOW / SQUARE | 744 | 222 | kerb / stone edging | square | 4 | low |  | village:Market / Snowy Lane |
| 30 | PLANK / SAND | 724 | 207 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | beach:Cafe / Dunes |
| 31 | DECK / DECK | 707 | 210 | rail with a gap and a step down (deck to bow) | the lower deck | 6 | low | RISK same floor: the rail and step always drawn | ship:Bow / Deck |
| 32 | LOG / SNOWFOREST | 675 | 209 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | frozenlake:Boat House / Pine Point |
| 33 | WATER / YARD | 671 | 178 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) above a rocky shore | yard | 8-12 | low |  | farm:Pond / Yard |
| 34 | GRASS / STREET | 658 | 179 | fence on the grass side + kerb on the street side | both, meeting on the line | 6 fence  /  4 kerb | low |  | city:Park / Street |
| 35 | MEADOW / WATER | 647 | 181 | shoreline: rocky, foam line | water | 8-12 + 2 foam | soft |  | farm:Orchard / Pond |
| 36 | DECK / WATER | 616 | 145 | deck edge plank + piles every 32 px; foam/frost ring on the water | deck | 4 + posts | low |  | beach:Pier / Sea |
| 37 | HOUSE / SNOW | 607 | 179 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | grandma:Bathroom / Snowy Garden |
| 38 | ROCK / SAND | 604 | 166 | scattered pebbles fading out of the rocks | sand | 6 | soft |  | beach:Dunes / Rocks |
| 39 | ICE / PLANK | 590 | 182 | outer wall in weatherboard planks, doors and windows; snow drift 3 px on the ice side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | stable:Frozen Pond / Hay Loft |
| 40 | PLANK / YARD | 576 | 141 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:Barn / Yard |
| 41 | SNOW / SNOWPATH | 563 | 175 | trodden-snow edge | path | 4 | soft | RISK white on white: needs the marker | ski:Ski Lift / Slope |
| 42 | ICE / LOG | 560 | 166 | outer wall in logs, doors and windows; snow drift 3 px on the ice side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | frozenlake:Boat House / Open Ice |
| 43 | PLANK / SNOW | 539 | 160 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | stable:Hay Loft / Paddock |
| 44 | DECK / SAND | 530 | 149 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | beach:Dunes / Pier |
| 45 | SOIL / WATER | 493 | 107 | shoreline: rocky, foam line | water | 8-12 + 2 foam | soft |  | farm:Field / Pond |
| 46 | BRICK / WATER | 493 | 150 | outer wall in brick, doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | hotel:Attic / Pool |
| 47 | LOG / LOG (other building) | 487 | 145 | party wall: two logs walls back to back | half each side | 4+4 cap + face | tall, see-through |  | frozenlake:Boat House / Fishing Hut |
| 48 | DECK / YARD | 456 | 166 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | cabin:Porch / Snowy Yard |
| 49 | SNOW / SNOWFOREST | 447 | 132 | snowy bush line along the forest's edge | forest | 10-16 | low | watch: snowy bushes on snow | frozenlake:Pine Point / Shore |
| 50 | DECK / HOUSE | 443 | 142 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flats:Bedroom / Roof Terrace |
| 51 | GRASS / PLANK | 442 | 107 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Potting Shed / Tea Garden |
| 52 | CAR / STONE | 418 | 296 | car shell rim (+ buffer stop at a building) | car | 3 | solid |  | snowtrain:1st Class / Cloakroom |
| 53 | STREET / YARD | 390 | 128 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) + kerb | yard | 8-12 | low |  | rooftops:Alley / Back Yard |
| 54 | SOIL / YARD | 387 | 108 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) | yard | 8-12 | low |  | farm:Field / Yard |
| 55 | GRASS / LOG | 374 | 107 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | camp:Field / Kitchen |
| 56 | LOG / PATH | 367 | 106 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | camp:Fire Ring / Kitchen |
| 57 | SNOW / SNOW | 348 | 129 | marker poles / low snow fence | line | 6 | low | RISK same floor: marker always drawn | ski:Slope / Summit |
| 58 | MEADOW / YARD | 343 | 116 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) | yard | 8-12 | low |  | farm:Orchard / Yard |
| 59 | LOG / PLANK | 341 | 128 | party wall: logs  /  weatherboard planks | half each side | 4+4 cap + face | tall, see-through |  | stable:Hay Loft / Tack Room |
| 60 | BRICK / ICE | 339 | 106 | outer wall in brick, doors and windows; snow drift 3 px on the ice side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | village:Bakery / Ice Rink |
| 61 | DECK / SNOW | 323 | 100 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | frozenlake:Jetty / Shore |
| 62 | PATH / STREET | 321 | 94 | kerb | street | 4 | low |  | flowers:Canal Side / Flower Rows |
| 63 | FOREST / GRASS | 310 | 98 | bush line along the forest's edge | forest | 10-16 | low |  | camp:Field / Woods |
| 64 | MEADOW / PLANK | 308 | 94 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:Barn / Orchard |
| 65 | ROCK / WATER | 308 | 93 | shoreline: boulders, foam line | water | 8-12 + 2 foam | soft |  | beach:Rocks / Sea |
| 66 | PATH / PLANK | 307 | 144 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Canal Side / Potting Shed |
| 67 | DECK / ROCK | 300 | 80 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | beach:Pier / Rocks |
| 68 | PLANK / ROCK | 296 | 89 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | beach:Cafe / Rocks |
| 69 | SAND / SAND | 294 | 87 | slatted sand fence / dune-grass line | line | 6 | low | RISK same floor: marker always drawn | beach:Dunes / Sand |
| 70 | PLANK / PLANK (other building) | 294 | 103 | party wall: two weatherboard planks walls back to back | half each side | 4+4 cap + face | tall, see-through |  | stable:Hay Loft / Sleigh Shed |
| 71 | DECK / ICE | 293 | 70 | deck edge plank + piles every 32 px; foam/frost ring on the water | deck | 4 + posts | low |  | frozenlake:Jetty / Open Ice |
| 72 | PLANK / SNOWFOREST | 289 | 97 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | stable:Hay Loft / Pine Wood |
| 73 | HOUSE / SOIL | 287 | 78 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:Field / House |
| 74 | STONE / STREET | 284 | 95 | outer wall in dressed stone, doors and windows; kerb on the street side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | train:Cloakroom / Forecourt |
| 75 | STREET / WATER | 278 | 58 | shoreline: stone quay coping, foam line | water | 8-12 + 2 foam | soft |  | flowers:Canal / Flower Rows |
| 76 | FOREST / PATH | 275 | 73 | bush line along the forest's edge | forest | 10-16 | low |  | camp:Fire Ring / Woods |
| 77 | ICE / STREET | 273 | 80 | rink boards | ice | 8 | low |  | wintercity:Avenue / Skating Rink |
| 78 | DECK / PLANK | 255 | 69 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | beach:Cafe / Pier |
| 79 | LOG / SNOWPATH | 250 | 79 | outer wall in logs, doors and windows; kerb of packed snow | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | ski:Chalet / Ski Lift |
| 80 | ICE / SNOWFOREST | 247 | 78 | snowy bank with bushes | land | 8 | soft/low |  | frozenlake:Pine Point / Open Ice |
| 81 | FOREST / WATER | 246 | 73 | shoreline: rocky with reeds, foam line | water | 8-12 + 2 foam | soft |  | camp:Lake / Woods |
| 82 | LOG / WATER | 223 | 62 | outer wall in logs, doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | camp:Kitchen / Lake |
| 83 | BRICK / ROOF | 213 | 58 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | rooftops:Bakery / Roofs |
| 84 | FOREST / LOG | 211 | 69 | outer wall in logs, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | camp:Kitchen / Woods |
| 85 | ROOF / STREET | 205 | 57 | gutter + roof edge | roof | 4 | low |  | rooftops:Alley / Roofs |
| 86 | HOUSE / WATER | 196 | 55 | outer wall in plaster (skirting inside, rendered outside), doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:House / Pond |
| 87 | BRICK / PATH | 195 | 66 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | paris:Bakery / Kiosk Corner |
| 88 | MEADOW / SAND | 194 | 79 | grass fringe over the sand | sand | 6 | soft |  | park:Playground / Rose Garden |
| 89 | PLANK / SOIL | 193 | 45 | outer wall in weatherboard planks, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:Barn / Field |
| 90 | GLASS / SOIL | 188 | 36 | outer wall in glass in white frames, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Greenhouse / Tulip Beds |
| 91 | HOUSE / ROOF | 180 | 46 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | rooftops:Attic / Roofs |
| 92 | GLASS / PLANK | 178 | 60 | party wall: glass in white frames  /  weatherboard planks | half each side | 4+4 cap + face | tall, see-through |  | flowers:Greenhouse / Potting Shed |
| 93 | DECK / SNOWFOREST | 177 | 61 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | frozenlake:Pine Point / Jetty |
| 94 | MEADOW / PATH | 174 | 57 | grass fringe over the path | path | 6 | soft |  | park:Path / Rose Garden |
| 95 | PLANK / PLANK (same building) | 172 | 54 | inner wall in weatherboard planks | cap on line, face in lower room | 6 cap + 26 face | tall, see-through |  | stable:Hay Loft / Stalls |
| 96 | HOUSE / PLANK | 171 | 59 | party wall: plaster (skirting inside, rendered outside)  /  weatherboard planks | half each side | 4+4 cap + face | tall, see-through |  | farm:Barn / House |
| 97 | MEADOW / SOIL | 165 | 67 | turned-earth lip (furrow end) | soil | 4 | soft |  | farm:Field / Orchard |
| 98 | PATH / SAND | 164 | 54 | pebble fringe over the sand | sand | 6 | soft | watch: path vs sand | park:Path / Playground |
| 99 | SQUARE / SQUARE | 164 | 55 | band of dark setts + planters/bollards | line, both | 6 band | low | RISK same floor: the band always drawn | paris:Plaza / Terrace |
| 100 | CAVE / WATER | 163 | 42 | outer wall in rock face, doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | forest:Cave / Lake |
| 101 | HOUSE / STREET | 163 | 46 | outer wall in plaster (skirting inside, rendered outside), doors and windows; kerb on the street side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | rooftops:Alley / Attic |
| 102 | BRICK / HOUSE | 162 | 45 | party wall: brick  /  plaster (skirting inside, rendered outside) | half each side | 4+4 cap + face | tall, see-through |  | rooftops:Attic / Bakery |
| 103 | ROOF / YARD | 156 | 43 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) | yard | 8-12 | low |  | rooftops:Back Yard / Roofs |
| 104 | BRICK / STONE | 156 | 48 | party wall: brick  /  dressed stone | half each side | 4+4 cap + face | tall, see-through |  | wintercity:Coffee House / Station Hall |
| 105 | BRICK / DECK | 150 | 40 | outer wall in brick, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | rooftops:Bakery / Balcony |
| 106 | PLANK / SNOWPATH | 150 | 74 | outer wall in weatherboard planks, doors and windows; kerb of packed snow | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | winterpark:Cafe / Snowy Path |
| 107 | DECK / ROOF | 149 | 43 | balcony railing (iron) | deck | 6 + rail | low, see-through |  | rooftops:Balcony / Roofs |
| 108 | GRASS / GRASS | 141 | 44 | rope on pegs / row of stones | line | 4 | marker | RISK same floor: marker always drawn | camp:Field / Tents |
| 109 | DECK / SNOWPATH | 135 | 43 | deck edge plank (+ porch/terrace railing where raised) | deck | 4 (+ rail) | low |  | ski:Ski Lift / Sun Terrace |
| 110 | CAVE / PATH | 132 | 65 | outer wall in rock face, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | forest:Cave / Path |
| 111 | DECK / STREET | 123 | 41 | balcony railing (iron) | deck | 6 + rail | low, see-through |  | rooftops:Alley / Balcony |
| 112 | PATH / SOIL | 119 | 20 | turned-earth lip (furrow end) | soil | 4 | soft | watch: soil vs path similar browns | flowers:Canal Side / Tulip Beds |
| 113 | PLATFORM / STREET | 117 | 21 | platform ramp end + railing | platform | 6 | low |  | train:Forecourt / Platform 1 |
| 114 | SNOWPATH / STREET | 117 | 42 | kerb | street | 4 | low |  | wintercity:Avenue / Bus Stop |
| 115 | SNOWFOREST / SNOWPATH | 113 | 38 | snowy bush line along the forest's edge | forest | 10-16 | low | watch: snowy bushes on snow | ski:Pine Forest / Ski Lift |
| 116 | HOUSE / MEADOW | 111 | 28 | outer wall in plaster (skirting inside, rendered outside), doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | farm:House / Orchard |
| 117 | GRASS / PLATFORM | 110 | 21 | platform edging + low station railing | platform | 4 + rail | low |  | train:Garden / Platform 1 |
| 118 | GLASS / STREET | 107 | 23 | outer wall in glass in white frames, doors and windows; kerb on the street side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Flower Rows / Greenhouse |
| 119 | GRASS / SAND | 102 | 45 | grass fringe over the sand | sand | 6 | soft |  | park:Lawn / Playground |
| 120 | CAVE / LOG | 102 | 28 | party wall: rock face  /  logs | half each side | 4+4 cap + face | tall, see-through |  | forest:Cabin / Cave |
| 121 | GLASS / GRASS | 102 | 25 | outer wall in glass in white frames, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Greenhouse / Tea Garden |
| 122 | GRASS / MEADOW | 98 | 41 | long grass and flowers fringe | meadow | 6 | soft | RISK two greens: needs the marker | park:Lawn / Rose Garden |
| 123 | PLANK / STREET | 98 | 29 | outer wall in weatherboard planks, doors and windows; kerb on the street side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Flower Rows / Potting Shed |
| 124 | SNOWPATH / STONE | 96 | 29 | outer wall in dressed stone, doors and windows; kerb of packed snow | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | snowtrain:Cloakroom / Forecourt |
| 125 | CAVE / FOREST | 91 | 24 | outer wall in rock face, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | forest:Cave / Pines |
| 126 | ICE / STONE | 89 | 26 | outer wall in dressed stone, doors and windows; snow drift 3 px on the ice side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | wintercity:Skating Rink / Station Hall |
| 127 | GRASS / SOIL | 87 | 29 | turned-earth lip (furrow end) | soil | 4 | soft |  | flowers:Tea Garden / Tulip Beds |
| 128 | BRICK / SNOWPATH | 85 | 23 | outer wall in brick, doors and windows; kerb of packed snow | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | wintercity:Bus Stop / Coffee House |
| 129 | STONE / YARD | 82 | 28 | outer wall in dressed stone, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | wintercity:Rooftop Garden / Station Hall |
| 130 | PLATFORM / SNOWPATH | 74 | 13 | platform edging + low station railing | platform | 4 + rail | low | RISK snowy platform vs snowy forecourt: railing always drawn | snowtrain:Forecourt / Platform 1 |
| 131 | PLATFORM / SNOW | 70 | 13 | platform edging + low station railing | platform | 4 + rail | low |  | snowtrain:Garden / Platform 1 |
| 132 | CAVE / GRASS | 65 | 17 | outer wall in rock face, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | forest:Cave / Clearing |
| 133 | GLASS / WATER | 59 | 18 | outer wall in glass in white frames, doors and windows; stone footing + foam on the water side | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Canal / Greenhouse |
| 134 | GRASS / STONE | 58 | 22 | outer wall in dressed stone, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | train:Cloakroom / Garden |
| 135 | ICE / SQUARE | 50 | 21 | rink boards (low white barrier) | ice | 8 | low |  | village:Ice Rink / Market |
| 136 | GLASS / PATH | 45 | 16 | outer wall in glass in white frames, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | flowers:Canal Side / Greenhouse |
| 137 | SOIL / STREET | 40 | 14 | fence on the soil side + kerb on the street side | both, meeting on the line | 6 fence  /  4 kerb | low |  | flowers:Flower Rows / Tulip Beds |
| 138 | ICE / YARD | 38 | 16 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) | yard | 8-12 | low |  | wintercity:Rooftop Garden / Skating Rink |
| 139 | PATH / SQUARE | 34 | 13 | kerb / stone edging | square | 4 | low |  | paris:Kiosk Corner / Plaza |
| 140 | SNOW / STONE | 32 | 14 | outer wall in dressed stone, doors and windows | room (all of it inside the room) | 7 side cap; top 6+26 face; bottom lip 14 | tall (top/sides), low lip (bottom) |  | snowtrain:Cloakroom / Garden |
| 141 | GRASS / SQUARE | 14 | 7 | kerb / stone edging | square | 4 | low |  | city:Park / Square |
| 142 | SNOWPATH / YARD | 11 | 3 | yard wall or fence (farm: post and rail; school/town: low brick wall; snowy: fence with snow) + kerb of snow | yard | 8-12 | low |  | wintercity:Bus Stop / Rooftop Garden |
| 143 | CAR / STREET | 6 | 2 | car shell rim (+ buffer stop at a building) | car | 3 | solid |  | train:Forecourt / Sleeper |
| 144 | CAR / GRASS | 3 | 1 | car shell rim (+ buffer stop at a building) | car | 3 | solid |  | train_vintage:1st Class / Garden |
| 145 | CAR / SNOW | 3 | 1 | car shell rim (+ buffer stop at a building) | car | 3 | solid |  | snowtrain:Baggage Van / Garden |
| 146 | CAR / SNOWPATH | 3 | 1 | car shell rim (+ buffer stop at a building) | car | 3 | solid |  | snowtrain:Forecourt / Sleeper |

### The board's outer edge, per class

*(Superseded by R6, 2026-12-12: nothing is drawn on the outer edge; the "Edge drawn" column no
longer applies. The counts stay as a record of how often each class touches the edge.)*

Counted as square edges on the board's edge (or beside a missing square), and as case-areas that
touch it. Beyond the edge the surroundings continue the edge square's ground, dimmed (about 45%
toward dark brown) so the board's edge reads; a room's surroundings are pavement or grass.

| Class | Edges | Case-areas | Edge drawn |
|---|---:|---:|---|
| BRICK | 17775 | 3575 | its outer brick wall (top: cap + see-through face; sides: cap; bottom: lip) with doors and windows |
| HOUSE | 11124 | 2344 | its outer wall, rendered plaster |
| GRASS | 7761 | 1037 | a white picket fence (garden) or a hedge (park) |
| LOG | 7395 | 1411 | its log wall, log ends at the corners |
| YARD | 5219 | 789 | its yard wall or fence |
| WATER | 5107 | 1000 | a float line (rope with red and white floats); the water continues beyond |
| DECK | 5054 | 941 | its railing (ship's rail at sea) |
| SNOW | 4968 | 819 | a low slatted snow fence |
| SHIP | 4900 | 854 | the hull's steel wall, portholes |
| PLATFORM | 4396 | 597 | platform edging; the yellow line where it faces a track |
| SQUARE | 3913 | 626 | kerb + bollards |
| PLANK | 3666 | 823 | its plank wall |
| STONE | 3419 | 901 | its stone wall |
| SAND | 2827 | 475 | a rope on posts |
| ICE | 2745 | 484 | rink boards (a rink) or a snowy bank (a pond) |
| STREET | 2578 | 545 | a kerb, pavement beyond |
| MEADOW | 2022 | 333 | a hedge |
| SOIL | 1717 | 231 | post-and-rail fence |
| PATH | 1710 | 468 | low stone edging |
| SNOWFOREST | 1270 | 230 | a snowy bush line |
| SNOWPATH | 992 | 221 | marker poles |
| ROCK | 872 | 154 | the rocks continue, dimmed (no edge piece) |
| FOREST | 835 | 136 | a bush line |
| CAR | 606 | 303 | its shell rim (today's) |
| ROOF | 505 | 86 | a gutter |
| CAVE | 281 | 73 | its rock face |
| GLASS | 183 | 42 | its glass wall |

## 4. The risky pairs, and the fix

A soft transition can make two areas hard to tell apart where the two grounds look alike. Nine
pairs are flagged **RISK** in the table and six **watch**:

- **Same ground on both sides** (two areas, one floor): GRASS/GRASS (the Camp's Field and Tents),
  SAND/SAND (Dunes and Sand), SNOW/SNOW (Slope and Summit, the Winter Park's lawn, playground and
  hill), SQUARE/SQUARE (Market and Square, Plaza and Terrace), DECK/DECK (Bow and Deck),
  PLATFORM/SNOWPATH (snowy platforms and the snowy forecourt). With no wall and no change of
  ground, **only a drawn marker separates them**: a rope on pegs, a slatted sand fence, snow
  marker poles, a band of dark setts with planters, the bow rail with a step, the station railing.
  These are low walls, always drawn, whatever the owner rules on (3).
- **Two grounds of one colour family**: GRASS/MEADOW (two greens), SNOW/SNOWPATH (white on white),
  SQUARE/STREET (grey stone on grey cobble), and the watches ICE/SNOW, ICE/SNOWPATH, PATH/SAND,
  PATH/SOIL, SNOW/SNOWFOREST.
- *(Superseded by R1, 2026-12-12: natural only on soft edges; the same-ground pairs are Q3.)*
  **The first proposal**: on every soft border, a marker
  **exactly on the line**, the same in every place so the player learns it once: (b) a thin light
  seam (1 px at about 60%, a second at 25%), or (c) a row of small pebbles (in snow: snowballs;
  on a square: setts) every 9 px. (a) natural only is safe for pairs of clearly different grounds
  (grass/sand, land/water, soil/grass) but not for the pairs above. *Recommendation:* (c) on the
  RISK pairs always, and (a) elsewhere, if the owner finds (c) too busy on every soft edge.

## 5. The pieces PixelLab must draw

### 5.1 Walls (tall), per material

Ten materials: plaster, brick, stone, logs, planks, glass, steel bulkhead (ship), wood panelling
(the Ocean Liner, the train's partition), rock face (cave), and the car shell (today's rim, kept).
Door pieces already exist for eight of them (`sprites/pixellab/raw/door_*`, `door_open_*`,
`door_side_*`: brick, glass, log, panel, planks, plaster, steel, stone).

Per material, front-on, 64 a square:

| Piece | Canvas | Notes |
|---|---|---|
| top cap, straight (horizontal) | 64 x 8 | seamless left to right |
| side cap, straight (vertical) | 8 x 64 | seamless top to bottom |
| post (joins corners, T-junctions, crosses, end caps) | 8 x 8 | the view puts one at every wall corner, so no separate corner, T or cross pieces are needed |
| see-through face | 64 x 26 | seamless; drawn at 45% opacity by the view; plaster with skirting, brick courses, logs, panelling, rivets |
| bottom lip | 64 x 16 | solid, the low wall at a room's bottom |
| window in the face | 64 x 26 | |
| window in the side cap | 8 x 64 | |
| porthole (ship), partition door (car) | 64 x 26 | material-specific |
| doors | 64 x 64 | exist; a lip door (64 x 16) to add |

That is 7-8 drawings a material, about 75 in all. A party wall needs nothing new: two half caps.
*Why a post instead of corner pieces:* 47 joins of a wall on a grid come down to straights plus a
post where lines meet; cheaper, and every corner looks alike.

### 5.2 Low walls and strips (straight horizontal, straight vertical, post or corner, end)

Fence post-and-rail, picket fence, hedge, bush line, snowy bush line, kerb, kerb of snow, deck
edge with piles, railing (wood), railing (iron balcony), ship's rail, rink boards, slatted snow
fence, slatted sand fence, rope on posts, rope on pegs, float line, marker poles, bollards (one
piece), gutter, low brick yard wall, platform edging and station railing, quay coping, sett band
with planters: **24 strips, 4 pieces each, about 96 pieces**. Each is under 16 px high so it hides
no head.

### 5.3 Soft transitions (terrain pairs)

Pairs that need a blended edge: grass/sand, grass/path, grass/meadow, grass/soil, meadow/soil,
meadow/sand, meadow/path, path/sand, path/soil, rock/sand; the shores grass/water (rocky),
meadow/water, soil/water, forest/water, sand/water (sandy), path/water, rock/water; snow/ice (bank),
snowpath/ice, snowforest/ice, snow/snowpath. **21 pairs.** The forest/land edges are bush lines
(5.2), and the street, square and yard edges are kerbs or walls (5.2), not blends.

**How they sit on the square edge: a dual grid.** A corner-based Wang set has 16 tiles, one per
mix of its four corners. Laid half a square off the board's grid, each Wang tile's four corners
fall in four squares, and each corner takes its square's ground: the blend then runs exactly
along the square edges, which is what the puzzle needs. The view does this placing; the case and
the engine do not change. The blend straddles the line; to keep it on the owner side, the
lower terrain is described with the edge ("sand with a grassy fringe") and the tiles are checked,
and trimmed in `pixelart_workbench` (free) where the fringe crosses the line.

**Markers on the line** (option b or c): drawn by the view (the seam) or as one small strip (the
pebbles, 5.2), not part of the tileset.

## 6. PixelLab tools and cost (from `search_help`, 2026-12-12, free)

| Pieces | Tool | Per call | Calls | Generations |
|---|---|---|---|---|
| walls, 10 materials x 7-8 pieces | `create_tiles_pro` (up to 16 independent tiles a call, front-on prompt, the four keystones' style) or `create_image_pro_from_style` at 128, cut by hand | ~10 | 10, x2 for retries | ~200 |
| (alternative for caps) | `create_building_kit`, `tile_type="square_topdown"`, `tile_size=64`, `layout="materials"`: matched walls with inner/outer corners, but straight top-down, not front-on; good for cap textures only | 10 | | |
| low walls and strips, 24 x 4 | `create_tiles_pro` (16 pieces a call = 4 strips) or `create_1_direction_object` batches | 10-15 | 6, x2 | ~150 |
| soft transitions, 21 pairs | `create_topdown_tileset`, `mode="pro"`, `tile_size=64`, `view="high top-down"`, 16 tiles (`transition_size` 0, or 0.25 for the snowy bank and the rocky rim) | **25** (pro above 32 px; standard is 1 but stops at 32 px) | 21, x1.5 | ~800 |
| (cheaper alternative) | `create_tiles_pro(tile_feature="tileset")`, 16-tile corner set | 10 | 21, x1.5 | ~320 |
| fixes, trims, the seam and pebbles | `pixelart_workbench` | free | | 0 |
| **total** | | | | **~1,150 with the pro tilesets, ~670 with tiles_pro** |

Notes:

- `create_topdown_tileset` holds **two terrains a set**; three or more chain through
  `lower_base_tile_id` / `upper_base_tile_id`, and **pro pastes the shared terrain exactly**. So the
  sets should be chained from hubs (grass for the green pairs, water for the shores, snow for the
  winter pairs) so the floors match across pairs. Today's floors (`sprites/pixellab/tiles/`) came
  from another tool and have no base tile id: either the floors are remade by the first set of
  each chain (and the rest chained to it), or the sets are given a floor sheet as
  `style_image_url` and matched by eye. The first is cleaner.
- Standard mode is 1 generation but draws at 16, 24 or 32 px only; a 32 px set doubled to 64
  would show pixels twice as big as every other drawing: refused.
- Within the spec's budget (one month of Tier 3, 10,000 generations): this adds about
  900-1,150 to the ~300 the spec sets aside for floors, walls, doors and windows.

## 7. What the mockups show (stand-ins, not art)

Round 2 (`output/scratch/more54`, after R1-R6):

- **A_outdoor_r2**: natural edges only (grass tufts over the sand, wet sand and foam below the
  beach, an earth bank and foam below the garden); the hedge only along the pines' bottom edge;
  nothing on the board's edge.
- **B_town_r2**: Street (top), brick Shop on terracotta pavers, plaster Kitchen on a small mosaic
  and Living Room on planks, log Cabin on dark planks, Garden (bottom). Walls 34 px; the faces
  show the street's cobbles and, in the living room, the kitchen's mosaic; the wall covers the
  armchair; open doors are gaps (shop to street, kitchen to living room, living room and cabin
  to garden), closed doors drawn (cabin to street, shop to garden). Windows drawn as option (a)
  of Q2 until the owner chooses.
- Seen in B: a **one-row room loses most of its square to its walls** (the living room: 34 px
  face + 18 px lip of 64), so its object is half hidden. See Q4.

Round 1 (`output/scratch/more53`):

- **A, outdoor**: Pines (a hedge along the forest's edge, on the forest side), Garden, Beach
  (grass tufts over the sand), Lake (a sandy shore below the beach, a rocky rim beside the
  garden, a float line at the board's edge); a picket fence, a rope on posts and a hedge on the
  board's edge; under it the three soft-edge options (a) natural, (b) seam, (c) pebbles.
- **B, town**: a brick Shop, a plaster house of two rooms (Kitchen, Living Room: an inner plaster
  wall with a doorway), a log Cabin; party walls split brick/plaster and plaster/logs; doors in
  the bottom lips onto the cobbled Street, kerbs; the Garden with a post-and-rail fence on its
  side and a kerb on the street's side, a picket fence on the board's edge.
- **C, today**: the same board with one black line on every area border.

## 8. Open questions for the owner

Round 2 (2026-12-12), each with an options picture on the revised boards (`output/scratch/more54`):

- **Q1 Grid lines** when the menu switches them on (`Q1_grid_lines.png`, close-ups at about 2x):
  (a) thin dark lines at 15% over the floor and objects, under the walls and people; (b) corner
  marks only, a small cross at each square corner; (c) light lines, white at 25%; (d) lines on the
  floor only, broken by objects and walls. *Seen:* (a) and (d) read best on grass and planks, (c)
  vanishes on light floors (the mosaic, sand), (b) is the quietest but hard to count squares by.
- **Q2 Windows** in the tall see-through walls (`Q2_windows.png`, close-ups of the kitchen and
  cabin): (a) a framed glass pane in the face, with a sill; (b) an opening with a low sill (the
  street seen through it) and sunlight cast on the floor inside; (c) a small pane with curtains
  drawn on the face; (d) the wall unchanged, only a patch of sunlight on the floor.
- **Q3 Same-ground neighbours** under "natural only" (`Q3_same_ground.png`, the camp's Field and
  Tents, both grass; the nine RISK pairs of section 4): (a) nothing, only the area tabs (the two
  areas cannot be told apart); (b) the second area in a slightly different shade (a warmer grass);
  (c) a low dry-stone wall on the line; (c') a line of small bushes on the line. The same choice
  would carry to sand/sand, snow/snow, square/square and deck/deck.
- **Q4 One-row rooms** (new, seen in B_town_r2): with a 34 px face and an 18 px lip, a room one
  square tall keeps only 12 px of clear floor and its object is half covered (R3). Keep it, thin
  the lip of a one-row room, or lift objects in such rooms?

Still open from round 1:

1. The class choices of section 2 (hotel, school and museum in brick; kiosks in planks).
2. Pro tilesets (~800 generations, richest) or `create_tiles_pro` tilesets (~320)?

Settled: the soft-edge marker (R1: none); water at the board's edge (R6: nothing, the water
continues, dimmed).

Round 3 (2026-12-13, after the build; on the phone):

- **Q5 Side walls**: keep the 8 px caps, or draw them wider (10 or 12 px) or with a darker edge, where
  two rooms of one floor colour meet?
- **Q6 Faces**: 62% see-through as approved, or more solid (75%) for the pale plaster and stone?
- **Q7 Doors on the outline**: the old door drawing (as built), or a stretch of the room's own wall
  with the door in it (against R6)?
- **Q8** The extras of section 3 not drawn (a kerb on the street's side of a wall, stone footing and
  foam under a wall at the water, a snow drift on the ice): wanted?

## 9. Round 4: the owner's findings 12 to 16 on the phone (2026-12-13, as built)

The owner saw the walls build on his phone (input/12.jpeg to 17.jpeg, 2026-12-13 about 10:20:
"please help me specify, clarify, implement and test"), chose among the mockups of
`output/scratch/more71/` and the branch was changed to his answers the same day. Pictures before
and after of the five boards of his screenshots (farm house 12 and 13 `easy-053`, train 14
`easy-043`, forest 15 `easy-039`, campsite 16 `easy-033`, beach 17 `easy-134`) in
`output/scratch/more72/r2/` (`*_before_vs_after.png`, by `test/widgets/border_r2_shots_test.dart`
with `RUBY_SHOTS`); every place in `output/scratch/more72/` (`sheet*.png`, `new_*.png`, `pairs/`).

- **Wall heights** (walls_height A: "interior walls 30% of a square, centred on the line, 50%
  opaque; outer walls 45%"; and on 15.jpeg: "I like the separator height between evergreens and
  path ... that height for interior walls between rooms; walls between inside and outside a bit
  taller"): a wall between two rooms is 19 art pixels of 64 (`innerWallArt`), 10 above the line
  and 9 below, its face at 50% (`innerFaceAlpha`); a wall against the outdoors 29 (`outerWallArt`:
  the 5 px cap and 24 px of face, the piece's lowest rows), hanging into its room at 62% over the
  floor behind (R4). The lip at a room's bottom stays 18. The cap's top edge and its foot are a
  step darker (`_capEdges`), so a wall reads on a floor of its own colour.
- **Doors** (doors B: "open = a plain gap, closed = a full-width door, a door kind per place
  (house panel, shop glass, barn plank, castle arched oak, train sliding, ship hatch...)"; 13:
  "doors as wide as their openings"): the opening is 4 to 60 of a square (`doorFrom`, `doorTo`),
  an open door a plain gap with no jambs, a closed one the place's door filling it, standing on
  the wall's foot and cut to its height: `assets/art/borders/door_<kind>.png`, 56 x 24, drawn by
  `tool/pixellab/draw_doors.py` (Pillow, no generation): panel (plaster), shop (brick), oak (the
  stations' stone), plank (logs), barn (planks), glass (the greenhouse), hatch (ship), cave,
  castle (arched, in a stone surround), sliding (cars; `doorKindOf`). In a wall down the board a
  closed door is seen from above: the door's colours across the cap, its two leaves meeting.
  Doors on the outline (Q7) keep the old drawing.
- **Windows** (windows A, "sill and lower sides, as in 13, but the vertical wall should end where
  the lateral sides end"): a window's opening is 20 to 44 of a square; in it the wall is cut away
  from its top down to the sill (7 px over the wall's foot), the floor behind seen through, the
  two sides 2 px wide rising from the sill to the wall's top, the sill a pixel wider each side
  (`_windowFrame`; white in plaster, brick, stone and glass, wood in logs, planks, rock and the
  castle, steel on a ship). The same in a lip, with the ground beyond. The sunlight on the floor
  stayed (Q2 b) until round 5 (section 10).
- **Corners** (corners C, "larger rounding (about 20 px) where edges meet, one corner drawing per
  edge kind rotated/mirrored"; 16: "the edges meeting at inner and outer corners ... should be
  rounded"): where exactly one low edge across the board and one down it meet at a crossing of
  the grid lines, of one strip, an outer corner (both in one square) or an inner one (in two
  squares round a square of the other area) takes `<strip>_round_out` or `_round_in` (20 x 20,
  `roundArt`), mirrored to its corner; the straight strips are cut where it lies
  (`BorderPainter.corners`). Made by `tool/pixellab/round_corners.py` from each strip's row piece,
  bent round a quarter ring whose thickness runs from the row's height to the column's width,
  nothing drawn on the other area's square. Rounded: the solid strips (bush lines, hedges, low
  stone and yard walls, kerbs, sett bands, quay, deck and platform edges, gutters,
  `roundedStrips`). *Choice:* fences, railings, ropes, poles and bollards keep a square corner,
  where a post reads better than a bent rail.
- **Spilled ground** (13: "the field's ground spilling onto the pond's tiles must not be
  darker"; 15: "the path's ground spilling into the lake must be the same shade"; 16: "the
  field's grass and the grass at the lake's edge the same shade"): the 20% shadow over a shore's
  bank is gone; a giver a shade apart (Q3) spills its shaded floor.
- **Foam** (water edges A, "a thin foam line that breathes"; 16: "small calm waves animated
  along water edges"): the shore's foam line is 1, 2, 3, 2 art pixels in a loop of 2.8 s
  (`foamAt`, `foamBreath`), 1 on a still board (motion off).
- **Long press** (12: "a long press on a window or a door highlights it (as objects and areas
  are)"): its card opens as before and the door or window is seen through the grey, a band a
  third of a square deep along its side, as long as its opening (`openingOfLongPress` in
  `lib/engine/glossary.dart`, `openingSpot`, `LessonSpots.openingRects`).
- **The wardrobe** (13: "the wardrobe at the bottom right faces the wrong way: flip it to stand
  with its back against the wall"): *why it faced the wrong way:* the general rule exists
  (APP-UX-016, `nearerWall`: a backed object turns its back to the nearer wall of its area), but
  the wardrobe was not in its tables: the standing wardrobes, redrawn on 2026-12-11 as side views
  with the doors at the right, waited for an entry that was never made, so they were drawn as
  they are. Now `wardrobe` is in `backedKinds` and `wide/wardrobe_v1`, `_v2` are `Back.left`
  (39 wardrobes of the packs turn).
- **The train** (14): "Please use 2-wide engines": the noses heading up and down are 118 art
  pixels wide over the engine's two squares (were 49): PixelLab `create_1_direction_object`, three
  calls of 10 generations, the chosen candidates cut by `tool/pixellab/wide_noses.py` (the
  storybook's heading up is today's red nose: its candidate is the engine's face with a wreath
  that would hang upside down; the noses heading across keep their drawings). "The separator
  walls between Baggage Room and Platform 1, and Parcels Office and Platform 2 are not visible":
  a room beside a car now keeps its own wall (the planner gave the edge to the car alone), the
  stations' dressed stone is drawn warm (`stoneTint`), and the cap edges are darker. "The
  in-train floor not see-through": the rails no longer show through a car's floor. "The engine
  room lit as if by two front and two side windows (not drawn)" and "the window at row 1 col 4
  has no purpose": the generator gave every room indoors its windows (GEN-087) and the engine is
  one; now no engine has a window (GEN-104) and the board lights it from four (`engineDaylight`
  in `lib/widgets/grid_light.dart`). The packs were made again. "Platforms on asphalt, not
  cobbles": done on main the same morning (`floors/stone` redrawn as asphalt).
- **Grid lines** ("more contrast, the light line a little lighter, the dark lines a little
  darker"): dark 36% (was 25%), light 40% (was 25%; `gridDark`, `gridLight`).

17 (the book icon) is done on main.

## 10. Round 5 (the walls build r3): no sunlight, rooms walled at the board's edge, the shore rounded, the train's inside, the posts (2026-12-13, as built)

The owner on the walls build r2 (output/apk/walls_branch_r2.apk), 2026-12-13: "The light
parallelograms look weird, I think we should take them out. There should be walls on the edges of
the grid." Asked whether every area or rooms only, he chose rooms only (TODO.md, the same day).

- **No sunlight**: the light patches a window cast on the floor of its room (Q2 b) are drawn
  nowhere (`paintLight`, `sunlight` removed). *Why:* owner, above.
- **Rooms walled at the edge** (R6 amended): on the outline and beside a missing square a room
  (any indoor class but a train car, whose shell the station draws) has its outer wall, inside it as
  every outer wall: the top a cap and a 45% face at 62% over the room's own floor (there is no area
  behind, R4 has nothing to show), the sides an 8 px cap, the bottom the 18 px lip. Its windows and
  doors are drawn in it as in the other outer walls (the old door drawing on the outline, Q7, is
  gone for rooms); through a window there the board's daylight is seen (`daylight`, a pale fill),
  there being no ground beyond. The outdoors stays open to the edge (R6).
- **Heads and objects at the edge**: the heads are drawn after every wall, so over it (tested on
  the Hall's top wall in `border_paint_test`). An object stands over the wall behind it (R3): the
  top face goes before its row's objects, the side caps before theirs. *Choice:* the lip on the
  board's bottom edge goes with its own row, under the row's objects, not in front of them as an
  inner lip: nothing stands beyond it to hide, and in front it cut a quarter off every object of the
  bottom row (a pig, a locker, a car were half hidden in the first pictures).
- **The shore in soft curves** (owner, 2026-12-13 13:51, input/shore_sawtooth.png, the park's
  pond `easy-035`: "the water's edge ... is a sawtooth: make it rounded and slightly moving, and
  the corners of water areas properly rounded, as the low edges' rounded corners"): the bank's
  depth along a shore is no longer a random walk of a pixel a step but two slow sine waves on the
  whole line (3 to 8 art pixels, `_shoreDepth`), so it runs on from square to square in scallops,
  never more than a pixel from its neighbour, drifting one scallop in about 9 s (`shoreDrift`; still
  on a still board); the breathing foam follows it. Where two shores meet in one water square (an
  outer corner of the water) the bank turns on a quarter circle of 20 px (`roundArt`, as the low
  edges), each half in its own giver's ground; where the land's corner pokes into the water (an
  inner corner) a quarter disc of bank, as deep as the bank, turns round it in the diagonal square.
  The foam is drawn on the water only, never over a bank (`_shores`).
- **Inside a train car** (owner, 2026-12-13 14:12, input/train_inside.png, `easy-055`: "The
  objects inside of the train should be drawn on top of the train. Currently chairs appear behind
  the train outer shell"): the cars' shells and couplers are drawn before the objects (after the
  floors, the borders on them and the walls down the board), so a car's seats and tables stand over
  its rim and the heads over both; until then the shells were drawn over the objects and the
  people (`test/widgets/train_inside_test.dart`).
- **The posts** (the same screenshot: "Street lamps should be placed closer to the center of the
  square and should protrude on the square above or over the top edge of the grid on top of the
  numbers"): the street lamp, the street clock and the lantern on its post stand 0.4 of a square
  up from their square's bottom (`postLift` in `kindLift`, `board_objects.dart`), the base about
  the middle, the post rising into the square above and, in row 1, over the column numbers (the
  tall-drawing rule). *Choice:* the floor lamp, indoors against its walls, is left standing on its
  square's bottom (a question for the owner).
- Pictures: `output/scratch/more79/` (`r2/*_before_vs_after.png`, the boards of the owner's
  screenshots, the pond (`18_pond`) and the train (`19_train_inside`); `sheet_<mode>_<n>.png` and `pairs/`, every place, before this round and after).

## 11. Round 6 (the walls build r4): walls on their lines, the stations' walls solid, toothed land edges (2026-12-13, as built)

The owner on the pictures of round 5 (`output/scratch/more79/r2`, TODO.md "on walls round 3").

- **Every wall across centred on its line** ("the farm wall at row 4 belongs on the line between
  rows 3 and 4, overlapping row 3 a little ... not hanging inside the lower room"): an outer face
  stands 15 of its 29 art pixels above the line (`outerAboveArt`), over the floor of the square
  above, the rest in its room; the lip 9 of its 18 each side (`lipAboveArt`); the inner wall was
  already centred. *Exceptions:* on the board's edge a wall stays inside its room (no row beyond),
  and against a train car it stays inside too, so the car's shell is kept as it is
  (`_standsInside`). The order rules hold: a wall across is drawn after the objects of the row
  above (over their feet, R3) and before those of the row below; heads over all. *Choice:* the low
  edges (fences, hedges, yard walls, kerbs) keep their owner's side: their rounded corners join a
  row strip and a column strip on one side of the lines.
- **The stations' walls** ("I wanted to see a wall like the one on the bottom of row 5, between rows
  4 and 5"): the dressed stone's walls across, between a platform and a room and between two
  rooms, are drawn solid as the lip (`solidAcrossMaterial`), centred, their foot a step darker
  with a two-pixel shadow; the walls down the board were already solid caps; the cars untouched.
- **Toothed land edges** ("use the old sawtooth edge (as the pond had) for the connection lines
  between land areas"): a fringe between two land grounds is the upper ground's band 3 to 8 art
  pixels deep, a pixel up or down at each step (the shore's look until round 5); the water keeps
  its soft drifting curves.
- **The engine's floor opaque**: the sleepers beside a car's shell are clipped to the car's band,
  not each square's, so none show down the middle of a car two squares wide
  (`StationPainter.paintTrack`).
- **The ladybird** walked backwards: its drawings (and the rat's) face left; `Critter.drawnLeft`
  mirrors them by heading, and a startled one runs off the way it faces.
- **Grid numbers** under the grid and on its left only (APP-UX-010), the margins kept.
- Pictures: `output/scratch/more80/r2/*_before_vs_after.png` (farm, train, pond, forest, camp,
  beach, train inside).

## 12. THE z-order (owner, 2026-12-13; brought up to date 2026-12-15, as built)

The owner on the walls build r4 (input/zorder_bottom.png, a Cats house: the car and the bed of the
bottom row drawn in front of the wall along the board's bottom edge): "a room's bottom wall,
including the one along the board's bottom edge, is drawn IN FRONT of the objects standing against
it", heads on top. This section is **the one order of a grid**, the whole of it; docs/ArtStyle.md 9,
docs/features/BoardLife.md 1 and APP-UX-008 point here. *Why one list:* the owner, 2026-12-15:
"analyze this z ordering and make sure that everything is in order. Please make sure that this is
specified and the docs are up to date" (the audit of that day read `_GridPainter._paintAll` in
`lib/widgets/case_grid.dart` top to bottom; what it found is below). What it replaced is in
docs/History.md ("The side walls under the objects, the critters over them, the window's floor").

*Why the order at all:* the view is front-on, so a thing lower on the board is nearer the camera
and covers what stands behind it (owner, 2026-12-11: "first floor, then grid lines, then objects
from top to bottom"); the heads come last because they are what the player reads (owner,
2026-12-11, round 2: "heads drawn last"); the player's marks and the names over them because they
must never be hidden (tutorial audit A3, 2026-12-03).

**The requirements (2026-12-18).** Each rule of this order is one requirement of the app register,
with its statement, reason and tests: APP-UX-044 to APP-UX-076 ("Z-order 1" to "Z-order 33"),
APP-UX-078 and APP-UX-079 ("Z-order 34" and "35", 2026-12-18, section 17;
docs/requirements/Requirements.md). They are the rule; this section keeps the explanations and the
history of each. *Why:* the owner, 2026-12-18, after the street lamp of book-detective-07-61 was
"trimmed at the top": "Please ensure z-ordering is completely clear, specified and documented into
requirements, that are unambiguous, then check the implementation, and then test the implementation
against the different specified requirements"; by multiple choice, "One requirement per rule".

### 12.1 The order, bottom to top

While the board is being drawn (APP-UX-020) all of it is clipped to the part the sweep has reached,
from two squares above the box (owner, 2026-12-13 morning: a tall drawing of row 1 rises over it).

1. **The grid numbers** round the grid (APP-UX-010). A tall drawing of row 1 rises over them (docs/ArtStyle.md 9, 2026-12-13).
2. **The floors**, each area's painted as one texture (owner, 2026-12-11), a car's with its bob;
   the waves on the water.
3. **The ground borders**: two areas on one ground a shade apart (Q3) and the soft edges (fringes,
   shores, snowy banks, R1), `paintGround`. *Why here:* they are the floor's own edges.
4. **The decor hills** on a hills area's floor (docs/ArtStyle.md 22, 2026-12-12).
5. **A station's track**: rails, platform edges, buffer stops, the cars' runners (docs/ArtStyle.md
   20, 2026-12-12).
6. **What the weather does to the floors** in the open (wet, dusting), the ice's glint, the
   reflections on ice and water (docs/ArtStyle.md 11, 2026-12-11).
7. **The grid lines**, a light line between two dark ones, on the floor only (Q1, owner
   2026-12-12); faint on a door's scene. *Why:* everything that stands breaks them.
8. **The cars' shells and couplers** (GEN-100), under the objects inside them and the people
   (owner, 2026-12-13, input/train_inside.png: "The objects inside of the train should be drawn on
   top of the train"; over both until then).
9. **The shadows** of every standing object, one layer (docs/ArtStyle.md 10, 2026-12-11).
10. **The rows, top to bottom, each with its walls, objects and critters** (12.2). The objects go
    by the row their bottom stands on, in a row from the left (`BoardObjects.order`); before each
    object the board draws every critter not yet drawn whose foot row is above the object's bottom
    row (each after the walls of the lines down to its own row), then every wall not yet drawn of
    a line down to the object's bottom row, then the object (its tops laid on it), then its smoke.
    So:
    - a **back wall** (the face at a room's top, on line r) is under every object and critter of
      row r (owner, 2026-12-12, "7: draw couch on top of wall"; R3 as refined: "draw object over
      the wall. The wall is behind the object"); since 2026-12-18 it stands wholly above its line,
      the board's top wall above the grid, so it is over the objects and critters of row r - 1
      whose foot it reaches (owner, "C", section 17; APP-UX-078);
    - a **front wall** (a room's lip on line r + 1; none on the board's bottom edge since 2026-12-18, section 13) is over
      every object and critter of row r and under those of row r + 1 (owner, 2026-12-13,
      input/zorder_bottom.png);
    - a **wall down the board** of row r is drawn with line r: under every object and critter of
      its row and the rows below, an object two rows tall in front of the side walls of both its
      rows, over those of the rows above (owner, 2026-12-18, "G, everywhere", section 17;
      APP-UX-051). From 2026-12-15 (the garden bench, "It should be displayed behind the wall",
      `sideWallsInFront`) until then it went with line r + 1, over the objects of its row, and
      before that under every object (docs/History.md);
    - a **low edge** across (a fence, a hedge, a kerb on line r) goes with that line, after the
      faces and side walls of the line; a low edge down the board of row r goes with line r, under
      the objects of its row (as built since 2026-12-13; not ruled by the owner either way);
    - a **critter** is drawn after the walls and objects of the row its foot stands in (a bird on a
      tree's crown, the row above) and before those of the rows below: a wall or object lower on
      the board hides it (owner, 2026-12-14, R26-2: "a wall or object lower on the board hides
      it"; over every object and wall from 2026-12-12 until 2026-12-15), its shadow just before
      it, right under its frame's lowest pixels and touching them, none for a flyer in the air
      (APP-UX-077, owner, 2026-12-18: the mouse "looks like it's floating");
    - an object's **tops** (the things laid on a table, docs/ArtStyle.md 1.1) are drawn with it,
      stepped down towards the face's front edge, and never cut by a wall between two areas at the
      table's top: what still rises past the table's squares shows over that wall, as a sofa does
      at a room's top (owner, 2026-12-16, a card reader and a till cut on a Cafe's counter: "Let it
      rise over the wall"; `_topCut`, `paintLayout` in `board_objects.dart`), nor by the board's top
      wall: a row-1 table's tops rise whole over it (owner, 2026-12-18, "Rise over the top wall";
      APP-UX-079; cut half a wall down there from A-18 of 2026-12-12 until then). From 2026-12-15
      08:07 ("These should not be cropped") until then they were stepped down below the wall but
      still cut there and at the table's drawing (docs/History.md);
    - a chimney's or fire's **smoke** right after its object, so a lower row covers it.
11. **The last critters**: the critters of the bottom row (the board's bottom edge has no wall
    since 2026-12-18, section 13).
12. **The ski lift's cables** (GEN-103), over every object, under every head.
13. The names of objects that have no drawing yet (the placeholder of an object while its art is
    missing).
14. **The shade of the rooms and the light of their lamps** (APP-UX-037), over the floors, the
    walls, the objects and the critters, under everything the player reads or moves. A lamp's
    light and glow stay in its own area (owner, 2026-12-14, R26-13: the Hall's floor lamps lit
    the Garage and the Bedroom across the wall); only the day (a window's, no glow) goes on through
    a door (owner, 2026-12-10, "Yes, through a door"). No wall casts a shadow (2026-12-13, section
    13).
15. **What a hint's step lights** (its rows, columns, squares, areas, objects) and a door scene's
    tinted lines (the Detective door, owner 2026-12-14): over the objects and walls, under the
    people (tutorial audit A3: an outline cut "Lobby").
16. **The doors and windows the borders do not draw** (on the outline with no wall, on a low edge
    or a blend; the window seats', GEN-080): before every head (the emulator audit of 2026-12-12: a
    door's plank over Ginger's head, a window over Ben's chin; over the people from 2026-12-02 until
    then). A door or window in a wall the borders lay is part of that wall, item 10.
17. **The heads** (and their looks, and the thing to find), each with its swimmer's ripples under
    it and the dust of a placement over its foot: over everything above, in depth order (12.3): the
    walls in front of it laid over all of it at half strength, the person seen through them
    (owner, 2026-12-19, APP-UX-088; at most its lowest quarter, wholly, from 2026-12-13 until
    then), an object in front of it all of it (2026-12-18). Inside a car a little smaller and over the car's shell.
18. **The weather** (rain, snow) over the squares in the open, over the objects and the heads, not
    over the walls' bands (docs/ArtStyle.md 11, 2026-12-11; behind the walls since 2026-12-14,
    section 16).
19. **The crosses**, the game's and the player's (APP-GAM-017), after the heads since 2026-12-11:
    a cross is only on an empty square, so it covers no head; only the weather sees the change.
20. **A hint's marks** (its ticks, rings and the green pulse, docs/features/Hints.md).
21. **The magnifying glass** (APP-GAM-016), over the pieces.
22. **The solved celebration**, bursting from the find round the glass.
23. **The tabs of the area names** (and a counting step's count), over all of the above: a piece,
    the glass, a lit outline, a door or window never covers a name (owner, 2026-12-03, tutorial
    audit A3; over the openings since 2026-12-10); moved off the heads where a corner is free
    (section 13), else faint over the head (APP-UX-008).
24. **The red X of every piece on a wrong square**, last (the emulator audit of 2026-12-12: hidden
    behind a counter's front on Normal 10; APP-GAM-015). Under the glass it is drawn with its piece.

### 12.2 One line's walls

Every wall and low edge goes with one line across the board (0 the grid's top edge;
`BorderPainter.byLine`), and the board draws a line's pieces when the first object or critter of
the row below it comes, or at the end (`wallsAcross`). On one line, in this order: the **faces**
(a room's top wall on line r), the **walls and low edges down the board** of row r (the walls since
2026-12-18; with line r + 1, among the fronts, from 2026-12-15), then the **fronts**: the lips (a
room's bottom wall of row r - 1), the low edges across and their rounded corners. *Why faces first:* the face is the farthest back
of the line; a side wall and a lip meeting it close the corner over it (section 13, "Corners
closed"). With the old dark line (`drawnBorders` off, the fallback) a wall across goes with its line
the same way and a wall down the board is drawn before every object (`wallLineOf` is null for it).

### 12.3 The heads in depth order: the walls capped, the objects whole

**Objects whole since 2026-12-18** (APP-UX-062): an object of a lower row whose drawing rises into a
head's drawing (a street lamp, a longcase clock, a tree) is drawn whole over the head, at every
height, not only in its lowest quarter. Owner, 2026-12-18, on
`output/scratch/more108/q2_bottom_book-detective-07-61.png` (the lamp of row 5 "trimmed at the top"
behind the man of row 4), by multiple choice: "Object in front wins". *How:* the objects are drawn
again in the head's layer over its whole box, taking the head out where they are opaque (`cutHead`,
`headFigureOf`). The walls keep the cap below (APP-UX-063), as the owner ruled on 2026-12-18 by
multiple choice ("B, lowest quarter", on the mockups `output/scratch/more110/walls_question.png`:
A the wall wins fully, B the quarter, C faint above the quarter; `wallCover` stays at B). He also
accepted, the same day, that a tall object of the row below (a tree, a wardrobe, a longcase clock)
may hide most of a face ("OK as built"). The paragraph below is the rule as built on 2026-12-14; for objects it holds no more.


Owner, 2026-12-13 night, on the mockups of `output/scratch/more87/`, the "capped" one chosen; built
2026-12-14: a head is drawn behind the walls and objects in front of it, the walls of the two lines
below its row's top (its room's lip, a low edge there, the top wall of the room below, and since
2026-12-18 the walls down the board of the two rows below; of its own row and the next from
2026-12-15) and the objects of the rows below
whose drawing rises into its square (a street lamp under a person), and over everything behind
it, but it never loses more than its lowest quarter: beyond that the covering part goes under the
head. *Why:* "more realistic", and a chin behind a counter reads as standing behind it; the cap
keeps every face whole enough to know. *How:* the head is drawn last as before, in a layer, and
those walls and objects (not the object it is on, a bed two squares long) are drawn again inside
its lowest quarter only, taking the head out where they are opaque (`headsInDepth`,
`headCoverBand`, `cutHead`, `lib/widgets/head_depth.dart`; the heads' visible boxes measured at
load). A window's pane is a hole there: drawn again, the walls lay nothing in it (no floor, no copy
of the square behind, no glass; `BorderPainter.cutPanes`), so the head behind shows through, and
the glass is then laid over what still shows of the head (12.4; owner, 2026-12-18, easy-068: "the
window shows the floor, where it should show part of her chin and neck"; until then the pane's
floor and copy took the head out like the wall, docs/History.md). Inside a
train car a head stays over the car; under the glass, while it drops in and on paper it is whole.
Looks (hats, glasses, scarves) are part of the head's layer and go with it. A critter never covers
a head (it is drawn in item 10, and never comes to a square with a head, docs/features/BoardLife.md
14). Tests: `heads_depth_test` (a head on a room's last row loses some of its lowest quarter and
nothing above it); the order tests read the layers with every head on top (`headsInDepth` off).

### 12.4 What a window shows

The pane is a hole in the wall with a light glass tint (`_glass`), through which what really
stands behind it shows, at its own place, not shifted (owner, 2026-12-14, R26-1: "the real
rendered pixels behind it show"; and 2026-12-15, by pictures, output/scratch/more98/unshifted_*.png:
"Nothing shifted ... should appear directly behind"):

- **a room's top wall** (the see-through face, or a station's solid wall across, drawn as a lip):
  the floor of the area behind,
  then the object and the critters of the square behind drawn again inside the opening, unmoved
  (`BorderPainter.behind`, set by the board to `paintOnSquare` in `case_grid_openings.dart`
  before any wall is drawn); the object as the board draws it, ridden or not (a seesaw tilts
  under its rider) and moved by its train car's bob and its float's lift, so the pane never
  differs from the board (owner, 2026-12-16, "fix before bravo"; until then drawn unridden and
  unmoved, docs/History.md);
- **a room's front wall** (a lip, the room behind it below) and **a wall down the board**: no
  copy; the hole shows what the board has already drawn under it (the room's floor, the objects
  and critters behind the wall);
- the heads are not in the window: they are drawn after every wall, on top as everywhere; a head
  behind the wall (in depth, 12.3) shows through the pane in its lowest quarter, under the glass,
  the wall round the pane still covering it: every window of a top wall, a room's front wall and a
  wall down the board, between rooms (owner, 2026-12-18, easy-068; `window_head_test`); a door, open
  or closed, as before (open a gap, closed the door covering the chin);
- **on the outline** a top window opens on the page's own colour (section 16); the board's
  bottom edge has no wall, so no window (owner, 2026-12-18, below).
- **a top wall's see-through face** (against the outdoors, over the floor of the area behind):
  a head standing just above it shows its chin faintly through the face, as under a wall between
  two rooms; while the head is cut the floor behind is left out and only the face covers it
  (owner, 2026-12-18, mockups `output/scratch/more108/`, "B, faint chin"; until then the floor
  took the chin out whole, docs/History.md; `chin_face_test`).

Until 2026-12-15 a window showed floors only (a lip's the room's floor, since 2026-12-14), and in
the first build of R26-1 that day the window of a top wall showed the square behind shifted down
as its floor is (docs/History.md).

### 12.5 How the code keeps it, and the tests

The order is `_GridPainter._paintAll` (`lib/widgets/case_grid.dart`): items 10 and 11 are the loop
over `BoardObjects.order` (by bottom row, then left column) with `crittersAbove` (`CritterQueue`,
`crittersByRow`, `lib/widgets/critters.dart`) and `wallsAcross`; the walls' pieces and their windows
are `BorderPainter` (`lib/widgets/border_paint.dart`); the shade `paintShade`
(`lib/widgets/grid_light.dart`); the head's cover `head_depth.dart`.

Tests per pair (`test/widgets/zorder_test.dart` on the calls of the grid's painter, cases in
`zorder_cases.txt`): floors under grid lines under walls; the top faces under the car of row 4,
the walls down row 4 and the bottom wall on the edge over it; the walls of row 1 under the sofa of
rows 1 and 2, the walls down row 2 over it (side walls B); highlights and crosses over every object
and wall; heads over all of them; the tabs last; a critter (its soft shadow) after the first object
and the first wall and under every head, and row by row over every object of its own row and the
rows above, under every object of a lower row and every front wall of its row and below (2026-12-16);
the shade over the objects and walls and under the heads (2026-12-16); the rain over the objects and
the heads and under the crosses (2026-12-16); a window of a top wall shows the life ring of the Deck
again, unshifted. Pixel tests of the windows: `front_window_test` (a window in a front wall shows the
sofa behind it, the whole wall hides it; a window in a wall down the board takes the colour of the
floor behind it; 2026-12-16), `window_copy_test` (the copy behind a top wall's window is the board's
own drawing, ridden and moved by its car's bob and its float's lift; owner, 2026-12-16: "fix before
bravo"), `window_head_test` (a head behind a top wall's window and a front wall's shows through
the pane, tinted, the wall beside it still covering its chin; 2026-12-18). Pixel tests:
`border_paint_test` (floor under the shore, back wall under the
sofa, the sofa's foot behind the lip, inner and on the edge, wall under head), `wall_order_test`
(the lines), `heads_depth_test`, `grid_light_test` (a lamp's light in its own area), `top_spots_test`
(the tops), `board_order_test` (APP-UX-008: openings under the people, crosses after them, tabs).

*Since 2026-12-18* every requirement APP-UX-044 to APP-UX-076 names its tests (one per rule; the pair
test split, and new ones for the shadows, the objects by row, the smoke, the cables, the dust, the
sweep's clip, an object whole over a head, a head whole on paper, a front wall over a moving critter
on an inner wall, `test-front-critter` in `zorder_cases.txt`; later that day a hint's marks, the
glass and the celebration over the pieces, APP-UX-071, and an object in flight covering no head,
APP-UX-074). *Until 2026-12-18 not pinned*: those two and the ski lift's cables. The other pairs the audit of 2026-12-15 found
untested have their tests since 2026-12-16 (owner: "now, before bravo"). A window of a front or
side wall showing a critter is pinned in two halves: the critter is drawn before the front wall of
its row (zorder_test) and the window is a hole showing what was drawn before it (front_window_test).

*The audit* of 2026-12-13 (every place, smallest and largest case, solved:
`output/scratch/more80/borders/`, `audit/sheet_*.png`): no wall over a head, no object in front of
a front wall. Seen and left for the owner then, as they followed earlier rulings: the area names'
tabs over a head where one stands on the tab's square (cat-tutorial-011 "Reading Nook",
cat-tutorial-003 "Playground", tutorial-007 "Platform 1", christmas-tutorial-010 "Platform 2"; the
tabs over all since 2026-12-03; moved off the heads since, section 13); a counter's front over the
chin of the head behind it (2026-12-12; the counters lose their standing places with the "beside
counter" ruling).

*The audit* of 2026-12-18 (owner: "Is there a way to audit analyze and fix z-ordering"; every
pack case solved, each head sorted by the wall before it, place by place, two of each sort drawn:
`test/explore/zorder_audit.dart`, `output/scratch/more107/audit_sheets/`): by construction no wall
or object covers a head beyond its quarter and nothing behind a head is drawn over it (the heads
come last; only the bands of 12.3 are taken out). Found and fixed: the pane of a window took the
head out (a top wall's, with its floor and copy; a front wall's and a side wall's, a little, by
their glass). Two questions went to the owner, both answered "B" on 2026-12-18 (mockups
`output/scratch/more108/`): the chin shows faintly through a see-through top wall (12.4), and the
board's bottom edge has no wall (section 13).

## 13. Round 7, the final walls round (owner, 2026-12-13, as built)

The owner on `output/scratch/more80/side_walls.png` and two screenshots of easy-111 (TODO.md, the
last entries). Pictures: `output/scratch/more82/` (`*_before_vs_after.png`; easy-111 at 3, 7.5
and 12 s of a living board; `contact_sheet_1..4.png`, the largest case of every place of the
three modes).

- **One wall per boundary** ("in side_walls.png the walls are somehow doubled. Can't we avoid that
  somehow?"): a wall down the board is one cap, in one material, centred on the line between the
  two areas, a room's against the outdoors too (it stood inside the room until then, and between
  two buildings the cap was split 4 + 4 in their materials, section 1); inside its room only on
  the board's edge (no square beyond: the wall is the edge) and against a car's shell. A top face
  between two buildings no longer draws its upper two pixels in the other's material. Most of the
  doubling was the shadow strip beside every wall (next item).
- **No wall casts a shadow** ("Walls cast NO shadows at all"): APP-UX-037's strips under and right
  of every wall under a roof are gone (`GridLight.shadows`, `Shade.shadow`, `shadowShare`), and
  so are the two pixels of shadow at the foot of every face and lip; the rooms keep their levels
  (8, 20, 32%). A solid wall keeps its foot a step darker, inside the wall.
- **Corners closed** ("the side wall is lengthened to reach the upper wall, so the corner is
  closed, never clipped"): a wall down the board runs from the top of a wall across meeting its
  upper end to the foot of one meeting its lower end (`BorderPainter.sideSpan`, `acrossSpan`), so
  an L or a T has no notch.
- **No wall on the board's bottom edge** (owner, 2026-12-18, on the mockups of
  `output/scratch/more108/`: "what if we hide the walls on the boards bottom edge?", then "B, no
  bottom wall"): a room on the bottom row has no bottom wall; its floor runs to the board's edge,
  its objects and heads whole, every other wall and window unchanged. *Why:* the wall there hid
  the chins and the objects' lowest strip and its window had to be an opaque pane. The side walls
  on the outline end at the board's edge; a tab stands on the floor there (`area_tabs.dart`). Until
  then "the front wall whole": a window there an opaque pane with a glint (`edgePane`,
  2026-12-13 to 2026-12-18, docs/History.md). `chin_face_test`.
- **Side walls A** (section 12): kept and tested. *Turned round on 2026-12-15:* B, the wall
  down the board in front of the objects of its row (section 12.1, item 10; docs/History.md).
- **Tabs off the heads**: rule 6 of APP-UX-008 (`tabPlace`, `lib/widgets/tab_spot.dart`): a tab
  that would still cover a head moves to the first free corner of its area, flat at the top left,
  bottom left, top right, bottom right, then down or up a column at each corner, never beside
  another area's name (TODO 297). Over the 3600 solved pack cases 2104 tabs lay over a head
  before, 265 after, each with no corner free (a station's one-square rooms with someone in them,
  a column whose squares are all taken). The four boards of the audit are clear
  (`tab_corner_test.dart`).
  *Amended 2026-12-16* (owner, the player audit's F6: on Detective Very easy 3 solved, "Cave",
  moved to its bottom left corner, lay over the board's bottom stone wall; ruled "Tag stays in
  its area"): a tab stays inside its own area, faded over a head where no free place is left,
  and is never moved onto a wall. A tab standing on a bottom wall stands on top of the wall:
  lifted by the height the wall rises into its squares (`tabFeetOf`, `area_tabs.dart`, from this
  plan: a lip `lipArt` on the board's edge and against a car, `lipAboveArt` elsewhere; the cap of
  a room's top face below, `innerAboveArt`, `outerAboveArt`, or `lipAboveArt` in stone; a low edge
  of its own area, `lowEdgeMost`). Up a column the lift shortens the run (a square more, or
  hanging from the column's top, before a cut). A tap near a square's middle stays the square's (`tabFreeMiddle`). Swept over every solved pack case in English and
  Romanian (`tab_corner_test.dart`); 266 tabs over a head (APP-UX-008).
- **Water corners** ("Please check water connections at the corners", easy-111): at an outer corner
  of the water the straight banks and their foam stop at the curve, and the curve leaves each bank
  at that bank's depth there, so the drifting bank no longer pokes stray foam pixels past it; a
  toothed land edge comes up to nothing over 12 art pixels where it meets water
  (`_tapered`), running into the shore's curve.
- **The corner bench** ("The L shaped bench looks flipped vertically"): every L kind's drawing
  leaves empty the quarter its squares leave empty (checked over every L kind of the packs, every
  way and drawing, `corner_turn_test.dart`); the bench's `_nw1` and `_ne1` were its `_sw1` and
  `_se1` mirrored top to bottom, the seat's apron at the bottom reading as its front, so where its
  L opens upwards the downward drawing is shown turned a quarter, backs outside
  (`turnedFromSouth`). *For the owner:* the counters and desks opening upwards also show their
  doors on the outside (towards the viewer, the only side a drawing from the front can show);
  turned, the sinks and drawers lie sideways, so they keep their own drawings.


## 14. The candidate's faults: the wall between two station rooms (owner, 2026-12-13 evening, as built)

The owner on the bravo candidate (`output/scratch/more83/a_station.png`, Detective Normal 103):
"the Station Cafe and the Waiting Room have no wall between them". **Why:** the planner gave
that edge its wall (a face in the Waiting Room, dressed stone) and the painter drew it, solid, as
every station wall across; but the warm stone (`stoneTint`) lay on the Waiting Room's planks, of
its own colour and value, and did not read. Every station room pair of the packs has its wall
(scanned: train, snowtrain, the Vintage train and wintercity's Station Hall; none skipped).
**The fix**, as the owner's mockup: a solid wall between two rooms, neither of them a car
(`betweenRooms`), has a pale line under its cap's dark top (`roomWallLight`, three art pixels),
its face below the cap a step darker and a dark foot of two pixels; such a wall down the board,
dark edges and a pale line down its left. Walls against a platform, a car or the board's edge
are as before. Test: `border_paint_test` (the pale line and the foot on the planks),
`border_plan_test` (every station room pair walled). Pictures: `output/scratch/more84/`.


## 15. The bravo round: low edges on their boundary, grass parted, the Summit roped (owner, 2026-12-13 night and 2026-12-14, as built)

- **Every low edge follows its boundary** (owner, `output/scratch/more87/heads_depth_5.png`,
  cat-easy-019, and `input/pier_edges_2.png`: "the edge curls into the squares instead of following
  the line"). Three causes, three fixes: a strip owned by the square below or to the right of its
  line was drawn as if owned above or left, its line side (a deck's piles) facing away from the line
  and meeting its mirrored corner back to front: it is now mirrored too (`_low`); an outer corner's
  curve left the owner's floor poking out past it: the corner beyond the curve now takes the ground
  across each leg, split on the diagonal (`_round`); an inner corner turned round a centre four
  pixels inside the other area and swung out in a hook: its line side now runs on the lines into the
  corner point and its far side is a quarter circle of the strip's thickness round it
  (`tool/pixellab/round_corners.py`, every `*_round_in.png` made again; the outer corners as ruled,
  rounded). Tests: `border_paint_test` (a stepped pier: the corners planned, the sea in the outer
  corner, the strip mirrored with its owner). Pictures: `output/scratch/more88/` (`beach_pier_*`,
  `pier_neck_*`).
- **No piles anywhere** (owner, 2026-12-19, `output/scratch/more122/pier_options.png`: "B: no
  piles anywhere", "no piles nowhere"; on a draft book page the piles showed only along the water
  and seemed to stand on the rail): every deck edge, against water and ice too (the Pier, the
  frozen lake's Jetty), is the plain plank, `deck_land_edge`. The rows DECK/WATER and DECK/ICE of
  section 3 read "deck edge plank" since then; `deck_edge` (with piles) is no longer drawn. What
  follows was true from 2026-12-13 to 2026-12-19.
- **A deck's piles only over water** ("it should only edge the pier against water"): by the table
  of section 3 (DECK/WATER and DECK/ICE "deck edge plank + piles", every other DECK/land pair "deck
  edge plank"), against land a deck now has its plank alone, `deck_land_edge` (the deck edge's
  plank without its piles, `tool/pixellab/deck_land_edge.py`), rounded like it.
- **Two areas on one grass ground are parted by the bush line** (owner, 2026-12-13 23:35,
  `input/grass_bushline.png`: "Between adjacent grassy areas we should use the grassy bush. So
  between campsite and field there should be a bushy wall like there is around the woods area"):
  on `grass` or `meadow` (`grassFloors`), the `bush_line` on the north or west square's side, the
  second area still a shade apart. Other grounds shared by two areas stay open, a shade apart.
- **The Summit roped off** (owner, 2026-12-14, `input/ski_chairs_summit.png`): the ski resort's
  Summit against any other outdoor area is a rope on small orange posts on its own side
  (`marker_poles`, 16 px, as the Piste's poles).
- **Windows of every wall are glass** (owner, 2026-12-14, `input/cafe_window_lizard.png`: "Cafe's
  bottom left window is not see through"): over a window seen through (a top face, an inner lip, a
  wall down the board, whose opening was a solid sill in the frame's colour until then) a pale sheen
  and two slanting streaks (the bottom edge's window an opaque pane until 2026-12-18, when that
  wall went, section 13). *Since 2026-12-15* (R26-1) the pane is a hole with a light tint showing what
  stands behind it (section 12.4); the sheen over a fill read as opaque.



## 16. Findings 18 to 20: one wall level, the room behind a front window, snow behind walls, the page outside (owner, 2026-12-14 ~02:40, as built)

- **One room's wall on one line keeps one level** (input/18.jpeg: "R1C1's door sits lower than the
  wall on R1C2"): the Station Cafe's bottom wall stood inside the room against the Baggage Van (a
  car's shell is left whole, section 10) and on its line against Platform 1, nine art pixels lower,
  with its door. Now where part of a room's wall across stands inside (against a car), the rest of
  that room's wall on the same line does too (`_standsInside`, `_insideLines`).
- **Through a window in a room's front wall, the room** ("snow behind the window between Platform 2
  and the Waiting Room must be the Waiting Room's floor"): a window in a lip shows the room's own
  floor under the glass; a window in a top wall still
  shows the ground beyond. *Since 2026-12-15* (R26-1) every window shows what stands behind it,
  objects and critters too, unshifted (section 12.4).
- **Rain and snow fall behind the walls** (input/20.jpeg: "falling snow drawn behind walls and only
  over outdoor/ice areas (not between Santa and the wall behind him)"): the weather is still drawn
  over the open squares after the heads, but no longer over the walls' bands (a wall across from
  its cap's top, 19 art pixels over its line, to a lip's foot below it; a wall down the board six
  each side), `BorderPainter.wallBands`, `_fallPath` in case_grid.dart. Before, a room's face or lip
  reaching over an outdoor square had snow drawn over it.
- **A window on the board's edge opens on the page** ("outside the window on R1C3 the page's white
  background, not pink"): the half-clear `daylight` let the room's red carpet through; the opening
  is now the mode's own plain page colour, opaque (`BorderPainter.page`, `ModeLook.ground`).
- **The Piste's orange edge poles are gone** (input/19.jpeg: "the Piste needs no orange poles around
  it now that the Summit has its rope line"); the Summit's rope (section 15) stays.

Pictures: `output/scratch/more93/` (before/after of the eight cases of the findings).

## 17. Top walls above their line, objects in front of side walls, tops over the top wall (owner, 2026-12-18, as built)

The owner's phone screenshot of book-detective-01-09 (the Bedroom's bed on row 1 rose over the
board's top wall, which hung into row 1; the Living Room's corner sofa on rows 2 and 3 in front of
the left wall on one row and behind it on the other) and the mockups of `output/scratch/more116/`.
Pictures before and after: `output/scratch/more118/`.

- **Every top wall stands wholly above its line** ("C"; APP-UX-078): its foot on the line, its cap
  19 art pixels above between two rooms, 29 against the outdoors, 18 for the stations' stone. The
  board's top wall stands on the grid's top line, above the grid (the screen leaves room for it,
  `headroomOf`). Only a wall against a train car still hangs from its line (section 10, 16).
  *Why:* "the top wall on the top row should be at the top row line, and slightly overflowing above
  the whole grid. This way, the bed on the first row won't look as if it were climbing the wall."
  He chose every top wall, not the board's edge alone, having seen the side effect: a wall now
  covers the foot of an object and the chin of a head in the row above it (the chin at most in its
  lowest quarter, APP-UX-063; on normal-106 the Bar's head on row 2). No floor of the area behind
  is laid under such a wall (it stands over that square itself); its window still shows what stands
  behind, unshifted (12.4). A tab standing on a top wall stands on its cap, but never with its middle
  in the middle of a square (`tabFootMost`), so on a 29-pixel wall it overlaps the wall's top a
  little. The column numbers are under the grid: nothing of them is covered.
- **Every object in front of the walls down the board of its rows** ("G, everywhere"; APP-UX-051):
  a wall down the board of row r goes with line r, before the objects and critters of its row. *Why:*
  the corner sofa "appears behind the wall on row 3, but in front of the wall in row 2"; shown
  F (walls in front of every object), G for tall objects only and G everywhere
  (`side_walls_explained.png`), he chose G everywhere, reversing his garden bench ruling of
  2026-12-15 ("It should be displayed behind the wall"; docs/History.md).
- **A table's tops rise over the board's top wall** (APP-UX-079): no top is cut at a wall; each still
  stays on its table's squares across. *Why:* a blue bowl on normal-106's worktop (row 1, column 6)
  was cut by the board's top frame; "Rise over the top wall, add a requirement and test for it"
  (`bowl_options.png`).

- **Walls that meet join into one corner; no opening cuts a corner** (APP-UX-081): a door or a
  window in a wall down the board stays 4 art pixels clear of every wall across meeting it at
  either end of its square (`sideOpening`): moved, as long as it is, if it fits, else shortened.
  *Why:* the owner, on `side_walls_explained.png` (cat-easy-112, the car below the Bank): "could
  you please check if the walls can be connected?". That corner already joined on main (the
  mockup was older; the grey line left of the car is the Street's grid line), but an audit of
  every pack's joins (`test/explore/walls_join_audit.dart`) found the ones that did not: with the
  top walls above their line, a top wall covers the lowest 19 or 29 pixels of the square above,
  where a door down ran to its 60th and a window to its 44th (a lip reaches 9 past its line, a
  door starts at the 4th); the opening cut the wall down there and the wall across covers only
  its own side of the line, so half the corner was open. Pictures:
  `output/scratch/more118/walls_join_before_after.png`.

Tests: `border_paint_test` (APP-UX-078: every face's span ends on its line, the board's top too;
the pixels of a top wall above its line and the floor under it), `tall_top_row_test` (the headroom
for the board's top wall), `zorder_test` (APP-UX-051: the sofa of rows 1 and 2 and the car of row 4
over the walls down their rows; cat-easy-112's one-row garden bench over the wall beside it),
`board_audit_test` (APP-UX-079: a row-1 table's top clipped a square above the board's top line),
`window_head_test` (the sill now in the lowest quarter of the head behind).
