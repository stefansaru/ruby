# History: the twelve places, their rooms and layouts (DRAFT)

**Status: a draft for the owner, 2026-12-12. Nothing here is built.** It turns the owner's
History rulings of 2026-12-12 (TODO.md, "Owner 2026-12-12, on the historical places", rounds 1
to 4) into a room-by-room design, so that the owner can rule on it before any data, art or rule
is written.

*Why:* the owner, 2026-12-12, before building: "please analyze rooms, areas and layout concepts
for each". The earlier concept (`output/concepts/historical_places_2026-12-11.md`) sketched the
Castle, the Pyramid and Ancient Rome for Detective and Cats; History is now a mode of its own,
people only, with a cast per place and three artefacts per era, so every place is drawn up again
here.

Pictures (stand-ins, not art): `output/scratch/more55/castle_layout.png`, `pyramid_layout.png`,
`rome_layout.png`, each a one-grid 6 x 6 and 8 x 8 example.

## 0. What was ruled, and the rules every place keeps

**Ruled (2026-12-11 and 2026-12-12):** a fourth door, History, its own mode, case list, level
tabs and pack; people only; its story a **lost artefact** found by the one person alone in an area
with it; twelve places: the Castle, the Pyramid, Ancient Rome, Pirate Cove, Ancient Greece,
Victorian Street, Stone Age Village, Viking Farm, the Monastery, and the three Vintage places
moved from Detective (the Steam Train, the Ocean Liner, the Grand Hotel); **a cast of twelve per
place** with era names, the same in every language (144 heads); **three artefacts per era**
(nine eras); six levels of 200 cases; its own lessons; a book later; the door in old map /
parchment and bronze; an **era look instead of glasses** (Rome a laurel wreath, Egypt a broad
collar, the Middle Ages a flower crown); **period words for the grids** (Keep / Bailey, Domus /
Forum); no title words; weapons may be shown, never violence; mummies only as a closed painted
mummy case; no dinosaurs with people; no dark places (no dungeons, prisons or slavery; the
Pyramid lit by oil lamps, its chambers without windows, an amendment to GEN-087).

**The checks each place below was read against** (the code is right where this differs):

| Rule | Where | What it asks of a place |
|---|---|---|
| Objects only where they belong | GEN-029 | each area lists its own kinds |
| A named room shows its thing | GEN-048 | a `must` set where the name promises something |
| Three long kinds a room | room audit, 2026-12-03 | every area lists at least three kinds of two squares, three, or a corner |
| On and block | GEN-002 | a place has at least three kinds one can be on and three that block |
| No look-alike names | GEN-069 | no two kinds of one place where one name holds the other's words ("bed" / "flower bed", "log" / "log pile") |
| No area word in its own kinds | owner, 2026-12-11 (concept) | the Garden lists no "garden bench"; a "Boat Shed" no "boat" |
| One name, one meaning, one set of shapes | GEN-046 | a kind reused keeps its squares and its on/blocks everywhere |
| Windows indoors | GEN-087 | every room indoors with an outer wall has windows (the Pyramid's chambers excepted, as ruled) |
| A light where there is no window | GEN-088 | every room indoors lists one light kind (`lightKinds`) |
| Natural spaces | GEN-087, GEN-091 | a Cave or Grotto has no door and no window, keeps a light |
| Outdoors reaches the edge | GEN-054 | every area outdoors touches the grid's edge or another outdoor area that does |
| Water | GEN-055, GEN-096 | a room of water has four squares or more; no two waters side by side |
| A pier touches water | GEN-051 | a Jetty or a Harbour lies beside its water |
| Furniture groups | GEN-072 | a table, desk or sofa is laid with its partner only where the room lists one |
| Plans | GEN-089, GEN-090, GEN-091, GEN-094, GEN-100 | a place names its plan: `House` (rooms round a spine), the town variant (`band: false`, a street as the spine), a stream, or the station |
| Areas per grid | `drawScene` | a grid of n squares takes about sqrt(n) - 1 areas: 5 on a 6 x 6, 7 on an 8 x 8, 3 on each 4 x 4 of a two-grid case (Hard) |

**Key.** Kinds: **N** a new kind (new name, new drawing); **S** new to the game but shared by
two or more History places (named once, drawn per era); **R** an existing kind, redrawn in the
era's folder where today's drawing looks modern; **=** an existing kind whose drawing fits as it
is (to check by eye). Squares: 1, 2 (a line), 3 (a line), L (three round a corner). "on" = a
person can be on it; "blk" = it blocks. The must kinds are in **bold**. "Long" counts the kinds of
two squares or more and the corners an area lists. Floors are those of `assets/art/floors/` unless
marked NEW. Border classes are those of `docs/drafts/Borders.md` section 2 unless marked NEW.

**New floors** (R5 of Borders.md: no big square tiles; `tile` and `stone` stay out of rooms
indoors until redrawn small): **flagstones** (small irregular grey flags: the Castle, the
Monastery), **sandstone** (small warm sandstone flags: the Pyramid), **mosaic** (small tesserae
with a border: Rome, Greece), **earth** (packed earth with a little straw: the Stone Age Hut, the
Viking Longhouse and Barn).

**New border classes:** **SANDSTONE** (painted sandstone blocks with a band of pictures: the
Pyramid's chambers), **VILLA** (warm plaster with a red dado: Rome's and Greece's rooms),
**TURF** (timber posts and turf: the Viking Longhouse), **HIDE** (poles and hides: the Stone Age
Hut), **ARCADE** (a half-open area's low edge drawn as a row of short columns: Rome's Atrium, the
Monastery's Cloister). The Castle and the Monastery use **STONE** with a medieval drawing (big
grey blocks, a narrow window), or a class of their own (Q14).

**Lessons and the mode.** Not designed here: History's own lessons and its door art come after
the owner rules on the places.

---

## 1. The Castle (Medieval, c. 1250)

**Idea.** A castle on a feast day: the hall laid for dinner, the kitchen busy, horses in the
stables, bees in the orchard, a moat with plank bridges. No dungeon, no siege.

**Grids:** **Keep** (Great Hall, Kitchen, Bedroom, Tower) and **Bailey** (Courtyard, Stables,
Orchard, Moat). **Plan:** `House(spine: 'Courtyard', band: false, spineWidth: 2, stream: 'Moat')`,
the Farm's plan: the Courtyard the spine; on the Keep grid of a two-grid case, with no spine, the
rooms lie in two strips with a tree of doors (GEN-090 as amended); the Moat a stream one square
wide with two plank bridges (GEN-094).

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Great Hall | in | flagstones NEW | STONE | **long table**, **throne**, long bench, long rug, banner, armour stand, fireplace (light) | 3 |
| Kitchen | in | flagstones NEW | STONE | **bread oven**, **cooking pot**, work table, long bench, log pile, larder shelves, barrel, fireplace (light) | 4 |
| Bedroom | in | wood | STONE | **bed**, window seat, long rug, wardrobe, trunk, spinning wheel, candle (light) | 4 |
| Tower | in | wood | STONE | **steps**, bookcase, loom, window seat, trunk, candle (light) | 4 |
| Courtyard (spine) | half-open | cobble | YARD | well, cart, wagon, trough, hay bale, log pile, banner, long bench | 4 |
| Stables | in | straw | PLANK | **horse**, hay bale, haystack, trough, wagon, cart, lantern (light) | 3 |
| Orchard | out | meadow | MEADOW | **apple tree**, beehive, hedge, long bench, ladder, wagon | 4 |
| Moat (stream) | water | water | WATER | **plank bridge** | (stream) |

Beside each other: the four rooms of the Keep share inner stone walls; the Courtyard touches every
room of its grid; the Stables open onto the Courtyard; the Orchard lies at a row's end; the Moat
runs edge to edge between the Courtyard and the outer areas.

**Sketches** (letters: G Great Hall, K Kitchen, B Bedroom, T Tower, C Courtyard, S Stables,
O Orchard, ~ Moat with = its plank bridges):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas + the Moat)
G G G K K K                    T T G G G B B B
G G G K K K                    T T G G G B B B
C C C C C C                    T T G G G K K K
S S S O O O                    C C C C C C C C
S S S O O O                    C C C C C C C C
S S S O O O                    ~ = ~ ~ ~ ~ = ~
                               S S S O O O O O
                               S S S O O O O O

Two grids, 4 x 4 each (Hard):  Keep        Bailey
                               G G K K     C C C C
                               G G K K     S S O O
                               G G B B     S S O O
                               G G B B     S S O O
```

**Kinds (35):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| throne | 1 | on | S (Pyramid) | a carved wooden chair with a red cushion |
| banner | 1 | blk | N | a flag on a pole in a stand: colours and a lion or a flower |
| armour stand | 1 | blk | N | an empty polished suit on a stand, hands empty |
| spinning wheel | 1 | blk | N | |
| loom | 2 | blk | S (Greece, Vikings) | an upright loom with a half-woven cloth |
| cooking pot | 1 | blk | S (Pirates, Vikings) | a big pot on three legs over embers ("cauldron" reads witchy) |
| horse | 1 | blk | S (Rome) | a calm brown horse, saddled, side on; an animal |
| beehive | 1 | blk | S (Greece, Monastery) | a straw skep on a stand |
| long table, long bench, long rug, bed, wardrobe, bookcase, window seat, wagon, ladder, work table, larder shelves | 2-3 | as today | R | oak and woven wool; the bed a four-poster; the window seat a stone sill with cushions (GEN-080 keeps its window) |
| trunk, cart, lantern | 1 | blk | R | an iron-banded chest; a wooden handcart; the lantern an iron lantern on a stand (today's is a lamp post) |
| fireplace, candle, bread oven, barrel, well, hay bale, haystack, trough, log pile, steps, apple tree, hedge, plank bridge | | as today | = | timeless drawings; the fireplace and the oven to check |

**Checks.** On: throne, long bench, long rug, bed, window seat, steps, wagon, hay bale, haystack,
plank bridge (10); blocks: 25. GEN-069: no bare "bed" pair (the flower bed is left out), "hay
bale" and "haystack" share no word, "long table" and "work table" hold neither the other. No area
word in its kinds ("Bedroom" and "bed" are one word and a word, as at Home). Windows on every
room's outer walls; a light listed in every room indoors. 35 kinds: past 36 the codes go to
capitals, as five places already do.

**Artefacts (Medieval, shared with the Monastery):** golden goblet, royal seal (a red wax seal on
a ribbon), jewelled brooch.

**Cast (6 women, 6 men):**

| Name | Look |
|---|---|
| Alys (she) | 20s, long copper braids, green dress with a white linen collar |
| Bertram (he) | 50s, grey beard, bald crown, brown wool tunic |
| Clarice (she) | 30s, black hair in coiled side buns, blue gown with a gold-trimmed neckline |
| Edith (she) | 70s, white hair in one long plait, brown shawl |
| Felix (he) | 20s, fair curls, red-and-yellow herald's tabard |
| Gwen (she) | 20s, fair hair to the shoulders, freckles, grey dress with an apron bib |
| Hal (he) | 30s, short brown hair, stubble, leather jerkin (the stable master) |
| Isabel (she) | 40s, auburn crown braid, purple velvet gown (the lady of the castle, not a queen) |
| Lambert (he) | 60s, white moustache, round cheeks, cook's white smock |
| Mabel (she) | 50s, grey-streaked brown hair, rosy cheeks, mustard wool dress |
| Osric (he) | 40s, black hair to the jaw, trimmed beard, dark green cloak collar |
| Piers (he) | 20s, ginger bowl cut, blue tunic with a lute strap across it (a minstrel) |

**Sensitivity.** Low. The armour stand is empty and the banner shows no arms; no dungeon, no
siege, no knights fighting. The lady of the castle is nobody real.

---

## 2. The Pyramid (Ancient Egypt, c. 1350 BC)

**Idea.** A pyramid being finished and painted: lamp-lit chambers inside, a building site, the
desert with a sphinx and an obelisk, and the river with its reeds. Paid crews build it (as
historians say today), painters decorate it.

**Grids:** **Chambers** (Passage, Pharaoh's Room, Treasure Room, Painters' Room) and
**Riverside** (Riverbank, River, Building Site, Desert). **Plan:**
`House(spine: 'Passage', band: false, stream: 'River')`. **The ruled amendment to GEN-087:** the
four chambers have no window, wherever their walls lie, and each keeps an oil lamp (GEN-088).
Proposed as a set keyed by place (the Pyramid's chambers), not by room name, so that no
"Passage" of another place loses its windows (Q3).

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Passage (spine) | in, no window | sandstone NEW | SANDSTONE NEW | steps, stone block, long bench, statue, pillar, vase, oil lamp (light) | 3 |
| Pharaoh's Room | in, no window | sandstone NEW | SANDSTONE NEW | **mummy case**, throne, long rug, steps, stone block, trunk, statue, vase, oil lamp (light) | 4 |
| Treasure Room | in, no window | sandstone NEW | SANDSTONE NEW | **trunk**, chariot, stone block, steps, clay jar, vase, statue, oil lamp (light) | 3 |
| Painters' Room | in, no window | sandstone NEW | SANDSTONE NEW | **paint pot**, ladder, work table, stone block, clay jar, mat, oil lamp (light) | 3 |
| Riverbank | out | grass | GRASS | palm, reeds, trough, drying rack, duck, basket, clay jar | 3 |
| River (stream) | water | water | WATER | **plank bridge** | (stream) |
| Building Site | out | sand | SAND | **stone block**, ladder, big rock, sledge, basket | 3 |
| Desert | out | sand | SAND | **sphinx**, **obelisk**, big rock, stone block, palm, dune | 3 |

Beside each other: the chambers off the Passage (one square wide, it touches each); the Building
Site and the Desert outside the chambers' walls; the River edge to edge between them and the
Riverbank. The Building Site and the Desert are both sand: a same-ground pair (Borders Q3) that
needs its marker (a low line of stones) or a different shade.

**Sketches** (R Pharaoh's Room, T Treasure Room, W Painters' Room, P Passage, B Building Site,
D Desert, N Riverbank, ~ River, = plank bridge):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas + the River)
R R R T T T                    R R R T T T W W
R R R T T T                    R R R T T T W W
P P P P P P                    R R R T T T W W
B B B D D D                    P P P P P P P P
B B B D D D                    B B B B D D D D
B B B D D D                    B B B B D D D D
                               ~ = ~ ~ ~ = ~ ~
                               N N N N N N N N

Two grids, 4 x 4 each:         Chambers    Riverside
                               R R T T     D D B B
                               R R T T     D D B B
                               R R T T     N N N N
                               P P P P     N N N N
```

(On a 4 x 4 there is no spine, GEN-090: the Passage is laid as a room. The stream is laid only on
a grid large enough, so a 4 x 4 Riverside has no River.)

**Kinds (29):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| mummy case | 2 | blk | N | lying, closed, gold and blue, a calm face; never open, no wrappings, only in the Pharaoh's Room |
| sphinx | 2 | blk | N | a lying lion with a calm human face |
| obelisk | 1 | blk | S (Rome) | |
| stone block | 2 | on | N | a cut sandstone block, as hauled on the site |
| oil lamp | 1 | blk | S (Rome, Greece) | a light kind: joins `lightKinds` |
| clay jar | 1 | blk | S (Rome, Greece) | a tall two-handled jar ("amphora" is the exact word, but hard) |
| chariot | 2 | on, vehicle | S (Rome) | gilded, no horse; said "in" (GEN-078) |
| throne | 1 | on | S | the Castle's kind, drawn gilded |
| statue, pillar, vase, trunk, mat, long rug, long bench, work table, sledge, basket, drying rack, ladder | | as today | R | a seated scribe; a lotus column; a painted vase; a painted chest; a reed mat; reed matting; a stone bench; a low bench; a wooden sledge for stones; a reed basket; a rack of drying fish |
| steps, paint pot, plank bridge, palm, reeds, trough, duck, big rock, dune | | as today | = | |

**Checks.** On: stone block, chariot, throne, steps, long rug, long bench, mat, sledge, plank
bridge (9); blocks: 20. GEN-069: "stone block" and "big rock" share no word; no bare "jar",
"lamp" or "block". No area word in its kinds ("Treasure Room" lists no "treasure chest"). The camel
of the 2026-12-11 concept is left out (camels came late to Egypt). The `skeleton` is never
listed. Light: an oil lamp in every chamber, always laid (no window).

**Artefacts (Egypt):** scarab charm, golden bracelet, cat figurine.

**Cast:**

| Name | Look |
|---|---|
| Ani (he) | 40s, shaved head, eyes lined with kohl, white linen, a reed pen behind the ear (a scribe) |
| Bek (he) | 50s, short grey hair, broad face, plain linen (the master mason) |
| Dedi (he) | 20s, short black curls, linen strap over a bare shoulder (a builder) |
| Henut (she) | 30s, long black braided wig with gold beads, white linen dress |
| Iset (she) | 20s, straight black bob with a fringe, blue bead earrings |
| Kha (he) | 60s, bald, white stubble, linen shawl (a painter) |
| Meret (she) | 50s, grey-streaked braids, warm smile, ochre dress |
| Nebi (he) | 30s, black hair to the ears, clean-shaven, gold armband at the shoulder |
| Paneb (he) | 70s, white fringe, deep wrinkles, linen robe |
| Rai (she) | 70s, white hair in one long plait, kind eyes, beige linen |
| Sitra (she) | 40s, black wig with a lotus flower behind the ear, green dress |
| Tia (she) | 20s, many small black braids, red linen dress |

**Sensitivity.** Medium. The mummy case is closed, painted and calm, as in a museum, in one room
only; no wrapped mummy, no curse, no skeleton. Builders are paid crews, never slaves. The chambers
are lit (oil lamps, and the board's lamp light, APP-UX-037), never dark. No pharaoh by name, no
gods drawn. Real Egyptian names, none of a famous person.

---

## 3. Ancient Rome (c. AD 70)

**Idea.** A Roman town on a race day: a house round its atrium, the baths, the bakery, the forum,
and a chariot race track with its obelisk (the Circus Maximus had one). No arena, no gladiators.

**Grids:** **Domus** (Atrium, Dining Room, Bedroom, Garden) and **Forum** (Street, Forum, Baths,
Bakery, Race Track; the Forum names its grid). **Plan:** the town's
`House(spine: 'Street', band: false, spineWidth: 2)`: every building opens onto the Street
(GEN-091 as amended); the Forum, the Garden and the Race Track as rectangles at the ends of the
rows, reaching the edge (GEN-054). On the Domus grid of a two-grid case, with no street, the house
rooms lie in strips with a tree of doors, one door to the Garden (GEN-091, "a town grid with no
street"). *Seen in the 8 x 8:* in a one-grid case the town rule makes the Dining Room a building
of its own with its own street door; a real domus would open its rooms onto the Atrium. Accepted
as a storybook street, or an Atrium spine on the Domus grid (Q4).

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Atrium | half-open | mosaic NEW | ARCADE NEW | **fountain**, long bench, planter, long rug, statue, clay jar | 3 |
| Dining Room | in | mosaic NEW | VILLA NEW | **couch**, corner bench, long rug, small table, stool, oil lamp (light) | 3 |
| Bedroom | in | mosaic NEW | VILLA NEW | **bed**, wardrobe, long rug, trunk, small table, oil lamp (light) | 3 |
| Garden | out | grass | GRASS | olive tree, grape vine, hedge, long bench, planter, statue, fountain | 4 |
| Street (spine) | out | cobble | STREET | stepping stones, long bench, planter, fountain, cart | 3 |
| Forum | half-open | stone | SQUARE | **statue**, steps, long bench, planter, pillar, stall, fountain | 3 |
| Baths | in | mosaic NEW | VILLA NEW | **plunge pool**, long bench, steps, pillar, statue, towel, oil lamp (light) | 3 |
| Bakery | in | stone (redrawn small) | VILLA NEW | **bread oven**, **millstone**, work table, larder shelves, long bench, clay jar, basket, stool, oil lamp (light) | 3 |
| Race Track | out | sand | SAND | **chariot**, horse, obelisk, barrier, trough | 3 |

**Sketches** (A Atrium, D Dining Room, B Bedroom, G Garden, S Street, F Forum, H Baths,
K Bakery, R Race Track):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
H H H K K K                    H H H K K K F F
H H H K K K                    H H H K K K F F
S S S S S S                    H H H K K K F F
D D D D F F                    S S S S S S S S
D D D D F F                    S S S S S S S S
D D D D F F                    G G D D D D R R
                               G G D D D D R R
                               G G D D D D R R

Two grids, 4 x 4 each:         Domus       Forum
                               A A D D     F F R R
                               A A D D     F F R R
                               B B D D     H H K K
                               B B D D     H H K K
```

**Kinds (34):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| couch | 2 | on | S (Greece) | a dining couch with cushions: Romans ate lying down. Not "dining couch": the area is the Dining Room |
| stepping stones | 3 | on | S (Stone Age) | Pompeii's street crossing; plural, as `steps` and `reeds` |
| grape vine | 2 | blk | S (Greece) | on a trellis |
| olive tree | 1 | blk | S (Greece) | the bare `tree` stays out (GEN-069) |
| millstone | 1 | blk | N | the hourglass mill of Pompeii |
| plunge pool | 2 | blk | N | a small sunken bath with steps; it holds water |
| chariot, horse, obelisk, oil lamp, clay jar | | | S | Rome's own drawings of the shared kinds; the chariot with no horse hitched |
| fountain, statue, pillar, stall, cart, stool, small table, towel, basket, bread oven, trunk | 1 | as today | R | a lion-head fountain; marble; a market stall with an awning; a wooden cart |
| long bench, long rug, bed, wardrobe, work table, larder shelves, planter, barrier, corner bench, steps, trough, hedge | | as today | R / = | marble benches; the corner bench as couches round a corner; jars on shelves; a stone trough planter; a wooden rail; the shared steps, trough and hedge as they are |

**Checks.** On: couch, corner bench, long rug, bed, long bench, stepping stones, steps, stool,
towel, chariot (10); blocks: 24. GEN-069: no "bed" pair (no flower bed), "olive tree" with no
"tree", "small table" and "work table" hold neither the other, "plunge pool" with no "pool".
No area word in its kinds: "Dining Room" with "couch", not "dining couch"; "Bakery" lists no
"baker's" kind. GEN-072: the small table is laid with a stool where the room lists one.

**Artefacts (Rome):** signet ring, wax tablet, bronze mirror. (The laurel wreath of the concept is
now the era look on the heads, so it cannot also be the find.)

**Cast:**

| Name | Look |
|---|---|
| Aulus (he) | 50s, short grey hair combed forward, clean-shaven, white toga at the shoulder |
| Bassus (he) | 40s, stocky, black curly beard, brown tunic (the baker) |
| Cassia (she) | 30s, dark hair in a braided bun, pale blue dress |
| Decimus (he) | 20s, short brown hair, freckles, red tunic (a charioteer's colour) |
| Flavia (she) | 20s, honey curls piled high, yellow dress |
| Gaius (he) | 70s, bald with a white fringe, wrinkles, white toga |
| Lucia (she) | 60s, grey hair in a low bun, olive-green shawl |
| Marcella (she) | 40s, black hair with curls at the brow, wine-red dress |
| Paula (she) | 70s, white plait round the head, brown shawl |
| Rufus (he) | 30s, red hair, short red beard, blue tunic (the bath keeper) |
| Sabina (she) | 20s, long black hair tied back, pearl earrings, white dress |
| Tiro (he) | 50s, black-and-grey hair, a stylus behind the ear, green tunic (a scribe) |

**Sensitivity.** Low. No arena, no gladiators, no slaves: the bath keeper, the baker and the scribe
are working people. No emperor by name.

---

## 4. Pirate Cove (storybook, c. 1700)

**Idea.** A pirate ship anchored in a cove of a palm island: a treasure hunt, a parrot, a lagoon
and a jetty. Treasure and maps, never fights.

**Grids:** **Ship** (Deck, Captain's Cabin, Galley, Hold) and **Island** (Beach, Jungle, Lagoon,
Jetty, Grotto). **Plan:** the Ship's `House(spine: 'Deck', band: false, spineWidth: 2)`; on the
Island grid, with no deck, the areas lie in strips. *A point to rule (Q2):* a one-grid case takes
its areas from both grids, so a Jungle can lie beside the Deck: read as the ship moored in the
cove.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Deck (spine) | half-open | deck | DECK | barrel, crate, deck hatch, anchor winch, long bench, cargo net, ship wheel | 2 + 1 (see note) |
| Captain's Cabin | in | wood | SHIP (wood panelling) | **map table**, window seat, long rug, bookcase, treasure chest, parrot perch, lantern (light) | 4 |
| Galley | in | wood | SHIP | **cooking pot**, **corner counter**, long table, long bench, barrel, stool, lantern (light) | 3 |
| Hold | in | wood | SHIP | **barrel**, **crate**, cargo net, trunk stack, hammock, lantern (light) | 3 |
| Beach | out | sand | SAND | palm, big rock, beach grass, fallen tree, campfire, small rock | 3 |
| Jungle | out | forest | FOREST | **palm**, bamboo, fallen tree, big rock, hammock, parrot perch | 4 |
| Lagoon | water | water | WATER | boat, raft, footbridge, small rock | 3 |
| Jetty | half-open | deck | DECK | barrel, crate, long bench, cargo net, trunk stack | 3 |
| Grotto | in, natural | rock | CAVE | **treasure chest**, stalagmites, big rock, trunk stack, barrel, lantern (light) | 3 |

*Note on the Deck:* cargo net, long bench (two long kinds) and the hatch, winch, wheel and barrels
(one square). A third long kind is wanted: the **cannon** (2, blocks; shown, never fired) if the
owner allows it (Q7), else the **lifeboat** (2, on; today's Ship has it), but a "lifeboat" beside
the Lagoon's "boat" is a near pair to avoid, so a **rowing boat** would not do either.

Beside each other: the cabins and the Hold off the Deck; the Jetty beside the Lagoon (GEN-051);
the Grotto, a natural space, has no door and no window and keeps its lantern (GEN-087, GEN-088).

**Sketches** (D Deck, C Captain's Cabin, G Galley, H Hold, B Beach, J Jungle, L Lagoon, T Jetty,
R Grotto):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
C C C H H H                    C C C G G H H H
C C C H H H                    C C C G G H H H
D D D D D D                    C C C G G H H H
B B B B L L                    D D D D D D D D
B B B B L L                    D D D D D D D D
B B B B L L                    T T T L L L L L
                               B B B L L L L L
                               B B B L L L L L

Two grids, 4 x 4 each:         Ship        Island
                               C C H H     J J L L
                               C C H H     J J L L
                               D D D D     B B L L
                               D D D D     B B B B
```

**Kinds (31, 32 with the cannon):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| map table | 2 | blk | N | a chart table with a rolled map and dividers |
| treasure chest | 1 | blk | N | closed, a gold coin peeping out; not "trunk", which the place does not list |
| parrot perch | 1 | blk | N | a wooden perch with a friendly green parrot |
| cannon | 2 | blk | N, optional | on its carriage, no smoke, no ball flying (Q7) |
| cooking pot | 1 | blk | S | the Castle's kind, drawn as a ship's pot |
| corner counter | L | blk | R | wooden, no hob or sink tap |
| barrel, crate, deck hatch, anchor winch, ship wheel, long bench, cargo net, trunk stack, long table, window seat, long rug, bookcase, stool | | as today | = / R | the Vintage barrels and crates fit; the rest redrawn in old wood where today's look modern |
| hammock, palm, bamboo, fallen tree, big rock, small rock, beach grass, campfire, stalagmites, boat, raft, footbridge, lantern | | as today | = | the lantern as a ship's hanging lantern |

**Checks.** On: deck hatch, long bench, window seat, long rug, hammock, fallen tree, boat, raft,
footbridge, stool (10); blocks: 21. GEN-069: "boat" alone (no lifeboat, no rowing boat), "map
table" and "long table" hold neither the other, "big rock" and "small rock" neither. "Jungle", not
"Palm Grove", so the area shares no word with the palm.

**Artefacts (Pirates):** treasure map, spyglass, compass.

**Cast:**

| Name | Look |
|---|---|
| Bess (she) | 40s, wild brown curls, sun freckles, red coat collar (the captain) |
| Coral (she) | 20s, long black braids with beads, striped shirt |
| Ezra (he) | 60s, white beard, weathered tan, blue coat with brass buttons (the navigator) |
| Finn (he) | 20s, messy blond hair, freckles, striped shirt |
| Gideon (he) | 50s, black beard streaked grey, broad grin, green waistcoat |
| Ivy (she) | 30s, red ponytail, white shirt with an open collar |
| Jonah (he) | 30s, short dark curls, one gold earring, brown leather vest |
| Nell (she) | 60s, grey bun, rosy cheeks, cook's apron |
| Pearl (she) | 20s, platinum bob, blue coat collar (the lookout) |
| Rafe (he) | 40s, long black hair tied back, thin moustache, purple coat |
| Sally (she) | 50s, sandy hair in two plaits, weathered smile, grey jacket |
| Toby (he) | 70s, bald, bushy white eyebrows, patched brown jacket |

**Sensitivity.** Low, storybook. No plank, no fights, no cutlasses drawn as weapons, no real pirate
(no Blackbeard, Bonny, Read, Kidd). The cannon and a skull flag are the owner's to rule (Q7).

---

## 5. Ancient Greece (Athens, c. 400 BC)

**Idea.** A Greek town by the sea: the agora's market, a potter at his wheel, the open-air theatre,
a running track, an olive grove and a harbour.

**Grids:** **Agora** (Agora, Pottery, House, Theatre; the Agora names its grid) and **Harbour**
(Harbour, Sea, Grove, Running Track; the Harbour names its grid). **Plan:**
`House(spine: 'Agora', band: false, spineWidth: 2)`, the town plan round a square: every building
opens onto the Agora. The Sea is a room of water at a row's end (GEN-055: four squares or more;
it touches the edge).

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Agora (spine) | half-open | stone | SQUARE | **stall**, long bench, planter, steps, statue, fountain, clay jar | 3 |
| Pottery | in | earth NEW | VILLA NEW | **potter's wheel**, kiln, work table, larder shelves, long bench, clay jar, vase, oil lamp (light) | 3 |
| House | in | mosaic NEW | VILLA NEW | couch, loom, bed, long rug, small table, clay jar, oil lamp (light) | 4 |
| Theatre | out | stone | SQUARE | **steps**, **stage**, long bench, statue | 3 |
| Harbour | half-open | deck | DECK | crate, clay jar, cargo net, long bench, drying rack | 3 |
| Sea | water | water | WATER | boat, raft, big rock | 3 |
| Grove | out | meadow | MEADOW | **olive tree**, grape vine, beehive, hedge, long bench, ladder, basket | 4 |
| Running Track | out | sand | SAND | barrier, long bench, steps, statue, trough | 4 |

"Grove", not "Olive Grove", so the area shares no word with the olive tree. The Theatre and the
Agora are both stone outdoors: a same-ground pair (Borders Q3).

**Sketches** (A Agora, P Pottery, H House, T Theatre, J Harbour, S Sea, G Grove, R Running Track):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
P P P H H H                    P P P H H H T T
P P P H H H                    P P P H H H T T
A A A A A A                    P P P H H H T T
T T T T G G                    A A A A A A A A
T T T T G G                    A A A A A A A A
T T T T G G                    G G G J J S S S
                               G G G J J S S S
                               G G G J J S S S

Two grids, 4 x 4 each:         Agora       Harbour
                               P P T T     G G S S
                               P P T T     G G S S
                               A A A A     J J S S
                               A A A A     J J J J
```

**Kinds (33):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| potter's wheel | 1 | blk | N | a kick wheel with a pot half made |
| kiln | 1 | blk | N | a domed clay kiln, a warm glow at its mouth (not a light kind) |
| stage | 3 | on | N | a low wooden platform, three squares in a line |
| couch, loom, grape vine, olive tree, beehive, clay jar, oil lamp | | | S | Greece's own drawings of the shared kinds, or Rome's where alike (Q5) |
| stall, statue, fountain, vase, small table, crate, basket | 1 | as today | R | painted black-figure vase; a market stall with an awning |
| long bench, planter, steps, work table, larder shelves, bed, long rug, cargo net, drying rack, barrier, boat, raft, hedge, ladder, trough, big rock | | as today | R / = | stone seats; a Greek boat with an eye on the bow |

**Checks.** On: long bench, steps, stage, couch, bed, long rug, boat, raft (8); blocks: 25.
GEN-069: "olive tree" alone, "small table" and "work table" neither, "big rock" alone. The "owl
statue" of the concept would pair with "statue": left out; the owl is on the find (the owl coin).

**Artefacts (Greece):** owl coin, lyre, theatre mask.

**Cast:**

| Name | Look |
|---|---|
| Alexis (he) | 20s, curly black hair, short beard, white tunic pinned at one shoulder (a runner) |
| Bion (he) | 70s, white curly beard, bald crown, grey cloak |
| Chloe (she) | 20s, auburn hair in a bun tied with a ribbon, pale green dress |
| Daphne (she) | 30s, black braid over one shoulder, saffron dress |
| Ione (she) | 60s, grey hair in a low knot, blue cloak over the shoulders |
| Kosmas (he) | 40s, brown curly hair and beard, a clay smudge on one cheek (the potter) |
| Leon (he) | 30s, short black curls, red cloak pinned at the neck (a sailor) |
| Melita (she) | 40s, dark curls tied with a ribbon, rose dress |
| Nikon (he) | 50s, grey-streaked beard, kind eyes, brown cloak (a fisherman) |
| Stephanos (he) | 20s, fair wavy hair, clean-shaven, blue tunic (a musician) |
| Thea (she) | 70s, white hair in a bun, dark green shawl |
| Zoe (she) | 20s, long black hair, gold earrings, white dress with a key-pattern border |

**Sensitivity.** Low. No temple rites, no gods drawn, no battles. No philosopher or hero by name
(no Socrates, Helen, Penelope).

---

## 6. Victorian Street (a town in the 1880s)

**Idea.** A snug high street in the age of gas lamps and hansom cabs: a bakery, a toy shop, a tea
room, a parlour, a park with a bandstand and a river with rowing boats.

**Grids:** **High Street** (Street, Bakery, Toy Shop, Tea Room) and **Park** (Park, Bandstand,
River, Parlour; the Park names its grid). **Plan:** the town's
`House(spine: 'Street', band: false, spineWidth: 2)`, as the City.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Street (spine) | out | cobble | STREET | hansom cab, park bench, fence, street lamp, postbox, bicycle, flower stall | 3 |
| Bakery | in | wood | BRICK | **bread oven**, **bread rack**, sales counter, pastry case, larder shelves, stool, floor lamp (light) | 3 |
| Toy Shop | in | wood | BRICK | **rocking horse**, **doll's house**, display case, sales counter, work table, long rug, floor lamp (light) | 4 |
| Tea Room | in | carpet | BRICK | **cake stand**, small table, stool, two-seat sofa, long sofa, piano, serving trolley, floor lamp (light) | 3 |
| Parlour | in | carpet | HOUSE | **fireplace**, armchair, two-seat sofa, round rug, piano, bookcase, long rug, clock | 4 |
| Park | out | grass | GRASS | park bench, flower bed, hedge, tree, fountain, duck | 3 |
| Bandstand | half-open | wood | DECK (railing) | **music stand**, long bench, park bench, piano, drum kit | 3 |
| River | water | water | WATER | boat, footbridge, reeds, duck | 3 |

The Toy Shop lists no kind with "toy" in its name (no "toy shelf", "toy counter"), the Tea Room
none with "tea".

**Sketches** (S Street, B Bakery, T Toy Shop, E Tea Room, P Parlour, K Park, D Bandstand,
R River):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
B B B T T T                    B B B T T T E E
B B B T T T                    B B B T T T E E
S S S S S S                    B B B T T T E E
E E E E K K                    S S S S S S S S
E E E E K K                    S S S S S S S S
E E E E K K                    P P P K K K R R
                               P P P K K K R R
                               P P P K K K R R

Two grids, 4 x 4 each:         High Street  Park
                               B B T T      K K K R
                               B B T T      K K K R
                               S S S S      D D K R
                               S S S S      D D K R
```

**Kinds (41; past 36 the codes go to capitals, as five places already do):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| hansom cab | 2 | on, vehicle | N | a two-wheeled cab with its horse drawn as part of it; said "in" |
| rocking horse | 1 | on | N | dappled, on bows |
| doll's house | 1 | blk | N | a small painted house on a stand |
| music stand | 1 | blk | N | an iron stand with sheet music |
| street lamp, postbox, bicycle, flower stall, bread rack, cake stand, serving trolley, armchair, clock, round rug, floor lamp, stool, small table, drum kit | 1 | as today | R | a gas lamp; a red pillar box; a penny-farthing; a grandfather clock; a brass standard lamp; a bass drum and cymbal for the band |
| park bench, fence, sales counter, pastry case, larder shelves, display case, work table, two-seat sofa, long sofa, piano, bookcase, long rug, long bench, boat, footbridge | | as today | R / = | iron railings; mahogany and velvet |
| bread oven, fireplace, flower bed, hedge, tree, fountain, duck, reeds | | as today | = | |

**Checks.** On: hansom cab, park bench, rocking horse, armchair, two-seat sofa, long sofa, round
rug, long rug, long bench, boat, footbridge, stool (12); blocks: 29. GEN-069: "park bench" and
"long bench" neither, "display case" and "pastry case" neither, "floor lamp" and "street lamp"
neither, "flower bed" with no "bed", "tree" with no other tree. GEN-072: the sofas with a round
rug or an armchair where listed.

**Artefacts (Victorian):** pocket watch, music box, locket.

**Cast:**

| Name | Look |
|---|---|
| Archie (he) | 20s, side-parted brown hair, freckles, cab driver's coat collar |
| Beatrice (she) | 40s, auburn hair in a high bun, high lace collar, burgundy dress |
| Clara (she) | 20s, blonde ringlets, blue dress with a white collar (a shop assistant) |
| Dora (she) | 70s, white bun, kind smile, dark shawl |
| Ernest (he) | 60s, white side whiskers, bald crown, tweed jacket |
| Hattie (she) | 30s, black low bun, flour on one cheek, white apron (the baker) |
| Jasper (he) | 40s, slick black hair, waxed moustache, green waistcoat (the toymaker) |
| Lottie (she) | 20s, red curls, pinafore over a grey dress (the tea room's waitress) |
| Maud (she) | 50s, grey-streaked brown hair, high-collared purple dress |
| Percy (he) | 30s, fair curls, neat beard, brown suit (the bandmaster) |
| Stanley (he) | 70s, big grey beard, postman's blue jacket |
| Wilfred (he) | 20s, ginger hair, freckles, newsboy's waistcoat |

**Sensitivity.** Low. No workhouse, no chimney sweeps, no child labour; a cosy, well-off street. No
queen and no writer by name.

---

## 7. Stone Age Village (storybook, c. 10,000 BC)

**Idea.** A village of hide huts round a fire ring, a painted cave, a river with stepping stones
and a dugout canoe, a meadow where a woolly mammoth grazes. No dinosaurs.

**Grids:** **Village** (Fire Ring, Hut, Woods) and **Valley** (Cave, Meadow, River, Cliffs).
**Plan:** `House(spine: 'Fire Ring', band: false, spineWidth: 2)`: the village round its fire.
The River a room of water (four squares or more), not a stream, so that the canoe and the stepping
stones have room. **Rules to amend:** the **campfire** joins `lightKinds` (no candle or lamp
exists yet); the **Hut** has no window (a smoke hole), as the Pyramid's chambers (Q3), and keeps
its campfire; the **Cave** is a natural space today (no door, no window, a light).

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Fire Ring (spine) | out | path | PATH | **campfire**, fallen tree, drying rack, big rock, log, small rock | 3 |
| Hut | in, no window | earth NEW | HIDE NEW | **bed**, long rug, drying rack, round rug, basket, log, campfire (light) | 3 |
| Woods | out | forest | FOREST | **pine tree**, berry bushes, fallen tree, big rock | 3 |
| Cave | in, natural | rock | CAVE | **painted rock**, stalagmites, big rock, long rug, campfire (light) | 4 |
| Meadow | out | meadow | MEADOW | mammoth, berry bushes, big rock, fallen tree, small rock | 4 |
| River | water | water | WATER | canoe, stepping stones, reeds, small rock | 3 |
| Cliffs | out | rock | ROCK | big rock, painted rock, fallen tree, steps, small rock | 4 |

"Painted rock", not "cave painting": the area is the Cave. "Cliffs", not "Rocks", so no area
shares a word with the rocks.

**Sketches** (F Fire Ring, H Hut, W Woods, C Cave, M Meadow, R River, L Cliffs):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
H H H C C C                    H H H W W W C C
H H H C C C                    H H H W W W C C
F F F F F F                    H H H W W W C C
M M M M R R                    F F F F F F F F
M M M M R R                    F F F F F F F F
M M M M R R                    M M M M L L R R
                               M M M M L L R R
                               M M M M L L R R

Two grids, 4 x 4 each:         Village     Valley
                               H H W W     C C R R
                               H H W W     C C R R
                               F F F F     M M M M
                               F F F F     M M M M
```

**Kinds (19):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| painted rock | 2 | blk | N | a flat rock face with red and ochre animals and hands |
| mammoth | 2 | blk | N | a gentle woolly mammoth, side on, calm; an animal |
| berry bushes | 2 | blk | N | a low thicket with red berries; the bare `bush` stays out |
| stepping stones | 3 | on | S | Rome's kind, drawn as river boulders |
| campfire | 1 | blk | = | today's drawing; becomes a light kind |
| bed, long rug, round rug, drying rack, canoe, basket | | as today | R | a heap of furs; fur rugs; a rack of hides; a dugout canoe; a woven basket |
| log, fallen tree, big rock, small rock, pine tree, stalagmites, reeds, steps | | as today | = | the steps cut in the rock |

**Checks.** On: log, fallen tree, bed, long rug, round rug, canoe, stepping stones, steps (8);
blocks: 11. GEN-069: "log" with no "log pile" (left out for that reason), "big rock", "small
rock" and "painted rock" hold none of the others, "berry bushes" with no "bush". The fewest kinds
of any place: right for a simple age, and cheap. 19 kinds still give every area three long ones.

**Artefacts (Stone Age):** shell necklace, bone flute, painted pebble.

**Cast** (short names of two syllables or one, easy everywhere):

| Name | Look |
|---|---|
| Aya (she) | 20s, long dark hair in two braids, leather tunic |
| Bo (he) | 30s, shaggy brown hair and beard, fur shoulder wrap |
| Dag (he) | 60s, grey shaggy hair, grey beard, deerskin tunic |
| Ena (she) | 70s, white hair in one long braid, wrinkles, fur cape |
| Gorm (he) | 50s, bald, bushy beard, kind eyes, hide tunic |
| Ila (she) | 30s, curly red hair, freckles, a collar of woven grass |
| Kai (he) | 20s, black hair in a top knot, leather tunic |
| Mira (she) | 40s, dark wavy hair with a bone hairpin, leather dress |
| Oona (she) | 20s, tangled blonde hair, freckles, rabbit-fur collar |
| Pim (he) | 70s, white beard to the chest, bald, deerskin cloak |
| Rok (he) | 40s, black shaggy hair, heavy brows, grey fur wrap |
| Tala (she) | 50s, short grey-streaked black hair, fringed hide tunic |

**Sensitivity.** Low. No dinosaurs (ruled), no hunting scene, no spears drawn at an animal; the
mammoth grazes. No "caveman" clichés: the people are tidy and kind.

---

## 8. Viking Farm (c. AD 900)

**Idea.** A Norse farmstead by a fjord: the long hall with its hearth, the barn and the sheep, a
boat being built, a longship at the jetty. Farmers and traders, not raiders.

**Grids:** **Farmstead** (Yard, Longhouse, Barn, Workshop) and **Fjord** (Fjord, Jetty, Field,
Meadow; the Fjord names its grid). **Plan:** the Farm's `House(spine: 'Yard', band: false,
spineWidth: 2)`; the Fjord a room of water at a row's end. The Longhouse has no window (a smoke
hole) if the owner wants it so (Q3); its hearth is its light either way.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Yard (spine) | half-open | path | YARD | well, cart, wagon, barrel, log pile, trough | 3 |
| Longhouse | in | earth NEW | TURF NEW | **hearth**, long bench, loom, bed, trunk, cooking pot, barrel | 4 |
| Barn | in | earth NEW | PLANK | **cow**, **sheep**, hay bale, haystack, trough, feed bin, lantern (light) | 3 |
| Workshop | in | wood | PLANK | **boat**, work table, log pile, ladder, barrel, lantern (light) | 4 |
| Fjord | water | water | WATER | longship, boat, big rock | 3 |
| Jetty | half-open | deck | DECK | barrel, crate, drying rack, long bench, cargo net | 3 |
| Field | out | soil | SOIL | hay bale, haystack, cart, wagon, fence, trough | 4 |
| Meadow | out | meadow | MEADOW | **sheep**, rune stone, fence, trough, big rock | 3 |

"Workshop", not "Boat Shed", so the area shares no word with the boat. The Longhouse is long by
weight (`weights: {'Longhouse': 4}`), good for row and column statements.

**Sketches** (Y Yard, L Longhouse, B Barn, W Workshop, F Fjord, J Jetty, D Field, M Meadow):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
L L L L B B                    L L L L L B B B
L L L L B B                    L L L L L B B B
Y Y Y Y Y Y                    W W W W W B B B
D D D M M M                    Y Y Y Y Y Y Y Y
D D D M M M                    Y Y Y Y Y Y Y Y
D D D M M M                    M M M J J F F F
                               M M M J J F F F
                               M M M J J F F F

Two grids, 4 x 4 each:         Farmstead   Fjord
                               L L L L     M M F F
                               L L L L     M M F F
                               B B Y Y     J J F F
                               B B Y Y     J J F F
```

**Kinds (28):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| hearth | 2 | blk | N | the long stone-edged fire in the middle of the hall; a light kind |
| sheep | 1 | blk | N | a woolly sheep; an animal |
| rune stone | 1 | blk | N | a standing stone with a carved ribbon of runes (no words to read) |
| longship | 3 | on, vehicle | N | a dragon-prow ship with a striped sail furled, no shields; said "in" |
| loom, cooking pot | | | S | the Viking drawings of the shared kinds |
| long bench, bed, trunk, barrel, cart, wagon, fence, trough, haystack, work table, log pile, ladder, boat, drying rack, cargo net, crate, well, feed bin, lantern | | as today | R | carved wood; a sea chest; a wattle fence; a small clinker boat |
| cow, hay bale, big rock | | as today | = | |

**Checks.** On: long bench, bed, hay bale, haystack, wagon, longship, boat (7); blocks: 21.
GEN-069: "longship" and "boat" share no word, "hay bale" and "haystack" neither, "rune stone" and
"big rock" neither. No "fireplace" beside the "hearth".

**Artefacts (Vikings):** silver arm ring, carved comb, game piece.

**Cast:**

| Name | Look |
|---|---|
| Astrid (she) | 30s, long blonde braids, blue apron dress with its shoulder straps |
| Bjorn (he) | 40s, long red hair tied back, red beard, brown tunic |
| Erik (he) | 20s, short fair hair, light stubble, green tunic |
| Frida (she) | 20s, loose strawberry-blonde hair, freckles, red dress |
| Gunnar (he) | 60s, long grey beard in a braid, bald, grey cloak |
| Helga (she) | 70s, white crown braid, wrinkles, dark green shawl |
| Ingrid (she) | 40s, thick brown side braid, yellow dress |
| Liv (she) | 50s, grey-blonde bun, kind face, blue cloak |
| Rolf (he) | 30s, black top knot, short black beard, blue tunic (the boatbuilder) |
| Sven (he) | 50s, sandy hair, bushy moustache, brown fur collar |
| Tove (she) | 20s, white-blonde hair in two braids, grey dress |
| Ulf (he) | 70s, white hair and beard, deep wrinkles, sheepskin vest (the shepherd) |

**Sensitivity.** Low. No raids, no weapons on the longship, no horned helmets (a myth). No Norse
gods drawn. No famous Viking (no Ragnar, Leif, Harald).

---

## 9. The Monastery (Medieval, c. 1200)

**Idea.** A quiet abbey of scholars and gardeners: the cloister walk, the library with its
writing desks, the bakery, the bell tower, the herb garden, the orchard with its bees and a fish
pond. Faith kept gentle: no chapel scenes (Q9).

**Grids:** **Cloister** (Cloister, Library, Tower, Dormitory; the Cloister names its grid) and
**Gardens** (Garden, Orchard, Fishpond, Bakery). **Plan:** `House(spine: 'Cloister', band: false,
spineWidth: 1)`: the cloister walk one square wide, straight or turning once (I, L or C, GEN-090).
The Monastery shares the Castle's Medieval art folder, so most of its drawings exist by then.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Cloister (spine) | half-open | flagstones NEW | ARCADE NEW | well, pillar, long bench, planter, hedge | 3 |
| Library | in | wood | STONE | **writing desk**, **bookcase**, book stand, long table, stool, candle (light) | 3 |
| Tower | in | wood | STONE | **bell**, **steps**, window seat, bookcase, candle (light) | 3 |
| Dormitory | in | wood | STONE | **bed**, trunk, long rug, wardrobe, small table, candle (light) | 3 |
| Bakery | in | flagstones NEW | STONE | **bread oven**, work table, larder shelves, long bench, basket, fireplace (light) | 3 |
| Garden | out | soil | SOIL | **herb patch**, hedge, beehive, long bench, planter, cart | 4 |
| Orchard | out | meadow | MEADOW | **apple tree**, beehive, ladder, hedge, long bench, wagon | 4 |
| Fishpond | water | water | WATER | boat, footbridge, reeds, duck | 3 |

"Tower", not "Bell Tower" (the bell is a kind); "Garden", not "Herb Garden" (the herb patch is a
kind). The Dormitory is a plain shared bedroom, never "cells" (a prison word).

**Sketches** (C Cloister, L Library, T Tower, D Dormitory, K Bakery, G Garden, O Orchard,
P Fishpond):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
L L L K K K                    L L L L T T K K
L L L K K K                    L L L L T T K K
C C C C C C                    L L L L T T K K
D D D D G G                    C C C C C C C C
D D D D G G                    D D D D G G G G
D D D D G G                    D D D D G G G G
                               D D D D P P P P
                               D D D D P P P P

Two grids, 4 x 4 each:         Cloister    Gardens
                               L L T T     O O P P
                               L L T T     O O P P
                               L L T T     G G G G
                               C C C C     G G G G
```

**Kinds (34):**

| Kind | Sq | On/blk | Mark | Note |
|---|---|---|---|---|
| writing desk | 2 | blk | N | a slanted scribe's desk with an open book and a quill |
| book stand | 1 | blk | N | a lectern with a big open book |
| herb patch | L | blk | N | a raised bed of herbs round a corner, wattle edges ("herb bed" would pair with "bed") |
| bell | 1 | blk | N | a bronze bell on a low wooden frame |
| beehive | 1 | blk | S | the Castle's drawing |
| everything else | | as today | R / = | the Castle's Medieval drawings: long table, long bench, long rug, bed, wardrobe, bookcase, window seat, trunk, cart, wagon, ladder, work table, larder shelves; the shared well, pillar, planter, hedge, steps, stool, candle, fireplace, bread oven, basket, small table, apple tree, boat, footbridge, reeds, duck |

**Checks.** On: long bench, steps, window seat, bed, long rug, stool, boat, footbridge, wagon (9);
blocks: 25. GEN-069: "book stand" and "bookcase" share no word, "herb patch" with no "bed" pair,
"writing desk" alone, "apple tree" alone.

**Artefacts (Medieval, the Castle's three):** golden goblet, royal seal, jewelled brooch.

**Cast** (brothers, sisters and visitors: gardeners, scribes, bakers, pilgrims):

| Name | Look |
|---|---|
| Ada (she) | 60s, silver bun, kind wrinkles, plain grey habit collar (the herb gardener) |
| Bruno (he) | 30s, short brown hair, round face, brown hooded habit collar |
| Cecily (she) | 20s, two black plaits, cream dress with an ink-stained collar (a scribe) |
| Elias (he) | 70s, white beard, bald, black habit collar (the librarian) |
| Fina (she) | 30s, red curls, honey-coloured apron straps (the beekeeper) |
| Hugo (he) | 40s, dark curly hair, flour on his cheeks, white baker's smock |
| Ida (she) | 50s, light brown coiled hair, blue cloak collar (a pilgrim) |
| Jonas (he) | 20s, tousled blond hair, freckles, brown habit collar (the bell ringer) |
| Martha (she) | 40s, dark hair, rosy cheeks, brown dress with a white apron bib (the cook) |
| Oswin (he) | 50s, short grey hair, grey beard, green gardener's tunic |
| Rose (she) | 70s, long white braid, lavender shawl (a visitor) |
| Tomas (he) | 30s, black hair and beard, blue traveller's tunic (a pilgrim) |

**Sensitivity.** Medium. Faith kept gentle: no chapel, altar, cross on the board or prayer scene
unless the owner asks (Q9); the people are scholars, gardeners and bakers. Women are sisters and
visitors (double houses existed), so the cast stays six and six. No tonsures drawn (a hood or
short hair), no saint by name.

---

## 10. The Steam Train (Vintage, c. 1925; a copy of the Train)

**Idea.** A steam train at a country terminus: a coal-black engine, carriages, a ticket hall and a
station cafe. Built and in the packs since 2026-12-11 as a Vintage copy (GEN-095); it leaves
Detective now and waits for History (owner, round 3).

**Grids:** **Front Cars** / **Rear Cars** (the base's, GEN-095 keeps them; the period-words ruling
would need a change of the copy rule, Q10). **Plan:** the station (`StationLayout`, GEN-100):
tracks two lines deep, each car an area of two by three, the Engine two by two at the far end
(its nose and its cab seat), the building a band across the tracks' end, platforms along the
tracks, the Garden and the Forecourt beyond.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Engine | in | metal | CAR | **train nose**, **driver seat** | 1 (by the station rule) |
| 1st Class | in | carpet | CAR | **train seat**, **seat pair table**, small table, suitcase, luggage rack | 1 |
| 2nd Class | in | wood | CAR | **train seat**, **seat pair table**, suitcase, luggage rack | 1 |
| Buffet | in | tile | CAR | **dining table**, small table, serving trolley, seat pair table, candle | 1 |
| Sleeper | in | carpet | CAR | **bunk berth**, suitcase, reading lamp | 1 |
| Baggage Van | in | metal | CAR | **trunk stack**, **mail sacks**, suitcase, luggage rack | 2 |
| Ticket Hall | in | stone | STONE | **sales counter**, **plant**, clock | 1 |
| Waiting Room | in | wood | STONE | **train seat**, **clock**, plant, stool | 0 |
| Station Cafe | in | tile | STONE | **coffee bar**, **stool**, small table, pastry case | 2 |
| Parcels | in | wood | STONE | **cardboard box**, crate, mail sacks, trunk stack | 2 |
| Cloakroom | in | wood | STONE | **locker**, suitcase, trunk stack | 1 |
| Platform 1, 2, 3 | out | stone | PLATFORM | **street lamp**, park bench, clock, kiosk, suitcase, bin | 1 |
| Garden | out | grass | GRASS | **flower bush**, **tree**, bush, park bench | 1 |
| Forecourt | out | cobble | STREET | **phone box**, street lamp, bin | 0 |

**Sketches** (the station's own; the real mock boards are `output/scratch/more35/` and
`more48/`): E Engine, 1 1st Class, 2 2nd Class, T Ticket Hall, W Waiting Room, C Station Cafe,
P platform, G Garden, x a track square with no car (no square of the grid):

```
6 x 6, one grid                8 x 8, one grid
T P P P P P                    T P P P P P P P
T 1 1 1 E E                    T 2 2 2 1 1 E E
W 1 1 1 E E                    W 2 2 2 1 1 E E
W P P P P P                    W P P P P P P P
G G G G G G                    C x x x x x x x
G G G G G G                    C P P P P P P P
                               G G G G G G G G
                               G G G G G G G G
```

(Illustrative only. On the 8 x 8 the 1st Class is a short car of two, as the plan lays one where
the track has only two squares left, GEN-100; the empty track x is no square of the grid.)

**Kinds:** the Train's, as the copy keeps them; nothing new.

**Checks, inherited.** The station's rooms list fewer than three long kinds (the Waiting Room and
the Forecourt none): the station rule (GEN-100) lays them by its own plan and was accepted so. For
History, period misfits to look at: the coffee bar (an espresso machine reads modern: a tea urn
drawing in `assets/art/vintage/`), the bin, the cardboard box and the locker (to check by eye);
the phone box (a red box of 1926 fits) is the Forecourt's must.

**Artefacts (Vintage, shared with the Liner and the Hotel):** pearl necklace, fountain pen, box
camera.

**Cast:**

| Name | Look |
|---|---|
| Cyril (he) | 50s, grey moustache, conductor's navy jacket |
| Daisy (she) | 20s, blonde finger waves, pale pink blouse |
| Elsie (she) | 70s, white curls, lavender coat with a fur collar |
| Greta (she) | 30s, black bob with a fringe, green travelling coat |
| Harold (he) | 70s, bald, round face, white side whiskers, tweed suit |
| Josie (she) | 20s, red curly bob, freckles, cream blouse with a bow |
| Leonard (he) | 30s, brown hair slicked back, thin moustache, grey suit |
| Monty (he) | 20s, blond side parting, bow tie, striped blazer |
| Nora (she) | 50s, grey-brown bun, navy dress with a white collar (the tea lady) |
| Otto (he) | 40s, short black hair, a smudge of coal on one cheek, driver's blue overalls |
| Rosie (she) | 40s, auburn waves, red lipstick, burgundy coat |
| Walter (he) | 60s, big grey moustache, station master's black jacket with gold buttons |

**Sensitivity.** Low.

---

## 11. The Ocean Liner (Vintage, c. 1930; a copy of the Ship)

**Idea.** A grand liner crossing the ocean: deckchairs and lifeboats on the deck, the bridge with
its wheel, cabins with steamer trunks, the galley and the hold.

**Grids:** **Upper Deck** / **Lower Deck** (the base's). **Plan:** the Ship's
`House(spine: 'Deck', band: false, spineWidth: 2)`: the Bridge and the Bow beside the Deck; the
Lower Deck, with no deck, in two strips.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Deck (spine) | half-open | deck | DECK | barrel, crate, long bench, corner bench, deck hatch, anchor winch, deckchair, lifeboat | 3 |
| Bridge | in | wood | SHIP (Liner: panelling) | **ship wheel**, stool, small table, corner desk, long bench, corner bench | 3 |
| Cabin | in | carpet | SHIP | **bed**, round rug, stool, small table, wardrobe, corner desk, long rug, reading lamp, trunk, suitcase | 4 |
| Galley | in | tile | SHIP | **corner counter**, **kitchen worktop**, small table, barrel, stool, long table, corner bench | 4 |
| Hold | in | metal | SHIP | **crate**, **barrel**, ladder, cargo pallet, cargo net, trunk | 3 |
| Bow | half-open | deck | DECK | barrel, long bench, corner bench, deck hatch, anchor winch, deckchair | 2 |

**Sketches** (D Deck, R Bridge, W Bow, C Cabin, G Galley, H Hold):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (6 areas: the place has six)
R R R W W W                    R R R W W W W W
R R R W W W                    R R R W W W W W
D D D D D D                    D D D D D D D D
C C C G G H                    D D D D D D D D
C C C G G H                    C C C G G H H H
C C C G G H                    C C C G G H H H
                               C C C G G H H H
                               C C C G G H H H

Two grids, 4 x 4 each:         Upper Deck  Lower Deck
                               R R W W     C C G G
                               R R W W     C C G G
                               D D D D     H H H H
                               D D D D     H H H H
```

**Checks, inherited.** The Bow lists two long kinds (long bench, corner bench). The corner desk is
drawn with a computer (docs/Settings.md): a Vintage drawing without one is needed for the Bridge
and the Cabin. The Galley's kitchen worktop (a hob and a kettle) fits 1930. GEN-069: "trunk" with
no "trunk stack" (the Ship has none). Six areas: an 8 x 8 takes all six, and a 12 x 12 too.

**Artefacts (Vintage):** pearl necklace, fountain pen, box camera.

**Cast:**

| Name | Look |
|---|---|
| Betty (she) | 20s, platinum curls, white sailor collar |
| Clive (he) | 50s, grey hair, neat grey beard, captain's white jacket |
| Douglas (he) | 30s, brown hair, square jaw, steward's white jacket |
| Eva (she) | 40s, sleek black bob, pearl-drop earrings, emerald dress |
| Fay (she) | 70s, white bun, round cheeks, lilac shawl |
| Gus (he) | 60s, bald, bushy ginger moustache, engineer's overalls |
| Hazel (she) | 30s, hazel-brown waves, freckles, striped boat-neck top |
| Kitty (she) | 20s, dark curly bob, red lips, beaded dress |
| Lilian (she) | 50s, silver waves, cream coat with a fur collar |
| Max (he) | 20s, fair hair parted in the middle, cricket sweater |
| Ralph (he) | 40s, black slicked hair, pencil moustache, dinner jacket and bow tie |
| Teddy (he) | 70s, white tufty hair, rosy cheeks, cardigan |

**Sensitivity.** Low. Not the Titanic: no iceberg, no sinking, no real ship's name.

---

## 12. The Grand Hotel (Vintage, c. 1925; a copy of the Hotel)

**Idea.** A grand hotel of the twenties: a lobby with its reception desk, tea trolley and
travellers' trunks, a bar with a piano, suites under the roof, a pool and a garden.

**Grids:** **Ground Floor** / **First Floor** (the base's). **Plan:** the Hotel's
`House(spine: 'Lobby', weights: Suite 5, Attic 4, Bar 4, Kitchen 3, caps: Kitchen 6)`: a hotel round
its lobby; upstairs, with no lobby, side by side with doors in a chain.

| Area | In/out | Floor | Border class | Kinds (must in bold) | Long |
|---|---|---|---|---|---|
| Lobby (spine) | in | stone | BRICK | two-seat sofa, plant, stool, corner sofa, long sofa, long rug, piano, reception desk, floor lamp, long desk, serving trolley, suitcase, trunk | 7 |
| Suite | in | carpet | BRICK | **bed**, stool, plant, wardrobe, corner desk, long rug, reading lamp | 4 |
| Attic | in | wood | BRICK | **bed**, stool, small table, wardrobe, two-seat sofa, long rug, floor lamp | 4 |
| Bar | in | wood | BRICK | **bar counter**, stool, small table, two-seat sofa, long sofa, piano, pool table, candle, serving trolley | 5 |
| Pool | out | water | WATER | **air mattress**, **diving board**, **swim ring**, beach ball, lane rope | 3 |
| Kitchen | in | tile | BRICK | **corner counter**, **kitchen worktop**, small table, stool, long table, corner bench | 4 |
| Garden | out | grass | GRASS | **tree**, **flower bush**, **plant**, **hedge**, **flower bed**, stool, long bench, picnic blanket | 4 |

**Sketches** (L Lobby, S Suite, A Attic, B Bar, P Pool, K Kitchen, G Garden):

```
6 x 6, one grid (5 areas)      8 x 8, one grid (7 areas)
S S S B B B                    S S S S B B B B
S S S B B B                    S S S S B B B B
L L L L L L                    S S S S B B B B
K K K A A A                    L L L L L L L L
K K K A A A                    K K K A A A A A
G G G G G G                    K K K A A A A A
                               G G G G P P P P
                               G G G G P P P P

Two grids, 4 x 4 each:         Ground Floor  First Floor
                               L L L L       S S A A
                               K K B B       S S A A
                               G G P P       S S A A
                               G G P P       B B B B
```

**Checks, inherited.** Three misfits come with the base, to keep or fix in the Hotel itself: "bed"
and "flower bed" in one place (a GEN-069 pair the owner has not ruled on); the Kitchen lists the
"kitchen worktop" (an area word in its own kind); the Suite's corner desk has a computer (a
Vintage drawing needed, as on the Liner). The air mattress, swim ring and beach ball fit a 1920s
lido if drawn in canvas and stripes.

**Artefacts (Vintage):** pearl necklace, fountain pen, box camera.

**Cast:**

| Name | Look |
|---|---|
| Agnes (she) | 60s, grey finger waves, housekeeper's black dress with a white collar |
| Celia (she) | 20s, auburn bob, green beaded dress |
| Doris (she) | 40s, brown curls, maid's black dress with white apron straps |
| Edgar (he) | 50s, grey hair, round face, concierge's maroon jacket with a crossed-keys pin |
| Frank (he) | 30s, black hair slicked back, porter's red jacket |
| Ginny (she) | 30s, blonde shingle bob, cream silk blouse |
| Howard (he) | 70s, white moustache, bald, tweed suit (a guest) |
| Irene (she) | 70s, white bun, lace collar |
| Lionel (he) | 40s, wavy brown hair, chef's white jacket |
| Mae (she) | 20s, black curls, red lipstick, singer's sequinned dress |
| Rupert (he) | 20s, fair hair, tennis whites |
| Sidney (he) | 60s, grey hair, pianist's dinner jacket and bow tie |

**Sensitivity.** Low. No famous hotel's name, no fictional hotelier (no Basil).

---

## 13. Across the twelve

### 13.1 Summary

| Place | Era | Grids | Plan | Areas | Kinds | New (N) | Shared new (S) | Reused (R / =) | New floor | New border class |
|---|---|---|---|---|---|---|---|---|---|---|
| Castle | Medieval | Keep / Bailey | House, Courtyard spine, Moat stream | 8 | 35 | 3 | 5 | 27 | flagstones | (STONE, medieval) |
| Pyramid | Egypt | Chambers / Riverside | House, Passage spine, River stream | 8 | 29 | 3 | 4 (+ throne) | 21 | sandstone | SANDSTONE |
| Ancient Rome | Rome | Domus / Forum | town, Street spine | 9 | 34 | 2 | 4 (+ 5 shared) | 23 | mosaic | VILLA, ARCADE |
| Pirate Cove | Pirates | Ship / Island | Ship's House, Deck spine | 9 | 31 (+ cannon) | 3 (+1) | (cooking pot) | 27 | | |
| Ancient Greece | Greece | Agora / Harbour | town, Agora spine | 8 | 33 | 3 | (7 shared) | 23 | (mosaic, earth) | (VILLA) |
| Victorian Street | Victorian | High Street / Park | town, Street spine | 8 | 41 | 4 | | 37 | | |
| Stone Age Village | Stone Age | Village / Valley | House, Fire Ring spine | 7 | 19 | 3 | (stepping stones) | 15 | earth | HIDE |
| Viking Farm | Vikings | Farmstead / Fjord | Farm's House, Yard spine | 8 | 28 | 4 | (loom, pot) | 22 | (earth) | TURF |
| Monastery | Medieval | Cloister / Gardens | House, Cloister spine (one wide) | 8 | 34 | 4 | (beehive) | 29 | (flagstones) | (ARCADE) |
| Steam Train | Vintage | Front Cars / Rear Cars | station (GEN-100) | 16 | ~27 | 0 | | all | | |
| Ocean Liner | Vintage | Upper Deck / Lower Deck | Ship's House | 6 | 25 | 0 | | 25 | | |
| Grand Hotel | Vintage | Ground Floor / First Floor | Hotel's House | 7 | 36 | 0 | | 36 | | |

**New kinds: 42** (one square 23, two or three in a line 18, a corner 1), plus the optional cannon:

- named once and shared by two places or more (13): throne, loom, cooking pot, horse, beehive,
  obelisk, oil lamp, clay jar, chariot, couch, stepping stones, grape vine, olive tree;
- of one place (29): banner, armour stand, spinning wheel (Castle); mummy case, sphinx, stone
  block (Pyramid); millstone, plunge pool (Rome); map table, treasure chest, parrot perch (Pirate
  Cove); potter's wheel, kiln, stage (Greece); hansom cab, rocking horse, doll's house, music
  stand (Victorian); painted rock, mammoth, berry bushes (Stone Age); hearth, sheep, rune stone,
  longship (Vikings); writing desk, book stand, herb patch, bell (Monastery).

**Reused kinds** (names that exist today), about 75 distinct across the twelve, among them: long
table, long bench, long rug, bed, wardrobe, bookcase, window seat, trunk, trunk stack, wagon,
cart, ladder, work table, larder shelves, bread oven, fireplace, candle, lantern, barrel, crate,
well, hay bale, haystack, trough, feed bin, log, log pile, steps, statue, pillar, vase, mat,
fountain, planter, stall, barrier, small table, stool, towel, basket, sledge, drying rack, cargo
net, deck hatch, anchor winch, ship wheel, corner counter, corner bench, hammock, palm, bamboo,
fallen tree, big rock, small rock, beach grass, campfire, stalagmites, boat, raft, canoe,
footbridge, plank bridge, reeds, duck, cow, apple tree, pine tree, hedge, flower bed, tree, park
bench, fence, street lamp, postbox, bicycle, flower stall, bread rack, cake stand, serving trolley,
armchair, clock, round rug, floor lamp, two-seat sofa, long sofa, piano, sales counter, pastry
case, display case, drum kit, paint pot, dune; and every kind of the three Vintage places.

**Light kinds added:** the oil lamp (new), the hearth (new), the campfire (existing, joins
`lightKinds`).

**New floors: 4** (flagstones, sandstone, mosaic, earth). **New border classes: 5** (SANDSTONE,
VILLA, TURF, HIDE, ARCADE), and a medieval drawing of STONE.

**Heads: 144** (12 places x 12, six women and six men each, all adults from their 20s to their
70s, every first letter different within a place, no name of a famous person, none repeated
between places).

**Artefacts: 27** (nine eras x 3):

| Era | Places | Artefacts |
|---|---|---|
| Medieval | Castle, Monastery | golden goblet, royal seal, jewelled brooch |
| Egypt | Pyramid | scarab charm, golden bracelet, cat figurine |
| Rome | Ancient Rome | signet ring, wax tablet, bronze mirror |
| Greece | Ancient Greece | owl coin, lyre, theatre mask |
| Pirates | Pirate Cove | treasure map, spyglass, compass |
| Victorian | Victorian Street | pocket watch, music box, locket |
| Stone Age | Stone Age Village | shell necklace, bone flute, painted pebble |
| Vikings | Viking Farm | silver arm ring, carved comb, game piece |
| Vintage | Steam Train, Ocean Liner, Grand Hotel | pearl necklace, fountain pen, box camera |

None is the name of a kind in its era's places, and none is an era look (the laurel wreath is a
look, so it is no find).

**Looks** (the three slots: a hat, the era look in the place of glasses, a scarf). Ruled: Rome a
laurel wreath, Egypt a broad collar, the Middle Ages a flower crown. Proposed for the six others
(Q6), with era hats and scarves:

| Era | Hat (proposed) | Era look | Scarf (proposed) |
|---|---|---|---|
| Medieval | hood, straw hat | flower crown (ruled) | woollen shawl |
| Egypt | plain linen headcloth (never the royal striped one) | broad collar (ruled) | linen shawl |
| Rome | straw sun hat | laurel wreath (ruled) | wool shawl (palla) |
| Greece | wide sun hat (petasos) | olive wreath | wool cloak edge |
| Pirates | tricorn hat, bandana | eye patch, or a gold earring | neckerchief |
| Victorian | top hat, bonnet | round spectacles | knitted scarf |
| Stone Age | fur hood | a feather in the hair | fur collar |
| Vikings | wool cap | a braided headband | fur collar |
| Vintage | cloche hat, trilby | round glasses | silk scarf |

### 13.2 What History needs from the rules and the code (not designed here)

- GEN-061 ("three modes") becomes four; a History requirement in the manner of GEN-042: its own
  places, a cast per place, an artefact from its era's three.
- `findFor` takes the place's era (three finds a place, by the case's turn), not the mode's ten.
- A cast per place (`CastMember` lists by place), counted as man and woman (Modes.md, "Who is
  counted").
- GEN-087 amended: rooms with no window by place (the Pyramid's chambers; the Hut and the
  Longhouse if Q3 says so); `lightKinds` gains the oil lamp, the hearth and the campfire.
- A period per era (`lib/data/periods.dart`) and an art folder per era (`assets/art/medieval/`,
  `egypt/`, `rome/`, `greece/`, `pirates/`, `victorian/`, `stoneage/`, `vikings/`, and the
  existing `vintage/`).
- The three Vintage places stay copies (GEN-095); their grid names stay their bases' unless the
  copy rule changes (Q10).

### 13.3 PixelLab cost (rough)

Rates from docs/ArtSpecPixelLab.md section 6 and 11, three candidates a drawing: a one-square kind
about 6 generations (two drawings, GEN-056 asks two of every one-square kind), a kind of two or
three in a line about 15 (lying and standing), a corner kind about 20, a head about 2.

| Part | Count | Generations |
|---|---|---|
| Objects, Medieval (Castle + Monastery): 12 new, ~14 redrawn | 26 kinds | ~280 |
| Objects, Egypt: 7 new + the gilded throne, ~12 redrawn | 20 | ~200 |
| Objects, Rome: 6 new + 5 shared drawn the Roman way, ~17 redrawn | 28 | ~295 |
| Objects, Greece: 3 new + 7 shared, ~16 redrawn (or ~120 if it borrows Rome's, Q5) | 26 | ~280 |
| Objects, Pirates: 3 new + the pot, ~12 redrawn (the cannon +15) | 16 | ~190 |
| Objects, Victorian: 4 new, ~18 redrawn | 22 | ~215 |
| Objects, Stone Age: 3 new, ~7 redrawn | 10 | ~125 |
| Objects, Vikings: 4 new + 2 shared, ~14 redrawn | 20 | ~230 |
| Objects, Vintage: the corner desk without a computer, a tea urn, a few checks | ~4 | ~60 |
| **Objects** | | **~1,875** |
| Heads, 144 | 144 | ~275 |
| Looks, ~6 an era | ~54 | ~105 |
| Artefacts, 27 | 27 | ~50 |
| Floors, 4 new + era versions of a few | ~10 | ~25 |
| Walls, 5 new classes + medieval stone (Borders.md 5.1, ~20 a material) | 6 | ~120 |
| Place strips (banners), 12 (the Vintage three may keep their bases') | 9-12 | ~180-240 |
| The History door and mode top (parchment and bronze) | 1 | ~40 |
| Style keystones, ~20 an era | 9 | ~180 |
| **First pass** | | **~2,900** |
| **With one round of redraws after review (~40%)** | | **~4,000** |

Against the ~6,000 generations left this fits, leaving about 2,000; but the borders work of
`docs/drafts/Borders.md` (670 to 1,150) draws on the same pool, which leaves about 900 to 1,300.
Cheaper: Greece on Rome's drawings (-160), the Vintage strips kept (-60), Stone Age first among the
extras (the cheapest). Dearer: a second redraw round on the heads (+200).

---

## 14. Questions for the owner

Each with a recommendation; the pictures in `output/scratch/more55/` show the first three places.

**Q1. The grid names (period words, as ruled).** A. As proposed: Keep / Bailey, Chambers /
Riverside, Domus / Forum, Ship / Island, Agora / Harbour, High Street / Park, Village / Valley,
Farmstead / Fjord, Cloister / Gardens. B. Change some (say which). *Recommended: A.*

**Q2. One-grid cases mix both grids' areas** (a Jungle beside the pirate ship's Deck, a Desert
beside the Pyramid's Passage; today's places do the same). A. Accept: storybook. B. Some areas
only in two-grid cases (`onlyWithGrids`, as the Landing). C. A place keeps one grid's areas in a
one-grid case (an engine change). *Recommended: A*, with B for any pair the owner finds odd on a
board.

**Q3. Rooms without windows.** A. Only the Pyramid's four chambers (as ruled), keyed by place. B.
Also the Stone Age Hut and the Viking Longhouse (smoke holes), lit by the campfire and the
hearth. C. By room name for every place. *Recommended: B*, keyed by place.

**Q4. Rome's house in a town plan.** In a one-grid case the town rule gives the Dining Room its
own street door. A. Accept (storybook street). B. The Atrium as the Domus grid's spine (a plan
that names a spine per grid: a small plan change). *Recommended: A* for the pilot of Rome, B
later if it reads wrong.

**Q5. Kinds shared by eras.** The ruling of 2026-12-11 (made when the places were to join
Detective) gives them a name per era ("Roman chariot"). Now each place is in one era. A. Plain
names (chariot, clay jar, oil lamp), a drawing per era folder. B. A name per era, as ruled (more
strings in ten languages). And: C. Greece borrows Rome's drawings where alike (couch, clay jar,
oil lamp, grape vine, olive tree, saves ~160). *Recommended: A and C.*

**Q6. The era looks of the six eras not ruled** (table 13.1). A. As proposed. B. Glasses where
they existed (Victorian, Vintage), nothing in that slot elsewhere. C. Other looks (say which). And
the pirates: eye patch or gold earring? *Recommended: A*, with the gold earring (an eye patch can
read as an injury).

**Q7. Pirate Cove.** The cannon: A. shown on the Deck, never fired; B. none (the Deck takes a
third long kind from elsewhere). The flag: C. a plain flag with a parrot; D. a skull and
crossbones. The Grotto: E. a lantern-lit cave with the treasure; F. none (a Lookout instead).
*Recommended: A, C, E.*

**Q8. Stone Age.** The mammoth: A. a gentle grazing mammoth; B. none (a deer instead). The Cave:
C. lit by its campfire, with its painted rock; D. none. *Recommended: A and C.*

**Q9. The Monastery's faith.** A. Scholars, gardeners and bakers, no chapel or prayer scene. B. A
small chapel area (benches, candles, no altar cross). C. Leave the Monastery out for a thirteenth
idea (the Silk Road inn of the concept). *Recommended: A.*

**Q10. The Vintage places in History.** A. Unchanged copies: only the cast, the finds and the
modern misfits redrawn (the corner desk, the coffee bar). B. Also History kinds through
`addKinds` (a gramophone in the Bar, a porter's trolley on the platforms). C. Period words for
their grids too (needs GEN-095 changed). *Recommended: A.*

**Q11. Ages in the casts.** A. Adults only, 20s to 70s, so "man" and "woman" count as today. B.
Children too (the Christmas way of counting boys and girls). *Recommended: A.*

**Q12. Headwear drawn into a head** (a veil, a linen headcloth, a hood) against the hat look. A.
None: every head bare, hats are looks (as proposed). B. Some fixed headwear, those heads never
take a hat. *Recommended: A.*

**Q13. The 27 artefacts** (table 13.1). A. As proposed. B. Change some (say which).
*Recommended: A.*

**Q14. Castle walls.** A. STONE with a medieval drawing (one class, two eras' pictures). B. A
class of its own (CASTLE), so the station's dressed stone and the castle's rough blocks never
share a party wall drawing. *Recommended: A.*

**Q15. The order after the Castle pilot.** A. Castle, Rome, Pyramid, then the cheap ones (Stone
Age, Monastery on the Castle's art, Greece on Rome's), then Vikings, Pirates, Victorian; the
Vintage three last (drawn already). B. All nine at once. *Recommended: A*: the pilot settles the
heads, the era folder and the History door before the money goes on the rest.
