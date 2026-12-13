# Game rules

Written 2026-11-24, checked against the code on 2026-12-01. This file is the authority on
how the game (working title "Ruby Detective Sudoku" since 2026-12-02, "Detective Sudoku"
until then; TODO 49) behaves. The engine in
`lib/engine/` implements it; where the two ever disagree, that is a bug in one of them and
gets fixed, not explained away. The sentences quoted here are the English (UK) ones,
produced by `lib/engine/lang/en/en_statements.dart` (asked through
`lib/engine/wording.dart`) from the same clue object the engine checks, so the text and the
check cannot drift apart. Every other language says the same clue in its own words
(`lib/engine/lang/`, since 2026-12-01).

## 1. The game in one paragraph

A scene is a grid of squares split into named areas (Kitchen, Garden, Pond). Some squares
hold objects. Something is lost: a ruby, a wallet, a crown (the **silent piece**, what the
case is about). A handful of people were on the scene: the suspects, each of whom makes one
or more statements. You work out the square each person stood on, and the thing takes the
square that is left. Whoever was in the same area as the thing, with nobody else there,
found it. With the cats a cat found a mouse, a fish or a sock; at Christmas a character found
what was lost (`docs/features/Modes.md`). Nothing is stolen since 2026-12-07 (owner,
problems 109 and 110: "This shifts the game perspective over on a more positive side";
from 2026-12-02 the thing was stolen and the one with it was the thief, GEN-059).

*Why no victim* (owner, 2026-12-02): "instead of victim, we should find a ruby instead. So no
murder keyword anywhere, this would help the rating, and make the book more child friendly"
(GEN-059, GEN-060). Until then the silent piece was a victim and the answer the murderer
(`docs/History.md`).

## 2. Base rules

1. **One person per row and per column, on each grid.** Two people never share a row or a
   column of the same grid, and never share a square. *Why:* this is the rule that makes it a
   sudoku-like puzzle; every other deduction leans on it.
2. **Where a person can be.** A bare square can hold a person. A square with an object can
   hold a person only if the object is one you can be on (stool, bed, rug, boat). Objects
   that block (table, shelf, tree) leave their square unusable. Each setting says which is
   which (`docs/Settings.md`). Every kind of area can hold people, water included.
   **In Christmas mode** (owner, 2026-12-05, GEN-071) the rules keep some of the cast
   out of some rooms: **a reindeer** (Dasher, Comet, Blitzen, Vixen) stands outdoors or in
   a room for animals only (the Stable's rooms, Grandma's Garage, the Boat House), never
   in a house, shop, cafe, hall, school room or train coach; **Frosty** stands outdoors
   only. A case shows the rule under its statements only where it keeps somebody of its
   cast out of one of its rooms or off one of its objects, and a hint that rests on it says
   it. Since 2026-12-05 (problem 102) the line names the case's own areas and objects, the
   shorter of the barred list and the open one: "Reindeer stay only in the Paddock.",
   "Reindeer don't go in the Kitchen, never on the stool or the sleigh.", "Frosty doesn't
   go in the Kitchen." (until then "Reindeer stay out of houses, shops and halls.",
   "Frosty never goes indoors."). Since 2026-12-07 (problem 116, "Drop objects outside the
   area") an object whose every square lies in a barred area is not named: the areas keep
   them off it already ("Reindeer stay only on the ice.", not "..., never on the stool"
   with the stool in the Hut). Unlike the
   water of Cats, the room stays open to everybody else. *Why:* "I would like reindeer to
   not be inside people buildings/house/cafe but they can be inside barn, etc.. Similar to
   the snowman Frosty, which can't be inside the house at all." (owner).
   Since the later evening of 2026-12-05 the reindeer and Frosty are also **on no
   vehicle** (car, bus, tractor, boat, canoe, lifeboat, rickshaw, wagon, sleigh,
   toboggan), by the same rules. *Why:* "Reindeer and snowmen can't be here." (owner,
   ruled "Never on any"). Since the night of 2026-12-05 (problems 105 and 106, ruled
   "Ground-like things only") **a reindeer is on nothing one sits on but the ground-like
   things** (rugs, long rugs, hay bales, logs, fallen trees, footbridges;
   `reindeerGround` in `lib/data/christmas.dart`), and **no reindeer is in the Snow
   Train** (its Luggage Car is no longer a room for animals). *Why:* "renii nu are sens sa
   intre nici in tren/vagoane, nici pe scaun nu are sens" (owner): a reindeer on a chair
   or in a carriage reads as nonsense to a child.
   **The tractor** (owner, 2026-12-05, GEN-077): a person stands on a tractor only on its
   seat at the back, the right square of one lying across, the top square of one
   standing; the engine square holds nobody. A cat is on either square. *Why:* "people
   can only stay in the square with chair. Perhaps we should restrict the seating to
   only the 'back seat' in case of the tractor" (owner, ruled "People seat, cats both").
   **In Cats mode** (owner, 2026-12-04, GEN-070) the cats have a table of their own
   (`catCanBeOn` in `lib/data/cats.dart`): a cat can be in a tree, on a bookcase, a
   fence, a crate or in a box, on a statue (since 2026-12-07, owner, problem 122: "I think
   they should be able to stand on statues"; people stay off it), not on an animal, and
   **never on anything holding water** (owner, 2026-12-08, GEN-081: the bathtub, a
   fountain, a rock pool, a trough; `waterKinds`); since 2026-12-05 (GEN-073,
   "Cats climb", "Furniture tops") **a cat also sits on the furniture tops** that block
   for people: tables, desks, counters, shelves, bookcases, wardrobes, chests, boxes,
   crates and stalls (until then a table, desk or counter blocked a cat too), and on every
   vehicle (the bus blocked a cat until that evening; the canoe and the cart until
   2026-12-09, the cat table). *Why:* "we should
   have a rule for cats to stay in places humans can't" (owner). And **no cat and no
   find is in the water**: the bare squares of the Sea, a Pond
   or the Canal are closed (the rule line says it and a tap on the water says the rule,
   APP-UX-032); since 2026-12-07 the water takes the crosses of a taken row or column and
   the player's as any square (owner, problem 120: "they help you to narrow down the
   missing thing"; from 2026-12-05, problem 97, until then no cross; before that crossed
   from the start), while a boat, a raft, a canoe or a
   footbridge on the water still holds a cat (the canoe since 2026-12-09, owner: "Cats go
   in boat but not canoe which doesn't make sense"; "No canoe" from 2026-12-04 until
   then). Every row and column of a Cats case
   keeps at least two squares a cat can take. *Why:* "Cats can occupy very many objects
   e.g. tree, cat tree, bookcase maybe, etc.. but not swimmingpool or bathtub", and of a
   cat solved onto a lake: "Dana appears to be in the water and that is not normal"
   (owner). In Cats sentences six objects take "in" and not "on": "She was in a tree"
   (tree, apple tree, cardboard box, basket, cat tunnel, cat bed); the meaning is "on".
   **The bathtub** holds a person and a Christmas character since 2026-12-07 (owner,
   problem 118; GEN-002): "She was in the bathtub"; the meaning is "on", and a reindeer is
   kept off it as off any seat (GEN-071). *Why:* "People should be able to be in the bath"
   (owner). A cat is never in it since 2026-12-08 (GEN-081: nothing holding water holds a
   cat). *Why:* a cat keeps out of water; the line "Cats can sit on every
   object." with a bath in the room read as wrong (owner). **Since 2026-12-12 the water
   rule covers every object that holds water** (GEN-101; owner, input/8): "Cats don't go
   in the water." is said when a case has water or such an object, the card of one says
   "Cats don't get in: it holds water.", and a tap on the word "water" lights the water,
   the ducks and reeds in it and every object that holds water, never a raft or a boat. The
   bath lines of 2026-12-08 and 2026-12-09 ("not even the bathtub", "Cats don't go in the
   bathtub.") are gone (docs/History.md). **One line names every object a cat cannot sit
   on** (GEN-102; owner, 2026-12-12, input/10): "Cats can sit on every object except the
   planter and the bicycle.", nothing when every object allows a cat; it never names what
   the water rule covers. *Why:* the player always knows, from one line each.
   An object is called by one name in every statement; the decorated tree of the
   Christmas places, `fir tree` in the data, is read as "Christmas tree" (owner,
   2026-12-01), and a "pine tree" and a "tree" are two other objects.
3. **A long object is one object.** An object can cover two squares in a line (a bed, a
   car, a counter), three in a line (a long sofa, a fence) or three round a corner (a
   corner sofa, a kitchen corner counter), never more (GEN-046, 2026-12-01). **One name can
   have more than one shape** (owner, 2026-12-01: "Same name, several shapes"): a fence
   runs straight over three squares or turns a corner, a hedge covers two squares in a
   line or three round a corner. "Beside a fence" means beside any square of a fence,
   straight or bent; a name still means one thing everywhere (to be on, or blocks).
   *Why:* straight fences alone, turned to stand, "look like railroad tracks" (owner).
   A bed is two usable
   squares and a person on it stands on one of them; each square of a kitchen worktop or
   a canteen counter is blocked. **Behind a counter** (GEN-099, 2026-12-11): the
   counters where staff stand (the shop, till, bar and bank teller counters, the
   reception desk, the coffee bar and the corner café counter; `behindKinds`; the
   service desk and the praline and toy counters blocked, owner 2026-12-11, night) hold a person or a Christmas character on each of their squares, and
   whoever stands there is **behind** it: "Bea is behind the till counter.", "Nobody is
   behind the bar counter." Every rule reads it as being on the object, only the word
   changes; the board draws the counter low in its square with the head over its top.
   In a Cats case they stay furniture tops a cat climbs (GEN-073): a cat is **on** them.
   *Why:* the owner, 2026-12-11: "Counters should have space for people to be behind
   them or in front too if it's a bank counter", then by multiple choice "Only some
   counters", the counters where staff stand, worded "behind the counter"; "worktops
   and serving counters stay blocked". Until that day every counter blocked its squares. **Someone on a long object is on it and is not beside it** (GEN-047,
   2026-12-01): for them the other squares of that same object do not count for
   "beside", for "see" and for "in his row". Another object of the same kind counts as
   always, and for anyone not on it the object counts square by square: "a counter on
   exactly 2 sides" counts squares. *Why:* the owner met a very easy case on 2026-12-01
   where Adam "was beside a tractor" while he stood on that tractor; a reader takes
   "beside" as "next to it, not on it", and the case looked contradictory. (That morning
   this rule said "every statement reads each square on its own", which was simple and
   wrong for the reader; `docs/History.md`.) Which squares make one object is read from
   the instance marks (`lib/engine/objects.dart`).
   **A case never says it of someone on that kind of object** (GEN-049, late on
   2026-12-01): nobody on a hay bale "was beside a hay bale", "could see" one, had one "in
   her row" or was beside one "on exactly 2 sides", though the rule above would make it
   true through a second bale. Two objects of a kind may stand on touching squares.
   *Why:* the owner met Cora on the lower of two hay bales in one column, "beside a hay
   bale" through the upper one; on screen the two read as one stack, and the statement
   as false. The rule itself is unchanged; the generator avoids the statement.
4. **The silent piece makes no statement.** Nothing tells you directly where the lost
   thing was. The parser rejects a case in which the silent piece speaks (GEN-008). *Why:*
   finding it by elimination is the last step of every case and the reveal. The solver and
   the hints keep to that order (GEN-031); in the case text it is listed last, on a
   `silent` line, with the letter V (at Christmas `?`; GEN-030).
5. **The finder.** The silent piece's area holds it and exactly one person: the one who
   found it (GEN-003; "the thief", who took it, from 2026-12-02 until 2026-12-07). A placement in which it is alone, or has two or more companions, is not a
   solution. *Why:* this is itself a rule you can reason with (see `docs/Techniques.md`,
   counting).
6. **One solution, no guessing.** A shipped case has exactly one placement that satisfies
   every rule and statement, and it can be reached by the named techniques alone. Both are
   checked by machine before a case ships (`docs/Levels.md`). *Why:* ambiguous cases are the
   top complaint in this genre.
7. **The silent piece counts as a thing.** "Nobody else", "alone", "the only person",
   "exactly 2 others" and "exactly 2 were on a rug" count it, and their sentence names it:
   "She was alone in her area; the ruby was not there.", "Counting the ruby, he had exactly 2
   others in his area." (GEN-043). A statement about men, women or people with or without a
   look never counts it: a ruby is no man, and a mouse no female cat (GEN-059,
   `Selector.matches`); it has no look, and the parser refuses one. *Why:* the statements
   describe where everything was; a thing is in a room, but it is nobody (owner, 2026-12-02;
   until then the silent piece was a victim and counted as a man or a woman).
8. **The ski lift** (GEN-103, 2026-12-13). At the Ski Slope a **pylon** (one square;
   nobody can be on it) and a **ski chair** (one square; people can be on it, a seat) are
   objects like any other: every statement reads them square by square ("beside a pylon",
   "on a ski chair", "a pylon in her column"). They stand only on the lift's line: one
   straight run down a column or along a row from the Summit at the grid's edge to the Car
   Park at the other edge, a pylon on every second square from the Summit (its two ends
   always pylons), a chair on each square between two. The **cable** between the pylons is
   drawn and is never a clue; nothing a player reads depends on it. The **Piste** is an area
   like any other ("on the Piste"), lying along the lift from the Summit down. *Why:* the
   owner, 2026-12-13, concept C of the ski resort: "pylons as one-square objects in a line
   from a Car Park (the Base Station renamed) to the Summit, the cable drawn by code between
   them ... people can be on them ("ski chair", a seat); a new area "Piste" ... "on the
   Piste"".

### Grid shapes

- **Not square.** A grid can have more rows than columns or the other way round. The people
  fill the shorter side: a 6 by 8 grid holds 6 people, one in every row, and two columns
  stay empty. The game states this itself ("**2** columns stay empty.") whenever the people
  exactly fill the grids; it is never left for the player to work out.
- **Irregular outline.** Squares can be missing from a grid (cut corners). A missing square
  does not exist: nobody can be on it and it is not part of any row's usable squares.
- **Two grids.** A case can be split over two grids (two floors, two halves of a beach). The
  one-per-row-and-column rule applies inside each grid separately. Any person can be on any
  grid. An area lies on one grid only.
- **The cast must fit.** A case never has more people than its grids can hold (the shorter
  side of each grid, added up); the parser refuses one that does.
- **Doors and windows sit on walls.** A wall is the outline of a grid or the border between
  two areas. The parser refuses a door or window anywhere else. A shipped case has a
  door only where a building has one: one of the two areas is indoors and neither is
  water (GEN-044, 2026-11-29; `docs/Settings.md` says which areas are indoors). Every
  room indoors has windows on its outer walls, whether or not a clue uses them (GEN-087,
  2026-12-10), and a window seat's window is one of them, written into its wall: a
  person on the seat is in front of a window (GEN-080). In a place laid out as a plan
  (the homes first, night of 2026-12-10) the doors are a plan as well: every room is
  reached through doors, one door leads outside, none opens onto an object, and every
  one stays on the map (GEN-091).

## 3. Coordinates

Columns are numbered from the left and rows from the top (1, 2, 3...), and the numbers
are written under the grid and on its left (APP-UX-010; on all four sides until 2026-12-13,
when the owner took off those over the grid and on its right, where the top row's drawings rise). The one word for a place on a
grid is **square**. A square is named by its column, then its row: "column 2, row 3", and
with two grids "column 2, row 3 (Upstairs)"; each language says it through
`Wording.square` (APP-GAM-014). Statements name a row or column outright: "She was in
**column 3**.", "He was in **row 2**."

*Why:* competitors lose stars over "the right column" (which one?) and "row 3" on an
unnumbered grid (counted from where?). *Why numbers on both (owner, 2026-12-01):* "let's
use numbers instead of letters for columns". Until then columns were lettered and a
square was "B3", so that a row could never be mistaken for a column; with two numbers the
words "column" and "row" do that work, which is why a square is never written "2, 3".
(`B3` survives as a notation of the tools and of lesson keys: `CaseDef.cellLabel`.)

On a two-grid case each grid has its own numbers; "row 2" means row 2 of
whichever grid the person is on, and the sentence says so: "She was in **row 2** of her
grid.", "He was in **column 3** of his grid." *Why:* a bare "row 2" with two grids on screen
is the same ambiguity the numbers were meant to remove.

## 4. Words with one meaning

Each word below means exactly this, everywhere in the game.

| Word | Meaning |
|---|---|
| **beside** an object | The object is directly above, below, left or right of the person's square **and in the same area**. Diagonals do not count. An object across a wall does not count. A person on a stool can be beside another stool. Someone on a long object is on it, not beside it: its other squares do not count for them (GEN-047). Being beside one does not rule out being beside more. |
| **in** an area | The person's own square belongs to that area. The walls show where an area ends. |
| **on** an object | The person's own square holds that object. Only objects you can be on. A person or a Christmas character on a vehicle (car, bus, tractor, boat, canoe, lifeboat, rickshaw, wagon, sleigh, toboggan) is said to be **in** it, "She was in the car." / "Era în mașină."; a cat is **on** it, "She was on the car." (owner, 2026-12-05, GEN-078: people sit inside a vehicle, a cat on top). The meaning is the same. |
| **behind** a counter | The person's own square holds a counter where staff stand (GEN-099, 2026-12-11): the same meaning as **on**, said "behind". The squares in front of the counter are not behind it: whoever stands there is **beside** it. Someone behind a long counter is behind it and not beside it: its other squares do not count for them (GEN-047), nor for "see" or "in her row". The counter on one's own square stops nobody's view but blocks everyone else's. **In front of** speaks only of doors and windows, never of a counter. "On exactly N sides" counts the counter's squares round the person's square as for any object. |
| **in front of** a door or window | The door or window is on one side of the person's square. Both squares that share the door are in front of it. Every door counts, open or closed (GEN-097, 2026-12-11). |
| **edge** of the grid | The square has at least one side on the outline of its grid (including the outline around a cut corner). |
| **corner of the grid** | The square has an outline side above or below it **and** an outline side left or right of it. On a plain rectangle these are the four corners; an irregular grid has more. |
| **corner of an area** | Same, with walls: a wall above or below and a wall left or right. A wall is the outline of the grid or the border between two areas. |
| **see** an object | Looking straight up, down, left or right from the person's square, the first object met is of that kind. Any object stops the view behind it. A wall stops the view unless it has a window or an open door at that point; a closed door stops it as the wall does (GEN-097; owner, 2026-12-11: "you can see through it if it's open only"; until then every door let the view through). The object on the person's own square does not count, and for someone on a long object none of its squares does: the view passes over it (GEN-047). People do not block the view. |
| had an object **in his/her row** (column) | Some other square of the same row (column) of the same grid holds that object, and the person is not on one of that kind (GEN-066, owner 2026-12-03: "Not on it; say so"). Walls and distance do not matter. The other squares of the long object the person is on do not count (GEN-047). |
| **alone** | Nobody else was in the person's area, not even the silent piece. |
| **alone with** X (and Y) | The person's area held exactly the person and the people named. |
| exactly N **other** people / men / women / people with a hat, with glasses, with a scarf | Counting everyone except the speaker, exactly N of that description were in the speaker's area. "Others" counts the silent piece; men, women and a look never do (GEN-059). |
| the **only** person who... | The statement is true of the speaker and false of everybody else, the silent piece included. |
| **everyone except** him/her | The statement is true of everybody else and false of the speaker. |
| in a row **above** / **below** X | On the same grid, in a row with a smaller / larger number than X. Any number of rows, any column. |
| in a column to the **left** / **right** of X | On the same grid, in a column with a lower / higher number than X. Any number of columns, any row. |
| **above and to the left** of X (and the other three pairs) | Both at once. Any distance on each axis; not necessarily on a diagonal. |
| **exactly N rows above/below** X | On the same grid, row number differs by exactly N in that direction. The column is free. |
| **exactly N columns to the left/right** of X | Likewise for columns; the row is free. |
| same **diagonal** | On the same grid, as many rows apart as columns apart. |
| N **steps** from X | On the same grid, rows apart plus columns apart equals N. |
| **same position**, on another grid | Same row number and same column number, on different grids. |
| **same grid** | On the same grid. |

Two people on the same grid are never in the same row or column, so no statement says so.

**"a" or "the" (owner, 2026-12-05, problem 92; GEN-074).** A sentence names an object with
"a" ("a **stool**", Romanian "un **taburet**") when the case has two or more of its kind, and
with "the" when it has one ("She was on the **rug**.", "Era pe **covor**."; a bed of two
squares is one): "a rug" when there is one sent the player looking for another. The
sentences of the catalogue below are of a case with several of each. A denied possession
keeps "no": "He had **no** rug in his row." The meaning never changes with the article.

## 5. The clue catalogue

A *statement* has a speaker. A *general clue* has none and is always true. The "Tier" column
is the first tier whose cases the generator may give that clue to (`Family` in
`lib/gen/gen_clues.dart`); "-" means the engine supports it and hand-written cases may use
it, but the generator does not draw it yet. "Source": G = common in the genre, N = new here
(not in the puzzle books we studied, or sharpened beyond them).

In the notation, `A` and `B` are person ids, `K` and `G` area codes, `c` and `t` kind codes.
Any test can be turned round with `not` (`is not beside t`); the sentence then reads "was
**not**...", "could **not** **see**...", "had **no** tree in her **row**".

### Statements about the speaker's own square (`clue A is <test>`)

| Clue | Notation | Sentence shown | Tier | Source |
|---|---|---|---|---|
| In an area | `A is in K` | She was in the **Kitchen**. | tutorial | G |
| Not in an area | `A is not in K` | She was **not** in the **Kitchen**. | normal | G |
| In one of several areas | `A is in K\|G` | She was in the **Kitchen** or the **Garden**. | hard | G |
| On an object | `A is on c` | She was on a **stool**. | tutorial | G |
| Not on an object | `A is not on c` | She was **not** on a **stool**. | normal | G |
| Beside an object | `A is beside t` | She was beside a **table**. | tutorial | G |
| Not beside an object | `A is not beside t` | She was **not** beside a **table**. | normal | G |
| Object on exactly N sides | `A is beside t x2` | She had a **table** on exactly **2** sides. | hard (2 and, since 2026-12-11, 3: TODO 340; never 1, which reads as "beside") | G (sharpened) |
| In a row | `A is row 2` | She was in **row 2**. | tutorial | G |
| In a column | `A is col 3` | She was in **column 3**. | tutorial | G |
| Corner of the grid | `A is corner` | She was in a **corner** of the grid. | easy | G |
| Edge of the grid | `A is border` | She was on the **edge** of the grid. | normal | G |
| Not on the edge | `A is not border` | She was **not** on the **edge** of the grid. | normal | G |
| Corner of her area | `A is areacorner` | She was in a **corner** of her area. | normal (denied, `A is not areacorner`, from hard since 2026-12-11, TODO 340) | G |
| In front of a door / window | `A is front door` | She was in front of a **door**. | normal (denied, `A is not front door`, from hard since 2026-12-11, TODO 340) | G |
| Object in her row / column, and she was not on one (GEN-066, owner 2026-12-03: "Not on it; say so") | `A is line row t` | She had a **table** in her **row**. / He had a **rug** in his **column**, but was not on it. | normal | G |
| Can see an object | `A is sees t` | She could **see** a **table**. | expert | N |
| Cannot see an object | `A is not sees t` | She could **not** **see** a **table**. | expert | N |
| On a grid | `A is grid Upstairs` | She was on the **Upstairs** grid. | hard (two grids) | G |

The sentence lists the areas of an either-or clue in the order the clue is written. The
generator always writes them in the order the case defines its areas, whichever one is
true, so the order tells the player nothing; a hand-written case must do the same. On a two-grid case the row and
column sentences end "of her grid" / "of his grid" (section 3).

"A **table** on exactly **2** sides" counts the neighbouring squares of the speaker's area
that hold a table, not the tables. Since 2026-12-01 two such squares can belong to one
cornered object: someone in the inner corner of a kitchen corner counter has a kitchen corner counter on
exactly 2 sides (GEN-046).

### Statements about two people

| Clue | Notation | Sentence shown | Tier | Source |
|---|---|---|---|---|
| Row above / below | `A dir B -1 0` / `1 0` | She was in a row **above** **Ben**. | normal | G (reworded) |
| Column left / right | `A dir B 0 -1` / `0 1` | She was in a column to the **left** of **Ben**. | normal | G (reworded) |
| Both directions | `A dir B -1 1` | She was **above** and to the **right** of **Ben**. | normal | G (reworded) |
| Exactly N rows | `A offset B -2 *` | She was exactly **2 rows above** **Ben**. | normal | G |
| Exactly N columns | `A offset B * 1` | She was exactly **1 column to the right** of **Ben**. | normal | G |
| Exact rows and columns | `A offset B 2 -1` | She was exactly **2 rows below** and **1 column to the left** of **Ben**. | hard (each within three; since 2026-12-11, TODO 340) | G |
| Same area | `A with B` | She was in the **same area** as **Ben**. | normal | G |
| Not same area | `A notwith B` | She was **not** in the same area as **Ben**. | hard | G |
| Same diagonal | `A diag B` | She was on the same **diagonal** as **Ben**. | hard | G |
| Steps apart | `A dist B 3` | She was exactly **3 steps** from **Ben** (rows plus columns). | expert | N |
| Same grid | `A samegrid B` | She was on the **same grid** as **Ben**. | hard (two grids) | G |
| Same position, other grid | `A samepos B` | She was in the **same position** as **Ben**, on another grid. | hard (two grids) | G |

In `dir`, the two numbers are the row sign and the column sign (-1 above or left, 1 below or
right, 0 free). In `offset` they are the speaker's row minus the other's row, and likewise
for columns; `*` leaves an axis free and 0 is refused because it is impossible.

### Statements about company

| Clue | Notation | Sentence shown | Tier | Source |
|---|---|---|---|---|
| Alone | `A alone` | She was **alone** in her area; the ruby was not there. | normal | G |
| Alone with | `A alonewith B C` | She was **alone with** **Ben** and **Cora** in her area; the ruby was not there. | hard | G |
| Exactly N others | `A others any 2` | Counting the ruby, she had exactly **2** others in her area. | hard | N (sharpened) |
| Exactly N other men / women | `A others f 1` | She had exactly **1** other woman in her area. | hard | N (sharpened) |
| No other man / woman | `A others m 0` | She had **no** other man in her area. | hard | G |
| Exactly N others with a trait | `A others hat 1` | She had exactly **1** other person with a **hat** in her area. | hard | N |
| The only one | `A only on c` | She was the **only** person who was on a **stool**; the ruby was **not** on a **stool**. | normal | G |
| Everyone except | `A allothers on c` | **Everyone except** her, and the ruby too, was on a **stool**. Denied (`A allothers not in K`): **Nobody except** her was in the **Kitchen**, and neither was the ruby. (owner, 2026-12-08: "Everyone except her, and the ruby too, were not in ..." until then; the same meaning: she was there, nobody else and not the ruby) | hard (on, beside; since 2026-12-11, TODO 340: none true in the packs yet) | G |

The generator never gives a company statement to someone standing in the silent piece's
area: it would name the finder outright (GEN-021). When the silent piece is a thing, the
sentences that count it name it (section 2, rule 7): "Counting the ruby, she had exactly
**2** others in her area."

### General clues (`clue * ...`)

| Clue | Notation | Sentence shown | Tier | Source |
|---|---|---|---|---|
| Exactly N people | `* count 2 on c` | Counting the ruby, exactly **2** were on a **stool**. Zero (`* count 0 on c`): **No one** was on a **stool**, and the ruby wasn't there either. (owner, 2026-12-08, the en-US book review; "Counting the ruby, exactly 0 were ..." until then) | hard | G |
| More in one area | `* more K G` | Count the people and the ruby. The total in the **Kitchen** was **greater** than the total in the **Garden**. (owner, 2026-12-08, the en-US book review: two sentences say what is counted; "Counting the ruby, **more** were in the **Kitchen** than in the **Garden**." until then) | expert | N |
| Everyone of a kind | `* group hat border` | Everyone **with** a **hat** was on the **edge** of the grid. Denied (`* group hat not border`): **Nobody** wearing a **hat** was on the **edge** of the grid; "No **man** was ...". (owner, 2026-12-08, the en-US book review; "Everyone with a hat was **not** on ..." until then) | hard | G (by trait: N) |

`group` takes who it is about (`m`, `f`, a trait such as `hat`, or `!hat` for people without
it) and then a test: `* group hat border`, `* group f not border`, `* group !hat beside t`.
The sentence starts "Every **man**", "Every **woman**", "Everyone **with** a **hat**" or
"Everyone **without** a **hat**".

### Traits

A person can carry traits, called **looks**, that the picture shows. Traits matter only
when a clue names them. *Why:* it gives counting clues something besides gender to count,
and lets a general clue pick out a group.

| Kind of case | Looks (`allLooks`) | Sentences | Counts men and women |
|---|---|---|---|
| Everyday (detective, cats) | `hat`, `glasses`, `scarf` | "with a **hat**", "with **glasses**", "with a **scarf**" | yes |
| Christmas | `hat`, `glasses`, `scarf` | the same | yes, by each character's "he" or "she" |

**The same in every mode** (owner, the evening of 2026-12-01: "Hat, glasses and scarf in
every mode"; "Own pack, same mechanics"). For some hours that day an everyday case had
hats and glasses and a Christmas case glasses and scarves, and no Christmas statement
counted men or women (`docs/History.md`). A word ending in "s" is said without an article
("with glasses"), any other with one ("with a scarf"); "without" goes the same way. Looks
are told from the hard tier up, in every kind of case.

**Who is counted is named by the story** (owner, 2026-12-01): the detective's people are
"person", "man" and "woman"; the cats "cat", "male" and "female"; the Christmas cast
"character", "boy" and "girl" ("She had exactly **1** other girl in her area."). A count of
anyone says no noun and names the find it counts, in every mode ("Counting the mouse,
exactly **3** were in the **Hall**."), because the find is counted and is no person or
cat (`EnStatements.sentence`, 2026-12-03). The sentences in the tables above are the
detective's, about the ruby.

**The silent piece is a thing** in every mode (GEN-059, 2026-12-02; at Christmas since
2026-12-01, GEN-042): a statement about men, women, or people with or without a look never
counts it. Only a statement about anyone does, and it says so ("Counting the star, ...",
GEN-043). *Why:* the case text gives every piece an `m` or an `f`, and "Every man was on
the edge" must not count a star or a ruby. The `m` or `f` of the silent piece is only the
"he" or "she" of a named cat find (the mouse, the kitten).

**An object whose name is a plural** takes "some" where the others take "a", and "any"
after "not": "She was beside some **reeds**.", "He could **not** see any **reeds**.", "She
had **no** reeds in her row." Today that is the reeds alone (`enPlurals` in
`lib/engine/lang/en/en_statements.dart`, 2026-12-01; proposed copy, TODO 123). One clump
of reeds is one object of three squares.

## 6. Case rules

A case rule changes the rules for one case. The game shows it above the statements.

- **No touching** (`rule notouch`): "No two people were next to each other, **not even
  diagonally**, and the ruby was next to nobody." (cats and the mouse, characters and the
  lost thing in the other modes). No two pieces on the same grid stand on squares that
  touch by a side or a corner. *New here; borrowed from star-battle puzzles.* Expert tier.
  The sentence names the find apart from the people because the rule binds the silent piece
  too, and a ruby is no person (owner, 2026-12-08, the en-US book review, "Clearer, game
  and books": a reader could not tell whether the lost thing was bound; from 2026-12-02
  until then "No two were next to each other, not even diagonally.", which named nobody).
- **One false statement** (`rule liar`; "One liar" until 2026-12-08, owner: the rule is
  about a statement, not a person): "Exactly **one** statement on the people's cards is
  **false**; all the others are true." ("the cats' cards", "the characters' cards"). Exactly
  one of the statements made by the people is false; all the others are true. General
  clues and case rules are always true, which is why the sentence names the cards (owner,
  2026-12-08, the en-US book review; "Exactly **one** statement is **false**." until then).
  A liar case needs at least two statements. *New here.* Expert tier.
- **Empty rows or columns**: not a rule to switch on but a consequence of the grid shape,
  stated automatically (section 2).

## 7. What came from the puzzle-book genre and what we changed

The base rules (one per row and column, objects you can and cannot be on, beside means
orthogonal and same area, the one to find is found last, alone with one person) are the
genre's. The genre's murder is not: here something is lost and found (owner, 2026-12-02,
GEN-059; stolen until 2026-12-07).
We did not copy any published puzzle, name, sentence or drawing. What we changed, and why:

| Genre habit | Here | Why |
|---|---|---|
| Compass words: "north of", "southeast of" | "in a row above", "above and to the right of" | Nobody has to learn which way north is on a phone screen. |
| "second column", "last column", unlabelled grids | Numbered columns and rows (lettered columns until 2026-12-01), named in the clue | Removes the most-reported ambiguity. |
| "with two women" (and anyone else?) | "had exactly **2** other women in her area" | One reading only. |
| "beside a shelf" on a wide grid drawn in perspective | Same meaning, plus a tap on the clue shows the squares it allows (UI, not built yet) | The player can check their reading. |
| "There are six empty columns" as a clue | Stated by the game whenever the shape implies it | It is a fact about the grid, not something a suspect says. |
| Sitting "in" a chair, "inside" the car, "on" the bed | Always "on" | One word for one relation. |
| Rooms | Areas | Half our places are outdoors. |
| Portraits are decoration | Traits are decoration unless a clue names them | Same rule, said once. |

## 8. Later: researched, not built

None of these is in the engine. Each needs its own entry here, with exact wording, before it
is built.

- **Grid capacities and empty grids.** Several small grids, each marked with how many people
  it holds; some stay empty. Design: a per-grid capacity line in the case format and a case
  rule "every grid is full or empty".
- **Partly usable large objects.** A truck with a front and a back seat, a float with only
  its rear half usable. Design: per-square "can be on" flags for one drawn object, and clues
  naming the part. Objects of two and three squares exist since 2026-12-01 (section 2,
  rule 3), but every square of one object is alike: all can hold a person or none can.
  Objects of more than three squares are refused by the parser.
- **"Someone who..." clues.** "He was left of someone on a stool." Design: a relation whose
  other person is "anyone passing this test".
- **Two-time-slot timeline.** The same scene at 9 pm and 10 pm, each person moving at most
  one area. Design: two placements linked by a movement rule.
- **Testimony revealed as you place.** Placing a suspect unlocks their next statement.
  Design: statements carry a "revealed after" person; the generator must certify the order.
- **The hiding place.** After the placement, deduce where the lost thing had been put
  from which object its finder was beside. Design: a second, small deduction on top of the
  solved grid. (Until 2026-12-02 this was "weapon and motive"; no weapon since GEN-060.)
- **Locked doors and keys.** A door that only the key holder can have passed. Design: needs
  the timeline first.
- **Conditional clues.** "If Anna was in the Kitchen, Ben was by a window." Design: a clue
  made of two tests; wording must stay readable.
- **Margin counts.** Numbers beside a row saying how many people there stood on a rug.
  Design: general clues drawn on the grid edge instead of in the list.
- **Role-only zones as a named rule.** "Only cooks may be in the Kitchen." Today this can be
  written as a group clue (`* group !cook not in K`); as a named case rule it would get its
  own sentence and its own icon on the area.
