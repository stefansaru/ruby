"""New shop objects (owner, 2026-12-05, problems 82 to 84; docs/Art.md 12.46).
Wired in by section 14 of tool/sprite_prompts_round9.py (its SHEETS, prompts,
notes and setup), as round 10 is, so that tool/write_sprite_prompts.py, which
has a line cap, does not change; in all_art_prompts.txt with the other new
sheets.

The owner, 2026-12-05: "chocolate shop has a counter with bread which doesn't
make sense ... coffee house has a counter with bread ... there are two display
cases in the toy store and in the chocolate shop. There is also an old stove
in the chocolate shop ... we should use specific objects"; ruled "New shop
objects". So:
- a plain SHOP COUNTER (two squares, a till and no bread) for every shop that
  is not a bakery;
- the Chocolate Shop: a PRALINE COUNTER (two squares), a CHOCOLATE FOUNTAIN
  and a SWEET-JAR SHELF (one square each);
- the Coffee House: a COFFEE BAR with an espresso machine (two squares),
  COFFEE-BEAN SACKS and a CAKE STAND (one square each);
- the Toy Shop: a TOY SHELF of boxes (one square).
Two variants each. The kinds wait in lib/data/ for the drawings (GEN-064);
which room gets which, and what leaves, is lib/data/'s to decide (LONG_ADD
below is the art side's proposal, as round 9's).

HOW TO ADD MORE OBJECTS (an audit may): add a new entry to BATCHES with its
own tag, owner line and objects. Each batch makes its own sheets
(`objects_long_<tag>_<n>`, three long objects a sheet, 4 x 3; `objects_<tag>_<n>`,
six one-square objects a sheet, 4 x 2 or 4 x 3), so a sheet that has arrived in
sprites/ never changes. Never add an object to a batch whose sheets have
arrived.

Cut: the long sheets are LONG_SHEETS entries (`service`, `even`), cut by
cut_long_sheet in tool/cut_sheets.py to wide/<name>_h1 ... _v2 (and
wide/<name>.png); the one-square sheets by cut_shops in
tool/cut_sheets_round10.py to objects/<name>.png and <name>_2.png. New files
only.
"""

from pathlib import Path

import sprite_prompts_round10 as round10

# The finds of the three modes (lib/engine/model.dart lostThings, the stolen
# things, the cats' hidden things): nothing may look like one (places spec 2.2).
NO_FIND = round10.NO_FIND.replace("on a strip", "on these drawings")
PIXEL_TARGET = 80  # art pixels across one square (docs/Art.md 12.37, 12.44)
# The trunk left the Detective trains' Luggage Car in the room audit (owner,
# 2026-12-05, "Approve all": the trunk stack carries the look); its drawing
# stays on objects_indoor for the cats' Rooftops, so the check of
# settings.dart lets it pass (it stopped the writer until 2026-12-05).
round10.ruby.RETIRED_KINDS.append("trunk")
# The room audit took the wooden corner bench out of the Snow Train's Second
# Class and the bread counter and kitchen L out of its Dining Car (owner,
# 2026-12-05, "Approve all"): this plan of the art side counts two long kinds
# there; the trains wait for drawings (TODO 221, 244), lib/data/ checks its
# own rooms (test/data/mapping_test.dart).
round10.ruby.FEW_LONG += ["snowtrain/Second Class", "snowtrain/Dining Car"]

SHOPS_OWNER = (
    "owner, 2026-12-05, problems 82 to 84: \"chocolate shop has a counter with bread which "
    "doesn't make sense ... coffee house has a counter with bread ... there are two display "
    "cases in the toy store and in the chocolate shop. There is also an old stove in the "
    "chocolate shop ... we should use specific objects\"; ruled \"New shop objects\"")
NO_BREAD = ("NO bread, loaf, roll, baguette, pastry or bread board anywhere: this is NOT a "
            "bakery")
NOT_DISPLAY = ("NOT the DISPLAY CASE of the game (a tall glass box on a wooden base with "
               "treasures inside, on `objects_long_19`)")
NOT_COUNTER = ("NOT the COUNTER of the game (on `objects_long_simple_1`: a brass till and a "
               "loaf on a bread board; a cake dome and a coffee machine)")
NOT_SERVICE = ("NOT the SERVICE COUNTER of the game (on `objects_long_40`: a bell, a ledger, "
               "papers and a glass screen)")

# Long objects: name -> the LONG_OBJECTS tuple (shape, a person can be on it,
# landmark, look, variant 1, variant 2). All three block: a counter is not
# stood on.
SHOPS_LONG = {
    "shop counter": (
        "two", False, False,
        "a plain SHOP COUNTER of any shop that is not a bakery (a toy shop, a gift shop, a "
        "bookshop, a sweet shop), seen FROM THE FRONT AND ABOVE like the kitchen worktop of "
        "`objects_long_42`: a solid wooden counter twice as long as it is deep, a plain flat "
        "top seen from above, a low panelled front face below it. On its top only TWO BIG "
        "things, one over each square, each with bare top round it: a big brass TILL (a cash "
        "register with a few round keys and a little drawer) at one end, and a neat stack of "
        "folded plain brown PAPER BAGS at the other. Nothing else: no goods for sale, no "
        "food. " + NO_BREAD + "; NO cake, NO cake dome, NO coffee machine, NO jars. "
        + NOT_COUNTER + "; " + NOT_SERVICE + "; " + NOT_DISPLAY + " (no glass anywhere). "
        "No letters or numbers on the till. " + NO_FIND,
        "dark polished wood with a grey stone top and a brass till",
        "pale oak with a sage-green painted front, a cream top and a red-and-cream till"),
    "praline counter": (
        "two", False, False,
        "a PRALINE COUNTER of a chocolate shop, seen FROM THE FRONT AND ABOVE: a low counter "
        "twice as long as it is deep, at waist height; its top is a shallow GLASS-FRONTED "
        "tray running its whole length, and under the clear glass, seen from above, rows of "
        "BIG chocolates and pralines on paper cups: about six big round or square chocolates "
        "on each square, dark brown, milk brown and cream white, a few with a pink or cream "
        "swirl on top, all drawn BIG with a dark outline and room between them; a low "
        "front face of the counter below. It reads at once as CHOCOLATES FOR SALE. NOT the "
        "display case of the game (that is a TALL glass box on a base with treasures "
        "inside; this is a LOW counter, more wood than glass, full of chocolates), NOT a "
        "box of chocolates with a lid or a ribbon. " + NO_BREAD + ". Chocolates only in "
        "rounds, squares, ovals and hearts: NO star or bell shapes, NO coins in gold foil, "
        "NO chocolate mice or fish, NO red sweets that sparkle like a gem, NO candy canes. "
        + NO_FIND,
        "dark chocolate-brown wood with a pink-and-cream striped front, dark and milk "
        "chocolates",
        "cream-painted wood with a mint-green front, milk and white chocolates with pink tops"),
    "coffee bar": (
        "two", False, False,
        "a COFFEE BAR of a coffee house, seen FROM THE FRONT AND ABOVE like the kitchen "
        "worktop of `objects_long_42`: a counter twice as long as it is deep, its top seen "
        "from above, a low tiled or panelled front face below it. On its top only TWO BIG "
        "things, one over each square: a big shiny ESPRESSO MACHINE (a boxy machine with two "
        "spouts, a round pressure dial, a steam wand and two small cups under the spouts) on "
        "one, and a COFFEE GRINDER (a tall hopper of brown beans on a base) with a short "
        "stack of three big cups on the other. NO stools in front (that is the BAR COUNTER "
        "of the dining car, on `objects_long_67`), NO till, NO cake (the cake stand is its "
        "own object), NO bottles. " + NO_BREAD + ". " + NOT_COUNTER + ". No letters on "
        "anything. " + NO_FIND,
        "dark walnut wood with dark-green tiles on its front and a chrome espresso machine",
        "black-painted wood with a cream tiled front and a copper espresso machine"),
}

# One-square objects: (name, a person can be on it, variant 1, variant 2).
SHOPS_ONE = [
    ("chocolate fountain", False,
     "CHOCOLATE FOUNTAIN, VARIANT 1: a CHOCOLATE FOUNTAIN of a chocolate shop on a short "
     "round dark-wooden stand, seen from the front and above: a wide round BOWL of melted "
     "brown chocolate at the bottom, a central column with TWO smaller round tiers above it, "
     "and thick smooth curtains of brown chocolate flowing over the edge of every tier; a "
     "small plate of three big pink and white MARSHMALLOWS at its foot. A silver fountain "
     "with DARK chocolate. Tall, solid and in the way: nobody can be on it. NOT a water "
     "fountain of a park (no water, no stone, no blue): it pours thick brown chocolate. "
     "NO strawberries or red fruit"),
    ("chocolate fountain_2", False,
     "CHOCOLATE FOUNTAIN, VARIANT 2: the same fountain, the same size and view, GOLDEN with "
     "creamy MILK chocolate, on a round stand under a pink cloth, the marshmallows on a "
     "cream plate"),
    ("sweet jar shelf", False,
     "SWEET-JAR SHELF, VARIANT 1: a tall wooden SHELF of a sweet or chocolate shop seen from "
     "the front and slightly above, three shelves, and on each shelf TWO BIG round-"
     "shouldered GLASS JARS with lids, each jar full of round sweets of ONE colour (pink, "
     "lemon yellow, mint green, orange, lilac, cream), the sweets drawn as a few big "
     "round dots, not speckle. Honey-coloured wood. Full and in the way: nobody can be on "
     "it. NOT the plain shelf of the game (on `objects_simple_1`: a box, a jam jar, a "
     "cloth). Round sweets only: NO candy canes or striped sticks, NO lollipops, NO star "
     "shapes, NO sweets that sparkle like a red gem, NO sugar mice, NO gold-foil coins; no "
     "labels or letters on the jars"),
    ("sweet jar shelf_2", False,
     "SWEET-JAR SHELF, VARIANT 2: the same shelf and six jars, the same size and view, the "
     "shelf painted pale blue, the jars with brass lids and sweets in other colours (red-"
     "brown toffees, white mints, purple, peach)"),
    ("coffee sacks", True,
     "COFFEE-BEAN SACKS, VARIANT 1: two plump rough BURLAP sacks of coffee beans lying FLAT "
     "side by side on the floor of a coffee house, seen from the front and above, tied at "
     "the neck with cord, a plain dark stripe across each (no letters, no stencil), and a "
     "small heap of brown coffee BEANS spilled at one corner. LOW and SOFT: in its middle a "
     "plain, flat, light place where someone could sit (one can be on it). Warm tan "
     "burlap. NOT the red Christmas sack (on `objects_christmas_redraw`), NOT the canvas "
     "mail sacks of the train (on `objects_long_67`), NOT a cushion; no sack stands up "
     "taller than the others"),
    ("coffee sacks_2", True,
     "COFFEE-BEAN SACKS, VARIANT 2: the same two flat sacks, the same size and view, in paler "
     "grey-beige jute with a dark-green stripe, the spilled beans at the other corner"),
    ("cake stand", False,
     "CAKE STAND, VARIANT 1: a small round coffee-house TABLE with a cream lace cloth, seen "
     "from the front and above, and on it a tall TWO-TIER CAKE STAND: on the big lower tier "
     "ONE big round layered CAKE with cream between the layers and pale icing on top, a "
     "slice cut out of it, on the small upper tier THREE big cupcakes. Pink and cream. Full "
     "and in the way: nobody can be on it. NOT the cake dome of the counter, NOT a "
     "wedding cake of many tiers. NO candles, NO star, NO bell, NO candy cane, NO cherries "
     "or red fruit on the cake"),
    ("cake stand_2", False,
     "CAKE STAND, VARIANT 2: the same table and stand, the same size and view, a mint-green "
     "stand on a dark wooden table, a dark CHOCOLATE cake with a cream swirl on top, three "
     "lemon cupcakes"),
    ("toy shelf", False,
     "TOY SHELF, VARIANT 1: a wooden SHELF of a toy shop seen from the front and slightly "
     "above, three shelves, each with TWO or THREE BIG closed cardboard BOXES standing on "
     "it, red, blue and yellow, each box with only ONE simple shape printed on its front "
     "(a circle, a square or a triangle), and on the bottom shelf a row of three plain "
     "wooden building BLOCKS (cubes, no letters). Honey-coloured wood. Full and in the way: "
     "nobody can be on it. NO toy itself is shown: NO toy train, NO drum, NO teddy or doll "
     "or any face, NO ball, NO star; the boxes are plain cardboard with lids, NOT presents: "
     "NO ribbon, NO bow, NO wrapping paper, NO window showing a toy; no letters"),
    ("toy shelf_2", False,
     "TOY SHELF, VARIANT 2: the same shelf, boxes and blocks, the same size and view, the "
     "shelf painted white with a pale-green edge, the boxes green, orange and lilac"),
]
SHOPS_LONG_ADD = {
    ("wintertown", "Toy Shop"): ["shop counter"],
    ("wintertown", "Chocolate Shop"): ["praline counter"],
    ("wintercity", "Coffee House"): ["coffee bar"],
}
# Where each object is for (the proposal; lib/data/ decides).
SHOPS_ROOMS = {
    "chocolate fountain": "the Chocolate Shop (Winter Town)",
    "sweet jar shelf": "the Chocolate Shop (Winter Town)",
    "coffee sacks": "the Coffee House (Winter City)",
    "cake stand": "the Coffee House (Winter City)",
    "toy shelf": "the Toy Shop (Winter Town)",
}

# ---------------------------------------------------------------------------
# The room audit (output/audit_1205/objects_by_area.md, "New objects to draw
# (one list)"; owner, 2026-12-05: "Approve all"): seventeen objects that the
# rooms of all three modes lack, so that each room shows things of its own.
AUDIT_OWNER = (
    "owner, 2026-12-05: \"Approve all\" on the room audit of every area of the three modes "
    "(output/audit_1205/objects_by_area.md: \"we should use specific objects\", ruled \"Yes, "
    "all modes\")")
NOT_KITCHEN = "NOT a kitchen: NO hob, NO cooking rings, NO sink"

AUDIT_LONG = {
    "corner cafe counter": (
        "ell", False, False,
        "an L-shaped CAFE COUNTER of a cafe, seen FROM THE FRONT AND ABOVE like the CORNER "
        "COUNTER of `objects_long_simple_3` (the same L, each arm HALF the square thick, a "
        "low front face of panels below the top), but a counter where cake and coffee are "
        "SERVED: on its three squares only THREE BIG things, a glass CAKE DOME over a round "
        "cake on one arm, a COFFEE MACHINE in the corner square, and a short stack of big "
        "CUPS on the other arm. " + NOT_KITCHEN + ", NO bread or loaf, NO till. "
        + NO_FIND,
        "a pale wooden top on a dark-blue cabinet, a chrome coffee machine",
        "a cream marble top on a mint-green cabinet, a copper coffee machine"),
    "pastry case": (
        "two", False, False,
        "a PASTRY CASE of a bakery, seen FROM THE FRONT AND ABOVE: a LOW glass shop counter "
        "twice as long as it is deep, at waist height, its top a slanting glass front, and "
        "under the clear glass, seen from above, BIG baked goods on trays, about four on "
        "each square: round LOAVES, golden CROISSANTS and a round fruit tart, each big with "
        "a dark outline; a wooden front face below. NOT the DISPLAY CASE of the game (on "
        "`objects_long_19`: a TALL glass box on a base with treasures inside); NOT the "
        "praline counter (no chocolates). NO cake decorations like stars or bells, NO red "
        "fruit that sparkles like a gem. " + NO_FIND,
        "honey wood with a cream front, loaves and croissants",
        "dark wood with a pale-blue front, baguettes laid across, rolls and a tart"),
    "serving counter": (
        "two", False, False,
        "a SERVING COUNTER of a school canteen, seen FROM THE FRONT AND ABOVE: a long "
        "STEEL counter twice as long as it is deep, a low plain front face below its top; "
        "set into its top a row of big square steel FOOD TRAYS (mashed potato, green peas, "
        "carrots), one big round SOUP POT with a ladle at one end, and a stack of plates. "
        "Grey steel, plain and solid. NOT the counter of the game (no till, no loaf, no cake "
        "dome), NOT the kitchen worktop (no hob, no kettle), NOT the service counter of a "
        "bank (no bell, no ledger). " + NO_FIND,
        "brushed steel with a pale-blue front",
        "brushed steel with a mustard-yellow front"),
    "bank teller counter": (
        "two", False, False,
        "a BANK TELLER COUNTER, seen FROM THE FRONT AND ABOVE: a solid dark wooden counter "
        "twice as long as it is deep, a panelled front face below its top, and standing "
        "along its BACK edge a low GLASS SCREEN with a little arched WINDOW in the middle of "
        "each square; on its top only a pen on a little stand and a small stack of forms "
        "(no writing). NO coins, NO banknotes, NO keys, NO gold anywhere. NOT the service "
        "counter of the game (on `objects_long_40`: a till, a bell and a ledger, no "
        "windows). " + NO_FIND,
        "dark mahogany with a brass-framed glass screen",
        "pale oak with a green marble top and a silver-framed glass screen"),
    "vanity unit": (
        "two", False, False,
        "a VANITY UNIT of a bathroom, seen FROM THE FRONT AND ABOVE: a cabinet twice as "
        "long as it is deep with a pale top, TWO round white-cream BASINS set into the top, "
        "one in each square, each with a little tap, and a low front face of two cupboard "
        "doors below; a folded towel and one soap dish between the basins. NOT the kitchen "
        "worktop (no hob, no kettle). NO jewellery, NO ring, NO necklace, NO perfume bottle "
        "that sparkles like a gem. " + NO_FIND,
        "white-cream basins on a pale-blue cabinet",
        "white-cream basins on a dark-wood cabinet with a grey stone top"),
    "larder shelves": (
        "two", False, False,
        "the LARDER SHELVES of a cabin's pantry, seen FROM THE FRONT AND ABOVE: a tall "
        "wooden shelf unit twice as long as it is deep, standing against the wall, its "
        "shelves seen from the front, on them BIG glass JARS of preserves (orange jam, "
        "pickles, red-brown chutney) with cloth lids, a wheel of cheese, a crock and a "
        "string of onions hanging at one end; about three big things on each square. NOT a "
        "bookcase (no books), NOT the plain shelf of the game. NO candy canes, NO bread, "
        "nothing red that sparkles like a gem. Its BACK is the wall: along the TOP edge when "
        "it lies left to right, along the LEFT edge when it runs top to bottom. "
        + NO_FIND,
        "honey-coloured pine with cream cloth lids",
        "dark-green painted wood with red-and-white checked cloth lids"),
    "wrapping table": (
        "two", False, False,
        "a WRAPPING TABLE of Santa's workshop, seen FROM THE FRONT AND ABOVE: a long wooden "
        "table twice as long as it is deep on sturdy legs, on its top a BIG roll of plain "
        "patterned PAPER (stripes or dots only) lying across with a sheet unrolled flat, a "
        "pair of big scissors, and three fat SPOOLS of ribbon standing on a rod at one end. "
        "NOTHING is wrapped: NO present, NO box, NO parcel, NO bow (a wrapped present is a "
        "thing to find in Christmas mode). NO stars on the paper. NOT the toy workshop's "
        "work table (no toys, no tools). " + NO_FIND,
        "honey wood, red-and-cream striped paper, green ribbon spools",
        "dark wood, green-and-cream dotted paper, gold and red ribbon spools"),
}

AUDIT_ONE = [
    [  # bakeries, flowers, spices, the bank, the ship's bridge
        ("bread oven", False,
         "BREAD OVEN, VARIANT 1: a brick BREAD OVEN of a bakery seen from the front and "
         "above: a squat dome of red-brown bricks on a square base, a round black arched "
         "mouth with a warm orange glow inside, and a wooden PEEL (a long flat paddle) "
         "leaning on it carrying TWO big round loaves. Solid and in the way: nobody can be "
         "on it. NOT the old iron stove of the game (on `objects_indoor`), NOT a fireplace "
         "of a sitting room (no mantel, no stockings)"),
        ("bread oven_2", False,
         "BREAD OVEN, VARIANT 2: the same oven, the same size and view, whitewashed cream "
         "bricks with a dark iron door half open, the peel carrying a long baguette"),
        ("bread rack", False,
         "BREAD RACK, VARIANT 1: a tall wooden BREAD RACK of a bakery seen from the front "
         "and slightly above, three slatted shelves, on each TWO or THREE BIG loaves (round "
         "loaves, a plaited loaf), and a basket of tall BAGUETTES standing upright at its "
         "side. Full and in the way: nobody can be on it. NOT the plain shelf of the game, "
         "NOT a bookcase"),
        ("bread rack_2", False,
         "BREAD RACK, VARIANT 2: the same rack, the same size and view, painted pale "
         "blue, with dark rye loaves and rolls, the baguettes on the other side"),
        ("flower stall", False,
         "FLOWER STALL, VARIANT 1: a small FLOWER STALL of a flower market seen from the "
         "front and above: a wooden stand under a striped pink-and-cream AWNING, and in "
         "front of it THREE big zinc BUCKETS of cut flowers (red tulips, yellow daffodils, "
         "pink roses), each bunch a big clear shape. Full and in the way: nobody can be on "
         "it. NOT the market stall of the game (on `objects_simple_1`: crates of fruit). NO "
         "bell-shaped flowers, NO star-shaped flowers, NO birds or butterflies"),
        ("flower stall_2", False,
         "FLOWER STALL, VARIANT 2: the same stall, the same size and view, a green-and-cream "
         "awning, buckets of purple irises, white daisies and orange tulips"),
        ("spice sacks", False,
         "SPICE SACKS, VARIANT 1: THREE open BURLAP sacks of a spice market standing close "
         "together, seen from the front and above, their tops rolled down and each FULL to "
         "the brim with a heap of ground SPICE of one colour: deep orange, golden yellow, "
         "rusty red; a small brass scoop stuck in one. Full and in the way: nobody can be on "
         "it. NOT the coffee-bean sacks (those lie flat and closed), NOT the red Christmas "
         "sack. No letters on the sacks; NO red that sparkles like a gem"),
        ("spice sacks_2", False,
         "SPICE SACKS, VARIANT 2: the same three open sacks, the same size and view, paler "
         "jute, the spices green, brown and saffron yellow, the scoop in another sack"),
        ("safe", False,
         "SAFE, VARIANT 1: a heavy iron SAFE of a bank seen from the front and above: a "
         "squat dark-green iron box on short feet, its thick door CLOSED with a big round "
         "combination DIAL and a brass handle, brass rivets at its corners. Heavy and "
         "dark: nobody can be on it. The door is SHUT: NO coins, NO gold, NO banknotes, NO "
         "jewels, NO key seen. No numbers on the dial (plain ticks)"),
        ("safe_2", False,
         "SAFE, VARIANT 2: the same safe, the same size and view, black iron with gold "
         "lining round the door and a silver dial and handle"),
        ("ship wheel", False,
         "SHIP'S WHEEL, VARIANT 1: a ship's wooden HELM on its stand, seen from the front "
         "and slightly above: a big round wooden wheel with eight spokes ending in turned "
         "handles, a brass hub in the middle, standing upright on a short wooden pedestal "
         "on a low base. Solid and in the way: nobody can be on it. NOT a cart wheel, NOT a "
         "car's steering wheel, NOT a star (the spokes end in round handles, the rim is a "
         "full circle)"),
        ("ship wheel_2", False,
         "SHIP'S WHEEL, VARIANT 2: the same helm, the same size and view, dark mahogany "
         "with brass rings on the handles, on a white-painted pedestal"),
    ],
    [  # seats and stands
        ("deckchair", True,
         "DECKCHAIR, VARIANT 1: a folding wooden DECKCHAIR seen from the front and above, "
         "unfolded and leaning back, its canvas seat in broad RED-AND-CREAM STRIPES; LOW and "
         "LIGHT, with a plain flat middle of the canvas where someone sits (one can be on "
         "it). NOT the sunbed of the game (on `objects_variants_6`: flat, with a mattress)"),
        ("deckchair_2", True,
         "DECKCHAIR, VARIANT 2: the same deckchair, the same size and view, blue-and-white "
         "striped canvas on pale wood"),
        ("camp chair", True,
         "CAMP CHAIR, VARIANT 1: a folding CAMPING CHAIR seen from the front and above: a "
         "dark metal X-frame with a sagging green CANVAS seat and back and two armrests, a "
         "little cup holder on one arm (empty); LOW and LIGHT, the canvas seat a plain flat "
         "place where someone sits (one can be on it). NOT the deckchair (no stripes, no "
         "wood)"),
        ("camp chair_2", True,
         "CAMP CHAIR, VARIANT 2: the same chair, the same size and view, orange canvas on a "
         "grey frame"),
        ("saddle rack", False,
         "SADDLE RACK, VARIANT 1: a wooden SADDLE RACK of a stable's tack room seen from "
         "the front and above: a sturdy wooden stand like a little sawhorse with a brown "
         "leather SADDLE resting on it, its stirrups hanging down at the sides, and a "
         "BRIDLE hanging coiled from a peg on its post. Solid and in the way: nobody can be "
         "on it. NO horse, NO horseshoe, NO bells on the bridle"),
        ("saddle rack_2", False,
         "SADDLE RACK, VARIANT 2: the same rack, the same size and view, a black saddle with "
         "a red saddle cloth on dark wood, the bridle on the other side"),
        ("washstand", False,
         "WASHSTAND, VARIANT 1: an old-fashioned WASHSTAND of a bathroom seen from the "
         "front and above: a small wooden stand with a round cream BASIN set into its top, "
         "a tall jug in the basin, a folded towel on a rail at its side, and a small plain "
         "round MIRROR on a stand at its back. Solid and in the way: nobody can be on it. "
         "NOT the vanity unit (one basin, a small stand). NO jewellery, NO ring, NO "
         "sparkling bottle"),
        ("washstand_2", False,
         "WASHSTAND, VARIANT 2: the same washstand, the same size and view, painted white "
         "with a blue-patterned basin and jug and a blue towel"),
    ],
]
AUDIT_LONG_ADD = {
    **{(place, "Cafe"): ["corner cafe counter"]
       for place in ("beach", "city", "park", "museum", "winterpark")},
    ("catcafe", "Cafe Room"): ["corner cafe counter"],
    **{(place, "Bakery"): ["pastry case"] for place in ("paris", "rooftops", "village")},
    **{(place, "Canteen"): ["serving counter"] for place in ("school", "school_xmas")},
    ("city", "Bank"): ["bank teller counter"],
    **{(place, "Bathroom"): ["vanity unit"] for place in ("home", "home_cat", "grandma")},
    ("cabin", "Pantry"): ["larder shelves"],
    ("workshop", "Wrapping Room"): ["wrapping table"],
}
AUDIT_ROOMS = {
    "bread oven": "the Village Bakery (in place of the stove) and the Paris Bakery",
    "bread rack": "the Paris, Rooftops and Village Bakeries (in place of the pantry shelf)",
    "flower stall": "the Flower Market's Flower Rows and Tulip Beds",
    "spice sacks": "Cairo's Spice Lane (a place that waits)",
    "safe": "the City's Bank",
    "ship wheel": "the Ship's Bridge",
    "deckchair": "the Ship's Deck and Bow, the Beach's Pier and Sand",
    "camp chair": "the Camp's Fire Ring, Tents and Field",
    "saddle rack": "the Stable's Tack Room",
    "washstand": "the Bathrooms (Home, the cats' Home, Grandma's House)",
}

# ---------------------------------------------------------------------------
# The toy counter (owner, 2026-12-05, problem 85: "The museum display case for
# the toy store still doesn't make sense"; ruled "Out now + toy counter"): the
# display case left the Toy Shop (and every room that is not a museum's) at
# once; the Toy Shop's counter is the service counter until this is drawn
# (docs/Art.md 12.47, docs/Settings.md). A batch of its own: the shops batch
# is a sheet already written.
TOYS_OWNER = (
    "owner, 2026-12-05, problem 85: \"The museum display case for the toy store still "
    "doesn't make sense\"; ruled \"Out now + toy counter\"")
TOYS_LONG = {
    "toy counter": (
        "two", False, False,
        "a TOY COUNTER of a toy shop, seen FROM THE FRONT AND ABOVE like the kitchen worktop "
        "of `objects_long_42`: a solid WOODEN shop counter twice as long as it is deep, a plain "
        "flat top seen from above, a low panelled front face below it. On its top only THREE "
        "BIG things, each with bare top round it: a wooden TILL (a cash register with a few "
        "round keys and a little drawer) at one end; in the middle a short stack of TWO plain "
        "closed cardboard TOY BOXES with lids, each printed with ONE simple shape (a circle or "
        "a square) and nothing else; at the other end a little pile of THREE plain wooden "
        "building BLOCKS (cubes, one red, one blue, one yellow, no letters). Nothing else. NO "
        "toy itself is shown: NO toy train, NO drum, NO teddy, doll, rocking horse or any "
        "face, NO ball, NO kite, NO soldier. The boxes are plain cardboard, NOT presents: NO "
        "ribbon, NO bow, NO wrapping paper, NO gift tag, NO window showing a toy. NO star, NO "
        "bell, NO candy cane, NO stocking, NO bauble, NO crown, NO gem. " + NOT_DISPLAY
        + " (no glass anywhere); " + NOT_COUNTER + "; " + NOT_SERVICE + ". NOT the shop "
        "counter asked for on its own sheet (a till and a stack of paper bags only): this one "
        "has the boxes and the blocks. No "
        "letters or numbers on the till or the boxes. The closed boxes and the plain blocks "
        "are the ONLY toy things here, and they may be: the rule below against any toy "
        "means a toy that is SHOWN (a train, a drum, a teddy, a doll, a ball), which could "
        "be a thing to find. " + NO_FIND,
        "honey-coloured wood with a red painted front panel, a brass till, red and blue boxes",
        "pale wood with a sky-blue painted front panel, a cream till, green and yellow boxes"),
}
TOYS_LONG_ADD = {("wintertown", "Toy Shop"): ["toy counter"]}

# One batch per ruling. Each lists its sheets EXPLICITLY (long: groups of up
# to three straight objects, 4 x 3, or one corner object, 4 x 2; one-square:
# groups of up to six objects, two variants side by side, 4 x 2 or 4 x 3), so
# that adding a batch never moves a drawing to another sheet. Sheet names:
# objects_long_<tag>_<n> and objects_<tag>_<n>.
BATCHES = [
    dict(tag="shops", owner=SHOPS_OWNER,
         what="the shops of Winter Town and Winter City (the Toy Shop, the Chocolate Shop, "
              "the Coffee House) and every shop that is not a bakery",
         title="SHOP OBJECTS",
         specific="a chocolate shop by its chocolates, a coffee house by its coffee and "
                  "cake, a toy shop by its boxes",
         check="no bread anywhere, no glass display case, no plain shelf",
         long=SHOPS_LONG, long_groups=[list(SHOPS_LONG)],
         one=[SHOPS_ONE], long_add=SHOPS_LONG_ADD, rooms=SHOPS_ROOMS),
    dict(tag="rooms", owner=AUDIT_OWNER,
         what="rooms of all three modes that lack a thing of their own (the bakeries, the "
              "cafes, the canteens, the bank, the bathrooms, the pantry, the workshop's "
              "wrapping room, the flower market, the ship, the camp, the stable)",
         title="ROOM OBJECTS",
         specific="a bakery by its oven and bread, a bank by its safe, a ship's bridge by "
                  "its wheel",
         check="none looks like an object already in the game named on it",
         long=AUDIT_LONG,
         long_groups=[["pastry case", "serving counter", "bank teller counter"],
                      ["vanity unit", "larder shelves", "wrapping table"],
                      ["corner cafe counter"]],
         one=AUDIT_ONE, long_add=AUDIT_LONG_ADD, rooms=AUDIT_ROOMS),
    dict(tag="toys", owner=TOYS_OWNER,
         what="the Toy Shop of Winter Town (Christmas mode), in place of the museum display "
              "case",
         title="TOY SHOP OBJECTS",
         specific="a toy shop by its boxed toys and blocks",
         check="no glass display case, nothing that looks like a toy to find or a present",
         long=TOYS_LONG, long_groups=[["toy counter"]],
         one=[], long_add=TOYS_LONG_ADD, rooms={}, art="12.47"),
]
ONE_COLS = 4
CORNER_WAYS = ("ne", "nw", "se", "sw")
# The pixel and the calm detail wanted: drawings measured at about 80 (the
# bathtub, the cat tree) and 97 to 103 (the deck things) art pixels a square.
LONG_MODELS = ["objects_long_22", "objects_long_60"]
ONE_MODELS = ["objects_deck", "objects_variants_7_fine_2"]
LONG_ATTACH = ["objects_long_42", "objects_long_simple_1", "objects_long_40", "objects_long_19",
               "objects_long_67"]
ONE_ATTACH = ["objects_simple_1", "objects_indoor", "objects_christmas_redraw",
              "objects_long_67"]


def long_sheets():
    """sheet -> (batch, [long object names])."""
    out = {}
    for b in BATCHES:
        for i, names in enumerate(b["long_groups"], start=1):
            out[f"objects_long_{b['tag']}_{i}"] = (b, list(names))
    return out


def one_sheets():
    """sheet -> (batch, [(name, sit, look)] of its cells, cols, rows)."""
    out = {}
    for b in BATCHES:
        for i, cells in enumerate(b["one"], start=1):
            rows = -(-len(cells) // ONE_COLS)
            out[f"objects_{b['tag']}_{i}"] = (b, list(cells), ONE_COLS, rows)
    return out


def _is_corner(names, batch):
    return batch["long"][names[0]][0] == "ell"


LONG_SHEETS = long_sheets()
ONE_SHEETS = one_sheets()
SHEETS = [*LONG_SHEETS, *ONE_SHEETS]


def one_files(sheet):
    """[file stem or None] in cell order, for the cutter (all in objects/)."""
    _, cells, cols, rows = ONE_SHEETS[sheet]
    names = [name.replace(" ", "_") for name, _, _ in cells]
    return names + [None] * (cols * rows - len(names))


def long_cells(sheet):
    batch, names = LONG_SHEETS[sheet]
    if _is_corner(names, batch):
        return [(n, f"{w}{v}") for n in names for v in (1, 2) for w in CORNER_WAYS]
    return [(n, w) for n in names for w in ("h1", "v1", "h2", "v2")]


def long_files(sheet):
    return [f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in long_cells(sheet)]


def pixel_words(models, one_square):
    return (
        "PIXEL SIZE: about " + str(PIXEL_TARGET) + " art pixels across each square an "
        "object covers, "
        + ("so a one-square drawing is about 75 art pixels wide; in a cell about 600 image "
           "pixels wide that is blocks of about 8 image pixels, "
           if one_square else
           "so a lying two-square drawing is about 160 art pixels long, ")
        + "the same as on " + " and ".join(f"`{m}`" for m in models) + ", attached FIRST: "
        "they show the size of pixel, the outline and the calm amount of detail wanted. "
        "Crisp square pixel art, a dark outline ONE pixel thick, flat shading: NOT smoother, "
        "NOT painted, NO anti-aliasing. FEW BIG things on each object, each with its own "
        "clear outline: at 40 pixels a square every drawing must still be named at a "
        "glance; a crowd of small things turns to speckle.")


def long_reference(batch, corner):
    return (
        "The objects on this sheet are NEW, for " + batch["what"] + " (" + batch["owner"]
        + "). Each is a SPECIFIC object of its room, so that the room reads as itself; none "
        "may look like the general counters already in the game. They stand beside the "
        "objects already drawn and must look as if they came from the same hand. Attach "
        + ("`objects_long_simple_3` (the game's L-shaped CORNER COUNTER, all four ways "
           "round): THAT is the shape, the view and the four ways round wanted. "
           if corner else
           "`objects_long_42` (a kitchen worktop): THAT is the view wanted, the top seen "
           "from above with a low front face below it, the light from the top left. ")
        + "Attach `objects_long_simple_1` (the game's COUNTER: a till and a LOAF; a cake "
        "dome and a coffee machine), `objects_long_40` (its SERVICE COUNTER), "
        "`objects_long_19` (its DISPLAY CASE) and `objects_long_67` (the dining car's BAR "
        "COUNTER with stools): the new objects must NOT look like those. "
        + pixel_words(LONG_MODELS, False))


def _long_grid(names, batch):
    """cols, rows of a long sheet: 4 x 2 for a corner object, 4 x 1 a row for
    straight ones, but 2 x 2 for ONE straight object (h1 v1 / h2 v2; the
    writer has no 4 x 1 sheet; the toy counter, 2026-12-05)."""
    if _is_corner(names, batch):
        return 4, 2
    if len(names) == 1:
        return 2, 2
    return 4, len(names)


def long_spec(sheet):
    batch, names = LONG_SHEETS[sheet]
    corner = _is_corner(names, batch)
    # `even`: a counter's long straight edges must not pass for grid lines
    # (the kitchen worktop's did, 2026-12-02; simple_long_sheet of round 9).
    cols, rows = _long_grid(names, batch)
    spec = dict(cols=cols, rows=rows, names=list(names), drawn=False,
                service=True, even=True, reference=long_reference(batch, corner),
                cells=long_cells(sheet))
    if sheet in UNEVEN_COLUMNS:
        # Cells from the drawn lines that run the whole sheet (share 0.9):
        # no counter's edge runs that far.
        spec.update(even=False, share=0.9)
    return spec


# The sheets that came (input/new26, 2026-12-05) with the lying columns
# wider than the standing ones (742, 458, 722, 475 sheet pixels; 770, 430,
# 767, 426), far from an even split: `even` cut the standing drawings with a
# grid line and a piece of the next drawing in them (docs/Art.md 12.49).
UNEVEN_COLUMNS = {"objects_long_shops_1", "objects_long_rooms_1"}

# Held back by the agent from the owner's "Cut all" (2026-12-05; docs/Art.md
# 12.49), for the owner to confirm: the drawing is a U, not an L.
NEW26_HELD = {
    ("objects_long_rooms_3", "corner cafe counter", "sw2"): (
        "drawn as a U of four squares, not an L of three: its counter runs along the "
        "bottom of the quarter that must stay empty (58% of it drawn on), so it would "
        "lie over a square a person can stand on"),
}


def one_prompt(p, sheet):
    batch, cells, cols, rows = ONE_SHEETS[sheet]
    objects = list(dict.fromkeys(name.split("_")[0] for name, _, _ in cells))
    sits = dict((c[0], c[1]) for c in cells)
    sit = [n for n in objects if sits[n]]
    block = [n for n in objects if n not in sit]
    listed = ", ".join(n.upper() for n in objects)
    items = [look for _, _, look in cells] + [None] * (cols * rows - len(cells))
    empty = cols * rows - len(cells)
    return (
        p.head(f"{len(cells)} DRAWINGS OF {batch['title']} THAT FILL ONE SQUARE ({listed})")
        + "WHAT THESE ARE FOR\n\n"
        "Each of these fills ONE map cell. "
        + (("The " + " and the ".join(n.upper() for n in sit) + " "
            + ("is something" if len(sit) == 1 else "are things") + " a token can be placed "
            f"ON (\"She was on the {sit[0]}\"): LOW, LIGHT and soft, with a plain flat "
            "middle that leaves room for the token. ") if sit else "")
        + "The " + ", the ".join(n.upper() for n in block) + " BLOCK their square (a suspect "
        "can only be beside them): solid, full and in the way, with a strong silhouette."
        + (" Light and low for one kind, full and solid for the other: this is how the "
           "player tells them apart at a glance." if sit else "") + "\n\n"
        "These are NEW objects for " + batch["what"] + " (" + batch["owner"] + "). Each is "
        "a SPECIFIC object of its place, so that the place reads as itself: "
        + batch["specific"] + ". They stand beside the objects already drawn and must look "
        "as if they came from the same hand: attach "
        + ", ".join(f"`{a}`" for a in [*ONE_MODELS, *ONE_ATTACH])
        + " for the chunky pixels, the dark outline, the flat shading, the light from the "
        "top left, the view from the front and above and the size of a drawing in its "
        "cell, and for the objects these must NOT look like (the game's plain shelf and "
        "market stall on `objects_simple_1`, its stove on `objects_indoor`, its red sack on "
        "`objects_christmas_redraw`, the train's mail sacks on `objects_long_67`).\n\n"
        + pixel_words(ONE_MODELS, True) + "\n\n"
        + NO_FIND + "\n\n"
        "VARIANTS. Each object is drawn TWICE, side by side; the two drawings of one object "
        "are the SAME KIND of thing, the same size, view and footprint, and the player must "
        "read the same word for both; they differ in colour and in the details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(The words in capitals before each colon only say what the drawing is. Write "
        "NOTHING of them on the image.)\n\n"
        f"{p.cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n"
        + (f"- The last {empty} cells stay EMPTY (plain white).\n" if empty else "")
        + "\nFINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; "
        f"{len(cells)} drawings, the two variants of each object side by side"
        + (f", the last {empty} cells empty" if empty else "") + "; no floor drawn round "
        "anything.\n"
        f"- Each object is plainly ITSELF and of its place: {batch['check']}.\n"
        "- Nothing looks like a thing to find: no star, bell, candy cane, present with a "
        "ribbon, toy train, drum, crown, gem, coin, key, mouse or fish.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


def prompts(p):
    return {sheet: one_prompt(p, sheet) for sheet in ONE_SHEETS}


def _rooms_of(batch, name):
    for (place, area), names in batch["long_add"].items():
        if name in names:
            yield f"{place} {area}"


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    out = {}
    for sheet, (batch, names) in LONG_SHEETS.items():
        corner = _is_corner(names, batch)
        files = long_files(sheet)
        out[sheet] = (
            f"New ({batch['owner']}): " + "; ".join(
                f"{n.upper()} for " + ", ".join(_rooms_of(batch, n)) for n in names)
            + ("; THREE squares round a corner, all four ways round" if corner
               else "; two squares each, lying and standing")
            + ", two variants, all blocking. Cut to " + files[0] + " ... "
            + files[-1].split("/")[-1].replace(".png", "") + f" (docs/Art.md {batch.get('art', '12.46')}).",
            p.sheet_size(*_long_grid(names, batch)) + "; attach FIRST sprites/"
            + ", ".join(f"{a}.png" for a in [*LONG_MODELS, *(
                ["objects_long_simple_3"] if corner else []), *LONG_ATTACH]))
    for sheet, (batch, cells, cols, rows) in ONE_SHEETS.items():
        objects = list(dict.fromkeys(name.split("_")[0] for name, _, _ in cells))
        sits = dict((c[0], c[1]) for c in cells)
        out[sheet] = (
            f"New ({batch['owner']}): " + "; ".join(
                f"{n.upper()} ({'one can be on it' if sits[n] else 'blocks'}) for "
                f"{batch['rooms'].get(n, 'its rooms')}" for n in objects)
            + "; one square each, two variants. Cut to "
            + ", ".join(f"objects/{n.replace(' ', '_')}.png, _2" for n in objects)
            + f" (docs/Art.md {batch.get('art', '12.46')}).",
            p.sheet_size(cols, rows) + "; attach FIRST sprites/"
            + ", ".join(f"{a}.png" for a in [*ONE_MODELS, *ONE_ATTACH]))
    return out


FIRST_TEXT = (
    "New (owner, 2026-12-05: \"New shop objects\"): a specific object for each shop instead "
    "of the counter with bread, the second display case and the old stove: a plain SHOP "
    "COUNTER with a till, the Chocolate Shop's PRALINE COUNTER, CHOCOLATE FOUNTAIN and "
    "SWEET-JAR SHELF, the Coffee House's COFFEE BAR, COFFEE-BEAN SACKS and CAKE STAND, and "
    "the Toy Shop's TOY SHELF. Then the seventeen objects of the room audit (owner, "
    "2026-12-05: \"Approve all\"; output/audit_1205/objects_by_area.md): the pastry case, "
    "the canteen's serving counter, the bank teller counter, the vanity unit, the larder "
    "shelves, the wrapping table, the corner cafe counter, the bread oven, the bread rack, "
    "the flower stall, the spice sacks, the safe, the ship's wheel, the deckchair, the camp "
    "chair, the saddle rack and the washstand. Then the Toy Shop's TOY COUNTER (owner, "
    "2026-12-05, problem 85: \"Out now + toy counter\"), in place of the museum display case.")


def kinds():
    """Every kind of these batches, in both spellings, for the check of the data."""
    names = [n for b in BATCHES for n in b["long"]]
    names += [name for b in BATCHES for cells in b["one"] for name, _, _ in cells
              if "_" not in name]
    return [n for name in names for n in (name, name.replace(" ", "_"))]


def setup(p):
    """Wire the long objects into the prompt writer `p` (write_sprite_prompts)."""
    # The room audit gave the waiting London Pub the bar counter (owner,
    # 2026-12-05, "Approve all"; docs/Settings.md): the art side's plan of
    # the places that wait follows (it stopped the writer until 2026-12-05).
    pub = p.WAITING_LONG.get("london", {}).get("Pub")
    if pub is not None and "bar counter" not in pub:
        pub.append("bar counter")
    # The data side put the shop counter (drawn 2026-12-05, docs/Art.md
    # 12.49) in two shops of the places that wait: the plan follows (it
    # stopped the writer's last step on 2026-12-05).
    for place, area in (("india", "Sweet Shop"), ("london", "Bookshop")):
        room = p.WAITING_LONG.get(place, {}).get(area)
        if room is not None and "shop counter" not in room:
            room.append("shop counter")
    for b in BATCHES:
        for (place, area), names in b["long_add"].items():
            p.LONG_ADD.setdefault(place, {}).setdefault(area, []).extend(names)
        p.LONG_OBJECTS.update(b["long"])
        p.LONG_PROPOSED.extend(b["long"])  # in no area of the packs yet: lib/data/ decides
    for sheet in LONG_SHEETS:
        p.LONG_SHEETS[sheet] = long_spec(sheet)
    p.variants.NOT_CUT.update(NEW26_HELD)
    p.ruby.ONE_KINDS.extend(kinds())  # the check of settings.dart lets them pass


# ---------------------------------------------------------------------------
# The UI icons again, all on one sheet as bold pixel glyphs (owner, 2026-12-05,
# "Bold pixel glyphs"; docs/Art.md 12.48): tool/sprite_prompts_round12.py,
# joined here as this file is joined in round 9, so write_sprite_prompts.py
# (at its line cap) does not change.
import sprite_prompts_round12 as round12  # noqa: E402

# Once every sheet of rounds 11 and 12 but the one drawing asked again has
# arrived, the owner line names only that drawing (2026-12-05).
if all((Path(__file__).resolve().parents[1] / "sprites" / f"{s}.png").exists()
       for s in [*SHEETS, round12.SHEET]):
    FIRST_TEXT = round12.AGAIN_TEXT
else:
    FIRST_TEXT += " " + round12.FIRST_TEXT + " Then " + round12.AGAIN_TEXT
SHEETS += round12.SHEETS
_prompts_before_round12 = prompts
_notes_before_round12 = notes


def prompts(p):  # noqa: F811
    return {**_prompts_before_round12(p), **round12.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round12(p), **round12.notes(p)}
