"""New objects for the rooms left thin (owner, 2026-12-02). Part of
tool/write_sprite_prompts.py, which imports this module and passes itself in
as `p` wherever a function needs its shared text (head, grid_text, the
rules). Kept apart because that file has a line cap
(test/architecture_test.dart). docs/Art.md 12.20.

The generator agent took every misfit out of the rooms of the packs that
day (output/progress/gen_misfits_2026-12-02.md); fourteen rooms were left
below the minimum of kinds, three of them waiting for the service counter
lying (objects_long_43). For the other eleven the note proposes one fitting
object each. The owner: "New drawings, allow fewer meanwhile": the rooms
stay thin for now and get these when they are drawn.

Sizes, chosen from the drawings that stand round them: two squares for what
is about as big as a bed or a long table (the bed, the workbench, the
counters are two); three for what runs the length of a room (the lane rope
across a pool, the cargo net over a hold's cargo, as the long rug and the
fence are three); one square for the ball basket, as the mat it stands with.
Everything blocks but the haystack, which is low and flat on top: a farm
hand stands on it (as on the hay bale, which a person can be on).
"""

OWNER = "\"New drawings, allow fewer meanwhile\""

# name -> (shape, sit, landmark, look, variant 1, variant 2), as LONG_OBJECTS.
OBJECTS = {
    "tool bench": (
        "two", False, False,
        "a long TOOL BENCH of a garage seen FROM THE FRONT AND ABOVE: a heavy wooden "
        "workbench twice as long as it is deep, with a vice clamped at one end, and on its "
        "top a toolbox, a hammer, spanners, a tin of screws and a coil of rope, and a low "
        "pegboard of hanging tools along its back edge, so that no part of its top is free. "
        "NO food. It is NOT the toy workbench of Christmas (a toy train on a one-square "
        "bench): this is a plain grown-up garage bench",
        "honey wood with a red toolbox and a green pegboard",
        "dark stained wood with a blue metal toolbox and a grey pegboard"),
    "beach grass": (
        "two", False, False,
        "a long clump of BEACH GRASS growing on a low sand ridge, seen FROM THE FRONT AND "
        "ABOVE: dense, tall, stiff blades of marram grass, as tall as the bush of the game, "
        "rising out of a small mound of sand with a DARK outline and a darker shaded side, "
        "twice as long as it is deep, so that nobody would walk into it. The grass is the "
        "main shape and fills each square; NOT a flat patch, NOT a hedge, NO flowers",
        "grey-green grass on golden sand",
        "yellow-green grass with a few dry straw-coloured blades, on paler sand, with two "
        "small shells at its foot"),
    "rock pool": (
        "two", False, False,
        "a ROCK POOL seen FROM THE FRONT AND ABOVE: a ring of dark grey rocks, twice as long "
        "as it is wide, holding a pool of clear blue-green sea water with seaweed, a red "
        "starfish and a small crab in it; the rocks stand up round it with a dark outline, "
        "so that plainly nobody stands there. The ROCKS are the frame and the water the "
        "middle; NOT a pond of a park (no lily pads, no reeds), NOT a single big rock",
        "dark grey rocks with green weed, a red starfish",
        "brown-grey rocks with barnacles, an orange starfish and a small green crab"),
    "stalagmites": (
        "two", False, False,
        "a cluster of STALAGMITES on a cave floor seen FROM THE FRONT AND ABOVE: five or six "
        "pointed columns of stone rising from a shared rocky base, the tallest in the middle "
        "of each square, twice as long as it is deep; a strong dark outline and a darker "
        "shaded side. Stone, not ice: NOT icicles, NOT crystals, NOT a big boulder",
        "pale sandy-grey stone with darker bands",
        "cool blue-grey stone, wet-looking, with a small puddle at its foot"),
    "coal heap": (
        "two", False, False,
        "a COAL HEAP of a steam engine's cab seen FROM THE FRONT AND ABOVE: a long, high "
        "heap of shiny black coal lumps held in a low iron bunker with riveted sides, twice "
        "as long as it is deep, with a coal shovel stuck in it; the heap rises above the "
        "bunker so that plainly no one stands there. NOT a log pile (no wood), NOT a rock",
        "a dark grey iron bunker, a shovel with a honey-wood handle",
        "a rust-red iron bunker with brass rivets, a shovel with a black handle and a "
        "bucket of coal beside it"),
    "cargo pallet": (
        "two", False, False,
        "a CARGO PALLET of a ship's hold seen FROM THE FRONT AND ABOVE: a wooden pallet twice "
        "as long as it is deep, stacked high with fat tied SACKS and a few small crates, "
        "lashed down with two ropes; its whole top taken up. NOT the one-square sack or "
        "crate of the game alone: a long low stack of both on one pallet",
        "pale wood, cream sacks, honey crates, brown rope",
        "dark wood, brown sacks with a red stripe, green crates, cream rope"),
    "cargo net": (
        "three", False, False,
        "CARGO UNDER A NET in a ship's hold, seen FROM THE FRONT AND ABOVE: a long, low pile "
        "of barrels, bundles and crates three times as long as it is deep, held down under "
        "a coarse rope NET whose knots and squares lie over the whole pile, the net's edge "
        "tied to iron rings at the floor; heavy and full, so that nobody stands there",
        "a brown rope net over honey crates and dark barrels",
        "a dark green rope net over grey crates and brown sacks"),
    "lane rope": (
        "three", False, False,
        "a LANE ROPE of a swimming pool seen FROM STRAIGHT ABOVE: a rope strung with big, "
        "fat, round FLOATS, three times as long as it is wide, the floats touching one "
        "another from end to end, each square of it holding three floats; it floats on the "
        "water and nobody can stand there. Fat floats, NOT a thin line: it must be as thick "
        "as a third of a square. NO water drawn round it",
        "red and cream floats in turn",
        "blue and yellow floats in turn"),
    "work table": (
        "two", False, False,
        "a long plain WORK TABLE of a toy workshop seen FROM THE FRONT AND ABOVE: a heavy "
        "wooden table twice as long as it is deep on four square legs, its top covered with "
        "a toymaker's work: half-made wooden toys (a wheel, a block, a small boat hull), "
        "a saw, a mallet, a pot of brushes, wood shavings and a ruler, so that no part of "
        "its top is free. NO food, NO plates, NO cups: it is NOT the long table of a dining "
        "room or a kitchen",
        "honey wood with pale shavings",
        "dark wood with a green felt strip along it and little pots of paint"),
    "drying rack": (
        "two", False, False,
        "a PAINT DRYING RACK seen FROM THE FRONT AND ABOVE: a wooden frame of slatted "
        "shelves twice as long as it is deep, every shelf full of freshly painted wooden "
        "toys (soldiers, small cars, spinning tops, ducks) set out to dry, with a few drips "
        "of paint on the frame; tall and full, so that nobody stands there. NOT a bookcase "
        "(no books), NOT a shelf of jars",
        "honey wood, the toys in red, blue and yellow",
        "pale grey-painted wood, the toys in green, pink and white-cream"),
    "haystack": (
        "two", True, False,
        "a long HAYSTACK of a hay loft seen FROM THE FRONT AND ABOVE: loose golden hay heaped "
        "LOW and wide, twice as long as it is deep, with a FLAT, soft top where a person "
        "could stand or sit, its sides ragged with loose straws, a pitchfork leaning at "
        "one end. LIGHT and warm, low and rounded, like the hay bale of the game a person "
        "can be on. NOT a tied bale (no cords), NOT a tall pointed stack",
        "golden hay",
        "paler straw-yellow hay with a few green stalks and a red-handled pitchfork"),
}

# The sheets of objects of several squares: two objects to a 4 x 2 sheet
# (h1, v1, h2, v2 each), the last one alone on 2 x 2. In the order of the
# rooms that need them most (a room with one kind first: Hold, Hay Loft).
PAIRS = [("cargo pallet", "cargo net"), ("haystack", "tool bench"),
         ("work table", "drying rack"), ("coal heap", "stalagmites"),
         ("rock pool", "beach grass"), ("lane rope",)]
FIRST_NUMBER = 45  # objects_long_45 ... (40 to 44 are taken)
SHEETS = [f"objects_long_{FIRST_NUMBER + i}" for i in range(len(PAIRS))]

# What each sheet asks the image tool to attach, beside objects_long_18 and
# objects_long_13 (the view), and why.
ATTACH = {
    "cargo pallet": ("christmas_objects", "it shows the one-square SACK: the sacks on the "
                     "pallet are drawn the same way"),
    "cargo net": ("objects_long_9", "it shows the LOG PILE, which the cargo net must NOT look "
                  "like"),
    "haystack": ("objects_variants_3", "it shows the HAY BALE (a tied block) in its two "
                 "variants: the haystack is its loose, low, long cousin"),
    "tool bench": ("objects_variants_5", "it shows the Christmas WORKBENCH (a toy boat, a saw), "
                   "which the tool bench must NOT look like"),
    "work table": ("objects_long_3", "it shows the LONG TABLE of the game (a dining table), "
                   "which the work table must NOT look like"),
    "drying rack": ("objects_long_3", "it also shows the BOOKCASE, which the rack must NOT "
                    "look like"),
    "coal heap": ("objects_long_9", "it shows the LOG PILE, which the coal heap must NOT "
                  "look like"),
    "stalagmites": ("objects_long_28", "it shows the BIG ROCK, which the stalagmites must "
                    "NOT look like"),
    "rock pool": ("objects_long_28", "it shows the BIG ROCK: the rock pool's rocks are the "
                  "same stone"),
    "beach grass": ("objects_dune", "it shows the DUNE of the game, which stands in the same "
                    "Dunes: the grass must match its sand"),
    "lane rope": ("objects_long_22", "it shows the DIVING BOARD and the pool things of the "
                  "game"),
}

# Where each stands: (place id, area) -> objects, added to the plan.
ROOMS = {
    ("home", "Garage"): ["tool bench"],
    ("beach", "Dunes"): ["beach grass"],
    ("beach", "Rocks"): ["rock pool"],
    ("forest", "Cave"): ["stalagmites"],
    ("train", "Engine"): ["coal heap"],
    ("ship", "Hold"): ["cargo pallet", "cargo net"],
    ("hotel", "Pool"): ["lane rope"],
    ("workshop", "Toy Bench"): ["work table"],
    ("workshop", "Paint Room"): ["work table", "drying rack"],
    ("stable", "Hay Loft"): ["haystack"],
}

# The one-square object: the ball basket of the Gym, two variants on one
# image of 2 x 1 cells, cut like the dune (objects/ball_basket.png, _2.png).
ONE_SHEET = "objects_ball_basket"
ONE_FILES = ["ball_basket", "ball_basket_2"]
ONE_ROOMS = {"ball basket": ["school/Gym"]}
ONE_LOOKS = [
    "BALL BASKET, VARIANT 1: a tall wire basket on four small wheels, about as wide as "
    "it is tall, FULL to the brim of sports balls: an orange basketball, a white-cream "
    "and black football, a red ball and a yellow ball, balls heaped above its rim; grey "
    "metal wire with a dark outline",
    "BALL BASKET, VARIANT 2: the same wheeled basket in BLUE-painted wire, holding a "
    "brown rugby ball, a green ball, a cream volleyball and an orange basketball"]
# ---------------------------------------------------------------------------
# What came back on 2026-12-02 (input/new14; docs/Art.md 12.21). Every cell
# was looked at and measured by the cutter. Four objects came back LYING as
# front views of tall things (a bench with its legs and pegboard, a rack of
# shelves, a bunker with a shovel standing up, columns of stone), as tall as
# they are long: over two squares each fills about 60% of their length. Their
# standing drawings are 1.6 to 1.9 times as tall as wide and are cut; the
# lying ones are not, and are asked again on AGAIN_SHEET. (sheet, object,
# drawing) -> why it is not cut; merged into variants.NOT_CUT, which the
# cutter reads.
LYING_TALL = {
    "tool bench": ("a front view of the whole bench with its legs and a tall pegboard, "
                   "1.1 times as long as it is tall, not 2"),
    "drying rack": ("a front view of a tall rack of four shelves, 1.2 times as long as it "
                    "is tall, not 2: it reads as a bookcase of toys"),
    "coal heap": ("a deep bunker seen from the front with the shovel standing up out of "
                  "it, 1.2 to 1.3 times as long as it is tall, not 2"),
    "stalagmites": ("tall pointed columns as high as the drawing is long, 1.3 to 1.4 times "
                    "as long as tall, not 2"),
}
_CAME_ON = {"tool bench": "objects_long_46", "drying rack": "objects_long_47",
            "coal heap": "objects_long_48", "stalagmites": "objects_long_48"}
NOT_CUT = {(sheet, name, way): f"lying, {LYING_TALL[name]}"
           for name, sheet in _CAME_ON.items() for way in ("h1", "h2")}
AGAIN_SHEET = "objects_long_51"
AGAIN_NAMES = list(LYING_TALL)
AGAIN_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the LYING drawings of four objects; their standing "
    "drawings came back well and are in the game. Attach `objects_long_46` (the tool "
    "bench), `objects_long_47` (the drying rack) and `objects_long_48` (the coal heap and "
    "the stalagmites), the sheets they came on: keep their colours, details and pixel "
    "style exactly, and change ONLY the view and the proportions. What went wrong the "
    "first time: every lying drawing was a FRONT VIEW of something tall, as tall as it is "
    "long: "
    + "; ".join(f"the {name}, {why}" for name, why in LYING_TALL.items())
    + ". Over two squares each filled little more than half its length. Seen FROM THE "
    "FRONT AND ABOVE like the piano and the pool table of `objects_long_18` and the "
    "kitchen worktop of `objects_long_42`: mostly the TOP seen from above, and below it a "
    "LOW front face; NO legs standing out below, NOTHING standing up above the top (the "
    "pegboard, the shovel and the tallest stone kept low), and the whole drawing exactly "
    "TWICE as wide as it is tall. Attach `objects_long_18` and `objects_long_42` for that "
    "view. Where an object below is called tall or high, that says nobody could step onto "
    "it, NOT that its drawing may be taller than half its length. The drying rack shows "
    "mostly its TOP shelf full of toys seen from above, and its paint drips are yellow, "
    "blue or green, never red (red drips read as blood).")


def again_sheet():
    # "even": its lying drawings side by side line up and pass for grid lines.
    return dict(cols=4, rows=2, names=AGAIN_NAMES, drawn=False, retry=True, even=True,
                reference=AGAIN_REFERENCE,
                cells=[(name, way) for name in AGAIN_NAMES for way in ("h1", "h2")])


# ---------------------------------------------------------------------------
# Three owner rulings of 2026-12-02 (docs/Art.md 12.22), asked after the
# second tries above.
#
# 1. "Redraw" the LONG BENCH. People can be on it, but its standing drawing
#    reads as a long table (which blocks) and its second variant is a green
#    park bench on iron ends, wrong indoors (the long bench stands in Halls,
#    Shops, Banks, Classrooms...). A new indoor wooden bench, both variants fit
#    for indoors; cut over wide/long_bench_* (the old files are kept in
#    output/old/; the green park bench is kept as wide/park_bench_h1.png and
#    _v1.png for the data to use outdoors if it wants a kind of its own).
#    LONG_OBJECTS["long bench"] takes the new look (it was "seen from above,
#    no back"); the record of the old sheet's prompt is not rewritten.
BENCH_SHEET = "objects_long_52"
BENCH = (
    "three", True, False,
    "a LONG indoor wooden BENCH, a SEAT, seen FROM THE FRONT AND ABOVE like the furniture "
    "of the game: a low BACKREST of one or two rails along its back edge, a flat SEAT of "
    "planks running its whole length below it, and short sturdy LEGS showing under the "
    "front edge at each end and at each third; three equal sections, one per square, "
    "each with a plain flat empty stretch of seat in its middle. It must read at once as "
    "something to SIT on: NOT a table (a table has a wide bare top and no backrest), NOT "
    "a fence or a rail (the seat is the main shape), NOT a crate or a door. Standing, it "
    "runs from the bottom of the cell to the top with its backrest along its LEFT side, "
    "the seat planks running up the cell, and the end of the seat and two short legs "
    "showing at the bottom. Fit for indoors: NO iron park-bench ends, NO green park "
    "paint, NO grass")
BENCH_LOOKS = ("pale honey-coloured wood with a darker rail along the backrest",
               "dark walnut wood with a deep red cushion pad along the seat")
BENCH_WHY = ("its standing drawing reads as a long TABLE (a wide bare top on legs), which "
             "blocks, while people can be on a bench; and its second variant is a green "
             "iron PARK bench, wrong in the indoor rooms it stands in")
BENCH_REFERENCE = (
    "THIS SHEET DRAWS THE LONG BENCH AGAIN (owner, 2026-12-02: \"Redraw\"). Attach "
    f"`objects_long_25`, the sheet the bench in the game came on: {BENCH_WHY}. Do NOT copy "
    "it: draw a new INDOOR bench in the view of the game's furniture. Attach "
    "`objects_long_18` (a piano and a pool table) and `objects_long_4` (a bed and two "
    "sofas, things to sit and lie on) for that view and that scale, and `objects_long_3` "
    "(the long table), which the bench must NOT look like.")
# 2. A HOTEL RECEPTION DESK: the hotel's Lobby has stood with the school
#    pupil's desk. Two squares, blocks.
DESK_SHEET = "objects_long_53"
DESK = (
    "two", False, False,
    "a HOTEL RECEPTION DESK seen FROM THE FRONT AND ABOVE like the furniture of the game: a "
    "polished counter twice as long as it is deep, a panelled front face below its top, "
    "and on its top a round brass service BELL, an open GUEST BOOK with a pen, a small "
    "brass desk LAMP with a green shade and a row of room KEYS on brass tags on a little "
    "board along its back edge, so that no part of its top is free. NOT a school desk, NOT "
    "the bank's service counter (no till, no parcels, no glass screen), NOT a kitchen "
    "counter (no food)")
DESK_LOOKS = ("dark polished mahogany with a cream marble top",
              "honey oak with a deep green leather top and a small vase of flowers")
DESK_REFERENCE = (
    "The object on this sheet is NEW (owner, 2026-12-02): the hotel's lobby needs a "
    "reception desk. It stands beside the objects already drawn and must look as if it came "
    "from the same hand. Attach `objects_long_18` (a piano and a pool table) and "
    "`objects_long_42` (the kitchen worktop): THAT is the view and the length wanted, the "
    "top seen from above with a low front face below it, the whole lying drawing exactly "
    "TWICE as wide as it is tall. Attach `objects_long_40` too: it shows the SERVICE "
    "COUNTER of a bank (a till, parcels), which the reception desk must NOT look like.")
# 3. The standing FENCE reads as a row of poles (posts with a grey strip
#    between them): its pickets are not seen. Asked again, v1 and v2.
FENCE_SHEET = "objects_long_54"
FENCE_WHY = ("the standing fence reads as a row of poles: four posts with a narrow grey "
             "strip between them, the pickets not to be seen")
FENCE_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the two STANDING drawings of the wooden PICKET FENCE; "
    "its lying drawings and corner pieces are in the game and are not asked for. Attach "
    "`objects_long_2` (the lying fence in both variants: dark brown wood; cream-white with "
    "square caps) and copy its pickets, posts, colours and pixels. What went wrong: "
    f"{FENCE_WHY}. Draw the fence RUNNING AWAY FROM THE VIEWER, from the bottom of the "
    "cell to the top, seen from in front and a little ABOVE, turned a little so that the "
    "pickets SHOW: a column of pointed PICKETS one above the other up the cell, each "
    "showing its pointed top and part of its face, overlapping like the scales of a fish, "
    "with a square POST at each end and at each third, all one size (no perspective). It "
    "must read at once as the same picket fence, NOT a row of poles, NOT a ladder or a "
    "railway track, NOT a grey strip. No shadow. The drawing is THREE TIMES as tall as it "
    "is wide; it may be narrow, as a fence is thin, but the pickets fill its width.")


def bench_sheet():
    # "replace": the first drawing is saved again as wide/long_bench.png.
    return dict(cols=2, rows=2, names=["long bench"], drawn=False, retry=True, even=True,
                replace=True, reference=BENCH_REFERENCE,
                cells=[("long bench", way) for way in ("h1", "v1", "h2", "v2")])


def desk_sheet():
    return dict(cols=2, rows=2, names=["reception desk"], drawn=False, service=True,
                even=True, reference=DESK_REFERENCE,
                cells=[("reception desk", way) for way in ("h1", "v1", "h2", "v2")])


def fence_sheet():
    return dict(cols=2, rows=1, names=["fence"], drawn=False, retry=True, even=True,
                reference=FENCE_REFERENCE, cells=[("fence", "v1"), ("fence", "v2")])


OBJECTS["long bench"] = BENCH[:4] + BENCH_LOOKS
OBJECTS["reception desk"] = DESK + DESK_LOOKS
ROOMS[("hotel", "Lobby")] = ["reception desk"]
OWNER_SHEETS = [BENCH_SHEET, DESK_SHEET, FENCE_SHEET]
SHEETS_ALL = [AGAIN_SHEET] + SHEETS + OWNER_SHEETS + [ONE_SHEET]


def sheets():
    """sheet -> spec, for LONG_SHEETS (as the waiting sheets, flag `service`
    so that the cutter clears stray specks and white fringe, and a reference
    of its own)."""
    out = {}
    for sheet, pair in zip(SHEETS, PAIRS):
        cols = 4 if len(pair) == 2 else 2
        refs = [ATTACH[name] for name in pair]
        reference = (
            "The objects on this sheet are NEW, for rooms of the game that need one more "
            "fitting thing, and they stand beside the objects already drawn and must look as "
            "if they came from the same hand. Attach `objects_long_18` (a piano and a pool "
            "table) and `objects_long_13` (a corner desk) as references: THAT is the view "
            "wanted, the top seen from above with a front face below it, and the same chunky "
            "pixels, dark outline, flat shading, light from the top left and size of a "
            "square. "
            + " ".join(f"Attach `{ref}` too: {why}." for ref, why in
                       dict(refs).items()))
        # share 0.8 (input/new14): the outlines of a pallet's base, a table's
        # top and a bunker's rim lined up across a row and passed for grid
        # lines at the usual half; the true lines run the whole sheet.
        out[sheet] = dict(cols=cols, rows=2, names=list(pair), drawn=False, service=True,
                          rooms=True, reference=reference, share=0.8,
                          cells=[(name, way) for name in pair
                                 for way in ("h1", "v1", "h2", "v2")])
    out[AGAIN_SHEET] = again_sheet()
    out[BENCH_SHEET] = bench_sheet()
    out[DESK_SHEET] = desk_sheet()
    out[FENCE_SHEET] = fence_sheet()
    return out


def add_to_plan(long_add):
    for (place, area), names in ROOMS.items():
        long_add.setdefault(place, {}).setdefault(area, []).extend(names)


def one_prompt(p):
    return (
        p.head("TWO DRAWINGS OF ONE OBJECT THAT FILLS ONE SQUARE, a BALL BASKET of a school "
               "gym, in two variants,")
        + "WHAT THIS IS FOR\n\n" + p.BLOCK_RULE + "\n\n"
        "The game's school Gym has a gym mat and a chair, and needs one more thing of its "
        "own. This one is NEW. Attach `objects_sit` (the gym mat) and `objects_variants_7` "
        "(the beach ball): the same chunky pixels, the same dark outline, the same flat "
        "shading, the same light from the top left and the same size of drawing as the "
        "objects there. It is NOT the beach ball: a basket on wheels full of many balls.\n\n"
        "TWO VARIANTS. The two drawings are the SAME KIND of thing, the same size, view and "
        "footprint, and the player must read the same word for both; they differ in colour "
        "and in the details listed. Nothing like a ball of wool or yarn anywhere.\n\n"
        "WHAT TO DRAW - 2 CELLS, LEFT TO RIGHT\n\n"
        f"{p.cells_text(ONE_LOOKS, 2)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 2 COLUMNS x 1 ROW\n\n"
        f"{p.grid_text(2, 1)}\n"
        "- Each drawing is centred in its cell and fills about 80% of its WIDTH, with a "
        "clear white margin on every side. NOTHING touches a grid line.\n"
        "- Both drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        "- 2 x 1 equal cells, thin black grid, white background; no floor drawn.\n"
        "- Each is a wheeled basket full of balls: tall, solid, plainly not a place to "
        "stand.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- It can be named at 40 pixels.\n")


def notes(p):
    """sheet -> (why, what to ask for and attach) for all_art_prompts.txt."""
    out = {}
    for sheet, pair in zip(SHEETS, PAIRS):
        rooms = "; ".join(
            f"the {name}: " + ", ".join(f"{place} {area}" for (place, area), names
                                       in ROOMS.items() if name in names)
            for name in pair)
        cols = 4 if len(pair) == 2 else 2
        attach = ["objects_long_18", "objects_long_13"] + list(
            dict.fromkeys(ATTACH[name][0] for name in pair))
        out[sheet] = (
            f"New (owner, 2026-12-02: {OWNER}) for the rooms left thin when the misfits were "
            f"taken out ({rooms}). Lying and standing, two variants. Cut to "
            "wide/<name>_h1 ... _v2.",
            p.sheet_size(cols, 2) + "; attach sprites/" + ", ".join(
                f"{a}.png" for a in attach))
    out[AGAIN_SHEET] = (
        "The tool bench, the drying rack, the coal heap and the stalagmites LYING, again "
        "(two variants each): their standing drawings from objects_long_46 to _48 are in; "
        "the lying ones are not.",
        p.sheet_size(4, 2) + "; attach sprites/objects_long_46.png, objects_long_47.png, "
        "objects_long_48.png, objects_long_18.png, objects_long_42.png",
        "objects_long_46 to _48 (input/new14, 2026-12-02): lying, each was a front view of "
        "something tall, as tall as it is long: "
        + "; ".join(f"the {name}, {why}" for name, why in LYING_TALL.items()) + ".")
    out[BENCH_SHEET] = (
        "The LONG BENCH drawn again (owner, 2026-12-02: \"Redraw\"): an indoor wooden "
        "bench with a backrest, lying and standing, two variants, both fit for indoors. Cut "
        "over wide/long_bench_* (the old ones kept in output/old/).",
        p.sheet_size(2, 2) + "; attach sprites/objects_long_25.png, objects_long_18.png, "
        "objects_long_4.png, objects_long_3.png",
        f"objects_long_2 and objects_long_25 (2026-12-01): {BENCH_WHY}.")
    out[DESK_SHEET] = (
        "New (owner, 2026-12-02): a HOTEL RECEPTION DESK for the hotel Lobby, which stood "
        "with the school pupil's desk. Two squares, blocks; lying and standing, two "
        "variants. Cut to wide/reception_desk_h1 ... _v2.",
        p.sheet_size(2, 2) + "; attach sprites/objects_long_18.png, objects_long_42.png, "
        "objects_long_40.png")
    out[FENCE_SHEET] = (
        "The FENCE standing, again (two variants): its lying drawings and corner pieces "
        "are in the game. Cut over wide/fence_v1.png and fence_v2.png (the old ones kept in "
        "output/old/).",
        p.sheet_size(2, 1) + "; attach sprites/objects_long_2.png",
        f"owner, 2026-12-02: {FENCE_WHY}.")
    out[ONE_SHEET] = (
        f"New (owner, 2026-12-02: {OWNER}): a ball basket for the school Gym, one square, "
        "blocks, two variants. Cut to objects/ball_basket.png and ball_basket_2.png.",
        p.sheet_size(2, 1) + "; attach sprites/objects_sit.png, objects_variants_7.png")
    return out
