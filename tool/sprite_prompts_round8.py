"""The round of 2026-12-03 afternoon (output/round_1203/decisions.md): the
train's own objects (problems 52 and 60), the ruby drawn like the icon's
(problem 58) and the tops of the bars of each mode (problems 55 and 56).
Wired in by tool/sprite_prompts_round6.py (its setup calls this one's), so
that tool/write_sprite_prompts.py, which has a line cap, barely changes;
FIRST in all_art_prompts.txt (the owner asked for the new prompts first). Cut
by tool/cut_sheets_round8.py. docs/Art.md 12.28.

The owner's rulings (2026-12-03):
- 52, 60: "no sofa, double bed, rugs or long wooden bench in the train. New
  train objects (prompts for the owner): bunk berths (sleeper), paired seats
  with a little table, luggage rack / suitcase pile, dining car table."
- 58: "The ruby looks like the icon's (the cut square gem)": "New prompt
  matching the icon".
- 55, 56: "Snow; roof tiles + cat; hat + glass": Christmas: white snow above
  the garland, not brown; Cats: a strip of roof tiles with a cat peeking;
  Detective: a band with a detective hat and magnifying glass. The doors on
  the home page get the same tops.
"""

OWNER_TRAIN = ("owner, 2026-12-03 (problems 52, 60): \"no sofa, double bed, rugs or long "
               "wooden bench in the train\"; new train objects: bunk berths, paired seats with "
               "a little table, a luggage rack, a dining car table")

# ---------------------------------------------------------------------------
# 1. The train. Two objects of two squares on one long sheet (h1, v1, h2, v2
# each, cut by cut_long_sheet like every long sheet), two of one square on a
# sheet of their own (two variants each, objects/<name>.png and _2.png).
# The kind ids are these names with spaces as underscores (bunk_berth,
# seat_pair_table, luggage_rack, dining_table); lib/data/ decides where
# they stand. Footprints chosen here, for DATA to follow or overrule: the
# berth is as long as the bed (two squares, on it); the seats with their
# table are two squares, a seat in each, the table across the join (on it);
# the rack and the dining table fill one square and block.
NO_TRAIN = ("NOT a sofa, NOT a double bed, NOT a rug, NOT a long wooden bench: the owner "
            "took those out of the train")
LONG_SHEET = "objects_long_64"
OBJECTS = {
    "bunk berth": (
        "two", True, False,
        "a two-tier BUNK BERTH of a sleeper carriage seen FROM THE FRONT AND ABOVE like the "
        "game's other furniture: two narrow fold-down berths one above the other along a "
        "carriage wall, the UPPER berth's flat mattress top seen from above with a folded "
        "blanket and a small pillow at the left end, the LOWER berth showing as a low front "
        "face under it, a short brass ladder at the right end and a little brass rail along "
        "the upper berth's edge; the mattress top LIGHT, flat and empty in each square. Its "
        "BACK is the carriage wall: along the TOP edge when it lies left to right, along the "
        "LEFT edge when it runs top to bottom. NOT the single bed of the game (a wooden "
        "bedstead with a quilt), NOT a bunk bed of a bedroom, " + NO_TRAIN,
        "dark polished wood, cream sheets and a deep-green blanket",
        "pale oak, cream sheets and a burgundy blanket"),
    "seat pair table": (
        "two", True, False,
        "a PAIR OF FACING TRAIN SEATS with a small TABLE between them, seen FROM THE FRONT "
        "AND ABOVE: one padded train seat in each square, the two FACING EACH OTHER (high "
        "backs at the two outer ends), and between them, across the middle where the two "
        "squares meet, a small fold-out window table with a little lamp or a teacup on it. "
        "Each seat's cushion is LIGHT, flat and empty, a place to sit. The window side is "
        "the back: along the TOP edge when it lies left to right, along the LEFT edge when "
        "it runs top to bottom. Each seat is plainly the game's train seat (attach "
        "`objects_sit`: the blue seat), the two read as one pair. NOT a booth of a diner, "
        + NO_TRAIN,
        "blue seats like the game's train seat, a honey-wood table",
        "red velvet seats like the game's red seat, a dark wood table with a brass edge"),
}
ONE_SHEET = "objects_train_1"
ONE = [
    ("luggage rack", False,
     "LUGGAGE RACK, VARIANT 1: a tall open RACK of brass rails and dark wooden shelves, three "
     "shelves high, each shelf PACKED with small cases of different shapes: a hatbox, a "
     "carpet bag, two small leather cases, a bundle with a strap; the brass rack itself is "
     "the main shape, the cases small inside it. Full, tall, dark: nobody can be on it. NOT a "
     "single suitcase, NOT a trunk (the game has both: attach `objects_indoor`), NOT a "
     "bookcase (no books)"),
    ("luggage rack_2", False,
     "LUGGAGE RACK, VARIANT 2: the same rack in dark green painted metal with pale wooden "
     "shelves, packed with a striped hatbox, a tan case, a blue case and a rolled blanket"),
    ("dining table", False,
     "DINING TABLE, VARIANT 1: a small table for TWO of a dining car, seen from the front and "
     "above: a CREAM tablecloth hanging down at the front, a small brass table LAMP with a "
     "RED fringed shade in the middle of its back edge, two plates with folded napkins, two "
     "glasses and a tiny vase with one flower; full and laid, nobody can be on it. NOT the "
     "plain wooden table of the game (that has no cloth and no lamp)"),
    ("dining table_2", False,
     "DINING TABLE, VARIANT 2: the same table with a PALE GREEN tablecloth, a brass lamp "
     "with a GREEN shade, two teacups and a small cake stand"),
]
ONE_GRID = (2, 2)
ONE_ATTACH = ["objects_indoor", "objects_sit", "objects_variants_1"]
# Kinds lib/data/ may name, in both spellings (the prompt writer's check of
# settings.dart lets them pass).
KINDS = [n for name in [*OBJECTS, "luggage rack", "dining table"]
         for n in (name, name.replace(" ", "_"))]


def one_files():
    return [name.replace(" ", "_") for name, _, _ in ONE]


def long_sheet():
    reference = (
        "The objects on this sheet are NEW, for the TRAIN (its Sleeper, First Class and "
        f"Second Class carriages; {OWNER_TRAIN}). They stand beside the objects already drawn "
        "and must look as if they came from the same hand. Attach `objects_long_18` (a piano "
        "and a pool table) and `objects_long_42` (a kitchen worktop): THAT is the view "
        "wanted, the top seen from above with a low front face below it, the same chunky "
        "pixels, dark outline, flat shading, light from the top left and size of a square. "
        "Attach `objects_sit` too: its blue train SEAT is what each seat of the pair is, and "
        "`objects_long` for the game's single BED, which the berth must NOT look like.")
    return dict(cols=4, rows=2, names=list(OBJECTS), drawn=False, service=True,
                reference=reference, share=0.8,
                cells=[(n, w) for n in OBJECTS for w in ("h1", "v1", "h2", "v2")])


def one_prompt(p):
    cols, rows = ONE_GRID
    return (
        p.head(f"{cols * rows} DRAWINGS OF TRAIN OBJECTS THAT FILL ONE SQUARE (LUGGAGE RACK, "
               "DINING TABLE)")
        + "WHAT THESE ARE FOR\n\n" + p.BLOCK_RULE + "\n\n"
        "These are NEW objects for the TRAIN: the luggage rack for its Luggage Car, the "
        "dining table for its Dining Car. They stand beside the objects already drawn and "
        "must look as if they came from the same hand: attach "
        + ", ".join(f"`{a}`" for a in ONE_ATTACH)
        + " for the chunky pixels, the dark outline, the flat shading, the light from the top "
        f"left and the size of a drawing in its cell. {NO_TRAIN}.\n\n"
        "TWO VARIANTS. Each object is drawn twice; the two drawings are the SAME KIND of "
        "thing, the same size, view and footprint, and the player must read the same word "
        "for both; they differ in colour and in the details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text([look for _, _, look in ONE], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of its WIDTH, with a "
        "clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and slightly "
        "above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        "- 2 x 2 equal cells, thin black grid, white background; no floor drawn round "
        "anything.\n"
        "- The rack is not a suitcase, a trunk or a bookcase; the dining table is not the "
        "plain wooden table: a cloth and a lamp.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


# ---------------------------------------------------------------------------
# 2. The ruby, drawn again like the gem of the icon and the banner (problem
# 58): the classic cut-gem outline, a flat top, the widest line a third of
# the way down and a point at the bottom, as the jewel sign is drawn; NOT
# the rounded cushion of things_2. One image, cut OVER things/ruby.png (the
# one in use kept in output/old/ruby_before.png).
RUBY_SHEET = "things_ruby"
RUBY_FILE = "ruby"
RUBY_LOOK = (
    "ONE RUBY, the same gem as the one under the magnifying glass of the game's icon and "
    "store banner. Attach `icon_ruby` and `feature_graphic_ruby` and COPY THAT GEM: the "
    "classic cut-gem outline seen from the side, as a jewel is drawn on a sign: a FLAT top "
    "edge (the table), short slanting sides running OUT and down to the WIDEST line a third "
    "of the way down (the girdle), then long sides running IN to a single POINT at the "
    "bottom, the whole gem WIDER than it is tall (about 4 wide to 3 tall). Its facets are "
    "drawn as flat planes with straight edges: a row of small facets above the girdle, long "
    "triangular facets below it, in four or five shades of CRIMSON, the facets at the upper "
    "left the lightest (pinkish red), those at the lower right the darkest (deep wine red). "
    "ONE big four-pointed cream SPARKLE on an upper-left facet and one tiny sparkle at the "
    "right, as in the icon. A thick dark outline all round. No setting, no ring, no chain, "
    "no lens, no ground under it")
RUBY_NOT = ("NOT the rounded cushion-cut gem of `things_2` (the one in the game now, which "
            "looks like a red ball with facets), NOT an oval, NOT a heart, NOT a drop")


def ruby_prompt(p):
    return (
        "Create ONE square pixel-art image of ONE THING TO FIND for the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}"
        f"\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT THIS IS FOR\n\n"
        "In Detective mode the thing that was stolen is most often the RUBY of the game's "
        "name. It is drawn on one cell of the map at the size of a person's head, and on "
        "the cards of the statements. The ruby in the game today does not look like the "
        "ruby of the icon and the banner, and it must: one gem everywhere.\n\n"
        "WHAT TO DRAW\n\n"
        f"{RUBY_LOOK}. {RUBY_NOT}.\n\n"
        "MATCH THE THINGS ALREADY DRAWN. Attach `things_2` (a crown, a pocket watch, a gold "
        "coin...): the same chunky pixels, the same dark outline, the same light from the "
        "top left.\n\n"
        "RULES\n\n"
        "- ONE square image, 1:1, the gem centred and filling about 70% of its width.\n"
        "- The background is plain solid WHITE (#FFFFFF), no grid lines, no frame; it is cut "
        "away afterwards. NO pure white inside the gem: the sparkles are cream.\n"
        "- No text, no letters, no numbers.\n\n"
        "FINAL CHECK\n\n"
        "- Shrunk to 40 pixels it is the gem of the icon: flat top, widest a third of the "
        "way down, a point at the bottom, crimson, a cream sparkle at the upper left.\n")


# ---------------------------------------------------------------------------
# 3. The tops of the bars (problems 55, 56). Strips repeated WHOLE along the
# band on top of the bar, as the fairy lights are (`barGarland`, lights.png
# 384 x 136; the band is ModeLook.bandHeight = 32 high): each strip is cut
# to its drawing, 384 wide, to assets/art/ui/<name>.png, and its two ends
# must join so that copies laid end to end run on. The pieces are laid once,
# in the middle of the band. The cat's peeking head is the one drawn
# (ornaments/cat/peek_bar.png), laid over the roof tiles: not asked again.
# The doors on the home page carry the same tops; they need no other size
# (a strip is repeated, so it fits any width).
TOPS_SHEET = "ui_tops"
JOIN = ("its LEFT END and its RIGHT END are cut STRAIGHT and match each other exactly, the "
        "same height and the same pattern, so that copies laid end to end run on without a "
        "break or a step")
TOPS = [
    ("top_christmas_snow", "strip",
     "SNOW BAND, CHRISTMAS: a deep band of fresh SNOW lying along the top of a wooden "
     "beam, about THREE times as long as it is tall: its TOP edge perfectly STRAIGHT (it "
     "lies against the top of the screen), the snow THICK, soft and pale blue-white with "
     "cream lights and light-blue shading (never pure white), its LOWER edge gently lumpy "
     "with a few short ICICLES hanging from it; the snow fills the whole length, no wood "
     "showing above it; " + JOIN),
    ("top_cat", "strip",
     "ROOF TILES, CATS: a band of terracotta ROOF TILES seen from the front, the edge of a "
     "roof, about THREE times as long as it is tall: a straight dark ridge along its TOP, "
     "two rows of round-ended clay tiles overlapping like fish scales below it, its LOWER "
     "edge the scalloped ends of the last row; warm pale terracotta with darker joints, the "
     "colours of the roof-tile floor (attach `floor_roof_tiles`); NO cat, NO chimney on it "
     "(the game lays a peeking cat over it); " + JOIN),
    ("top_detective", "strip",
     "TWEED BAND, DETECTIVE: a band of warm brown-and-cream TWEED cloth in a small even "
     "check, about THREE times as long as it is tall, edged top and bottom with a thin "
     "BRASS trim, quiet and low in contrast (the game's title is written near it); NO hat "
     "or glass on the band itself; " + JOIN),
    ("top_detective_mark", "piece",
     "HAT AND GLASS, DETECTIVE: a dark brown detective's HAT (a fedora with a darker band, "
     "the hats of the detectives on the game's icon) lying a little tilted, and a brass "
     "MAGNIFYING GLASS with a dark wooden handle lying across its front, the lens showing a "
     "pale-blue glint; about twice as wide as it is tall, a straight bottom as if resting on "
     "the band; nothing else"),
]
TOPS_GRID = (2, 2)
TOPS_ATTACH = ["ui_panels", "ui_ornaments_christmas", "ui_ornaments_cats_2",
               "floor_roof_tiles", "icon_ruby"]


def tops_prompt(p):
    cols, rows = TOPS_GRID
    grid = p.WHITE_GRID.format(
        cols=cols, rows=rows, n=cols * rows, ratio="16:9",
        shape_note=("With this aspect ratio a cell is NOT square: it is wider than it is "
                    "tall. That is fine and expected. NEVER stretch or squash a drawing to "
                    "fit its cell: every drawing keeps its true proportions."))
    items = [look for _, _, look in TOPS]
    return (
        p.head("three long BANDS and one small DECORATION for the top bar of the game's "
               "screens, one band for each of its three modes,")
        + "WHAT THESE ARE FOR\n\n"
        "The game's screens have a dark wooden bar at the top (attach `ui_panels`). In each "
        "of its three modes a decorative BAND runs along the top of that bar, and on the "
        "home page along the top of each mode's door: SNOW for Christmas (attach "
        "`ui_ornaments_christmas`: its fairy lights hang just below the snow), ROOF TILES for "
        "the cats (attach `ui_ornaments_cats_2`: a ginger cat peeks over them, already "
        "drawn), TWEED with a hat and a magnifying glass for the detective. A band is "
        "repeated side by side along the whole width of the screen, so its two ends must "
        "join. They do not move and cover no text or button.\n\n"
        "They must look as if drawn by the same hand as `ui_panels`: the same chunky square "
        "pixels, the same dark 1-2 pixel outline, flat shading with one darker tone, light "
        "from the top left; the warm limited palette of the game.\n\n"
        "NOTHING on this sheet may look like a thing a case is about: no present, star, "
        "bell, mitten, candy cane, snow globe, stocking, wreath, toy train or drum; no "
        "mouse, kitten, fish or ball of wool; no ruby, wallet, crown, key or coin. No "
        "text.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid}\n"
        "- A BAND lies left to right across the middle of its cell, filling about 90% of the "
        "cell's width, with a white margin above, below and at both ends. NOTHING touches a "
        "grid line. The hat and glass are centred in their cell.\n\n"
        "FINAL CHECK\n\n"
        "- 2 x 2 equal cells, thin black grid, white background around every drawing.\n"
        "- Each band is about three times as long as tall, its ends cut straight and "
        "matching, so that copies run on.\n"
        "- The snow is thick and fills its band; the tiles have no cat; the tweed has no "
        "hat.\n"
        "- No pure white (snow is pale blue-white and cream); dark outlines; no text.\n")


# ---------------------------------------------------------------------------
# input/new17 (2026-12-03): all four sheets accepted (docs/Art.md 12.29). The
# lying bunk berths came back as a front view of the two tiers, 1.2 and 1.3
# times as long as tall, so in the game they leave a fifth of each end
# square bare; they are cut and in use until this second try is accepted.
BERTH_SHORT = ("drawn as a front view of both tiers, 1.2 and 1.3 times as long as tall, "
               "not 2: it fills only the middle of its two squares")
BERTH_SHEET = "objects_long_65"
BERTH_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the two LYING drawings of the BUNK BERTH. Attach "
    "`objects_long_64`, the sheet it came on: its standing berths and its facing seats are "
    "in the game; keep the berths' colours, ladder, rail and pixels exactly. What went "
    f"wrong: the lying berths were {BERTH_SHORT}. Attach `objects_long_18` and "
    "`objects_long_42` for the view: mostly the TOP seen from above, a LOW front face below "
    "it. So: the UPPER berth's long flat mattress seen from above fills the drawing, its "
    "pillow at the LEFT end and the folded blanket at the right; the lower berth shows only "
    "as a NARROW strip of front face under it; the short ladder lies along the front at the "
    "right end, no taller than that strip. The whole lying drawing is exactly TWICE as wide "
    "as it is tall, and two drawings, variant 1 then variant 2, are side by side.")


def berth_sheet():
    return dict(cols=2, rows=1, names=["bunk berth"], drawn=False, retry=True, even=True,
                reference=BERTH_REFERENCE,
                cells=[("bunk berth", "h1"), ("bunk berth", "h2")])


SHEETS = [LONG_SHEET, ONE_SHEET, RUBY_SHEET, TOPS_SHEET, BERTH_SHEET]
FIRST_TEXT = ("the round of 2026-12-03: the train's own objects (bunk berth, facing seats "
              "with a table, luggage rack, dining table; problems 52, 60), the ruby drawn "
              "like the icon's (problem 58) and the tops of the bars of the three modes "
              "(problems 55, 56).")


def prompts(p):
    return {ONE_SHEET: one_prompt(p), RUBY_SHEET: ruby_prompt(p), TOPS_SHEET: tops_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {
        BERTH_SHEET: (
            "The BUNK BERTH lying, again (both variants): its standing drawings and the "
            "facing seats of objects_long_64 are in the game; the lying berths are in use "
            "but short. Cut over wide/bunk_berth_h1.png, _h2.png and bunk_berth.png.",
            p.sheet_size(2, 1) + "; attach sprites/objects_long_64.png, objects_long_18.png, "
            "objects_long_42.png",
            f"objects_long_64 (input/new17, 2026-12-03): the lying berths were "
            f"{BERTH_SHORT}."),
        LONG_SHEET: (
            "New for the TRAIN (owner, 2026-12-03, problems 52 and 60: no sofa, double bed, "
            "rugs or long bench in the train): the BUNK BERTH (Sleeper) and the FACING SEATS "
            "WITH A TABLE (First and Second Class), two squares each, lying and standing, two "
            "variants. Cut to wide/bunk_berth_h1 ... _v2, wide/seat_pair_table_h1 ... _v2.",
            p.sheet_size(4, 2) + "; attach sprites/objects_long_18.png, objects_long_42.png, "
            "objects_sit.png, objects_long.png"),
        ONE_SHEET: (
            "New for the TRAIN (owner, 2026-12-03): the LUGGAGE RACK (Luggage Car) and the "
            "DINING TABLE (Dining Car), one square each, two variants. Cut to "
            "objects/luggage_rack.png, _2.png, objects/dining_table.png, _2.png.",
            p.sheet_size(2, 2) + "; attach sprites/" + ", ".join(f"{a}.png" for a in ONE_ATTACH)),
        RUBY_SHEET: (
            "The RUBY drawn again like the gem under the lens of the icon and the banner "
            "(owner, 2026-12-03, problem 58). Cut OVER things/ruby.png (the one in use kept "
            "in output/old/ruby_before.png).",
            "a 1:1 image, one drawing on white; attach sprites/icon_ruby.png, "
            "feature_graphic_ruby.png, things_2.png"),
        TOPS_SHEET: (
            "New (owner, 2026-12-03, problems 55 and 56): the tops of the bars and of the "
            "home page's doors: snow for Christmas (above the fairy lights), roof tiles for "
            "the cats (the peeking cat is drawn), tweed for the detective, and a hat with a "
            "magnifying glass laid in the middle of it. Cut to ui/top_christmas_snow.png, "
            "top_cat.png, top_detective.png, top_detective_mark.png.",
            "a 16:9 image, 2 x 2 equal cells; attach sprites/" + ", ".join(
                f"{a}.png" for a in TOPS_ATTACH)),
    }


# The plan's additions for the trains (the art side's proposal; lib/data/
# decides): the owner took the sofa, the beds, the rugs and the long bench out
# of the trains (2026-12-03), which left their areas under the plan's three
# objects of several squares. (place id, area) -> kinds.
LONG_ADD = {
    ("train", "Sleeper"): ["bunk berth"],
    ("train", "Second Class"): ["seat pair table"],
    ("snowtrain", "Sleeper"): ["bunk berth", "seat pair table"],
    ("snowtrain", "First Class"): ["seat pair table", "piano"],
    ("snowtrain", "Second Class"): ["seat pair table", "ski rack"],
    ("snowtrain", "Engine"): ["ladder"],
    ("snowtrain", "Luggage Car"): ["ski rack"],
}


def setup(p):
    """Wire this round into the prompt writer `p` (write_sprite_prompts)."""
    for (place, area), names in LONG_ADD.items():
        p.LONG_ADD.setdefault(place, {}).setdefault(area, []).extend(names)
    p.LONG_OBJECTS.update(OBJECTS)
    p.LONG_PROPOSED.extend(OBJECTS)  # in no area of the packs yet: lib/data/ decides
    p.LONG_SHEETS[LONG_SHEET] = long_sheet()
    p.LONG_SHEETS[BERTH_SHEET] = berth_sheet()
    p.ruby.ONE_KINDS.extend(KINDS)  # the check of settings.dart lets them pass
