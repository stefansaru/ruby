# Critters and small animations per place (DRAFT)

**Status: a draft for the owner, 2026-12-12; answered by the owner the same day (TODO.md) and
built that day as answered (docs/features/BoardLife.md 14: the critters of every place of the
three modes, the drawn scenes; not the ants, the History places, nor the code animations of
section 3.2).** It proposes small creatures and small scene animations for every place of the four
modes, and how they behave, for the owner to rule on. It builds on what moves on the board
today (docs/features/BoardLife.md, section 5; `lib/widgets/board_life.dart`: `LifePlan`,
`Critter`, `floatKinds`, `fireKinds`, `fallKinds`, `crownKinds`, `flowerKinds`, `snailKinds`)
and on the animations drawn so far (`sprites/pixellab/preview/anim/`: flames, fountains, the
waterfall, the duck, the bee, the bird, the butterfly, the snail, the waves, the seesaw, the ski
lift, the chocolate fountain, the lantern and candle tops).

*Why:* the owner, 2026-12-12 (TODO.md): "Please investigate what other small animations we could
add for each specific location, or era. I think these visual effects add a lot of flavour to the
experience. Same goes for small animals going around, such as the bird, bee and the snail. Maybe
a cockroach in the kitchens, a snake in the jungle, a scarab in the pyramid, a rat in the granary,
stuff like that. Every place should have its own small critters, if possible / preferably."

Sources read: docs/features/BoardLife.md, `lib/widgets/board_life.dart`, docs/Settings.md,
`lib/data/settings.dart`, `cats.dart`, `christmas.dart`, docs/drafts/History.md,
docs/features/Modes.md (the finds of each mode), docs/ArtSpecPixelLab.md (tools and prices).

## 0. Rules every proposal below keeps

- **Cosy.** Nothing bites, stings or hunts on screen; nothing is hurt; nothing gross (no flies
  on food, no droppings, no swarms). A snake only slithers and flicks its tongue; a bee only
  hovers; a spider only dangles. Every creature is drawn cartoonish: round body, big eye, soft
  colours, in the game's style (docs/ArtStyle.md).
- **No critter that looks like a find or a person of the mode.** The finds (docs/features/Modes.md):
  Detective's ruby, wallet, necklace, crown, pocket watch, painting, gold coin, diamond ring, key,
  piggy bank; the cats' **mouse**, **kitten**, **fish**, ball of wool, **toy bird**, collar bell,
  **feather toy**, cat treat bag, sardine tin, sock; Christmas's present, star, **sleigh bell**,
  mitten, candy cane, snow globe, stocking, wreath, **toy train**, toy drum; History's artefacts
  (draft), among them the **scarab charm** and the **cat figurine** (Egypt) and the **owl coin**
  (Greece). The people: the cats are the people of Cats mode, four **reindeer** and Frosty the
  snowman are in the Christmas cast. Hence:
  - **Cats mode: no critter mouse, rat, fish or cat, in any Cats case**, the five places shared
    with Detective (Park, City, School, Ship, Beach) included: the critter pool is chosen by the
    mode as well as the place. No jingling sleigh in Christmas, no snowman, no reindeer critter;
    no animated toy train (a spinning top instead).
  - The Pyramid's scarab and Greece's owl are open questions (Q7, Q8).
- **Never a hint, never a cover.** A critter's place and time are drawn from the case's id and
  its visible squares (floors, objects, walls), never from the solution, so it can never point at
  the find or the finder. It never stands on a square with a head, a hint's mark, or (crawlers)
  any object; never in the square above a head when it is taller than a third of a square (the
  sparrow's rule today); it is drawn under the heads, the crosses, the openings and the names
  (BoardLife.md section 1), so it never hides what the player reads. On the win it fades out over
  0.5 s, before the glass comes.
- **Still boards stay still.** With the phone's reduced motion on (APP-UX-020, BoardLife.md
  section 6), no critter appears and no scene animation plays: every animated drawing shows its
  first (still) frame. No critter in a lesson, the glossary, a book or a printed page (they get no
  clock).
- **Cost on a phone.** At most three critters at once (today's cap), one image each a frame; a
  scene animation is one drawing's frames or a few code pixels. A board with only slow scene
  animations keeps the slow step of 100 ms (`lifeStep`).

## 1. Every place: its critters and its scene animations

Ids refer to the catalogue of section 3 (**C** a critter, **E** a creature that exists today,
**A** a scene animation drawn by code, **F** a scene animation from drawn frames). "Common",
"now and then" and "rare" are defined in section 2.3. Areas are those of the data
(`lib/data/*.dart`) and of the History draft; "(out)" an area in the open.

### 1.1 Detective (12 places)

| Place | Critters (areas) | Scene animations (areas) |
|---|---|---|
| **Home** | C14 hedgehog trundling along the hedge (Garden, now and then); C3 ladybird on the flower bed (Garden, common); C1 mouse along the wall foot (Garage, Hall, rare); C2 kitchen beetle (Kitchen, rare, Q1) | A2 steam from a cup or teapot top (Kitchen, Living Room); A9 bubbles from the bathtub (Bathroom); A4 a leaf drifting from the apple tree (Garden) |
| **Beach** | C7 crab scuttling sideways (Sand, Rocks, common); C6 gecko on the rocks (Rocks, Dunes, now and then); C8 seagull landing on the pier and walking (Pier, Sand, common); C12 fish leaping (Sea, now and then) | F6 umbrella fringe fluttering (Sand); F38 beach grass swaying (Dunes); F37 palm fronds swaying (Sand) |
| **Forest** | C10 squirrel running between pines, sitting up to nibble (Pines, Clearing, common); C18 owl blinking on a pine (Pines, rare); C11 frog on the bank, hopping in (Stream, Lake, now and then); C13 dragonfly over the reeds (Lake, now and then); C17 bat hanging, stretching a wing (Cave, rare) | A4 leaves drifting (Clearing, Pines); F4 reeds swaying (Lake); A7 a drip from the stalagmites (Cave); A3 sparks from the campfire (Clearing) |
| **City** | C9 pigeons walking and pecking (Square, Street, common); E sparrow (Park); C3 ladybird on the flower bed (Park, now and then) | A13 the bus idling, a puff and a pixel's shake (Street); A2 steam from cups (Cafe); A4 a leaf from the tree (Park, Square) |
| **Farm** | C16 hen pecking and strutting (Yard, common); C1 mouse in the straw (Barn, now and then); C15 rabbit hopping, ears twitching (Field, Orchard, now and then); C14 hedgehog (Orchard, rare); C11 frog (Pond, Stream, now and then); C13 dragonfly (Pond) | F10 the cow's tail swishing (Field, Barn); F11 the pig's tail and ear twitching (Yard, Barn); A13 the tractor idling (Yard, Field); A4 an apple dropping into the grass, rare (Orchard) |
| **School** | E sparrow (Yard); C3 ladybird (Yard flower bed); C9 pigeon (Yard, now and then) | F18 a paper plane gliding across the room, rare (Classroom); A8 dust in the window's light (Library); A4 a leaf from the tree (Yard) |
| **Train** (Detective's copy; History takes the Vintage one) | C9 pigeons on the platforms (Platform 1 to 3, Forecourt, common); C1 mouse among the parcels (Parcels, Baggage Van, rare); E sparrow, butterfly (Garden) | F7 the station clock's hands (Ticket Hall, Waiting Room); A1 steam from the engine's nose (Engine); A2 steam from cups (Station Cafe, Buffet); F27 newspapers fluttering at the kiosk (Forecourt) |
| **Ship** | C8 seagulls landing on the rail and walking (Deck, Bow, common); C1 mouse (Hold, rare) | F9 the ship's wheel jiggling (Bridge); F39 deckchair fabric fluttering (Deck); A2 steam from a pot on the galley worktop (Galley) |
| **Camp** | C10 squirrel (Woods, common); C11 frog (Lake shore, now and then); C12 fish leaping (Lake, now and then); C13 dragonfly (Lake); C4 a line of ants marching from the picnic blanket (Field, Fire Ring, now and then) | A3 sparks rising from the campfire (Fire Ring); F5 tent flaps stirring (Tents); F4 reeds swaying (Lake) |
| **Hotel** | C3 ladybird (Garden); C13 dragonfly over the pool (Pool, now and then); E sparrow, butterfly, bee (Garden) | F26 the diving board springing after a jump-less bounce (Pool, rare); A11 music notes floating from the piano (Bar, now and then); A2 steam from cups (Bar, Lobby) |
| **Park** | C10 squirrel (Lawn, Rose Garden, common); C11 frog (Pond, Stream); C12 fish leaping (Pond, rare); C13 dragonfly (Pond, Stream); C26 heron standing in the shallows (Pond, rare); C9 pigeons (Path, common) | F3 the swing swaying (Playground); F4 reeds swaying (Pond); A4 leaves drifting (Lawn); the seesaw (drawn), the fountain and waterfall (existing) |
| **Museum** | E sparrow (Garden); C3 ladybird (Garden); C1 mouse dashing along the wall (Hall, Dino Room, rare: the museum mouse of every storybook) | A8 dust in the window's light (Gallery, Dino Room); A2 steam from cups (Cafe); A4 a leaf (Garden) |

### 1.2 Cats (12 places)

No mouse, rat, fish or cat critter in any Cats place (section 0). Birds are real birds, not the
toy bird; they never perch on a cat's square.

| Place | Critters (areas) | Scene animations (areas) |
|---|---|---|
| **Home** (cats' copy) | C3 ladybird (Garden, common); C14 hedgehog (Garden, now and then); E butterfly (Garden); C5 spider dangling, rare (Garage, Q5) | F33 the cat tree's pom-pom swinging (Living Room, Bedroom); A9 bathtub bubbles (Bathroom); A8 dust in the window's light (Landing) |
| **Farm** (cats' copy) | C16 hen (Yard, common); C15 rabbit (Field, Orchard); C14 hedgehog (Orchard); C11 frog (Pond, Stream); C13 dragonfly (Pond); E sparrow in the barn's rafters (Barn) | F10 cow's tail; F11 pig's tail; A13 tractor idling |
| **Park** | C10 squirrel; C11 frog; C13 dragonfly; C26 heron; C9 pigeons (as Detective's, no fish) | F3 swing; F4 reeds; A4 leaves |
| **City** | C9 pigeons; E sparrow; C3 ladybird | A13 bus idling; A2 steam from cups; A4 leaves |
| **School** | E sparrow; C3 ladybird; C9 pigeon | F18 paper plane (rare); A8 dust in the light; A4 leaves |
| **Ship** | C8 seagulls (Deck, Bow) | F9 ship's wheel; F39 deckchair flutter; A2 galley steam |
| **Beach** | C7 crab; C6 gecko; C8 seagull (no fish) | F6 umbrella fringe; F38 beach grass; F37 palm |
| **Flower Market** | E bee, butterfly (Flower Rows, Tulip Beds, common); C3 ladybird (Tulip Beds, Greenhouse); C13 dragonfly (Canal Side, Canal); C11 frog (Canal Side); C9 pigeon (Canal Side) | F28 flower heads nodding on the stall (Flower Rows); F6 umbrella fringe (Tea Garden); F17 the cart's awning fluttering (Flower Rows) |
| **Paris** | C9 pigeons walking, pecking, flapping off (Plaza, Boulevard, Kiosk Corner, common); E sparrow hopping for crumbs (Terrace, common) | F27 newspapers fluttering at the kiosk (Kiosk Corner); A2 steam from cups (Bistro, Terrace); A1 warm air over the bread oven (Bakery); the fountain (existing) |
| **Apartment Building** | C9 pigeon on the roof terrace rail (Roof Terrace, common); C3 ladybird on a planter (Courtyard); C5 spider dangling, rare (Cellar, Q5) | F15 the washer's drum turning (Laundry); F33 the cat tree's pom-pom (Living Room); A4 a leaf (Courtyard) |
| **Cat Cafe** | E butterfly, bee (Garden); C3 ladybird (Garden) | F33 the cat tree's pom-pom swinging (Play Room); A2 steam from cups (Cafe Room, Kitchen); A8 dust in the window's light (Reading Nook) |
| **Rooftops** | C9 pigeons on the roof ridge and chimney pots (Roofs, Balcony, common); C8 a seagull, rare (Roofs); E sparrow (Back Yard) | **F1 the washing on the line swaying** (Back Yard, Roofs: the owner's own request); A1 chimney smoke (existing); A1 warm air over the bakery's oven (Bakery) |

### 1.3 Christmas (12 places)

Snowy places: the snow hare (C15 recoloured white) and the robin (C19) replace the rabbit and the
sparrow wherever the floor is snow or ice. No reindeer critter (four reindeer are in the cast), no
snowman, no jingling sleigh (the sleigh bell is a lost thing).

| Place | Critters (areas) | Scene animations (areas) |
|---|---|---|
| **Cabin** | C19 robin on the fence and the snow (Snowy Yard, Porch, common); C15 snow hare (Snowy Yard, now and then); C1 mouse with a crumb (Pantry, now and then: the Christmas mouse) | A6 the fir tree's lights twinkling (Parlour); A2 steam from the kettle on the stove (Kitchen); A5 snow sliding off a pine (Snowy Yard) |
| **Workshop** | C1 mouse among the toys (Store Room, Toy Bench, now and then); C19 robin (Loading Bay) | F16 a spinning top spinning on the bench (Toy Bench); A6 fir lights (Break Room); F40 a ribbon curling on the wrapping table (Wrapping Room) |
| **Stable** | C1 mouse in the hay (Hay Loft, Stalls, now and then); C19 robin on the paddock fence (Paddock, common); C18 owl on a pine (Pine Wood, rare); C20 fox trotting along the edge (Pine Wood, Paddock, rare); C15 snow hare (Pine Wood) | A4 straw drifting down from the loft's edge (Hay Loft); A5 snow off a pine (Pine Wood); the lanterns' flicker (existing) |
| **Village** | C19 robin (Square, Snowy Lane, common); C9 pigeon (Market, now and then); C1 mouse (Post Office, rare) | F17 the market stalls' bunting fluttering (Market); A6 fir lights (Square); A1 chimney smoke (existing) |
| **Winter Town** | C19 robin (Clock Square, Snowy Park, common); C9 pigeon (Christmas Market, Clock Square); C10 red squirrel (Snowy Park, now and then) | F7 the town clock's hands (Clock Square); F17 stall bunting (Christmas Market); the chocolate fountain (drawn) |
| **Winter City** | C9 pigeons (Avenue, Bus Stop, common); C19 robin (Rooftop Garden) | A13 the bus idling (Bus Stop); A2 steam from cups (Coffee House); A6 fir lights (Department Store) |
| **Ski Slope** | C15 snow hare (Pine Forest, Slope edge, now and then); C20 fox (Pine Forest, rare); C19 robin (Sun Terrace, common) | the ski lift (drawn); A5 snow sliding off a pine (Pine Forest, Summit); A2 steam from mugs (Sun Terrace, Chalet) |
| **Frozen Lake** | C21 seal popping its head out of an ice hole (Open Ice, rare and much loved); C20 fox (Shore, Island, rare); C19 robin (Jetty, Shore, common); C15 snow hare (Island) | F30 a fishing float twitching in an ice hole (Open Ice, Fishing Hut); A2 steam from the stove's kettle (Warming Hut); A5 snow off a pine (Island) |
| **Grandma's House** | C19 robin (Snowy Garden, common); C1 mouse with a crumb (Kitchen, now and then) | A6 fir lights (Living Room); A2 steam from a teapot top (Kitchen); A9 bubbles (Bathroom) |
| **Snow Train** | C19 robin (Garden, Platforms); C9 pigeon (Platforms, Forecourt); C1 mouse (Parcels, rare) | F7 the station clock (Ticket Hall); A1 the engine's steam (Engine); A6 fir lights (Waiting Room) |
| **Winter Park** | C19 robin (Snowy Lawn, Playground, common); C10 red squirrel (Snowy Lawn, Snowy Path); C15 snow hare (Sledge Hill) | F3 the swing swaying (Playground); A5 snow off a pine (Snowy Lawn); A2 steam from cups (Cafe) |
| **School** (Christmas) | C19 robin (Snowy Yard, common) | A6 fir lights (Hall, Classroom); F18 a paper plane, rare (Classroom); A8 dust in the light (Library) |

### 1.4 History (the 12 planned places, docs/drafts/History.md)

Drawn with the place, in its era's folder, when History is built. Rats (C25) appear only here
(Q10).

| Place | Critters (areas) | Scene animations (areas) |
|---|---|---|
| **Castle** | C16 hen pecking (Courtyard, common); C25 rat in the straw (Stables, rare); C11 frog on the bank (Moat, now and then); C12 fish leaping (Moat, rare); E bee (Orchard, at the beehive); C14 hedgehog (Orchard) | F2 the banners fluttering (Great Hall, Courtyard); F12 a horse's tail and head nod (Stables); F19 the spinning wheel turning (Bedroom); A12 bees round the beehive (Orchard) |
| **Pyramid** | C22 scarab rolling a ball of sand (Desert, Building Site, common, Q7); C6 gecko on the warm stone (Building Site, Passage, now and then); C26 ibis (the heron recoloured white with a black head) wading (River's edge, Riverbank, now and then); C11 frog (Riverbank) | A1 the oil lamps' flicker (`fireKinds`, Passage and every chamber); F4 reeds swaying (Riverbank); A4 sand trickling from a stone block (Building Site); F37 palm fronds (Riverbank) |
| **Ancient Rome** | C9 pigeons (Forum, Street, common); C6 gecko on a sunny wall (Atrium, Garden); C25 rat by the grain (Bakery, rare: "the rat in the granary"); E sparrow, butterfly (Garden) | F21 the millstone turning (Bakery); A1 steam over the plunge pool (Baths); the fountain (existing, Atrium); F17 a stall's awning (Forum) |
| **Pirate Cove** | C24 parrot on its perch and flying across (Deck, Jungle, common); C7 crab (Beach, common); C23 snake slithering, rare (Jungle, Q6); C8 seagull (Deck, Jetty); C12 fish leaping (Lagoon); C25 rat (Hold, rare); C17 bat (Grotto, rare) | F25 the hammock swaying (Deck, Captain's Cabin); F9 the ship's wheel (Deck); F35 the cooking pot bubbling (Galley); F37 palms (Beach, Jungle) |
| **Ancient Greece** | C18 owl on the olive tree (Grove, rare, Q8); C6 gecko (Agora walls, Theatre steps); C8 seagull (Harbour); C12 fish leaping (Sea); E butterfly, bee (Grove) | F20 the potter's wheel turning (Pottery); F19 the loom's shuttle (House); A4 an olive leaf drifting (Grove); boats bobbing (existing, Harbour) |
| **Victorian Street** | C9 pigeons (Street, Park, common); E sparrow, duck (Park, River); C1 mouse (Bakery's back wall, rare) | F7 the clock's hands (Street or Parlour); F24 the rocking horse rocking (Toy Shop); F12 the hansom cab's horse twitching its tail (Street); A11 music notes from the music stand (Bandstand) |
| **Stone Age Village** | C15 rabbit (Meadow, common); C11 frog (River); C12 fish leaping (River); C13 dragonfly (River); C17 bat (Cave, rare); C10 squirrel (Woods) | A3 sparks from the campfire (Fire Ring); F14 the mammoth's trunk and tail swaying (Meadow); A1 smoke from the hut's fire (Hut) |
| **Viking Farm** | C16 hen (Yard, common); C25 rat (Barn, rare); C21 seal popping up (Fjord, rare); C8 seagull (Jetty, Fjord, common); C12 fish leaping (Fjord) | F13 the sheep chewing, ear flick (Barn, Field); F19 the loom (Longhouse); A1 smoke from the hearth through the roof (Longhouse); F30 a fishing float bobbing (Jetty) |
| **Monastery** | E bee at the beehives (Orchard, Garden, common); C12 koi (the fish recoloured orange) rising (Fishpond, now and then); C11 frog (Fishpond); C1 mouse (Library, rare: the church mouse); C14 hedgehog (Garden, Orchard) | F22 the bell swinging now and then (Tower); F23 a book's pages turning (Library); A8 dust in the window's light (Library, Dormitory); A12 bees round the hives |
| **Steam Train** (Vintage) | as Detective's Train: C9 pigeons (Platforms), C1 mouse (Parcels, rare), E sparrow (Garden) | F7 the clock; A1 the engine's steam, bigger and whiter (Engine); F27 newspapers at the kiosk |
| **Ocean Liner** (Vintage) | C8 seagulls (Deck, Bow, common); C1 mouse (Hold, rare) | F9 the wheel (Bridge); F39 deckchair flutter (Deck); A2 steam from the galley (Galley) |
| **Grand Hotel** (Vintage) | C13 dragonfly (Pool); C3 ladybird, E butterfly (Garden) | A11 notes from the piano (Bar); F26 the diving board (Pool); A2 steam from the tea trolley's pot (Lobby) |

## 2. How they move

### 2.1 Paths

| Path | Who | How | May go | Never |
|---|---|---|---|---|
| **floor runner** | mouse, rat, kitchen beetle, hedgehog | comes in at a wall's foot or the board's edge, runs along the foot of a wall or an object's front (never across the middle of a room), stops 1 to 3 s (sniffs), runs on and out the other side, 1.5 to 4 squares in all; the mouse and rat scurry (8 squares a second for a dash, then a stop), the hedgehog trundles (0.6 a second), the beetle scuttles in short bursts | free squares of floors indoors (wood, stone, straw, tile, earth, carpet) and, for the hedgehog, grass and meadow in the open | water, ice, a square with an object or a head, a square under a name tab |
| **ground walker** | pigeon, hen, seagull (on foot), crab (sideways), rabbit and snow hare (hops), squirrel, fox, scarab (pushing its ball), snake | the sparrow's pattern on the ground: arrives (flies in, hops in, or walks in from the board's edge), moves within one or two free squares (peck, hop, sit up, sniff), leaves the same way; the fox and the snake cross an area along its edge in one pass and are gone | free squares of floors in the open: paving, cobble, gravel, path, stone (pigeon, hen); sand, rock (crab, gecko, scarab); grass, meadow, forest, snow (rabbit, squirrel, fox, hare); jungle floor (snake) | water, ice for all but the fox and the hare (ice only at its edge), a head's square, an object's square |
| **wall clinger** | gecko, spider | the gecko dashes along the foot of a sunny wall or across a rock, stops with a head bob, dashes off; the spider lowers itself on a one-pixel thread from the top wall of its room into the top half of a free square, dangles 3 to 6 s, climbs back | the gecko: rocks, sand, stone walls in the open; the spider: the top half of a free square under a wall, indoors (attic, cellar, garage) | below the middle of a square; near a head (one square's distance) |
| **flier** | the sparrow and the robin (today's sparrow rules), seagull, pigeon (taking off), parrot, butterfly, bee, ladybird (short hop), dragonfly | flies in from a side, mirrored to face its way, lands on a crown, a fence, a rail, a bench's back or a free square, or hovers (bee, dragonfly, butterfly), then flies off | over anything while flying; lands only on a free square or on the top of a crown, fence, rail or perch | lands on a head, in the square above a head, on a hint's mark |
| **swimmer** | fish (and koi), seal, frog (in and out), heron (wading) | the fish leaps in a low arc of a third of a square and drops back (a splash ring by code); the seal rises from an ice hole or the water, looks left and right, sinks; the frog sits on the bank square next to the water, croaks (throat), hops in with a ring and is gone; the heron stands in the shallow edge square of the water, dips its head, lifts a foot | water squares only (the frog's bank: the free land square beside its water; the seal: an ice hole or open water) | a float's square, a person on a boat |
| **stayer** | owl, bat, crab (waving), parrot on its perch | stays on its crown or under its wall, blinks, turns its head, stretches a wing, then fades out | the crown of a tree (owl), the top wall of a cave (bat), its perch | none moves into a square with a head |
| **marchers** (by code) | ants | a line of 5 to 7 dark dots (2 x 2 art pixels at 64) walking from a picnic blanket or a table's foot across one free square and back, 20 s | free squares of grass, path or earth beside a picnic blanket or a long table in the open | anything indoors (no ants in kitchens) |

A walking critter is drawn facing right; when it goes left the drawing is mirrored (the sparrow's
rule today). When the player places a piece on a critter's square (or crosses it), the critter
leaves at once: a runner dashes off, a bird flies off, a swimmer dives (0.3 s), so a critter never
stands under a head (see Q3 for a hop of the person).

### 2.2 Where they may go, in one place

The critter pool of a case is the place's list above, filtered by mode (section 0) and by what the
board shows: a critter comes only where its area and its floor are on the board (the crab needs a
free square of sand; the heron a water area with a shore). A critter keeps to its own area (no
critter crosses a wall or an area's line), except fliers in the air. In the rain (BoardLife.md
section 5's weather), the birds, insects (not the snail), the crab, the gecko and the squirrel
stay away; the frog, the duck, the snail and the hen keep going (Q11). In the snow only the robin,
the hare, the fox, the squirrel and the seal come.

### 2.3 How often

Today's plan stays (BoardLife.md section 5): three slots a board, one creature a slot at a time,
visits of 8 to 20 s and pauses of 10 to 30 s, at most one an area. Each critter has a weight:

| Word | Weight | What a player sees |
|---|---|---|
| **common** | 3 | most visits: sparrows, robins, pigeons, crabs, hens, bees |
| **now and then** | 1 | a few times a case: the frog, the squirrel, the mouse, the gecko |
| **rare** | 0.25, and at most once every 3 minutes a board | a surprise: the fox, the seal, the owl, the bat, the spider, the snake, the beetle, the heron, the paper plane |

Scene animations run on their own: the loops (the washing line, the reeds, the swing, the clock,
the bunting, the umbrella, the palms) all the time, slowly and each out of step with the others;
the events (a leaf, a fish's leap, snow off a pine, the bell, the diving board, the paper plane,
music notes) every 15 to 60 s for the frequent ones and every 2 to 4 minutes for the rare ones.

### 2.4 Size and frames

Sizes in art pixels at **64 a square** (as asked); on today's art grid of 32 (BoardLife.md
section 2) they halve. The drawing canvas follows the pilot's drafts: the critter at its true size
at the foot of a canvas of one square (32 at the grid of 32, 64 at 64), a long one (fox, snake,
heron) on a canvas of one and a half squares.

## 3. The catalogue: each drawn once

### 3.1 Critters

E: exists as an AI draft in `assets/art/life/` (the bee to be redrawn with its middle stripe,
BoardLife.md section 8). PixelLab size: the `create_1_direction_object` canvas (32: 64
candidates a call; 48: 16 candidates a call; both 10 generations). Animations: one
`animate_image_pixminimax` call each (4 to 8 frames at 64 px or less = 1 generation). Facing both
ways by mirroring.

| Id | Critter | Size at 64 (w x h) | Path | Animations (frames) | PixelLab size | Places that use it |
|---|---|---|---|---|---|---|
| E | sparrow | 16 x 14 | flier | exists (sit, wings up, wings down) | | City, School, Train, Museum, Hotel, Cats' Farm, Paris, Rooftops, Victorian, Rome, Steam Train, and every place with a tree in the open (today's rule) |
| E | butterfly | 12 x 10 | flier | exists (2) | | every flowering plant in the open (today's rule) |
| E | bee | 10 x 8 | flier | exists (2); redraw with stripe | | flowering plants; Castle and Monastery hives |
| E | snail | 12 x 8 | crawler | exists (2) | | grass in the open, hard floors after rain (today's rule) |
| E | duck | object | float | drawn frames (dip) | | ponds (today's object) |
| C1 | mouse | 18 x 10 | floor runner | scurry (6), sniff (4) | 32 | Home, Farm, Train, Ship, Museum (Detective); Cabin, Workshop, Stable, Village, Grandma's, Snow Train (Christmas); Victorian, Monastery, Steam Train, Ocean Liner (History). **Never in Cats.** |
| C2 | kitchen beetle (the cockroach, Q1) | 10 x 8 | floor runner | scuttle (4) | 32 | Home's Kitchen; any kitchen or galley the owner adds it to |
| C3 | ladybird | 6 x 6 | flier (short hops) and crawler | crawl (4), open wings and hop (4) | 32 | Home, City, School, Hotel, Museum (Detective); Home, City, School, Flower Market, Apartment Building, Cat Cafe (Cats); Grand Hotel |
| C4 | ants | 2 x 2 each, a line of 5 to 7 | marchers | by code, no drawing | none | Camp (Detective); a picnic blanket in the open anywhere it is the owner's wish |
| C5 | spider (Q5) | 8 x 8 and its thread | wall clinger | legs wiggle while dangling (4) | 32 | Cats' Home (Garage), Apartment Building (Cellar); other attics and cellars if the owner likes it |
| C6 | gecko | 20 x 8 | wall clinger | dash (4), head bob (4) | 32 | Beach (both modes), Pyramid, Rome, Greece |
| C7 | crab | 14 x 10 | ground walker (sideways) | scuttle (4), claws wave (4) | 32 | Beach (both modes), Pirate Cove |
| C8 | seagull | 20 x 20 standing, 36 wide flying | flier and walker | fly (4), walk (4), look about (4) | 48 | Beach, Ship (both modes), Rooftops, Pirate Cove, Greece, Viking Farm, Ocean Liner |
| C9 | pigeon | 16 x 14 | walker and flier | walk (4), peck (4), take off (4) | 32 | City, School, Train, Park (both modes), Flower Market, Paris, Apartment Building, Rooftops, Village, Winter Town, Winter City, Snow Train, Rome, Victorian, Steam Train |
| C10 | squirrel (red in the snow) | 18 x 18 | ground walker | run (6), sit and nibble (4) | 48 | Forest, Camp, Park (both modes), Winter Town, Winter Park, Stone Age |
| C11 | frog | 12 x 10 | swimmer (bank) | croak (4), hop in (6) | 32 | Forest, Farm, Camp, Park (both modes), Flower Market, Castle, Pyramid, Stone Age, Monastery |
| C12 | fish (koi: recoloured) | 14 x 10 | swimmer (leap) | leap (6) | 32 | Beach, Camp, Park (Detective only); Castle, Pirate Cove, Greece, Stone Age, Viking Farm, Monastery (koi). **Never in Cats.** |
| C13 | dragonfly | 16 x 12 | flier over water | wings (4) | 32 | Forest, Farm, Camp, Hotel, Park (both modes), Flower Market, Stone Age, Grand Hotel |
| C14 | hedgehog | 16 x 12 | floor runner (slow) | trundle (4), sniff (4) | 32 | Home, Farm (both modes), Castle, Monastery |
| C15 | rabbit (snow hare: recoloured white) | 16 x 18 | ground walker (hops) | hop (6), ears twitch (4) | 48 | Farm (both modes), Stone Age; the hare: Cabin, Stable, Ski Slope, Frozen Lake, Winter Park |
| C16 | hen | 18 x 20 | ground walker | strut (4), peck (4) | 48 | Farm (both modes), Castle, Viking Farm |
| C17 | bat | 16 x 10 hanging | stayer | stretch and wrap (4) | 32 | Forest (Cave), Pirate Cove (Grotto), Stone Age (Cave) |
| C18 | owl | 16 x 20 | stayer | blink and turn the head (4) | 48 | Forest, Stable, Greece (Q8) |
| C19 | robin | 12 x 12 | flier (the sparrow's rules) | sit, hop (4), fly (4) | 32 | every Christmas place |
| C20 | fox | 28 x 18 | ground walker (one pass) | trot (6), sniff (4) | 48 | Stable, Ski Slope, Frozen Lake |
| C21 | seal | 20 x 16 | swimmer (ice hole) | pop up, look, sink (8) | 48 | Frozen Lake, Viking Farm |
| C22 | scarab (a live beetle, dark blue-green, rolling a ball of sand; Q7) | 10 x 8 and its ball | ground walker | push (4) | 32 | Pyramid |
| C23 | snake (Q6) | 28 x 8 | ground walker (one pass) | slither (6), tongue (4) | 48 | Pirate Cove (Jungle); the Jungle when it joins a pack |
| C24 | parrot | 20 x 20, 30 wide flying | flier and stayer | fly (4), head bob on the perch (4) | 48 | Pirate Cove |
| C25 | rat (Q10) | 20 x 10 | floor runner | scurry (6), sniff (4) | 32 | Castle, Rome, Pirate Cove, Viking Farm (History only) |
| C26 | heron (ibis: recoloured) | 20 x 32 | swimmer (wading) | dip the head (4), lift a foot (4) | 48 | Park (both modes); the ibis: Pyramid |

**26 new critters** (25 to draw; the ants are code; the snow hare, the koi and the ibis are
recolours of three of them), and the five existing.

### 3.2 Scene animations by code (no drawing, no generation)

| Id | What | How | Places |
|---|---|---|---|
| A1 | smoke and steam puffs (exists for chimneys, fireplaces in the open, the Sleigh Shed's stove) | extend to: the engine's nose (bigger, white), a bread oven's warm air (a shimmer of 2 pixels), the hut's and the longhouse's fire, the baths | Train, Snow Train, Steam Train, Paris, Rooftops, Rome, Stone Age, Viking Farm, Village |
| A2 | steam from a cup, a teapot, a kettle or a pot | three white 1 x 2 wisps rising 6 pixels from a top's or a stove's spout, 1.5 s, one every 2 s | every cafe, kitchen, galley and bar of every mode |
| A3 | sparks from a fire | 2 or 3 orange pixels rising 10 pixels and fading | Forest, Camp, Stone Age (campfire, hearth) |
| A4 | a leaf (or an apple, a straw, an olive leaf, a grain of sand) drifting down | a 3 x 2 sprite of 2 colours, swaying down from a crown for 2 s and lying a moment on the grass, then fading | every place with a tree in the open; Hay Loft; Pyramid's stone block |
| A5 | snow sliding off a pine or fir | a puff of 6 white pixels falling from a crown, a dusting on the floor fading over 2 s | every Christmas place with a pine in the open |
| A6 | the fir tree's lights twinkling | 4 to 6 light pixels of the drawing swapped between two colours at random (as the flame's palette swap) | every Christmas place with a fir tree |
| A7 | a drip | one pixel falling from a stalagmite's tip, a ring on the floor | Forest's Cave |
| A8 | dust in the window's light | 6 to 10 pale pixels drifting slowly inside the light shaft of a window (APP-UX-037) | Museum, School, Cats' Home, Cat Cafe, Monastery, Christmas School |
| A9 | bubbles | 2 or 3 round 3-pixel bubbles rising from the bathtub and popping | Home (both modes), Grandma's House |
| A10 | a splash ring | the wave's arc drawn as a ring that widens and fades, with a fish, a frog, a heron or a seal | every water critter |
| A11 | music notes | a 6 x 8 note (hand-drawn in the free pixel tools) floating up from a piano or music stand and fading | Hotel, Victorian, Grand Hotel |
| A12 | bees round a hive | two bee critters circling a beehive (the existing bee) | Castle, Monastery |
| A13 | an engine idling | a smoke puff (A1) and the vehicle's drawing shifted 1 device pixel now and then | City, Winter City (bus), Farm (tractor) |

### 3.3 Scene animations from frames

Made on the object's own drawing with `animate_image_pixminimax` (4 to 8 frames, 1 generation a
drawing; each way a kind is drawn in, lying across or standing, needs its own), played as the
drawn frames are today (`<name>_f1.png`...).

| Id | What | Drawings | Places |
|---|---|---|---|
| F1 | washing on a line swaying (owner's request) | washing line, across and down: 2 | Rooftops |
| F2 | a banner fluttering | banner: 1 (History, new) | Castle |
| F3 | a swing swaying | swing: 2 | Park (both modes), Winter Park |
| F4 | reeds swaying | reeds: 2 | Forest, Farm, Camp, Park, Flower Market, Frozen Lake, Winter Park, Stable, Pyramid |
| F5 | tent flaps stirring | tent: 2 | Camp |
| F6 | an umbrella's fringe fluttering | umbrella: 1 | Beach, Flower Market, Paris |
| F7 | a clock's hands (a pendulum where it shows one) | clock: 1, and the Victorian and Vintage ones: 1 | Train, Snow Train, Winter Town, Victorian, Steam Train |
| F9 | a ship's wheel jiggling | ship wheel: 1 | Ship (both modes), Pirate Cove, Ocean Liner |
| F10 | a cow's tail swishing | cow: 2 | Farm (both modes) |
| F11 | a pig's tail and ear twitching | pig: 1 | Farm (both modes) |
| F12 | a horse's tail and head nod | horse: 1 (History, new) | Castle, Victorian (the cab's horse) |
| F13 | a sheep chewing | sheep: 1 (History, new) | Viking Farm |
| F14 | the mammoth's trunk and tail | mammoth: 2 (History, new) | Stone Age |
| F15 | a washer's drum turning | washer: 1 | Apartment Building |
| F16 | a spinning top spinning (a new top, 32 x 32) | spinning top: 1 | Workshop |
| F17 | bunting or an awning fluttering | stall, flower stall, cart: 3 | Flower Market, Village, Winter Town, Rome |
| F18 | a paper plane gliding (a new 12-pixel sprite, its path by code) | paper plane: 1 (hand-drawn, free) | School (both), Christmas School |
| F19 | a spinning wheel or a loom's shuttle | spinning wheel, loom: 2 (History, new) | Castle, Greece, Viking Farm |
| F20 | a potter's wheel turning | 1 (History, new) | Greece |
| F21 | a millstone turning | 1 (History, new) | Rome |
| F22 | a bell swinging | 1 (History, new) | Monastery |
| F23 | a book's pages turning | book stand: 1 (History, new) | Monastery |
| F24 | a rocking horse rocking | 1 (History, new) | Victorian |
| F25 | a hammock swaying | hammock: 2 | Pirate Cove |
| F26 | a diving board springing | diving board: 2 | Hotel, Grand Hotel |
| F27 | newspapers fluttering at a kiosk | kiosk: 1 | Paris, Train, Steam Train |
| F28 | flower heads nodding | flower stall, flower bed: 2 | Flower Market |
| F30 | a fishing float bobbing at an ice hole or a jetty (a new 8-pixel float, bobbing by code as `floatKinds`) | float: 1 (hand-drawn, free) | Frozen Lake, Viking Farm |
| F33 | the cat tree's pom-pom swinging (a pom-pom, never a feather: the feather toy is a find) | cat tree: 2 | Cats' Home, Apartment Building, Cat Cafe |
| F35 | a cooking pot's lid bubbling | cooking pot: 1 (History, new) | Pirate Cove (and Castle, Viking Farm) |
| F37 | palm fronds swaying | palm: 1 | Beach (both modes), Pirate Cove, Pyramid |
| F38 | beach grass swaying | beach grass: 1 | Beach (both modes) |
| F39 | deckchair fabric fluttering | deckchair: 1 | Ship (both modes), Ocean Liner |
| F40 | a ribbon curling on the wrapping table | wrapping table: 1 | Workshop |

**34 scene animations from frames** (48 drawings, 46 of them made with PixelLab, the paper plane
and the float hand-drawn) and **13 by code**, and the ones that
exist (flames, fountains, the waterfall, the seesaw, the ski lift, the chocolate fountain, the
waves, the bob, smoke).

## 4. What it costs

PixelLab, prices from its help tool (2026-12-12): `create_1_direction_object` 10 generations a
call at 16 to 32 (64 candidates) and at 43 to 64 (16 candidates); `animate_image_pixminimax` 1
generation for 4 to 8 frames at up to 64 px.

| Part | Calls | Generations |
|---|---|---|
| the small critters (15) at 32, 4 candidates each | 1 | 10 |
| the larger critters (10) at 48, 4 candidates each, 4 a call | 3 | 30 |
| critter animations: 44, three tries each | 132 | 132 |
| the bee's redraw (stripe), and its animation | 2 | 11 |
| scene frames: 46 drawings, three tries each | 138 | 138 |
| recolours, the ants, the leaf, the note, the paper plane, the float, all of section 3.2 | | 0 (code and the free pixel tools) |
| **total, before review** | | **about 320** |
| **with one round of redraws after the owner's review** | | **about 450 to 500** |

That is about 5% of a month of Tier 3 (10,000 generations; docs/ArtSpecPixelLab.md section 11),
or a quarter of a month of Tier 1. The History scene frames (F2, F12 to F14, F19 to F24, F35:
13 drawings) wait for their objects and cost nothing until History is drawn.

**Code** (not designed here): `Critter` grows from four kinds to about thirty, each with its path
(section 2.1); `LifePlan` reads a pool per place and mode (a table beside the places, in the
view: the engine and the generator never see it, and no case changes); the drawn frames of a kind
already play (`drawnFrameAt`); the code animations of section 3.2 join the painter like the smoke.
No pack is regenerated: nothing here touches a case.

## 5. Questions for the owner

**Q1. The cockroach in the kitchens.**
- A. A small cartoon beetle: round brown shiny back, short legs, two curled antennae, scuttling
  along the wall's foot now and then (rare). Swapped for a mouse later if it reads as unpleasant.
- B. A mouse in the kitchens instead (never in Cats mode).
- C. No critter in a kitchen, galley or bakery: the food rooms stay clean.

**Q2. How often critters appear.**
- A. As today: three slots, a visit of 8 to 20 s, a pause of 10 to 30 s; rare ones once in 3
  minutes (proposed).
- B. Calmer: one critter at a time, one every 1 to 2 minutes.
- C. Livelier: four slots, shorter pauses.

**Q3. When a piece is placed on or beside a critter.**
- A. The critter leaves (dashes off, flies off, dives); nothing else (proposed).
- B. As A, and the person placed gives a small hop of 2 pixels, as if startled (no game effect).
- C. Critters keep a square away from every placed piece and never need to leave.

**Q4. A critter tapped.** A. Taps always go to the grid; a critter takes none (proposed: a tap
must never be lost). B. A tap on a critter's square places as usual, and the critter scurries
off (Q3).

**Q5. The spider.**
- A. A small cartoon spider dangling from the top wall in an attic, a cellar or a garage, rare.
- B. None (some players fear spiders).
- C. A moth fluttering at the window instead.

**Q6. The snake in the jungle.**
- A. A green cartoon snake slithering once across the Jungle (Pirate Cove), rare, two squares
  away from every head, never coiled.
- B. A lizard (the gecko) there instead.
- C. None.

**Q7. The Pyramid's scarab** (the scarab charm is one of Egypt's three artefacts, draft).
- A. A live dark blue-green beetle rolling a ball of sand: unlike the gold charm in colour and
  shape (proposed).
- B. No scarab critter; the gecko and the ibis carry the Pyramid.
- C. Keep the scarab critter and change the artefact.

**Q8. Greece's owl** (the owl coin is one of Greece's artefacts, draft). A. An owl on the olive
tree, rare. B. No owl in Greece. C. Change the artefact.

**Q9. Cats mode.**
- A. No mouse, rat, fish or cat critter in any Cats case, the shared places too (proposed).
- B. As A, and no bird either (a bird could read as the toy bird).
- C. As A, and the mouse critter allowed where the case's find is not the mouse.

**Q10. Rats.** A. A cute grey rat (pink ears, a long tail) only in History's barns, holds and
bakery, rare (proposed). B. Mice everywhere instead. C. Rats in Detective's barns and holds too.

**Q11. Rain.** A. Birds, insects, the crab, the gecko and the squirrel hide in a shower; the
frog, the snail, the duck and the hen stay (proposed). B. All critters ignore the weather.

**Q12. Size.** A. True to life against the people (a mouse about a third of a square).
B. One and a half times that, easier to see on a phone.

**Q13. How to begin.**
- A. A pilot first: one place a mode (the Park, the Rooftops with the washing line, the Cabin;
  the Pyramid with History), seen on the phone, then the rest (proposed).
- B. All at once.
- C. The scene animations first (most are code, free), the critters after.
