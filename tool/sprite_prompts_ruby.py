"""The ruby round's drawings (owner, 2026-12-02). Part of
tool/write_sprite_prompts.py, which imports this module and passes itself in
as `p` wherever a function needs its shared text (head, grid_text,
cells_text, the rules). Kept apart because that file has a line cap
(test/architecture_test.dart). docs/Art.md 12.24.

The owner's rulings (output/ruby_story/decisions_2026-12-02.md): no murder
anywhere, a thing is stolen; ten things per mode in equal turn; the
necklace "redrawn without a red jewel"; twelve places per mode with new
cat things, a roof-tile floor and four winter things; the Christmas objects
that show a lost thing redrawn; "App icon and store banner: keep the
picture, the magnifying glass looks at a small red ruby on the floor
instead of a detective".

What a sheet holds and in which order is decided here; the cutter
(tool/cut_sheets_ruby.py) reads the same lists, so the two cannot disagree.
Sizes and "on it" of the cat and winter things are those of the places spec
(output/places_per_mode/spec_2026-12-02.md, section 4); the long sheets keep
that spec's numbers (objects_long_55 to _59).
"""

OWNER_THINGS = "owner, 2026-12-02: \"Ten things per mode, in equal turn\""

# ---------------------------------------------------------------------------
# 1 and 2. The things to find. The finds in the game (sprites/things.png:
# wallet, gun, necklace, kitten, fish, ball of wool) are ONE drawing each,
# no second variant, cut to assets/art/things/<name>.png; these are drawn
# and cut the same way. The game looks for things/<key>.png, the key with
# its spaces as underscores.
THINGS_SHEET = "things_2"
THINGS_2 = [
    ("ruby", "a RUBY: ONE large cut red gemstone, cushion cut, seen a little from above, "
     "bright crimson facets in three or four shades of red, two small cream glints on its "
     "top facets and a thin dark outline; no setting, no ring, no chain. It is the star of "
     "the game: the boldest, clearest drawing on the sheet"),
    ("crown", "a CROWN: a small gold crown with five points, each ending in a round gold "
     "ball, a band set with BLUE and GREEN stones; NO red stone, no velvet cap"),
    ("pocket watch", "a POCKET WATCH: a round SILVER pocket watch lying flat, a big cream "
     "face with black hands and small tick marks (no numbers), the winding crown at the "
     "top and a SHORT silver chain curled beside it"),
    ("painting", "a PAINTING: a small landscape painting (a green hill, a blue sky, one "
     "tree) in a THICK carved GOLD frame, seen straight on and leaning back a little"),
    ("gold coin", "a GOLD COIN: ONE big gold coin tilted towards the viewer, a raised rim "
     "and an embossed OAK LEAF in the middle; a coin, not a medal: no ribbon, no hands, no "
     "chain"),
    ("diamond ring", "a DIAMOND RING: a SILVER ring standing up on its band, one big "
     "sparkling PALE-BLUE diamond on top (pale blue and cream facets, never pure white), "
     "seen from the front and a little above; NO red anywhere"),
    # "keys" became one "key" (owner, 2026-12-02).
    ("key", "a KEY: ONE large ornate OLD KEY lying flat, of brass, with a looped bow of "
     "curly scrollwork, a long round shank and a notched bit; ONE key only, no ring, no "
     "bunch, no tag"),
    ("piggy bank", "a PIGGY BANK: a round PINK china piggy bank standing on four short "
     "legs, side view facing right, a coin slot on its back, a curly tail and a friendly "
     "face"),
]
FINDS_SHEET = "things_3"
THINGS_3 = [
    ("necklace", "a NECKLACE, DRAWN AGAIN: a string of cream PEARLS laid in a neat loop, "
     "with ONE small GOLD HEART LOCKET at the bottom. NO red jewel, NO red at all: the game "
     "has a red ruby of its own and the necklace must never be taken for it"),
    ("toy bird", "a TOY BIRD: a small soft toy bird for a cat, of yellow felt with a blue "
     "wing, an orange beak and stitched seams, sitting; plainly a toy, not a live bird"),
    ("collar bell", "a COLLAR BELL: a small BLUE cat collar lying in a loop with a brass "
     "buckle, and a round GOLD bell hanging from it"),
    ("feather toy", "a FEATHER TOY: a short honey-wood wand, a thin dark cord, and at its "
     "end a tuft of bright feathers in TEAL, PURPLE and YELLOW; the cord is thin and "
     "plain, never like wool or yarn"),
    ("cat treat bag", "a CAT TREAT BAG: a small PURPLE paper bag standing up, its top "
     "folded open, a cream panel with a dark PAW PRINT on its front, a few small brown "
     "treat bits spilled beside it; NO fish pictured, no writing"),
    ("sardine tin", "a SARDINE TIN: a flat rounded-rectangle tin seen from above and a "
     "little in front, CLOSED, silver-blue with a yellow band and a ring-pull on its lid; "
     "NO fish drawn on it or coming out of it (the game has a fish of its own)"),
    ("sock", "a SOCK: ONE short ankle SOCK lying flat, cotton, with GREEN and cream "
     "stripes and a darker heel and toe; NOT a Christmas stocking (no fur cuff, no "
     "hanging loop), NOT knitted wool, no red"),
    ("ruby_2", "the RUBY AGAIN, a second drawing to choose from: the same crimson gem in "
     "an OVAL cut, seen a little from above, with two small cream glints and a thin dark "
     "outline; no setting, no ring, no chain"),
]
THINGS_SHEETS = {THINGS_SHEET: THINGS_2, FINDS_SHEET: THINGS_3}


def thing_files(sheet):
    return [name.replace(" ", "_") for name, _ in THINGS_SHEETS[sheet]]


def things_prompt(sheet, p):
    items = [look for _, look in THINGS_SHEETS[sheet]]
    cats = sheet == FINDS_SHEET
    return (
        p.head("eight THINGS TO FIND")
        + "WHAT THESE ARE FOR\n\n"
        "In every puzzle one THING lies hidden on the map, and the puzzle is to find who was "
        "alone with it: who took the ruby, the crown or the painting. "
        + ("In the gentle telling with cats, the cats look for a lost toy or treat. "
           if cats else "")
        + "Each thing is drawn on one cell, on top of a floor and sometimes on top of a "
        "chair or a rug, at the size of a pawn. It is an object, NOT a pawn: it has NO "
        "medallion, NO letter and NO base.\n\n"
        "MATCH THE THINGS ALREADY DRAWN. Attach `things` (a wallet, a pearl necklace, a "
        "kitten, a fish on a plate, a ball of wool; its revolver is retired, do not draw "
        "one): the same chunky pixels, the same dark "
        "outline, the same flat shading, the same light from the top left and the same size "
        "in the cell as those. "
        + ("Attach `things_2` too (a ruby, a crown, a pocket watch, a painting, a gold coin, "
           "a diamond ring, a key, a piggy bank) if it has been made. "
           if cats else "")
        + "The ruby is the one red GEM of the game: nothing else on this sheet has a red "
        "stone or a red jewel.\n\n"
        "WHAT TO DRAW - 8 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(items, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 2 ROWS\n\n"
        f"{p.grid_text(4, 2)}\n"
        "- Each drawing is centred in its cell and fills about 70% of its width, seen from "
        "above and slightly in front, like the other objects of the game. Strong simple "
        "shapes and one main colour each, so that no two can be confused at 30 pixels.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 2 cells, thin black grid, white background, no pure white inside a drawing "
        "(pearls, faces and glints are cream).\n"
        "- Each drawing can be named at 30 pixels.\n"
        + ("- The necklace has no red; the sardine tin and the treat bag show no fish; the "
           "sock is not a stocking; nothing looks like yarn or wool.\n" if cats else
           "- The ruby is the only red thing; the gold coin is not a watch; the ring is "
           "plainly a ring.\n")
        + "- No medallions, no letters, no numbers, no hands, no people.\n")


# ---------------------------------------------------------------------------
# 3. The cat things of the places spec (4.2): one-square ones on two
# sheets, long ones on objects_long_57 to _59, and the roof-tile floor.
# Never a find as decoration (places spec 2.2): no mouse, kitten, fish, ball
# of wool, yarn or knitting, and now no toy bird, bell, feather toy, treat
# bag, sardine tin or sock either.
NO_CAT_FIND = ("Nothing on it shows a mouse, a kitten, a fish, a ball of wool or yarn, a "
               "toy bird, a bell, a feather toy, a bag of treats, a tin or a sock: those are "
               "what the cat puzzles are about")
CAT_ONE_SHEET = "objects_cats_1"
CAT_ONE = [
    ("scratching post", False,
     "SCRATCHING POST, VARIANT 1: a sturdy post wrapped in honey-brown ROPE on a square "
     "beige-carpeted base, a small round beige platform on top; tall and solid, no toy "
     "dangling"),
    ("scratching post_2", False,
     "SCRATCHING POST, VARIANT 2: the same post in paler rope on a GREY carpeted base with "
     "a cream square platform on top"),
    ("cat bed", True,
     "CAT BED, VARIANT 1: a ROUND plush cat bed seen from the front and above, low and soft, "
     "a cream cushion in the middle inside a warm brown rim; LIGHT and empty, nobody in it"),
    ("cat bed_2", True,
     "CAT BED, VARIANT 2: the same round plush bed in soft SAGE GREEN with a pale cream "
     "cushion; light and empty"),
    ("food bowl", False,
     "FOOD BOWL, VARIANT 1: a raised honey-wood stand holding TWO bowls, one of small brown "
     "dry kibble, one of blue water; solid, a thing to stand beside"),
    ("food bowl_2", False,
     "FOOD BOWL, VARIANT 2: the same raised stand painted DARK GREEN holding two cream "
     "ceramic bowls, kibble and water"),
    ("cardboard box", False,
     "CARDBOARD BOX, VARIANT 1: an open brown cardboard box, its four flaps standing up, a "
     "strip of pale tape on one flap; empty; NOT a wooden crate (no planks)"),
    ("cardboard box_2", False,
     "CARDBOARD BOX, VARIANT 2: the same open box a little PALER and wider, one flap bent "
     "down and slightly torn"),
]
CHIMNEY_SHEET = "objects_cats_2"
CHIMNEY = [
    ("chimney", False,
     "CHIMNEY, VARIANT 1: a short square stack of RED BRICK standing on nothing (no roof "
     "drawn), two round clay chimney pots on top and a small wisp of grey smoke"),
    ("chimney_2", False,
     "CHIMNEY, VARIANT 2: the same stack in GREY STONE with one clay pot and one metal cowl, "
     "no smoke"),
]
# 5. The Christmas objects that show a lost thing (places spec 2.3), drawn
# again: the fir tree (a star), the workbench (a toy train), the sack
# (presents and a candy cane). Over objects/<file>.png, the old ones kept in
# output/old/<file>_before.png.
REDRAW_SHEET = "objects_christmas_redraw"
NO_LOST = ("NOTHING of a present, a star, a sleigh bell, a mitten, a candy cane, a snow "
           "globe, a stocking, a wreath, a toy train or a toy drum: those are what the "
           "Christmas puzzles are about, and the player looks for them on the map")
REDRAW = [
    ("fir tree", False,
     "FIR TREE, VARIANT 1 (DRAWN AGAIN): the same decorated Christmas tree in a wooden tub "
     "with gold and red baubles and a gold garland, its top a plain POINTED green tip; NO "
     "star or anything else on top"),
    ("fir tree_2", False,
     "FIR TREE, VARIANT 2 (DRAWN AGAIN): the same tree with RED and SILVER baubles and a "
     "silver tinsel garland in a RED-PAINTED pot, its top a plain pointed green tip; NO star"),
    ("workbench", False,
     "WORKBENCH, VARIANT 1 (DRAWN AGAIN): the same heavy honey-wood workbench with TOOLS "
     "ONLY on it: a hammer, a saw, a small vice and a pot of nails; NO toy of any kind"),
    ("sack", False,
     "SACK, VARIANT 1 (DRAWN AGAIN): the same big bulging red sack, TIED SHUT at the top "
     "with a gold cord, nothing poking out of it"),
]
ONE_SHEETS = {CAT_ONE_SHEET: CAT_ONE, CHIMNEY_SHEET: CHIMNEY, REDRAW_SHEET: REDRAW}
ONE_GRID = {CAT_ONE_SHEET: (4, 2), CHIMNEY_SHEET: (2, 1), REDRAW_SHEET: (2, 2)}
ONE_ATTACH = {
    CAT_ONE_SHEET: ["objects_sit", "objects_indoor", "objects_variants_1"],
    CHIMNEY_SHEET: ["objects_indoor", "objects_outdoor"],
    REDRAW_SHEET: ["christmas_objects", "objects_variants_5", "objects_variants_2"]}


def one_files(sheet):
    return [name.replace(" ", "_") for name, _, _ in ONE_SHEETS[sheet]]


def one_prompt(sheet, p):
    cols, rows = ONE_GRID[sheet]
    cells = ONE_SHEETS[sheet]
    redraw = sheet == REDRAW_SHEET
    sits = [name.split("_")[0] for name, sit, _ in cells if sit]
    blocks = [name.split("_")[0] for name, sit, _ in cells if not sit]
    rule = p.BLOCK_RULE + ((
        f" EXCEPT the {' and '.join(dict.fromkeys(sits))}: a token CAN be placed ON it, so "
        "draw it LIGHT, WARM, low and soft, with a plain flat empty middle and no tall part, "
        "as the chairs and rugs are drawn.") if sits else "")
    names = ", ".join(dict.fromkeys(blocks + sits))
    return (
        p.head(f"{cols * rows} DRAWINGS OF OBJECTS THAT FILL ONE SQUARE ({names.upper()})")
        + "WHAT THESE ARE FOR\n\n" + rule + "\n\n"
        + ("WHY THEY ARE DRAWN AGAIN. Attach `christmas_objects` (variant 1 of all three), "
           "`objects_variants_2` (the second fir tree) and `objects_variants_5` (the second "
           "workbench and sack): they show the fir tree, the workbench and the sack in the "
           "game today. The tree "
           "has a gold STAR on top, the workbench a red TOY TRAIN, the sack PRESENTS and a "
           "CANDY CANE: each is a thing a Christmas puzzle is about, and a player hunting "
           "for the lost star or train is misled. Copy those drawings exactly, the same "
           "colours, view and size, and take ONLY that away. "
           f"{NO_LOST}.\n\n" if redraw else
           "These are NEW objects for the cats' places (a cat cafe, rooftops, homes where "
           "cats live). They stand beside the objects already drawn and must look as if they "
           "came from the same hand: attach "
           + ", ".join(f"`{a}`" for a in ONE_ATTACH[sheet])
           + " for the chunky pixels, the dark outline, the flat shading, the light from the "
           f"top left and the size of a drawing in its cell. {NO_CAT_FIND}.\n\n")
        + "TWO VARIANTS. Where an object is drawn twice, the two drawings are the SAME KIND "
        "of thing, the same size, view and footprint, and the player must read the same "
        "word for both; they differ in colour and in the details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text([look for _, _, look in cells], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROW{'S' if rows > 1 else ''}\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of its WIDTH, with a "
        "clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and slightly "
        "above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; no floor or "
        "roof drawn round anything.\n"
        + (f"- {NO_LOST}.\n" if redraw else f"- {NO_CAT_FIND}.\n")
        + "- What a person can be on is light, low and empty; what blocks is tall and full, "
        "and no darker than the rest (owner, 2026-12-06: \"As light as the rest\").\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


# ---------------------------------------------------------------------------
# 3 and 4. The long things: name -> (shape, sit, landmark, look, variant 1,
# variant 2), as LONG_OBJECTS. Sizes, sit and landmark from the places spec
# (4.1, 4.2; landmark: the toboggan and the ice sculpture).
OBJECTS = {
    "cat tree": (
        "two", False, False,
        "a carpeted CAT TREE seen FROM THE FRONT AND ABOVE: two posts wrapped in rope, two "
        "carpeted platforms at different heights and a round HIDEY HOLE box, on a long "
        "carpeted base twice as long as it is deep; tall and full. No toy dangling from it, "
        "no cat on it",
        "beige carpet and honey-brown rope", "grey carpet with teal platforms and pale rope"),
    "window seat": (
        "two", True, False,
        "a WINDOW SEAT seen FROM THE FRONT AND ABOVE: a low cushioned bench twice as long as "
        "it is deep, with a small window of pale-blue glass in a cream frame along its BACK "
        "edge and two plump cushions; the long seat cushion is LIGHT, flat and empty in each "
        "square, so that it reads as a low bench to sit on",
        "honey wood, a cream seat cushion, blue-and-cream cushions",
        "cream-painted wood, a sage-green seat cushion, yellow cushions"),
    "cat tunnel": (
        "three", False, False,
        "a CAT TUNNEL seen FROM THE FRONT AND ABOVE: a long crinkly fabric tube held round by "
        "wire hoops, three times as long as it is thick, lying on the floor, one end open "
        "and showing its dark inside; empty",
        "royal-blue crinkly fabric with darker hoops",
        "purple fabric with lime-green hoop bands"),
    "skylight": (
        "two", False, False,
        "a SKYLIGHT of a roof seen FROM THE FRONT AND ABOVE: a glass window set in a raised "
        "frame, twice as long as it is wide, lying at the slant of the roof, its glass pale "
        "blue with a cream glint, the frame standing up round it so that plainly nobody "
        "steps there. NO roof tiles drawn round it",
        "a dark honey-wood frame, two panes", "a grey metal frame, one pane propped open"),
    "washing line": (
        "three", False, False,
        "a WASHING LINE seen FROM THE FRONT AND ABOVE: two posts, one at each end, and a "
        "line between them hung with SHIRTS and TOWELS held by pegs, three times as long as "
        "it is tall, the washing filling the line in every square. NO socks, NO woollens, "
        "NO knitting",
        "dark wooden posts, blue shirts and yellow towels",
        "grey metal posts, a striped towel, a green dress and a cream pillowcase"),
    "toboggan": (
        "two", True, True,
        "a TOBOGGAN seen FROM THE FRONT AND ABOVE: a long low flat wooden toboggan of slats "
        "with its FRONT CURLED up and back, a rope along its sides, NO runners (it is NOT "
        "the sledge on curled runners, NOT a sleigh); its flat slats are LIGHT and empty in "
        "each square, a seat for a person",
        "honey-wood slats and a red rope", "dark-stained slats, a cream rope, a green cushion"),
    "snow bank": (
        "two", False, False,
        "a SNOW BANK seen FROM THE FRONT AND ABOVE: a long, tall ridge of packed snow twice "
        "as long as it is deep, pale blue-white (no pure white) with a strong DARK "
        "BLUE-GREY outline and a clearly darker shaded side, shovel marks along its top, so "
        "that it stands out from a pale snow or ice floor. NEVER a snowman: no face, no "
        "balls stacked",
        "a snow shovel with a red blade stuck in one end",
        "a few icicles along its side and two small grey stones at its foot"),
    "ice sculpture": (
        "two", False, True,
        "an ICE SCULPTURE seen FROM THE FRONT AND ABOVE: a long carved block of clear "
        "pale-blue ice on a low dark plinth, twice as long as it is deep, with a strong DARK "
        "BLUE outline and darker blue facets (no pure white); NO star, NO bell, NO tree "
        "shape",
        "a swan with its neck curved, on a grey stone plinth",
        "a rolling wave with a leaping dolphin, on a dark wooden plinth"),
    "feed bin": (
        "two", False, False,
        "a FEED BIN of a stable seen FROM THE FRONT AND ABOVE: a long wooden bin twice as "
        "long as it is deep, its hinged lid propped half open showing golden OATS inside, a "
        "metal scoop resting on the oats; heavy and full. NOT a trough (no water), NOT a "
        "crate",
        "honey wood with dark iron hinges",
        "grey-green painted wood, the lid open a little less, a sack of oats leaning on it"),
}
# Long sheets: two objects to a 4 x 2 sheet at 16:9 (h1, v1, h2, v2 each),
# the skylight alone on 2 x 2 at 1:1 (the market hut, optional, is skipped:
# places spec A1). The numbers are the places spec's; the ORDER is the
# coordinator's: the cats first, then Christmas.
LONG = {"objects_long_57": ("cat tree", "window seat"),
        "objects_long_58": ("cat tunnel", "washing line"),
        "objects_long_59": ("skylight",),
        "objects_long_55": ("toboggan", "snow bank"),
        "objects_long_56": ("ice sculpture", "feed bin")}
LONG_ATTACH = {
    "cat tree": ("objects_long_4", "it shows the sofas: the cat tree stands beside them in "
                 "a living room"),
    "window seat": ("objects_long_25", "it shows the LONG BENCH, which a window seat is "
                    "like but must not copy (a window and cushions)"),
    "cat tunnel": ("objects_long_10", "it shows the LONG RUG, flat; the tunnel is a round "
                   "tube, not a rug"),
    "washing line": ("objects_long_2", "it shows the FENCE: the posts and line of the "
                     "washing line are not a fence"),
    "skylight": ("objects_outdoor", "it shows the WINDOW of the game (pale-blue glass in "
                 "a cream frame): the skylight's glass is drawn the same way"),
    "toboggan": ("christmas_objects", "it shows the one-square SLEDGE on runners, which the "
                 "toboggan must NOT look like"),
    "snow bank": ("objects_snow_pile", "it shows the SNOW PILE: the snow bank is its long, "
                  "low-lying cousin, drawn the same way"),
    "ice sculpture": ("christmas_terrain", "it shows the ICE floor the sculpture stands on: "
                      "the sculpture must stand out from it"),
    "feed bin": ("objects_variants_3", "it shows the HAY BALE of the stable, which "
                 "the feed bin stands beside"),
}
# Where each stands (places spec section 3; most of these rooms are in
# places that wait for this round's pack remake: lib/data/ decides).
ROOMS = {
    "cat tree": ["Home/Living Room", "Apartment Building/Living Room", "Cat Cafe/Play Room"],
    "window seat": ["Home/Living Room", "Apartment Building/Living Room", "Farm/House",
                    "Cat Cafe/Cafe Room", "Cat Cafe/Nap Room", "Cat Cafe/Reading Nook",
                    "Rooftops/Attic"],
    "cat tunnel": ["Cat Cafe/Play Room"],
    "skylight": ["Rooftops/Roofs"],
    "washing line": ["Rooftops/Roofs", "Rooftops/Back Yard"],
    "toboggan": ["Village/Ice Rink", "Winter City/Skating Rink", "Frozen Lake/Open Ice",
                 "Winter Park/Sledge Hill"],
    "snow bank": ["Village/Ice Rink", "Winter City/Skating Rink", "Frozen Lake/Open Ice",
                  "Stable/Frozen Pond", "Winter Park/Frozen Pond"],
    "ice sculpture": ["Village/Ice Rink", "Winter City/Skating Rink"],
    "feed bin": ["Stable/Stalls", "Stable/Hay Loft"],
    "scratching post": ["Home/Living Room", "Apartment Building/Living Room",
                        "Cat Cafe/Play Room"],
    "cat bed": ["Home/Bedroom", "Apartment Building/Bedroom", "Farm/House",
                "Cat Cafe/Play Room", "Cat Cafe/Nap Room"],
    "food bowl": ["Home/Kitchen", "Farm/House", "Cat Cafe/Cafe Room"],
    "cardboard box": ["Home/Hall", "Home/Garage", "Apartment Building/Laundry",
                      "Cat Cafe/Play Room", "Cat Cafe/Hall", "Rooftops/Attic",
                      "Rooftops/Alley"],
    "chimney": ["Rooftops/Roofs"],
}
ON_ICE = ["toboggan", "snow bank", "ice sculpture"]  # places spec 2.1: into `onIce`
# The winter places now in lib/data/christmas.dart (by place id), for the plan
# of the packs (LONG_ADD), with the two kinds the places spec puts in the
# Garage and the Engine of the winter variants (drawn standing; lying asked
# on objects_long_51).
LONG_ADD = {
    ("village", "Ice Rink"): ["toboggan", "snow bank", "ice sculpture"],
    ("wintercity", "Skating Rink"): ["toboggan", "snow bank", "ice sculpture"],
    ("frozenlake", "Open Ice"): ["toboggan", "snow bank"],
    ("winterpark", "Sledge Hill"): ["toboggan"],
    ("winterpark", "Frozen Pond"): ["snow bank"],
    ("stable", "Frozen Pond"): ["snow bank"],
    ("stable", "Stalls"): ["feed bin"],
    ("stable", "Hay Loft"): ["feed bin"],
    ("grandma", "Garage"): ["tool bench"],
    ("snowtrain", "Engine"): ["coal heap"],
}


def add_to_plan(long_add):
    for (place, area), names in LONG_ADD.items():
        long_add.setdefault(place, {}).setdefault(area, []).extend(names)
# The one-square kinds, for the checks against lib/data/ (on sheets of their own).
ONE_KINDS = ["scratching post", "cat bed", "food bowl", "cardboard box", "chimney"]


def long_sheets():
    """sheet -> spec, for LONG_SHEETS (flag `service`: stray specks and the
    white fringe are cleared, as for every new sheet since 2026-12-01)."""
    out = {}
    for sheet, names in LONG.items():
        refs = dict(LONG_ATTACH[n] for n in names)
        reference = (
            "The objects on this sheet are NEW (owner, 2026-12-02), for the places of cat "
            "mode and Christmas mode, and they stand beside the objects already drawn and "
            "must look as if they came from the same hand. Attach `objects_long_18` (a piano "
            "and a pool table) and `objects_long_42` (a kitchen worktop) as references: THAT "
            "is the view wanted, the top seen from above with a low front face below it, the "
            "same chunky pixels, dark outline, flat shading, light from the top left and size "
            "of a square. "
            + " ".join(f"Attach `{r}` too: {why}." for r, why in refs.items())
            + (f" {NO_CAT_FIND}." if sheet in CAT_LONG_SHEETS else f" {NO_LOST}."))
        out[sheet] = dict(cols=4 if len(names) == 2 else 2, rows=2, names=list(names),
                          drawn=False, service=True, reference=reference, share=0.8,
                          cells=[(n, w) for n in names for w in ("h1", "v1", "h2", "v2")])
    return out


CAT_LONG_SHEETS = ["objects_long_57", "objects_long_58", "objects_long_59"]
WINTER_LONG_SHEETS = ["objects_long_55", "objects_long_56"]

# The roof-tile floor (places spec 4.3), one image, cut like floor_tile to
# assets/art/floors/roof_tiles.png. Snowy cobble is skipped (spec A1).
FLOOR_SHEET = "floor_roof_tiles"
ROOF_AGAIN = ""  # what a second try adds (tool/sprite_prompts_round6.py, 12.25)


def floor_prompt(p):
    return (
        "Create ONE square pixel-art image of ONE FLOOR PATTERN for the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT THIS IS FOR\n\n"
        "Every cell of the map has a floor, drawn once on EVERY cell of a room, copy beside "
        "copy. This one is the ground of a new place, ROOFTOPS, where cats walk over the "
        "roofs of a town: the room is a ROOF. Chimneys, skylights and a washing line stand "
        "on it. Attach `terrain` and `floor_tile`: the floors already in the game, quiet and "
        "pale, which this one must sit beside.\n\n"
        "WHAT TO DRAW\n\n"
        "Terracotta ROOF TILES seen from directly above: rows of small rounded clay tiles "
        "overlapping like fish scales, EXACTLY 4 rows of 4 tiles, each row a little offset, "
        "in a PALE warm terracotta with slightly darker joints. Nothing else: no chimney, no "
        "moss patch, no gutter, no shadow."
        + (f" {ROOF_AGAIN}" if ROOF_AGAIN else "") + "\n\n"
        "RULES\n\n"
        "- LIGHT and LOW CONTRAST: a pale, dusty terracotta, about as light as pale sand "
        "with an orange tint; no dark joint, no strong outline. Cream pawns and "
        "dark-outlined objects stand on it and must be seen at a glance.\n"
        "- QUIET: it reads as one even surface, never as a second grid.\n"
        "- SEAMLESS: copies are laid side by side in all four directions and the pattern "
        "runs on without a break.\n"
        "- FILLED EDGE TO EDGE: no margin, border, frame, white or transparent pixels.\n"
        "- ONE square image, 1024 x 1024 pixels. No text.\n\n"
        "FINAL CHECK\n\n"
        "- Pale terracotta roof tiles, whole rows, no seam when tiled.\n"
        "- Squint at it: a pale, even roof, not a board.\n")


# ---------------------------------------------------------------------------
# 6. The icon and the store banner, the same pictures with a ruby under the
# lens (owner: "keep the picture, the magnifying glass looks at a small red
# ruby on the floor instead of a detective"). New names, so that the
# drawings in use stay as they are until these arrive.
ICON_SHEET = "icon_ruby"
FEATURE_SHEET = "feature_graphic_ruby"
FEATURE_SIZE = (1024, 500)
RUBY_LOOK = ("a small cut RUBY, a crimson gem with two cream glints and a dark outline, "
             "lying on the floor of one cell")


def icon_prompt(p):
    return (
        "Create ONE square app icon, 1024 x 1024 pixels, for the game described below.\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "THE SAME PICTURE AS THE ICON IN USE, with ONE change. Attach `icon` (sprites/"
        "icon.png) and copy it: the 3 x 3 map seen from above on a warm deep-red "
        "background, its grey stone walls, the wooden boards top left, the water in the "
        "middle column below, the grass on the right and bottom left, the chair, the tree, "
        "the brass magnifying glass over the lower right corner, the same chunky pixels.\n\n"
        "THE CHANGE: under the lens, where a detective stands today, there is now "
        f"{RUBY_LOOK}, seen magnified through the glass. The TWO DETECTIVES (cream pawns "
        "with dark hats; one with round glasses) both stay on the map, OUTSIDE the lens: "
        "the first where it is (on the boards, left), the one with glasses moved to the "
        "wooden cell at the top middle, so that the two stand on different rows and "
        "columns. The ruby is the brightest red of the picture and reads at once as a "
        "jewel, not a drop or a heart.\n\n"
        "RULES\n\n"
        "- Filled edge to edge, no transparent pixels, no border, no drop shadow.\n"
        "- Keep everything important inside the central 66% of the square: the icon is "
        "cropped to a circle or a rounded square on some phones.\n"
        "- NO text, NO letters, NO numbers.\n"
        "- It must still read at 48 x 48 pixels: a grid, two detectives, a magnifying "
        "glass over a red gem.\n")


def feature_prompt(p):
    return (
        "Create ONE wide banner image for the store page of the game described below, in "
        "the aspect ratio 16:9 (it is cropped afterwards to 1024 x 500).\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "THE SAME PICTURE AS THE BANNER IN USE, with ONE change. Attach `feature_graphic` "
        "(sprites/feature_graphic.png) and copy it: the deep-red cover on the LEFT third, "
        "left EMPTY for the game's name; on the right the map of four rooms on a wooden "
        "table (the checked kitchen, the wooden room with the bookshelf, the red carpet "
        "with the bed, the garden with two trees), its furniture and its cream pawns.\n\n"
        f"THE CHANGE: the brass magnifying glass at the lower right now looks at {RUBY_LOOK} "
        "in the garden, seen magnified through the glass. Everything else stays.\n\n"
        "RULES\n\n"
        "- ASPECT RATIO 16:9, filled edge to edge, no transparent pixels, no border.\n"
        "- The image is cropped to a WIDER strip: the top 7% and the bottom 7% are cut "
        "away. Nothing important there: the table and the red cover simply run on to the "
        "edges. The map, the lens and the ruby are well inside.\n"
        "- NO text, NO letters, NO numbers, no logos.\n"
        "- Cosy and inviting: a puzzle to settle into, not a crime scene.\n")


# ---------------------------------------------------------------------------
# The order of all_art_prompts.txt (the coordinator's, 2026-12-02): things,
# cat finds, cat things, winter things, the redraws, the icon and banner.
SHEETS = [THINGS_SHEET, FINDS_SHEET, CAT_ONE_SHEET, CHIMNEY_SHEET, *CAT_LONG_SHEETS,
          FLOOR_SHEET, *WINTER_LONG_SHEETS, REDRAW_SHEET, ICON_SHEET, FEATURE_SHEET]


def prompts(p):
    out = {s: things_prompt(s, p) for s in THINGS_SHEETS}
    out.update({s: one_prompt(s, p) for s in ONE_SHEETS})
    out[FLOOR_SHEET] = floor_prompt(p)
    out[ICON_SHEET] = icon_prompt(p)
    out[FEATURE_SHEET] = feature_prompt(p)
    return out


def notes(p):
    """sheet -> (why, what to ask for and attach) for all_art_prompts.txt."""
    out = {
        THINGS_SHEET: (
            f"New: the stolen things of Detective mode ({OWNER_THINGS}): ruby, crown, pocket "
            "watch, painting, gold coin, diamond ring, key, piggy bank (the wallet and the "
            "necklace exist). One drawing each, as the finds in the game. Cut to "
            "things/<name>.png.",
            p.sheet_size(4, 2) + "; attach sprites/things.png"),
        FINDS_SHEET: (
            "The NECKLACE drawn again without a red jewel (it would be taken for the ruby; "
            "over things/necklace.png, the old one kept in output/old/), the six new cat "
            f"finds ({OWNER_THINGS}: toy bird, collar bell, feather toy, cat treat bag, "
            "sardine tin, sock) and a second ruby to choose from. Cut to things/<name>.png.",
            p.sheet_size(4, 2) + "; attach sprites/things.png, things_2.png (if made)"),
        CAT_ONE_SHEET: (
            "New for the cats' places (places spec 4.2): scratching post, cat bed (a cat "
            "can be on it), food bowl, cardboard box, two variants each. Cut to "
            "objects/<name>.png and <name>_2.png.",
            p.sheet_size(4, 2) + "; attach sprites/" + ", ".join(
                f"{a}.png" for a in ONE_ATTACH[CAT_ONE_SHEET])),
        CHIMNEY_SHEET: (
            "New for the Rooftops (places spec 4.2): the chimney, two variants. Cut to "
            "objects/chimney.png and chimney_2.png.",
            p.sheet_size(2, 1) + "; attach sprites/objects_indoor.png, objects_outdoor.png"),
        FLOOR_SHEET: (
            "New floor for the Rooftops (places spec 4.3): pale terracotta roof tiles. Cut "
            "to floors/roof_tiles.png if it passes the brightness check.",
            "a 1:1 image, one floor pattern filled edge to edge; attach sprites/terrain.png, "
            "floor_tile.png"),
        REDRAW_SHEET: (
            "The Christmas objects that show a lost thing, drawn again (owner, 2026-12-02): "
            "the fir tree without its star (both variants), the workbench with tools only "
            "(no toy train), the sack tied shut (no presents, no candy cane). Cut over "
            "objects/fir_tree.png, fir_tree_2.png, workbench.png, sack.png (the old ones "
            "kept in output/old/).",
            p.sheet_size(2, 2) + "; attach sprites/" + ", ".join(
                f"{a}.png" for a in ONE_ATTACH[REDRAW_SHEET])),
        ICON_SHEET: (
            "The app icon, the same picture with a small red RUBY under the magnifying glass "
            "instead of a detective (owner, 2026-12-02). Cut to the Android launcher icons "
            "(the old ones kept in output/old/).",
            "a 1:1 image, 1024 x 1024; attach sprites/icon.png"),
        FEATURE_SHEET: (
            "The store banner, the same picture with a small red RUBY under the magnifying "
            "glass (owner, 2026-12-02). Cropped to 1024 x 500 over sprites/"
            "feature_graphic.png (the old one kept in output/old/).",
            "a 16:9 image; attach sprites/feature_graphic.png"),
    }
    for sheet, names in LONG.items():
        rooms = "; ".join(f"the {n}: " + ", ".join(ROOMS[n]) for n in names)
        attach = ["objects_long_18", "objects_long_42"] + list(
            dict.fromkeys(LONG_ATTACH[n][0] for n in names))
        cols = 4 if len(names) == 2 else 2
        mode = "cats'" if sheet in CAT_LONG_SHEETS else "Christmas"
        out[sheet] = (
            f"New for the {mode} places (places spec 4; {rooms}). Lying and standing, two "
            "variants. Cut to wide/<name>_h1 ... _v2 and wide/<name>.png.",
            p.sheet_size(cols, 2) + "; attach sprites/" + ", ".join(
                f"{a}.png" for a in attach))
    return out


def plan():
    """The ruby round's part of long_objects_plan.json: what each new kind
    is and where the places spec puts it. lib/data/ decides."""
    long_kinds = [dict(name=n, shape=s, sit=sit, landmark=lm, on_ice=n in ON_ICE,
                       rooms=ROOMS[n], files=[f"wide/{n.replace(' ', '_')}_{w}.png"
                                              for w in ("h1", "v1", "h2", "v2")])
                  for n, (s, sit, lm, _, _, _) in OBJECTS.items()]
    one = [dict(name=name, sit=sit, rooms=ROOMS[name],
                files=[f"objects/{name.replace(' ', '_')}.png",
                       f"objects/{name.replace(' ', '_')}_2.png"])
           for name, sit, _ in CAT_ONE[::2] + CHIMNEY[::2]]
    return dict(
        ruling="Owner, 2026-12-02 (output/ruby_story/decisions_2026-12-02.md; places spec "
               "output/places_per_mode/spec_2026-12-02.md section 4). docs/Art.md 12.24.",
        long=long_kinds, one_square=one,
        floors=[dict(name="roof_tiles", rooms=["Rooftops/Roofs"],
                     file="floors/roof_tiles.png")],
        things=[f"things/{f}.png" for s in THINGS_SHEETS for f in thing_files(s)],
        redrawn=[f"objects/{f}.png" for f in one_files(REDRAW_SHEET)])
