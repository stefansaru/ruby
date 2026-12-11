"""Second variants of the one-square objects, the bookshelf and the service
counter (owner, 2026-12-01). Part of tool/write_sprite_prompts.py, which
imports this module and passes itself in as `p` wherever a function needs its
shared text (head, grid_text, the checks). Kept apart because that file has a
line cap (test/architecture_test.dart). docs/Art.md 12.14.

The owner's words, 2026-12-01:

- "when having multiple objects of the same kind in the same room, it is
  preferred to use both variants of that object for more visual variety";
  asked about the one-square objects: "generate drawings of the one-square
  objects". So every one-square object the packs use gets a SECOND VARIANT:
  the same kind of thing, the same size, view and footprint, other colours
  and one or two other details. File: assets/art/objects/<name>_2.png
  (spaces as underscores); variant 1 stays assets/art/objects/<name>.png.
- Problems 21 and 23 of that day: the `counter` is drawn as a kitchen
  counter (cake, coffee) and the `shelf` as a pantry shelf (jars, tins), so
  they look wrong in banks, post offices, libraries and halls. Two new
  objects: the SERVICE COUNTER (two squares, blocks; wide/service_counter_h1
  ...) and the BOOKSHELF (one square, blocks; objects/bookshelf.png and
  bookshelf_2.png). lib/data/ is changed to use them when they arrive.
- 2026-12-02: the KITCHEN WORKTOP (two squares, blocks; docs/Art.md 12.18),
  a kitchen counter with no till for the Kitchens and the Galley.
"""

OWNER_WORDS = (
    "\"when having multiple objects of the same kind in the same room, it is preferred to "
    "use both variants of that object for more visual variety\"")

# ---------------------------------------------------------------------------
# The second variants. name -> (variant 1 as it is drawn today, looked at on
# 2026-12-01 in assets/art/objects/<name>.png; variant 2 to draw). Variant 2
# changes colour and one or two details and nothing else.

VARIANTS = {
    # furniture
    "chair": ("a ladder-back chair of honey-brown wood with a RED seat cushion",
              "the same ladder-back chair in DARK WALNUT wood with a BLUE seat cushion, and "
              "a gently curved top rail on its back"),
    "table": ("a square honey-brown wooden table with a small cream-and-blue vase of green "
              "sprigs on it",
              "the same square table in DARKER reddish-brown wood, with a small cream lace "
              "doily in the middle and a little bowl of red apples on it instead of the vase"),
    "shelf": ("an open honey-wood shelf unit of three boards, filled with cardboard boxes, "
              "glass jars with coloured lids, tins, a folded cloth and a small sack",
              "the same open shelf unit PAINTED PALE SAGE GREEN, its boards holding wicker "
              "baskets, a stack of cream bowls, green glass bottles and a striped jar; still "
              "NO books anywhere on it"),
    "stool": ("a round stool with a RED top on four honey-wood legs joined by rungs",
              "the same round stool with a DARK-GREEN top on darker brown legs, and a "
              "small cream stitched rim round the top"),
    "armchair": ("a plump RED armchair with a GREEN cushion and short wooden feet",
                 "the same plump armchair in deep MOSS GREEN with a RED-AND-CREAM TARTAN "
                 "cushion and the same short wooden feet"),
    "desk": ("a school desk: honey-wood top on grey metal legs, an open book and a pencil "
             "on it, a shelf under the top",
             "the same school desk with a PALE GREY top on DARK-BLUE metal legs, a closed "
             "red exercise book, a ruler and an apple on it"),
    # plants and trees
    "pine tree": ("a dark blue-green pointed pine of four ragged tiers with brown cones, on "
                  "a short red-brown trunk",
                  "the same pointed pine with FRESHER MID-GREEN needles with lighter "
                  "yellow-green tips, NO cones, and its tip leaning slightly to one side; "
                  "still no decoration and no snow"),
    "tree": ("a round leafy tree: a broad, light-green round crown on a short brown trunk",
             "the same kind of leafy tree with a TALLER, OVAL crown in DEEPER green and a "
             "slimmer trunk with a small knot hole"),
    "plant": ("a leafy pot plant with long pointed leaves in a terracotta pot",
              "a bushy FERN with arching feathery fronds in a glazed DARK-BLUE pot of the "
              "same size"),
    "flower bush": ("a low round green bush covered in large PINK and RED roses",
                  "the same low round flower bush with large YELLOW and PEACH roses on "
                  "slightly darker leaves"),
    "bush": ("a thick round bright-green bush with small red berries",
             "the same thick round bush in a DARKER green with small BLUE-PURPLE berries"),
    "apple tree": ("a small round leafy tree with big bright RED apples, short brown trunk",
                   "the same small apple tree with a LIGHTER green crown and apples that are "
                   "RED WITH A YELLOW BLUSH, and one apple lying at the foot of the trunk"),
    "fir tree": ("a decorated Christmas tree in a wooden tub: gold and red baubles, a gold "
                 "garland, a gold star on top",
                 "the same decorated Christmas tree with RED and SILVER baubles and a "
                 "SILVER tinsel garland, in a RED-PAINTED pot, the same gold star on top"),
    "palm": ("a palm tree with a curved trunk leaning right and five green fronds",
             "the same palm with its trunk leaning to the LEFT, DARKER green fronds and a "
             "cluster of three brown coconuts under them"),
    # outdoor and nature
    "rock": ("a big grey boulder of rounded blocks with green moss patches",
             "the same big boulder in PALE WARM GREY with NO moss, a few dark cracks and a "
             "small tuft of grass at its foot"),
    "hay bale": ("a golden rectangular hay bale tied with two brown cords",
                 "the same rectangular hay bale in PALER straw yellow, tied with two RED "
                 "cords, a few loose straws on its flat top"),
    "ice hole": ("a round hole of dark-blue water in pale ice, ringed with broken ice "
                 "chunks",
                 "the same hole cut in the ice, a little SQUARER, darker TEAL water with one "
                 "small floating ice chunk, and a short wooden fishing rod lying beside it"),
    "campfire": ("a ring of grey stones round crossed logs with a big cheerful orange flame",
                 "the same ring of stones in DARKER grey, the logs stacked as a small TEPEE, "
                 "a smaller YELLOW flame with a few sparks"),
    "fountain": ("a round grey stone fountain of two tiers with blue water and a jet",
                 "the same round fountain in WARM SAND-COLOURED stone, ONE tier, with a "
                 "small stone fish in the middle spouting the jet"),
    "lamp": ("a black iron street lamp post with a glowing square lantern on top",
             "the same street lamp post painted DARK GREEN, with a ROUND glowing globe lamp "
             "on top and a curly iron bracket under it"),
    "postbox": ("a red round pillar postbox with a dark cap and a black base, no writing",
                "the same red pillar postbox, a little SLIMMER, with a DOMED dark-red cap "
                "and a gold band under it, the slot showing; still no writing"),
    # Christmas
    "sack": ("a big bulging red sack tied with a gold cord, a teddy bear, presents and a "
             "candy cane poking out",
             "the same big bulging sack in DARK GREEN tied with a RED cord, a wooden "
             "rocking-horse head, a red ball and a folded kite poking out"),
    "sledge": ("a child's sledge of honey-wood slats on red curled runners, with a rope",
               "the same sledge with DARK-STAINED slats on BLUE curled runners and a cream "
               "rope"),
    "stall": ("a Christmas market stall with a red-and-cream striped awning, presents and "
              "small toys on its wooden counter",
              "the same market stall with a GREEN-AND-CREAM striped awning, gingerbread "
              "biscuits, steaming mugs and a string of small coloured lights on its counter"),
    "lantern": ("a black lantern post with a glowing yellow lamp and a holly sprig",
                "the same lantern post painted DARK GREEN, the lamp glowing, a small RED "
                "RIBBON BOW in place of the holly and a little snow on the lamp's roof"),
    "stove": ("a black iron kitchen stove on legs with a chimney pipe and a kettle on it",
              "the same kitchen stove in DARK-RED enamel with BRASS handles and a copper "
              "pot on it in place of the kettle"),
    "workbench": ("a heavy honey-wood workbench with a red toy train and a hammer on it",
                  "the same heavy workbench in DARKER wood with a half-painted wooden toy "
                  "BOAT, a paint brush and a small saw on it"),
    "fireplace": ("a red-brick fireplace with a lit fire and two stockings on the mantel",
                  "the same fireplace in GREY STONE with a lit fire, a pine garland with "
                  "red berries along the mantel and two candles; no stockings"),
    # stores and containers
    "crate": ("a honey-wood crate with crossed planks on its sides",
              "the same crate in DARKER reddish-brown wood with crossed planks, and straw "
              "poking out from under its lid"),
    "barrel": ("a wooden barrel with dark iron hoops",
               "the same barrel in DARKER oak with BRASS hoops and a small wooden tap near "
               "the bottom"),
    "bin": ("a round ribbed grey metal litter bin with a lid and handles",
            "the same round litter bin painted DARK GREEN, smooth sides with no ribs and a "
            "domed lid"),
    "paint pot": ("an open grey tin of bright RED paint with a brush across it and a red "
                  "drip",
                  "the same open tin with bright BLUE paint, a brush with a YELLOW handle "
                  "across it and a blue drip down its side"),
    "suitcase": ("a brown leather suitcase standing upright, brass corners, two buckled "
                 "straps, a handle on top",
                 "the same upright suitcase in TEAL-BLUE with CREAM straps and corners, and "
                 "two round travel stickers with no writing"),
    "trunk": ("a dark-brown travel trunk with brass corners and two straps",
              "the same travel trunk in DARK GREEN with brass corners and studs and ONE wide "
              "leather strap"),
    "vase": ("a tall cream vase with a blue pattern on a small wooden plinth",
             "a tall TERRACOTTA-RED vase with two small handles and a black band pattern, "
             "on the same small wooden plinth"),
    "statue": ("a grey stone bust of a woman on a grey stone pedestal",
               "a BRONZE-GREEN bust of a bearded man on a DARK-GREY pedestal"),
    # to be on, sit and lie
    "rug": ("a round woven rug in red and cream rings with a short fringe",
            "the same round woven rug in BLUE and CREAM rings with a short fringe"),
    "bench": ("a park bench of green slats on green iron ends",
              "the same park bench with HONEY-BROWN wooden slats on BLACK iron ends"),
    "seat": ("a padded blue train seat with a headrest on a grey base",
             "the same padded train seat in DEEP RED with a CREAM headrest cover"),
    "log": ("a short fallen log, brown bark with a pale cut end and a stub of branch",
            "the same short log of PALE GREY BIRCH bark with dark marks and a patch of moss"),
    "tent": ("a small orange ridge tent with its flap open",
             "the same small ridge tent in GREEN with a BROWN flap and a little red pennant "
             "on its top"),
    "mat": ("a flat blue gym mat folded in two parts",
            "the same flat gym mat in RED with a darker red border"),
    "towel": ("a beach towel laid flat in yellow and cream stripes with a fringe",
              "the same beach towel in PINK and TURQUOISE stripes with a fringe"),
    "sunbed": ("a sunbed of cream frame with a turquoise mattress",
               "the same sunbed with a DARK WOODEN frame and an ORANGE-AND-CREAM striped "
               "mattress"),
    # animals and things
    "cow": ("a black-and-white cow standing, facing right",
            "the same cow standing, facing right, in BROWN with a CREAM face and a small "
            "bell on a strap round its neck"),
    "pig": ("a pink pig standing, facing right",
            "the same pig standing, facing right, pink with big BLACK patches"),
    "duck": ("a mallard duck swimming, facing right: dark-green head, brown body, small "
             "ripples",
             "a CREAM farm duck swimming, facing right, with an ORANGE beak and a small "
             "pale-blue ring of ripples"),
    "skeleton": ("a friendly cream dinosaur skeleton (a big-headed one) on a low wooden "
                 "stand",
                 "a friendly cream LONG-NECKED dinosaur skeleton on the same low wooden "
                 "stand"),
    "swim ring": ("a red-and-cream striped swim ring floating flat, a thin ripple round it",
                  "the same swim ring in YELLOW-AND-BLUE stripes"),
    "beach ball": ("a beach ball of red, yellow, blue and cream segments",
                   "the same beach ball in GREEN, ORANGE, PINK and CREAM segments"),
    "swing": ("a red playground swing: a red frame, two chains, a red seat",
              "the same swing with a frame of HONEY-WOOD poles and a GREEN seat on two "
              "ropes"),
    "umbrella": ("a red-and-cream striped beach umbrella, open, on a wooden pole",
                 "the same open beach umbrella in BLUE-AND-CREAM stripes with a scalloped "
                 "edge"),
}

# The bookshelf (problem 23): new, one square, blocks; two drawings on the
# first sheet. Its cells are files of their own: objects/bookshelf.png and
# bookshelf_2.png. Meant for the Library, the Hall, the Classroom and a
# Study; lib/data/ is changed to use it when the drawings arrive.
BOOKSHELF = {
    "bookshelf": (
        "a LOW BOOKSHELF: a short open wooden shelf unit, about as wide as it is tall and "
        "only waist high, mid-brown wood, with TWO shelves packed with upright books in red, "
        "blue, green and mustard, one book lying flat, and a small potted green plant on its "
        "top. It must be told at once from the BOOKCASE of the game (two squares long and "
        "tall) and from the SHELF of the game (boxes, jars and tins, NO books): this one is "
        "SHORT and holds ONLY BOOKS. It is NOT the tall bookshelf on `objects_indoor`, "
        "which is retired"),
    "bookshelf_2": (
        "the same LOW BOOKSHELF painted DARK BOTTLE GREEN, its books in cream, brown and "
        "dark red with two of them leaning, and on its top a short stack of two books and a "
        "cream candle in a brass holder"),
}
BOOKSHELF_ROOMS = ["Library", "Hall", "Classroom", "Study"]

# The sheets, 4 x 2 at 16:9, eight cells each, grouped so that a sheet is one
# kind of thing. In the order to generate them: by the most used object on
# the sheet, counted in the cases of lib/data/cases_*.dart on 2026-12-01
# (squares where it stands): shelf 538, pine tree 478, hay bale 434, crate
# 425, sack 337, rug 281, duck 88. The bookshelf is new and goes first.
VARIANT_SHEETS = {
    "objects_variants_1": ("furniture", ["bookshelf", "bookshelf_2", "chair", "table",
                                         "shelf", "stool", "armchair", "desk"]),
    "objects_variants_2": ("plants and trees", ["pine tree", "tree", "plant", "flower bush",
                                                "bush", "apple tree", "fir tree", "palm"]),
    # The dune is drawn again, both variants, on a sheet of its own (REDRAWS,
    # problem 28): its cell here is left empty so that it is not drawn twice.
    "objects_variants_3": ("outdoor and nature", ["rock", "hay bale", "ice hole",
                                                  "campfire", "fountain", "lamp",
                                                  "postbox", None]),
    "objects_variants_4": ("stores and containers", ["crate", "barrel", "bin", "paint pot",
                                                     "suitcase", "trunk", "vase", "statue"]),
    # The snow pile too is drawn again on a sheet of its own (owner, 2026-12-01:
    # "Yes, redraw"); its cell is left empty.
    "objects_variants_5": ("Christmas", ["sack", "sledge", "stall", "lantern",
                                         "stove", "workbench", "fireplace", None]),
    "objects_variants_6": ("things to sit and lie on", ["rug", "bench", "seat", "log",
                                                        "tent", "mat", "towel", "sunbed"]),
    "objects_variants_7": ("animals and things", ["cow", "pig", "duck", "skeleton",
                                                  "swim ring", "beach ball", "swing",
                                                  "umbrella"]),
}

# The things the Christmas cases are about: no second variant may show one,
# or it could be taken for the thing that is lost.
LOST_THINGS = ("a reindeer, a present, a star, a sleigh bell, a mitten, a candy cane, a "
               "snow globe, a stocking, a wreath, a toy train or a toy drum")


def file_of(name):
    """The file stem a cell is cut to: <name>_2, or the bookshelf's own; None
    for an empty cell (the cutter skips it)."""
    if name is None:
        return None
    return name if name in BOOKSHELF else name.replace(" ", "_") + "_2"


def drawn(names):
    """The cells of a sheet that hold a drawing."""
    return [n for n in names if n is not None]


def variant_files(sheet):
    return [file_of(name) for name in VARIANT_SHEETS[sheet][1]]


def source_sheet(name, p):
    """The sheet in sprites/ that holds variant 1 of an object."""
    if name in BOOKSHELF:
        return "objects_indoor"
    if name == "shelf":
        return "objects_shelf"  # it replaced the shelf of objects_indoor
    for sheet, names in (("objects_sit", p.SHEET_SIT), ("objects_indoor", p.SHEET_INDOOR),
                         ("objects_outdoor", p.SHEET_OUTDOOR),
                         ("objects_nature", [n for n, _, _ in p.NATURE_OBJECTS]),
                         ("christmas_objects", p.CHRISTMAS_SHEET),
                         ("places_objects_1", p.MORE_SHEET_1),
                         ("places_objects_2", p.MORE_SHEET_2)):
        if name in names:
            return sheet
    raise KeyError(name)


def attach(sheet, p):
    return list(dict.fromkeys(source_sheet(n, p) for n in drawn(VARIANT_SHEETS[sheet][1])))


def one_square_kinds(p):
    """{name: a person can be on it} of every one-square object of the places
    in the packs (settings.dart and christmas.dart)."""
    _, everyday = p.read_settings()
    christmas, _, _ = p.read_christmas()
    out = {}
    for kinds in (everyday, christmas):
        for name, k in kinds.items():
            if not k["wide"]:
                out[name] = k["sit"]
    return out


def check(p):
    """Every one-square object of the packs has exactly one second variant on
    one sheet, every sheet has eight cells, and every look is written."""
    check_worktop_rooms(p)
    # Not the one-square kinds drawn in both variants on a sheet of their own
    # (the ball basket, 12.20; the ruby round's cat things, 12.24): p.LONG_NAMES.
    kinds = {n: s for n, s in one_square_kinds(p).items() if n not in p.LONG_NAMES}
    cells = [n for _, names in VARIANT_SHEETS.values() for n in drawn(names)]
    # The dune and the snow pile: both variants on a sheet of their own
    # (problem 28 and the owner's "Yes, redraw", 2026-12-01).
    redrawn = [r["name"] for r in REDRAWS.values()]
    cells += redrawn
    problems = []
    for name in redrawn:
        if kinds.get(name):
            problems.append(f"the {name} can be stood on in lib/data/: its new drawing is "
                            "asked for as an object that blocks")
    for sheet, (_, names) in VARIANT_SHEETS.items():
        if len(names) != 8:
            problems.append(f"{sheet} has {len(names)} cells, not 8")
    # The objects of the places that waited (MORE_LOOKS, WAITING_ONE) joined
    # the packs in the ruby round (2026-12-02) with one drawing: a note, not a
    # stop, until the owner asks for their second variants (docs/Art.md 12.24).
    waited = set(p.MORE_LOOKS) | {n for n, _, _ in p.WAITING_ONE}
    for name in sorted(set(kinds) - set(cells)):
        if name in waited:
            print(f"note     {name!r} has no second variant yet (a place that waited)")
            continue
        problems.append(f"{name!r} is a one-square object of the packs with no second variant")
    for name in cells:
        if name not in BOOKSHELF and name not in VARIANTS and name not in redrawn:
            problems.append(f"{name!r} is on a sheet of variants but has no look in VARIANTS")
        if cells.count(name) > 1:
            problems.append(f"{name!r} is on two sheets of variants")
    for name in VARIANTS:
        if name not in cells:
            problems.append(f"{name!r} has a look in VARIANTS but is on no sheet")
    if problems:
        raise SystemExit("the second variants are not sound:\n  " + "\n  ".join(problems))


def variants_prompt(sheet, p):
    theme, cells = VARIANT_SHEETS[sheet]
    names = drawn(cells)
    count = {8: "eight", 7: "seven"}.get(len(names), str(len(names)))
    kinds = one_square_kinds(p)
    refs = attach(sheet, p)
    items = []
    for name in cells:
        if name is None:
            items.append(None)
            continue
        if name in BOOKSHELF:
            which = "1" if name == "bookshelf" else "2"
            items.append(f"BOOKSHELF (BLOCKS), NEW, VARIANT {which}: {BOOKSHELF[name]}")
            continue
        now, two = VARIANTS[name]
        kind = "ON IT" if kinds.get(name) else "BLOCKS"
        items.append(f"{name.upper()} ({kind}), VARIANT 2 [variant 1, on "
                     f"`{source_sheet(name, p)}`, is {now}]: {two}")
    def listed(words):
        return ", ".join(words[:-1]) + (" and " if len(words) > 1 else "") + words[-1]

    where = "; ".join(
        f"`{ref}` holds the first " + listed(
            [n for n in names if n not in BOOKSHELF and source_sheet(n, p) == ref])
        for ref in refs if any(n not in BOOKSHELF and source_sheet(n, p) == ref
                               for n in names))
    christmas = (p.CHRISTMAS_NOTE if theme == "Christmas" else "")
    book = (
        "TWO CELLS ARE NEW OBJECTS, not variants: the BOOKSHELF, in its two variants. The "
        "game has a long BOOKCASE of two squares and a SHELF of stores (boxes, jars and "
        "tins); a library, a hall or a classroom needs a short shelf of books that fills ONE "
        "square. `objects_indoor` shows an old tall bookshelf that is retired: the new one is "
        "LOWER and plainly a different piece of furniture.\n\n" if "bookshelf" in names
        else "")
    return (
        p.head(f"{count} OBJECTS THAT FILL ONE SQUARE ({theme}), each the SECOND VARIANT of an "
               "object already in the game,")
        + "WHAT THESE ARE FOR\n\n" + christmas
        + "Most objects of the game fill one map cell, and each was drawn once. The owner of "
        f"the game asked for a second drawing of each: {OWNER_WORDS}. So when a room has two "
        "chairs, one is the chair already drawn and the other is the chair drawn here.\n\n"
        "A SECOND VARIANT is the SAME KIND of thing as the drawing already in the game: the "
        "same size, the same view (seen from the front and slightly above, as in a classic "
        "top-down RPG), the same footprint in its square and the same pose, and clearly the "
        "same word at a glance. It differs in COLOUR and in ONE OR TWO DETAILS, exactly as "
        "listed for each object below: never another object, never another view, never "
        "larger or smaller. Side by side, the two must look like two pieces of one set.\n\n"
        f"Attach {', '.join(f'`{r}`' for r in refs)}, the sheets already in the game: "
        f"{where}. Look at each first drawing and draw its second variant with the same "
        "chunky pixels, the same dark outline, the same flat shading, the same light from "
        "the top left and the same size of drawing. Do NOT draw the first variant again: "
        "every cell here is the NEW drawing.\n\n" + book
        + "Objects marked ON IT are things a token can be placed on: like their first "
        "variant they stay low, flat, LIGHT and warm, with a plain flat middle that leaves "
        "room for a round token. Objects marked BLOCKS stay tall, solid and with a strong "
        "silhouette that fills the cell, in medium warm colours no darker than their first "
        "variant (owner, 2026-12-06: \"As light as the rest\"). The player tells the two "
        "groups apart by "
        f"exactly this. No second variant shows {LOST_THINGS}: those are what the "
        "Christmas cases are about.\n\n"
        + ("" if len(names) == len(cells) else
           f"ONLY {count.upper()} DRAWINGS: the last cell stays EMPTY, plain white inside its "
           "grid lines. Draw nothing there.\n\n")
        + "WHAT TO DRAW - 8 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(items, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 2 ROWS\n\n"
        f"{p.grid_text(4, 2)}\n"
        "- Each drawing is centred in its cell and fills about 80% of it, with a clear white "
        "margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and slightly "
        "above, as in a classic top-down RPG, at the size of the first variants on the "
        "reference sheets.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 2 equal cells, thin black grid, white background"
        + (".\n" if len(names) == len(cells) else "; the last cell empty.\n")
        + "- Every drawing is the second variant of its object: the same kind, size, view and "
        "pose as the first, in the colours and with the details listed.\n"
        "- Every object is recognisable on its own at 40 pixels and cannot be mistaken for "
        "another object of the game.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# ---------------------------------------------------------------------------
# The service counter (problem 21): new, two squares, blocks. One sheet of
# 2 x 2 cells: h1, v1, h2, v2, cut by cut_long_sheet to wide/service_counter_
# h1.png ... and wide/service_counter.png (the first drawing). Placed in the
# plan (LONG_ADD) in the rooms it is meant for; lib/data/ uses it when the
# drawings arrive.

SERVICE_SHEET = "objects_long_40"
SERVICE_COUNTER = (
    "two", False, False,
    "a SERVICE COUNTER of a bank, a post office or a shop till, seen FROM THE FRONT AND "
    "ABOVE like the furniture of the game: a long, solid counter twice as long as it is "
    "deep, a panelled front face below its top, and on its top a small brass TILL at one "
    "end, a round brass service BELL, an open LEDGER, a pen in a stand and a neat stack of "
    "papers and small brown parcels, so that no part of its top is free. NO food, NO cups, "
    "NO jars, NO cake, NO coffee machine: it is NOT the kitchen counter of the game",
    "dark polished wood with a dark-green leather top",
    "pale oak with a cream-grey top and a low pale-blue glass screen along its back edge")
SERVICE_ROOMS = [("city", "Bank"), ("city", "Shop"), ("village", "Post Office"),
                 ("workshop", "Mail Room"), ("museum", "Gift Shop")]
SERVICE_REFERENCE = (
    "The object on this sheet is NEW, but it stands beside the objects already drawn and "
    "must look as if it came from the same hand. Attach `objects_long_18` (a piano and a "
    "pool table) and `objects_long_13` (a corner desk) as references: THAT is the view "
    "wanted, the top seen from above with a front face below it, and the same chunky "
    "pixels, dark outline, flat shading, light from the top left and size of a square. "
    "Attach `objects_long_3` too: it shows the KITCHEN counter of the game (bread, a cake, "
    "a coffee machine), which the service counter must NOT look like: this is where "
    "people are served at a bank, a post office or a shop till, with no food on it.")


def service_sheet():
    return dict(cols=2, rows=2, names=["service counter"], drawn=False, service=True,
                cells=[("service counter", way) for way in ("h1", "v1", "h2", "v2")],
                reference=SERVICE_REFERENCE)


FIRST = [SERVICE_SHEET, *VARIANT_SHEETS]

# ---------------------------------------------------------------------------
# The kitchen worktop (owner, 2026-12-02; docs/Art.md 12.18): the `counter`
# drawing has a cash register (a shop or cafe counter) but stood in home
# Kitchens and the ship's Galley, and is being taken out of them. The owner:
# "a prompt for a plain kitchen worktop (hob, chopping board, no till); when
# drawn, kitchens get it". Two squares, blocks; one sheet of 2 x 2 cells, h1,
# v1, h2, v2, cut by cut_long_sheet to wide/kitchen_worktop_h1.png ... and
# wide/kitchen_worktop.png. Its colours are those of the two corner counters
# (objects_long_7), so that a worktop and a corner counter stand together.

WORKTOP_SHEET = "objects_long_42"
WORKTOP_WORDS = ("\"a prompt for a plain kitchen worktop (hob, chopping board, no till); when "
                 "drawn, kitchens get it\"")
KITCHEN_WORKTOP = (
    "two", False, False,
    "a plain KITCHEN WORKTOP of a home kitchen or a ship's galley, seen FROM THE FRONT AND "
    "ABOVE like the furniture of the game: a long, solid run of kitchen cupboards twice as "
    "long as it is deep, a flat worktop with a narrow wooden upstand along its back edge, "
    "and below the top a front face of cupboard doors and drawers with small knobs, built "
    "EXACTLY like the CORNER COUNTER of the game, as if it were one more length of it. On "
    "its top, spread from end to end so that no part of it is free: a small HOB of two "
    "black cooking rings at one end, a wooden CHOPPING BOARD with fresh VEGETABLES on it "
    "(carrots, a leek, a red tomato) and a small knife, a KETTLE, and a pot of wooden "
    "spoons and a whisk. It is a place to COOK. NO till, NO cash register, NO scales, NO "
    "shop goods, NO price tags, NO cake, NO cake stand, NO coffee machine, NO cups in a "
    "row: it is NOT the shop counter of the game. NO sink either: the sink belongs to the "
    "corner counter",
    "a grey stone top on dark wood, the colours of the first corner counter; the two hob "
    "rings at the FIRST end (left when lying, top when standing), a black kettle beside "
    "them, the chopping board with its vegetables at the other end",
    "a cream top on a dark-red cabinet, the colours of the second corner counter; the hob "
    "rings at the SECOND end (right when lying, bottom when standing) with a small copper "
    "pan on one ring, a silver kettle, the chopping board at the other end, and a striped "
    "tea towel hanging over the front edge")
WORKTOP_REFERENCE = (
    "The object on this sheet is NEW, but it stands in the same kitchens as the CORNER "
    "COUNTER of the game and must look like part of the SAME SET of kitchen cupboards. "
    "Attach `objects_long_7`: it shows the corner counter in its two variants (a grey "
    "stone top on dark wood; a cream top on a dark-red cabinet with a black hob). Copy "
    "from it exactly the depth of the top, the colours of each variant, the stone and the "
    "cream of the top, the wooden upstand along the back, the cupboard front with its "
    "panels and knobs, the size of the jars, pans and boards, the chunky pixels, the dark "
    "outline, the flat shading and the light from the top left; set beside it, the "
    "worktop must read as one more straight length of the same counter. Attach "
    "`objects_long_18` (a piano and a pool table) and `objects_long_13` (a corner desk) "
    "too: THAT is the view wanted, the top seen from above with a front face below it. "
    "Attach `objects_long_3` last: it shows the shop COUNTER of the game (a brass till, "
    "jars, scales, a cake, a coffee machine), which the worktop must NOT look like: this "
    "is where food is cooked at home or on a ship, with no till and nothing for sale.")
# Every Kitchen of settings.dart and christmas.dart, and the ship's Galley.
# check() holds this list to the data, so that a Kitchen added there is not
# missed.
WORKTOP_ROOMS = [("home", "Kitchen"), ("camp", "Kitchen"), ("hotel", "Kitchen"),
                 ("cabin", "Kitchen"), ("ship", "Galley"),
                 ("grandma", "Kitchen")]  # Grandma's House, the ruby round (12.24)


def worktop_sheet():
    # "even": its cells are taken where an even split puts the grid lines
    # (its standing outlines line up and pass for lines; input/new13).
    return dict(cols=2, rows=2, names=["kitchen worktop"], drawn=False, service=True,
                even=True, cells=[("kitchen worktop", way) for way in ("h1", "v1", "h2", "v2")],
                reference=WORKTOP_REFERENCE)


def check_worktop_rooms(p):
    """WORKTOP_ROOMS is every area called Kitchen of the places in the packs,
    and the ship's Galley."""
    want = {("ship", "Galley")}
    for path in (p.SETTINGS, p.CHRISTMAS_DART):
        places, _ = p.read_places(path)
        want |= {(place, area) for place, areas in places for area, _ in areas
                 if area == "Kitchen"}
    if want != set(WORKTOP_ROOMS):
        raise SystemExit("WORKTOP_ROOMS is not every Kitchen and the Galley: missing "
                         f"{sorted(want - set(WORKTOP_ROOMS))}, not in the data "
                         f"{sorted(set(WORKTOP_ROOMS) - want)}")

# ---------------------------------------------------------------------------
# What came back on 2026-12-01 (input/new12): objects_long_36 (long desk,
# planter) and objects_long_37 (barrier, steps), both in sprites/ and cut,
# but for the steps. The steps came back as a deep flight 1.8 times as long
# as it is wide, lying and standing: over three squares the cutter fits it to
# the height of one square and the end squares stay half bare. They are not
# cut from objects_long_37 and are asked for again, longer, on a sheet of
# their own. (sheet, object, drawing) -> why it is not cut.
STEPS_SHORT = ("the flight is a deep block 1.8 times as long as it is wide, not 3: over "
               "three squares it would fill less than two")
NOT_CUT = {("objects_long_37", "steps", way): STEPS_SHORT for way in ("h1", "v1", "h2", "v2")}
# input/new13 (2026-12-02): the lying service counters came back as deep
# blocks seen at a slant, a side face showing, 1.5 and 1.4 times as long as
# deep, not 2: over two squares each fills three quarters. The standing
# ones (2.6 and 2.7) are cut. The lying ones are asked again (SERVICE_AGAIN).
SERVICE_SHORT = ("it came back as a deep block seen at a slant, with its left side face "
                 "showing, only 1.5 times as long as it is deep, not 2: over two squares it "
                 "fills three quarters, and the game's furniture is seen square from the "
                 "front, never from a corner")
NOT_CUT.update({("objects_long_40", "service counter", way): SERVICE_SHORT
                for way in ("h1", "h2")})
RETRY_SHEET = "objects_long_41"
RETRY_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the STEPS. Attach `objects_long_37`, the sheet they "
    "came on: keep their colours, their stone blocks, their low side walls and their pixel "
    "style exactly, and change ONLY their proportions. What went wrong the first time: "
    f"{STEPS_SHORT}. The steps cover THREE squares in a line, so the flight must be LONG "
    "AND SHALLOW: LYING, a wide flight exactly THREE TIMES as wide as it is deep, only two "
    "or three LOW treads from front to back, each tread running the whole width; STANDING, "
    "the same flight turned so that it climbs from the bottom of the cell to the top, "
    "exactly THREE TIMES as tall as it is wide, with six to nine treads one above the "
    "other. Cut into three equal squares, every square must show a plain, flat, pale tread "
    "where a token sits. Attach `objects_long_18` and `objects_long_13` too, for the view "
    "of the game's furniture. IT HAS ALSO FAILED A SECOND TIME: the standing flights were "
    "only twice as tall as wide, every drawing ran into the grid lines, and the lying "
    "flight was a low wall between two square posts that looked like a bench or a sofa. "
    "So: NO posts at the ends, the treads plainly stepping UP one behind the other with "
    "a shadowed riser under each, and a clear white margin between every drawing and the "
    "grid lines.")


def retry_sheet():
    # "even" (input/new14): the side walls of the two standing flights line
    # up down the whole sheet and passed for grid lines.
    return dict(cols=2, rows=2, names=["steps"], drawn=False, retry=True, even=True,
                cells=[("steps", way) for way in ("h1", "v1", "h2", "v2")],
                reference=RETRY_REFERENCE)


SERVICE_AGAIN = "objects_long_43"
SERVICE_AGAIN_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the two LYING drawings of the SERVICE COUNTER; its "
    "standing drawings came back well and are in the game. Attach `objects_long_40`, the "
    "sheet it came on: keep its colours, its brass till, bell, ledger, pen, papers and "
    "parcels, its panelled front and its pixel style exactly, and change ONLY the view "
    f"and the proportions. What went wrong the first time: {SERVICE_SHORT}. Seen SQUARE "
    "FROM THE FRONT AND ABOVE, like the piano and the pool table of `objects_long_18`: "
    "the top as a flat band, the front face straight below it, NO side face at either "
    "end, and the whole drawing exactly TWICE as wide as it is tall, its top no deeper "
    "than its front face is high. Attach `objects_long_18` and `objects_long_13` for that "
    "view, and `objects_long_42` (the kitchen worktop), which is drawn in exactly the "
    "view and proportions wanted.")


def service_again_sheet():
    # "even" (input/new14): the long edges of the counters passed for grid
    # lines. That sheet came with each counter drawn twice in its cell, one
    # above the other; the lower ones were cleared in the sprites/ copy.
    return dict(cols=2, rows=1, names=["service counter"], drawn=False, retry=True,
                even=True,
                cells=[("service counter", way) for way in ("h1", "h2")],
                reference=SERVICE_AGAIN_REFERENCE)


# The steps came back a second time (input/new13, 2026-12-02) still too short
# standing (2 times as tall as wide, not 3), drawn up to and over the grid
# lines, and lying as a low wall with posts at both ends that reads as a bench
# or a sofa, not as a flight; not cut (objects_long_41 is not in sprites/).
STEPS_AGAIN = ("objects_long_41 (input/new13, 2026-12-02): the standing flights are "
               "only twice as tall as wide, not three times; every drawing runs into the "
               "grid lines, so its ends are cut off; and the lying flight is a low wall "
               "between two square posts that reads as a bench or a sofa, not as steps")

# The lying trams of objects_long_38 (input/new13): with the pantograph on
# the roof the drawing is 1.7 times as long as tall, not 3; over three squares
# it fills little more than half. The standing trams and the fallen pillar
# are cut.
TRAM_SHORT = ("with its pantograph standing up on the roof the drawing is only 1.7 times "
              "as long as it is tall, not 3: over three squares it fills little more than "
              "half")
NOT_CUT.update({("objects_long_38", "tram", way): TRAM_SHORT for way in ("h1", "h2")})
TRAM_AGAIN = "objects_long_44"
# The second try came back (input/new14, 2026-12-02) worse: not cut, not in
# sprites/ (docs/Art.md 12.21).
TRAM_SLANT = ("objects_long_44 (input/new14, 2026-12-02) drew each tram at a slant, "
              "running up to the right, with its pantograph up, two poles, overhead wires "
              "running into the grid lines and rails under it: 1.5 times as long as tall, "
              "not 3")
TRAM_AGAIN_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the two LYING drawings of the TRAM; its standing "
    "drawings came back well and are in the game. Attach `objects_long_38`, the sheet it "
    "came on: keep its colours (red and cream; dark green with a gold stripe), its windows, "
    "doors and wheels and its pixel style exactly, and change ONLY its proportions. What "
    f"went wrong the first time: {TRAM_SHORT}. So: NO pantograph standing up (the roof is "
    "plain and flat, at most a low flat box on it), and the whole drawing, wheels to roof, "
    "exactly THREE TIMES as long as it is tall. Attach `objects_long_31` too: the bus "
    "there is a vehicle of three squares in this view. "
    f"IT HAS ALSO FAILED A SECOND TIME: {TRAM_SLANT}. So: the tram SQUARE to the "
    "camera, its side parallel to the bottom of the cell, its roof a flat band seen from "
    "above; NO pantograph, NO poles, NO overhead wires, NO rails and NO ground drawn; only "
    "the tram, with a clear white margin between it and every grid line.")


def tram_again_sheet():
    return dict(cols=2, rows=1, names=["tram"], drawn=False, retry=True,
                cells=[("tram", way) for way in ("h1", "h2")],
                reference=TRAM_AGAIN_REFERENCE)


RETRY = [RETRY_SHEET, SERVICE_AGAIN, TRAM_AGAIN]

# ---------------------------------------------------------------------------
# One-square objects that BLOCK but were drawn so that they look like ground
# a piece could stand on, drawn again (docs/Art.md 12.15). Same object, still
# blocks, the packs unchanged. Both variants on one image of two cells, 16:9
# (a supported ratio; each cell a little taller than wide). Cut by
# tool/cut_sheets.py (`cut_redraw`) to objects/<name>.png, over the one cut
# from the older sheet (backed up first to output/old/<name>_before.png),
# and objects/<name>_2.png; the object's cell on its sheet of variants is
# left empty, so that it is not drawn twice. Asked first of every prompt:
# a fault a player sees in the cases today.
#
# - The dune (problem 28, 2026-12-01; input/problem28.jpeg, problem29.jpeg):
#   a low mound of pale sand with beach grass, on the pale sand floor of the
#   Dunes, read as more sand. The owner's ruling: "Redraw as a dune with
#   cacti".
# - The snow pile (the same night): a low pale heap on a pale snow floor,
#   the dune's fault exactly. The owner: "Yes, redraw": a taller heap with a
#   dark outline and something stuck in it, so that nobody would stand on it.

REDRAWS = {
    "objects_dune": dict(
        name="dune", files=["dune", "dune_2"],
        attach=["objects_nature", "objects_outdoor", "places_objects_2"],
        title="a sand DUNE with small cacti",
        old=("Attach `objects_nature`: its dune (a low mound of pale sand with tufts of "
             "beach grass) is the drawing in the game today. It stands on a PALE SAND "
             "FLOOR in an area called Dunes, and there it looks like more sand that a "
             "token could be placed on. But NOBODY can stand on a dune: it blocks its "
             "square. The new dune must read at once as \"not here\": a TALLER, steeper "
             "mound with a strong dark outline and a darker shaded side, so that it stands "
             "out from a pale sand floor, and SMALL CACTI growing on it, which nobody "
             "would stand on"),
        unlike=("The game also has a CACTUS of its own (on `places_objects_2`: one TALL "
                "cactus with two arms and a pink flower, standing alone). This is NOT that "
                "object: here the SAND MOUND is the main shape and fills most of the "
                "drawing, and the cacti on it are SMALL, no taller than half the mound, so "
                "that the player still reads the word \"dune\". Attach `objects_outdoor` "
                "(the rock and the bush) and `places_objects_2` (the cactus) too"),
        looks=[
            "DUNE, VARIANT 1: a steep, clearly RAISED mound of GOLDEN sand, wider than "
            "tall, with a sharp crest and its shaded side in a DARKER ORANGE-BROWN on the "
            "right, ringed at its foot by a dark outline and a few small pebbles; on it "
            "grow TWO SMALL CACTI: a short upright green cactus with ONE little arm on the "
            "left slope, and a round BARREL cactus with a tiny yellow flower near the "
            "crest. No grass",
            "DUNE, VARIANT 2: the same steep raised mound in WARMER ORANGE-RED desert sand, "
            "its crest leaning the other way (shaded side on the LEFT), with THREE SMALL "
            "CACTI on it: a flat-padded PRICKLY PEAR with two pink fruits, a short upright "
            "cactus with two little arms, and a tiny round cactus at its foot; one dry "
            "brown twig. No grass"],
        checks=["NO sand floor drawn round the dunes",
                "Each is a raised sand mound with two or three SMALL cacti on it: plainly a "
                "dune, plainly not a cactus, plainly not a place to stand",
                "No grass tufts, no beach things, no writing"],
        why=("The DUNE drawn again (problem 28, owner, 2026-12-01: \"Redraw as a dune with "
             "cacti\"). Nobody can stand on a dune, but the drawing in the game, a low "
             "mound of pale sand with beach grass, looks like sand one can stand on. Same "
             "object, still blocks, the cases do not change; both variants are on this one "
             "image. Cut to objects/dune.png (over the old one) and dune_2.png; the dune's "
             "cell on objects_variants_3 is left empty.")),
    "objects_snow_pile": dict(
        name="snow pile", files=["snow_pile", "snow_pile_2"],
        attach=["christmas_objects", "christmas_terrain", "christmas_people"],
        title="a SNOW PILE that nobody could stand on",
        old=("Attach `christmas_objects`: its snow pile (a low, soft, pale blue-white heap) "
             "is the drawing in the game today. It stands on PALE SNOW FLOORS (attach "
             "`christmas_terrain`), and there it looks like more snow that a token could "
             "be placed on. But NOBODY can stand on a snow pile: it blocks its square. The "
             "new one must read at once as \"not here\": a TALL, steep, packed heap, "
             "TALLER than it is wide at the top, with a strong DARK BLUE-GREY outline and "
             "a clearly darker blue shaded side, so that it stands out from a pale snow "
             "floor, with something STUCK IN IT that shows it is a heap shovelled up, not "
             "ground"),
        unlike=("The game has a SNOWMAN among its characters (Frosty, on "
                "`christmas_people`). This is NOT a snowman: NO face, NO eyes, NO carrot "
                "nose, NO hat, NO scarf, NO buttons, and NOT two or three round balls "
                "stacked; it is one rough heap with an uneven top"),
        looks=[
            "SNOW PILE, VARIANT 1: a tall, steep heap of packed snow with a lumpy uneven "
            "top, pale blue-white (no pure white) with DARKER BLUE shadows on its right "
            "side and a strong dark outline; a SNOW SHOVEL with a long honey-wood handle "
            "and a red blade stuck upright into its top, the handle rising above the heap; "
            "a few lumps of snow at its foot",
            "SNOW PILE, VARIANT 2: the same tall packed heap leaning a little the other "
            "way (shadows on its LEFT), with a bare dark-brown BRANCH with two twigs "
            "sticking out of its side, a few small grey stones showing through the snow "
            "and two small snowballs at its foot; no face anywhere"],
        checks=["NO snow floor drawn round the heaps",
                "Each is a tall heap with a dark outline and something stuck in it: plainly "
                "a pile of snow, plainly not a snowman, plainly not a place to stand",
                "Nothing of a present, a star, a bell, a mitten, a candy cane, a snow globe, "
                "a stocking, a wreath, a toy train or a drum: those are what the Christmas "
                "cases are about; no writing"],
        why=("The SNOW PILE drawn again (owner, 2026-12-01: \"Yes, redraw\"). Nobody can "
             "stand on a snow pile, but the drawing in the game, a low pale heap, looks "
             "like snow one can stand on (the dune's fault, problem 28). Same object, still "
             "blocks, the cases do not change; both variants are on this one image. Cut to "
             "objects/snow_pile.png (over the old one) and snow_pile_2.png; its cell on "
             "objects_variants_5 is left empty.")),
}
REDRAW = list(REDRAWS)


def redraw_prompt(sheet, p):
    r = REDRAWS[sheet]
    return (
        p.head(f"TWO DRAWINGS OF ONE OBJECT THAT FILLS ONE SQUARE, {r['title']}, in two "
               "variants,")
        + "WHAT THIS IS FOR\n\n" + p.BLOCK_RULE + "\n\n"
        f"WHY IT IS DRAWN AGAIN. {r['old']}. It must NOT look flat, low or soft like a "
        "rug, a towel or a mat.\n\n"
        f"{r['unlike']}: the same chunky pixels, the same dark outline, the same flat "
        "shading, the same light from the top left and the same size of drawing as the "
        "objects there.\n\n"
        "TWO VARIANTS. The two drawings are the SAME KIND of thing, the same size, view and "
        "footprint, and the player must read the same word for both; they differ in colour "
        "and in the details listed.\n\n"
        "WHAT TO DRAW - 2 CELLS, LEFT TO RIGHT\n\n"
        f"{p.cells_text(r['looks'], 2)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 2 COLUMNS x 1 ROW\n\n"
        f"{p.grid_text(2, 1)}\n"
        "- Each drawing is centred in its cell and fills about 80% of its WIDTH, with a "
        "clear white margin on every side. NOTHING touches a grid line.\n"
        "- Both drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        f"- 2 x 1 equal cells, thin black grid, white background; {r['checks'][0]}.\n"
        + "".join(f"- {c}.\n" for c in r["checks"][1:])
        + "- No pure white inside anything (use cream or pale blue); dark outlines "
        "everywhere.\n"
        "- It can be named at 40 pixels.\n")


def notes(p):
    """sheet -> (why, what to ask for and attach), for the heading of each
    prompt in all_art_prompts.txt."""
    out = {SERVICE_SHEET: (
        "New (owner, 2026-12-01, problem 21): the counter of the game is a kitchen counter "
        "with food, and the bank, the shop, the post office, the mail room and the gift "
        "shop need a counter where people are served. Two squares, blocks; lying and "
        "standing, two variants. lib/data/ uses it when it arrives.",
        p.sheet_size(2, 2) + "; attach sprites/objects_long_18.png, objects_long_13.png, "
        "objects_long_3.png"),
        RETRY_SHEET: (
            "The STEPS again, longer (lying and standing, two variants), for the sixteen "
            "places that wait: the barrier, the long desk and the planter of the same batch "
            "are in; the steps are not.",
            p.sheet_size(2, 2) + "; attach sprites/objects_long_37.png, objects_long_18.png, "
            "objects_long_13.png",
            f"objects_long_37 (input/new12, 2026-12-01): {STEPS_SHORT}. Then "
            f"{STEPS_AGAIN}."),
        SERVICE_AGAIN: (
            "The SERVICE COUNTER lying, again (two variants): its standing drawings from "
            "objects_long_40 are in; the lying ones are not.",
            p.sheet_size(2, 1) + "; attach sprites/objects_long_40.png, objects_long_18.png, "
            "objects_long_13.png, objects_long_42.png",
            f"objects_long_40 (input/new13, 2026-12-02): lying, {SERVICE_SHORT}."),
        TRAM_AGAIN: (
            "The TRAM lying, again (two variants), for the places that wait: its standing "
            "drawings and the fallen pillar from objects_long_38 are in; the lying ones are "
            "not.",
            p.sheet_size(2, 1) + "; attach sprites/objects_long_38.png, objects_long_31.png",
            f"objects_long_38 (input/new13, 2026-12-02): lying, {TRAM_SHORT}. Then "
            f"{TRAM_SLANT}.")}
    out[WORKTOP_SHEET] = (
        "New (owner, 2026-12-02): the counter of the game has a till, a shop or cafe "
        "counter, and is being taken out of the home kitchens and the ship's galley. "
        f"{WORKTOP_WORDS}. Two squares, blocks; lying and standing, two variants, in the "
        "colours of the two corner counters. Cut to wide/kitchen_worktop_h1 ... _v2.",
        p.sheet_size(2, 2) + "; attach sprites/objects_long_7.png, objects_long_18.png, "
        "objects_long_13.png, objects_long_3.png")
    for sheet, r in REDRAWS.items():
        out[sheet] = (r["why"], p.sheet_size(2, 1) + "; attach sprites/" + ", ".join(
            f"{a}.png" for a in r["attach"]))
    for sheet, (theme, names) in VARIANT_SHEETS.items():
        objects = ", ".join(n for n in drawn(names) if n not in BOOKSHELF)
        out[sheet] = (
            ("New: the BOOKSHELF (owner, 2026-12-01, problem 23: a short shelf of books, "
             "one square, two variants; cut to objects/bookshelf.png and bookshelf_2.png), "
             "and the s" if "bookshelf" in names else "The s")
            + f"econd variant of {objects} ({theme}; owner, 2026-12-01: {OWNER_WORDS}). "
            "Cut to objects/<name>_2.png.",
            p.sheet_size(4, 2) + "; attach sprites/" + ", ".join(
                f"{r}.png" for r in attach(sheet, p)))
    return out
