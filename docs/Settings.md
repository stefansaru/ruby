# Settings

Written 2026-11-24. A setting is the place a case happens in. It supplies the area names
and the objects, and through them what the art must draw. The list lives in `lib/data/settings.dart`, hand-written;
the generator builds scenes from it and the art list in `docs/Art.md` is derived from it.
This file mirrors that list. If the two differ, the code is right and this file is stale.

## The naming rule

**Short everyday words a ten-year-old knows; one word where possible.** Kitchen, Pond, chair,
tree. Not "Foreman's Office", "Kopje" or "jerrycan".

*Why:*

- A clue is read many times while solving. "She was beside a bookcase in the Hall" has to be
  taken in at a glance.
- Plain words translate cleanly, and the game is meant to be translated.
- A plain word matches a plain picture. At phone size a "chair" tile is recognisable; a
  "transformer" tile is not.
- The puzzle books in this genre lean on exotic locations for flavour and pay for it in
  legend boxes explaining each new object. We would rather need no legend.

Two more rules follow from how clues are worded:

- **Object names are singular nouns that take "a" or "an"** ("a chair", "an umbrella"),
  because the sentence builder writes "beside a ...". A plural-looking name would read
  wrongly.
- **Within a setting, every object has its own one-letter code**, used in the case format.
- **No vague object names** (owner, 2026-12-11, in words: "When two objects such as bench
  and 'park bench' exist, please rename 'bench' to 'somethingsomething_bench' e.g.
  'garden_bench' in order to avoid having vague objects"; then by multiple choice, "Same-thing
  pairs"). A bare name beside a longer name of the same thing says which one it is. Renamed
  in every place and every mode, the key, the drawings' file names and every language
  with them: bench → **garden bench**, table → **small table**, counter → **sales
  counter**, sofa → **two-seat sofa**, desk → **school desk**, rug → **round rug**, lamp →
  **street lamp** (its English name already), seat → **train seat**, rock → **small
  rock**. The tree, bush, chair, shelf and bed keep their names (the owner's choice). The
  older sections below keep the old names where they tell what was decided then.
  *Why:* "beside a bench" in a place that also has a park bench, a long bench and a corner
  bench could be read as any of them.

## Which object goes where

**Each area lists the objects that belong in it, and an object is only ever placed in an
area that lists it** (GEN-029, 2026-11-24). A boat is on the Lake, the Sea or a Pond; a car
is in the Garage or on the Street; a bed is in a bedroom.

*Why:* the first build only knew "inside" and "outside", so a boat could land in the Pines
or on the Path. A scene that makes no sense makes the clues about it feel arbitrary.

| Column | Meaning |
|---|---|
| Must have (at least one of) | The objects of which one at least always stands in that area (GEN-048, 2026-12-01). A dash: the area asks for nothing. |
| Objects that belong there | The only objects the generator may put in that area. |
| Can be on it | Yes: a person can stand on its square ("on a chair"). No: it blocks its square; people stand beside it. |
| Squares | The shape of the object, the same wherever it stands (GEN-046, 2026-12-01): 1; 2 in a line; 3 in a line; or 3 round a corner. A line lies across or down. A hedge has two shapes; a fence lies only across (GEN-046 as amended on 2026-12-03; below), and a bookcase since 2026-12-11. |

**A room named after a thing shows that thing** (GEN-048, 2026-12-01). The owner saw an
area labelled "Pines" that held only a berry bush: "This doesn't make sense to a player.
If the room has a bush, it should be called a 'garden' or similar. But if it's called
'Pines' then it should be a pine tree." The ruling: "Named-thing rooms hold that thing":
such a room always shows at least one of that thing and nothing that contradicts its
name. All 102 rooms were then read one by one (`output/room_audit_2026-12-01.md`; the
owner approved every recommendation and its ten questions as recommended). 65 rooms have
a "must have" set (`AreaSpec.must`; 66 until the Bank gave up its counter, below), 37 ask for nothing because their floor or their plain
name says enough (Hall, Path, Sand, Lake), and 39 lists changed. What changed, in short:

- **The Pines and the Pine Wood hold pine trees** and no leafy tree or berry bush; the
  Rose Garden holds flower bushes, the Orchard apple trees, the Dunes dunes (and have the
  sand floor), the Paint Room paint pots. A Bedroom, a Suite, a Sleeper and a ship's Cabin
  always show a bed, a Garage a car, a Playground a swing, a slide or a seesaw.
- **Nine objects are new**: pine tree, apple tree, flower bush, dune, duck, beach ball, paint
  pot (they block), swim ring (a person can be on it), and the big rock of two squares.
  None is a landmark. All nine were drawn and cut the same day (`objects_nature` and
  `objects_long_28`, `docs/Art.md` sections 12.9 and 12.11).
- **The Pool is water from wall to wall**, so it lists only what floats or stands in
  water: air mattress, diving board, ladder, swim ring, beach ball. The sunbed stays on
  the Sand of the Beach.
- **The kitchen corner counter is drawn as a kitchen worktop** (a sink, frying pans) and left
  the seven rooms that are not about food (Bank, Lobby, Shop, Gift Shop, Post Office,
  Mail Room, Wrapping Room). The sack is drawn full of toys and left the Pantry, the
  Stalls and the Hay Loft.
- **The counter is a kitchen counter, the shelf a pantry shelf** (late on 2026-12-01,
  `input/problem21`, `problem23`). The drawing of `counter` shows bread, coffee and a
  till, `kitchen corner counter` a sink and pans, `shelf` jars, tins and a flour sack; the data had
  them in the Bank, the Library, Halls and other rooms where they look wrong. The owner:
  "Remove now, new drawings later". The counter and the kitchen corner counter stand only
  where food is made or served (the kitchen corner counter in the Kitchens, Cafes, the Canteen,
  the Dining Car, the Galley, the Bar, the Bakery and the Pantry; the counter, since
  2026-12-02, in the Cafes, the Canteen, the Dining Car, the Bar, the Bakery and the Inn:
  next bullet); the shelf only in Kitchens, the
  Bakery, the Pantry, the Shop, the Gift Shop and the Store Room. The counter left the Shop,
  the Bank, the Gift Shop, the Mail Room, the Post Office and the Market; the shelf left
  sixteen (the Bedroom, Bathroom, Hall and Garage at Home, the Bank, the Classroom, Library
  and Hall of the School, Second Class and the Luggage Car, the Cabin's Bedroom and Hall,
  the Toy Bench, Paint Room and Mail Room, the Tack Room): twenty rooms in all. The Bank, the school
  Hall and the Cabin's Bedroom gained the bookcase; the Mail Room and the Post Office the
  long table, to keep three long objects. The Bank asks for nothing now (its must was the
  counter) and the Library for the bookcase. The School, the Train, the Stable and the
  Workshop no longer list the object they lost from every room. When a service desk
  and a library bookshelf are drawn (`docs/Art.md`), those rooms get them back.
- **Only where it belongs, judged from the drawing** (owner's rulings of 2026-12-02 on the
  emulator sweep, `output/explore_emulator_2026-12-01/report.md`, and on the borderline
  list that followed: "Please remove all the misfits"; progress note
  `output/progress/gen_misfits_2026-12-02.md`). The `counter` drawing has a till (a shop or
  cafe counter): it stands only in the Cafes, the Canteen, the Dining Car, the Bar, the
  Bakery and the Inn. The `ladder` lies flat: it stands only "where work is done", in the
  Garage, the Barn, the Orchard, the Luggage Car, the ship's Hold, the Pantry, the Store
  Room, the Loading Bay, the Stalls, the Hay Loft (a barn loft) and the Sleigh Shed. The
  green iron `bench` is a park bench and the `bin` a street bin: both stand outdoors only
  (the bin also in the Garage). The `long table` is a banquet with food: it is in no room
  where other work is done. The `corner desk` has a computer: it is in no room of the
  Christmas Workshop and not in the Post Office. Gone too: the log pile from the Hold, the
  Garage and as driftwood from the Rocks and the Dunes; the canoe and the wardrobe from the
  Hold; the wardrobe from the Luggage Car; the boat from the Sand; the sleigh from the
  Frozen Pond; the benches from the Hay Loft; the banquet from First Class; the ladder
  from the Engine; the jar shelf from the Gift Shop; the bookcase from the Bank. Rooms were
  filled back only with drawings that fit them: the Paint Room has the workbench and the
  corner bench, the Toy Bench, Wrapping Room, Mail Room, Post Office and Bridge the corner
  bench, the Pantry the kitchen corner counter, the school Hall a chair and a table, the Dino Room
  and the Gift Shop a plant.
- **New kinds, drawn on 2026-12-02** (`docs/Art.md`): the `bookshelf`
  (one square, blocks: a low shelf of books) in the Library (which must show it or the
  bookcase), the Halls of the Home, the School and the Cabin, and the Classroom; the
  `kitchen worktop` (two squares, blocks: a hob, a kettle, a chopping board) in every
  Kitchen and the Galley, which must show it or the kitchen corner counter. Their names in the
  other languages are agent drafts (TODO 142). The `service desk` (two squares, blocks:
  a till, a bell, a ledger and parcels, no food) was drawn only standing at first and
  waited in the waiting places (Reception, Front Desk, the Bookshops, the Toy Shop, the
  Department Store); drawn lying on the evening of 2026-12-02 (input/new14), it stands in
  the Bank (which must show it), the Shop, the Gift Shop, the Mail Room, the Post Office
  and the hotel Lobby (next bullet but one).
- **The drawings of the evening of 2026-12-02** (input/new14, `docs/Art.md` 12.21): the
  rooms left thin got the kinds drawn for them, each drawn in every way it lies: the
  `cargo pallet` (two squares) and the `cargo net` (three) in the ship's Hold, the
  `haystack` (two, a person can be on it) in the Hay Loft, the `work table` (two) in the
  Toy Bench and the Paint Room, the `rock pool` (two) on the Rocks, the `beach grass`
  (two) in the Dunes, the `lane rope` (three, floats) in the Pool and the `ball basket`
  (one square) in the Gym. All block but the haystack. The tool bench, the drying rack,
  the coal heap and the stalagmites came standing only; all four are kinds since their lying drawings (2026-12-02 and 2026-12-03, below). Their names
  in the other languages are agent drafts (TODO 183); in American English the rock pool
  is a "tide pool". The rooms' "must have" sets are as the owner approved them; only the
  Bank's is new (the service desk).
- **The map viewers' report** (owner's rulings of the evening of 2026-12-02 on
  `output/campaign_2026-12-02/viewer_1.md` to `viewer_3.md`: "Fix all"; progress note
  `output/progress/gen_mapsense_2026-12-02.md`):
  - the **footbridge** crosses water from land to land (GEN-053) and left the dry Paths of
    the Forest and the Park;
  - an **outdoor room reaches the open air** (GEN-054) and a **room of water has four
    squares** (GEN-055);
  - **objects of one kind can be counted** (GEN-056): two at most in a room, and two long
    ones of a kind never side by side;
  - a **grid's name agrees with its rooms** (GEN-057): no Kitchen or snow "Upstairs", the
    grid "Paddock" has the Paddock;
  - **nothing but what belongs on ice** stands on the Ice Rink and the Frozen Pond
    (GEN-058): the long bench, the corner bench and the fence left the Ice Rink, the long
    bench the Frozen Pond;
  - the **hotel's desk** was the school pupil's desk (an open exercise book, metal legs):
    it left the Hotel. The Lobby had the service desk (a bell and an open ledger) for a
    reception desk until one was drawn (`docs/Art.md` 12.22); since 2026-12-03 it has the
    reception desk (`input/new17`, TODO 189); the Suite has a plant and the
    Attic a table in its place, to keep two kinds of one square;
  - the **Camp's Field is grass** (`placeFloorOfArea` in `lib/data/floors.dart`). Until
    then it shared the Farm's ploughed soil, which this file called intended; it holds
    tables, picnics and a volleyball net, and the soil said crops;
  - a **Pier meets the water at two squares** at least (GEN-051 as amended).
- **A second drawing that contradicts the room is not shown there** (owner, 2026-12-02:
  "indoor rooms use ONLY the long bench's first drawing"; `firstDrawingOnly` in
  `lib/data/settings.dart`, used by `variantsOf` in `lib/widgets/art.dart`). Every second
  drawing was looked at against the rooms listing its kind: the long bench's is the green
  iron park bench (only the first indoors), the corner bench's a teal booth with striped
  cushions, a cafe seat (only the first outdoors), the hedge's in white flower (only the
  first at Christmas, in the snow). All three are long, and two of a long kind never touch
  (GEN-056), so a room never shows the one drawing twice as one object. Borderline, left
  as they are: the second rock and big rock have a tuft of dry grass (in the Sea and the
  Cave too), the second duck is a white farm duck standing (on the water too).
- **Rooms below the minimums, waiting for a drawing that fits** (2026-12-02, fewer that
  evening and again on 2026-12-03): the Cave (stalagmites) and the Engine (a coal heap)
  waited for their lying drawings; the Hay Loft (the feed bin) and the Ice Rink (the
  toboggan and the ice sculpture, GEN-058) for theirs. All came on 2026-12-03 and none of
  these rooms waits now; only the rooms of both trains are below the minimums (the Train
  section, TODO 221). The Garage got the tool bench and the Frozen Pond
  the snow bank on 2026-12-03, both drawn lying on the night of 2026-12-02 (`docs/Art.md`
  12.25), and meet the minimums; the drying rack joined the Workshop's Paint Room, the room
  it was drawn for.
- **The snowy Christmas rooms have the pine tree** in place of the leafy summer `tree`
  (Snowy Yard, Paddock, Snowy Lane, Pine Wood); no Christmas place lists `tree` now.
- **The Hotel's "Room 1" and "Room 2" are the "Suite" and the "Attic"**: the old names
  said nothing and read like row numbers in a clue.
- **`fir tree` is shown as "Christmas tree"** in English (`enObjects` in
  `lib/engine/lang/en/en_gb.dart`). The key in the data, in the case text and in the
  file name (`fir_tree.png`) stays `fir tree`, so nothing stored changes. *Why:* with a
  pine tree in the game a pine and a fir are the same thing to a child, and the drawing
  is a decorated tree.
- Objects put in a room only to make three long ones went: the picnic blanket from the
  Cave and the Field, the canoe from the Rocks, the corner desk from the Engine, the log
  pile from the Hay Loft.

A must kind that is a landmark stands exactly once, so a Garage has one car and a Dino
Room one skeleton in every case. The draw lays the must kind first; an area too small
for any of its must kinds (a Bedroom of three squares cannot take a bed under the cap
below) makes the whole scene be drawn again. The tutorial lessons are hand-written and
are not held to this.

A scene does not use every object: each area gets few kinds from its own list. *Why:* a
scene with many kinds of object is hard to read. Since the evening of 2026-12-01 these
are one long or cornered kind and one one-square kind where the area lists both, a third
kind from ten squares and a fourth from twenty (`_kindsFor` in `lib/gen/gen_scene.dart`);
until then any two. *Why:* every area now lists three or more long objects, and with any
two kinds half of all objects came out long (GEN-046 has the numbers).

**The code of an object** is one character, unique in its place: a lower-case letter, or
a digit in the places that list more than twenty-six kinds (2026-12-01; counted
2026-12-03: Home 35, Hotel 29, Cabin 35, Workshop 31, Stable 27, Village 36, and among the
places of 2026-12-02 Grandma's House, the cats' Home and the Apartment Building 36 each).
The most a place lists is thirty-six, all the codes there are. It is what a square of the case text holds
(`docs/Levels.md`).

**Long and cornered objects** (GEN-046, 2026-12-01). The owner asked for objects that span
several squares, "height 1 and width 2, or vice-versa, perhaps L-shaped objects too, for
more variety", and the same evening: "can you please ensure that each room type has
several L-shaped, or multiline objects that can be used?" There are forty-six (the plan
is `output/prompts/long_objects_plan.json`, drawn up on the art side, `docs/Art.md`
section 12.6; the big rock came with the room audit), and every area of the sixteen
places below lists at least three:

| Objects | Can be on it | Squares |
|---|---|---|
| bed, car, boat, tractor, lifeboat, canoe, sofa, sleigh, rickshaw; picnic blanket, wagon, raft, air mattress, diving board, slide, seesaw; bathtub (since 2026-12-07); surfboard (since 2026-12-13) | yes | 2 in a line |
| long table, counter, bookcase, hedge (or 3 round a corner); wardrobe, clothes rack, piano, pool table, display case, blackboard, trough, big rock | no | 2 in a line |
| long sofa, long bench; long rug, footbridge, fallen tree, bus | yes | 3 in a line |
| fence (across only, since 2026-12-03); log pile, ladder, volleyball net | no | 3 in a line |
| corner sofa; corner bench | yes | 3 round a corner |
| kitchen corner counter; corner desk, flower bed, reeds | no | 3 round a corner |

**The surfboard holds a piece (2026-12-13).** Owner, 09:14 (input/morning_surfboard_nobody.png):
"Why people can't be on the surfboard? This doesn't make sense." Ruled by multiple choice:
people may be on the surfboard, the air mattress and the swim ring, in every mode with people
(the air mattress and the swim ring already were). The surfboard is `sit`, so its card says
"People can be on it."; on the Sea it bobs with the person on it
(docs/features/BoardLife.md). Cats keep their own table (GEN-070). *Why:* a surfboard is
made to stand on; "no" was the first draft of 2026-11, never ruled. The beach cases were made
again, and the books follow the app (no freeze).

**The bathtub holds a piece (2026-12-07).** Owner, problem 118: "Why can nobody be in the
bathtub? People should be able to be in the bath."; ruled "Everyone, every mode". The
bathtub is `sit` in the Detective and Christmas places, and the
sentences say one is IN it (GEN-002, GEN-078); at Christmas the reindeer rule keeps the
reindeer off it, as off any seat (GEN-071). It blocked until then. *Why:* a bath is a place
one gets into. Every pack and book was made again the same day. It was a seat in the cat
table too until 2026-12-08, when the owner ruled that cats never stand on anything holding
water (GEN-081, below).

Drawn since, on 2026-12-02: the kitchen worktop, the service desk, the cargo pallet, the
work table, the rock pool and the beach grass (block, 2 in a line); the haystack (a person
can be on it, 2 in a line); the cargo net and the lane rope (block, 3 in a line).

An object lies whole inside one area. One that finds no room there is not drawn: the
generator takes another of the area's kinds for that square, or nothing. No object covers
more than three squares, and none takes a small area over (two squares from an area of
four, three from an area of eight). The rules still read each square on its own
(`docs/GameRules.md`, section 2).

**One name, one meaning, one or more shapes** (GEN-046 as amended on 2026-12-01). The
owner: "the generated vertical fences look like railroad tracks. In case of fences or
bushes we should have an L-shape too i guess"; the ruling: "Same name, several shapes".
A **fence** was three squares in a line or three round a corner until 2026-12-03; since
then it is three in a line lying across only (`acrossOnly` in `lib/data/settings.dart`;
below; the bookcase too since 2026-12-11, the volleyball net since 2026-12-12). A **hedge** is two squares in a line or three round a corner (`KindSpec.also`); a **waterfall** was one square or two lying across from 2026-12-12 to 2026-12-19 and is one square since (GEN-109, below). The generator chooses per
object among the shapes that fit. A statement says "beside a fence" whichever it is, and
a name is still to be on or blocks, and has the same shapes, in every place. The corner
forms are drawn (`wide/fence_ne1.png` ..., `docs/Art.md` section 12.9); the straight
drawing is never bent.

**The stool in place of the chair; the bookcase never stands** (owner, 2026-12-11, after
the style pilot, `output/scratch/more19/home_pilot_r3.png`). Of the chair: "The chair
looks horrible, perhaps we can think of something else?", ruled by multiple choice "A
stool instead": the kind `chair` is gone and a round **stool**, simple and readable from
above, takes its place in every room that listed it, with the chair's code. Where a place
listed both (the Flower Market, the Workshop, Winter Town, Winter City, the Ski Resort, and
of the places that wait, the Arena, Cairo, India and London), the two are one kind, the
stool, on the stool's code; the chair's code is free there. The stool is the partner of
tables and desks (`furnitureGroups`, GEN-072) and has no back (out of `backedKinds`). The
chair's two drawings went (`objects/chair*.png`); the stool's two serve. *Why:* the owner
found the chair's drawing unreadable, and a round seat seen from above has no way round.
Of the bookcase: "The round 3 vertical bookcase is hard to understand what it is. Let's
think of something else instead, maybe a different long object veritcally", ruled "Never
stand it": the **bookcase lies only across**, as the fence (`acrossOnly`, GEN-046), and
its two standing drawings (`wide/bookcase_v1.png`, `_v2.png`) went; where a room needs a
long object up and down it takes another long kind it lists. *Why:* a bookcase seen from
above standing up and down does not read as a bookcase.

**The volleyball net never stands** (owner, 2026-12-12, art round 4: "no vertical nets
please, just use something else instead"): it lies only across (`acrossOnly`, GEN-046),
its two standing drawings (`wide/volleyball_net_v1.png`, `_v2.png`) went, and a room with
no row for it takes another of its objects.

**The waterfall is one square, on the stream only** (GEN-109; owner, 2026-12-19, of a
waterfall in the corner of the Forest's Lake in the draft book: it "doesn't make any
sense"; ruled by multiple choice "Anywhere on the stream", "No, one square only", "No,
stream only"): it stands on a free square of the Forest's or the Park's Stream (so in
Cats mode too), at most one to a stream, never on a plank bridge, and no Lake or Pond
holds one; a board with no stream has none. *Why:* a waterfall is where a stream falls,
and the one-square-wide stream is the only running water of a place. From 2026-12-12 to
2026-12-19 it could be two squares lying across, and from 2026-12-11 it stood in the Lake
and the Pond (docs/History.md).

**The straight counters where staff stand lie only across** (owner, 2026-12-12, on a
mockup): the shop, sales and bar counters, the bank teller counter, the reception desk and
the coffee bar (`acrossOnly`, GEN-046). *Why:* whoever stood behind a counter (GEN-099,
2026-12-11 to 2026-12-13) showed over its top only when it lay across. Kept since the rule was
retired: their drawings and tops are made lying across. The corner café counter keeps its L.
Nobody stands on any of them since 2026-12-13 (owner: "Make sure nobody can be placed behind,
only beside"): they block their squares like every counter (`staffCounterKinds`).

**Every one of them is drawn** (since the night of 2026-12-01, `docs/Art.md` sections 12.6
to 12.12): each way it lies, across, down or round a corner, has a drawing of its own in
two variants, so the game turns nothing. The twenty-eight after each semicolon above were
new that day. Without a drawing (a broken or partial bundle) the game shows an object as
one joined shape with its name on it, light when someone can be on it and dark when it
blocks.

**A landmark stands once in an area** (GEN-045, 2026-12-01). Fireplace, stove, fountain,
campfire, well, statue, skeleton, drum kit, kiosk, phone box, postbox, workbench, fir tree,
washer, printer, server, screen, trophy; piano, pool table, bathtub, blackboard,
footbridge, volleyball net, diving board, slide, seesaw (added with the long objects that
evening); and every vehicle (car, tractor, sleigh, boat, canoe, lifeboat, rickshaw, wagon,
bus) are in `landmarks` in `lib/data/settings.dart`. *Why:* the owner
saw rooms with two fireplaces: "it rarely is the case when there are multiple such objects
in the same room". Stools, trees, rocks, tables and crates may repeat.

**A diving board is fixed at the pool's edge** (GEN-050, the night of 2026-12-01). It
lies with exactly one end on its area's edge (another area or the grid's outline beyond
it) and the other end reaching into the area; the game draws its plate on the fixed end.
`mountedKinds` in `lib/data/settings.dart` holds the kinds with such an end: only the
diving board. *Why:* the owner saw a board whose plate stood in the middle of the pool:
"It makes no sense". Every other long object was judged from its drawings and stands free
(docs/Art.md section 12.17), but for the two below.

**A corner bench has a back on a wall** (GEN-079, 2026-12-05). At least one of the two
outer sides of its L lies along its area's edge, over the arm's whole length
(`cornerBackKinds`, `cornerBackOnEdge` in `lib/data/settings.dart`; only the corner bench).
*Why:* the owner saw one standing in the middle of a Sports Hall (problem 98): "the corner
bench appears in weird places, maybe it could have one of the back edges against an area
margin", ruled "One back on a wall". A corner sofa or desk still stands free.

**A window seat has its window on an outer wall** (GEN-080, 2026-12-05). It stands only in
a room indoors, with its window side (the top lying across, the left or the right
standing) along the grid's outline or a room outdoors (`windowSeatKinds`, `windowWall` in
`lib/data/settings.dart`); the grid mirrors a standing one whose wall is at the right
(APP-UX-016). *Why:* the owner saw one out in a room (problem 108): "The window seat should
be adjacent to the wall", ruled "Generator + mirror" and "directly on the edge and on a
wall from the interior towards the outside". Since 2026-12-10, evening, the seat's window
is a window of the case: the generator writes a window line on each of its squares, on
its wall, so a clue counts the seat as a window and the day comes in from it (owner: "it
acts as a window"; the grid draws no second window there). Until then the windows drawn
in the walls were another matter, at most one per room indoors, on the outline only, and
a window seat seldom had one beside it (TODO 251).

**Every room indoors has its windows** (GEN-087, 2026-12-10): one for every four pieces of
outer wall, the grid's outline or a wall to a room outdoors, at most three a room, the
window seat's counted; kept whether or not a clue uses them (GEN-034 as amended). A room
with no outer wall gets none and keeps a lamp instead where its place lists a light kind
(GEN-088; `lightKinds` in `lib/data/settings.dart`: lamp, lantern, fireplace, stove, fir
tree, the indoor lamps below, and the campfire since 2026-12-18). *Why:* the rooms indoors are drawn in shade (APP-UX-037) and the owner asked that
evening for daylight in every room and lamps in the dark ones. The rooms half open to the
sky, shaded between the two (`halfOpenRooms`: balconies, terraces, porches, decks, yards,
squares, markets, the greenhouse), are a list of names read by the view only.

**Every campfire is a light** (owner, 2026-12-18, by multiple choice: "Everywhere", before
bravo; it had been ruled no light on the evening of 2026-12-10, docs/History.md). It lifts
the shade round it like the other flames, in the Forest's Cave as a lamp under a roof and at
the Camp's Fire Ring as a small halo in the open (APP-UX-037), and its light flickers
(`fireKinds`). The Cave, a natural space, keeps one light (GEN-088): its candle or its
campfire, whichever comes first in its shuffled kinds. *Why:* a fire gives light; the
History mode's hearths (docs/drafts/History.md) need it too.

**The lamps indoors: floor lamp, reading lamp, candle** (night of 2026-12-10, TODO 328; the
owner that evening: "let's add some indoor lamps objects too, Especially to dark areas";
drawings docs/Art.md 12.58). Three kinds of one square that block, light kinds of
`lightKinds`, so GEN-088 lays one in a room with no window and the view lifts the shade
round it. Each room lists one of them at most, and only a room with no light of its own
(no lamp, lantern, fireplace, stove or fir tree): the **floor lamp** in living rooms,
lobbies, libraries, halls, shops and offices (School Classroom, Library, Hall; Hotel Lobby,
Attic; Museum Hall, Gift Shop; City Shop, Bank; Cat Cafe Reading Nook, Hall, Nap Room;
Winter Town Toy Shop; Winter City Station Hall; Christmas School Library); the **table
lamp**, a lamp on a small side table, in bedrooms, cafes, bistros and hotel rooms (the
Cafes of the Beach, Park, City, Museum and Winter Park; Farm House; Ship Cabin; Hotel Suite;
both Sleepers; Paris Bistro, Bookshop; Winter Town Chocolate Shop; Ski Rental Hut); the
**candle** in cabins, caves, barns, attics and the Christmas rooms with no lantern or fire
(Forest Cabin, Cave; Farm Barn; Rooftops Attic; Hotel Bar; Train Dining Car; Cabin Bedroom,
Hall, Pantry; the Workshop's five workrooms; Stable Tack Room). Kitchens, bathrooms,
garages, gyms, canteens, galleys, holds, engines, luggage cars, sheds, stalls and lofts get
none. *Why these rooms:* the arrangement audit of the same night named the dark rooms;
a lamp belongs where somebody sits and reads, a candle where there is no wiring. **Five
places list none yet:** Home, the cats' Home, the Apartment Building, Grandma's House and
the Village have used every one of the 36 kind codes (TODO 337). The names: English shows
the reading lamp as a "reading lamp", because nearly every place has a "table" (GEN-069, no
object's name inside another's); the floor lamp and the candle show their keys; the eight
other languages are agent drafts for the native readers (TODO 142). No cat sits on any of
the three (`catCanBeOn`, an agent's reading). The packs are made again for them.

**A pier touches water** (GEN-051, 2026-12-02). A room named Pier, Jetty, Boat House, Dock
or Quay (`pierRooms` in `lib/data/settings.dart`) shares a wall with a water room (`waterRooms`:
Sea, Lake, Pond, Pool, River, Canal, Spring, Frozen Pond, Open Ice) on its own grid, at
two of its squares at least since that evening. The
owner: "A pier must touch water". The generator draws a scene again when it does not;
`checkShipped` refuses a case where it does not. The Workshop's Loading Bay is not one: it
is a yard for sleighs and wagons. *Why:* the sweep saw a Pier with no Sea beside it; of the
47 cases of the packs with a Pier, 24 had it away from the Sea or without one. *Why two
squares:* the map viewers saw a Pier of twenty squares that met the Sea at one, a wooden
plaza (hard-050); 11 cases had a Pier beside the water at one square only.

**A footbridge crosses water** (GEN-053, 2026-12-02). It lies in a room of water and the
square beyond each end is land: an outdoor room that is not water, never the grid's
outline or the wall of a room indoors. The owner: footbridges "must cross water". It is
listed only in rooms of water and is rare: it needs a strip of water three squares across
with land on both sides. *Why:* the viewers saw bridges on bare earth, planks floating in
the middle of a pond and bridges from a barn wall to a barn wall; none of the 48 of the
packs reached land at both ends.

**The rooms themselves** (GEN-054, GEN-055, 2026-12-02). An outdoor room reaches the
grid's outline, itself or through other outdoor rooms; a room of water has four squares
or more. The owner: "Rules for both". *Why:* the viewers saw a Bow walled in between the
Cabin and the Galley, a Lake inside the Cabin, Porches and Gardens as courtyards (39
cases), and Pools and Lakes of two or three squares (53 cases).

**Objects of one kind can be counted** (GEN-056, 2026-12-02). A room holds two objects of
a kind at most, and two long or cornered objects of a kind never share a side. Two
one-square objects of a kind may: the game draws them differently (APP-UX-013). *Why:* two
troughs side by side read as one tank, three beds as a dormitory; 517 cases had a room
with three or more of a kind and 139 a pair of long ones touching.

When a case has two grids, the grids take the setting's two grid names, and the rooms go
where those names allow (GEN-057, 2026-12-02): the table of which room stands on which
grid is in [GEN-057](requirements/gen/GEN-057.md). *Why:* the viewers saw snow, a Porch
and a Kitchen "Upstairs" and a grid titled "Paddock" without the Paddock (18 of the 34
cases of two grids).

The tables below are written from `lib/data/settings.dart` (last on the evening of
2026-12-02, after the map viewers' report, by `output/settings_tables.dart`, which reads
the data); `test/data/mapping_test.dart` checks
the list itself and every shipped case against it.

## The round of 2026-12-05: rooms for animals, furniture groups, shops, the room audit

**Rooms for animals** (GEN-071; owner, 2026-12-05: "I would like reindeer to not be
inside people buildings/house/cafe but they can be inside barn, etc."; ruling "Animal
places only"). `AreaSpec.animals` marks the rooms indoors where a Christmas reindeer may
stand: the Stable's Stalls, Hay Loft, Tack Room and Sleigh Shed, Grandma's Garage, the
Frozen Lake's Boat House (the Snow Train's Luggage Car was one until the night of
2026-12-05: owner, problem 105, no reindeer in the train; every room of the Snow Train is
now indoors and for people, so its cases cast no reindeer). Since the same night
(problem 106, "Ground-like things only") a reindeer is on nothing one sits on but the
ground-like things of `reindeerGround` in `lib/data/christmas.dart`: rugs, long rugs, hay
bales, logs, fallen trees, footbridges. Who stays where is
`CastMember.stays` in `lib/data/christmas.dart`: the four reindeer `animalPlaces`, Frosty
`outdoors` ("Never indoors"). *Why data, not names in code:* a room or a member added
later says it once, where it is defined.

**Furniture tops, vehicles, the tractor's seat** (owner, 2026-12-05, the evening).
`climbKinds` in `lib/data/settings.dart` (`KindSpec.climb`) names the furniture tops a cat
sits on although they block for people (GEN-073, "Cats climb", "Furniture tops": "we
should have a rule for cats to stay in places humans can't"): table, long table, dining
table, work table, pool table, tool bench, workbench, desk, corner desk, reception desk,
control desk, counter, kitchen corner counter, service desk, bar counter, kitchen worktop,
shelf, bookshelf, bookcase, wardrobe, trunk, trunk stack, cardboard box, crate, stall,
and (owner, the same evening: "Washing machine, Locker, Display case, Kiosk") washer,
locker, display case, kiosk.
Only a Cats case reads it (its `climb` line). `vehicleKinds` (`KindSpec.vehicle`) names
the vehicles no reindeer and no Frosty are on (GEN-071, "Never on any"): car, bus,
tractor, boat, canoe, lifeboat, rickshaw, wagon, sleigh, toboggan. `backSeatKinds`
(`KindSpec.backSeat`) the vehicles whose people sit only at the back (GEN-077, "People
seat, cats both"): the tractor. *Why names, like `landmarks`:* a name means the same in
every place, and a place added later needs no flag of its own.

**The new shop and room objects in their rooms** (owner, 2026-12-05: the sheets of
input/new26 "Cut all", docs/Art.md 12.49; the rooms of the approved room audit, "Approve
all", `output/audit_1205/objects_by_area.md`, and docs/Art.md 12.46 and 12.47, as listed in
`output/new26_check/placement.md`). *Why:* the general counter, display case, stove, shelf
and dining chair stood in rooms they do not fit, so the rooms did not read as themselves.

| Place (mode) | Room | Now |
|---|---|---|
| Home (D) | Bathroom | vanity unit in place of the wardrobe; washstand (see below) |
| Beach (D, C) | Cafe; Sand, Pier | corner cafe counter (must) in place of the kitchen corner counter; deckchair |
| City (D, C) | Cafe; Bank | corner cafe counter (must) in place of the kitchen corner counter; bank teller counter (must) and safe; the reception desk left (see below) |
| School (D, C) | Canteen | canteen counter (must) in place of the counter |
| Ship (D, C) | Bridge; Deck, Bow | ship wheel (must); deckchair |
| Camp (D) | Fire Ring; Tents, Field | camp chair; camp chair in place of the dining chair |
| Park (D, C) | Cafe | corner cafe counter (must) in place of the kitchen corner counter |
| Museum (D) | Gift Shop; Cafe | shop counter; corner cafe counter (must) in place of the kitchen corner counter |
| Cabin (X) | Pantry | larder shelves in place of the kitchen corner counter |
| Workshop (X) | Wrapping Room | wrapping table (its must) |
| Stable (X) | Tack Room | saddle rack (its must) |
| Village (X) | Bakery | bread oven (must) in place of the stove, pastry case (must) in place of the long table and the kitchen corner counter, bread rack in place of the shelf; each takes the code of what it replaced (36 in use) |
| Winter Town (X) | Toy Shop; Chocolate Shop | toy counter (must) in place of the service desk, toy shelf; praline counter (must) in place of the service desk, sweet jar shelf, chocolate fountain |
| Winter City (X) | Coffee House | coffee bar (must) in place of the service desk, coffee sacks (one can be on them), cake stand |
| Winter Park (X) | Cafe | corner cafe counter (must) in place of the kitchen corner counter |
| School (X) | Canteen | canteen counter (must) in place of the counter |
| Flower Market (C) | Flower Rows; Tulip Beds | flower stall (must) in place of the fruit stall; flower stall |
| Paris (C) | Bakery; Bookshop | pastry case in place of the long table, bread rack in place of the shelf, bread oven; shop counter |
| Cat Cafe (C) | Cafe Room | corner cafe counter |
| Rooftops (C) | Bakery | pastry case in place of the long table, bread rack in place of the shelf |
| Cairo, Indian Street, London (waiting) | Spice Lane; Tea Stall, Sweet Shop; Bookshop | spice sacks in place of the sack; spice sacks, shop counter; shop counter |

In Cats the counters, the safe and the flower stall are furniture tops (GEN-073), the
deckchair a seat; the ship wheel, bread oven and bread rack block a cat (the bread rack:
owner, 2026-12-05, cats stay off it).

**The Bathrooms and the Bank, later the same evening** (owner, 2026-12-05). *Why:* the
three places of the Bathrooms used all 36 kind codes, so the washstand had no room, and
the Bank had two desks. "Swap out small props": the bin and the paint pot left the Home
and Grandma's House, the ladder the cats' Home (each stood only in its Garage); the Home's
Bathroom has the washstand, Grandma's the vanity unit (in place of the wardrobe) and the
washstand, the cats' the vanity unit (in place of the wardrobe). The cats' Home has no
washstand: the ladder freed one code and the vanity unit took it (TODO 246). The Garages
keep their minimums (GEN-046): the Home's takes a cardboard box, Grandma's a sledge, the
cats' a cat tree (a long bench there left a slot of the Cats pack with no case). The
washstand, a wash table with a bowl and jug, is a furniture top a cat may sit on
(GEN-073). "Remove the desk": the reception desk left the City Bank; the bank teller
counter is its must.

**Furniture groups** (GEN-072; owner, 2026-12-05, problem 81: three tables in the Cafe; "I
would like the room to be more visually varied and more naturally looking"; ruling
"Furniture groups"). `furnitureGroups` in `lib/data/settings.dart`: a table or a long
table gets a stool beside it, a desk or a corner desk a stool (a chair or a stool, and
for a desk a chair, until the chair gave way to the stool on 2026-12-11), a sofa, long
sofa or corner sofa a rug or an armchair, each only where the room lists the partner. A
head with no free square for a partner is not laid. Measured over the packs: heads with a
partner beside them rose from 4 to 8 % to 100 %, cafes with three tables or more from 17
to none, kinds per room in every pack (`output/round_1205/before.txt`, `after.txt`).

**The shops of Winter Town and Winter City** (owner, 2026-12-05, problems 82 to 84: an old
stove, a museum display case and a bread counter in the Chocolate Shop, a bread counter in
the Coffee House; "we should use specific objects"). Until the shops' own drawings come
(praline counter, sweet-jar shelf, chocolate fountain, coffee bar, coffee-bean sacks, cake
stand, toy shelf: prompted by the art side), they hold kinds already drawn:

- the **Chocolate Shop**: table, stool, shelf, corner bench, long rug and the
  service desk, its must (was: table, chair, shelf, stove, counter, display case,
  corner bench; must counter or display case);
- the **Coffee House**: the service desk for the counter, must table or service desk;
- the **Toy Shop** lost its display case too, later the same day (problem 85, below;
  until then it kept it: problem 84 named only the Chocolate Shop's, docs/History.md).

Winter Town lost its stove and counter kinds, Winter City its counter (no room listed
them). Both rooms keep three long kinds and two of one square.

**The room audit of 2026-12-05** (`output/audit_1205/objects_by_area.md`, owner "Approve
all"). Applied the same day, with kinds already drawn, in all three modes (the five
Detective places the cats share follow): 31 removals and swaps and 3 additions in 24 rooms:

- Beach **Pier**: the indoor chair and side table out, the rope coil and the barrel of the
  Ship in;
- City **Shop**: the park bench out; **Bank**: the reception desk for the post-office
  service desk, and its must;
- Train and Snow Train: the wooden crate out of the **Engine**; the wooden corner bench
  out of **Second Class** (must: seat or seat pair table) and the **Dining Car**, which
  also lost the bread counter and the kitchen L and gained the seat pair table; the
  **Luggage Car** without the coat rail and the trunk (the trunk stack carries the look);
- Ship **Deck** and **Bow**, Camp **Fire Ring**: no indoor dining chair;
- Hotel **Bar**: the bar counter for the bread counter and the kitchen L, and its must;
- Cabin **Bedroom**: no office desk with a computer; Workshop **Mail Room** and Village
  **Post Office**: the mail sacks for Santa's toy sack; Stable **Tack Room**: no coat
  rail; Village **Bakery**: no museum case (its must is the stove and the counters until a
  bread oven is drawn); Village **Inn**: the bar counter for the bread counter; Winter
  Town **Town Hall**: the reception desk for the service desk; Winter City **Station
  Hall**: the trunk stack for the trunk;
- the waiting London **Pub** got the bar counter (in no pack).

No new name was needed: the kinds moved in (rope coil, barrel, reception desk, bar counter,
mail sacks, trunk stack, seat pair table) are named in every language already. The
Stable's snow bank took the letter `c` the coat rail left (a digit only where the letters
run out). The trains' rooms stay below the minimums (TODO 221).

**Waiting for a drawing** (the owner's rule of 2026-12-05: a room the fix would take below
its minimums, two kinds of one square and three long, or whose fix needs one of the
seventeen new objects, keeps its old kind until that drawing comes): the three
**Bathrooms** (Home, the cats' Home, Grandma's: the wardrobe, until a washstand and a
vanity unit); the **Cafes** of the Beach, City, Park, Museum and Winter Park (the kitchen
L, a corner cafe counter); the **Canteens** of both Schools (a canteen counter); the
Camp's **Tents** and **Field** (the chair, a camp chair); the Ship's **Bridge** (a ship's
wheel); the City **Bank**'s safe; the **Flower Rows** (a flower stall); the Paris and
Rooftops **Bakeries** and the Village Bakery's case (a pastry case) and stove (a bread
oven); the Cabin **Pantry** (larder shelves); the Workshop **Store Room** and the Toy
Shop (a toy shelf) and the **Wrapping Room** (a wrapping table); the **Tack Room** (a
saddle rack); the Cairo **Spice Lane** and the India **Tea Stall** (spice sacks, a chai
stall). Also waiting, for a name and not a drawing: the IT Office's **Reception** and the
Police **Front Desk** keep the service desk and the school desk, because the reception
desk reads too like the desk beside it (GEN-069) until those desks are the long desk
(drawn, `wide/long_desk`, not yet named in any language); the **Open Office**,
**Detectives** and the Arena's **Stage**, **Practice Room** and **Commentary Box** wait for
the long desk too.

**The display case leaves the shops** (owner, 2026-12-05, problem 85: "The museum display
case for the toy store still doesn't make sense"; ruled "Out now + toy counter"). The
display case is drawn as a museum case, a vase and a crown on velvet (`objects_long_19`),
so it stays only in the Museum's rooms (Hall, Gallery, Dino Room and the museum's own Gift
Shop, where a case of replicas reads as the museum's) and left every other room at once,
in all three modes, each room keeping three long kinds with drawings it already has:

| Mode | Place, room | Was | Now (long kinds) | Must |
|---|---|---|---|---|
| Detective and Cats (the City is shared) | City **Shop** | shelf, table, bookcase, clothes rack, display case, service desk | bookcase, clothes rack, service desk | shelf or clothes rack (was: or the display case) |
| Cats | Paris **Bakery** | counter, display case, kitchen corner counter | counter, kitchen corner counter, **long table** (with its chair, GEN-072) | counter or kitchen corner counter |
| Cats | Rooftops **Bakery** | counter, display case, kitchen corner counter | counter, kitchen corner counter, **long table** (a new kind of the Rooftops, drawn, with the display case's letter `x`) | counter or kitchen corner counter |
| Christmas | Winter Town **Toy Shop** | display case (its must), service desk, bookcase, long rug | service desk, bookcase, long rug | service desk (was: the display case) |
| Christmas | Winter City **Department Store** | display case, clothes rack, service desk | clothes rack, service desk, **long sofa** (with its armchair, GEN-072) | clothes rack or service desk (was: display case or clothes rack) |

The City, the Paris, the Rooftops, Winter Town and Winter City lost their display case
kind (no room lists it). The Village Bakery had lost it in the room audit. *Why a long
table in the bakeries:* a table where bread and cake are laid out and eaten is the one
drawn long kind a bakery has; the pastry case replaces it when drawn. *Why the long sofa in
the Department Store:* a seat for shoppers, which the armchair already beside it in the
room's list makes a corner (GEN-072). No room waits for the display case's sake: every room
had a drawn kind that fits. The **toy counter** (two squares, a wooden counter with a till,
closed toy boxes and blocks; docs/Art.md 12.47) is prompted; when it comes it becomes the
Toy Shop's must in place of the service desk (TODO 244). Measured on the packs made
again: cases with a display case 157 before, 41 after, all of the Museum (Detective packs);
259 of the 1800 cases changed (Detective 55, Cats 115, Christmas 89).

**The Rooftops' Fire Escape is the Balcony** (owner, 2026-12-05, problem 108: "Balcony
everywhere"). The area keeps its objects and its metal floor; its key in `lib/data/cats.dart`
is `Balcony`, and each language names it as a balcony (docs/features/Translation.md, "A
name means the same thing in every language"). *Why:* the Polish draft read the fire
escape as an exit ("Wyjście"), and a balcony is a word every language has for what the
drawing shows. The packs were made again for it (39 Cats cases name the Balcony). The same
day the object kind `clock` became a street clock in its names (a clock on a post in the
Clock Square, problem 103; English "street clock", Romanian "ceas stradal", "ceas de
perete", a wall clock, until then); its key is unchanged. And the Frozen Lake's Boat House
is a shed in three languages (owner, problem 101: Romanian "Hambar", "Hambar nu Hangar";
French "Remise", Polish "Szopa", approved; docs/features/Translation.md).

## Titles

**A case has no title** since 2026-12-11, night (owner, batch 6: "retire the case titles";
GEN-033); a place has no title words. What the titles were (the find with an adjective and
an area, the twelve title words of each place before 2026-12-03) is in docs/History.md.

## The settings

### Home — grids: Downstairs, Upstairs


**Arrangement (GEN-090, night of 2026-12-10):** a house round its hall. The Garden is a band
along one side; the Hall (Downstairs) or the Landing (Upstairs) a corridor one square wide
touching every room; the rooms rectangles (or an L) on its two sides, the Living Room the
largest (weight 3), Kitchen, Bedroom and Garage 2, the Bathroom 1, the Garage capped at six
squares; a door from every room to the hall and one from the house to the garden (GEN-091).
The same plan serves the cats' Home and Grandma's House, and since the night of 2026-12-11 the Apartment Building (spine Stairwell; Living Room 3, Bedroom and Cellar 2, Laundry 1 capped at four) and the Cat Cafe (spine Hall; Cafe Room 6, Play Room 4, Kitchen, Reading Nook and Nap Room 3), from the audit's sections 17 and 18. The towns (the City, Paris, the Village, Winter City) take the town variant of the same plan the same night: the street as the spine, outdoors, the squares and parks beside it (GEN-090 as amended). *Why:* the owner, 2026-12-10,
evening: rooms "rectangular, preferably, or L-shaped", "the Hall should connect rooms",
"the garage is still too big. The bedroom and bathroom could be larger"; ruled "a Hall
downstairs and a Landing upstairs".

**Variety in the house plan (GEN-090 as amended, 2026-12-11):** a house with a band outdoors
draws one of three plans round its spine: the corridor through the middle with the rooms on
its two sides (as before), the spine along an outer wall with three rooms or fewer side by
side beside it, each running the depth of the house, or one room across the whole depth of
the house at one end with the spine running from it and the other rooms round the spine. A
plan that does not fit gives way to the corridor; the towns keep their street through the
middle. *Why:* the owner, 2026-12-11, of `easy-070` (the Hotel, every room a band along
the lobby): "Detective Case 70 Easy has linear rooms which look a bit off, perhaps we should
have a vertical room too, for variety." Measured on the packs: the house grids of two rooms
or more whose every room ran the house's whole length were 63 of 946 (6.7%) before; after,
see docs/process/DoneLog.md (2026-12-11, more22).

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Kitchen | yes | kitchen corner counter, kitchen worktop | stool, table, shelf, plant, long table, kitchen corner counter, corner bench, kitchen worktop |
| Bedroom | yes | bed | stool, bed, rug, bookcase, wardrobe, long rug, corner desk |
| Bathroom | yes | bathtub | rug, plant, wardrobe, long rug, bathtub |
| Living Room | yes | corner sofa, sofa, long sofa | stool, rug, table, plant, long table, bookcase, corner sofa, sofa, long sofa, long rug, piano |
| Hall | yes | - | rug, plant, bookcase, long bench, wardrobe, long rug, clothes rack, bookshelf |
| Landing (Upstairs, two-grid cases only; the Hall's twin, night of 2026-12-10) | yes | - | the Hall's |
| Garden | no | plant, tree, hedge, flower bed, flower bush, apple tree | stool, table, plant, tree, hedge, long bench, fence, picnic blanket, flower bed, flower bush, apple tree |
| Garage | yes | car | car, ladder, crate, bin, paint pot, tool bench |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| stool | c | yes | 1 |
| bed | b | yes | 2 in a line |
| rug | r | yes | 1 |
| table | t | no | 1 |
| shelf | s | no | 1 |
| plant | p | no | 1 |
| tree | e | no | 1 |
| car | a | yes | 2 in a line |
| long table | l | no | 2 in a line |
| kitchen corner counter | n | no | 3 round a corner |
| bookcase | o | no | 2 in a line |
| hedge | h | no | 2 in a line, or 3 round a corner |
| corner sofa | f | yes | 3 round a corner |
| sofa | d | yes | 2 in a line |
| long sofa | g | yes | 3 in a line |
| long bench | i | yes | 3 in a line |
| fence | j | no | 3 in a line, across only |
| wardrobe | w | no | 2 in a line |
| long rug | u | yes | 3 in a line |
| picnic blanket | m | yes | 2 in a line |
| ladder | v | no | 3 in a line |
| clothes rack | x | no | 2 in a line |
| piano | y | no | 2 in a line |
| bathtub | z | yes (since 2026-12-07, problem 118) | 2 in a line |
| corner desk | 0 | no | 3 round a corner |
| corner bench | 1 | yes | 3 round a corner |
| flower bed | 2 | no | 3 round a corner |
| flower bush | 3 | no | 1 |
| apple tree | 4 | no | 1 |
| crate | 5 | no | 1 |
| bin | 6 | no | 1 |
| paint pot | 7 | no | 1 |
| kitchen worktop | k | no | 2 in a line |
| bookshelf | q | no | 1 |
| tool bench | 8 | no | 2 in a line |

### Beach — grids: North Beach, South Beach


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Sand | no | - | towel, sunbed, umbrella, palm, picnic blanket, volleyball net, surfboard, beach ball |
| Sea | no | - | boat, rock, canoe, raft, surfboard, air mattress, beach ball, swim ring, big rock |
| Pier | no | - | stool, table, fence, long bench, corner bench |
| Cafe | yes | table, counter, long table, kitchen corner counter | stool, table, counter, long table, kitchen corner counter, corner bench |
| Dunes | no | dune | towel, palm, rock, fence, picnic blanket, dune, beach grass |
| Rocks | no | rock, big rock | towel, rock, picnic blanket, big rock, rock pool |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| towel | w | yes | 1 |
| boat | b | yes | 2 in a line |
| sunbed | d | yes | 1 |
| umbrella | u | no | 1 |
| palm | p | no | 1 |
| rock | k | no | 1 |
| stool | c | yes | 1 |
| table | t | no | 1 |
| counter | n | no | 2 in a line |
| fence | f | no | 3 in a line, across only |
| long bench | l | yes | 3 in a line |
| canoe | a | yes | 2 in a line |
| long table | o | no | 2 in a line |
| kitchen corner counter | r | no | 3 round a corner |
| picnic blanket | i | yes | 2 in a line |
| raft | e | yes | 2 in a line |
| volleyball net | v | no | 3 in a line |
| surfboard | s | yes (since 2026-12-13) | 2 in a line |
| air mattress | m | yes | 2 in a line |
| corner bench | h | yes | 3 round a corner |
| beach ball | j | no | 1 |
| swim ring | q | yes | 1 |
| big rock | x | no | 2 in a line |
| dune | y | no | 1 |
| rock pool | g | no | 2 in a line |
| beach grass | z | no | 2 in a line |

### Forest — grids: East Woods, West Woods


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Clearing | no | - | bush, rock, log, fence, picnic blanket, log pile, fallen tree, bamboo |
| Pines | no | pine tree | rock, log, fence, log pile, fallen tree, pine tree |
| Lake | no | - | rock, boat, canoe, raft, footbridge, reeds, duck |
| Cabin | yes | - | stool, table, rug, bed, long table, wardrobe, corner bench |
| Path | no | - | bush, rock, log, fence, log pile, fallen tree |
| Cave | yes | rock, big rock | rock, log, log pile, big rock, campfire, stalagmites |
| Stream | no | plank bridge | plank bridge (two), waterfall (since 2026-12-19, GEN-109) |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| bush | u | no | 1 |
| rock | k | no | 1 |
| log | l | yes | 1 |
| boat | b | yes | 2 in a line |
| stool | c | yes | 1 |
| table | t | no | 1 |
| rug | r | yes | 1 |
| fence | f | no | 3 in a line, across only |
| bed | d | yes | 2 in a line |
| canoe | a | yes | 2 in a line |
| long table | o | no | 2 in a line |
| wardrobe | w | no | 2 in a line |
| picnic blanket | p | yes | 2 in a line |
| log pile | g | no | 3 in a line |
| raft | i | yes | 2 in a line |
| footbridge | j | yes | 3 in a line |
| fallen tree | n | yes | 3 in a line |
| corner bench | m | yes | 3 round a corner |
| reeds | s | no | 3 round a corner |
| pine tree | e | no | 1 |
| duck | q | no | 1 |
| big rock | v | no | 2 in a line |
| campfire | x | no | 1 |
| stalagmites | y | no | 2 in a line |
| waterfall | 0 | no | 1 (on the Stream, GEN-109) |
| bamboo | 1 | no | 2 in a line |

**The objects drawn and placed on 2026-12-11** (owner, by multiple choice: "the waterfall
in the Forest and the Park; the bamboo in the Park and the Forest"): the waterfall, one to
a room (a landmark, GEN-045), water that no cat stands on (GEN-081), on the Stream since
2026-12-19 (GEN-109; in the Lake until then); the bamboo in the Clearing.

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a forest along its path: the Path the spine, the Pines and the Clearing the bulk (weight 3), the Lake a block at an end, the Cabin with its door onto the path. *From:* the audit, section 4. **The Cave is a natural space** (`naturalRooms`, 2026-12-11): no door and no window, entered from the open air, lit by its candle wherever it lies (GEN-087, GEN-088, GEN-091 as amended). *Why:* the owner, 2026-12-11: "In case 108 Easy the cave should have no door and no window", then by multiple choice every natural space (caves, grottos, tents) so, lit by a candle or a lantern.

**The stream (GEN-094, 2026-12-11):** a Stream one square wide beside the path, the Cabin and the Cave on the path's side, crossed by two plank bridges, and never beside the Lake (GEN-096: where every line between the strips is beside it, the Lake changes places with an area of the open air away from the stream).

### City — grids: Old Town, New Town


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Street | no | car, lamp, bus | car, lamp, bin, hedge, long bench, fence, bus |
| Shop | yes | shelf, clothes rack | shelf, table, bookcase, clothes rack, service desk |
| Cafe | yes | table, counter, long table, kitchen corner counter | table, stool, counter, long table, kitchen corner counter, corner bench |
| Square | no | - | bench, lamp, tree, bin, hedge, long bench, bus, corner bench, flower bed |
| Bank | yes | service desk | table, stool, long bench, corner desk, service desk, long desk (code 0, 2 in a line, blocks; since 2026-12-11, owner: "the long desk in the offices") |
| Park | no | tree, hedge, flower bed | bench, lamp, tree, bin, hedge, long bench, fence, picnic blanket, flower bed |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| car | a | yes | 2 in a line |
| bench | n | yes | 1 |
| lamp | m | no | 1 |
| tree | e | no | 1 |
| shelf | s | no | 1 |
| table | t | no | 1 |
| stool | c | yes | 1 |
| bin | i | no | 1 |
| counter | k | no | 2 in a line |
| hedge | h | no | 2 in a line, or 3 round a corner |
| long bench | l | yes | 3 in a line |
| long table | o | no | 2 in a line |
| bookcase | b | no | 2 in a line |
| fence | f | no | 3 in a line, across only |
| kitchen corner counter | r | no | 3 round a corner |
| picnic blanket | p | yes | 2 in a line |
| clothes rack | d | no | 2 in a line |
| bus | u | yes | 3 in a line |
| corner desk | g | no | 3 round a corner |
| corner bench | j | yes | 3 round a corner |
| flower bed | w | no | 3 round a corner |
| service desk | q | no | 2 in a line |

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a town along its street: the Street the spine, outdoors, two squares wide from seven deep; the Shop, the Cafe and the Bank rectangles on its two sides, each with its own door onto the street (GEN-091); the Square and the Park (weight 3) blocks at the ends of the rows, on the grid's edge. *From:* the audit, section 5.

### Farm — grids: Farmyard, Fields


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Barn | yes | hay bale, cow, pig, trough | hay bale, tractor, cow, pig, ladder, trough, wagon |
| Field | no | - | hay bale, tractor, cow, fence, trough, wagon, hedge |
| Yard | no | - | hay bale, tractor, pig, fence, log pile, trough, wagon, hedge |
| House | yes | - | stool, table, bed, long table, sofa, wardrobe, corner bench |
| Pond | no | - | rock, boat, raft, footbridge, reeds, duck |
| Orchard | no | apple tree | hay bale, fence, picnic blanket, ladder, wagon, apple tree, crate, hedge |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| hay bale | h | yes | 1 |
| tractor | a | yes | 2 in a line |
| cow | o | no | 1 |
| pig | g | no | 1 |
| stool | c | yes | 1 |
| table | t | no | 1 |
| bed | b | yes | 2 in a line |
| rock | k | no | 1 |
| fence | f | no | 3 in a line, across only |
| long table | l | no | 2 in a line |
| boat | d | yes | 2 in a line |
| sofa | s | yes | 2 in a line |
| wardrobe | w | no | 2 in a line |
| picnic blanket | p | yes | 2 in a line |
| log pile | i | no | 3 in a line |
| ladder | r | no | 3 in a line |
| trough | u | no | 2 in a line |
| wagon | n | yes | 2 in a line |
| raft | j | yes | 2 in a line |
| footbridge | m | yes | 3 in a line |
| corner bench | q | yes | 3 round a corner |
| reeds | v | no | 3 round a corner |
| duck | e | no | 1 |
| apple tree | x | no | 1 |
| crate | y | no | 1 |
| hedge | z | no | 2 in a line, or 3 round a corner |

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a farmstead round its yard: the Yard the spine, outdoors and two wide, the Barn (weight 3) and the House beside it with their doors onto it (GEN-091); the Fields grid, with no yard, in two strips of blocks (Field 3, Orchard and Pond 2). The cats' Farm the same. *From:* the audit, section 6.

**The stream (GEN-094, 2026-12-11):** a Stream one square wide across the Fields (on one grid, between the yard and the fields), crossed by two plank bridges, never beside the Pond (GEN-096, 2026-12-11). The cats' Farm the same.

### School — grids: Ground Floor, First Floor


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Classroom | yes | desk, blackboard, corner desk | desk, stool, bookcase, long bench, blackboard, corner desk, bookshelf |
| Library | yes | bookcase, bookshelf | desk, stool, table, bookcase, long sofa, corner desk, bookshelf |
| Gym | yes | mat, volleyball net | mat, long bench, volleyball net, corner bench, ball basket |
| Hall | yes | - | stool, table, bookcase, long bench, long rug, clothes rack, corner bench, bookshelf |
| Canteen | yes | table, long table, counter | stool, table, long table, long bench, counter, corner bench |
| Yard | no | - | bench, tree, bin, hedge, long bench, fence, volleyball net, flower bed |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| desk | d | no | 1 |
| stool | c | yes | 1 |
| mat | m | yes | 1 |
| bench | n | yes | 1 |
| tree | e | no | 1 |
| table | t | no | 1 |
| bin | i | no | 1 |
| bookcase | o | no | 2 in a line |
| long table | l | no | 2 in a line |
| hedge | h | no | 2 in a line, or 3 round a corner |
| long bench | b | yes | 3 in a line |
| counter | u | no | 2 in a line |
| long sofa | g | yes | 3 in a line |
| fence | f | no | 3 in a line, across only |
| long rug | r | yes | 3 in a line |
| clothes rack | a | no | 2 in a line |
| blackboard | k | no | 2 in a line |
| volleyball net | v | no | 3 in a line |
| corner desk | j | no | 3 round a corner |
| corner bench | p | yes | 3 round a corner |
| flower bed | w | no | 3 round a corner |
| bookshelf | q | no | 1 |
| ball basket | s | no | 1 |

**Arrangement (GEN-090, night of 2026-12-11):** a school round its hall: the Hall a corridor touching every room, the Gym the largest room (weight 3), Classroom, Library and Canteen 2, the Yard a band along one side; doors as a tree from the hall, one onto the yard (GEN-091). The Christmas School takes the same plan. *From:* the arrangement audit of 2026-12-10, section 8.

### Train — grids: Front Cars, Rear Cars

**A train station (GEN-100, 2026-12-12):** the Train, the Snow Train and the Steam Train
are stations seen from above. *Why (owner, 2026-12-11, night):* "Perhaps we should go for
"Train station" in which to have trains like vertical sauseges 1 square wide and long with
cars separate and with railroad tracks design and platforms and station buildings and
such"; ruled the same night on the mock boards (`output/scratch/more35/`): all four
layouts, the generator varying between them; all three trains; the engine's front square
its drawn nose, its back square the cab; an empty track no area.

- **The tracks** run down the grid or across it: the train's two squares deep (its cars'
  two lanes), an empty one one square deep: one track with the train on it (mock A, or C
  across), or two side by side with an island platform between, the train on one and the
  other empty (B, on a grid six or more wide). *Why two deep (owner, 2026-12-12, option A of
  `output/scratch/more48/`):* "only one makes it hard to distinguish the objects within each
  car"; one square wide from the night of 2026-12-11 until then (docs/History.md). *Why the
  empty track one deep (agent's choice, 2026-12-12):* a line of an empty track keeps only the
  building's square, and two such lines would want two people on that one row.
- **The train** stands on its track as at a terminus: its last car at the buffer stops by
  the building, then the cars, each an area of its own, two squares wide and three long (two
  long for one car more where the track has only that left; mock D's long cars on every
  grid): **1st Class**, **2nd Class**, the **Buffet**, the **Sleeper**, the **Baggage Van**;
  and the **Engine** at the far end, two by two: its cab coupled to the cars, the `driver
  seat` on one square of it and the other bare, and the `train nose` across its front line,
  one object of two squares, nobody on it, facing out along the open track. A runner is drawn
  down each car's aisle. What is left of the track beyond the engine, and an empty track,
  are no squares at all (`---`): rails as scenery, nobody stands there.
- **A grid of four** with the engine has no building: its track then holds the engine and a
  short car (2 x 2) from edge to edge, where with the building's band it would hold the
  engine alone (agent's choice, 2026-12-12: a train, not a lone engine, on every grid; the
  second grid of a case of two, with no engine, keeps its building and a long car). *Why (the board review of
  2026-12-12):* with the Engine first by the building, as built that night, its nose
  faced straight into the building's wall; a real terminus has its buffer stops at the
  building and the engine at the far end facing out (docs/History.md).
- **The building** is a band one square deep across the tracks' end: the **Ticket Hall**,
  the **Waiting Room**, the **Station Cafe**, the **Parcels**, the **Cloakroom**, each two
  squares wide or more; those the band does not take stand beyond the platforms.
- **The platforms** (**Platform 1**, **2**, **3**, numbered across the grid) run along the
  tracks, two squares wide at most; beyond them the **Garden** and the **Forecourt**
  (beyond a track with no platform left for it, only these two: a room there would have
  nothing outdoors to open onto). A room of the building lays its things by the tracks
  first, keeping its squares by the platforms bare for its door.
- **Doors:** each room of the building opens onto a platform beside it, else the yard,
  else a neighbour in the band, else from a bare square of its own onto the outdoors beside it; the cars have
  no door (couplers join them); windows on the cars' long sides (GEN-087).
- **In a car** things stand on half its squares at most, so that each reads clearly, and
  a square still holds a person; a thing lies along one lane, never across the aisle; two of
  a kind never stand in a row along one lane, and touch across the aisle only face to face
  (the same stretch of the car, one on each lane). *Why (owner, 2026-12-12):* "in a 2-wide
  car, two of a kind may face each other across the aisle (never two in a row along one
  side)". Until then a car one square wide could be filled end to end.
- No corner of a station's grid is cut (the irregular slot draws it whole): its missing
  squares are its tracks.

The names avoid a word shared with an object of the place in any language (the
area-names test): the Buffet beside the dining table, the Cloakroom beside the luggage
rack, the Baggage Van beside the mail bags; the platforms have a park bench and no
postbox; the Forecourt a phone box and no car.

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Engine | yes (a car) | train nose, driver seat (both, laid by the plan) | train nose, driver seat |
| 1st Class | yes (a car) | train seat, seat pair table | train seat, small table, suitcase, seat pair table, luggage rack |
| 2nd Class | yes (a car) | train seat, seat pair table | train seat, suitcase, seat pair table, luggage rack |
| Buffet | yes (a car) | dining table | dining table, small table, serving trolley, seat pair table, candle |
| Sleeper | yes (a car) | bunk berth | bunk berth, suitcase, reading lamp |
| Baggage Van | yes (a car) | mail sacks, suitcase | trunk stack, mail sacks, suitcase, luggage rack |
| Ticket Hall | yes | till counter, plant | till counter, plant, clock |
| Waiting Room | yes | train seat, clock | train seat, plant, stool, clock |
| Station Cafe | yes | coffee bar, stool | coffee bar, stool, small table, pastry case |
| Parcels | yes | cardboard box | cardboard box, crate, mail sacks, trunk stack |
| Cloakroom | yes | locker | locker, suitcase, trunk stack |
| Platform 1, 2, 3 | no | street lamp | street lamp, park bench, clock, kiosk, suitcase, bin |
| Garden | no | flower bush, tree | flower bush, tree, bush, park bench |
| Forecourt | no | phone box | phone box, street lamp, bin |

The Snow Train: the same plan under snow (snowy platforms and forecourt, a garden of snow;
the lantern for the street lamp, the barrier, pine tree, snow pile, snow bank, log, sledge,
a fir tree in the Buffet, sacks in the Baggage Van and the Parcels); Frosty and the
reindeer stand on its platforms, garden and forecourt (GEN-071). The Steam Train: the
Train's lists, its own drawings (a steam engine's nose, `vintage/wide/train_nose_*`).

**No sofa, double bed, rug or long wooden bench in a train** (owner, 2026-12-03,
`input/problem52.jpeg`, `problem60.jpeg`): the bed, sofa, long sofa, rug, long rug and long
bench left both trains (this one and the Snow Train), and First Class took the clothes rack
(a coat rack). The train's own objects (`trainKinds` in `lib/data/settings.dart`, the same in
both trains), written as prompts by agent ART, were drawn the same afternoon
(`input/new17`): the bunk berth two squares like the bed, the paired seats two squares (a
seat in each, a little table across the join), both to be on and both with a back
(`backedKinds`: the berth's is the carriage wall, the seats' the window); the luggage rack
and the dining table one square each, blocking. For a few hours the Sleeper waited for its
berths outside the packs (GEN-064). The bunk berth's lying drawing is a little short (about
a fifth of each end square bare), kept for the owner to judge. Below the minimum of three
long kinds: both trains' Engine (log pile, coal heap), First Class (clothes rack, paired
seats), Second Class (corner bench, paired seats) and Sleeper (bunk berth, wardrobe).
The Luggage Car was below it too (ladder, clothes rack) until 2026-12-04.

**The train's second objects** (owner, 2026-12-03 evening, by multiple choice: "add train
objects so train rooms reach three long kinds (two squares or more) per room; prompts now,
the rule waits for the drawings"). Prompts written that evening (`docs/Art.md` 12.31);
drawn and accepted on 2026-12-04 (`input/new19`, 12.33), they joined both trains the same
day (`trainKinds`, codes a, n, b, f in both) and the packs were made again:

| Object | Room | Can be on it | Squares | Back |
|---|---|---|---|---|
| trunk stack, shown as "pile of trunks" | Luggage Car | no | 2 in a line | none drawn (the drawings are piles seen from the front corner) |
| mail sacks, shown as "mail bags" (a plural: "some mail bags") | Luggage Car | yes | 2 in a line | none |
| bar counter (a long bar with stools) | Dining Car | no | 2 in a line | the wall behind the bar (`backedKinds`) |
| serving trolley | Dining Car | no (the art side's choice; the owner gave one square only) | 1 | none |

With them the Luggage Car has four long kinds (ladder, clothes rack, trunk stack, mail
sacks). The Dining Car already listed four long or cornered kinds (counter, long table,
kitchen corner counter, corner bench); the bar is a fifth there. The Engine, First Class, Second
Class and Sleeper stay below three long kinds (two each); the owner's ruling named only
these two rooms. Several of the new drawings are short for their two squares (trunk stack
all four, mail sacks standing, bar lying: `docs/Art.md` 12.33); owner, 2026-12-04, by
multiple choice: "Ask again" (sheet `objects_long_67`, 12.35); the short ones stay in use
until it is accepted.

**Names** (owner, 2026-12-04, by multiple choice: '"pile of trunks" / "mail bags"'): the
kind ids stay `trunk stack` and `mail sacks` (the codes, the files and every case keep
them); English shows "pile of trunks" and "mail bags" (`enObjects`; "mail bags" in
`enPlurals`: "some mail bags", "any mail bags"); "bar counter" and "serving trolley" (US
"serving cart") approved. The other languages follow: the mail bags are a plural where
the language has one (es "sacas de correo", fr "sacs postaux", pl "worki pocztowe", pt
"sacos de correio"; Romanian keeps "grămadă de saci poștali", its object names having no
plural form), all agent drafts (TODO 142).

**The Engine, modern** (owner, 2026-12-04, problem 66:
"the stove doesn't make sense to be inside the locomotive ... modern locomotive controls in
1 tile, several variants, display with joystick, some panel with buttons, a train driver
chair"; rulings "Control desk + driver seat" and "Modern in both trains"). Prompts
written that day (`docs/Art.md` 12.34, 12.35); drawn and accepted the same day
(`input/new20`, sheets `objects_train_3` and `objects_long_68`, `docs/Art.md` 12.39), they
joined BOTH trains (`trainKinds`, GEN-064): the stove, the coal heap and the log pile left
the Engine and both trains (their codes i, p, q went to the three new kinds; the coal heap
is in no place now); the control desk is the Engine's must (the Engine must show one); the
driver's seat and the console joined it; the packs and books were made again. Names
(proposed copy, waiting for the owner): English "control desk", "driver's seat" (`enObjects`;
the id is `driver seat`), "control console"; drafts in the other languages (TODO 142).

| Object | Room | Can be on it | Squares | Variants |
|---|---|---|---|---|
| control desk (a modern driver's desk) | Engine, its must | no | 1 | 3: screen and joystick; buttons and dials; levers and gauges |
| driver seat (the driver's chair) | Engine | yes, like a seat | 1 | 2 |
| control console (the driver's long console along the front window; its back the window, top lying, left standing) | Engine | no | 2 in a line | 2, lying and standing |

The console (owner, 2026-12-04, by multiple choice: "Long control console"): with the log
pile and the coal heap gone the Engine would keep no long kind, so a two-square console
along the front window keeps one (sheet `objects_long_68`, `docs/Art.md` 12.35; a backed
kind when it joins). With it the Engine has one long kind, still below the three of
GEN-046: it stays in that rule's exception.

The game draws all three control desks (`oneSquareDrawings` and `variantsOf` in
`lib/widgets/art.dart`, APP-UX-013, since 2026-12-04): in an Engine they take the first,
second and third drawing in turn, and touching ones differ.

### Ship — grids: Upper Deck, Lower Deck

The deck hatch took the rope coil's place on the Deck, the Bow and the Beach's Pier on
2026-12-11, and in the Ocean Liner (its copy): the owner, "The rope still looks like shit.
Maybe we can draw something else instead?", then by multiple choice the deck hatch. One can
be on it ("Bea is on the hatch."), as on the rope; its drawings `objects/deck_hatch.png` and
`_2` hold the rope's until the new ones are drawn.


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Deck | no | - | stool, crate, barrel, long bench, corner bench, deck hatch, anchor winch, lifeboat |
| Bridge | yes | - | stool, table, long bench, corner desk, corner bench |
| Cabin | yes | bed | stool, bed, table, rug, wardrobe, long rug, corner desk |
| Galley | yes | kitchen corner counter, kitchen worktop | stool, barrel, table, long table, kitchen corner counter, corner bench, kitchen worktop |
| Hold | yes | crate, barrel | crate, barrel, ladder, cargo pallet, cargo net |
| Bow | no | - | stool, barrel, long bench, corner bench, deck hatch, anchor winch |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| stool | c | yes | 1 |
| bed | b | yes | 2 in a line |
| crate | k | no | 1 |
| barrel | l | no | 1 |
| deck hatch | p | yes | 1 |
| anchor winch | a | no | 1 |
| table | t | no | 1 |
| rug | r | yes | 1 |
| long bench | n | yes | 3 in a line |
| long table | g | no | 2 in a line |
| kitchen corner counter | e | no | 3 round a corner |
| wardrobe | w | no | 2 in a line |
| long rug | d | yes | 3 in a line |
| ladder | f | no | 3 in a line |
| corner desk | s | no | 3 round a corner |
| corner bench | h | yes | 3 round a corner |
| kitchen worktop | i | no | 2 in a line |
| cargo pallet | j | no | 2 in a line |
| cargo net | m | no | 3 in a line |

No boat on a ship's deck (owner, 2026-12-04, problem 79: "for the decks i think we
shouldn't show boats ... like rope"; "Yes, no boat on any deck"): the lifeboat left the Deck
and the Bow, and so the Ship; a coil of rope (one can be on it, a cat too) and an anchor winch
(it blocks, a cat too) stand there instead, drawn on `objects_deck` (docs/Art.md 12.42,
12.43). Players read them as "rope" and "anchor" (Romanian "frânghie", "ancoră"); the ids keep
the drawings' names. The Deck and the Bow had two long kinds since (the long bench, the
corner bench).

**The lifeboat back on the Deck** (owner, 2026-12-11, by multiple choice: "the lifeboat back
on the Ship's Deck"): code q, two in a line, one can be on it (a cat too, as on the boat), a
landmark. The Deck has three long kinds again; the Bow stays without it.

**One ship's wheel per room** (owner, 2026-12-11, `input/4`, on a Bridge with two: "there
shouldnt be 2 timone in the same room on the boat. The boats could have 'timone' though"):
the ship's wheel is a landmark (GEN-045).

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a ship along its deck: the Deck the spine, outdoors and two wide, the Bridge and the Bow beside it; the Lower Deck, with no deck of its own, in two strips (the Hold 3, the Cabin and the Galley 2). *From:* the audit, section 10.

### Camp — grids: Lakeside, Hillside


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Fire Ring | no | campfire | log, campfire, rock, stool, long bench, picnic blanket, log pile, fallen tree |
| Tents | no | tent | tent, stool, picnic blanket, log pile, fallen tree |
| Lake | no | - | canoe, rock, boat, raft, footbridge, reeds, duck, swim ring |
| Woods | no | tree, pine tree | log, tree, rock, fence, log pile, fallen tree, pine tree |
| Field | no | - | table, stool, long table, fence, picnic blanket, volleyball net, hedge |
| Kitchen | yes | kitchen corner counter, kitchen worktop | table, stool, long table, kitchen corner counter, corner bench, kitchen worktop |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| tent | n | yes | 1 |
| log | l | yes | 1 |
| canoe | b | yes | 2 in a line |
| tree | e | no | 1 |
| campfire | f | no | 1 |
| rock | k | no | 1 |
| table | t | no | 1 |
| stool | c | yes | 1 |
| long table | o | no | 2 in a line |
| long bench | u | yes | 3 in a line |
| boat | a | yes | 2 in a line |
| fence | d | no | 3 in a line, across only |
| kitchen corner counter | g | no | 3 round a corner |
| picnic blanket | p | yes | 2 in a line |
| log pile | i | no | 3 in a line |
| raft | h | yes | 2 in a line |
| footbridge | j | yes | 3 in a line |
| fallen tree | m | yes | 3 in a line |
| volleyball net | v | no | 3 in a line |
| hedge | z | no | 2 in a line, or 3 round a corner |
| corner bench | q | yes | 3 round a corner |
| reeds | s | no | 3 round a corner |
| duck | w | no | 1 |
| swim ring | x | yes | 1 |
| pine tree | y | no | 1 |
| kitchen worktop | r | no | 2 in a line |

### Hotel — grids: Ground Floor, First Floor


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Lobby | yes | - | stool, sofa, plant, corner sofa, long sofa, long rug, piano, reception desk, long desk |
| Suite | yes | bed | bed, stool, plant, wardrobe, long rug, corner desk |
| Attic | yes | bed | bed, stool, sofa, table, wardrobe, long rug |
| Bar | yes | counter, kitchen corner counter | stool, sofa, table, counter, kitchen corner counter, long sofa, piano, pool table |
| Pool | no | air mattress, diving board, swim ring | air mattress, diving board, swim ring, beach ball, lane rope |
| Kitchen | yes | kitchen corner counter, kitchen worktop | stool, table, kitchen corner counter, long table, corner bench, kitchen worktop |
| Garden | no | plant, tree, hedge, flower bed, flower bush | stool, plant, tree, hedge, long bench, picnic blanket, flower bed, flower bush |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| bed | b | yes | 2 in a line |
| stool | c | yes | 1 |
| sofa | o | yes | 2 in a line |
| table | t | no | 1 |
| plant | p | no | 1 |
| tree | e | no | 1 |
| counter | k | no | 2 in a line |
| kitchen corner counter | r | no | 3 round a corner |
| corner sofa | f | yes | 3 round a corner |
| hedge | h | no | 2 in a line, or 3 round a corner |
| long sofa | l | yes | 3 in a line |
| long table | n | no | 2 in a line |
| long bench | g | yes | 3 in a line |
| wardrobe | w | no | 2 in a line |
| long rug | a | yes | 3 in a line |
| picnic blanket | i | yes | 2 in a line |
| piano | j | no | 2 in a line |
| pool table | m | no | 2 in a line |
| air mattress | s | yes | 2 in a line |
| diving board | v | yes | 2 in a line |
| corner desk | q | no | 3 round a corner |
| corner bench | x | yes | 3 round a corner |
| flower bed | y | no | 3 round a corner |
| swim ring | u | yes | 1 |
| beach ball | z | no | 1 |
| flower bush | 1 | no | 1 |
| kitchen worktop | 0 | no | 2 in a line |
| lane rope | 2 | no | 3 in a line |
| reception desk | 3 | no | 2 in a line |
| long desk | 6 | no | 2 in a line |

The long desk in the Lobby, the hotel's office beside the reception desk, since 2026-12-11
(owner, by multiple choice: "the long desk in the offices"; a desk top a cat climbs,
GEN-073, and it stands with a chair, GEN-072).

**Arrangement (GEN-090, night of 2026-12-11):** a hotel round its lobby: the Lobby (Ground Floor) a corridor touching every room, the Suite the largest room (weight 5), the Attic and the Bar 4, the Kitchen 3 and capped at six squares; the Garden and the Pool share the band along one side. Upstairs, with no lobby, the rooms stand side by side with doors in a chain. *From:* the audit, section 12.

### Park — grids: North Park, South Park


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Lawn | no | - | bench, tree, bush, hedge, long bench, fence, picnic blanket, flower bed, park bench, bamboo |
| Playground | no | swing, slide, seesaw | bench, swing, long bench, fence, slide, seesaw, hedge |
| Pond | no | - | boat, raft, footbridge, reeds, duck, rock |
| Path | no | - | bench, bush, hedge, long bench, fence, flower bed, park bench |
| Rose Garden | no | flower bush | bench, fountain, hedge, long bench, corner bench, flower bed, flower bush, bamboo |
| Cafe | yes | table, counter, long table, kitchen corner counter | table, stool, counter, long table, kitchen corner counter, corner bench |
| Stream | no | plank bridge | plank bridge (two), waterfall (since 2026-12-19, GEN-109) |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| bench | n | yes | 1 |
| tree | e | no | 1 |
| bush | u | no | 1 |
| fountain | f | no | 1 |
| swing | w | yes | 1 |
| boat | b | yes | 2 in a line |
| table | t | no | 1 |
| stool | c | yes | 1 |
| hedge | h | no | 2 in a line, or 3 round a corner |
| long bench | l | yes | 3 in a line |
| counter | k | no | 2 in a line |
| long table | o | no | 2 in a line |
| fence | a | no | 3 in a line, across only |
| kitchen corner counter | r | no | 3 round a corner |
| picnic blanket | p | yes | 2 in a line |
| raft | d | yes | 2 in a line |
| footbridge | i | yes | 3 in a line |
| slide | s | yes | 2 in a line |
| seesaw | g | yes | 2 in a line |
| corner bench | j | yes | 3 round a corner |
| flower bed | m | no | 3 round a corner |
| reeds | q | no | 3 round a corner |
| duck | v | no | 1 |
| rock | x | no | 1 |
| flower bush | y | no | 1 |
| park bench | 1 | yes | 3 in a line |
| waterfall | 2 | no | 1 (on the Stream, GEN-109) |
| bamboo | 3 | no | 2 in a line |

**The objects drawn and placed on 2026-12-11** (owner, by multiple choice: "the park bench
in the Park; the waterfall in the Forest and the Park; the bamboo in the Park and the
Forest"): the park bench of green slats on the Lawn and the Path (and on Winter Park's
Snowy Lawn and Snowy Path, code 0), the waterfall on the Stream since 2026-12-19 (GEN-109;
in the Pond until then; a landmark, GEN-045; water no cat stands on, GEN-081), the bamboo on the Lawn and in the Rose Garden. The park bench
and the plain bench are "bench / park bench" in the languages whose names hold the same
word (GEN-069, `waitingForTheOwner`), as the bench and the long bench are.

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a park along its path: the Path the spine, outdoors and one wide, the Lawn the bulk (weight 4), the Pond, the Playground and the Rose Garden blocks beside it, the Cafe with its door onto the path. Winter Park the same along its Snowy Path. *From:* the audit, section 13.

**The stream (GEN-094, 2026-12-11):** a Stream one square wide, a whole row or column beside the path or between the strips, with every room indoors on one side, crossed by two plank bridges (Winter Park: a Frozen Stream), never beside the Pond or the Frozen Pond (GEN-096, 2026-12-11).

### Museum — grids: Ground Floor, First Floor


| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Hall | yes | - | statue, plant, long bench, long rug, display case, corner bench, fallen pillar |
| Gallery | yes | statue, vase, display case | statue, vase, long bench, long rug, display case, corner bench, fallen pillar |
| Dino Room | yes | skeleton | skeleton, plant, long bench, display case, corner bench |
| Gift Shop | yes | display case | vase, plant, long bench, bookcase, display case, service desk |
| Cafe | yes | table, counter, long table, kitchen corner counter | stool, table, plant, counter, long table, kitchen corner counter, corner bench |
| Garden | no | plant, hedge, flower bed, flower bush | bench, statue, plant, long bench, hedge, fence, flower bed, flower bush |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| bench | n | yes | 1 |
| statue | u | no | 1 |
| vase | v | no | 1 |
| skeleton | o | no | 1 |
| stool | c | yes | 1 |
| table | t | no | 1 |
| plant | p | no | 1 |
| counter | k | no | 2 in a line |
| long bench | l | yes | 3 in a line |
| hedge | h | no | 2 in a line, or 3 round a corner |
| bookcase | b | no | 2 in a line |
| long table | g | no | 2 in a line |
| fence | f | no | 3 in a line, across only |
| kitchen corner counter | r | no | 3 round a corner |
| long rug | a | yes | 3 in a line |
| display case | d | no | 2 in a line |
| corner bench | e | yes | 3 round a corner |
| flower bed | w | no | 3 round a corner |
| flower bush | i | no | 1 |
| service desk | j | no | 2 in a line |
| fallen pillar | r | yes | 3 in a line |

The fallen pillar in the Hall and the Gallery since 2026-12-11 (owner, by multiple choice:
"the fallen pillar in the Museum"): a stone column lying, drawn to be sat on like the
fallen tree (docs/Art.md 12.11).

## The Vintage places (2026-12-11; in no pack since 2026-12-12)

The owner, 2026-12-11, by multiple choice on the concept
`output/concepts/period_model_2026-12-11.md`: a place in a second period is **a copy with
a base** (GEN-095), as the winter places are copies; Vintage grids join the difficulty tabs
by **plain rotation**; **Detective and Cats** get Vintage places (Christmas stays
Storybook; **amended the same day: Detective only**, the owner: "We shouldn't have cats
neither in the Ocean Liner, nor the train, nor the hotel"); the first are **the Steam Train, the Ocean Liner and the Grand Hotel**, copies
of the Train, the Ship and the Hotel, each with **a name of its own**; a Vintage place may
change its floors, table tops, light and place strip besides its pictures, and keeps the
people's heads and the finds of its mode; the case list does not mark the period (the place's name
says it).

**How a copy is written.** `lib/data/vintage.dart`: `periodCopy(base, id:, name:, rooms:,
addKinds:, dropKinds:)` takes the base's grid names, plan, rooms and kinds, with their
codes, and changes only what it lists; the copy's `base` names its base. It takes the
base's floors (`floorOf`) and, until it has its own, the base's place strip
(`placeTopOf`). Its period is in `lib/data/periods.dart` (Vintage). *Why:* a fix to the
Train's rooms reaches the Steam Train, and what the period changes reads at a glance.

**Parked for History (2026-12-12).** The owner took the three out of every pack before
bravo: they come back later in a new fourth mode, History, after bravo (TODO.md). Their
data (`lib/data/vintage.dart`) and drawings (`assets/art/vintage/`) stay; they are in
`allSettings` and in no pack: `settings` is the twelve places of today, `catSettings` the
cats' twelve, and the books have no Vintage chapter. The same day, before widening it, the
owner had said "the Steam Train and Grand Hotel do NOT belong in Cats", already so since
the amendment of 2026-12-11. *Why:* a period is to be a mode of its own. From 2026-12-11
the three took turns after the twelve in Detective (`settings[(n - 1) % 15]`) and took
the Detective book's Train, Ship and Hotel chapters; for a few hours that day they were in
Cats too. The cat table (GEN-070) still has rows for the Train's and the Hotel's kinds from
those hours; they stand in no Cats place and decide nothing.

| Place (id) | Base | Grids | What it changes | Names (en, de, es, fr, it, pl, pt-BR, pt-PT, ro), agent drafts but English |
|---|---|---|---|---|
| Steam Train (`train_vintage`) | Train | Front Cars, Rear Cars | the Engine: train seat, driver's seat and the **coal heap** (code h, 2 in a line, blocks; drawn, `wide/coal_heap*`), at least one of the heap and the seat (its must: the heap alone left an Easy book slot with no case in 1500 draws, the seat alone drew no heap in 152 cases); no control desk or console (screens and joysticks); not the stove (owner, 2026-12-04: "the stove doesn't make sense to be inside the locomotive") | Steam Train, Dampfzug, Tren de vapor, Train à vapeur, Treno a vapore, Pociąg parowy, Trem a Vapor, Comboio a Vapor, Tren cu aburi |
| Ocean Liner (`ship_vintage`) | Ship | Upper Deck, Lower Deck | a **trunk** (u) in the Cabin and the Hold, a **suitcase** (v) in the Cabin | Ocean Liner, Ozeandampfer, Transatlántico, Paquebot, Transatlantico, Transatlantyk, Transatlântico, Transatlântico, Transatlantic |
| Grand Hotel (`hotel_vintage`) | Hotel | Ground Floor, First Floor | a **serving trolley** (7, the tea trolley) in the Lobby and the Bar, a **suitcase** (8) and a **trunk** (9) in the Lobby | Grand Hotel, Grandhotel, Gran Hotel, Grand Hôtel, Grande Albergo, Wielki Hotel, Grande Hotel, Grande Hotel, Marele Hotel |

**The drawings they keep.** The drawings in the shared folders that day are the old ones,
and the period audit (`output/concepts/period_audit_2026-12-11.md`, "Proposed swaps")
makes them modern. Those the three use were copied (not moved) into
`assets/art/vintage/objects/` and `assets/art/vintage/wide/` under the same names
(`vintageKeptKinds`): the suitcase, the trunk, the serving trolley, the dining table (with
its blank), the crate and the barrel (one square, two drawings each), the trunk stack, the
mail sacks and the reception desk (every way). Their own place strips, Vintage floors,
table tops and light are not drawn or chosen yet: they show their bases'.

## Known rough edges (2026-11-24)

- Room names the audit of 2026-12-01 flags and the ruling does not settle: the ship's
  Bridge (a child reads a bridge), Galley and Bow, the Cabin's Parlour, the Stable's Tack
  Room, Paddock and Stalls ("stall" is also the Village's market stall)
  (`output/room_audit_2026-12-01.md`, "Flags"). For the owner. (The Camp's Field, flagged
  for sharing the Farm's soil, is grass since 2026-12-02.)
- An object that blocks must be a real obstacle. The Train's lamp was not, so it is a
  suitcase since 2026-11-25; the City's lamp is a lamp post and stays.
- No area keeps an object that is a stretch to reach three long ones (owner, 2026-12-02:
  "Please remove all the misfits"); the rooms that fall short wait for drawings (above,
  "Rooms below the minimums").

## Adding a setting

1. Add a `SettingDef` to `lib/data/settings.dart`: id, name, two grid names, at least six
   areas (a two-grid case needs areas for both grids), and objects with unique one-character
   codes (letters first; a digit when the letters run out), three long or cornered ones
   at least in every area, and for every area named after a thing its `must` set
   (GEN-048). Include at least three objects a person can be on (two-square ones count) and three
   that block (the Museum has two to be on, bench and chair: the one exception,
   2026-11-25), and make
   sure both indoor and outdoor areas (if the setting has both) have objects that fit them.
2. Check the names against the naming rule above.
3. Add the setting to this file and its sprites to `docs/Art.md`.
4. Regenerate the packs (`docs/Levels.md`). Settings rotate through the slots by position in
   the list (slot number modulo the number of settings), so **adding, removing or reordering
   a setting moves most slots to a different place and changes most cases**. That is
   acceptable before release and a content change after it.

## The Christmas places (added 2026-11-26)

Christmas mode (`docs/features/Modes.md`) has twelve places of its own in
`lib/data/christmas.dart` (`christmasSettings`; four on 2026-11-26, the first four, tabled
below; eight more since 2026-12-02, GEN-061), in a list apart from `settings`. Reason: the tier packs take
their settings from that list by turn, so one more entry there would change every shipped
case. The same rules hold as above: plain names, an object only in an area that lists it,
and an object means the same (sit or block, and its shape) wherever it stands, the
everyday places included (`test/data/christmas_test.dart`).

| Place | Grids | Areas |
|---|---|---|
| Cabin | Downstairs, Upstairs | Parlour, Bedroom, Kitchen, Hall, Pantry, Porch, Snowy Yard |
| Workshop | Toy Floor, Packing Floor | Toy Bench, Paint Room, Wrapping Room, Store Room, Mail Room, Break Room, Loading Bay |
| Stable | Stalls, Paddock | Stalls, Hay Loft, Tack Room, Sleigh Shed, Paddock, Frozen Pond, Pine Wood |
| Village | Upper Village, Lower Village | Market, Square, Bakery, Post Office, Ice Rink, Snowy Lane, Inn |

Objects a person can be on: armchair, stool, sledge, sleigh and toboggan (two squares; the toboggan since 2026-12-03), and from the
everyday places bed, rug, hay bale, log, bench. Objects that block: fireplace, fir
tree (shown as "Christmas tree"), stove, sack, snow pile, lantern, workbench, ice hole,
stall, and table, shelf, pine tree, crate, barrel, desk, postbox, paint pot. Since the evening of 2026-12-01 every area also lists three or more of the long and
cornered objects of the table above, as the everyday places do. Christmas cases
have no title nouns per place: a title names what was lost. Floors of the new areas are in
`christmasFloorOfArea` in the same file.

The tables below are written from `lib/data/christmas.dart` (the evening of 2026-12-02).

**Arrangement (GEN-090, night of 2026-12-11):** a museum round its hall: the Gallery and the Dino Room large (weight 6), the Gift Shop and the Cafe small (3), the Garden a band along one side. *From:* the audit, section 14.

### Cabin — grids: Downstairs, Upstairs

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Parlour | yes | - | armchair, rug, fireplace, fir tree, corner sofa, sofa, long sofa, long rug, piano |
| Bedroom | yes | bed | bed, rug, stool, bookcase, wardrobe, long rug, corner desk |
| Kitchen | yes | stove, kitchen corner counter, kitchen worktop | stool, table, shelf, stove, long table, kitchen corner counter, corner bench, kitchen worktop |
| Hall | yes | - | rug, fir tree, bookcase, long bench, long rug, clothes rack, bookshelf |
| Pantry | yes | shelf, crate, barrel | shelf, kitchen corner counter, wardrobe, ladder, crate, barrel |
| Porch | no | - | stool, snow pile, lantern, long bench, log pile, corner bench |
| Snowy Yard | no | - | snow pile, lantern, sleigh, fence, hedge, log pile, pine tree, sledge |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| armchair | a | yes | 1 |
| bed | b | yes | 2 in a line |
| rug | r | yes | 1 |
| stool | c | yes | 1 |
| fireplace | f | no | 1 |
| fir tree | x | no | 1 |
| table | t | no | 1 |
| shelf | s | no | 1 |
| stove | o | no | 1 |
| snow pile | n | no | 1 |
| lantern | l | no | 1 |
| sleigh | g | yes | 2 in a line |
| corner sofa | u | yes | 3 round a corner |
| long table | d | no | 2 in a line |
| bookcase | h | no | 2 in a line |
| fence | p | no | 3 in a line, across only |
| sofa | i | yes | 2 in a line |
| hedge | m | no | 2 in a line, or 3 round a corner |
| long sofa | q | yes | 3 in a line |
| long bench | v | yes | 3 in a line |
| kitchen corner counter | w | no | 3 round a corner |
| wardrobe | y | no | 2 in a line |
| long rug | z | yes | 3 in a line |
| log pile | 0 | no | 3 in a line |
| ladder | 1 | no | 3 in a line |
| clothes rack | 2 | no | 2 in a line |
| piano | 3 | no | 2 in a line |
| corner desk | 4 | no | 3 round a corner |
| corner bench | 5 | yes | 3 round a corner |
| crate | e | no | 1 |
| barrel | k | no | 1 |
| pine tree | 6 | no | 1 |
| sledge | 7 | yes | 1 |
| kitchen worktop | j | no | 2 in a line |
| bookshelf | 8 | no | 1 |

**Arrangement (GEN-090, night of 2026-12-11):** the cabin round its hall: the Parlour the largest room (weight 4), Bedroom and Kitchen 2, the Pantry 1 and capped at four squares; the Porch and the Snowy Yard share the band along one side. *From:* the Christmas audit, section 1.

### Workshop — grids: Toy Floor, Packing Floor

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Toy Bench | yes | workbench | workbench, stool, sack, long bench, corner bench, work table |
| Paint Room | yes | paint pot | workbench, stool, long bench, corner bench, paint pot, work table, drying rack |
| Wrapping Room | yes | sack | stool, sack, table, rug, long bench, long rug, corner bench |
| Store Room | yes | - | sack, shelf, crate, bookcase, wardrobe, ladder |
| Mail Room | yes | postbox | sack, desk, stool, long bench, corner bench, postbox, service desk |
| Break Room | yes | - | rug, stool, armchair, fir tree, fireplace, long table, long bench, sofa, corner sofa, pool table |
| Loading Bay | no | crate, sleigh, wagon | sack, crate, sleigh, snow pile, log pile, ladder, wagon |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| workbench | w | no | 1 |
| stool | u | yes | 1 |
| sack | k | no | 1 |
| shelf | s | no | 1 |
| table | t | no | 1 |
| rug | r | yes | 1 |
| crate | q | no | 1 |
| desk | d | no | 1 |
| armchair | a | yes | 1 |
| fir tree | x | no | 1 |
| fireplace | f | no | 1 |
| sleigh | g | yes | 2 in a line |
| snow pile | n | no | 1 |
| long table | l | no | 2 in a line |
| long bench | b | yes | 3 in a line |
| sofa | e | yes | 2 in a line |
| bookcase | h | no | 2 in a line |
| corner sofa | i | yes | 3 round a corner |
| wardrobe | m | no | 2 in a line |
| long rug | p | yes | 3 in a line |
| log pile | v | no | 3 in a line |
| ladder | y | no | 3 in a line |
| pool table | z | no | 2 in a line |
| wagon | 0 | yes | 2 in a line |
| corner bench | o | yes | 3 round a corner |
| paint pot | j | no | 1 |
| postbox | 2 | no | 1 |
| service desk | 1 | no | 2 in a line |
| work table | 3 | no | 2 in a line |
| drying rack | 4 | no | 2 in a line |

**Arrangement (GEN-090, night of 2026-12-11):** the workshop as rooms side by side with no spine (doors in a chain, GEN-091): the Toy Bench the largest (weight 4), the Wrapping Room 3, the other rooms 2; the Loading Bay a band along one side. *From:* the Christmas audit, section 2.

### Stable — grids: Stalls, Paddock

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Stalls | yes | hay bale, trough | hay bale, crate, fence, ladder, trough, feed bin |
| Hay Loft | yes | hay bale | hay bale, crate, ladder, haystack, feed bin |
| Tack Room | yes | - | crate, stool, long bench, wardrobe, clothes rack, corner bench |
| Sleigh Shed | yes | sleigh | crate, sack, stool, sleigh, log pile, ladder, wagon |
| Paddock | no | fence, trough | hay bale, lantern, snow pile, fence, hedge, log pile, trough, wagon, pine tree |
| Frozen Pond | no | ice hole, footbridge, reeds | snow pile, ice hole, footbridge, reeds, sledge, snow bank |
| Pine Wood | no | pine tree | sleigh, snow pile, log, fence, log pile, fallen tree, pine tree |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| hay bale | h | yes | 1 |
| crate | q | no | 1 |
| sack | k | no | 1 |
| stool | u | yes | 1 |
| sleigh | g | yes | 2 in a line |
| lantern | l | no | 1 |
| snow pile | n | no | 1 |
| ice hole | i | no | 1 |
| log | o | yes | 1 |
| fence | f | no | 3 in a line, across only |
| long bench | b | yes | 3 in a line |
| hedge | d | no | 2 in a line, or 3 round a corner |
| feed bin | z | no | 2 in a line |
| wardrobe | w | no | 2 in a line |
| log pile | p | no | 3 in a line |
| ladder | a | no | 3 in a line |
| clothes rack | c | no | 2 in a line |
| trough | t | no | 2 in a line |
| wagon | j | yes | 2 in a line |
| footbridge | r | yes | 3 in a line |
| fallen tree | m | yes | 3 in a line |
| corner bench | v | yes | 3 round a corner |
| reeds | x | no | 3 round a corner |
| pine tree | e | no | 1 |
| sledge | y | yes | 1 |
| haystack | s | yes | 2 in a line |
| snow bank | 0 | no | 2 in a line |

**Arrangement (GEN-090 as amended, night of 2026-12-11):** blocks side by side with no spine, in two strips: the Sleigh Shed the largest (weight 3), the Hay Loft 2, the Tack Room 1, the Frozen Pond (3) and the Pine Wood at the ends of the rows on the grid's edge. *From:* the Christmas audit, section 3.

**The stream (GEN-094, 2026-12-11):** a Frozen Stream one square wide, a whole row or column, on the Paddock's grid in a case of two grids, crossed by two plank bridges; never on one grid, where the buildings stand in both strips.

### Village — grids: Upper Village, Lower Village

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Market | no | stall | stall, bench, lantern, crate, long table, long bench, wagon |
| Square | no | - | bench, lantern, fir tree, sledge, sleigh, hedge, long bench, corner bench |
| Bakery | yes | stove, counter, kitchen corner counter, display case | table, stool, shelf, stove, counter, long table, kitchen corner counter, display case, corner bench |
| Post Office | yes | postbox | stool, desk, sack, long bench, corner bench, postbox, service desk |
| Ice Rink | no | - | sledge, snow pile, snow bank, ice sculpture, toboggan |
| Snowy Lane | no | - | lantern, sledge, snow pile, sleigh, fence, hedge, log pile, wagon, pine tree |
| Inn | yes | - | table, armchair, fireplace, rug, counter, long table, corner sofa, long sofa, piano |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| stall | y | no | 1 |
| bench | m | yes | 1 |
| lantern | l | no | 1 |
| crate | q | no | 1 |
| fir tree | x | no | 1 |
| sledge | j | yes | 1 |
| table | t | no | 1 |
| stool | c | yes | 1 |
| shelf | s | no | 1 |
| stove | o | no | 1 |
| desk | d | no | 1 |
| sack | k | no | 1 |
| snow pile | n | no | 1 |
| sleigh | g | yes | 2 in a line |
| armchair | a | yes | 1 |
| fireplace | f | no | 1 |
| rug | r | yes | 1 |
| counter | u | no | 2 in a line |
| fence | p | no | 3 in a line, across only |
| long table | h | no | 2 in a line |
| corner sofa | b | yes | 3 round a corner |
| hedge | i | no | 2 in a line, or 3 round a corner |
| long sofa | v | yes | 3 in a line |
| long bench | w | yes | 3 in a line |
| kitchen corner counter | z | no | 3 round a corner |
| log pile | 0 | no | 3 in a line |
| piano | 1 | no | 2 in a line |
| toboggan | 2 | yes | 2 in a line |
| ice sculpture | 9 | no | 2 in a line |
| display case | 3 | no | 2 in a line |
| wagon | 4 | yes | 2 in a line |
| corner bench | 6 | yes | 3 round a corner |
| postbox | e | no | 1 |
| pine tree | 7 | no | 1 |
| service desk | 5 | no | 2 in a line |
| snow bank | 8 | no | 2 in a line |

### Ski Slope — the ski resort of concept C (2026-12-13)

The place's own section (the table of its rooms is the data, `ski` in
`lib/data/christmas.dart`): what changed on 2026-12-13 (owner, on the options of
`output/scratch/more76/ski_resort.png`: concept C; GEN-103).

- **The lift is a line**, laid by the place's plan (`Resort`, lib/data/layout.dart): a
  **pylon** (code `i`, one square, nobody can be on it) on every second square of one
  column (or row) from the **Summit** at the grid's edge to the **Car Park** at the
  opposite edge, both ends pylons; a **ski chair** (code `3`, one square, people can be on
  it) on each square between two. The cable is the board's, never a clue. The pylons and
  chairs stand nowhere else: the Piste, the Summit and the Car Park list them (GEN-029)
  but no room is furnished with them, and GEN-056's two of a kind a room does not count
  them. *Why:* "pylons as one-square objects in a line from a Car Park (the Base Station
  renamed) to the Summit, the cable drawn by code between them" (owner).
- **The Base Station is the Car Park** (snowy asphalt, `snowy_asphalt`; the waiting
  places' Car Park stays concrete), pinned to the Summit's grid (Upper Slope) so the lift
  runs on one grid; it lost its must (the one-square ski lift, retired from the place, its
  drawings kept unused).
- **The Piste replaced the Slope** (floor `piste`, groomed stripes, orange edge poles drawn
  by the board): it lies along the lift from the square below the Summit to the square
  above the Car Park, two squares wide on a grid eight or more across, and holds sledges,
  snow piles and barriers besides the lift. *Why the Piste replaced the Slope:* most
  languages already called the Slope a piste ("Piste", "Pista", "Pârtie"), two plain snow
  areas side by side were hard to tell apart, and Summit, Piste and Car Park in one run
  make the cleanest maps (the agent's choice, for the owner to overrule). The pine trees,
  fences and fallen trees the Slope listed stand in the Woods and on the Summit.
- In a case of two grids the Lower Slope has no lift and grows in the open air.

## The places of each mode (2026-12-02)

Owner, 2026-12-02: three modes chosen on the main page, Detective, Cats and Christmas,
"each with its own cases", and "let's do for christmas and cats the same number of places
as for detective"; places may be reused ("e.g. Home, Farm, City, Park, School"). The
choice of places and of every room is the places spec
(`output/places_per_mode/spec_2026-12-02.md`, sections 3.1 and 3.2, its tables written
by `check_minimums.py`), approved as recommended (X1 to X6, C1 to C6, A1). GEN-061.

| Mode | List | Places |
|---|---|---|
| Detective | `settings` (settings.dart) | Home, Beach, Forest, City, Farm, School, Train, Ship, Camp, Hotel, Park, Museum |
| Cats | `catSettings` (cats.dart) | Home and Farm (cat versions `home_cat`, `farm_cat`), Park, City, School, Ship, Beach (the Detective data itself), Flower Market, Paris ("Paris Crossroads" until 2026-12-08: owner, "rename everywhere 'Paris crossroads' to simply 'Paris'"; the id stays `paris`), Apartment Building (moved from the waiting places, re-audited), Cat Cafe, Rooftops (new) |
| Christmas | `christmasSettings` (christmas.dart) | Cabin, Workshop, Stable, Village, Winter Town, Winter City, Ski Slope, Frozen Lake (moved from the waiting places, re-audited), Grandma's House (`grandma`), Snow Train (`snowtrain`), Winter Park (`winterpark`), School (`school_xmas`) |

- **A reused place is the same object or a place of its own.** The five places the cats
  share are the very `SettingDef`s of Detective (`catSharedPlaces`). A changed one (the
  cats' Home and Farm, the four winter versions of Detective places) is a full copy with
  an id of its own, changed as the spec's tables say. *Why a copy and not an overlay:* the
  winter versions rename rooms (a Garden in snow is a "Snowy Garden": the floor is looked
  up by the room's name) and change floors and kinds; a copy is checked by the same tests
  as any place. A floor that differs from the room's name elsewhere is in
  `placeFloorOfArea` (floors.dart): London's waiting Bus Stop keeps the plain path (Winter City's is a snowy path),
  Grandma's Living Room the festive carpet, Winter Park's Playground snow, the Cat Cafe's
  Hall stone.
- **The re-audit of the waiting places** (spec section 2.4): the shop counter left the
  rooms that serve no food, the jar shelf the shops that are no food stores, the school
  desk the Town Hall, Rental Hut and Station Hall, the park bench the rooms indoors; the
  Jetty lost the footbridge and the Shore the boat; the Chapel is the Carol Hall, the Tram
  Stop a Bus Stop with the drawn bus, the Fir Forest the Pine Forest, Flat 1 and Flat 2
  the Living Room and the Bedroom. The Village's Inn lost the pool table to free a code
  for the ice kinds (36 codes a place).
- **What is not drawn yet waits** (GEN-064; owner: the new kinds "must not enter packs
  until their drawings exist"). A place lists its awaited kinds in `awaited` and each room
  their codes in `awaits`; the generator never reads them. Awaited since 2026-12-03: the
  toboggan, ice sculpture, feed bin, coal heap, cat tree and window seat (drawn standing
  only) and the washing line (not drawn); all un-held the same day (below), and no data
  file holds an `awaited` entry now. A room that is nothing without them waits in
  `awaitedAreas`: the Cat Cafe's Play Room (its cat tree) and the Rooftops' Roofs (the roof
  tiles and the washing line (the empty `catAwaitedFloorOfArea` was removed on 2026-12-13, stage 5: nothing read it); its chimney and skylight are
  drawn). When a drawing is cut, its kind moves to `kinds`, its codes from `awaits` to the
  rooms' kinds, and the packs are made again.
- **Un-held on 2026-12-03** (drawn in every way they lie on the night of 2026-12-02,
  `docs/Art.md` 12.25): the scratching post, cat bed, food bowl, cardboard box and chimney
  (one square) and the cat tunnel, skylight, snow bank and tool bench (long) joined the
  rooms that awaited them; the Nap Room joined the Cat Cafe with its cat bed; the tool
  bench also went to Detective's Home Garage and the drying rack to the Workshop's Paint
  Room, the rooms they were drawn for (`tool/sprite_prompts_rooms.py`, `ROOMS`). The cats'
  Garage, Grandma's Garage, both Frozen Ponds and the Open Ice now meet the minimums.
- **Un-held on the evening of 2026-12-03** (`docs/Art.md` 12.27): the ice sculpture (the
  Ice Rink, the Skating Rink), the coal heap (both Engines), the stalagmites (the Cave),
  the cat tree and window seat (the cats' rooms that awaited them) and the washing line
  (the Back Yard, the Roofs); the Play Room and the Roofs (with the roof-tile floor) joined
  their places. No room waited then; only the toboggan and the feed bin (drawn standing
  only) waited as kinds, until that afternoon (next item).
- **Below the minimums until a drawing comes** (three long or cornered kinds and two of
  one square): since the afternoon of 2026-12-03 only the rooms of both trains (their
  sofas, beds, rugs and long benches went; the Train section above). The Ice Rink, the
  Skating Rink and the Hay Loft meet them with the toboggan and the feed bin, drawn lying
  that afternoon (`input/new17`), and the hotel Lobby shows the reception desk in place of
  the service desk (TODO 189). No kind and no room waits now (GEN-064).
- **The fence lies only across** (GEN-046 as amended on 2026-12-03; owner: "Hedge
  instead"): its upright drawings read as poles and the last try failed, and its corner
  drawings have such an upright arm. The hedge makes upright and cornered runs in the rooms
  that list both. The owner, the same day: "Add the hedge there": the Farm's Field, Yard
  and Orchard (both Farms), the Camp's Field, both Playgrounds (the Park's and Winter
  Park's), the Sledge Hill and the Tulip Beds list the hedge since (the Farms and the Camp
  as a new kind). Rooms with a fence where no hedge fits keep the fence lying across only:
  the Pier, the Dunes, the Forest's rooms, the Woods, the Canal Side, the Alley, the
  Stalls, the Pine Wood, the Bus Stop, the Ski Slope's rooms, the Jetty and the Shore.
- **A place gives its turn when it cannot hold two grids** (`holdsShape` in
  gen_campaign.dart). Until 2026-12-03, while the Play Room and the Nap Room waited, the
  Cat Cafe had only the Reading Nook and the Hall upstairs, too few for a grid of four by
  four, so its turn at a case of two grids went to the next place; with the Nap Room every
  place of every mode holds two grids.
- **What a cat can be on is the cat table** (GEN-070; owner, 2026-12-04: "Cats can
  occupy very many objects e.g. tree, cat tree, bookcase maybe, etc.. but not
  swimmingpool or bathtub"; the table of `output/cat_rules/proposal_2026-12-04.md`,
  approved "As proposed"; the bathtub a cat seat from 2026-12-07 to 2026-12-08, below). `catCanBeOn` in cats.dart has a row for every kind of every
  Cats place (a test holds it to that): 50 a cat can be on (every seat people have but
  the bus; trees, apple trees, bookcases, bookshelves, wardrobes, the piano, fences,
  crates, barrels, trunks, log piles, rocks, dunes, surfboards, cargo pallets, boxes,
  baskets, the cat tree and cat tunnel; on the water a boat, raft or footbridge),
  52 it cannot (tables, desks, counters and worktops as a house rule; animals; water
  things; hot things; plants, hedges and flower beds; poles, nets, ropes and racks; the
  bus, the air mattress, the swim ring and the canoe: owner, 2026-12-04, "No canoe"). `KindSpec.sit` stays the people's table, for
  Detective and Christmas, in the five shared places too. The rooms of water of a Cats
  case are closed (`closed` in the case text, docs/Levels.md). A new kind in a Cats place
  needs its row, or the generator stops (`catSits`). The counts above are those of
  2026-12-04. Since 2026-12-05 (GEN-073, "Cats climb", "Furniture tops") the tables,
  desks, counters, worktops, shelves, the stall and the tool bench are furniture tops a cat
  sits on, and the bus a cat seat (the vehicles ruling, V1); the same evening the washer,
  the display case and the kiosk too (owner: "Washing machine, Locker, Display case,
  Kiosk"; the locker is in no Cats place): 66 a cat can be on, 38 it cannot. With the
  new shop and room objects of that evening (input/new26): 74 and 41; with the vanity
  unit and the washstand ("Swap out small props") 76 and 41. A furniture top (`climbKinds`) is written `block` in a Cats case and named on
  its `climb` line (`catKind`), the bookcase, bookshelf, wardrobe, trunk, box and crate
  included, which were written `sit` until then.
- **The statue is a cat's seat** since 2026-12-07 (owner, problem 122: "Why can't cats
  stand on statues? I think they should be able to stand on statues"): `catCanBeOn` says
  `true` for it, a Cats case writes it `sit` (not a furniture top: it is no `climb`
  kind); people stay off it in every mode (`KindSpec.sit` false). With the bathtub of the
  same day the cat table held 78 a cat can be on. *Why:* a cat on a statue's plinth is a
  picture everyone knows. Regenerated: 29 Cats cases changed.
- **Nothing holding water holds a cat** since 2026-12-08 (GEN-081; owner, of a Cats case
  whose line said "Cats can sit on every object." with a bathtub in the room: "anything
  holding water, not only the bathtub"). `waterKinds` in cats.dart: the bathtub, the
  fountain, the rock pool, the trough, the well and the ice hole (the last two in no Cats
  place). The cat table says `false` for each (77 a cat can be on), and `catSits` refuses
  a row that opens one. The washer, vanity unit and washstand (furniture tops) and the
  barrel (a seat on its lid) are not counted (an agent's reading, open for the owner).
  *Why:* a cat keeps out of water.

## The places that wait for their drawings (2026-11-27)

The owner approved thirty-two places (2026-11-27). On that day sixteen were drawn and in
the packs (twelve everyday, four Christmas); since 2026-12-02 seven of the waiting ones are
in the Cats and Christmas packs too (GEN-061; the mode lists above). The other nine are written in
`lib/data/more_settings.dart` (`moreSettings`), with their areas and objects,
and **are in no pack and on no screen yet**.

*Why they are kept apart:* the packs are drawn from `settings` and `christmasSettings`, so
adding a place to either list changes every case of every pack; and a place without
drawings would reach a player as grey tiles with words on them. A place moves to its list
when its drawings have arrived, and the packs are made again then, once.

**One flag instead of seasons** (owner, 2026-11-27): `SettingDef.christmas` says a place
belongs to Christmas mode and to no other. *Why:* the season was only ever going to be
used to choose the places of Christmas mode.

| | Places |
|---|---|
| Everyday, drawn | Home, Beach, Forest, City, Farm, School, Train, Ship, Camp, Hotel, Park, Museum |
| Christmas, drawn | Cabin, Workshop, Stable, Village, Winter Town, Winter City, Ski Slope, Frozen Lake, Grandma's House, Snow Train, Winter Park, School (`christmasSettings`) |
| Cats, drawn | `catSettings`: see "The places of each mode" above |
| Everyday, waiting | IT Office, Police Station, E-sports Arena, Music Festival, Desert Oasis, Jungle, Cairo Bazaar, Indian Street, London |

Since 2026-12-02 (GEN-061) the Apartment Building, Paris and the Flower Market
are Cats places and the four winter places Christmas places (section above); nine wait.

Their drawings are made: the three images they needed (`places_objects_1`,
`places_objects_2`, `places_wide`) came back on 2026-12-01 and are cut (`docs/Art.md`
section 12.4). They use no new floor and reuse the objects already drawn; the twenty-two
new objects are beanbag, bunk, hammock (a person can be on these), server, printer, locker,
screen, trophy, washer, bicycle, kiosk, cart, speaker, drum kit, cactus, well, camel,
pillar, mannequin, phone box, postbox (these block), and the rickshaw (two squares). They
are still in no pack: their areas do not yet follow the rules added on 2026-12-01 (no area
lists three long or cornered objects, none has a "must have" set; the plan of
`docs/Art.md` section 12.6 does not cover them), and moving them in makes every pack
again. When they move is for the owner to say.

Rules these places follow, beyond the ones above:

- A real city is one generic street or square. Nothing in it is a trademark, a brand or a
  named building. *Why:* a logo or a named shop is someone's property.
- The Desert Oasis shares nothing with the desert map of the book of the genre (R2).
- A place name may be more than one word ("IT Office"); in the case text the grid is then
  written with underscores, as the names of two grids already are.

`test/data/more_settings_test.dart` checks the data, that no shipped case uses one of
these places, and that the generator makes a sound case in each.

Others that could be swapped in: Venice canals, Tokyo street, castle, Wild West town, zoo,
airport, hospital, theatre, restaurant kitchen, film studio, lighthouse, pirate island,
space station, vineyard at harvest.

**Arrangement (GEN-090 as amended, night of 2026-12-11):** a village along its lane: the Snowy Lane the spine, outdoors, two squares wide from seven deep; the Bakery, the Post Office and the Inn rectangles on its sides, each with its own door onto the lane (GEN-091); the Market and the Square (weight 3) and the Ice Rink blocks at the ends of the rows, on the grid's edge. Winter City takes the same plan along its Avenue (the Skating Rink, the Department Store and the Station Hall weight 3). *From:* the Christmas audit, sections 4 and 6.

## Proposed: the areas each object fits (R26-10, 2026-12-14, awaiting the owner)

Owner, 2026-12-14 (input/37.jpeg, a lounge corner bench in the Gym): "Every kind gets a list of the
area types it fits", and for the coming History mode the eras it fits. Asked how strict the first
draft should be, the owner chose "Strict"; every kind is marked `modern` only until History mode
starts ("Mark all as modern").

Each row: the object, the areas that list it today, and ~~struck~~ the ones this draft takes away.
Once approved, the generator places a kind only in the areas left, a test holds every pack to it,
and every pack is made again. Eras: modern, for every kind.

| Object | Areas (struck: taken away) |
|---|---|
| aerial | Roofs |
| air mattress | Pool, Sea |
| anchor winch | Bow, Deck |
| apple tree | Garden, Orchard |
| armchair | Bookshop, Break Room, Chalet, Department Store, Inn, Living Room, Nap Room, Parlour, Reading Nook, Warming Hut |
| ball basket | Gym |
| bamboo | Clearing, Lawn, Rose Garden |
| bank teller counter | Bank |
| bar counter | Bar, Inn |
| barrel | Alley, Boat House, Bow, Cellar, Deck, Galley, Hold, Pantry, Pier |
| barrier | Car Park, Piste, Platform 1, Platform 2, Platform 3, Station Hall |
| basket | Bakery, Barn, Flower Rows, Laundry, Potting Shed, Tulip Beds |
| bathtub | Bathroom |
| beach ball | Pool, Sand, Sea |
| beach grass | Dunes |
| bed | Attic, Bedroom, Cabin, House, Suite |
| bicycle | Back Yard, Balcony, Canal Side, Courtyard, Stairwell |
| big rock | Cave, Pine Point, Rocks, Sea, Summit |
| bin | Alley, Back Yard, Courtyard, Forecourt, Kiosk Corner, Park, Platform 1, Platform 2, Platform 3, Snowy Yard, Square, Street, Yard |
| blackboard | Classroom |
| boat | Boat House, Canal, Lake, Pond, Sea |
| bookcase | Attic, Bedroom, Bookshop, Classroom, Gift Shop, Hall, Landing, Library, Living Room, Reading Nook, Shop, Store Room, Town Hall, Toy Shop |
| bookshelf | Bookshop, Classroom, Hall, Landing, Library, Reading Nook |
| bread oven | Bakery |
| bread rack | Bakery |
| bus | Boulevard, Bus Stop, Square, Street |
| bush | Clearing, Garden, Lawn, Path |
| cake stand | Coffee House |
| camp chair | Field, Fire Ring, Tents |
| campfire | Cave, Fire Ring |
| candle | Attic, Bar, Barn, Bedroom, Buffet, Cabin, Cave, Cellar, Hall, Mail Room, Paint Room, Pantry, Store Room, Tack Room, Toy Bench, Wrapping Room |
| canoe | Boat House, Canal, Lake, Sea |
| canteen counter | Canteen |
| car | Boulevard, Garage, Street |
| cardboard box | Alley, Attic, Garage, ~~Hall~~, Landing, Laundry, Parcels, Play Room |
| cargo net | Hold |
| cargo pallet | Hold |
| cart | Flower Rows, Tulip Beds |
| cat bed | Bedroom, House, Nap Room, Play Room |
| cat tree | ~~Garage~~, Living Room, Play Room |
| cat tunnel | Play Room |
| chimney | Roofs |
| chocolate fountain | Chocolate Shop |
| clock | Clock Square, Platform 1, Platform 2, Platform 3, Ticket Hall, Waiting Room |
| clothes rack | Department Store, Hall, Landing, Laundry, Rental Hut, Shop |
| coffee bar | Coffee House, Station Cafe |
| coffee sacks | Coffee House |
| corner bench | ~~Bakery~~, Bistro, ~~Bow~~, ~~Bridge~~, Cabin, Cafe, Cafe Room, Canteen, Chocolate Shop, Coffee House, Deck, ~~Dino Room~~, Fishing Hut, ~~Gallery~~, Galley, ~~Gym~~, ~~Hall~~, House, Jetty, Kitchen, ~~Mail Room~~, ~~Paint Room~~, Pier, ~~Plaza~~, Porch, ~~Post Office~~, Roof Terrace, Rooftop Garden, ~~Rose Garden~~, ~~Square~~, Sun Terrace, ~~Tack Room~~, Tea Garden, Terrace, ~~Toy Bench~~, ~~Wrapping Room~~ |
| corner cafe counter | Cafe, Cafe Room |
| corner desk | Bank, Bedroom, Bridge, Cabin, Classroom, Library, Suite |
| corner sofa | Break Room, Chalet, Inn, Living Room, Lobby, Parlour, Warming Hut |
| cow | Barn, Field |
| crate | Alley, Attic, Back Yard, Boat House, Cellar, Christmas Market, Deck, Fishing Hut, Flower Rows, Garage, Hay Loft, Hold, Jetty, Loading Bay, Market, Orchard, Pantry, Parcels, Potting Shed, Rental Hut, Sleigh Shed, Stalls, Station Hall, Store Room, Tack Room |
| deck hatch | Bow, Deck, Pier |
| deckchair | Bow, Deck, Pier, Sand |
| display case | Dino Room, Gallery, Gift Shop, Hall |
| diving board | Pool |
| drying rack | Paint Room |
| duck | Canal, Lake, Pond |
| dune | Dunes |
| fallen pillar | Gallery, Hall |
| fallen tree | Clearing, Fire Ring, Path, Pine Forest, Pine Point, Pine Wood, Pines, Shore, Sledge Hill, Tents, Woods |
| feed bin | Hay Loft, Stalls |
| fence | Alley, Back Yard, Bus Stop, Canal Side, Clearing, Dunes, Field, Garden, Jetty, Lawn, Orchard, Paddock, Park, Path, Pier, Pine Forest, Pine Wood, Pines, Playground, Shore, Sledge Hill, Snowy Garden, Snowy Lane, Snowy Lawn, Snowy Park, Snowy Path, Snowy Yard, Stalls, Street, Summit, Tulip Beds, Woods, Yard |
| fir tree | Break Room, Buffet, Carol Hall, Classroom, Clock Square, Department Store, Hall, Living Room, Parlour, Rooftop Garden, Square, Town Hall, Waiting Room |
| fireplace | Break Room, Chalet, Inn, Living Room, Parlour, Warming Hut |
| floor lamp | Attic, Bakery, Bank, Classroom, Gift Shop, Hall, Landing, Library, Living Room, Lobby, Nap Room, Post Office, Reading Nook, Shop, Stairwell, Station Hall, Toy Shop |
| flower bed | Courtyard, Flower Rows, Garden, Greenhouse, Kiosk Corner, Lawn, Park, Path, Plaza, Rose Garden, Square, Tea Garden, Tulip Beds, Yard |
| flower bush | Garden, Rose Garden |
| flower stall | Flower Rows, Tulip Beds |
| food bowl | Cafe Room, House, Kitchen |
| footbridge | Canal, Frozen Pond, Lake, Open Ice, Pond |
| fountain | Plaza, Rose Garden |
| garden bench | Bus Stop, Canal Side, Car Park, Christmas Market, Clock Square, Courtyard, Garden, Jetty, Kiosk Corner, Lawn, Market, Park, Path, Playground, Plaza, Rooftop Garden, Rose Garden, Snowy Lawn, Snowy Park, Snowy Path, Snowy Yard, Square, Summit, Yard |
| hay bale | Barn, Field, Hay Loft, Orchard, Paddock, Stalls, Yard |
| haystack | Hay Loft |
| hedge | Avenue, Back Yard, Boulevard, Clock Square, Courtyard, Field, Garden, Kiosk Corner, Lawn, Orchard, Paddock, Park, Path, Playground, Rooftop Garden, Rose Garden, Sledge Hill, Snowy Garden, Snowy Lane, Snowy Lawn, Snowy Park, Snowy Path, Snowy Yard, Square, Street, Tea Garden, Tulip Beds, Yard |
| ice hole | Frozen Pond, Open Ice |
| ice sculpture | Ice Rink, Skating Rink |
| kiosk | Kiosk Corner, Platform 1, Platform 2, Platform 3 |
| kitchen corner counter | Bakery, Galley, Kitchen |
| kitchen worktop | Galley, Kitchen |
| ladder | Barn, Boat House, Cellar, Garage, Hay Loft, Hold, Loading Bay, Orchard, Pantry, Potting Shed, Sleigh Shed, Stalls, Store Room |
| lane rope | Pool |
| lantern | Avenue, Bus Stop, Car Park, Christmas Market, Clock Square, Forecourt, Jetty, Market, Paddock, Platform 1, Platform 2, Platform 3, Porch, Snowy Lane, Snowy Path, Snowy Yard, Square, Summit, Sun Terrace |
| larder shelves | Pantry |
| lifeboat | Deck |
| locker | Cloakroom |
| log | Cave, Clearing, Fire Ring, Garden, Path, Pine Forest, Pine Point, Pine Wood, Pines, Shore, Woods |
| log pile | Cave, ~~Cellar~~, Clearing, Fire Ring, Fishing Hut, ~~Loading Bay~~, Paddock, Path, Pine Forest, Pine Point, Pine Wood, Pines, Porch, Shore, Sledge Hill, Sleigh Shed, Snowy Lane, Snowy Yard, Tents, Woods, Yard |
| long bench | Avenue, Back Yard, Balcony, Bank, Boulevard, Bow, Break Room, Bridge, Bus Stop, Canal Side, Canteen, Car Park, Carol Hall, Christmas Market, Classroom, Clock Square, Courtyard, Deck, Dino Room, Fire Ring, Fishing Hut, Gallery, Garden, Gift Shop, Greenhouse, Gym, Hall, Jetty, Kiosk Corner, Landing, Laundry, Lawn, Mail Room, Market, Paint Room, Park, Path, Pier, Playground, Plaza, Porch, Post Office, Potting Shed, Roof Terrace, Rooftop Garden, Rose Garden, Snowy Garden, Snowy Lawn, Snowy Park, Snowy Path, Snowy Yard, Square, Stairwell, Station Hall, Street, Summit, Sun Terrace, Tack Room, Terrace, Town Hall, Toy Bench, Wrapping Room, Yard |
| long desk | Bank, Lobby |
| long rug | Attic, Bathroom, Bedroom, Bookshop, Cabin, Carol Hall, Chalet, Chocolate Shop, Gallery, Hall, Landing, Living Room, Lobby, Nap Room, Parlour, Play Room, Reading Nook, Stairwell, Suite, Town Hall, Toy Shop, Warming Hut, Wrapping Room |
| long sofa | Bar, Coffee House, Department Store, Inn, Library, Living Room, Lobby, Nap Room, Parlour, Reading Nook |
| long table | Bistro, Break Room, Cabin, Cafe, Cafe Room, Canteen, Chalet, Christmas Market, ~~Field~~, Galley, House, Inn, Kitchen, Living Room, Market, Tea Garden, Warming Hut |
| mail sacks | Mail Room, Post Office |
| mannequin | Department Store |
| mat | Gym |
| paint pot | Paint Room |
| palm | Dunes, Sand |
| park bench | Garden, Lawn, Path, Platform 1, Platform 2, Platform 3, Snowy Lawn, Snowy Path |
| pastry case | Bakery, Station Cafe |
| phone box | Forecourt |
| piano | Bar, Carol Hall, Hall, Inn, Living Room, Lobby, Parlour |
| picnic blanket | Clearing, Dunes, Field, Fire Ring, Garden, Lawn, Orchard, Park, Rocks, Sand, Tents |
| pig | Barn, Yard |
| pine tree | Avenue, Garden, Paddock, Pine Forest, Pine Point, Pine Wood, Pines, Rooftop Garden, Shore, Sledge Hill, Snowy Garden, Snowy Lane, Snowy Lawn, Snowy Park, Snowy Path, Snowy Yard, Woods |
| plank bridge | Frozen Stream, Stream |
| plant | Balcony, Bathroom, Bedroom, Bistro, Cafe, Dino Room, Garden, Gift Shop, Greenhouse, Hall, Kitchen, Landing, Living Room, Lobby, Potting Shed, Roof Terrace, Stairwell, Suite, Ticket Hall, Waiting Room |
| planter | Alley, Balcony, Canal Side, Courtyard, Flower Rows, Greenhouse, Potting Shed, Roof Terrace, Terrace, Tulip Beds |
| pool table | Bar, Break Room |
| postbox | Mail Room, Post Office |
| praline counter | Chocolate Shop |
| pylon | Car Park, Piste, Summit |
| raft | Canal, Lake, Pond, Sea |
| reading lamp | Bedroom, Bistro, Bookshop, Cabin, Cafe, Chocolate Shop, House, Rental Hut, Sleeper, Suite |
| reception desk | Lobby, Town Hall |
| reeds | Canal, Frozen Pond, Lake, Open Ice, Pond |
| rock pool | Rocks |
| round rug | Bathroom, Bedroom, Bookshop, Break Room, Cabin, Carol Hall, Chalet, Hall, Inn, Landing, Living Room, Nap Room, Parlour, Reading Nook, Stairwell, Town Hall, Warming Hut, Wrapping Room |
| sack | Baggage Van, Department Store, Loading Bay, Parcels, Sleigh Shed, Store Room, Toy Bench, Toy Shop, Wrapping Room |
| saddle rack | Tack Room |
| safe | Bank |
| satellite dish | Roofs |
| school desk | Classroom, Library, Mail Room, Post Office |
| scratching post | Living Room, Play Room |
| seesaw | Playground |
| service desk | Bookshop, Department Store, Gift Shop, Mail Room, Post Office, Rental Hut, Shop, Station Hall |
| shelf | Cellar, Chocolate Shop, Kitchen, Pantry, Shop, Store Room |
| ship wheel | Bridge |
| shop counter | Bookshop, Gift Shop |
| skeleton | Dino Room |
| ski chair | Piste |
| ski rack | Car Park, Rental Hut, Sun Terrace |
| skylight | Roofs |
| sledge | Forecourt, Frozen Pond, Garage, Ice Rink, Open Ice, Piste, Skating Rink, Sledge Hill, Snowy Garden, Snowy Lane, Snowy Park, Snowy Yard, Square |
| sleigh | Avenue, Clock Square, Loading Bay, Pine Wood, Shore, Sleigh Shed, Snowy Lane, Snowy Yard, Square |
| slide | Playground |
| small rock | Canal, Cave, Clearing, Dunes, Fire Ring, Lake, Path, Pine Point, Pines, Pond, Rocks, Sea, Summit, Woods |
| small table | 1st Class, Attic, Bakery, Bank, Bar, Bistro, Bridge, Buffet, Cabin, Cafe, Cafe Room, Canteen, Chalet, Chocolate Shop, Coffee House, ~~Field~~, Fishing Hut, Galley, Garden, Greenhouse, Hall, House, Inn, Kitchen, Library, Living Room, Shop, Station Cafe, Sun Terrace, Tea Garden, Terrace, Toy Shop, Warming Hut, Wrapping Room |
| snow bank | Frozen Pond, Garden, Ice Rink, Open Ice, Skating Rink |
| snow pile | Bus Stop, Car Park, Clock Square, Forecourt, Frozen Pond, Garden, Ice Rink, Loading Bay, Open Ice, Paddock, Pine Forest, Pine Point, Pine Wood, Piste, Porch, Rooftop Garden, Shore, Skating Rink, Sledge Hill, Snowy Garden, Snowy Lane, Snowy Lawn, Snowy Park, Snowy Yard, Summit |
| stalagmites | Cave |
| stall | Christmas Market, Market |
| statue | Gallery, Garden, Hall, Plaza |
| steps | Alley, Balcony, Roofs, Stairwell |
| stool | Attic, Bakery, Bank, Bar, Bedroom, Bistro, Break Room, Bridge, Cabin, Cafe, Cafe Room, Canteen, Carol Hall, Chocolate Shop, Classroom, Coffee House, Fishing Hut, Galley, Garden, Greenhouse, Hall, House, Kitchen, Library, Living Room, Lobby, Mail Room, Paint Room, Porch, Potting Shed, Rental Hut, Roof Terrace, Sleigh Shed, ~~Snowy Garden~~, Station Cafe, Suite, Sun Terrace, Tack Room, Tea Garden, Terrace, Town Hall, Toy Bench, Toy Shop, Waiting Room, Wrapping Room |
| stove | Coffee House, Fishing Hut, Kitchen |
| street lamp | Boulevard, Canal Side, Forecourt, Park, Platform 1, Platform 2, Platform 3, Square, Street |
| suitcase | 1st Class, 2nd Class, Baggage Van, Cloakroom, Platform 1, Platform 2, Platform 3, Sleeper, Station Hall |
| sunbed | Roof Terrace, Sand |
| surfboard | Sand, Sea |
| sweet jar shelf | Chocolate Shop |
| swim ring | Lake, Pool, Sea |
| swing | Playground |
| tent | Tents |
| till counter | Bakery, Bistro, Cafe, Cafe Room, Ticket Hall |
| toboggan | Ice Rink, Open Ice, Skating Rink, Sledge Hill |
| tool bench | Garage |
| towel | Dunes, Rocks, Sand |
| toy counter | Toy Shop |
| toy shelf | Toy Shop |
| tractor | Barn, Field, Yard |
| train seat | 1st Class, 2nd Class, Waiting Room |
| tree | Boulevard, Courtyard, Garden, Lawn, Park, Square, Woods, Yard |
| trough | Barn, Field, Paddock, Stalls, Yard |
| trunk | Attic |
| trunk stack | Station Hall |
| two-seat sofa | Attic, Bar, Break Room, House, Living Room, Lobby, Nap Room, Parlour |
| umbrella | Sand, Tea Garden, Terrace |
| vanity unit | Bathroom |
| vase | Gallery, Gift Shop |
| volleyball net | Field, Gym, Sand, ~~Yard~~ |
| wagon | Barn, Christmas Market, Field, Flower Rows, Loading Bay, Market, Orchard, Paddock, Sleigh Shed, Snowy Lane, Tulip Beds, Yard |
| wardrobe | Attic, Bedroom, Cabin, ~~Cellar~~, Hall, House, Landing, Laundry, ~~Pantry~~, Store Room, Suite, Tack Room |
| washer | Laundry |
| washing line | Back Yard, Roofs |
| washstand | Bathroom |
| waterfall | Stream |
| window seat | Attic, Cafe Room, House, Living Room, Nap Room, Reading Nook |
| work table | Paint Room, Toy Bench |
| workbench | Paint Room, Toy Bench |
| wrapping table | Wrapping Room |

### Reviewed by ChatGPT (2026-12-14, output/translation/ai/r26_10_review.md)

The owner asked for the draft to be reviewed by ChatGPT before approving it. The reviewed list,
still awaiting the owner, differs from the struck areas above:

- **Kept after all:** the corner bench in the Bakery (a sit-in nook) and in the Gallery (visitor
  seating). The log pile and the wardrobe in the Cellar are moot: the Cellar is gone (R26-6).
- **Also taken away:** the bicycle from the Stairwell; the deck hatch from the Pier; the school
  desk from the Mail Room and the Post Office; the deckchair from the Bow; the candle from the
  Mail Room, the Toy Bench and the Wrapping Room.
- **Not taken up:** the train seat in the Waiting Room (the owner chose those seats, GEN-100),
  the footbridge over the Open Ice, snow in the Christmas Garden (always winter there).
