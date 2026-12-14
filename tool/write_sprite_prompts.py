"""Write one paste-ready image-generation prompt per art sheet.

Same contract as pushy's tool of the same name: a prompt whose sheet has been
accepted (sprites/<name>.png exists) is written to sprites/prompts/<name>.txt
and kept in git with the art; every other prompt is a draft and goes to
output/prompts/<name>.txt. Drafts are rewritten from scratch on every run, so
output/prompts/ always lists exactly the art that is still outstanding.

What must be drawn is NOT listed here by hand. The areas and the object kinds
are read from lib/data/settings.dart, the same file the generator builds
scenes from, so a new object there is a new cell here. This script only holds
what the game does not know: how each
floor and object looks (FLOORS, LOOKS), and which sheet an object is on
(the SHEET_* lists). It stops with an error when settings.dart has an area or
an object this file does not place, or an area lib/data/floors.dart gives no floor, or when this file places something
settings.dart no longer has. That check is what keeps the two in step; there
is no second copy of the lists to review (2026-11-24).

Sheets (docs/Art.md section 6):

  terrain                4 x 4  floors, butted, magenta grid (must tile)
  objects_sit            4 x 3  one-square objects a person can be on
  objects_indoor         4 x 3  one-square objects that block, indoors
  objects_outdoor        4 x 3  one-square objects that block, outdoors,
                                plus the door and the window (full)
  objects_wide           4 x 4  two-square objects lying left-right, seen
                                from straight above; the game turns them
                                for top-bottom (owner ruling 2026-11-25)
  people                 4 x 3  suspect tokens, victim, reveal
  cats                   4 x 3  the same tokens as cats, for cat mode
  things                 3 x 2  what a case can be about besides a victim
                                or a mouse: wallet, gun, necklace, kitten,
                                fish, ball of wool (the keys of the finds
                                in lib/engine/wording.dart)
  christmas_people, christmas_objects, christmas_wide, christmas_terrain
                                Christmas mode: cast and lost things,
                                objects, the sleigh, floors
  places_objects_1, _2, places_wide
                                objects of the places that wait for drawings
  heads_women_1, _2      4 x 3  bare heads, one per name, for the ring the
  heads_men_1, _2        4 x 3  game draws round a head; the victim is on
  heads_cats_1           4 x 3  heads_men_2, the mouse on heads_cats_2
  heads_cats_2           4 x 4  (2026-12-01). All are drawn to one chart,
  heads_christmas        4 x 2  HEAD_TEMPLATE
  overlays               3 x 2  hat, glasses and scarf, each alone, laid on
                                a head by the game at the chart's places
  christmas_lost         3 x 2  six more lost things for Christmas
  objects_long           6 x 6  objects of two and three squares in a line
                                and L-shaped ones, in slots (LONG_BANDS)
  floor_tile             1      the tile floor again, with small tiles
  floor_festive_carpet   1      the festive carpet again, pale and muted
  ui                     4 x 4  marks, buttons, stamp
  icon                   1      the app icon
  feature_graphic        1      the store banner
  tv_banner              1      the Android TV home-screen banner

It also writes output/prompts/README.md (the order to generate in and what to
check on each sheet) and output/prompts/all_art_prompts.txt (every outstanding
prompt in that order in one file, for a tool that takes one file).

Usage:  py -3 tool/write_sprite_prompts.py [--output output]
"""

import argparse
import math
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import sprite_prompts_variants as variants  # noqa: E402  (docs/Art.md 12.14)
import sprite_prompts_ornaments as ornaments  # noqa: E402  (docs/Art.md 12.16)
import sprite_prompts_rooms as rooms  # noqa: E402  (docs/Art.md 12.20)
import sprite_prompts_ruby as ruby  # noqa: E402  (the ruby round, docs/Art.md 12.24)
import sprite_prompts_round6 as round6  # noqa: E402  (input/new15, docs/Art.md 12.25)

ROOT = Path(__file__).resolve().parent.parent
SETTINGS = ROOT / "lib" / "data" / "settings.dart"

# ---------------------------------------------------------------------------
# Read settings.dart.


def is_wide(rest):
    """Whether the arguments of a KindSpec say it covers more than one
    square: `shape: Shape.two` (three, ell...) since 2026-12-01, `wide: true`
    before that."""
    return "wide: true" in rest or bool(re.search(r"shape:\s*Shape\.(?!one\b)\w+", rest))


def read_settings():
    """Returns (areas, kinds): areas is {name: indoor}; kinds is
    {name: dict(sit=bool, wide=bool, settings=[ids])}."""
    text = SETTINGS.read_text(encoding="utf-8")
    areas, kinds = {}, {}
    blocks = re.split(r"SettingDef\(\s*'", text)[1:]
    if not blocks:
        sys.exit(f"{SETTINGS}: no SettingDef found - has the format changed?")
    for block in blocks:
        setting = block.split("'", 1)[0]
        for name, rest in re.findall(r"AreaSpec\(\s*'([^']+)'([^)]*)\)", block):
            indoor = "indoor: false" not in rest
            if areas.setdefault(name, indoor) != indoor:
                sys.exit(f"area {name!r} is indoor in one setting and outdoor in another")
        for name, rest in re.findall(r"KindSpec\(\s*'.'\s*,\s*'([^']+)'([^)]*)\)", block):
            sit = "sit: true" in rest
            wide = is_wide(rest)
            k = kinds.setdefault(name, dict(sit=sit, wide=wide, settings=[]))
            if (k["sit"], k["wide"]) != (sit, wide):
                sys.exit(f"object {name!r} differs between settings (sit/wide); "
                         "one sprite cannot be both")
            k["settings"].append(setting)
    return areas, kinds


# ---------------------------------------------------------------------------
# Floors. Sixteen tiles cover every area; an area picks one by name.

FLOORS = [
    ("wood", "warm honey-brown WOODEN FLOORBOARDS running left-right"),
    ("tile", "pale cream-and-blue CHECKED FLOOR TILES, four small tiles per cell"),
    ("carpet", "soft pale ROSE-PINK CARPET with a faint woven texture"),
    ("stone", "grey STONE FLAGS, large irregular slabs with thin dark joints"),
    ("concrete", "plain light-grey CONCRETE with a few hairline cracks"),
    ("cobble", "rounded warm-grey COBBLESTONES"),
    ("deck", "weathered grey-brown SHIP DECK PLANKS running top-bottom"),
    ("metal", "pale steel-grey RIVETED METAL PLATE, light like brushed aluminium"),
    ("grass", "short bright GREEN GRASS with a few lighter tufts"),
    ("meadow", "taller yellow-green MEADOW GRASS with tiny white and yellow flowers"),
    ("soil", "light sandy-brown TILLED SOIL in soft furrows"),
    ("forest", "light MOSSY-GREEN FOREST FLOOR, a soft sage green clearly lighter than a pine tree, with a few fallen needles and small leaves"),
    ("sand", "pale golden SAND with a few darker speckles"),
    ("rock", "rough grey-brown BARE ROCK"),
    ("path", "light tan PACKED-EARTH PATH with small pebbles"),
    ("water", "calm blue WATER with a few short lighter ripple strokes"),
]

FLOORS_DART = ROOT / "lib" / "data" / "floors.dart"


def read_floor_of():
    """{area: floor} from lib/data/floors.dart, the copy the game draws from."""
    found = dict(re.findall(r"^\s*'([^']+)':\s*'([^']+)',",
                            FLOORS_DART.read_text(encoding="utf-8"), flags=re.M))
    if not found:
        sys.exit(f"{FLOORS_DART}: no floors found - has the format changed?")
    return found


FLOOR_OF = read_floor_of()

# ---------------------------------------------------------------------------
# Objects: how each looks, and which sheet it is on. Cell order is the order
# of the list; '-' leaves a cell empty.

LOOKS = {
    # a person can be on these
    "chair": "a small wooden CHAIR with a red seat cushion, seen from above and slightly in front",
    "seat": "a padded blue TRAIN SEAT with a headrest",
    "rug": "a round woven RUG in warm red and cream rings, flat on the floor",
    "mat": "a flat blue GYM MAT with a lighter border",
    "towel": "a striped yellow-and-white BEACH TOWEL laid flat",
    "sunbed": "a cream SUNBED with a turquoise mattress",
    "log": "a short fallen LOG to sit on, bark brown with pale cut ends",
    "bench": "a green slatted PARK BENCH",
    "hay bale": "a golden HAY BALE tied with two cords",
    "tent": "a small orange ridge TENT with its flap open",
    "swing": "a red playground SWING: a seat on two chains under a small frame",
    "bed": "a single BED with a wooden frame, a cream pillow and a blue blanket",
    "car": "a small rounded red CAR seen from above",
    "boat": "a wooden ROWING BOAT with two oars laid inside",
    "tractor": "a green farm TRACTOR with big rear wheels, seen from above",
    "lifeboat": "an orange LIFEBOAT with a cream rim",
    "canoe": "a slim yellow CANOE with one paddle inside",
    "sofa": "a plump teal two-seat SOFA with two cushions",
    # these block the square
    "table": "a square wooden TABLE with a small vase on it",
    "desk": "a school DESK with an open book and a pencil on it",
    "shelf": "a tall BOOKSHELF full of coloured books",
    "plant": "a leafy green POT PLANT in a terracotta pot",
    "bin": "a round metal LITTER BIN with a lid",
    "trunk": "a brown travel TRUNK with brass corners and two straps",
    "suitcase": "a brown leather SUITCASE standing upright, with a handle on top and two buckled straps",
    "crate": "a wooden CRATE with crossed planks",
    "barrel": "a wooden BARREL with two metal hoops",
    "deck hatch": "a square metal-grey steel DECK HATCH seen from straight above: a dark iron rim with corner bolts, a grey steel lid and a big, clearly visible bar handle across its middle, lying flat on the deck",
    "vase": "a large blue-and-white VASE on a small plinth",
    "statue": "a grey stone STATUE: a simple bust on a pedestal",
    "skeleton": "a small museum DINOSAUR SKELETON on a low stand, cream bones, friendly not scary",
    "tree": "a round leafy green TREE with a short brown trunk",
    "palm": "a PALM TREE with a curved trunk and five fronds",
    "bush": "a thick round green BUSH with a few red berries",
    "rock": "a big grey BOULDER with a mossy patch",
    "lamp": "a tall street LAMP POST with a glowing yellow lantern",
    "umbrella": "a red-and-white striped BEACH UMBRELLA, open, seen from above and slightly in front",
    "campfire": "a small CAMPFIRE: a ring of stones, crossed logs, a cheerful orange flame",
    "fountain": "a round stone FOUNTAIN with blue water and a small jet",
    "cow": "a cute black-and-white COW standing, facing right",
    "pig": "a cute pink PIG standing, facing right",
}

SHEET_SIT = ["chair", "seat", "rug", "mat", "towel", "sunbed", "log", "bench",
             "hay bale", "tent", "swing", "-"]
# The lamp is a street lamp (city only since 2026-11-25), so it is on the
# outdoor sheet; that freed the indoor cell the suitcase needed.
SHEET_INDOOR = ["table", "desk", "shelf", "plant", "bin", "trunk", "suitcase", "crate",
                "barrel", "vase", "statue", "skeleton"]
SHEET_OUTDOOR = ["tree", "palm", "bush", "rock", "lamp", "umbrella", "campfire",
                 "fountain", "cow", "pig"]  # then door, window: the sheet is full
SHEET_WIDE = ["bed", "car", "boat", "tractor", "lifeboat", "canoe", "sofa"]

CELL = 192  # sheet pixels per cell, as in pushy's object sheets

# ---------------------------------------------------------------------------
# Shared text.

GAME = (
    'These sprites are for "Ruby Detective Sudoku", a cosy mystery logic puzzle for phones. '
    "The screen shows a small map seen from above: a grid of square cells divided into named areas "
    "(Kitchen, Garden, Pond...) by thick walls. Objects stand on some cells. The player reads short "
    "clues (\"She was beside a table\", \"He was on a chair\") and places one token per row and "
    "column until only one square is left for the stolen ruby; whoever shared its area is the "
    "thief. The mood is a board game on a rainy afternoon: warm, tidy, friendly. Nothing is shown "
    "of the theft itself.\n\n"
    "In the game one cell is drawn 30-56 pixels wide, so everything must read instantly at that size, "
    "and the player must be able to tell at a glance WHICH object is on a cell, because the clues name "
    "objects."
)

# The first line: "low-resolution retro" until 2026-12-04, when sheets kept coming back
# at half the detail of the rest (owner: "Change it"; output/lowres_1204/list.md).
STYLE = (
    "- Crisp, detailed pixel art at about 80 pixels per map square, clean hard edges, "
    "in the spirit of a classic 16-bit RPG.\n"
    "- Crisp square pixels, a dark 1-2 pixel outline, a limited warm palette, subtle pixel shading only.\n"
    "- No anti-aliasing, no blur, no gradients, no painterly rendering, no smooth vector edges, no 3D, "
    "no photorealism.\n"
    "- Hand-made look: simple shapes, a few well-chosen details, the same outline weight and the same "
    "light direction (from the top left) on every drawing.\n"
    "- Cosy and family-friendly: no blood, no weapons, no bodies, nothing frightening."
)

# The image tool (Google Flow) makes only 16:9, 1:1, 4:3, 3:4 and 9:16
# (owner, 2026-12-01: it refused the 2:1 a sheet of 4 x 2 square cells
# needs). So a sheet is asked for in the nearest of those, and its cells are
# then not exactly square: 4 x 2 on 16:9 gives cells a ninth taller than
# wide. That is fine: the sheets of 4 x 2 cells that came back as 16:9
# (cells of 672 x 756) cut correctly, because the cutter finds the lines and
# crops each drawing to itself; it assumes square cells nowhere. What a
# prompt must say instead: the cells are EQUAL and the lines straight, and a
# drawing keeps its own true shape whatever the shape of its cell.
RATIOS = {(4, 2): "16:9", (3, 2): "4:3", (4, 3): "4:3", (4, 4): "1:1", (3, 3): "1:1",
          (2, 2): "1:1", (1, 1): "1:1", (2, 1): "16:9", (2, 4): "9:16", (2, 3): "3:4", (3, 4): "3:4"}


def sheet_ratio(cols, rows):
    return RATIOS[(cols, rows)]


def cell_shape(cols, rows):
    """How a cell of a cols x rows grid on its ratio is shaped, in words."""
    w, h = (int(v) for v in sheet_ratio(cols, rows).split(":"))
    wide, tall = w / cols, h / rows
    if abs(wide - tall) < 0.01:
        return "square"
    return ("a little taller than it is wide" if tall > wide
            else "a little wider than it is tall")


WHITE_GRID = (
    "- ONE image with the aspect ratio {ratio}, divided into EXACTLY {cols} columns x {rows} rows = "
    "{n} cells OF EQUAL SIZE: every column has the same width and every row the same height.\n"
    "- {shape_note}\n"
    "- Draw the cell borders as THIN 1-PIXEL SOLID BLACK LINES (#000000) between all cells and around "
    "the outside edge, so every cell is a closed box.\n"
    "- The background inside every cell is plain solid WHITE (#FFFFFF). It is cut away afterwards, so "
    "draw NO floor, NO grass, NO shadow and NO scenery behind anything.\n"
    "- NO PURE WHITE INSIDE A DRAWING: white is cut away by colour. Use cream, pale grey or pale blue "
    "instead, and give every drawing a dark 1-2 pixel outline all the way round.\n"
    "- No text, labels, numbers or arrows anywhere on the image."
)


def grid_text(cols, rows):
    shape = cell_shape(cols, rows)
    note = ("With this aspect ratio every cell is exactly square." if shape == "square" else
            f"With this aspect ratio a cell is NOT exactly square: it is {shape}. That is "
            "fine and expected. What matters is that the grid lines are straight and all "
            "cells are the same size. NEVER stretch or squash a drawing to fit its cell: "
            "every drawing keeps its true proportions and is centred in its cell, with "
            "white left over above and below it or at its sides.")
    return WHITE_GRID.format(cols=cols, rows=rows, n=cols * rows,
                             ratio=sheet_ratio(cols, rows), shape_note=note)


def cells_text(items, cols):
    """'Row 1: 1. ...; 2. ...' for a list of (label, look) or None."""
    lines = []
    for r in range(0, len(items), cols):
        parts = []
        for i, item in enumerate(items[r:r + cols], start=r + 1):
            parts.append(f"{i}. leave this cell EMPTY (plain white)" if item is None
                         else f"{i}. {item}")
        lines.append(f"Row {r // cols + 1}: " + "; ".join(parts) + ".")
    return "\n".join(lines)


def head(what):
    return (f"Create ONE pixel-art sheet of {what} for the game described below.\n\n"
            f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n")


# ---------------------------------------------------------------------------
# The prompts.


def terrain_prompt(areas):
    used = {}
    for area in sorted(areas):
        used.setdefault(FLOOR_OF[area], []).append(area)
    rows = []
    for i, (name, look) in enumerate(FLOORS, start=1):
        where = ", ".join(used.get(name, [])) or "spare"
        rows.append(f"{i}. {look}. (Used for: {where}.)")
    listing = "\n".join(rows)
    return (
        head("sixteen FLOOR TILES")
        + "WHAT THESE ARE FOR\n\n"
        "Every cell of the map has a floor. Each area has one floor, repeated on all its cells, so each "
        "tile below must TILE SEAMLESSLY with copies of itself in all four directions: its left edge "
        "continues its right edge and its top continues its bottom. Walls between areas are drawn by "
        "the game, so draw NO walls, NO borders and NO frame inside a tile. Floors sit under objects "
        "and tokens, so keep them QUIET: low contrast, small texture, no large features, nothing that "
        "could be mistaken for an object. Indoor floors and outdoor floors must look clearly different "
        "from each other, and water must be unmistakable.\n\n"
        "EVERY FLOOR IS LIGHT. Cream-coloured pawns and dark-outlined objects stand on these tiles and "
        "must be seen at a glance on every one of them, so NO floor is dark: each tile is a pale or "
        "mid-light tone, about as light as the sand or the grass, never a deep, shadowy or saturated "
        "dark colour. A first version of this sheet failed on exactly this: its forest floor, soil, "
        "metal and carpet were too dark to read a pawn on.\n\n"
        "WHAT TO DRAW - 16 CELLS, LEFT TO RIGHT, ROW BY ROW (four per row)\n\n"
        f"{listing}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 4 ROWS\n\n"
        f"- ONE square image divided into EXACTLY 4 columns x 4 rows = 16 equal SQUARE cells, each "
        f"{CELL} x {CELL} pixels ({4 * CELL} x {4 * CELL} in all).\n"
        "- Each cell is FILLED EDGE TO EDGE with its floor: no margin, no white, no transparent "
        "pixels.\n"
        "- Separate the cells with 2-PIXEL lines of PURE MAGENTA (#FF00FF), and draw the same line "
        "around the outside. Magenta appears NOWHERE else on the image. These lines are how the tiles "
        "are found and cut, so they must be straight, unbroken and exactly this colour.\n"
        "- All sixteen tiles are seen from directly above, at the same scale: a floorboard, a "
        "flagstone and a ripple are all sized for a cell that is about one metre across.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 4 cells, 2-pixel pure magenta lines, every cell filled edge to edge.\n"
        "- No tile is dark: squint at the sheet and all sixteen read as light tones.\n"
        "- Each tile repeats seamlessly; no tile has a border or a picture in it.\n"
        "- Sixteen floors that cannot be confused with each other at 40 pixels.\n"
    )


def objects_prompt(title, purpose, names, extra=(), cols=4, rows=3):
    items = [None if n == "-" else LOOKS.get(n) or CHRISTMAS_LOOKS.get(n) or MORE_LOOKS[n]
             for n in names] + list(extra)
    items += [None] * (cols * rows - len(items))
    return (
        head(title)
        + f"WHAT THESE ARE FOR\n\n{purpose}\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of it, with a clear white margin of "
        "at least 10% on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from above and slightly in front, as "
        "in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background.\n"
        "- Every object is recognisable on its own at 40 pixels and cannot be mistaken for another "
        "object on this sheet.\n"
        "- No pure white inside anything; dark outlines everywhere.\n"
    )


SIT_RULE = (
    "Each of these fills ONE map cell and a suspect token can be placed ON it (\"She was on a chair\"). "
    "So each must read as something low and flat that you could sit, lie or stand on, and it must "
    "leave room for the token: keep the middle of the drawing simple and flat, with no tall part in "
    "the centre. Give all of them a LIGHT, WARM look and a soft rounded shape; this is how the player "
    "tells them apart from the objects that block a square."
)

BLOCK_RULE = (
    "Each of these fills ONE map cell and NOBODY can be on it: it blocks the square (a suspect can only "
    "be beside it). So each must read as tall, solid and in the way, filling its cell with a strong "
    "silhouette and a dark outline, in medium warm colours, never dark (owner, 2026-12-06: \"As light as the rest\"). This is how the player tells them apart from chairs and rugs, which a token "
    "can be placed on."
)


def wide_prompt():
    names = SHEET_WIDE
    slots = [f"Row {i // 2 + 1}, columns {'1-2' if i % 2 == 0 else '3-4'}: {LOOKS[n]}, lying LEFT "
             f"TO RIGHT (its head or front on the left)." for i, n in enumerate(names)]
    slots.append("Row 4, columns 3-4: leave EMPTY (plain white).")
    listing = "\n".join(slots)
    return (
        head("seven LARGE OBJECTS, each two cells long, lying left-right,")
        + "WHAT THESE ARE FOR\n\n"
        "Each of these covers TWO neighbouring map cells, and a suspect token can be placed on either "
        "half (\"He was on a bed\"). The two halves are cut apart and drawn on two cells, so the "
        "object must be spread evenly over both: no half may be nearly empty, and the middle of each "
        "half must be simple and flat enough to carry a token. Like the small objects a person can be "
        "on, they are LIGHT, WARM and rounded.\n\n"
        "IMPORTANT - STRICTLY FROM DIRECTLY ABOVE: the game turns these drawings by a quarter turn "
        "when an object lies top-to-bottom on the map. So draw each one as a flat plan view, looking "
        "STRAIGHT DOWN: no front face, no side face, no legs or wheels seen from the side, no cast "
        "shadow, and shading that does not say where the light comes from. A drawing must look right "
        "when the image is rotated 90 degrees.\n\n"
        f"WHAT TO DRAW\n\n{listing}\n\n"
        "SHEET LAYOUT\n\n"
        "- ONE image divided into EXACTLY 4 columns x 4 rows of equal SQUARE cells, each cell "
        f"{CELL} x {CELL} pixels, so the whole image is {4 * CELL} x {4 * CELL}.\n"
        "- Each object is TWO CELLS WIDE: it fills a cell and the cell directly to its RIGHT. "
        "Columns 1-2 hold one object per row, columns 3-4 hold another.\n"
        "- Draw THIN 1-PIXEL SOLID BLACK LINES (#000000) between the ROWS, around the outside, and "
        "between column 2 and column 3. Draw NO line between columns 1 and 2 or between columns 3 "
        "and 4: an object crosses that boundary.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw NO floor and "
        "NO shadow. NO PURE WHITE inside a drawing (use cream or pale grey), and a dark 1-2 pixel "
        "outline all the way round.\n"
        "- Each object is centred in its two-cell slot with a white margin of about 8% on every "
        "side.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- Eight two-cell slots, seven filled, each object lying left-right across exactly two cells.\n"
        "- Each half of each object still reads as part of that object when seen alone.\n"
        "- Every object is a plan view from straight above and still looks right turned on its side.\n"
    )


def letter_rule(who, above):
    """The tokens carry nothing for the letter: the game draws its own spot
    over the lower half. Owner, 2026-11-26, third wording of the day: a
    drawn disc came back small, then in a different size on every kind of
    token, so it is gone; the prompt only keeps the face out of the way."""
    return (
        f"THE LETTER: the game itself draws a round coloured spot with the {who}'s LETTER over "
        "the LOWER HALF of each token. So the token carries NO letter, and also NO disc, "
        "medallion, badge, plate, button, pendant or name tag of any kind: its body is plain. "
        f"{above} lie entirely in the UPPER HALF of the token, so that the spot never covers "
        "them: give the token a large head that fills the upper half and a short, wide, PLAIN "
        "body that fills the lower half, with no detail that matters on it. "
    )


PEOPLE = [
    "a WOMAN token: a round-headed pawn seen from above and slightly in front, shoulder-length hair, "
    "a simple dress shape; face left blank except two dot eyes; her body is plain, with nothing on "
    "it",
    "the same WOMAN wearing a wide-brimmed HAT",
    "the same WOMAN wearing round GLASSES",
    "the same WOMAN wearing the HAT and the GLASSES",
    "a MAN token: the same pawn shape with short hair and a simple jacket shape; two dot eyes; the "
    "same plain body with nothing on it",
    "the same MAN wearing a flat-topped HAT",
    "the same MAN wearing round GLASSES",
    "the same MAN wearing the HAT and the GLASSES",
    "the VICTIM marker: the same pawn as the others, STANDING UPRIGHT in exactly the same pose and "
    "size, but pale LILAC instead of cream, bald, with two small closed eyes (it has fainted; "
    "nothing gory). NO stars, NO halo, nothing floating above it, plain body. (The game turns it "
    "on its side itself.)",
    "an UNKNOWN PERSON token: the pawn as a plain grey silhouette with a question mark shape cut out "
    "of its chest",
    "the CAUGHT reveal: the cream pawn with wide surprised eyes behind three dark vertical bars, as if "
    "seen through a jail window",
    None,
]


def people_prompt():
    return (
        head("the PEOPLE TOKENS")
        + "WHAT THESE ARE FOR\n\n"
        "Every suspect is a token on the map. A token carries NO "
        "colour of its own: draw every suspect token in the same neutral CREAM with a dark outline. "
        + letter_rule("suspect", "The head, the face, the hair, the glasses and the hat")
        + "What the token must "
        "show is only what clues can mention: whether it is a man or a woman, and whether it wears a "
        "HAT and/or GLASSES. Those must be readable at 30 pixels, so make the hat and the glasses "
        "large and dark. These are board-game pawns, not portraits: no detailed faces.\n\n"
        "WHAT TO DRAW - 12 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(PEOPLE, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 3 ROWS\n\n"
        f"{grid_text(4, 3)}\n"
        "- Each token is centred in its cell and fills about 70% of it. All tokens are exactly the "
        "same size and stand on the same line; the eight suspect tokens differ ONLY in hair, hat and "
        "glasses.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 3 cells, thin black grid, white background, no pure white inside a token.\n"
        "- Man and woman tell apart at 30 pixels; so do hat / no hat and glasses / no glasses.\n"
        "- No letters, no numbers, no realistic faces.\n"
        "- No token has a disc, medallion or badge; every body is plain and every face is in the "
        "upper half of its token.\n"
        "- The victim stands upright like the others, lilac, eyes closed, no stars.\n"
    )


CATS = [
    "a SHE-CAT token: a sitting cat seen from above and slightly in front, round head, two pointed "
    "ears, tail curled round its feet, two dot eyes; her fur is warm GINGER ORANGE with a cream "
    "chest; no collar, no tag, nothing on her chest or tummy",
    "the same SHE-CAT wearing a wide-brimmed HAT",
    "the same SHE-CAT wearing round GLASSES",
    "the same SHE-CAT wearing the HAT and the GLASSES",
    "a HE-CAT token: the same sitting cat in the same pose; his fur is cool BLUE-GREY with a "
    "cream chest; no collar, no tag",
    "the same HE-CAT wearing a flat-topped HAT",
    "the same HE-CAT wearing round GLASSES",
    "the same HE-CAT wearing the HAT and the GLASSES",
    "the MOUSE: a small plump light-grey mouse with big round pink ears and a long thin tail, "
    "sitting up and looking friendly, seen from the same angle as the cats; much smaller than a cat "
    "but drawn large enough to fill half the cell; its paws are empty and its tummy is plain",
    "an UNKNOWN CAT token: the sitting cat as a plain DARK CHARCOAL silhouette, much darker than "
    "the blue-grey he-cat, with a question mark shape cut out of its chest",
    "the FOUND reveal: a ginger cat sitting happily beside the grey mouse, both smiling, friends - "
    "nothing is being chased or caught",
    "a dark PAW PRINT: one large pad and four toe pads - the sign for cat mode",
]


def cats_prompt():
    return (
        head("the CAT TOKENS")
        + "WHAT THESE ARE FOR\n\n"
        "The game has a second, gentler telling of every puzzle, with no crime in it: the suspects "
        "are cats and the puzzle is to find which cat found a hidden mouse (a game of hide and seek: "
        "nothing happens to the mouse). The grid, the "
        "objects and the clues stay the same, so these tokens replace the people tokens one for one. "
        + letter_rule("cat", "The cat's head, ears, eyes, nose, whiskers, glasses and hat")
        + "What a token must show is only what clues can mention: whether it "
        "is a she-cat or a he-cat, and whether it wears a HAT and/or GLASSES. FUR COLOUR says which: "
        "all four she-cats are the same warm GINGER ORANGE and all four he-cats the same cool "
        "BLUE-GREY, two colours that cannot be confused, also by a colour-blind player (one is "
        "clearly lighter than the other). The hat and the glasses must be readable at 30 pixels, so "
        "make them large and dark. Board-game pieces, not portraits: flat fur, no stripes, no whisker "
        "clutter.\n\n"
        "WHAT TO DRAW - 12 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(CATS, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 3 ROWS\n\n"
        f"{grid_text(4, 3)}\n"
        "- Each token is centred in its cell and fills about 70% of it. The eight cat tokens are "
        "exactly the same size and pose and differ ONLY in fur colour, hat and glasses.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 3 cells, thin black grid, white background, no pure white inside a token.\n"
        "- She-cat and he-cat tell apart at 30 pixels; so do hat / no hat and glasses / no glasses.\n"
        "- The mouse is clearly a mouse, not a small cat. No letters, no numbers.\n"
        "- No token has a disc, medallion, collar tag or bell; every face is in the upper half "
        "of its token.\n"
    )


UI = [
    "a red hand-drawn CROSS mark (an X, two brush strokes) - 'not here'",
    "a small solid CANDIDATE DOT, dark blue, with a lighter rim - 'maybe here'",
    "a green TICK mark - 'placed and sure'",
    "a red ring HIGHLIGHT: an empty circle outline that would sit around a cell",
    "a HINT button face: a yellow light bulb on a round cream button",
    "a PLUS button face: a dark plus sign on a round cream button",
    "a CLOSE button face: a small dark X on a round grey button, clearly a button and not the "
    "red cross mark of cell 1",
    "an EMPTY CHECK BOX: a small cream square with a dark outline and nothing in it - 'not known "
    "yet'; the tick of cell 3 and the cross of cell 1 must fit inside it",
    "a round red rubber STAMP mark reading as a ring with a tick in it (no letters) - 'case solved'",
    "a brass MAGNIFYING GLASS",
    "an UNDO arrow curling to the left",
    "an ERASER, pink with a blue band",
    "a cream PAPER CARD panel with a torn bottom edge and a small pin at the top - the clue card; "
    "its centre is plain so text can be written on it and it can be stretched",
    "a rounded wooden BUTTON, plain, not pressed",
    "the same wooden BUTTON pressed in (darker, one pixel lower)",
    "a small gold STAR",
]


def ui_prompt():
    return (
        head("sixteen INTERFACE PIECES")
        + "WHAT THESE ARE FOR\n\n"
        "The marks a player puts on the map while solving, and the buttons and badges around it. The "
        "marks (cells 1-4) are drawn over floors and objects, so they need a strong dark outline and "
        "flat bright colour. The look is a detective's desk: paper, brass, wood, a rubber stamp. "
        "Letters and numbers, including the A-H and 1-8 labels around the map, are drawn by the game's "
        "font, so draw NO letters or numbers on anything.\n\n"
        "WHAT TO DRAW - 16 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(UI, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 4 ROWS\n\n"
        f"{grid_text(4, 4)}\n"
        "- Each piece is centred in its cell and fills about 80% of it. NOTHING touches a grid "
        "line.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 4 cells, thin black grid, white background, no pure white inside a piece.\n"
        "- No letters or numbers anywhere.\n"
    )


def icon_prompt():
    return (
        "Create ONE square app icon, 1024 x 1024 pixels, for the game described below.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "A 3 x 3 piece of the game's map seen from above, filling the icon: nine square cells with "
        "thick dark walls splitting them into two or three areas with different floors (wooden "
        "boards, green grass, blue water). On it: one chair, one tree, and two cream pawn tokens on "
        "different rows and columns. Over the lower right corner, large, a brass MAGNIFYING GLASS "
        "tilted at 45 degrees, its lens over one of the tokens. Big chunky pixels: the whole icon "
        "should look as if drawn on a 64 x 64 grid and scaled up.\n\n"
        "RULES\n\n"
        "- The picture fills the whole square, edge to edge, on a warm deep-red background showing "
        "behind the map's rounded corners. No transparent pixels, no border, no drop shadow.\n"
        "- Keep everything important inside the central 66% of the square: the icon is cropped to a "
        "circle or a rounded square on some phones.\n"
        "- NO text, NO letters, NO numbers.\n"
        "- It must still read at 48 x 48 pixels: a grid, two pawns, a magnifying glass.\n"
    )


def feature_prompt():
    return (
        "Create ONE wide banner image, 1024 x 500 pixels, for the store page of the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "On the RIGHT two thirds: a 6 x 6 map seen from above, in the game's pixel art - a house with a "
        "Kitchen (checked tiles), a Living Room (wooden boards), a Bedroom (carpet) and a Garden "
        "(grass), divided by thick dark walls, with a table, two chairs, a bed, a bookshelf, a rug and "
        "two trees, and five cream pawn tokens standing on different rows and columns. A brass "
        "magnifying glass rests over one corner of the map. On the LEFT third: plain warm deep-red "
        "background with a subtle paper texture, left EMPTY so the game's name can be added later.\n\n"
        "RULES\n\n"
        "- Exactly 1024 x 500, filled edge to edge, no transparent pixels, no border.\n"
        "- NO text, NO letters, NO numbers, no logos.\n"
        "- Nothing important within 40 pixels of any edge.\n"
        "- Cosy and inviting: a puzzle to settle into, not a crime scene.\n"
    )


def tv_banner_prompt():
    return (
        "Create ONE wide banner image, 1280 x 720 pixels (16:9), for the home screen of a television, "
        "for the game described below. It is shown small (320 x 180) in a row of other apps.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "On the LEFT 40%: a 4 x 4 map seen from above, in the game's pixel art, with thick dark walls "
        "splitting it into three areas (wooden boards, green grass, blue water), one chair, one tree, "
        "and three cream pawn tokens on different rows and columns; a brass magnifying glass rests "
        "over its lower right corner. On the RIGHT 60%: plain warm deep-red background with a subtle "
        "paper texture, left EMPTY so the game's name can be added later in large letters. Big chunky "
        "pixels and very few details: at 320 x 180 it must still read as a grid, pawns and a "
        "magnifying glass.\n\n"
        "RULES\n\n"
        "- Exactly 16:9, filled edge to edge, no transparent pixels, no border, square corners.\n"
        "- NO text, NO letters, NO numbers, no logos.\n"
        "- Nothing important within 5% of any edge: televisions crop the picture.\n"
    )


# ---------------------------------------------------------------------------
# Christmas mode (docs/features/Modes.md): its own places, cast and lost
# things, read from lib/data/christmas.dart. Objects that the everyday
# places already have (bed, rug, chair, table...) are not drawn again.

CHRISTMAS_DART = ROOT / "lib" / "data" / "christmas.dart"

CHRISTMAS_NOTE = (
    "THIS SHEET IS FOR THE GAME'S CHRISTMAS MODE. The same puzzle is told as a gentle Christmas "
    "story with no crime in it: something has gone missing at the North Pole (a reindeer, a "
    "present, a star, a sleigh bell) and the puzzle is to work out which of Santa's friends found "
    "it. Same pixel-art style, same outline and same light as the rest of the game, with a snowy, "
    "festive palette: deep red, pine green, cream, gold and soft snow blue.\n\n"
)

CHRISTMAS_LOOKS = {
    "armchair": "a plump red ARMCHAIR with a green cushion, seen from above and slightly in front",
    "stool": "a small round wooden STOOL with a red top",
    "sledge": "a small wooden SLEDGE with red runners, for one child",
    "fireplace": "a brick FIREPLACE with a lit fire and two stockings hanging from the mantel",
    "fir tree": "a decorated CHRISTMAS TREE: a dark green fir with gold baubles and a star on top",
    "stove": "a black iron KITCHEN STOVE with a kettle on it",
    "sack": "a big bulging red SACK tied with a gold cord, toys poking out of the top",
    "snow pile": "a tall heaped SNOW PILE, pale blue-white with a darker blue outline",
    "lantern": "a tall LANTERN POST with a glowing yellow lamp and a holly sprig",
    "workbench": "a heavy wooden WORKBENCH with a half-built toy train and a hammer on it",
    "ice hole": "a round dark-blue FISHING HOLE cut in ice, with a ring of broken ice round it",
    "stall": "a MARKET STALL with a red-and-white striped roof and goods on its counter",
    "sleigh": "Santa's SLEIGH: red with gold trim and a green seat, two curled runners",
}

CHRISTMAS_SHEET = ["armchair", "stool", "sledge", "fireplace", "fir tree", "stove",
                   "sack", "snow pile", "lantern", "workbench", "ice hole", "stall"]
CHRISTMAS_WIDE = ["sleigh"]

CHRISTMAS_FLOORS = [
    ("festive_carpet", "soft WARM-RED CARPET with a faint pattern of tiny cream snowflakes, a "
     "light, cheerful red, not a dark one"),
    ("snow", "fresh WHITE SNOW with pale blue shadows and a few sparkles; very pale blue, never "
     "pure white"),
    ("straw", "golden STRAW scattered over a pale wooden stable floor"),
    ("ice", "pale turquoise ICE with a few thin white scratch lines, clearly smoother and "
     "greener than the snow"),
    ("snowy_forest", "light SNOWY FOREST FLOOR: snow with scattered green pine needles and a "
     "few small cones"),
    ("snowy_path", "a trodden SNOWY PATH: packed pale-grey snow with a few footprints"),
]

# The cast in the order of lib/data/christmas.dart; the file name of each
# token is the name in lower case.
CHRISTMAS_CAST = [
    ("santa", "SANTA: red suit and hat with cream fur trim, big cream beard, round belly"),
    ("mrs_claus", "MRS CLAUS: cream hair in a bun, round glasses, red dress with a cream apron"),
    ("tinsel", "TINSEL, a boy ELF: green tunic and pointed green hat with a bell, pointed ears"),
    ("juniper", "JUNIPER, a girl ELF: red tunic, pointed red hat, two short plaits, pointed ears"),
    ("frosty", "FROSTY, a SNOWMAN: two pale-blue snowballs, carrot nose, black top hat, "
     "striped scarf"),
    ("ginger", "GINGER, a GINGERBREAD MAN: warm brown biscuit with cream icing trim and two "
     "icing buttons"),
    ("pebble", "PEBBLE, a PENGUIN: dark blue-black back, cream tummy, orange beak, a small red "
     "scarf"),
    ("noel", "NOEL, a toy NUTCRACKER soldier: tall blue hat, red jacket with gold buttons, cream "
     "moustache"),
]
CHRISTMAS_LOST = [
    ("lost_reindeer", "the lost REINDEER: a small friendly brown reindeer with little antlers "
     "and a red collar with a bell, sitting down"),
    ("lost_present", "the lost PRESENT: one gift box in green paper with a big red ribbon and "
     "bow"),
    ("lost_star", "the lost STAR: a golden five-pointed tree-top star with a soft glow line "
     "round it"),
    ("lost_bell", "the lost SLEIGH BELL: one round golden jingle bell on a short red ribbon"),
]


def read_christmas():
    """Returns {kind name: dict(sit, wide)} and the cast's token names."""
    text = CHRISTMAS_DART.read_text(encoding="utf-8")
    kinds = {}
    for name, rest in re.findall(r"KindSpec\(\s*'.'\s*,\s*'([^']+)'([^)]*)\)", text):
        kinds[name] = dict(sit="sit: true" in rest, wide=is_wide(rest))
    cast =[n.lower().replace(" ", "_")
            for n in re.findall(r"CastMember\(\s*'.',\s*'([^']+)'", text)]
    floors = set(re.findall(r"^\s*'[^']+':\s*'(\w+)',", text, flags=re.M))
    if not kinds or not cast or not floors:
        sys.exit(f"{CHRISTMAS_DART}: nothing found - has the format changed?")
    return kinds, cast, floors


def drawn_elsewhere(name, own):
    """Whether an object has its drawing on a sheet of another set of places
    than `own` (LOOKS, CHRISTMAS_LOOKS or MORE_LOOKS). Since the room audit
    of 2026-12-01 a place may use an object first drawn for another set:
    the stove of Christmas stands in everyday kitchens, the postbox of the
    places that wait stands in the Christmas village. Such an object has
    its drawing and is asked for nowhere again."""
    return any(name in looks for looks in (LOOKS, CHRISTMAS_LOOKS, MORE_LOOKS)
               if looks is not own) or name in {n for n, _, _ in WAITING_ONE}  # 12.24


def check_christmas(everyday):
    """christmas.dart and this file must agree, as for settings.dart."""
    kinds, cast, floors = read_christmas()
    problems = []
    new = {n: k for n, k in kinds.items()
           if n not in everyday and n not in LONG_NAMES
           and not (n not in CHRISTMAS_LOOKS and drawn_elsewhere(n, CHRISTMAS_LOOKS))}
    for name, k in sorted(new.items()):
        sheet = CHRISTMAS_WIDE if k["wide"] else CHRISTMAS_SHEET
        if name not in CHRISTMAS_LOOKS:
            problems.append(f"object {name!r} has no description: add it to CHRISTMAS_LOOKS")
        if name not in sheet:
            problems.append(f"object {name!r} is on no Christmas sheet")
    for name, k in kinds.items():
        if name in everyday and (k["sit"], k["wide"]) != (everyday[name]["sit"],
                                                          everyday[name]["wide"]):
            problems.append(f"object {name!r} differs from settings.dart (sit/wide)")
    for name in CHRISTMAS_SHEET + CHRISTMAS_WIDE:
        if name not in new and name not in everyday:
            problems.append(f"object {name!r} is on a Christmas sheet but not new in christmas.dart")
    # The cast of the data may be longer than CHRISTMAS_CAST (the eight with a
    # whole figure): since 2026-12-01 it also has the four reindeer, who have
    # a head only. It must be the heads of HEADS_CHRISTMAS_BARE, in order.
    tokens = [n for n, _ in CHRISTMAS_CAST]
    bare = [n for n, _ in HEADS_CHRISTMAS_BARE]
    if cast != tokens and cast != bare:
        problems.append(f"the cast is {cast}, CHRISTMAS_CAST lists {tokens} and "
                        f"HEADS_CHRISTMAS_BARE {bare}")
    known = {n for n, _ in FLOORS} | {n for n, _ in CHRISTMAS_FLOORS}
    for floor in sorted(floors - known):
        problems.append(f"christmas.dart uses unknown floor {floor!r}")
    if problems:
        sys.exit("write_sprite_prompts.py and lib/data/christmas.dart disagree:\n  "
                 + "\n  ".join(problems))


def christmas_objects_prompt():
    text = objects_prompt(
        "twelve CHRISTMAS OBJECTS",
        CHRISTMAS_NOTE
        + "Each of these fills ONE map cell. The FIRST THREE (armchair, stool, sledge) are things a "
        "character can be placed ON: draw them low, flat, LIGHT and warm, with a simple flat middle "
        "that leaves room for a token. The OTHER NINE block their square, nobody can be on them: "
        "draw them tall, solid and with a strong silhouette that fills the cell, in medium warm colours, not dark. The player "
        "tells the two groups apart by exactly this.",
        CHRISTMAS_SHEET)
    return text


def christmas_wide_prompt():
    return (
        head("ONE LARGE OBJECT, Santa's sleigh, seen from straight above,")
        + "WHAT THIS IS FOR\n\n" + CHRISTMAS_NOTE
        + "The sleigh covers TWO neighbouring map cells and a character can be placed on either "
        "half, so it is twice as long as it is tall, spread evenly over both halves, and the middle "
        "of each half is simple and flat enough to carry a token. It is LIGHT, WARM and rounded, "
        "like every object a character can be on.\n\n"
        "IMPORTANT - STRICTLY FROM DIRECTLY ABOVE: the game turns this drawing by a quarter turn "
        "when the sleigh lies top-to-bottom on the map. Draw a flat plan view, looking STRAIGHT "
        "DOWN: no front face, no side face, no cast shadow, shading that does not say where the "
        "light comes from. It must look right when the image is rotated 90 degrees.\n\n"
        f"WHAT TO DRAW\n\n{CHRISTMAS_LOOKS['sleigh']}, lying LEFT TO RIGHT with its front on the "
        "left. No reindeer, no harness, no presents spilling out: only the sleigh.\n\n"
        "IMAGE LAYOUT\n\n"
        f"- ONE image, TWICE AS WIDE AS IT IS TALL ({2 * CELL * 2} x {CELL * 2} pixels), holding "
        "this ONE drawing and nothing else. No grid lines, no frame.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw NO floor "
        "and NO shadow. NO PURE WHITE inside the drawing (use cream or pale grey), and a dark 1-2 "
        "pixel outline all the way round.\n"
        "- The sleigh is centred and fills about 85% of the width, with a white margin on every "
        "side.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- One sleigh, plan view from straight above, twice as long as tall, white background.\n"
        "- It still looks right turned on its side.\n"
    )


def christmas_terrain_prompt():
    rows = [f"{i}. {look}." for i, (_, look) in enumerate(CHRISTMAS_FLOORS, start=1)]
    listing = "\n".join(rows)
    return (
        head("six CHRISTMAS FLOOR TILES")
        + "WHAT THESE ARE FOR\n\n" + CHRISTMAS_NOTE
        + "Every cell of the map has a floor. Each area has one floor, repeated on all its cells, "
        "so each tile below must TILE SEAMLESSLY with copies of itself in all four directions. "
        "Walls are drawn by the game, so draw NO walls, NO borders and NO frame inside a tile. "
        "Floors sit under objects and tokens, so keep them QUIET: low contrast, small texture, no "
        "large features, nothing that could be mistaken for an object.\n\n"
        "EVERY FLOOR IS LIGHT. Tokens and dark-outlined objects stand on these tiles and must be "
        "seen at a glance on every one, so NO floor is dark. The snow, the ice and the snowy path "
        "must still be told apart from each other: snow is the palest and bluish, ice is turquoise "
        "and smooth, the path is greyer with footprints.\n\n"
        "WHAT TO DRAW - 6 CELLS, LEFT TO RIGHT, ROW BY ROW (three per row)\n\n"
        f"{listing}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 3 COLUMNS x 2 ROWS\n\n"
        f"- ONE image divided into EXACTLY 3 columns x 2 rows = 6 equal SQUARE cells, each "
        f"{CELL} x {CELL} pixels ({3 * CELL} x {2 * CELL} in all).\n"
        "- Each cell is FILLED EDGE TO EDGE with its floor: no margin, no white, no transparent "
        "pixels.\n"
        "- Separate the cells with 2-PIXEL lines of PURE MAGENTA (#FF00FF), and draw the same line "
        "around the outside. Magenta appears NOWHERE else on the image.\n"
        "- All six tiles are seen from directly above, at the same scale.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- 3 x 2 cells, 2-pixel pure magenta lines, every cell filled edge to edge.\n"
        "- No tile is dark; snow, ice and path are three different floors.\n"
    )


def christmas_people_prompt():
    items = [look for _, look in CHRISTMAS_CAST + CHRISTMAS_LOST]
    return (
        head("the CHRISTMAS TOKENS")
        + "WHAT THESE ARE FOR\n\n" + CHRISTMAS_NOTE
        + "The first eight drawings are the CAST: board-game pawns, one per character, that the "
        "player places on the map. They must be told apart at 30 pixels by SHAPE and COLOUR, so "
        "give each a strong, different silhouette. "
        + letter_rule("character",
                      "The head, the face, the hat, the beard, the scarf and the carrot nose")
        + "Keep Santa's beard short so that it ends in the upper half.\n\n"
        "The last four drawings are the LOST THINGS, one of which is hidden on the map in each "
        "puzzle. They are objects, not pawns.\n\n"
        "WHAT TO DRAW - 12 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 3 ROWS\n\n"
        f"{grid_text(4, 3)}\n"
        "- Each drawing is centred in its cell and fills about 70% of it. The eight cast tokens are "
        "the same height and stand on the same line; they are seen from above and slightly in "
        "front, like the pawns of a board game.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 3 cells, thin black grid, white background, no pure white inside a drawing (snow "
        "and beards are cream or very pale blue).\n"
        "- All eight cast tokens tell apart at 30 pixels and none has a disc, medallion or "
        "badge; every face is in the upper half of its token.\n"
        "- Friendly faces, no letters, no numbers.\n"
    )


# What a case can be about besides a victim or a mouse (owner, 2026-11-26).
# The names are the keys of detectiveFinds and catFinds in
# lib/engine/wording.dart: the game looks for assets/art/things/<name>.png.
THINGS = [
    ("wallet", "a WALLET: a fat brown leather wallet, closed, with a brass clasp and the corner "
     "of a banknote peeking out"),
    ("gun", "a GUN: one small old-fashioned REVOLVER lying on its side, dark steel with a brown "
     "wooden grip, drawn like a harmless prop from a board game - nothing fired, no smoke, no "
     "bullets, nobody holding it"),
    ("necklace", "a NECKLACE: a string of cream pearls laid in a neat loop, with one red jewel "
     "pendant at the bottom"),
    ("kitten", "a KITTEN: a very small fluffy cream-and-ginger kitten sitting down, big round "
     "head, big eyes, tiny ears, clearly a baby and half the size of a grown cat"),
    ("fish", "a FISH: one plump silver-blue fish lying on its side on a small cream plate, a "
     "simple round eye, friendly, not a skeleton"),
    ("wool", "a BALL OF WOOL: a round ball of bright red knitting wool with the wound strands "
     "showing and one loose end trailing to the side"),
]


def things_prompt():
    items = [look for _, look in THINGS]
    return (
        head("six THINGS TO FIND")
        + "WHAT THESE ARE FOR\n\n"
        "Not every puzzle is about a victim. In some, one THING lies hidden on the map in the "
        "victim's place, and the puzzle is to find who was alone with it: who took the wallet or "
        "the necklace, who hid the gun. In the gentle telling with cats, the cats look for a lost "
        "kitten, a hidden fish or a lost ball of wool. Each thing is drawn on one cell, on top of "
        "a floor and sometimes on top of a chair or a rug, at the size of a pawn. It is an object "
        "(or a baby animal), NOT a pawn: it has NO medallion, NO letter and NO base.\n\n"
        "ONE EXCEPTION TO THE STYLE RULES: the second drawing is a small revolver, because some "
        "puzzles are about a hidden gun. Draw it as a tidy toy-like prop, as on the card of a "
        "family detective board game. Everything else about the style rules holds: no blood, "
        "nothing frightening.\n\n"
        "WHAT TO DRAW - 6 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, 3)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 3 COLUMNS x 2 ROWS\n\n"
        f"{grid_text(3, 2)}\n"
        "- Each drawing is centred in its cell and fills about 70% of it, seen from above and "
        "slightly in front, like the other objects of the game. Strong simple shapes and one "
        "main colour each, so the six cannot be confused at 30 pixels.\n\n"
        "FINAL CHECK\n\n"
        "- 3 x 2 cells, thin black grid, white background, no pure white inside a drawing (the "
        "pearls and the plate are cream).\n"
        "- Each drawing can be named at 30 pixels; the kitten is clearly a kitten, not a cat.\n"
        "- No medallions, no letters, no numbers, no hands.\n"
    )


# ---------------------------------------------------------------------------
# The places that wait for their drawings (lib/data/more_settings.dart,
# owner 2026-11-27): sixteen more places. They reuse the floors and most of
# the objects already drawn; only the objects below are new.

MORE_DART = ROOT / "lib" / "data" / "more_settings.dart"

MORE_NOTE = (
    "THIS SHEET ADDS OBJECTS FOR NEW PLACES of the same game: an IT office, a police station, "
    "an e-sports arena, an apartment building, a Paris street corner, a flower market, a music "
    "festival, a desert oasis, a jungle, a Cairo bazaar, an Indian street and London. Same "
    "pixel-art style, same outline and same light as the sheets already made; attach those as "
    "style references. Nothing on this sheet shows a brand, a logo, a flag or any writing.\n\n"
)

MORE_LOOKS = {
    # a person can be on these
    "beanbag": "a big soft BEANBAG chair, warm orange, squashed in the middle",
    "bunk": "a narrow plain BUNK: a low grey frame with a thin pale-blue mattress and a pillow",
    "hammock": "a striped cream-and-teal HAMMOCK hung between two short posts",
    # these block a square
    "server": "a tall dark SERVER RACK with rows of small green and blue lights",
    "printer": "a big grey office PRINTER with a sheet of paper coming out of the top",
    "locker": "a tall steel-blue metal LOCKER with two doors, vents and small handles",
    "screen": "a large flat SCREEN on a stand, dark frame, glowing blue picture with no writing",
    "trophy": "a golden TROPHY CUP with two handles on a dark plinth",
    "washer": "a white-grey WASHING MACHINE with a round glass door, seen from above and in front",
    "bicycle": "a red BICYCLE leaning on its stand, seen from the side",
    "kiosk": "a small round green street KIOSK with a domed roof and a little serving window",
    "cart": "a wooden two-wheeled hand CART piled with flowers and baskets",
    "speaker": "a tall black stage LOUDSPEAKER stack, two round cones in each box",
    "drum kit": "a DRUM KIT: a red bass drum, two toms, a snare and two golden cymbals",
    "cactus": "a tall green CACTUS with two arms and a small pink flower",
    "well": "a round stone WELL with a little wooden roof, a rope and a bucket",
    "camel": "a sandy-brown CAMEL lying down with a red patterned saddle blanket",
    "pillar": "a broken sand-coloured stone PILLAR with carved bands, ivy on one side",
    "mannequin": "a tailor's MANNEQUIN on a wooden stand, wearing a bright orange cloth",
    "phone box": "a red TELEPHONE BOX with glass panes and a domed top, no writing on it",
    "postbox": "a red round pillar POSTBOX with a dark cap and a slot, no writing on it",
    # two cells long, a person can be on it
    "rickshaw": "a three-wheeled AUTO RICKSHAW, yellow body with a green canvas roof",
}

# Sheet one: the first three can be sat on, the other nine block.
MORE_SHEET_1 = ["beanbag", "bunk", "hammock", "server", "printer", "locker",
                "screen", "trophy", "washer", "bicycle", "kiosk", "cart"]
MORE_SHEET_2 = ["speaker", "drum kit", "cactus", "well", "camel", "pillar",
                "mannequin", "phone box", "postbox"]
MORE_WIDE = ["rickshaw"]


def read_more():
    """{kind name: dict(sit, wide)} and the floors of more_settings.dart."""
    text = MORE_DART.read_text(encoding="utf-8")
    kinds = {}
    for name, rest in re.findall(r"KindSpec\(\s*'.'\s*,\s*'([^']+)'([^)]*)\)", text):
        kinds[name] = dict(sit="sit: true" in rest, wide=is_wide(rest))
    floors =set(re.findall(r"^\s*'[^']+':\s*'(\w+)',", text, flags=re.M))
    if not kinds or not floors:
        sys.exit(f"{MORE_DART}: nothing found - has the format changed?")
    return kinds, floors


def check_more(everyday):
    """more_settings.dart and this file must agree, as for settings.dart."""
    kinds, floors = read_more()
    christmas, _, _ = read_christmas()
    drawn = dict(christmas)
    drawn.update(everyday)
    problems = []
    new = {n: k for n, k in kinds.items() if n not in drawn and n not in LONG_NAMES}
    used = set(drawn)
    sit_cells = MORE_SHEET_1[:3]
    for name, k in sorted(new.items()):
        if name not in MORE_LOOKS:
            problems.append(f"object {name!r} has no description: add it to MORE_LOOKS")
        if k["wide"]:
            if name not in MORE_WIDE:
                problems.append(f"wide object {name!r} is not in MORE_WIDE")
        elif k["sit"] != (name in sit_cells):
            problems.append(f"object {name!r}: sit={k['sit']} but its cell says otherwise")
        elif name not in MORE_SHEET_1 + MORE_SHEET_2:
            problems.append(f"object {name!r} is on no sheet of the new places")
    for name, k in kinds.items():
        if name in drawn and (k["sit"], k["wide"]) != (drawn[name]["sit"], drawn[name]["wide"]):
            problems.append(f"object {name!r} differs from the places already drawn (sit/wide)")
    for name in MORE_SHEET_1 + MORE_SHEET_2 + MORE_WIDE:
        if name not in new and name not in used:  # a note since the places moved (12.24)
            print(f"note     {name!r} is on a sheet but not new in more_settings.dart")
    known = {n for n, _ in FLOORS} | {n for n, _ in CHRISTMAS_FLOORS}
    for floor in sorted(floors - known):
        problems.append(f"more_settings.dart uses unknown floor {floor!r}")
    if problems:
        sys.exit("write_sprite_prompts.py and lib/data/more_settings.dart disagree:\n  "
                 + "\n  ".join(problems))


def more_objects_prompt(part):
    if part == 1:
        return objects_prompt(
            "twelve OBJECTS FOR NEW PLACES",
            MORE_NOTE
            + "Each of these fills ONE map cell. The FIRST THREE (beanbag, bunk, hammock) are "
            "things a suspect token can be placed ON: draw them low, flat, LIGHT and warm, with a "
            "simple flat middle that leaves room for a token. The OTHER NINE block their square, "
            "nobody can be on them: draw them tall and solid, in medium warm colours (not dark), with a strong silhouette that "
            "fills the cell. The player tells the two groups apart by exactly this.",
            MORE_SHEET_1)
    return objects_prompt(
        "nine MORE OBJECTS FOR NEW PLACES", MORE_NOTE + BLOCK_RULE, MORE_SHEET_2,
        cols=3, rows=3)


def more_wide_prompt():
    return (
        head("ONE LARGE OBJECT, an auto rickshaw, seen from straight above,")
        + "WHAT THIS IS FOR\n\n" + MORE_NOTE
        + "The rickshaw covers TWO neighbouring map cells and a suspect token can be placed on "
        "either half, so it is twice as long as it is tall, spread evenly over both halves, and "
        "the middle of each half is simple and flat enough to carry a token. It is LIGHT, WARM "
        "and rounded, like every object a person can be on.\n\n"
        "IMPORTANT - STRICTLY FROM DIRECTLY ABOVE: the game turns this drawing by a quarter turn "
        "when the rickshaw lies top-to-bottom on the map. Draw a flat plan view, looking STRAIGHT "
        "DOWN: no front face, no side face, no cast shadow, shading that does not say where the "
        "light comes from. It must look right when the image is rotated 90 degrees.\n\n"
        f"WHAT TO DRAW\n\n{MORE_LOOKS['rickshaw']}, lying LEFT TO RIGHT with its front on the "
        "left. No driver, no passengers, no luggage: only the rickshaw.\n\n"
        "IMAGE LAYOUT\n\n"
        f"- ONE image, TWICE AS WIDE AS IT IS TALL ({2 * CELL * 2} x {CELL * 2} pixels), holding "
        "this ONE drawing and nothing else. No grid lines, no frame.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw NO floor "
        "and NO shadow. NO PURE WHITE inside the drawing (use cream or pale grey), and a dark 1-2 "
        "pixel outline all the way round.\n"
        "- The rickshaw is centred and fills about 85% of the width, with a white margin on every "
        "side.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- One rickshaw, plan view from straight above, twice as long as tall, white background.\n"
        "- It still looks right turned on its side.\n"
    )


# ---------------------------------------------------------------------------
# Heads and overlays (owner, 2026-12-01). A picture with a letter on it was
# hard to read, so the game shows a character as a head inside a ring of its
# colour, or as a letter, chosen in the menu. Later the same day the owner
# chose "overlays placed by the game" over drawing each head in every
# version: a head sheet holds BARE heads only, and the hat, the glasses and
# the scarf are separate pieces (sheet `overlays`) that the game lays on any
# head of their group, so that any character can take any look.
#
# Pieces only fit on heads of one size in one place. So there is ONE chart,
# HEAD_TEMPLATE, and every head prompt and the overlay prompt state it in the
# same numbers; the cutter keeps a drawing where it is in its cell (it does
# not crop and centre these sheets), and the game places by the same numbers
# (docs/Art.md section 12 has the copy for reading).
#
# All values are fractions of the cell: x from the left edge, y from the top.

# The numbers were changed on the evening of 2026-12-01, when the first
# sheets had come back and were measured (docs/Art.md 12.4): the heads were
# drawn with their eyes closer together than the first chart said (0.22 of
# the cell, not 0.26) and with more hair above them, and a head with a hat
# on must still fit the round window the game shows it in. The cutter moves
# every head and piece onto THESE numbers (cut_sheets.py, on_chart), so a
# drawing that misses them is put right there; the prompts still state
# them, because a sheet drawn near them loses least when it is moved.
HEAD_TEMPLATE = {
    # The face (skin, fur, snow, biscuit: without hair, ears, hat or beard)
    # is roughly a circle of this diameter round this point.
    "face_x": 0.50, "face_y": 0.53, "face_d": 0.58,
    # The eyes: on this line, this far left and right of the centre.
    "eye_y": 0.56, "eye_dx": 0.11,
    # Hair, ears and a character's own hat stay inside these.
    "top": 0.04, "side": 0.06, "bottom": 0.96,
    # The glasses: whole width, and the outer diameter of one lens.
    "glasses_w": 0.40, "lens_d": 0.18,
    # The hat: the line its brim lies on, its width, how thick the brim is
    # (so the hat's lowest point is brim_y + brim_h / 2), and how wide the
    # crown is. One hat fits people, cats and the Christmas cast since the
    # evening of 2026-12-01, so the two crowns are the same.
    "hat_brim_y": 0.33, "hat_w": 0.66, "hat_brim_h": 0.10,
    "hat_crown_people": 0.40, "hat_crown_cats": 0.40,
    # The scarf: a band under the chin with a short hanging end.
    "scarf_top": 0.76, "scarf_band_bottom": 0.86, "scarf_bottom": 0.99, "scarf_w": 0.42,
    # Pieces drawn AS WORN on the mannequin (overlays_4, overlays_5; set on
    # 2026-12-01 from the first two such sheets, docs/Art.md 12.9). The
    # mannequin's eye dots give a piece its SIZE and its place left-right;
    # its height on the tile is set by the piece itself, because the hats
    # were drawn pulled down to the eyebrows and the scarves round a chin
    # that lies lower than the chin of the game's heads:
    # - a worn hat: the lower edge of the hat where it crosses the forehead
    #   (between the eyes) lies on this line. Lower than the brim line of the
    #   first hats (0.38) because a worn hat is pulled down and its crown
    #   needs the room above; clear of the glasses, whose top is at 0.47.
    "hat_worn_low": 0.42,
    # - a worn scarf: the top edge of the band where it crosses under the
    #   chin (between the eyes) lies on this line, just above the chin line
    #   (0.82), so that no gap shows between a chin and its scarf.
    "scarf_worn_top": 0.80,
    # No worn hat rises above this: the round window the game shows a head in
    # ends at 0.03 in the middle of the tile. A taller hat is made smaller.
    "worn_top": 0.02,
}
SKULL_TOP = HEAD_TEMPLATE["face_y"] - HEAD_TEMPLATE["face_d"] / 2
CHIN = HEAD_TEMPLATE["face_y"] + HEAD_TEMPLATE["face_d"] / 2


def u(value):
    """A fraction of the cell as the prompts say it: units of a 100 chart."""
    return str(round(value * 100))


def overlay_box(kind, group="people"):
    """Where a piece lies in its cell: (left, top, right, bottom), fractions.
    The cutter compares a cut piece with this box and says how far it is."""
    t = HEAD_TEMPLATE
    if kind == "glasses":
        return (0.5 - t["glasses_w"] / 2, t["eye_y"] - t["lens_d"] / 2,
                0.5 + t["glasses_w"] / 2, t["eye_y"] + t["lens_d"] / 2)
    if kind == "hat":
        return (0.5 - t["hat_w"] / 2, t["top"],
                0.5 + t["hat_w"] / 2, t["hat_brim_y"] + t["hat_brim_h"] / 2)
    if kind == "scarf":
        return (0.5 - t["scarf_w"] / 2, t["scarf_top"],
                0.5 + t["scarf_w"] / 2, t["scarf_bottom"])
    raise ValueError(kind)


CHART = (
    "Think of every cell as holding a small SQUARE chart, 100 units wide and 100 units tall, "
    "as wide as the cell's shorter side and centred in the cell (in a square cell it is the "
    "whole cell): x runs from 0 at the chart's left edge to 100 at its right edge, y runs "
    "from 0 at its TOP edge to 100 at its bottom edge. All positions below are given on "
    "this chart, and they are THE SAME IN EVERY CELL. A unit is the same length across and "
    "down: nothing is stretched."
)


def head_chart_text(ears=""):
    """The chart as a head sheet states it."""
    t = HEAD_TEMPLATE
    left, right = 0.5 - t["eye_dx"], 0.5 + t["eye_dx"]
    return (
        "THE HEAD CHART - EVERY HEAD IN EXACTLY THE SAME PLACE AND SIZE\n\n"
        "This is the most important rule of this sheet. The game lays separately drawn pieces "
        "(a hat, a pair of glasses, a scarf) ON TOP of these heads, and one piece must fit "
        "every head. That only works if every head has the same size and sits at the same "
        "place in its cell, and its eyes are at the same two points.\n\n"
        f"{CHART}\n\n"
        "- The head FACES THE VIEWER STRAIGHT ON, upright, not tilted, not turned, and is "
        "centred left-right on x = 50.\n"
        "- THE FACE (the skin, fur, snow or biscuit itself, WITHOUT hair, ears, hat or beard) "
        f"is roughly a CIRCLE {u(t['face_d'])} units across, centred at x = {u(t['face_x'])}, "
        f"y = {u(t['face_y'])}. So the top of the skull is at y = {u(SKULL_TOP)}, the chin at "
        f"y = {u(CHIN)}, and the sides of the face at x = {u(0.5 - t['face_d'] / 2)} and "
        f"x = {u(0.5 + t['face_d'] / 2)}.\n"
        f"- THE EYES are two dots on the horizontal line y = {u(t['eye_y'])}: one at "
        f"x = {u(left)}, one at x = {u(right)}. On every head, whoever it is.\n"
        f"- Hair, ears and a character's own hat may rise above the skull, but not above "
        f"y = {u(t['top'])}, and may spread sideways, but not beyond x = {u(t['side'])} and "
        f"x = {u(1 - t['side'])}.{ears}\n"
        f"- NOTHING is drawn below y = {u(t['bottom'])}: the drawing ends just under the "
        "chin.\n"
        "- If the cells were laid on top of each other, all the faces would cover each other "
        "exactly and all the eyes would fall on the same two points. Do NOT centre a head "
        "with a tall hat or big ears differently, and do NOT shrink it: the FACE stays where "
        "the chart puts it and the rest is added round it."
    )


# The people (owner, 2026-12-01, evening: "We can use variations of
# characters hair, hair color, and skin color, shirt color etc."). Every name
# the generator gives a suspect (`_names` in lib/gen/gen_scene.dart, 22
# pairs) has its OWN head, so the same person always looks the same and
# nobody in a case looks like anybody else. Each row is
# (name, skin, hair, what else marks the face, collar colour); the file is
# the name in lower case. The order is that of `_names`; check_heads() holds
# the table to it. The four skin tones and the hair colours are spread
# evenly over each list on purpose.
#
# Woman or man must show at a glance, because statements count women and
# men, and it must still show under the hat and the glasses, which hide the
# top of the hair and the eyes. The convention: a WOMAN's hair falls at
# least to her jaw, or she wears earrings; a MAN's ears are free, his hair
# never comes below them, and he wears no earrings.

HEADS_WOMEN = [
    ("Anna", "pale", "long straight BLONDE hair with a centre parting, falling to the chin",
     "", "blue"),
    ("Bea", "medium brown", "a round cloud of tight BLACK curls",
     "big gold hoop earrings", "yellow"),
    ("Cora", "light tan", "a CHESTNUT-BROWN bob with a straight fringe, cut at the jaw",
     "", "red"),
    ("Dana", "dark brown", "BLACK hair in two round buns, one low at each side of the head",
     "", "green"),
    ("Eva", "pale", "long wavy GINGER-RED hair falling past the chin",
     "freckles across the cheeks", "teal"),
    ("Faye", "light tan", "short curly SILVER-GREY hair, an older lady",
     "rosy cheeks and round red earrings", "purple"),
    ("Gina", "medium brown", "DARK-BROWN hair in ONE thick plait hanging over her left "
     "shoulder", "", "orange"),
    ("Hana", "pale", "a sleek BLACK bob with a fringe, cut at the chin",
     "", "pink"),
    ("Ida", "dark brown", "very short cropped SILVER-GREY hair, an older lady",
     "round gold earrings", "navy blue"),
    ("Jade", "light tan", "BLACK hair pulled back, with a ponytail showing at the right side "
     "of her head down to the jaw", "", "green"),
    ("Kira", "pale", "a short LIGHT-BROWN pixie cut",
     "freckles and round blue earrings", "yellow"),
    ("Lena", "medium brown", "shoulder-length AUBURN curls, wide at the sides",
     "", "teal"),
    ("Mia", "dark brown", "many thin BLACK braids falling to the chin, with small gold beads "
     "at their ends", "", "red"),
    ("Nora", "pale", "GREY hair drawn up into a bun on top, an older lady, with a strand "
     "down each side to the jaw", "", "navy blue"),
    ("Olga", "light tan", "BLONDE hair in TWO plaits, one hanging at each side",
     "", "red"),
    ("Pia", "medium brown", "short loose BLACK curls round the face, down to the jaw",
     "a small beauty spot on one cheek", "pink"),
    ("Rosa", "dark brown", "a big round DARK-BROWN afro",
     "round gold earrings", "yellow"),
    ("Sara", "pale", "long wavy DARK-BROWN hair with a side parting, a lock across one side "
     "of the forehead", "", "green"),
    ("Tina", "light tan", "a curly GINGER-RED bob, cut at the jaw",
     "", "blue"),
    ("Uma", "medium brown", "long straight BLACK hair with a centre parting, falling past "
     "the chin", "small gold earrings", "purple"),
    ("Wanda", "dark brown", "straight SILVER-GREY hair to the chin, an older lady",
     "", "teal"),
    ("Zoe", "light tan", "a short spiky BLONDE pixie cut",
     "round green earrings", "orange"),
]

HEADS_MEN = [
    ("Adam", "pale", "short DARK-BROWN hair with a side parting",
     "", "blue"),
    ("Ben", "dark brown", "close-cropped BLACK curls",
     "", "yellow"),
    ("Carl", "light tan", "a BALD top with GREY hair at the sides, an older man",
     "a grey moustache", "green"),
    ("Dan", "medium brown", "BLACK hair cut in a square flat top",
     "", "red"),
    ("Eli", "pale", "a mop of GINGER-RED curls",
     "freckles across the cheeks", "teal"),
    ("Finn", "light tan", "BLONDE hair with a floppy fringe swept to one side",
     "", "orange"),
    ("Gus", "dark brown", "a completely BALD head",
     "short black stubble along the jaw", "purple"),
    ("Hugo", "pale", "BLACK hair slicked straight back",
     "a thin black moustache", "navy blue"),
    ("Ivan", "medium brown", "short GREY hair, an older man",
     "a short grey beard close along the jaw", "red"),
    ("Jack", "light tan", "spiky DARK-BROWN hair",
     "", "green"),
    ("Karl", "pale", "a pale-BLOND crew cut",
     "a square jaw", "yellow"),
    ("Leo", "dark brown", "short BLACK dreadlocks standing up and out, ears showing",
     "", "orange"),
    ("Max", "medium brown", "wavy CHESTNUT-BROWN hair, a little longer on top",
     "", "blue"),
    ("Ned", "pale", "thin GREY hair combed across the top, an older man",
     "bushy grey eyebrows", "brown"),
    ("Otto", "light tan", "a completely BALD head",
     "a big brown moustache", "teal"),
    ("Paul", "dark brown", "short GREY curls, an older man",
     "", "cream"),
    ("Rex", "pale", "a GINGER-RED crew cut",
     "a short red beard close along the jaw", "green"),
    ("Sam", "medium brown", "a wavy BLACK quiff standing up at the front",
     "", "yellow"),
    ("Tom", "light tan", "LIGHT-BROWN curls",
     "long sideburns", "red"),
    ("Uri", "dark brown", "shaved sides and a short strip of BLACK hair along the top",
     "", "pink"),
    ("Will", "medium brown", "wavy BLACK hair with a centre parting",
     "", "purple"),
    ("Zak", "light tan", "BLACK hair with a long fringe down over the forehead",
     "a small black tuft of beard on the chin", "navy blue"),
]

VICTIM_HEAD = (
    "the VICTIM: a round head drawn like all the others, UPRIGHT and facing the viewer, but "
    "pale LILAC instead of a skin colour, BALD, with two small CLOSED eyes drawn as two "
    "short flat lines on the two eye points, and a small calm mouth (it has fainted; nothing "
    "gory). NO collar, NO stars, NO halo, nothing floating above it, and NOT lying down")


def person_look(row, what):
    name, skin, hair, mark, collar = row
    mark = f"; {mark}" if mark else ""
    return f"{name.upper()}, a {what}: {skin} skin; {hair}{mark}; a {collar} collar"


# The cats (the same evening): twelve she-cats and twelve tom-cats. A cat
# takes the place of a person by that person's place in `_names`, modulo
# twelve, so the files are numbered: woman_01 ... woman_12, man_01 ... man_12.
# Each row is (fur, ears, eyes). She or he was said by fur colour (ginger or
# blue-grey) while there were two cats; with twenty-four it is said by a
# bow: every SHE-CAT wears a pink bow under her chin, no TOM-CAT wears
# anything. The bow is under the chin because the hat hides the ears and the
# glasses the eyes.

HEADS_SHE_CATS = [
    ("plain GINGER-ORANGE fur with a cream muzzle", "pointed ears", "green"),
    ("plain CREAM fur all over, slightly darker cream at the ears", "pointed ears", "blue"),
    ("plain BLACK fur", "pointed ears", "yellow"),
    ("GREY TABBY: mid-grey fur with three darker stripes on each cheek", "pointed ears",
     "green"),
    ("CALICO: cream fur with one large orange patch over the left cheek and one large black "
     "patch over the right cheek", "pointed ears", "amber"),
    ("SIAMESE: cream fur with a dark-brown mask round the nose and dark-brown ears",
     "tall pointed ears", "blue"),
    ("plain BLUE-GREY fur with a cream muzzle", "pointed ears", "amber"),
    ("BROWN TABBY: warm-brown fur with three darker stripes on each cheek", "pointed ears",
     "yellow"),
    ("TUXEDO: black fur with a cream muzzle and a cream stripe up the nose", "pointed ears",
     "green"),
    ("plain SANDY-GOLD fur", "small ears FOLDED forward and down", "brown"),
    ("TORTOISESHELL: black fur mottled with many small orange flecks", "pointed ears",
     "amber"),
    ("long fluffy SILVER-GREY fur with wide fluffy cheeks", "pointed ears with tufts",
     "blue"),
]

HEADS_TOM_CATS = [
    ("plain BLUE-GREY fur with a cream muzzle", "pointed ears", "yellow"),
    ("ORANGE TABBY: orange fur with three darker stripes on each cheek", "pointed ears",
     "green"),
    ("COW-PATCHED: cream fur with two big black patches, one over each eye", "pointed ears",
     "amber"),
    ("CREAM fur with one ginger patch over the right ear and eye", "pointed ears", "blue"),
    ("plain DARK CHOCOLATE-BROWN fur", "pointed ears", "amber"),
    ("plain MID-GREY fur with broad round cheeks", "small ROUNDED ears", "orange"),
    ("SPOTTED: sandy-beige fur with small dark-brown spots on the cheeks and forehead",
     "pointed ears", "green"),
    ("BLACK fur with a cream chin", "pointed ears", "blue"),
    ("BICOLOUR: ginger on the top half of the head, cream on the bottom half, the border "
     "running under the eyes", "pointed ears", "brown"),
    ("CHARCOAL TABBY: dark-grey fur with three black stripes on each cheek",
     "pointed ears, the right one with a small notch", "yellow"),
    ("long fluffy PALE-GINGER fur with wide fluffy cheeks", "pointed ears with tufts",
     "green"),
    ("RUSSET red-brown fur with a cream stripe down the nose", "pointed ears", "amber"),
]

MOUSE_HEAD = (
    "the MOUSE: a plump light-grey mouse head, UPRIGHT and facing the viewer, with two big "
    "round pink ears, two dot eyes on the two eye points, a small pink nose and short "
    "whiskers, friendly; clearly a mouse, not a small cat. NO bow")


def cat_look(i, row, she):
    fur, ears, eyes = row
    who = "SHE-CAT" if she else "TOM-CAT"
    return f"{who} {i}: {fur}; {ears}; {eyes} eyes"


def head_rows():
    """The cells of the people and cat head sheets: (file name, what to draw)."""
    women = [(row[0].lower(), person_look(row, "woman")) for row in HEADS_WOMEN]
    men = [(row[0].lower(), person_look(row, "man")) for row in HEADS_MEN]
    she = [(f"woman_{i:02}", cat_look(i, row, True))
           for i, row in enumerate(HEADS_SHE_CATS, start=1)]
    tom = [(f"man_{i:02}", cat_look(i, row, False))
           for i, row in enumerate(HEADS_TOM_CATS, start=1)]
    return women, men, she, tom


# The victims (owner, the evening of 2026-12-01: "the victim should not be
# the purple dude, just use a regular person"). Each of the eight names in
# `_victims` of lib/gen/gen_scene.dart has a head of its own, drawn like
# everybody else's: eyes open, alive, nothing that marks a victim. The game
# marks the victim by its ring and its card. The lilac head of the first
# sheet is retired; people_heads/victim.png deleted 2026-12-11 (owner: "Victim we
# don't use any more"). Rows as in HEADS_WOMEN, with "woman" or "man";
# the order is that of the cells: her, him, her, him, as in `_victims`.
HEADS_VICTIMS = [
    ("Vera", "woman", "pale", "a PLATINUM-BLONDE bob, almost white, with one bright PINK "
     "streak at the front, cut at the jaw", "", "purple"),
    ("Victor", "man", "pale", "neat short WHITE hair, an older man",
     "a neat white moustache and a small white pointed beard on the chin", "burgundy"),
    ("Viola", "woman", "dark brown", "black hair in two round PUFFS high on the head and "
     "short at the sides", "big round TURQUOISE earrings", "cream"),
    ("Vince", "man", "light tan", "short ASH-BROWN hair brushed up in a small wave",
     "a short full brown beard close along the jaw", "teal"),
    ("Vicky", "woman", "light tan", "long straight HONEY-BROWN hair with a thick straight "
     "fringe, falling past the chin", "rosy cheeks", "red"),
    ("Vlad", "man", "dark brown", "a very short BLEACHED-BLOND cropped cut", "", "blue"),
    ("Vanda", "woman", "medium brown", "wavy BLUE-BLACK hair to the jaw with one broad "
     "WHITE streak at the front, an older lady", "pearl earrings", "green"),
    ("Val", "man", "medium brown", "a completely bald head, an older man",
     "a short WHITE beard close along the jaw and white eyebrows", "orange"),
]

# The mice (the same evening: "Perhaps we could make a grid only with mice,
# to have more variety"). In the cats' telling the one who is found is a
# hidden mouse, so each victim name has a mouse: cats_heads/mouse_<name>.png.
# The grey mouse of the first sheet stays as cats_heads/victim.png.
HEADS_MICE = [
    ("vera", "pure WHITE fur, big round ears pink inside, a pink nose"),
    ("victor", "DARK GREY fur with a pale grey muzzle, big round ears"),
    ("viola", "warm SANDY-GOLD fur with a cream muzzle, small neat round ears"),
    ("vince", "CHOCOLATE-BROWN fur; the left ear has a small NIBBLED notch in its rim"),
    ("vicky", "pale CREAM fur with one BROWN patch over the right eye and ear"),
    ("vlad", "a CHUBBY mouse: very plump round cheeks, mid-grey fur with a white blaze "
     "down the nose"),
    ("vanda", "SILVER-GREY fur, a slim face and very LARGE thin ears"),
    ("val", "RUSSET red-brown fur with a cream chin, dark tips on the ears and a little "
     "tuft of fur on top of the head"),
]


# The same order and names as CHRISTMAS_CAST; check_heads() holds them to it.
# No head has glasses or a scarf (2026-12-01): at Christmas those two are
# looks that a case gives to a character, laid on by the game. So Mrs Claus
# lost the glasses, and Frosty and Pebble the scarf, that their tokens have
# (CHRISTMAS_CAST, which made the sheet in use, is left as it was); Noel's
# collar went too, because the scarf lies where it was. Hats stay: Santa, the
# elves, Frosty and Noel wear theirs as part of who they are, which is why
# there is no hat piece for Christmas.
HEADS_CHRISTMAS = [
    ("santa", "SANTA's head: his red hat with cream fur trim and a cream bobble, rosy face, "
     "big cream beard kept short and round (it ends at the chin line); NO glasses"),
    ("mrs_claus", "MRS CLAUS's head: cream hair in a bun on top, rosy face, two dot eyes. "
     "She wears NO GLASSES here, although she has them on the reference sheet"),
    ("tinsel", "the head of TINSEL, the boy ELF: pointed GREEN hat with a small gold bell, "
     "pointed ears, short brown hair"),
    ("juniper", "the head of JUNIPER, the girl ELF: pointed RED hat, two short plaits, "
     "pointed ears"),
    ("frosty", "the head of FROSTY, the SNOWMAN: one pale-blue snowball, coal-dot eyes, carrot "
     "nose, black top hat with a red band. He wears NO SCARF here, although he has one on "
     "the reference sheet"),
    ("ginger", "the head of GINGER, the GINGERBREAD MAN: a round warm-brown biscuit head with "
     "cream icing eyes, an icing smile and a wavy icing line across the top"),
    ("pebble", "the head of PEBBLE, the PENGUIN: dark blue-black head with a cream face, an "
     "orange beak. She wears NO SCARF here, although she has one on the reference sheet"),
    ("noel", "the head of NOEL, the toy NUTCRACKER soldier: tall blue hat with a gold band, "
     "cream hair at the sides, dark moustache, square jaw; NO collar and nothing under the "
     "chin"),
]

# The Christmas cast again, BARE, and twelve of them (owner, the evening of
# 2026-12-01: hat, glasses and scarf can be worn in every telling, so every
# head of the game is bare; "we can include reindeer so that the same cast
# count is in Christmas as elsewhere. Perhaps we could regenerate the
# christmas cast without hats, scarves or glasses so that they are
# compatible with the mechanics from the different modes"). The first eight
# are the cast in the order of CHRISTMAS_CAST; the four reindeer are new and
# have a head only, no whole figure. None has a red nose: that would be
# somebody else's reindeer.
HEADS_CHRISTMAS_BARE = [
    ("santa", "SANTA's head, WITHOUT his hat: thick white hair, a rosy face, a big white "
     "moustache and a short round white beard, and at the very bottom the edge of a red "
     "collar with cream fur trim"),
    ("mrs_claus", "MRS CLAUS's head: cream-white hair in a bun low at the back, with soft "
     "waves at the sides, a rosy face; no glasses"),
    ("tinsel", "the head of TINSEL, the boy ELF, WITHOUT his hat: big pointed ears, "
     "tousled short brown hair, rosy cheeks, a green collar edge"),
    ("juniper", "the head of JUNIPER, the girl ELF, WITHOUT her hat: big pointed ears, "
     "brown hair in two short plaits with red ties, rosy cheeks, a red collar edge"),
    ("frosty", "the head of FROSTY, the SNOWMAN, WITHOUT his top hat: one pale-blue "
     "snowball, two coal-dot eyes, a carrot nose, a mouth of coal dots; no scarf"),
    ("ginger", "the head of GINGER, the GINGERBREAD MAN: a round warm-brown biscuit head, "
     "two DARK raisin eyes, a cream icing smile, pink icing cheeks and a wavy cream icing "
     "line across the forehead"),
    ("pebble", "the head of PEBBLE, the PENGUIN: a dark blue-black head with a cream face, "
     "two dark eyes, an orange beak; no scarf"),
    ("noel", "the head of NOEL, the toy NUTCRACKER soldier, WITHOUT his tall hat: cream "
     "hair at the sides and a low cream fringe, round painted red cheeks, a dark "
     "moustache, a square jaw with a painted mouth"),
    ("dasher", "DASHER, a REINDEER (he): mid-brown coat with a cream muzzle, a dark-brown "
     "nose, short antlers"),
    ("comet", "COMET, a REINDEER (he): DARK chocolate-brown coat with a white BLAZE down "
     "the middle of the face, a black nose, short antlers"),
    ("blitzen", "BLITZEN, a REINDEER (he): GREY-brown coat with a shaggy cream ruff of fur "
     "at the cheeks, a black nose, short antlers with one more prong"),
    ("vixen", "VIXEN, a REINDEER (she): PALE FAWN coat with a cream muzzle, a pink nose, "
     "long eyelashes, short antlers"),
]

# sheet -> what it holds. `heads` is a list of (file name, what to draw), or
# None for a cell left empty; a list shorter than the grid leaves the last
# cells empty. `folder` is where the cutter writes, under assets/art/.
# `replaces` names an earlier sheet whose heads this one draws again: both
# are cut, the later over the earlier, so the earlier art is in use until
# the later arrives. The sheets of 2026-12-01 that were replaced that same
# evening are kept here because they are in sprites/ and are cut:
# heads_cats_1 and heads_cats_2 (bows), heads_christmas (hats).
#
# Why four sheets of people and not two of 22 (2026-12-01): no sheet of this
# game has more than 16 cells, because the 4 x 3 sheets came back with a
# regular grid and larger ones drift (docs/Art.md section 6).
SCENE_DART = ROOT / "lib" / "gen" / "gen_scene.dart"


def _head_sheets():
    women, men, she, tom = head_rows()
    victims = [(row[0].lower(), person_look((row[0],) + row[2:], row[1]))
               for row in HEADS_VICTIMS]
    mice = [(f"mouse_{name}", f"MOUSE {i}: {look}")
            for i, (name, look) in enumerate(HEADS_MICE, start=1)]
    return {
        "heads_women_1": dict(heads=women[:12], cols=4, rows=3, group="women",
                              source="people", folder="people_heads"),
        "heads_women_2": dict(heads=women[12:], cols=4, rows=3, group="women",
                              source="people", folder="people_heads"),
        "heads_men_1": dict(heads=men[:12], cols=4, rows=3, group="men",
                            source="people", folder="people_heads"),
        "heads_men_2": dict(heads=men[12:] + [("victim", VICTIM_HEAD)], cols=4, rows=3,
                            group="men", source="people", folder="people_heads"),
        "heads_victims": dict(heads=victims, cols=4, rows=2, group="victims",
                              source="people", folder="people_heads"),
        "heads_cats_1": dict(heads=she, cols=4, rows=3, group="she-cats",
                             source="cats", folder="cats_heads"),
        "heads_cats_2": dict(heads=tom + [("victim", MOUSE_HEAD)], cols=4, rows=4,
                             group="tom-cats", source="cats", folder="cats_heads"),
        "heads_cats_3": dict(heads=she, cols=4, rows=3, group="she-cats",
                             source="cats", folder="cats_heads", replaces="heads_cats_1"),
        "heads_cats_4": dict(heads=tom, cols=4, rows=3, group="tom-cats",
                             source="cats", folder="cats_heads", replaces="heads_cats_2"),
        "heads_mice": dict(heads=mice, cols=4, rows=2, group="mice",
                           source="cats", folder="cats_heads"),
        "heads_christmas": dict(heads=HEADS_CHRISTMAS, cols=4, rows=2, group="christmas",
                                source="christmas_people", folder="christmas_heads"),
        "heads_christmas_2": dict(heads=HEADS_CHRISTMAS_BARE, cols=4, rows=3,
                                  group="christmas", source="christmas_people",
                                  folder="christmas_heads", replaces="heads_christmas"),
    }


HEAD_SHEETS = _head_sheets()

# The pieces the game lays on a head: (file name, kind, group, what to draw).
# Top row of the sheet: what sits on or under a head; bottom row: glasses.
# There is no Christmas hat: several of the cast wear their own (owner,
# 2026-12-01), so the Christmas looks are glasses and scarf.
OVERLAYS = [
    ("people_hat", "hat", "people",
     "the PEOPLE'S HAT: a dark grey-brown FELT HAT with a slightly darker band, like the hats "
     "on the people reference sheet, seen from the front and a little from above, with a "
     "thin lighter line along the edge of the brim so that it also shows on black hair"),
    ("cats_hat", "hat", "cats",
     "the CATS' HAT: the same kind of dark grey-brown FELT HAT with a dark RED band, like the "
     "hats on the cats reference sheet, seen from the front and a little from above, with a "
     "thin lighter line along the edge of the brim so that it also shows on black fur"),
    ("christmas_scarf", "scarf", "christmas",
     "the CHRISTMAS SCARF: a knitted scarf in PINE GREEN AND CREAM STRIPES with a dark "
     "outline (green and cream, NOT red: it must show on Santa's red suit, on the red elf, "
     "on the dark penguin and on the pale snowman alike)"),
    ("people_glasses", "glasses", "people",
     "the PEOPLE'S GLASSES: round glasses with a thick DARK CHARCOAL frame, like the glasses "
     "on the people reference sheet, and a thin CREAM line along the OUTSIDE of the frame, "
     "so that they show on pale skin and on dark-brown skin alike"),
    ("cats_glasses", "glasses", "cats",
     "the CATS' GLASSES: large round glasses with a thick DARK BROWN-BLACK frame, like the "
     "glasses on the cats reference sheet, and a thin CREAM line along the OUTSIDE of the "
     "frame, so that they show on cream fur and on black fur alike"),
    ("christmas_glasses", "glasses", "christmas",
     "the CHRISTMAS GLASSES: round glasses with a thick DARK NAVY frame and a thin CREAM "
     "line along the OUTSIDE of the frame, so that they show on the pale snowman and on "
     "the dark penguin alike"),
]
OVERLAY_COLS, OVERLAY_ROWS = 3, 2

# The pieces as files (the evening of 2026-12-01). The owner asked for more
# variety ("a grid with more varied hats, glasses and scarves, it's good how
# it's generated but i would like even more variety"), so a piece is one of
# a numbered series, hat_01, glasses_01, scarf_01 and so on, and the game
# gives a character who wears a hat one of the hats, by the character's
# letter: a hat is a hat whatever its style. Every piece fits every head of
# all three tellings; there is no people's hat and cats' hat any more.
#
# The six pieces of the first sheet are the first of each series. They are
# also saved under the names of that morning's design, so that code written
# for it finds them.
OVERLAY_FIRST_NAMES = {
    "people_hat": "hat_01", "cats_hat": "hat_02", "christmas_scarf": "scarf_01",
    "people_glasses": "glasses_01", "cats_glasses": "glasses_02",
    "christmas_glasses": "glasses_03",
}

# More hats: (how wide the cutter makes it, as a fraction of the tile; what
# to draw). The widths differ because a woolly hat is as wide as a head and
# a sun hat much wider. All sit on the same line.
MORE_HATS = [
    (0.56, "a FLAT CAP of grey-green tweed with a short stiff peak at the front"),
    (0.76, "a STRAW SUN HAT, pale golden straw with a wide round brim and a sky-blue ribbon"),
    (0.60, "a BOWLER HAT, glossy dark charcoal, a round dome and a short curled brim, with "
           "a lighter line along the brim"),
    (0.50, "a WOOLLY BOBBLE HAT, knitted, bright red with a cream turned-up rim and a cream "
           "bobble on top"),
    (0.58, "a BERET, soft and flat, deep burgundy, worn tilted to one side, with a little "
           "stalk on top"),
    (0.78, "a COWBOY HAT, tan leather colour, the brim curled up at both sides and a dent "
           "along the crown, with a dark band"),
    (0.56, "a TOP HAT, tall and straight, dark plum with a gold band and a lighter line "
           "along the brim; NOT TALLER than the other hats: a short top hat"),
    (0.58, "a BASEBALL CAP, bright blue with a cream front panel and its peak pointing "
           "forward and down at the viewer"),
]

# More glasses: what to draw. Clear lenses only: the eyes tell the faces
# apart, so they must stay visible (owner, 2026-12-01).
MORE_GLASSES = [
    "SQUARE glasses with a thick dark-green frame",
    "CAT-EYE glasses: the frame swept up to a point at each outer top corner, bright purple",
    "small OVAL glasses with a thin gold frame",
    "big ROUND glasses with a very thick black frame",
    "ROUND glasses with a bright red frame",
    "AVIATOR-SHAPED glasses: two teardrop lens rings and a double bridge, in a steel-blue "
    "metal frame",
]

# More scarves: what to draw. The first, scarf_01, is pine green and cream.
MORE_SCARVES = [
    "RED AND WHITE-CREAM STRIPES",
    "BLUE with pale DOTS",
    "plain YELLOW, chunky knitted, with the knit showing",
    "PURPLE with a lilac ZIGZAG",
    "ORANGE CHECK: orange with darker orange and cream lines crossing",
    "TEAL AND GREY STRIPES",
]


def _overlay_sheets():
    t = HEAD_TEMPLATE
    first = [(OVERLAY_FIRST_NAMES[name], kind,
              t["hat_w"] if kind == "hat" else t["scarf_w"] if kind == "scarf"
              else t["glasses_w"], look)
             for name, kind, _, look in OVERLAYS]
    hats = [(f"hat_{i:02}", "hat", width, look)
            for i, (width, look) in enumerate(MORE_HATS, start=3)]
    glasses = [(f"glasses_{i:02}", "glasses", t["glasses_w"], look)
               for i, look in enumerate(MORE_GLASSES, start=4)]
    scarves = [(f"scarf_{i:02}", "scarf", t["scarf_w"], look)
               for i, look in enumerate(MORE_SCARVES, start=2)]
    worn_hats = [(f"hat_{i:02}", "hat", width, look)
                 for i, (width, look) in enumerate(WORN_HATS, start=3)]
    worn_scarves = [(f"scarf_{i:02}", "scarf", t["scarf_w"], look)
                    for i, look in enumerate(MORE_SCARVES, start=2)]
    return {
        "overlays": dict(cols=OVERLAY_COLS, rows=OVERLAY_ROWS, pieces=first),
        "overlays_2": dict(cols=4, rows=2, pieces=hats),
        "overlays_3": dict(cols=4, rows=3, pieces=glasses + scarves),
        # Drawn AS WORN on a mannequin head (2026-12-01, see MANNEQUIN). They
        # draw the hats of overlays_2 and the scarves of overlays_3 again,
        # under the same numbers, and are cut after them, so a piece of
        # these sheets replaces the one of the earlier sheet.
        "overlays_4": dict(cols=4, rows=2, pieces=worn_hats, worn=True,
                           replaces="overlays_2"),
        "overlays_5": dict(cols=3, rows=2, pieces=worn_scarves, worn=True,
                           replaces="overlays_3"),
    }


# The mannequin (owner, 2026-12-01, on the sheets overlays_2 and overlays_3
# as they came back: "I don't think these can be added on top of the
# character profile images. Perhaps we need to generate differently these
# scarves so that they can be attached on the bottom of the heads. Same goes
# for some of the hats. These should not appear empty like the christmas hat
# or the french carmine red bonnet."). A hat or a scarf drawn ALONE is drawn
# as an object lying on a table: the scarves came back as closed loops seen
# from above, the bobble hat and the beret showed their hollow inside. So a
# piece is now drawn AS WORN, on a plain mannequin head that has the size
# and the eye points of the head chart. The image tool then fits the piece
# to a head, and the cutter finds the mannequin by its colour, moves the
# cell so that the mannequin's two eye dots land on the chart's eye points
# (exactly as it moves a real head), and erases the mannequin: what is left
# is the piece, in the place where it sits on every head.
#
# The colour: the mannequin was first thought of as mid-grey, but the
# pieces use grey (the teal-and-grey scarf, the charcoal bowler, tweed),
# and the cutter must tell mannequin from piece by colour alone. So it is a
# flat LIME GREEN, a colour no hat and no scarf of the game has; the prompts
# forbid green on these sheets, and the flat cap, grey-green on overlays_2,
# is grey-brown here. The cutter's test is `is_mannequin` in cut_sheets.py.
MANNEQUIN = dict(colour="#7FD858", name="LIME GREEN", eye="#1E1E1E")

# The hats again, as worn: the same eight kinds in the same order as
# MORE_HATS (so the numbers hat_03 to hat_10 keep their kind), each said the
# way it sits on a head. The width is not used for a piece cut from a
# mannequin (it keeps the size it was drawn at on the head).
WORN_HATS = [
    (0.56, "a FLAT CAP of grey-brown tweed, pulled down on the head, its short stiff peak "
           "pointing forward over the forehead"),
    (0.76, "a STRAW SUN HAT, pale golden straw, with a wide round brim that stands out "
           "level on both sides of the head and a sky-blue ribbon round the crown"),
    (0.60, "a BOWLER HAT, glossy dark charcoal, a round dome and a short curled brim, with "
           "a lighter line along the brim"),
    (0.50, "a WOOLLY BOBBLE HAT, knitted, bright red, with a cream turned-up rim lying "
           "flat against the forehead as a plain band and a cream bobble on top"),
    (0.58, "a BERET, soft and flat, deep burgundy, lying on the head like a flat cushion "
           "and drooping a little to one side, with a little stalk on top; its lower edge "
           "is a thin band across the forehead"),
    (0.78, "a COWBOY HAT, tan leather colour, the brim curled up at both sides of the "
           "head and a dent along the crown, with a dark band"),
    (0.56, "a SHORT TOP HAT, straight-sided, dark plum with a gold band and a lighter line "
           "along the brim; NOT taller than the other hats"),
    (0.58, "a BASEBALL CAP, bright blue with a cream front panel, its peak pointing "
           "forward: seen from the front the peak is a short flat curved strip across the "
           "forehead"),
]

# Pieces that came back and are NOT cut into assets/art/overlays/, with the
# reason (2026-12-01; the owner's words are above MANNEQUIN). The game picks
# among the files that exist, so a piece that looks wrong on a head must not
# be there. (sheet, file name) -> why. Each is asked for again on overlays_4
# or overlays_5 under the same number.
OVERLAY_UNUSABLE = {
    ("overlays_2", "hat_06"): "the bobble hat shows the hollow inside of its rim, so on a "
                              "head it looks empty",
    ("overlays_2", "hat_07"): "the beret shows its underside and opening, so on a head it "
                              "looks empty",
    # These five failed the registration check of the cutter (docs/Art.md
    # 12.8): drawn from above they are tall for their width, and a hat must
    # fit between the top of the tile and the hat line, so they come out
    # narrower than the skull (0.58 of the tile) by more than the 5% allowed.
    # Measured widths: 0.52, 0.51, 0.51, 0.43, 0.37. Listed here so that the
    # cutter does not fail on them at every run.
    **{("overlays_2", f"hat_{i:02}"): f"the {what}, fitted under the hat line, is only "
       f"{wide} of the tile wide, narrower than the skull (0.58) by more than 5%: a hat too "
       "small for the head"
       for i, what, wide in ((3, "flat cap", "0.52"), (5, "bowler", "0.51"),
                             (8, "cowboy hat", "0.51"), (9, "top hat", "0.43"),
                             (10, "baseball cap", "0.37"))},
    **{("overlays_3", f"scarf_{i:02}"): "a closed loop seen from above, with the hole for "
       "the neck showing: laid on a head it is a ring in front of the chin, not a scarf "
       "tied under it" for i in range(2, 8)},
}


# sheet -> its grid and its pieces (file name, kind, width, what to draw).
# The cutter reads this.
OVERLAY_SHEETS = _overlay_sheets()


def read_names():
    """The (her, his) name pairs the generator gives suspects, in order."""
    text = SCENE_DART.read_text(encoding="utf-8")
    block = re.search(r"_names\s*=\s*<[^>]*>\[(.*?)\];", text, flags=re.S)
    pairs = re.findall(r"\('(\w+)',\s*'(\w+)'\)", block.group(1)) if block else []
    if not pairs:
        sys.exit(f"{SCENE_DART}: no `_names` found - has the format changed?")
    return pairs


def read_victims():
    """The (her, his) name pairs the generator gives the one who is found."""
    text = SCENE_DART.read_text(encoding="utf-8")
    # `_silentNames` since the ruby round (2026-12-02); `_victims` before.
    block = re.search(r"_(?:victims|silentNames)\s*=\s*<[^>]*>\[(.*?)\];", text, flags=re.S)
    pairs = re.findall(r"\('(\w+)',\s*'(\w+)'\)", block.group(1)) if block else []
    if not pairs:
        sys.exit(f"{SCENE_DART}: no `_victims` found - has the format changed?")
    return pairs


def check_heads():
    """The head sheets hold the characters the game has, by name, and the
    chart agrees with itself."""
    cast = [n for n, _ in CHRISTMAS_CAST]
    if [n for n, _ in HEADS_CHRISTMAS] != cast:
        sys.exit(f"HEADS_CHRISTMAS must list the cast in the order of CHRISTMAS_CAST: {cast}")
    if [n for n, _ in HEADS_CHRISTMAS_BARE][:len(cast)] != cast:
        sys.exit(f"HEADS_CHRISTMAS_BARE must start with the cast of CHRISTMAS_CAST: {cast}")
    victims = [name for pair in read_victims() for name in pair]
    if [row[0] for row in HEADS_VICTIMS] != victims:
        sys.exit(f"HEADS_VICTIMS must list the names of `_victims` in gen_scene.dart, her "
                 f"then him, pair by pair: {victims}")
    if [name for name, _ in HEADS_MICE] != [v.lower() for v in victims]:
        sys.exit("HEADS_MICE must have one mouse per victim name, in the same order")
    # Every name the generator can give must have a head, in the generator's
    # order (the order is the order of the cells). A head for a name the
    # generator does not use yet is allowed: a drawing too many harms nobody.
    pairs = read_names()
    for table, column, what in ((HEADS_WOMEN, 0, "HEADS_WOMEN"), (HEADS_MEN, 1, "HEADS_MEN")):
        ours = [row[0] for row in table]
        theirs = [pair[column] for pair in pairs]
        if ours[:len(theirs)] != theirs:
            missing = [n for n in theirs if n not in ours]
            sys.exit(f"{what} must start with the names of `_names` in gen_scene.dart, in "
                     f"that order: {theirs}"
                     + (f" (no head for {missing})" if missing else ""))
        if len(set(ours)) != len(ours):
            sys.exit(f"{what} names somebody twice")
    if len(HEADS_SHE_CATS) != 12 or len(HEADS_TOM_CATS) != 12:
        sys.exit("the game picks a cat by a number from 1 to 12: twelve of each are needed")
    files = {}
    for sheet, s in HEAD_SHEETS.items():
        if len(s["heads"]) > s["cols"] * s["rows"]:
            sys.exit(f"{sheet}: {len(s['heads'])} heads do not fit its cells")
        for cell in s["heads"]:
            if cell is None:
                continue
            key = (s["folder"], cell[0])
            if key in files and s.get("replaces") != files[key]:
                sys.exit(f"{sheet} and {files[key]} both draw {key[0]}/{key[1]}.png")
            files[key] = sheet
    if len(OVERLAYS) != OVERLAY_COLS * OVERLAY_ROWS:
        sys.exit("OVERLAYS must fill its sheet")
    t = HEAD_TEMPLATE
    wrong = []
    if abs(t["glasses_w"] - (2 * t["eye_dx"] + t["lens_d"])) > 0.001:
        wrong.append("the glasses are not two lenses centred on the eyes")
    if t["lens_d"] > 2 * t["eye_dx"]:
        wrong.append("the lenses overlap")
    if not SKULL_TOP - 0.05 <= t["hat_brim_y"] <= t["eye_y"] - t["lens_d"] / 2 - 0.05:
        wrong.append("the brim must lie on the top of the skull, clear of the glasses")
    if not t["scarf_top"] < CHIN < t["scarf_bottom"]:
        wrong.append("the scarf must lie across the chin line")
    if t["eye_y"] + t["lens_d"] / 2 > t["scarf_top"] - 0.05:
        wrong.append("the glasses and the scarf are too close")
    if not SKULL_TOP - t["top"] >= 0.15:
        wrong.append("there is no room above the skull for a hat")
    if max(t["hat_w"], t["scarf_w"], t["glasses_w"]) > 1 - 2 * t["side"]:
        wrong.append("a piece is wider than the room a head has")
    if wrong:
        sys.exit("HEAD_TEMPLATE disagrees with itself:\n  " + "\n  ".join(wrong))


NUMBER_WORDS = {4: "four", 6: "six", 7: "seven", 8: "eight", 9: "nine", 10: "ten",
                11: "eleven", 12: "twelve"}

# What the sheets that came back on 2026-12-01 look like, said to the image
# tool so that a later sheet matches them (the owner: "it's good how it's
# generated"). Measured on those sheets: docs/Art.md 12.4.
AS_DELIVERED = (
    "MATCH THE HEADS ALREADY MADE. Attach the sheets of heads already made as references "
    "(`heads_women_1`, `heads_women_2`, `heads_men_1`, `heads_men_2`, and for cats "
    "`heads_cats_1` and `heads_cats_2`). The new heads must look as if they came from the "
    "same sheets: the same chunky pixels (a head is about 45 pixels wide before it is "
    "enlarged), the same dark outline, the same flat shading with one darker tone, the "
    "same big simple face, and the SAME SIZE: a head fills about two thirds of its cell.")


def heads_prompt(sheet):
    s = HEAD_SHEETS[sheet]
    cols, rows, group, source = s["cols"], s["rows"], s["group"], s["source"]
    # The lilac victim and the first mouse were asked for on the first
    # sheets and are cut from them, but are no longer asked for: victims
    # are ordinary people and mice with a name (the evening of 2026-12-01).
    heads = [None if h is None or h[0] == "victim" else h for h in s["heads"]]
    t = HEAD_TEMPLATE
    n = len([h for h in heads if h is not None])
    count = NUMBER_WORDS[n]
    people = group in ("women", "men", "victims")
    cats = group in ("she-cats", "tom-cats")
    wear = (
        "BARE HEADS. In the game a character may wear a HAT, GLASSES, a SCARF, any two of "
        "them or all three, and which of them changes from puzzle to puzzle. None of that "
        "is drawn here: the game has many hats, glasses and scarves as separate pieces and "
        "lays them on these heads. So NO head has a hat, a cap, a hood, a headband, "
        "glasses, a scarf, a bow, a collar with a bell, or anything else on top of the "
        "head, over the eyes or round the neck. A hat will hide everything above the "
        "forehead, glasses lie on the eyes and a scarf covers the neck")
    if people:
        if group == "victims":
            title = f"the HEADS of {count} MORE PEOPLE"
            who_they_are = (
                f"this sheet holds {count} more people, four women and four men, who "
                "appear in the puzzles under their own names. They are ordinary people "
                "exactly like the others: awake, eyes open, friendly. Nothing marks them "
                "out")
        else:
            title = f"the HEADS of {count} {group.upper()}"
            who_they_are = f"this sheet holds {count} of the {group}"
        who = "person"
        intro = (
            "Every person of the game has a NAME, and each name has its OWN head, always "
            "the same one: the player tells Anna from Bea by her head alone, and no two "
            "people in a puzzle look alike. The game has 26 women and 26 men, on five "
            f"sheets of heads; {who_they_are}.\n\n"
            f"Attach the `{source}` sheet already in the game for the pixel style. "
            f"{AS_DELIVERED} And every head on this sheet must differ clearly from every "
            "head on those sheets.\n\n")
        looks = (
            "EVERY HEAD IS A DIFFERENT PERSON. They differ in SKIN TONE (four tones: pale, "
            "light tan, medium brown, dark brown), in HAIR COLOUR, in HAIR SHAPE, in age, in "
            "small marks (freckles, earrings, a moustache) and in the colour of the COLLAR. "
            "Draw each exactly as listed, and make the differences BIG: at 40 pixels a head "
            "is told by the outline of its hair and by two or three flat colours.\n\n"
            "WOMAN OR MAN MUST SHOW AT A GLANCE, because the clues count women and men. The "
            "rule on all sheets: a WOMAN's hair falls at least to her jaw, or she wears "
            "earrings (or both); a MAN's ears are free, his hair never comes below his ears, "
            "and he never wears earrings.\n\n"
            f"{wear}, so a head must STILL be told from the others by its skin, by the "
            "hair at its sides and by its marks.\n\n"
            "FACES: two dark dot eyes, a tiny simple mouth, at most a one-pixel nose; "
            "friendly and calm, EYES OPEN. A moustache or a short beard stays INSIDE the "
            "face and does not change the shape of the head. No large beards.\n\n"
            "THE COLLAR is the only thing below the chin: a small sliver of shirt collar in "
            f"the colour listed, between y = {u(CHIN)} and y = {u(t['bottom'])}, at most 40 "
            "units wide, centred. No neck longer than that, no shoulders.")
        tell = "Every head must be told from every other at that size, and women from men."
        ears = ""
        ends = " (with the collar sliver)"
        last = ("- No hat, no glasses, no scarf. Every woman has hair to the jaw or earrings; "
                "every man's ears are free and he has no earrings.\n")
    elif cats or group == "mice":
        she = group == "she-cats"
        if group == "mice":
            title = f"the HEADS of {count} MICE"
            who = "mouse"
            intro = (
                "The game has a second, gentler telling of every puzzle, with no crime in "
                "it: the characters are cats, and in each puzzle one MOUSE is hidden "
                "somewhere on the map; the puzzle is to find which cat found it. The mouse "
                "has a name, and each name has its own head. This sheet holds the "
                f"{count} mice.\n\n"
                f"Attach the `{source}` sheet already in the game for the pixel style, and "
                "`heads_cats_2`, which shows one mouse in its bottom row: these mice are "
                f"drawn like that one, in the same style and at the same size. {AS_DELIVERED} "
                "Every mouse must differ clearly from that one and from the others here.\n\n")
            looks = (
                "EVERY HEAD IS A DIFFERENT MOUSE. They differ in FUR COLOUR (from white "
                "through sandy and brown to dark grey), in the size and shape of the EARS, "
                "in build (one chubby, one slim) and in small marks. Draw each exactly as "
                "listed, and make the differences BIG. Each is CLEARLY A MOUSE, never a "
                "small cat: big round ears at the sides of the head, a pointed little "
                "muzzle, two dark bead eyes, a small pink nose, short whiskers. All are "
                "awake, EYES OPEN, friendly.\n\n"
                f"{wear}.")
            ears = (" A mouse's two round ears sit at the SIDES of the top of the head and "
                    "may spread to the limits above; the top of the head between them is "
                    "free, so that a hat can sit there.")
            last = "- No hat, no glasses, no scarf, nothing at the neck. Eight different mice.\n"
        else:
            title = f"the HEADS of {count} {group.upper()}"
            who = "cat"
            intro = (
                "The game has a second, gentler telling of every puzzle, with no crime in "
                "it: the characters are cats and the puzzle is to find which cat found a "
                "hidden mouse. Each cat of a puzzle has its OWN head, so that no two cats "
                "in a puzzle look alike. The game has twelve she-cats and twelve tom-cats, "
                f"on two sheets of heads; this sheet holds the {count} {group}.\n\n"
                f"Attach the `{source}` sheet already in the game for the pixel style, and "
                "the two sheets of cat heads already made, `heads_cats_1` and "
                "`heads_cats_2`. THIS SHEET REPLACES "
                + ("`heads_cats_1`" if she else "the twelve cats of `heads_cats_2`")
                + ": draw THE SAME twelve cats again, each recognisably the cat in the same "
                "cell of that sheet (the same fur, pattern, ears and eye colour, the same "
                "size and place), with the two changes described below.\n\n")
            looks = (
                "EVERY HEAD IS A DIFFERENT CAT. They differ in FUR COLOUR and PATTERN, in the "
                "shape of the EARS and in EYE COLOUR. Draw each exactly as listed, and make "
                "the differences BIG: at 40 pixels a head is told by two or three flat "
                "colours. Flat fur, big simple patches and stripes, no fine hair texture, no "
                "whisker clutter.\n\n"
                "CHANGE 1 - NOTHING AT THE NECK. "
                + ("On the earlier sheet every she-cat wears a pink bow. The bows GO: a cat "
                   "may wear a scarf in the game, and the scarf lies where the bow was. "
                   if she else
                   "As on the earlier sheet, no tom-cat wears anything. ")
                + "NO bow, NO collar, NO bell, NO ribbon on any cat: the drawing ends at "
                "the chin and the cheek fur.\n\n"
                "CHANGE 2 - SHE-CATS AND TOM-CATS BY THEIR FACES. Nothing a cat wears says "
                "whether it is a she-cat or a tom-cat any more, so the FACE says it, gently: "
                + ("these are SHE-CATS. Give every one a softer, rounder face, a slightly "
                   "smaller muzzle, LONG EYELASHES (two or three dark lashes at the outer "
                   "corner of each eye, clearly visible) and a small smile."
                   if she else
                   "these are TOM-CATS. Give every one broader, heavier cheeks, a wider "
                   "muzzle, a heavier brow line above the eyes, whiskers set wide, NO "
                   "eyelashes, and a calm closed mouth; one or two may have a scuffed or "
                   "notched ear where the list says so.")
                + " It need not be certain at a glance; it is a leaning, not a label.\n\n"
                f"{wear}, so a head must STILL be told from the others by the fur of its "
                "cheeks, muzzle and forehead.")
            ears = (
                " A cat's two ears stand on the top of the head, do not rise above "
                f"y = {u(t['top'] + 0.04)}, and leave the middle of the top of the head free.")
            last = ("- No hat, no glasses, no scarf, NO BOW and no collar on any head.\n"
                    + ("- Every cat has eyelashes and a soft round face.\n" if she else
                       "- No cat has eyelashes; broad cheeks.\n"))
        tell = "Every head must be told from every other at that size."
        ends = ""
    else:
        title = f"the {count} HEADS of the Christmas cast, BARE"
        who = "character"
        intro = CHRISTMAS_NOTE + (
            "Eight of them are the SAME characters as on the `christmas_people` sheet "
            "already in the game and as on `heads_christmas`, the sheet of their heads made "
            "earlier - attach both as references. Each must stay recognisable as itself: "
            "the same face, colours and outline. But on those sheets most of them wear a "
            "hat, and this sheet draws all of them WITHOUT. Four more are new: four "
            f"REINDEER, who join the cast. {AS_DELIVERED}\n\n")
        looks = (
            "NO HATS, NO GLASSES AND NO SCARVES - ON ANYBODY. This is the reason for this "
            "sheet. " + wear + ". So Santa has NO red hat, the elves have NO pointed hats, "
            "the snowman has NO top hat and the nutcracker has NO tall hat, although the "
            "reference sheets show them. Each is known by what is left: its face, hair, "
            "beard, ears, nose or beak, and its colours, all drawn LARGE.\n\n"
            "THE REINDEER are friendly reindeer heads facing the viewer, drawn like the cat "
            "and mouse heads of the game: a soft muzzle, two dark eyes, two ears at the "
            "sides. Each has two SHORT ANTLERS, set WIDE, growing from the sides of the top "
            "of the skull and pointing up and outwards, small and simple (two or three "
            "prongs), so that a hat still fits between them. The four differ clearly in "
            "coat and nose as listed. NO reindeer has a red nose and none glows: brown, "
            "black or pink noses only. No harness, no bells, no collar.")
        tell = ("The twelve must tell apart by SHAPE and COLOUR at that size, and each of "
                "the first eight must still be known as itself without its hat.")
        ears = (" Santa's beard is part of his face and is kept SHORT and round: it ends "
                f"at y = {u(t['bottom'])}. Antlers and elf ears stay inside the limits "
                "above.")
        ends = ""
        last = ("- No hat, no glasses, no scarf and nothing at the neck on any head.\n"
                "- Four reindeer with short wide-set antlers, no red nose.\n")
    ring = (
        f"On the map each {who} is shown small, as a HEAD on a pale cream disc inside a "
        "round DARK ring. The game draws the disc and the ring itself; these drawings are "
        "what goes inside. So a head must read on its own against a pale background: give "
        "it a dark outline all the way round, and no coloured outline, glow or halo.\n\n")
    items = [None if h is None else h[1] for h in heads]
    items += [None] * (cols * rows - len(items))
    return (
        head(title)
        + "WHAT THESE ARE FOR\n\n" + ring + intro
        + f"{looks}\n\n"
        "HEAD ONLY. Draw the head and the face, with its hair and ears. NO body, NO "
        f"shoulders, NO pedestal, NO pawn base: the drawing ends under the chin{ends}.\n\n"
        "NOTHING ELSE. NO letter, NO name, NO number, NO disc, NO ring, NO circle, NO frame, "
        "NO badge, NO guide lines, NO chart marks and NO background behind a head.\n\n"
        "SHOWN AT 40 PIXELS. In the game a head is about 40 pixels across, so use big simple "
        f"shapes and very few details. {tell} These are board-game pieces, not portraits: no "
        "detailed faces.\n\n"
        f"{head_chart_text(ears)}\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(The names and numbers only say which head goes in which cell. Write NOTHING on "
        "the image.)\n\n"
        f"{cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- The cells are all of ONE size, and each head sits in its cell exactly "
        "where the head chart says. NOTHING touches a grid line.\n"
        "- ALL HEADS ARE DRAWN AT THE SAME SCALE: the face is the same size in every "
        "cell.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, no pure white "
        "inside a head.\n"
        "- Heads only: no body, no base. Facing the viewer, upright.\n"
        f"- In every cell: the eyes are at ({u(0.5 - t['eye_dx'])}, {u(t['eye_y'])}) and "
        f"({u(0.5 + t['eye_dx'])}, {u(t['eye_y'])}), {u(2 * t['eye_dx'])} units apart; the "
        f"chin is at y = {u(CHIN)}; nothing is below y = {u(t['bottom'])}.\n"
        + last
        + "- No letters, no names, no numbers, no discs, no rings, no guide lines.\n"
        "- No two heads on the sheet could be mistaken for each other at 40 pixels.\n"
    )


def more_overlays_prompt(sheet):
    """Sheets of more hats, glasses and scarves (the evening of 2026-12-01).

    The first sheet asked for each piece at its place on the head chart and
    came back with every piece drawn large in the middle of its cell, which
    is easier to draw and loses nothing, because the cutter lays a piece on
    the chart itself (cut_sheets.py, cut_overlays). So these sheets ask for
    exactly that: one piece, large, alone, in the style of the first."""
    s = OVERLAY_SHEETS[sheet]
    cols, rows = s["cols"], s["rows"]
    kinds = [kind for _, kind, _, _ in s["pieces"]]
    hats, glasses, scarves = (kinds.count(k) for k in ("hat", "glasses", "scarf"))
    parts = []
    if hats:
        parts.append(f"{NUMBER_WORDS[hats]} hats")
    if glasses:
        parts.append(f"{NUMBER_WORDS[glasses]} pairs of glasses")
    if scarves:
        parts.append(f"{NUMBER_WORDS[scarves]} scarves")
    what = " and ".join(parts)
    rules = []
    if hats:
        rules.append(
            "HATS. Each is seen from the FRONT and a little from above, like the two felt "
            "hats on the reference sheet, level and not tilted, with its opening towards "
            "the bottom: the lowest edge of the drawing is the edge that sits on the "
            "forehead. Every one must be read at once as A HAT, and as a different hat from "
            "the others, when it is 25 pixels wide: a clear silhouette and one or two "
            "strong colours. Each is SOLID, with no hole in it. None is taller than it is "
            "wide. A lighter line along the brim or rim, so that it shows on black hair.")
    if glasses:
        rules.append(
            "GLASSES. Each pair is seen from the front, level: TWO LENS RINGS joined by a "
            "short bridge, and a tiny stub at each outer side, no long side arms. EVERY "
            "LENS RING IS CLOSED ALL THE WAY ROUND - no half-rims, no gaps - and INSIDE "
            "each lens there is NOTHING: plain empty background, no glass colour, no tint, "
            "no shine, no eyes. These are clear reading glasses, NEVER sunglasses: the "
            "eyes of the face behind must show through. The frames are thick enough to "
            "show at 20 pixels wide. The two lenses of all pairs are about the same "
            "distance apart as on the reference sheet.")
    if scarves:
        rules.append(
            "SCARVES. Each has EXACTLY the shape and size of the green scarf on the "
            "reference sheet: a knitted band that curves gently down in the middle like a "
            "smile, as it lies round a neck seen from the front, with a knot at the right "
            "and ONE short fringed end hanging from the knot. Only the colours and the "
            "pattern change, as listed. A dark outline.")
    items = [look for _, _, _, look in s["pieces"]]
    if scarves:
        items = [f"a SCARF in {look}" if kind == "scarf" else look
                 for (_, kind, _, look) in s["pieces"]]
    items += [None] * (cols * rows - len(items))
    return (
        head(f"SEPARATE PIECES TO WEAR: {what},")
        + "WHAT THESE ARE FOR\n\n"
        "On the map each character is shown small, as a HEAD inside a round ring. The heads "
        "are drawn bare. Whether a character wears a hat, glasses or a scarf changes from "
        "puzzle to puzzle, so those are drawn as SEPARATE PIECES, each ALONE in its own "
        "cell, and the game lays a piece on top of a head. The first six pieces exist "
        "already; these are MORE of the same, for variety: a character who wears a hat is "
        "given one of the hats.\n\n"
        "ONE PIECE FITS EVERY HEAD: people, cats, mice, and the Christmas cast (Santa, an "
        "elf, a snowman, a gingerbread man, a penguin, a nutcracker, a reindeer). So a "
        "piece is drawn for no head in particular: plain, symmetrical, with nothing that "
        "belongs to one kind of head (no ear holes, no hair, no strap).\n\n"
        "MATCH THE FIRST SHEET. Attach `overlays`, the sheet of the first six pieces (two "
        "felt hats, a green striped scarf, three round pairs of glasses), as the reference "
        "for STYLE AND SIZE: the same chunky pixels, the same dark outline, the same flat "
        "shading, and each piece drawn as LARGE in its cell as the pieces there. Attach a "
        "sheet of heads too (`heads_women_1`), to see what the pieces are laid on.\n\n"
        "A PIECE ALONE. Each cell holds ONE piece, large and centred, and NOTHING else: NO "
        "head, NO face, NO eyes, NO hair, NO ears, NO body, NO shadow, NO guide lines.\n\n"
        + "\n\n".join(rules) + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, cols)}\n\n"
        "COLOURS\n\n"
        "- Every piece is strongly coloured with a dark 1-2 pixel outline, because it is "
        "shown about 15-25 pixels wide on top of a head and must be seen at once: on a pale "
        "face and a dark-brown face, black hair and blonde hair, cream, ginger, grey and "
        "black fur, a pale-blue snowman, a brown biscuit and a blue-black penguin.\n"
        "- NO PURE WHITE anywhere in a piece: the lightest colour allowed is a warm cream.\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- The cells are all of ONE size. Each piece is centred in its cell and "
        "fills about three quarters of its width. NOTHING touches a grid line.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background.\n"
        "- One piece per cell and nothing else: no head, no face, no eyes.\n"
        + ("- Every hat is solid, level, seen from the front, and clearly a different hat.\n"
           if hats else "")
        + ("- Every pair of glasses has two closed lens rings with NOTHING inside them; no "
           "sunglasses.\n" if glasses else "")
        + ("- Every scarf has the shape of the green one on the reference sheet.\n"
           if scarves else "")
        + "- No letters, no numbers.\n"
    )


def worn_overlays_prompt(sheet):
    """Hats or scarves drawn AS WORN on a mannequin head (2026-12-01; the
    reason is above MANNEQUIN). Every cell holds the same mannequin at the
    head chart, and one piece on it."""
    s = OVERLAY_SHEETS[sheet]
    cols, rows = s["cols"], s["rows"]
    t = HEAD_TEMPLATE
    m = MANNEQUIN
    hats = s["pieces"][0][1] == "hat"
    n = len(s["pieces"])
    count = NUMBER_WORDS[n]
    left, right = u(0.5 - t["eye_dx"]), u(0.5 + t["eye_dx"])
    green = f"{m['name']} ({m['colour']})"
    if hats:
        title = f"{count} HATS, each drawn AS WORN on a plain mannequin head,"
        failed = (
            "A first sheet drew each hat alone, as an object lying on a table, seen a little "
            "from above. That failed: the woolly hat and the beret showed their hollow "
            "inside and looked EMPTY, and none of the hats sat on a head. So this sheet "
            "draws every hat ON A HEAD.")
        rule = (
            "THE HAT, AS WORN. Each hat is seen STRAIGHT FROM THE FRONT, at eye level, "
            "sitting on the mannequin's skull, pulled down as a person wears it:\n"
            "- The hat COVERS the top of the head. Its LOWER EDGE runs across the forehead "
            f"at about y = {u(t['hat_brim_y'] + t['hat_brim_h'] / 2)} (a little above the "
            "eyes, never over them) and follows the curve of the head.\n"
            "- NOTHING OF ITS INSIDE IS VISIBLE: no opening, no hollow, no underside, no "
            "lining, no dark ellipse under the rim. The viewer is level with the hat, not "
            "above it and not below it. A hat that shows its inside is wrong.\n"
            f"- The FACE STAYS FREE below the hat: from y = {u(t['eye_y'] - 0.10)} down the "
            "mannequin is bare, with both eye dots fully visible.\n"
            f"- The hat is at least as wide as the head ({u(t['face_d'])} units) and at most "
            "80 units wide, centred on x = 50, level, not tilted, and its top is not above "
            f"y = {u(t['top'])}: a tall hat is drawn SHORT, never by shrinking the head.\n"
            "- A lighter line along the brim or rim, so that the hat also shows on black "
            "hair. Each hat must be read at once as a different hat from the others when it "
            "is 25 pixels wide: a clear silhouette and one or two strong colours.")
        free = "the forehead, the eyes and everything below them"
        check = ("- Every hat sits ON the head, seen from the front; no hat shows its "
                 "inside or its opening.\n"
                 "- Both eye dots are visible under every hat.\n")
        refs = "`overlays` (two felt hats; match their pixel style, NOT their view)"
    else:
        title = f"{count} SCARVES, each drawn AS WORN on a plain mannequin head,"
        failed = (
            "A first sheet drew each scarf alone, as an object. That failed: every scarf "
            "came back as a CLOSED LOOP seen from above, a ring with a hole where the neck "
            "would be. Laid on a head, such a ring floats in front of the chin. So this "
            "sheet draws every scarf ON A HEAD, and only the part of it that is seen from "
            "the front.")
        rule = (
            "THE SCARF, AS WORN - ONLY ITS FRONT. Each scarf is seen STRAIGHT FROM THE "
            "FRONT, at eye level, tied under the mannequin's chin:\n"
            "- A thick soft BAND comes out from BEHIND THE JAW on the left and on the "
            f"right (at about y = {u(t['scarf_top'])}), runs down and inwards, and CROSSES "
            f"UNDER THE CHIN (the chin is at y = {u(CHIN)}), where it is tied in a knot a "
            "little to one side.\n"
            "- From the knot ONE short fringed END hangs straight down, to about "
            f"y = {u(t['scarf_bottom'] - 0.03)}. Nothing is drawn below y = "
            f"{u(t['scarf_bottom'])}.\n"
            f"- NOTHING OF THE SCARF IS ABOVE y = {u(t['scarf_top'] - 0.04)}: it does not "
            "cover the mouth, the cheeks or the ears.\n"
            "- NO RING AND NO LOOP: the part of the scarf that goes round the BACK of the "
            "neck is hidden by the head and is NOT drawn. There is no hole in the scarf and "
            "no far side showing behind the head. Seen alone, the scarf is a shallow U or a "
            "smile-shaped band with a knot and a hanging end, like a bib, never a ring.\n"
            f"- The band is {u(t['scarf_w'] - 0.04)} to {u(t['scarf_w'] + 0.08)} units wide "
            "in all (a little narrower than the head), centred on x = 50, and hides the "
            "mannequin's neck completely.\n"
            "- All six have the SAME shape and size; only the colours and the pattern "
            "change, as listed. A dark outline, the knit or the pattern in big pixels.")
        free = "the whole face down to the chin"
        check = ("- Every scarf lies UNDER the chin as a band with a knot and one hanging "
                 "end; no scarf is a ring or shows a hole.\n"
                 "- No scarf reaches above the chin line; the eye dots and the whole face "
                 "are free.\n")
        refs = "`overlays` (a green striped scarf; match its pixel style)"
    items = [(f"a SCARF in {look}" if kind == "scarf" else look)
             + f", on the {m['name'].lower()} mannequin head"
             for _, kind, _, look in s["pieces"]]
    items += [None] * (cols * rows - len(items))
    return (
        head(title)
        + "WHAT THESE ARE FOR\n\n"
        "On the map each character is shown small, as a HEAD inside a round ring. The heads "
        "are drawn bare. Whether a character wears a hat, glasses or a scarf changes from "
        "puzzle to puzzle, so those are separate pieces that the game lays ON TOP of a "
        "head: people, cats, mice, Santa, a snowman, a reindeer. One piece must fit every "
        f"head.\n\n{failed}\n\n"
        "The head it is drawn on is a MANNEQUIN, a dummy: it is only there so that the "
        "piece is drawn at the right size, in the right place and as it is worn. "
        "Afterwards the mannequin is removed by its colour and only the piece is kept. So "
        "the mannequin must be exactly as described, the same in every cell, and the piece "
        "must be complete where it lies in front of the mannequin.\n\n"
        f"Attach {refs} and `heads_women_1` (heads of the game: the mannequin has the size "
        "and place of the faces there, and the same chunky pixels).\n\n"
        "THE MANNEQUIN - THE SAME IN EVERY CELL\n\n"
        f"{CHART}\n\n"
        f"- A plain, smooth, EGG-SHAPED head in ONE FLAT colour: {green}, like a "
        "green-screen dummy. No shading, no highlight, no texture, no outline in another "
        "colour (if it has an outline, it is a slightly darker green).\n"
        f"- It is {u(t['face_d'])} units wide and centred on x = {u(t['face_x'])}: the top "
        f"of its skull is at y = {u(SKULL_TOP)}, its chin at y = {u(CHIN)}, its sides at "
        f"x = {u(0.5 - t['face_d'] / 2)} and x = {u(0.5 + t['face_d'] / 2)}. Below the chin "
        f"a short green NECK, 20 units wide, runs down to y = {u(t['bottom'])}. No "
        "shoulders, no body.\n"
        f"- It has TWO EYE DOTS and nothing else: two small round near-black dots "
        f"({m['eye']}), each about 5 units across, at x = {left}, y = {u(t['eye_y'])} and at "
        f"x = {right}, y = {u(t['eye_y'])}. They are {u(2 * t['eye_dx'])} units apart. The "
        "dots are how the piece is measured afterwards, so they are in EXACTLY the same "
        "place in every cell and nothing ever covers them.\n"
        "- NO nose, NO mouth, NO ears, NO hair, NO eyebrows, NO cheeks. It faces the viewer "
        "straight on, upright, not tilted, not turned.\n"
        "- If the cells were laid on top of each other, all the mannequins and all the eye "
        "dots would cover each other exactly. The mannequin NEVER changes size or place to "
        "make room for a piece.\n\n"
        f"{rule}\n\n"
        f"NO GREEN IN A PIECE. The colour of the mannequin belongs to the mannequin alone: "
        f"no piece on this sheet uses {m['name'].lower()} or any other bright or yellowish "
        "green, anywhere, not even as a shade or a highlight. Everything that is that "
        "green is erased.\n\n"
        "NOTHING ELSE: no body, no shadow, no stand, no guide lines, no chart marks, and "
        f"nothing drawn on {free} of the mannequin.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, cols)}\n\n"
        "COLOURS\n\n"
        "- Every piece is strongly coloured with a dark 1-2 pixel outline all the way "
        "round, ALSO where it lies against the mannequin: it is shown about 15-25 pixels "
        "wide on top of a head and must be seen at once on a pale face and a dark-brown "
        "face, black hair and blonde hair, cream, ginger, grey and black fur.\n"
        "- NO PURE WHITE anywhere in a piece: the lightest colour allowed is a warm cream.\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- The cells are all of ONE size. The mannequin is at the same place and "
        "size in every cell, as the chart says. NOTHING touches a grid line.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background.\n"
        f"- In every cell the same flat {m['name'].lower()} egg-shaped mannequin with two "
        f"dark eye dots at ({left}, {u(t['eye_y'])}) and ({right}, {u(t['eye_y'])}), and "
        "one piece on it.\n"
        + check
        + f"- No {m['name'].lower()} and no other bright green inside any piece.\n"
        "- No letters, no numbers.\n"
    )


# ---------------------------------------------------------------------------
# Long and L-shaped objects (owner, 2026-12-01: more variety). Nine objects
# of two or three squares. They are not in the places yet, so the checks
# against the .dart files let these names pass (LONG_NAMES). The cutter reads
# LONG_BANDS, so the prompt and the cut cannot disagree.
#
# name -> (shape, a person can be on it, how it looks from straight above).
# Shapes: "line2" two squares in a line, "line3" three squares in a line,
# "corner" three squares of a 2 x 2 block, the top-right square empty.

LONG_LOOKS = {
    "long table": ("line2", False,
                   "a LONG DINING TABLE of dark brown wood, laid from end to end with plates, "
                   "a bowl of fruit and a candlestick, so that no part of its top is free"),
    "counter": ("line2", False,
                "a shop or kitchen COUNTER: a long dark wooden block with a grey stone top, a "
                "brass till at one end and jars, a set of scales and a bread board along the "
                "rest, so that no part of its top is free"),
    "bookcase": ("line2", False,
                 "a long BOOKCASE: a dark wooden frame packed from end to end with rows of "
                 "coloured books, drawn as it looks from above, tops of the books showing"),
    "hedge": ("line2", False,
              "a clipped garden HEDGE: a long, dense, DARK-GREEN block of leaves with straight "
              "sides and a few small red berries"),
    "long sofa": ("line3", True,
                  "a LONG THREE-SEAT SOFA in warm mustard yellow: a low backrest along its top "
                  "edge, an armrest at each end, and three equal flat square seat cushions in a "
                  "row, one per cell, each cushion plain and empty"),
    "long bench": ("line3", True,
                   "a LONG wooden BENCH with no back, of pale honey-coloured slats running "
                   "along its length, in three equal sections, one per cell, each plain and "
                   "empty"),
    "fence": ("line3", False,
              "a wooden PICKET FENCE of DARK brown wood, drawn as it would look laid flat: a "
              "tight row of pointed pickets on two long rails, with a square post at each end "
              "and at each third of its length"),
    "corner sofa": ("corner", True,
                    "an L-shaped CORNER SOFA in soft coral pink: a low backrest along its two "
                    "outer edges (the left side and the bottom) and three equal flat square "
                    "seat cushions, one in each of its three cells, each cushion plain and "
                    "empty"),
    "corner counter": ("corner", False,
                       "an L-shaped CORNER COUNTER: dark wood with a grey stone top, a sink in "
                       "the corner cell, and jars, pans and a chopping board on both arms, so "
                       "that no part of its top is free"),
}
LONG_NAMES = set(LONG_LOOKS)

# The sheet, band by band from the top: (height of the band in cells, the
# slots of the band from the left). Every slot of a band has the same width:
# the sheet is 6 cells wide, so three slots are 2 cells each and two slots
# are 3 cells each. None is a slot left empty.
LONG_BANDS = [
    (1, ["long table", "counter", "bookcase"]),
    (1, ["hedge", None, None]),
    (1, ["long sofa", "long bench"]),
    (1, ["fence", None]),
    (2, ["corner sofa", "corner counter", None]),
]
LONG_COLS = 6
LONG_ROWS = sum(h for h, _ in LONG_BANDS)


def check_long():
    placed = [n for _, slots in LONG_BANDS for n in slots if n is not None]
    if sorted(placed) != sorted(LONG_LOOKS):
        sys.exit("LONG_BANDS and LONG_LOOKS must hold the same objects")
    for height, slots in LONG_BANDS:
        for name in slots:
            if name is None:
                continue
            shape = LONG_LOOKS[name][0]
            want = {"line2": (1, 3), "line3": (1, 2), "corner": (2, 3)}[shape]
            if (height, len(slots)) != want:
                sys.exit(f"object {name!r} ({shape}) is in a band of the wrong shape")


# ---------------------------------------------------------------------------
# Objects of several squares: the catalogue, the plan, the sheets (owner,
# the evening of 2026-12-01).
#
# Three rulings of that evening, each in the owner's words:
#
# - "can you please ensure that each room type has several L-shaped, or
#   multiline objects that can be used?" So there is a CATALOGUE of such
#   objects (LONG_OBJECTS) and a PLAN (long_plan) that gives every area of
#   every place in the packs at least three of them. The plan is the art
#   side's proposal; lib/data/ is changed from it by whoever owns lib/. It
#   is written to output/prompts/long_objects_plan.json on every run.
# - "Please differentiate between horizontal and vertical." Until then an
#   object was drawn once, lying left to right, and the game turned the
#   picture a quarter turn. That looks wrong for anything not seen exactly
#   from above (a counter with a front, a bookcase), and most of what came
#   back on objects_long is seen from the front. So every line object has a
#   horizontal drawing AND a vertical one, and a corner object one drawing
#   for each of its four ways round. The game turns nothing.
# - "We can have two variants for each object type, for variety."
#
# Files, all in assets/art/wide/ (<name> with its spaces as underscores):
#   <name>_h1.png, <name>_h2.png   lying across: N x 128 wide, 128 tall
#   <name>_v1.png, <name>_v2.png   standing: 128 wide, N x 128 tall
#   <name>_ne1.png, _nw1, _se1, _sw1, _ne2 ...   corner pieces, 256 x 256;
#       the two letters name the EMPTY quarter (ne = top right)
#   <name>.png                     as before: the first drawing (h1 or ne1)
#
# name -> (shape, a person can be on it, landmark, what it is, variant 1,
# variant 2). Shapes: "two" and "three" squares in a line, "ell" three
# squares round a corner. A landmark stands at most once in an area
# (`landmarks` in lib/data/settings.dart). One name has one shape and is
# either to be on or blocking, everywhere. The first eighteen exist in
# lib/data/ and have their first drawing; variant 1 is that drawing.

LONG_OBJECTS = {
    "bed": ("two", True, False,
            "a single BED seen from straight above: a wooden frame, a cream pillow at the "
            "head end and a quilt over the rest, the quilt flat and plain",
            "a blue quilt and a mid-brown frame", "a red-and-cream checked blanket and a "
            "dark frame"),
    "car": ("two", True, True,
            "a small rounded CAR seen from straight above: bonnet, windscreen, a flat "
            "plain roof, boot",
            "bright red", "sky blue with a cream roof"),
    "boat": ("two", True, True,
             "a wooden ROWING BOAT seen from straight above, pointed at the bow, with two "
             "plank seats and two oars laid inside",
             "plain brown wood", "painted cream with a blue rim"),
    "tractor": ("two", True, True,
                "a farm TRACTOR seen from straight above: two big rear wheels, two small "
                "front wheels, a bonnet and an open seat",
                "green", "red with grey wheels"),
    "lifeboat": ("two", True, True,
                 "a LIFEBOAT seen from straight above: a broad rounded boat with two "
                 "plank seats and a coiled rope inside",
                 "orange with a cream rim", "yellow with a dark-blue rim"),
    "canoe": ("two", True, True,
              "a slim CANOE seen from straight above, pointed at both ends, with one "
              "paddle laid inside",
              "golden-yellow wood", "red with cream ends"),
    "sofa": ("two", True, False,
             "a two-seat SOFA seen from straight above: a backrest along one long side, "
             "an armrest at each end and two flat plain seat cushions, one per cell",
             "teal", "warm orange with brown arms"),
    "sleigh": ("two", True, True,
               "a SLEIGH seen from straight above: curled golden runners at the sides and "
               "two padded seats, one per cell",
               "red with green seats", "dark green with red seats"),
    "rickshaw": ("two", True, True,
                 "a three-wheeled AUTO RICKSHAW seen from straight above: a small cab "
                 "with one front wheel and a long canvas roof",
                 "a yellow body with a green roof", "a black body with a yellow roof"),
    "long table": ("two", False, False,
                   "a LONG DINING TABLE seen from the front and above, laid from end to "
                   "end with plates and dishes so that no part of its top is free",
                   "dark brown wood, cream plates, two candles and a bowl of fruit",
                   "a pale-green tablecloth, a soup tureen and a cake on a stand"),
    "counter": ("two", False, False,
                "a shop or kitchen COUNTER seen from the front and above: a wooden cabinet "
                "with a stone top that is covered with things from end to end",
                "a grey stone top with a brass till, jars and a bread board, on dark wood",
                "a pale wooden top with a cake stand, a coffee machine and cups, on a "
                "dark-blue cabinet"),
    "bookcase": ("two", False, False,
                 "a long BOOKCASE seen from the front and above, packed from end to end "
                 "with rows of coloured books",
                 "a mid-brown wooden frame", "a cream-painted frame, with a globe and a "
                 "small plant among the books"),
    "hedge": ("two", False, False,
              "a clipped garden HEDGE seen from above: a long dense block of leaves with "
              "straight sides",
              "dark green with small red berries", "lighter green with small cream "
              "flowers"),
    "long sofa": ("three", True, False,
                  "a LONG THREE-SEAT SOFA seen from the front and above: a low backrest, "
                  "an armrest at each end and three flat plain seat cushions, one per cell",
                  "mustard yellow", "plum purple with cream piping"),
    "long bench": ("three", True, False,
                   "a LONG wooden BENCH with no back, seen from above: slats running along "
                   "its length, in three equal sections, one per cell, each plain and empty",
                   "pale honey-coloured wood", "park-green painted slats on dark iron ends"),
    "fence": ("three", False, False,
              "a wooden PICKET FENCE: a tight row of pointed pickets on two rails, with a "
              "square post at each end and at each third of its length",
              "dark brown wood", "painted cream-white"),
    "corner sofa": ("ell", True, False,
                    "an L-shaped CORNER SOFA seen from straight above: a low backrest "
                    "along its two outer edges and three flat plain seat cushions, one in "
                    "each of its three cells",
                    "soft coral pink", "olive green"),
    "corner counter": ("ell", False, False,
                       "an L-shaped CORNER COUNTER seen from above: a stone top covered "
                       "with kitchen things on both arms and a sink in the corner cell, so "
                       "that no part of its top is free",
                       "a grey stone top on dark wood", "a cream top on a red cabinet, "
                       "with a cooker ring in the corner cell instead of the sink"),
    # New on the evening of 2026-12-01: not in lib/data/ yet, no drawing yet.
    "wardrobe": ("two", False, False,
                 "a WARDROBE seen from the front and above: a wide cupboard with two doors "
                 "and round knobs, tall and heavy",
                 "dark walnut wood", "painted pale blue with brass knobs"),
    "long rug": ("three", True, False,
                 "a LONG RUG, a runner, seen from straight above: flat, with a simple "
                 "border, fringes at its two short ends and a plain middle",
                 "warm red with a cream border", "blue with a sand-coloured zigzag border"),
    "picnic blanket": ("two", True, False,
                       "a PICNIC BLANKET spread flat, seen from straight above: checked "
                       "cloth, plain and empty except for one small basket in a corner",
                       "red-and-cream check", "blue-and-cream check"),
    "log pile": ("three", False, False,
                 "a LOG PILE seen from the front and above: a long neat stack of cut "
                 "firewood, the round ends of the logs showing, tall and solid",
                 "brown bark with pale ends", "birch logs with cream-white bark and a "
                 "little moss"),
    "ladder": ("three", False, False,
               "a LADDER lying flat on the ground, seen from straight above: two long "
               "rails and many rungs; nobody can stand on it",
               "pale wood", "red-painted metal"),
    "clothes rack": ("two", False, False,
                     "a CLOTHES RACK seen from the front and above: a rail on two feet, "
                     "hung full of coats and shirts on hangers from end to end",
                     "a dark metal rail with coats of many colours", "a wooden rail with "
                     "cream and blue clothes"),
    "piano": ("two", False, True,
              "an upright PIANO seen from the front and above: a tall case, the row of "
              "keys showing, a round stool pushed in at the middle",
              "glossy black", "warm brown wood"),
    "pool table": ("two", False, True,
                   "a POOL TABLE seen from straight above: a wooden rim, six pockets, "
                   "coloured balls spread over the cloth and a cue lying across it, so "
                   "that no part of it is free",
                   "green cloth", "blue cloth"),
    # A seat since 2026-12-07 (owner, problem 118: one is IN the bath).
    "bathtub": ("two", True, True,
                "a BATHTUB seen from straight above, full of water and heaps of foam, "
                "with two taps at one end",
                "a cream tub with pale-blue water", "a copper-coloured tub with pink foam"),
    "display case": ("two", False, False,
                     "a glass DISPLAY CASE on a wooden base, seen from the front and "
                     "above, with small treasures inside: a vase, a crown, some shells",
                     "a dark wooden base", "a cream base with gold trim"),
    "blackboard": ("two", False, True,
                   "a BLACKBOARD on a wooden stand with small wheels, seen from the front: "
                   "chalk shapes on it (a sun, a triangle, a flower), NO letters and NO "
                   "numbers",
                   "a dark-green board", "a black board"),
    "trough": ("two", False, False,
               "a long drinking TROUGH for animals, seen from above, full of water to "
               "the brim",
               "made of wooden planks", "made of grey stone"),
    "wagon": ("two", True, True,
              "an open farm WAGON seen from straight above: a flat wooden bed with low "
              "sides, four wheels at the corners and a pulling shaft at the front; the "
              "bed is empty and plain",
              "plain wood", "painted green with red wheels"),
    "raft": ("two", True, False,
             "a RAFT seen from straight above: logs lashed side by side with rope, flat "
             "and plain on top",
             "brown logs", "pale bamboo with a small red flag at one corner"),
    "footbridge": ("three", True, True,
                   "a small wooden FOOTBRIDGE seen from straight above: planks laid "
                   "across, a low handrail along each long side, the walkway plain and "
                   "empty",
                   "brown wood", "grey planks with red-painted rails"),
    "fallen tree": ("three", True, False,
                    "a FALLEN TREE trunk lying on the ground, seen from above: thick, flat "
                    "enough on top to sit on, roots at one end and a broken top at the "
                    "other",
                    "brown bark with patches of moss", "pale birch bark"),
    "volleyball net": ("three", False, True,
                       "a VOLLEYBALL NET stretched between two posts, seen from the front "
                       "and above, with a ball lying under it",
                       "a cream net on red posts", "a net with a yellow top band on blue "
                       "posts"),
    "surfboard": ("two", False, False,
                  "a SURFBOARD lying flat, seen from straight above, pointed at the front, "
                  "with a fin showing at the back",
                  "yellow with a red stripe", "turquoise with cream flowers"),
    "air mattress": ("two", True, False,
                     "an inflatable AIR MATTRESS seen from straight above: long ridges "
                     "and a raised pillow end, flat and empty",
                     "blue and cream stripes", "bright pink"),
    "diving board": ("two", True, True,
                     "a DIVING BOARD seen from straight above: a long springy plank on a "
                     "metal base, with two short handrails at the base end; the plank is "
                     "plain and empty",
                     "a pale-blue plank on a grey base", "a cream plank on a red base"),
    "slide": ("two", True, True,
              "a playground SLIDE seen from above: steps at one end and a long smooth "
              "chute with low sides running to the other, the chute plain and empty",
              "a red chute with blue steps", "a yellow chute with green steps"),
    "seesaw": ("two", True, True,
               "a SEESAW seen from above: a long plank on a stand in its middle, with a "
               "seat and a handle at each end",
               "a green plank with red seats", "a blue plank with yellow seats"),
    "bus": ("three", True, True,
            "a city BUS seen from straight above: a long plain roof with two small roof "
            "hatches, a windscreen at the front",
            "red", "cream with a green stripe along each side"),
    "corner desk": ("ell", False, False,
                    "an L-shaped CORNER DESK seen from above, covered on both arms: a "
                    "lamp, a screen, books and sheets of paper (no writing), so that no "
                    "part of its top is free",
                    "oak wood", "a cream-white desk with a green lamp"),
    "corner bench": ("ell", True, False,
                     "an L-shaped CORNER BENCH of wooden slats seen from straight above: "
                     "a low back along its two outer edges and three flat plain seats, "
                     "one in each of its three cells",
                     "honey-coloured wood", "painted teal, with a striped cushion on each "
                     "seat"),
    "flower bed": ("ell", False, False,
                   "an L-shaped FLOWER BED seen from above: dark soil edged with small "
                   "stones and packed with flowers from end to end",
                   "red and yellow tulips", "purple and cream flowers with a brick edge"),
    "reeds": ("ell", False, False,
              "an L-shaped clump of REEDS standing in shallow water: many tall green "
              "stalks with brown heads, dense, with a rim of water round them",
              "green stalks with brown heads", "golden autumn stalks, with one lily pad "
              "at their foot"),
}

# The eighteen that are in lib/data/ and have their first drawing.
# Proposed by the room audit of 2026-12-01 and approved by the owner the
# same day: in the catalogue and on a sheet. Which areas it stands in is
# the audit's to say, in lib/data/; LONG_ADD does not place it, so the plan
# check lets it be in no area.
LONG_PROPOSED = ["big rock"]
LONG_OBJECTS["big rock"] = (
    "two", False, False,
    "a BIG ROCK: ONE long grey boulder with a patch of moss, in the style of the "
    "one-square rock of the game (attach `objects_outdoor` too: it shows that rock), "
    "seen from the front and above, heavy and rounded, twice as long as it is thick, "
    "with no gap in its middle",
    "mid-grey stone with green moss", "warm sandy-brown stone with a little dry grass at "
    "its foot")


# Views put right on 2026-12-01, after the corner bench came back as a flat
# plan among furniture seen from the front (owner: "it's shown from above,
# while the others are shown from perspective"). Rule: what lies FLAT ON THE
# FLOOR (a long rug, a picnic blanket, a ladder lying down, a surfboard, an
# air mattress, a diving board, a footbridge, a flower bed) and the bed stay
# seen from above; EVERYTHING ELSE is seen from the front and above, with a
# front or near side face: furniture, things with height, and since the
# evening of 2026-12-01 EVERY VEHICLE AND BOAT (owner, on the bus and
# rickshaw sheet that came back flat: "The vehicles I would like to
# regenerate because they are shown from different perspective (top-down)
# than the other images."; asked which: "Every vehicle, boats too"; and of
# the flat things: "Leave the flat floor things"). Until that evening the
# rule said vehicles and boats stay top-down. These descriptions replace
# the ones in LONG_OBJECTS above.
#
# A vehicle in this view shows its top AND its near side with its wheels; a
# boat shows its inside AND its near hull side, standing on nothing (no
# water: the floor is the game's). The STANDING drawing is the vehicle
# turned in the room so that its FRONT POINTS TO THE BOTTOM of the cell,
# towards the viewer: you see its top and its front face. Front and not
# back, because a windscreen with two headlights, a tractor's grille, the
# curled runners of a sleigh and the bow of a boat are what names a vehicle
# at 40 pixels; from behind most of them are a box. A vehicle a person can
# be on keeps a plain free place for a head on each of its squares.
_FRONT = ("seen FROM THE FRONT AND ABOVE like the furniture of the game: you look down on "
          "its top and see a low front face below it")
_VEHICLE = (
    "seen FROM THE FRONT AND ABOVE like the furniture of the game (the camera stands in "
    "front of it and a little above, NOT straight above): LYING ACROSS you see its top "
    "from above and, below it, its whole NEAR SIDE, its front pointing left; STANDING, "
    "it is turned so that its front points to the bottom of the cell, and you see its top "
    "and, below it, its FRONT face. Never a flat plan from straight above")
_BOAT = (
    "seen FROM THE FRONT AND ABOVE like the furniture of the game (the camera stands in "
    "front of it and a little above, NOT straight above): you look down INTO the boat and "
    "see, below its near rim, the planks of its NEAR HULL SIDE. LYING ACROSS its bow "
    "points left; STANDING, it is turned so that its bow points to the bottom of the cell "
    "and you see into it over the bow. It stands on nothing: NO water, no ripples, no "
    "shadow. Never a flat plan from straight above")
LONG_VIEWS = {
    "car": (
        f"a small rounded old-fashioned CAR {_VEHICLE}. Lying: the roof and bonnet on "
        "top, and the near side with two round wheels, a door and side windows. Standing: "
        "the roof and bonnet, and the front with the windscreen, two round headlights, the "
        "grille and the bumper, two wheels showing at the bottom. The ROOF is flat, plain "
        "and wide: a round token lies on it on each of its two squares"),
    "tractor": (
        f"a farm TRACTOR {_VEHICLE}. Lying: the bonnet, the open driver's seat and the "
        "steering wheel on top, and the near side with one BIG rear wheel and one small "
        "front wheel. Standing: the bonnet with its grille and two lamps towards the "
        "viewer, the two small front wheels in front and the two big rear wheels behind "
        "at the sides. The seat and the flat bonnet are plain: a token lies on each of "
        "its two squares"),
    "bus": (
        f"a city BUS {_VEHICLE}. Lying, over three squares: a long plain flat roof on "
        "top, and the near side with a row of windows, a door and two wheels. Standing: "
        "the long roof running up the cell, and the front with the wide windscreen, two "
        "headlights and the bumper at the bottom. The ROOF is plain and flat from end to "
        "end: a token lies on it on each of its three squares"),
    "rickshaw": (
        f"a three-wheeled AUTO RICKSHAW {_VEHICLE}. Lying: the long canvas roof on top, "
        "and the near side with the open doorway, the passenger bench inside, the one "
        "small front wheel and one rear wheel. Standing: the roof, and the narrow front "
        "with its small windscreen, one headlight and the single front wheel. The canvas "
        "ROOF is plain and flat: a token lies on each of its two squares"),
    "wagon": (
        f"an open farm WAGON {_VEHICLE}. Lying: the flat wooden bed with low sides seen "
        "from above, and the near side with its planks and two spoked wheels, the pulling "
        "shaft at the left. Standing: the bed running up the cell, and the front board "
        "with the pulling shaft towards the viewer, a wheel at each side. The bed is "
        "EMPTY and plain: a token lies on each of its two squares"),
    "sleigh": (
        f"a SLEIGH {_VEHICLE}. Lying: two padded seats seen from above, one per square, "
        "and the near side panel on its curled golden runner, the curl at the left. "
        "Standing: the two seats one behind the other, and the curved front with the two "
        "curls of the runners towards the viewer. The seats are plain: a token lies on "
        "each of its two squares"),
    "boat": (
        f"a wooden ROWING BOAT, pointed at the bow, with two plank seats and two oars "
        f"laid inside, {_BOAT}. The two plank SEATS are plain and free, one per square: a "
        "token lies on each"),
    "canoe": (
        f"a slim CANOE, pointed at both ends, with one paddle laid along one side inside, "
        f"{_BOAT}. Its floor is plain and free on each of its two squares: a token lies "
        "on each"),
    "lifeboat": (
        f"a LIFEBOAT, a broad rounded boat with a thick rim, two plank seats and a coiled "
        f"rope in the bow, {_BOAT}. The two plank SEATS are plain and free, one per "
        "square: a token lies on each"),
    "raft": (
        "a RAFT of logs lashed side by side with rope, seen FROM THE FRONT AND ABOVE like "
        "the furniture of the game: you look down on its flat top and see, below its near "
        "edge, the ROUND CUT ENDS or the round side of the near logs, so that it has "
        "thickness. Lying across, the logs run left to right; standing, the same raft "
        "turned, the log ends towards the viewer. It stands on nothing: NO water. The "
        "top is flat and plain: a token lies on each of its two squares"),
    "corner bench": (
        "an L-shaped wooden CORNER BENCH, the kind that stands in the corner of a room, "
        "seen FROM THE FRONT AND ABOVE exactly like the corner sofa and the corner desk of "
        "the reference sheets: you look down on the three seats and, below the seats, you "
        "SEE THE LOW FRONT FACE of the bench (its front board and short legs) along every "
        "edge that faces the bottom of the cell. Along its two outer edges runs a LOW "
        "BACKREST that STANDS UP: where the backrest is at the top of the drawing you see "
        "its front face rising above the seats; where it runs down a side you see it as a "
        "raised side rail with its top edge and its inner face. It must look like a solid "
        "piece of furniture with height, NOT like a flat floor plan, a tray or a picture "
        "frame. Three flat plain seats, one in each of its three cells"),
    "corner desk": (
        "an L-shaped CORNER DESK seen from the front and above, with a front face of "
        "drawers and panels below its top, covered on both arms: a lamp, a screen, books "
        "and sheets of paper (no writing), so that no part of its top is free"),
    "pool table": (
        f"a POOL TABLE {_FRONT}, with its sturdy legs: a wooden rim, six pockets, coloured "
        "balls spread over the cloth and a cue lying across it, so that no part of it is "
        "free"),
    "bathtub": (
        f"a BATHTUB {_FRONT}, with its side and its small feet: full of water and heaps "
        "of foam, with two taps at one end"),
    "trough": (
        "a long drinking TROUGH for animals, seen from the front and above, with a low "
        "front face below its rim, full of water to the brim"),
    "slide": (
        "a playground SLIDE seen from the front and above, standing up on its posts: a "
        "ladder of steps at one end and a long smooth chute with low sides running down "
        "to the other; the chute plain and empty"),
    "seesaw": (
        "a SEESAW seen from the front and above, standing on its stand: a long plank on a "
        "stand in its middle, one end a little higher than the other, with a seat and a "
        "handle at each end"),
}
for _name, _look in LONG_VIEWS.items():
    LONG_OBJECTS[_name] = LONG_OBJECTS[_name][:3] + (_look,) + LONG_OBJECTS[_name][4:]

# The sixteen places that wait (lib/data/more_settings.dart). Owner, 2026-12-01,
# asked how to bring them to what the other places got that day (objects of
# several squares in every room, the room audit): "Prepare them, add later: run
# the room audit and plan their multi-square objects now, give you the prompts
# for the drawings they need, and add them to the packs once those drawings
# arrive (one pack remake)." The audit is output/room_audit_waiting_2026-12-01.md
# (and .json); the plan is WAITING_LONG below; docs/Art.md 12.13. These eight
# objects are new: no place has them in lib/data/ until the pack remake, so
# the plan check lets them be in no area of the packs (WAITING_OBJECTS).
# Every one is seen from the front and above (the rule above LONG_VIEWS); the
# tram is a vehicle and is drawn like the bus.
WAITING_OBJECTS = {
    "long desk": (
        "two", False, False,
        "a LONG OFFICE DESK seen FROM THE FRONT AND ABOVE like the furniture of the game: a "
        "plain straight desk twice as long as it is deep, a front face of panels and drawers "
        "below its top, and on its top from end to end two computer SCREENS (dark, a blue "
        "glow, no writing), two keyboards, a mug and sheets of paper, so that no part of its "
        "top is free. It is NOT the school desk of the game (one square, an open exercise "
        "book) and NOT the corner desk (an L)",
        "light grey top on white-grey legs, black screens",
        "warm oak wood, cream screens with green glow"),
    "barrier": (
        "three", False, False,
        "a metal CROWD BARRIER, the kind that holds back a queue or a crowd: a straight run "
        "of steel railings, upright bars between a top rail and a bottom rail, standing on "
        "small flat feet, seen FROM THE FRONT AND ABOVE (it stands up, you see its front face "
        "and the top of its rail). Three equal sections, one per square, joined end to end. "
        "It is NOT a wooden picket fence (the game has one) and NOT a ladder lying down",
        "grey galvanised steel", "painted bright yellow with a red top rail"),
    "planter": (
        "two", False, False,
        "a long wooden PLANTER BOX seen FROM THE FRONT AND ABOVE: a raised box with a front "
        "face of planks, twice as long as it is deep, packed from end to end with flowers "
        "and green leaves standing up out of it, so that no part of its top is free. It is "
        "NOT the flower bed of the game (an L of soil on the ground): this is a box with "
        "sides",
        "brown wood with red and yellow flowers", "painted blue-grey with white-cream and "
        "pink flowers and trailing ivy"),
    "steps": (
        "three", True, False,
        "a wide flight of STONE STEPS seen FROM THE FRONT AND ABOVE: three broad steps one "
        "above the other, each with a flat top (the tread) and a low front face (the riser). "
        "LYING ACROSS, the treads run left to right over all three squares and the flight "
        "rises away from the viewer; STANDING, the same flight turned so that it climbs "
        "from the bottom of the cell to the top, many treads one above the other. Every "
        "square shows a plain, flat, pale tread where a token sits",
        "pale sand-coloured stone", "warm pinkish-red sandstone with a few marigold petals "
        "on the edges"),
    "fallen pillar": (
        "three", True, False,
        "a FALLEN PILLAR: a stone column of the kind of the one-square pillar of the game "
        "(attach `places_objects_2`: it shows that pillar, standing), now LYING on the "
        "ground, seen FROM THE FRONT AND ABOVE: a long round shaft with carved bands, its "
        "round base at one end and a jagged broken end at the other, a little ivy on it. "
        "One sits on it as on a fallen tree: its top is a plain smooth curve on each of its "
        "three squares",
        "cream-white stone with green ivy", "sand-coloured stone with a crack and no ivy"),
    "bamboo": (
        "two", False, False,
        "a dense row of BAMBOO seen FROM THE FRONT AND ABOVE: many tall straight green "
        "canes with ringed joints, packed side by side, thin pointed leaves at their tops, "
        "a clump twice as long as it is deep, so thick that nobody can pass. It is NOT a "
        "clipped hedge and NOT reeds in water: the canes are thick and jointed and stand on "
        "dry ground",
        "fresh bright green canes", "golden-yellow canes with green stripes"),
    "tram": (
        "three", True, True,
        "a small old-fashioned city TRAM " + _VEHICLE + ". Lying, over three squares: a long "
        "flat roof with NOTHING standing up on it (no pole, no pantograph), and the "
        "near side with a row of windows, a door and small wheels. Standing: the long "
        "roof running up the cell, and the rounded front with a wide windscreen, one "
        "headlight and a bumper at the bottom. A tram is LONG AND LOW: lying, exactly three "
        "times as long as it is tall. The ROOF is plain and flat from end to end: a token "
        "lies on it on each of its three squares",
        "red and cream", "dark green with a gold stripe"),
    "ski rack": (
        "two", False, False,
        "a wooden SKI RACK seen FROM THE FRONT AND ABOVE: a low wooden frame twice as long "
        "as it is deep, with pairs of SKIS and their poles standing upright in it side by "
        "side from end to end, the curled ski tips at the top, so that no part of it is "
        "free",
        "honey wood with red and blue skis", "dark wood with yellow and green skis"),
}
LONG_OBJECTS.update(WAITING_OBJECTS)
LONG_OBJECTS["service counter"] = variants.SERVICE_COUNTER  # problem 21, 2026-12-01
LONG_OBJECTS["kitchen worktop"] = variants.KITCHEN_WORKTOP  # owner, 2026-12-02 (12.18)
LONG_OBJECTS.update(rooms.OBJECTS)  # the rooms left thin, 2026-12-02 (12.20)
LONG_OBJECTS.update(ruby.OBJECTS)  # the ruby round (12.24): rooms of places to come,
LONG_PROPOSED.extend(ruby.OBJECTS)  # so in no area of the packs yet (plan: ruby_round)

LONG_DRAWN = ["bed", "car", "boat", "tractor", "lifeboat", "canoe", "sofa", "sleigh",
              "rickshaw", "long table", "counter", "bookcase", "hedge", "long sofa",
              "long bench", "fence", "corner sofa", "corner counter"]

# 2026-12-02: no longer adds what the generator took out as a misfit that day
# (output/progress/gen_misfits_2026-12-02.md): the ladder of the Cave and the
# Deck, the long table of the Bridge, Classroom, Toy Bench and Paint Room, the
# log pile of the Hold, the ladder of the Paint Room.
# What the plan ADDS to each area, beside the objects of several squares the
# area lists in lib/data/ today (those are read from the .dart files, so the
# plan cannot lose one). place id -> area -> objects.
LONG_ADD = {
    "home": {
        "Kitchen": ["corner bench"],
        "Bedroom": ["wardrobe", "long rug", "corner desk"],
        "Bathroom": ["bathtub", "long rug", "wardrobe"],
        "Living Room": ["sofa", "long sofa", "piano", "long rug"],
        "Hall": ["long rug", "wardrobe", "clothes rack", "long bench"],
        "Garden": ["flower bed", "picnic blanket", "fence", "long bench"],
        "Garage": ["ladder", "log pile"],
    },
    "beach": {
        "Sand": ["picnic blanket", "surfboard", "volleyball net", "boat"],
        "Sea": ["raft", "canoe", "air mattress", "surfboard"],
        "Pier": ["corner bench", "fence"],
        "Cafe": ["corner counter", "long table", "corner bench"],
        "Dunes": ["picnic blanket", "surfboard", "log pile"],
        "Rocks": ["picnic blanket", "canoe", "log pile"],
    },
    "forest": {
        "Clearing": ["log pile", "picnic blanket", "fallen tree"],
        "Pines": ["log pile", "fallen tree", "fence"],
        "Lake": ["canoe", "raft", "footbridge", "reeds"],
        "Cabin": ["bed", "long table", "corner bench", "wardrobe"],
        "Path": ["fallen tree", "footbridge", "log pile"],
        "Cave": ["log pile", "picnic blanket"],
    },
    "city": {
        "Street": ["bus", "fence", "hedge"],
        "Shop": ["corner counter", "bookcase", "clothes rack", "display case", "long bench"],
        "Cafe": ["corner counter", "long table", "corner bench"],
        "Square": ["long bench", "flower bed", "corner bench", "bus"],
        "Bank": ["corner counter", "long bench", "corner desk"],
        "Park": ["flower bed", "picnic blanket", "fence"],
    },
    "farm": {
        "Barn": ["ladder", "trough", "wagon"],
        "Field": ["wagon", "trough", "picnic blanket"],
        "Yard": ["trough", "log pile", "wagon"],
        "House": ["wardrobe", "corner bench", "sofa"],
        "Pond": ["boat", "raft", "footbridge", "reeds"],
        "Orchard": ["ladder", "wagon", "picnic blanket"],
    },
    "school": {
        "Classroom": ["corner desk", "blackboard", "long bench"],
        "Library": ["corner desk", "long sofa"],
        "Gym": ["corner bench", "volleyball net"],
        "Hall": ["clothes rack", "long rug", "corner bench"],
        "Canteen": ["counter", "corner bench", "long bench"],
        "Yard": ["long bench", "fence", "flower bed", "volleyball net"],
    },
    "train": {
        "Engine": ["corner desk", "log pile", "long bench"],
        "First Class": ["sofa", "long table", "long rug"],
        "Second Class": ["corner bench", "long rug"],
        "Dining Car": ["long table", "corner counter", "corner bench"],
        "Sleeper": ["wardrobe", "long rug"],
        "Luggage Car": ["clothes rack", "ladder", "wardrobe", "long bench"],
    },
    "ship": {
        "Deck": ["corner bench"],
        "Bridge": ["corner desk", "long bench"],
        "Cabin": ["wardrobe", "corner desk", "long rug"],
        "Galley": ["corner counter", "long table", "corner bench"],
        "Hold": ["ladder", "canoe"],
        "Bow": ["long bench", "corner bench"],
    },
    "camp": {
        "Fire Ring": ["fallen tree", "log pile", "picnic blanket"],
        "Tents": ["picnic blanket", "log pile", "fallen tree"],
        "Lake": ["boat", "raft", "footbridge", "reeds"],
        "Woods": ["fallen tree", "log pile", "fence"],
        "Field": ["picnic blanket", "volleyball net", "fence"],
        "Kitchen": ["corner counter", "corner bench"],
    },
    "hotel": {
        "Lobby": ["long sofa", "piano", "long rug"],
        "Room 1": ["wardrobe", "corner desk", "long rug"],
        "Room 2": ["wardrobe", "sofa", "long rug"],
        "Bar": ["piano", "pool table", "corner counter"],
        "Pool": ["air mattress", "diving board", "hedge", "long bench"],
        "Kitchen": ["long table", "corner bench"],
        "Garden": ["flower bed", "long bench", "picnic blanket"],
    },
    "park": {
        "Lawn": ["picnic blanket", "flower bed", "fence"],
        "Playground": ["slide", "seesaw", "long bench", "fence"],
        "Pond": ["raft", "footbridge", "reeds"],
        "Path": ["fence", "flower bed", "footbridge"],
        "Rose Garden": ["flower bed", "long bench", "corner bench"],
        "Cafe": ["corner counter", "long table", "corner bench"],
    },
    "museum": {
        "Hall": ["corner bench", "long rug", "display case"],
        "Gallery": ["display case", "corner bench", "long rug"],
        "Dino Room": ["display case", "long bench", "corner bench"],
        "Gift Shop": ["display case", "corner counter", "long bench"],
        "Cafe": ["corner counter", "long table", "corner bench"],
        "Garden": ["flower bed", "long bench", "fence"],
    },
    "cabin": {
        "Parlour": ["sofa", "long sofa", "piano", "long rug"],
        "Bedroom": ["wardrobe", "long rug", "corner desk"],
        "Kitchen": ["corner counter", "corner bench"],
        "Hall": ["long rug", "clothes rack", "long bench"],
        "Pantry": ["counter", "ladder", "wardrobe"],
        "Porch": ["long bench", "corner bench", "log pile"],
        "Snowy Yard": ["log pile", "hedge"],
    },
    "workshop": {
        "Toy Bench": ["corner desk", "long bench"],
        "Paint Room": ["corner desk", "long bench"],
        "Wrapping Room": ["counter", "long rug", "corner counter"],
        "Store Room": ["ladder", "bookcase", "wardrobe"],
        "Mail Room": ["corner counter", "corner desk", "long bench"],
        "Break Room": ["sofa", "corner sofa", "pool table"],
        "Loading Bay": ["wagon", "ladder", "log pile"],
    },
    "stable": {
        "Stalls": ["trough", "fence", "ladder"],
        "Hay Loft": ["ladder", "log pile", "long bench"],
        "Tack Room": ["clothes rack", "corner bench", "wardrobe"],
        "Sleigh Shed": ["ladder", "log pile", "wagon"],
        "Paddock": ["trough", "hedge", "log pile", "wagon"],
        "Frozen Pond": ["long bench", "footbridge", "reeds", "sleigh"],
        "Pine Wood": ["fallen tree", "log pile", "sleigh"],
    },
    "village": {
        "Market": ["wagon", "long table", "long bench", "counter"],
        "Square": ["long bench", "corner bench", "hedge", "sleigh"],
        "Bakery": ["corner counter", "long table", "display case", "corner bench"],
        "Post Office": ["corner counter", "corner desk", "long bench"],
        "Ice Rink": ["long bench", "corner bench", "fence"],
        "Snowy Lane": ["hedge", "log pile", "wagon"],
        "Inn": ["long sofa", "piano", "pool table", "counter"],
    },
}
for _place, _area in variants.SERVICE_ROOMS:  # the service counter's rooms (12.14)
    LONG_ADD[_place].setdefault(_area, []).append("service counter")
# The kitchen worktop in every Kitchen and the Galley (owner, 2026-12-02, 12.18);
# the counter (it has a till) is no longer added to a Kitchen.
for _place, _area in variants.WORKTOP_ROOMS:
    LONG_ADD.setdefault(_place, {}).setdefault(_area, []).append("kitchen worktop")
rooms.add_to_plan(LONG_ADD)  # the rooms left thin (12.20)
ruby.add_to_plan(LONG_ADD)  # the winter places of the ruby round (12.24)

LONG_MIN = 3  # objects of several squares every area must have


def read_places(path):
    """[(place id, [(area, [names of its objects of several squares])])] of a
    .dart file of places, with each such object's (shape, sit)."""
    text = path.read_text(encoding="utf-8")
    places, seen = [], {}
    for block in re.split(r"SettingDef\(\s*'", text)[1:]:
        place = block.split("'", 1)[0]
        kinds = {}
        for code, name, rest in re.findall(r"KindSpec\(\s*'(.)'\s*,\s*'([^']+)'([^)]*)\)",
                                           block):
            shape = re.search(r"shape:\s*Shape\.(\w+)", rest)
            if shape and shape.group(1) != "one":
                kinds[code] = name
                seen[name] = (shape.group(1), "sit: true" in rest)
        areas = [(area, [kinds[c] for c in codes if c in kinds])
                 for area, codes in re.findall(r"AreaSpec\(\s*'([^']+)'\s*,\s*'([^']*)'", block)]
        places.append((place, areas))
    return places, seen


def long_plan():
    """The plan: ({place: {area: [objects]}}, problems). Every area of the
    places in the packs, with what it lists today first and what LONG_ADD
    adds after it."""
    problems, plan = [], {}
    used = set()
    for path in (SETTINGS, CHRISTMAS_DART):
        places, seen = read_places(path)
        for name, (shape, sit) in seen.items():
            if name not in LONG_OBJECTS:
                problems.append(f"{name!r} is in {path.name} but not in LONG_OBJECTS")
            elif LONG_OBJECTS[name][:2] != (shape, sit):
                problems.append(f"{name!r}: LONG_OBJECTS says {LONG_OBJECTS[name][:2]}, "
                                f"{path.name} says {(shape, sit)}")
            # (Until 2026-12-01 an object in the data had to be in LONG_DRAWN.
            # That day lib/data/ was changed from the plan before the
            # drawings existed, so the data may now name an object whose
            # sheet is still asked for; LONG_DRAWN means "its first drawing
            # was made before the series", which the sheets depend on.)
        for place, areas in places:
            adds = LONG_ADD.get(place, {})
            for area in adds:
                if area not in [a for a, _ in areas]:
                    # Not a stop since 2026-12-01: lib/data/ was changed
                    # from this plan and its areas have been renamed since
                    # (the room audit). The data is the authority on which
                    # areas exist; the plan only adds to those it knows.
                    print(f"note     LONG_ADD: {place} has no area {area!r} any more; "
                          "its additions are skipped")
            plan[place] = {}
            for area, today in areas:
                objects = list(today)
                for name in adds.get(area, []):
                    if name not in LONG_OBJECTS:
                        problems.append(f"LONG_ADD: {place}/{area}: unknown object {name!r}")
                    elif name not in objects:
                        objects.append(name)
                plan[place][area] = objects
                used.update(objects)
                if len(objects) < LONG_MIN and f"{place}/{area}" not in ruby.FEW_LONG:
                    problems.append(f"{place}/{area} has {len(objects)} objects of several "
                                    f"squares, fewer than {LONG_MIN}: {objects}")
    for name in LONG_OBJECTS:
        if (name not in used and name != "rickshaw" and name not in LONG_PROPOSED
                and name not in WAITING_OBJECTS and name not in ruby.RETIRED_KINDS):
            problems.append(f"{name!r} is in the catalogue but in no area of the plan")
    return plan, problems


def areas_served(plan):
    """object -> in how many areas of the plan it stands."""
    count = dict.fromkeys(LONG_OBJECTS, 0)
    for areas in plan.values():
        for objects in areas.values():
            for name in objects:
                count[name] += 1
    return count


def check_plan():
    plan, problems = long_plan()
    for name, (shape, _, _, _, _, _) in LONG_OBJECTS.items():
        if shape not in ("two", "three", "ell"):
            problems.append(f"{name!r}: unknown shape {shape!r}")
    if problems:
        sys.exit("the plan of objects of several squares is not sound:\n  "
                 + "\n  ".join(problems))
    return plan


def plan_json(plan):
    import json
    objects = [dict(name=name, sit=sit, shape=shape, landmark=landmark,
                    new=name not in LONG_DRAWN)
               for name, (shape, sit, landmark, _, _, _) in LONG_OBJECTS.items()
               if name not in WAITING_OBJECTS]
    # The sixteen places that wait under a key of their own (2026-12-01), so
    # that "objects" and "areas" stay what they were: the places in the packs.
    waiting = dict(
        ruling="Owner, 2026-12-01: \"Prepare them, add later: run the room audit and plan "
               "their multi-square objects now, give you the prompts for the drawings they "
               "need, and add them to the packs once those drawings arrive (one pack "
               "remake).\" Room audit: output/room_audit_waiting_2026-12-01.md and .json; "
               "docs/Art.md 12.13. Area names are those of lib/data/more_settings.dart today; "
               "the audit proposes renames (Flat 1, Flat 2, Lamp Shop, Fir Forest).",
        objects=[dict(name=name, sit=sit, shape=shape, landmark=landmark, new=True)
                 for name, (shape, sit, landmark, _, _, _) in WAITING_OBJECTS.items()],
        areas=check_waiting())
    return json.dumps(dict(objects=objects, areas=plan, one_square=rooms.ONE_ROOMS,
                           waiting=waiting, ruby_round=ruby.plan()), indent=1) + "\n"


# What stands in each area of the sixteen places that wait, once they join the
# packs: the full list of its objects of several squares (not an addition, as
# LONG_ADD is; the room audit of those places, output/room_audit_waiting_
# 2026-12-01.json, has the same lists inside its "kinds"). place id -> area ->
# objects. Areas by their names in lib/data/more_settings.dart today.
# 2026-12-02: the office Kitchen has the kitchen worktop, the shops and desks
# the service counter, in place of the counter with a till (as the data now).
WAITING_LONG = {
    "office": {
        "Open Office": ["corner desk", "long desk", "bookcase"],
        "Meeting Room": ["long desk", "blackboard", "sofa"],
        "Server Room": ["long desk", "ladder", "wardrobe"],
        "Kitchen": ["kitchen worktop", "corner counter", "long table", "corner bench"],
        "Reception": ["sofa", "long desk", "long sofa", "long rug", "service counter"],
        "Lounge": ["sofa", "corner sofa", "long sofa", "pool table", "long rug"],
        "Print Room": ["long desk", "bookcase", "wardrobe"],
    },
    "police": {
        "Front Desk": ["long desk", "long bench", "corner bench", "service counter"],
        "Detectives": ["long desk", "corner desk", "bookcase", "blackboard"],
        "Cells": ["long bench", "corner bench", "bed"],
        "Interview Room": ["long desk", "long bench", "corner bench"],
        "Evidence Room": ["bookcase", "display case", "ladder", "wardrobe"],
        "Canteen": ["counter", "corner counter", "long table", "corner bench", "long bench"],
        "Car Park": ["car", "fence", "hedge"],
    },
    "arena": {
        "Stage": ["long desk", "corner desk", "long rug"],
        "Stands": ["long bench", "corner bench", "barrier"],
        "Backstage": ["sofa", "clothes rack", "wardrobe", "ladder"],
        "Practice Room": ["sofa", "long desk", "corner desk", "long rug"],
        "Snack Bar": ["counter", "corner counter", "long table", "corner bench"],
        "Entrance": ["barrier", "long bench", "long rug"],
        "Commentary Box": ["sofa", "long desk", "corner desk"],
    },
    "flats": {
        "Stairwell": ["long rug", "long bench", "ladder"],
        "Flat 1": ["sofa", "corner sofa", "long sofa", "bookcase", "piano", "long rug"],
        "Flat 2": ["bed", "wardrobe", "long rug", "corner desk", "bookcase"],
        "Laundry": ["clothes rack", "long bench", "wardrobe"],
        "Roof Terrace": ["planter", "corner bench", "long bench"],
        "Courtyard": ["hedge", "long bench", "flower bed", "planter"],
        "Cellar": ["ladder", "log pile", "wardrobe"],
    },
    "paris": {
        "Boulevard": ["car", "bus", "long bench", "hedge"],
        "Bakery": ["counter", "display case", "corner counter"],
        "Bistro": ["long table", "counter", "corner bench"],
        "Terrace": ["planter", "corner bench", "long bench"],
        "Kiosk Corner": ["long bench", "hedge", "flower bed"],
        "Plaza": ["long bench", "corner bench", "flower bed"],
        "Bookshop": ["bookcase", "service counter", "long rug"],
    },
    "flowers": {
        "Flower Rows": ["planter", "flower bed", "wagon"],
        "Greenhouse": ["planter", "flower bed", "long bench"],
        "Tulip Beds": ["flower bed", "planter", "fence", "wagon"],
        "Tea Garden": ["long table", "corner bench", "hedge", "flower bed"],
        "Potting Shed": ["ladder", "planter", "long bench"],
        "Canal Side": ["long bench", "planter", "fence"],
        "Canal": ["boat", "canoe", "raft", "reeds", "footbridge"],
    },
    "festival": {
        "Main Stage": ["piano", "barrier", "long rug"],
        "Crowd Field": ["picnic blanket", "barrier", "long bench"],
        "Food Court": ["long table", "long bench", "counter"],
        "Campsite": ["picnic blanket", "log pile", "fallen tree"],
        "Backstage": ["sofa", "clothes rack", "wardrobe", "ladder"],
        "Chill-Out Tent": ["sofa", "corner sofa", "long rug"],
        "Ticket Gate": ["barrier", "fence", "long bench"],
    },
    "desert": {
        "Spring": ["reeds", "big rock", "footbridge"],
        "Palm Grove": ["picnic blanket", "big rock", "fallen tree"],
        "Caravan Camp": ["wagon", "long rug", "picnic blanket"],
        "High Dunes": ["big rock", "fence", "picnic blanket"],
        "Well Yard": ["trough", "wagon", "long bench"],
        "Ruins": ["big rock", "fallen pillar", "ladder"],
        "Trading Tent": ["long rug", "display case", "counter"],
    },
    "jungle": {
        "River": ["canoe", "raft", "reeds", "big rock"],
        "Riverbank": ["fallen tree", "canoe", "bamboo", "reeds"],
        "Temple": ["fallen pillar", "steps", "big rock"],
        "Tree House": ["ladder", "long rug", "bed"],
        "Base Camp": ["log pile", "long bench", "picnic blanket"],
        "Waterfall": ["big rock", "bamboo", "fallen tree"],
        "Thicket": ["bamboo", "fallen tree", "big rock"],
    },
    "cairo": {
        "Spice Lane": ["counter", "wagon", "long bench"],
        "Carpet Shop": ["long rug", "counter", "corner bench"],
        "Tea House": ["long table", "corner sofa", "long rug"],
        "Courtyard": ["corner bench", "planter", "flower bed"],
        "Lamp Shop": ["display case", "counter", "long rug"],
        "Roof Terrace": ["corner bench", "planter", "long rug"],
        "Old Gate": ["wagon", "trough", "long bench"],
    },
    "india": {
        "Main Road": ["rickshaw", "bus", "wagon"],
        "Tea Stall": ["long bench", "counter", "corner bench"],
        "Temple Steps": ["steps", "flower bed", "long bench"],
        "Sweet Shop": ["counter", "display case", "corner bench"],
        "Tailor": ["clothes rack", "wardrobe", "counter"],
        "Ghat": ["steps", "boat", "long bench"],
        "River": ["boat", "raft", "reeds", "big rock"],
    },
    "london": {
        "High Street": ["car", "bus", "long bench"],
        "Bus Stop": ["bus", "long bench", "hedge"],
        "Pub": ["counter", "pool table", "corner bench", "long table"],
        "Tea Room": ["long table", "display case", "corner bench"],
        "Green": ["hedge", "flower bed", "picnic blanket", "long bench"],
        "Tube Station": ["long bench", "barrier", "corner bench"],
        "Bookshop": ["bookcase", "service counter", "long rug"],
    },
    "wintertown": {
        "Christmas Market": ["wagon", "long bench", "counter"],
        "Town Hall": ["long rug", "corner desk", "bookcase"],
        "Clock Square": ["long bench", "hedge", "sleigh"],
        "Toy Shop": ["display case", "service counter", "bookcase"],
        "Chocolate Shop": ["counter", "display case", "corner bench"],
        "Snowy Park": ["long bench", "hedge", "fence"],
        "Chapel": ["long bench", "long rug", "piano"],
    },
    "wintercity": {
        "Skating Rink": ["long bench", "corner bench", "fence"],
        "Tram Stop": ["tram", "long bench", "fence"],
        "Department Store": ["display case", "clothes rack", "service counter"],
        "Avenue": ["sleigh", "hedge", "long bench"],
        "Coffee House": ["counter", "corner bench", "long sofa"],
        "Rooftop Garden": ["hedge", "corner bench", "long bench"],
        "Station Hall": ["long bench", "counter", "barrier"],
    },
    "ski": {
        "Slope": ["fence", "barrier", "fallen tree"],
        "Ski Lift": ["barrier", "ski rack", "long bench"],
        "Chalet": ["corner sofa", "long table", "long rug"],
        "Rental Hut": ["ski rack", "counter", "clothes rack"],
        "Sun Terrace": ["long bench", "corner bench", "ski rack"],
        "Fir Forest": ["fallen tree", "log pile", "fence"],
        "Summit": ["big rock", "long bench", "fence"],
    },
    "frozenlake": {
        "Open Ice": ["long bench", "reeds", "sleigh"],
        "Fishing Hut": ["long bench", "log pile", "corner bench"],
        "Jetty": ["footbridge", "boat", "long bench"],
        "Shore": ["sleigh", "fallen tree", "boat"],
        "Boat House": ["boat", "canoe", "ladder"],
        "Pine Point": ["fallen tree", "big rock", "log pile"],
        "Warming Hut": ["corner sofa", "long rug", "long table"],
    },
}


def check_waiting():
    """WAITING_LONG against lib/data/more_settings.dart: the same places and
    areas, every object in the catalogue with the shape and sit it has
    there, nothing an area lists today lost, at least LONG_MIN in every area,
    and every new object of WAITING_OBJECTS in some area. Returns the plan."""
    problems = []
    places, seen = read_places(MORE_DART)
    for name, (shape, sit) in seen.items():
        if name not in LONG_OBJECTS:
            problems.append(f"{name!r} is in more_settings.dart but not in LONG_OBJECTS")
        elif LONG_OBJECTS[name][:2] != (shape, sit):
            problems.append(f"{name!r}: LONG_OBJECTS says {LONG_OBJECTS[name][:2]}, "
                            f"more_settings.dart says {(shape, sit)}")
    # A place that joined the packs in the ruby round (2026-12-02) left the file: a note.
    here = [p for p, _ in places]
    for place in (p for p in WAITING_LONG if p not in here):
        print(f"note     WAITING_LONG: {place} is no longer in more_settings.dart (in a pack)")
    if here != [p for p in WAITING_LONG if p in here]:
        problems.append(f"WAITING_LONG has {list(WAITING_LONG)}, more_settings.dart {here}")
    used = {n for areas in WAITING_LONG.values() for objects in areas.values() for n in objects}
    for place, areas in places:
        plan = WAITING_LONG.get(place, {})
        if [a for a, _ in areas] != list(plan):
            problems.append(f"WAITING_LONG {place}: areas {list(plan)}, more_settings.dart "
                            f"{[a for a, _ in areas]}")
        for area, today in areas:
            objects = plan.get(area, [])
            used.update(objects)
            for name in objects:
                if name not in LONG_OBJECTS:
                    problems.append(f"WAITING_LONG {place}/{area}: unknown object {name!r}")
            for name in today:
                if name not in objects:
                    problems.append(f"WAITING_LONG {place}/{area} loses {name!r}")
            if len(objects) < LONG_MIN:
                problems.append(f"WAITING_LONG {place}/{area} has {len(objects)} objects of "
                                f"several squares, fewer than {LONG_MIN}")
    for name in WAITING_OBJECTS:
        if name not in used:
            problems.append(f"{name!r} is in WAITING_OBJECTS but in no area of WAITING_LONG")
    if problems:
        sys.exit("the plan of the places that wait is not sound:\n  " + "\n  ".join(problems))
    return WAITING_LONG


# The sheets, in the order to generate them: first those that complete the
# objects already in the packs (their standing drawings and second
# variants), then the new objects, the ones that serve most areas first.
# The numbering is fixed here and does not follow the counts, because a
# sheet keeps its name once it is drawn.
#
# - Line objects already drawn: three to a sheet of 3 x 3 cells, one row
#   each: v1, h2, v2 (h1 is the drawing in use).
# - Corner objects already drawn: one sheet of 4 x 2 cells each, the seven
#   drawings that are missing (ne1 is the drawing in use).
# - New line objects: two to a sheet of 4 x 2 cells, one row each:
#   h1, v1, h2, v2.
# - New corner objects: one sheet of 4 x 2 cells each, all eight.
# Every cell is a SQUARE and holds one drawing: square cells in a plain grid
# are what came back regular on 2026-12-01.
LONG_DRAWN_SHEETS = [
    ("long bench", "hedge", "fence"),
    ("long table", "counter", "bookcase"),
    ("bed", "sofa", "long sofa"),
    ("boat", "canoe", "lifeboat"),
    ("car", "tractor", "sleigh"),
]
LONG_DRAWN_CORNERS = ["corner counter", "corner sofa"]
# The new objects: a name is a corner object with a sheet to itself, a pair
# is two line objects on one sheet. (The rickshaw is drawn already, in the
# places that are in no pack yet; it shares the last sheet.)
LONG_NEW_ORDER = [
    ("log pile", "picnic blanket"), ("long rug", "wardrobe"), "corner bench",
    ("ladder", "clothes rack"), "corner desk", ("wagon", "trough"),
    ("footbridge", "raft"), ("fallen tree", "volleyball net"), "flower bed",
    ("piano", "pool table"), ("display case", "blackboard"), "reeds",
    ("surfboard", "air mattress"), ("bathtub", "diving board"), ("slide", "seesaw"),
    ("bus", "rickshaw"),
]
# After the numbering was fixed (sheets keep their names): the sheet of
# second tries, the corner pieces of fence and hedge, then what was added
# later, each on a sheet of its own (see _long_sheets).
LONG_LATER = ["big rock"]

# Every vehicle and boat drawn again from the front and above (the ruling
# is above LONG_VIEWS): two to a sheet of 4 x 2 cells, each h1, v1, h2, v2;
# the most seen first (car, boat, tractor and sleigh are in many cases of
# the packs). A sheet cuts over the files in use, wide/<name>.png and the
# series; until it comes the top-down drawings stay in the game. The raft
# and the wagon came back top-down on 2026-12-01, before the ruling, and
# are in the game on the same terms.
LONG_VEHICLE_SHEETS = [("car", "boat"), ("tractor", "sleigh"), ("bus", "canoe"),
                       ("lifeboat", "wagon"), ("raft", "rickshaw")]
LONG_VEHICLES = [name for pair in LONG_VEHICLE_SHEETS for name in pair]

# The sheets of the new objects of the places that wait (2026-12-01), the
# most useful first: the long desk serves 11 rooms of the plan and the
# planter 10, the barrier 9; the steps, the tram, the fallen pillar, the
# bamboo and the ski rack are each what a named room must show (Temple
# Steps and Ghat, Tram Stop, Ruins, Thicket, Rental Hut).
WAITING_SHEETS = [("long desk", "planter"), ("barrier", "steps"), ("tram", "fallen pillar"),
                  ("bamboo", "ski rack")]

# Sheets that are asked for no longer, because others ask for all they
# held: sheet -> why. objects_long_24 (bus, rickshaw) came back on
# 2026-12-01 flat from above, the view its prompt asked for; it is NOT cut
# (owner: regenerate the vehicles), and bus and rickshaw are on the vehicle
# sheets now.
LONG_SUPERSEDED = {
    "objects_long_24": "the vehicle sheets (bus with canoe, rickshaw with raft)",
}

# Cells that came back holding something else than was asked: (object,
# drawing) -> why. Not cut; asked for again on a sheet of their own. The
# diving board: objects_long_22 came back on 2026-12-01 with bathtubs in
# both rows, filled above and empty below.
LONG_WRONG_CELL = {
    ("diving board", way): "the four cells of the diving board hold a second, empty "
                           "bathtub: no diving board was drawn"
    for way in ("h1", "v1", "h2", "v2")
}

# Lying vehicles that came back TOO SHORT for their squares on the vehicle
# sheets (input/new9, 2026-12-01): (object, drawing) -> why. They ARE cut and
# in the game (fitted to the height of a square, they leave the end squares
# half bare: a token on an end square sits on the floor beside the vehicle),
# and they are asked for again on a sheet of their own; the new drawing then
# replaces the short one. A vehicle a person is ON needs a free place on
# every square (12.11), which is why these and not the piano or the
# blackboard (12.11: short, kept, not asked again). The rickshaw (also 1.3)
# stands in no area of the plan and is not asked again.
LONG_SHORT_AGAIN = {
    ("bus", "h1"): "it is 1.8 times as long as it is tall, not 3: over three squares it "
                   "covers the middle one and less than half of each end one",
    ("bus", "h2"): "it is 1.8 times as long as it is tall, not 3: over three squares it "
                   "covers the middle one and less than half of each end one",
    ("tractor", "h1"): "it is 1.3 times as long as it is tall, not 2: over two squares it "
                       "leaves a third of each square bare",
    ("tractor", "h2"): "it is 1.3 times as long as it is tall, not 2: over two squares it "
                       "leaves a third of each square bare",
}

# What the second try of a short lying vehicle says, beside the general rule.
LONG_SHORT_LOOK = {
    "bus": (
        "THE LYING BUS must be LONG AND LOW: exactly THREE TIMES as long as it is tall, "
        "roof and side together. A long single-deck coach, NOT a short minibus: a long "
        "flat roof seen from above with THREE equal roof panels, one per square, and below "
        "it the long near side with a row of about ten windows, a door near the front, the "
        "windscreen at the left end and two wheels far apart. Keep the side LOW (about half "
        "the height of the drawing) so that the whole is a long strip. The first try was "
        "only 1.8 times as long as tall, a short bus"),
    "tractor": (
        "THE LYING TRACTOR must be LONG: exactly TWICE as long as it is tall. Stretch it "
        "along the ground: a long bonnet in front (to the left) with the grille at its "
        "end, the seat and steering wheel well behind it over the big rear wheel, and a "
        "short tow bar at the back; a LOW exhaust pipe that does not stick up far, and "
        "wheels no taller than half the drawing. The bonnet in the left square and the "
        "seat in the right square are each a flat place a token can be on. The first try "
        "was only 1.3 times as long as tall, nearly square"),
}

# One name may have several shapes (owner, 2026-12-01, on the fences of
# objects_long_2: "the generated vertical fences look like railroad tracks.
# In case of fences or bushes we should have an L-shape too i guess"). A
# fence and a hedge run round a garden, so each is a LINE (as in
# LONG_OBJECTS) and ALSO a CORNER PIECE of three squares, under the same
# name: the player reads "fence" for both. Files wide/fence_ne1.png ...
# fence_sw2.png, wide/hedge_ne1.png ... as for any corner piece. Until then
# "one name has one shape" held (docs/Art.md 12.6); it still holds for every
# other object. name -> how the corner piece looks.
LONG_CORNER_TOO = {
    "fence": (
        "The corner piece is that same picket fence turning a right angle: TWO ARMS of "
        "fence that meet at a square CORNER POST with a cap. The arm that runs left-right "
        "is drawn like the lying fence on the reference sheet (pointed pickets side by "
        "side on two rails, seen from the front and a little above). The arm that runs "
        "top-bottom is the fence seen ALONG its length: square posts with caps one behind "
        "the other, joined by a NARROW upright band of picket tops, all standing up. A "
        "narrow flat grey-brown shadow lies on the ground along the right side of the "
        "top-bottom arm and under the left-right arm. It must NOT look like a railway "
        "track or a ladder: no two long parallel rails with evenly spaced cross-pieces "
        "lying flat. The fence runs along the two OUTER sides of the L: the left-right arm is "
        "two squares long and as tall as the lying fence on the reference sheet, the "
        "corner post is its END post at the outer corner, and the top-bottom arm runs "
        "from that post along the outer side to the far edge of the third square. So the "
        "drawing as a whole still reaches all four sides of its three quarters, but the "
        "top-bottom arm is narrow and the inside of the L stays white"),
    "hedge": (
        "The corner piece is that same clipped hedge turning a right angle: one dense "
        "L-shaped block of leaves seen from above, both arms as thick as the lying hedge "
        "on the reference sheet (they fill their squares), with straight clipped sides, "
        "slightly rounded outer corners, and the berries or flowers spread evenly over "
        "all three squares"),
}

# Drawings that came back and are NOT cut into assets/art/wide/, with the
# reason; each is asked for again on the sheet of second tries. Looked at
# on 2026-12-01 beside its lying partner
# (output/shots/art_round3/long_pairs_*.png): does the standing drawing read
# as the same object standing the other way? (object, drawing) -> why not.
LONG_UNUSABLE = {
    ("fence", "v1"): "it looks like a railway track or a ladder lying on the ground: two "
                     "long rails with evenly spaced cross-pieces",
    ("fence", "v2"): "it looks like a railway track or a ladder lying on the ground: two "
                     "long rails with evenly spaced cross-pieces",
    ("long bench", "v1"): "it reads as a tall slatted crate or a door standing on two "
                          "legs, not as a bench running away from the viewer",
    ("long bench", "v2"): "it reads as a tall slatted crate or a door standing on two "
                          "legs, not as a bench running away from the viewer",
}

# Drawings that came back TOO SHORT for their squares: three squares need a
# drawing three times as long as thick, these are twice. They read as their
# object, so they ARE cut and in the game (fitted, they cover the middle
# square and half of each end square), and they are asked for again on the
# sheet of second tries; the new drawing then replaces the short one.
# (object, drawing) -> why.
LONG_SHORT = {
    ("long sofa", "h2"): "it is twice as long as it is deep, not three times: over three "
                         "squares it covers the middle one and half of each end one",
    ("log pile", "h1"): "it is twice as long as it is high, not three times: over three "
                        "squares it covers the middle one and half of each end one",
    ("log pile", "h2"): "it is twice as long as it is high, not three times: over three "
                        "squares it covers the middle one and half of each end one",
}

# A whole sheet asked for AGAIN UNDER ITS OWN NAME, because what came back
# cannot be used and the sheet is not in sprites/: sheet -> (why, the sheets
# to attach beside the usual ones). The corner bench (owner, 2026-12-01:
# "please check the corner bench, it's shown from above, while the others
# are shown from perspective. Please provide prompt to regenerate corner
# benches from correct perspective."): the fault was the prompt, which said
# "seen from straight above"; LONG_OBJECTS now says from the front and above.
# The flat benches (input/new7) are not cut. Take an entry out when its
# sheet is in sprites/.
LONG_SHEET_AGAIN = {
    "objects_long_11": (
        "the first corner bench came back as a flat plan seen from straight above, a "
        "frame with three panels, which does not match the other furniture of the game "
        "(our first prompt asked for that view; this one does not)",
        ["objects_long_8", "objects_long_13"]),
}

# What the second try says about a drawing of an object, beside the general
# rule. name -> text.
LONG_STANDING_LOOK = {
    "fence": (
        "THE STANDING FENCE is the same picket fence as the lying one on the reference "
        "sheet, now RUNNING AWAY FROM THE VIEWER, from the bottom of the cell to the top. "
        "The camera is where it always is in this game: in front and a little above. So "
        "you look ALONG the fence, and it is STANDING UP on the ground. Draw: FOUR square "
        "POSTS with pointed caps, one behind the other up the cell (one at each end, one "
        "at each third), every post the same size (no perspective), each showing its cap "
        "and its FRONT FACE as a short upright stake; and between each two posts the row "
        "of pickets seen edge-on from above: ONE NARROW upright band, narrower than a "
        "post, made of small pointed picket tops packed close like beads on a string, "
        "with the rail as one dark line down its middle. Along the RIGHT side of the "
        "whole fence a narrow flat grey-brown SHADOW lies on the ground, which shows that "
        "the fence stands up. It must NOT look like a railway track or a ladder: there "
        "are NOT two long parallel rails, and there are NO evenly spaced cross-pieces or "
        "rungs lying flat between rails. A fence is thin: this drawing is as tall as three "
        "squares and may be much narrower than one square, which is right. Its ground "
        "shadow is part of the drawing and is the only shadow on the sheet"),
    "long bench": (
        "THE STANDING BENCH is the same backless bench as the lying one on the reference "
        "sheet, now RUNNING AWAY FROM THE VIEWER, from the bottom of the cell to the top, "
        "seen from in front and a little above. Draw: a long NARROW SEAT of three or four "
        "slats that run the whole length, top to bottom, plain and flat, its three "
        "sections marked only by a thin seam line (NO raised cross-bars on the seat: "
        "those made it look like a crate or a door); at the NEAR end, at the bottom, the "
        "end face of the seat and TWO SHORT LEGS under it; and a short leg peeking out "
        "at the left and at the right at each third of its length. It is LOW: it lies "
        "along the ground like a plank on short legs and does not stand upright. The "
        "seat is light and free, so that a round token can be on each of its three "
        "squares"),
    "long sofa": (
        "THE LYING SOFA must be LONG: exactly THREE TIMES as wide as it is deep, a wide "
        "low strip. Three seat cushions side by side, each as wide as the sofa is deep, "
        "one per square, with only a thin armrest at each end. The first try was only "
        "twice as wide as deep"),
    "log pile": (
        "THE LYING LOG PILE must be LONG AND LOW: exactly THREE TIMES as long as it is "
        "high. A long low stack seen from the front, the round cut ends of the logs "
        "towards the viewer: about fifteen log ends in the bottom row and only two or "
        "three rows high, with the bark of the top logs showing above. The first try "
        "was only twice as long as high"),
}

CORNER_WAYS = ["ne", "nw", "se", "sw"]
WAY_WORDS = {"ne": "TOP RIGHT", "nw": "TOP LEFT", "se": "BOTTOM RIGHT", "sw": "BOTTOM LEFT"}


def _long_sheets():
    sheets, n = {}, 2
    for names in LONG_DRAWN_SHEETS:
        cells = [(name, way) for name in names for way in ("v1", "h2", "v2")]
        sheets[f"objects_long_{n}"] = dict(cols=3, rows=3, cells=cells, names=list(names),
                                           drawn=True)
        n += 1
    for name in LONG_DRAWN_CORNERS:
        cells = [(name, f"{way}{v}") for v in (1, 2) for way in CORNER_WAYS][1:] + [None]
        sheets[f"objects_long_{n}"] = dict(cols=4, rows=2, cells=cells, names=[name],
                                           drawn=True)
        n += 1
    for entry in LONG_NEW_ORDER:
        if isinstance(entry, str):
            cells = [(entry, f"{way}{v}") for v in (1, 2) for way in CORNER_WAYS]
            names = [entry]
        else:
            cells = []
            for name in entry:
                if name in LONG_DRAWN:
                    cells += [(name, "v1"), (name, "h2"), (name, "v2"), None]
                else:
                    cells += [(name, way) for way in ("h1", "v1", "h2", "v2")]
            names = list(entry)
        sheets[f"objects_long_{n}"] = dict(cols=4, rows=2, cells=cells, names=names,
                                           drawn=False)
        n += 1
    # Second tries (2026-12-01): drawings that came back and do not read as
    # their object (LONG_UNUSABLE), asked for again on a sheet of their own.
    again = list(LONG_UNUSABLE) + list(LONG_SHORT)
    cols = 2 if len(again) <= 4 else 3 if len(again) <= 9 else 4
    sheets[f"objects_long_{n}"] = dict(
        cols=cols, rows=-(-len(again) // cols), cells=again,
        names=list(dict.fromkeys(name for name, _ in again)), drawn=True, second=True)
    n += 1
    # Line objects that are ALSO a corner piece (LONG_CORNER_TOO): one sheet
    # of 4 x 2 cells each, all eight drawings.
    for name in LONG_CORNER_TOO:
        cells = [(name, f"{way}{v}") for v in (1, 2) for way in CORNER_WAYS]
        sheets[f"objects_long_{n}"] = dict(cols=4, rows=2, cells=cells, names=[name],
                                           drawn=True, corner=True)
        n += 1
    for name in LONG_LATER:
        cells = [(name, way) for way in ("h1", "v1", "h2", "v2")]
        sheets[f"objects_long_{n}"] = dict(cols=2, rows=2, cells=cells, names=[name],
                                           drawn=False)
        n += 1
    for pair in LONG_VEHICLE_SHEETS:
        cells = [(name, way) for name in pair for way in ("h1", "v1", "h2", "v2")]
        sheets[f"objects_long_{n}"] = dict(cols=4, rows=2, cells=cells, names=list(pair),
                                           drawn=True, redraw=True)
        n += 1
    wrong = list(LONG_WRONG_CELL)
    sheets[f"objects_long_{n}"] = dict(
        cols=2, rows=2, cells=wrong, names=list(dict.fromkeys(name for name, _ in wrong)),
        drawn=False, again=True)
    n += 1
    # Short lying vehicles again (LONG_SHORT_AGAIN, input/new9): 2 x 2 cells.
    short = list(LONG_SHORT_AGAIN)
    sheets[f"objects_long_{n}"] = dict(
        cols=2, rows=-(-len(short) // 2), cells=short,
        names=list(dict.fromkeys(name for name, _ in short)), drawn=True, short=True)
    n += 1
    # The new objects of the places that wait (WAITING_OBJECTS, 2026-12-01):
    # two to a sheet of 4 x 2 cells, each h1, v1, h2, v2.
    for pair in WAITING_SHEETS:
        cells = [(name, way) for name in pair for way in ("h1", "v1", "h2", "v2")]
        sheets[f"objects_long_{n}"] = dict(cols=4, rows=2, cells=cells, names=list(pair),
                                           drawn=False, waiting=True)
        n += 1
    return sheets


# sheet -> its grid, its cells [(object, which drawing) or None] and the
# objects on it. The cutter reads this.
LONG_SHEETS = _long_sheets()
LONG_SHEETS[variants.SERVICE_SHEET] = variants.service_sheet()
LONG_SHEETS[variants.RETRY_SHEET] = variants.retry_sheet()  # the steps again (new12)
LONG_SHEETS[variants.WORKTOP_SHEET] = variants.worktop_sheet()  # 2026-12-02 (12.18)
LONG_SHEETS[variants.SERVICE_AGAIN] = variants.service_again_sheet()  # new13 (12.19)
# input/new13: the outlines of the standing tram and pillar line up and passed
# for a grid line; on this sheet a line runs the whole height (cutter: share).
LONG_SHEETS["objects_long_38"]["share"] = 0.95
LONG_SHEETS[variants.TRAM_AGAIN] = variants.tram_again_sheet()  # new13 (12.19)
LONG_SHEETS.update(rooms.sheets())  # the rooms left thin (12.20)
LONG_SHEETS.update(ruby.long_sheets())  # the ruby round (12.24)
variants.NOT_CUT.update(rooms.NOT_CUT)  # their lying drawings refused (12.21)
round6.setup(sys.modules[__name__])  # input/new15: refused cells, second tries (12.25)
LONG_IMPORTANT = len(LONG_DRAWN_SHEETS) + len(LONG_DRAWN_CORNERS)


def check_long_sheets():
    asked = {}
    # drawn again on purpose (the long bench, owner 2026-12-02: "Redraw")
    replaced = {n for s in LONG_SHEETS.values() if s.get("replace") for n in s["names"]}
    for sheet, s in LONG_SHEETS.items():
        if len(s["cells"]) > s["cols"] * s["rows"]:
            sys.exit(f"{sheet}: its cells do not fit its grid")
        for cell in s["cells"]:
            if cell is None:
                continue
            if sheet in LONG_SUPERSEDED:
                continue
            if cell in asked and not (s.get("second") or s.get("redraw") or s.get("again")
                                      or s.get("short") or s.get("retry")):
                sys.exit(f"{sheet} and {asked[cell]} both draw {cell}")
            if s.get("second") and cell not in asked:
                sys.exit(f"{sheet} is a second try of {cell}, which no sheet drew first")
            asked[cell] = sheet
    for name in LONG_CORNER_TOO:
        if LONG_OBJECTS[name][0] == "ell":
            sys.exit(f"{name} is a corner piece already")
        for way in (f"{w}{v}" for v in (1, 2) for w in CORNER_WAYS):
            if (name, way) not in asked:
                sys.exit(f"no sheet asks for {name} {way}")
    for name, (shape, _, _, _, _, _) in LONG_OBJECTS.items():
        ways = ([f"{w}{v}" for v in (1, 2) for w in CORNER_WAYS] if shape == "ell"
                else ["h1", "v1", "h2", "v2"])
        first = "ne1" if shape == "ell" else "h1"
        for way in ways:
            have = (name, way) in asked
            if way == first and name in LONG_DRAWN:
                if have and name not in LONG_VEHICLES and name not in replaced:
                    sys.exit(f"{name} {way} is asked for again; it is the drawing in use")
            elif not have:
                sys.exit(f"no sheet asks for {name} {way}")


def long_file(name, way):
    return f"{name.replace(' ', '_')}_{way}"


def long_cell_text(name, way):
    shape, _, _, _, one, two = LONG_OBJECTS[name]
    variant = one if way.endswith("1") else two
    which = f"{name.upper()}, VARIANT {way[-1]} ({variant})"
    squares = {"two": "two", "three": "three"}.get(shape)
    if way[:2] in CORNER_WAYS:
        empty = WAY_WORDS[way[:2]]
        return (f"{which}, CORNER PIECE with the {empty} quarter of the cell EMPTY: the L "
                "fills the other three quarters")
    if way[0] == "h":
        ratio = "TWICE" if shape == "two" else "THREE TIMES"
        return (f"{which}, HORIZONTAL: lying left to right over {squares} squares, a wide "
                f"drawing {ratio} as wide as it is tall, filling the width of the cell")
    if way[0] == "v":
        ratio = "TWICE" if shape == "two" else "THREE TIMES"
        return (f"{which}, VERTICAL: running top to bottom over {squares} squares, a tall "
                f"drawing {ratio} as tall as it is wide, filling the height of the cell")
    empty = WAY_WORDS[way[:2]]
    return (f"{which}, CORNER PIECE with the {empty} quarter of the cell EMPTY: the L "
            "fills the other three quarters")


def long_sheet_prompt(sheet):
    s = LONG_SHEETS[sheet]
    cols, rows, names = s["cols"], s["rows"], s["names"]
    corner = s.get("corner", LONG_OBJECTS[names[0]][0] == "ell")
    second = s.get("second", False)
    redraw = s.get("redraw", False)
    short = s.get("short", False)
    drawings = len([c for c in s["cells"] if c is not None])
    listed = ", ".join(n.upper() for n in names[:-1]) + (
        (" and " if len(names) > 1 else "") + names[-1].upper())
    about = []
    for name in names:
        shape, sit, _, look, one, two = LONG_OBJECTS[name]
        size = {"two": "TWO squares in a line", "three": "THREE squares in a line",
                "ell": "THREE squares round a corner (an L)"}[shape]
        if name in LONG_CORNER_TOO and corner:
            size = ("here as a CORNER PIECE, THREE squares round a corner (an L); it also "
                    "exists as a straight run, which is on the reference sheet")
            look = look + ". " + LONG_CORNER_TOO[name]
        if second and name in LONG_STANDING_LOOK:
            look = look + ". " + LONG_STANDING_LOOK[name]
        if short and name in LONG_SHORT_LOOK:
            look = look + ". " + LONG_SHORT_LOOK[name]
        kind = ("A PERSON CAN BE ON IT: draw it LIGHT, WARM, low and rounded, and give "
                "EACH of its squares a plain, flat, empty place in its middle, big enough "
                "to carry a round token" if sit else
                "IT BLOCKS ITS SQUARES, nobody can be on it: draw it solid and full, its whole top "
                "taken up, so that there is plainly no room to stand; in medium warm colours, no darker than the rest of the furniture")
        first = (f"Variant 1 has the colours of the one ALREADY DRAWN and shown on the "
                 f"reference sheet ({one}). "
                 if second or short or s.get("retry") or (name in LONG_CORNER_TOO and corner)
                 else
                 f"Variant 1 has the COLOURS of the one already in the game ({one}), but "
                 "NOT its view: that one is a flat plan from above and is replaced. "
                 if redraw else
                 f"Variant 1 is the one ALREADY DRAWN and shown on the reference sheet "
                 f"({one}): copy it exactly, the same colours and details. "
                 if name in LONG_DRAWN else f"Variant 1: {one}. ")
        about.append(f"- {name.upper()} - {size}. {look[0].upper() + look[1:]}. {kind}. "
                     f"{first}Variant 2: {two}.")
    reference = (
        ("THIS SHEET IS A SECOND TRY of the LYING drawings of some vehicles; their "
         "standing drawings are in the game and are not asked for. Attach `objects_long_30` "
         "(tractor and sleigh) and `objects_long_31` (bus and canoe), the sheets they came "
         "on: copy the vehicles there exactly, the same view from the front and above, the "
         "same colours, details and pixels, and change ONLY their proportions. What went "
         "wrong the first time: "
         + "; ".join(dict.fromkeys(f"the lying {name}: {why}"
                                   for (name, _), why in LONG_SHORT_AGAIN.items()))
         + ". A lying drawing must be as long as its squares: the cutter fits it to the "
         "height of one square, so a short drawing leaves the end squares bare.")
        if short else
        ("Attach `objects_long` and `objects_long_2`, the sheets already in the game, as "
         "references: they show these objects as they are in the game. "
         + ("Attach `objects_long_4` and `objects_long_9` too. " if second else "")
         + ("THIS SHEET IS A SECOND TRY of some drawings of these objects. What went "
            "wrong the first time: "
            + " ".join(dict.fromkeys(
                f"the {'standing' if way[0] == 'v' else 'lying'} {name}: {why}."
                for (name, way), why in {**LONG_UNUSABLE, **LONG_SHORT}.items()))
            + " Do not repeat that; follow the description of each object below "
            "exactly. Same pixel style, outline and colours as the drawings on the "
            "reference sheets."
            if second else
            "Every drawing here is THAT object, as a corner piece: the same style, the "
            "same colours, the same level of detail, the same size of pixels."))
        if second or (names[0] in LONG_CORNER_TOO and corner) else
        "THIS SHEET DRAWS VEHICLES AGAIN, IN THE VIEW OF THE GAME'S FURNITURE. The game "
        "has them as flat plans seen from straight above, and beside furniture that is "
        "seen from the front they look wrong. Attach `objects_long_18` (a piano and a pool "
        "table) and `objects_long_13` (a corner desk): THAT is the view wanted, the top "
        "seen from above with a front face below it, and the same chunky pixels, dark "
        "outline, flat shading and light. Attach `objects_wide` only for what the "
        "vehicles are and their colours; do NOT copy its top-down view."
        if redraw else
        "Attach `objects_wide` and `objects_long`, the sheets already in the game, as "
        "references. " + (
            "They show variant 1 of each object on this sheet, lying left to right"
            + (" (the corner pieces with the top-right quarter empty)" if corner else "")
            + ". Every drawing here is THAT object again: the same style, the same view, "
            "the same level of detail, the same size of pixels."
            if s["drawn"] else
            "The objects on this sheet are NEW, but they belong beside those: the same "
            "chunky pixels, the same dark outline, the same flat shading, the same light, "
            "the same level of detail."
            + (" Attach `places_wide` too: it shows variant 1 of the rickshaw."
               if "rickshaw" in names else "")
            + (" Attach " + " and ".join(f"`{n}`" for n in LONG_SHEET_AGAIN[sheet][1])
               + " too: the corner sofa and the corner desk there are seen exactly as "
               "this object must be." if sheet in LONG_SHEET_AGAIN else "")))
    if s.get("waiting"):
        # The places that wait (2026-12-01): new objects, drawn from the first
        # in the view the furniture and the vehicles came back well in.
        reference = (
            "The objects on this sheet are NEW, for places of the game that are still being "
            "made, but they stand beside the objects already drawn and must look as if they "
            "came from the same hand. Attach `objects_long_18` (a piano and a pool table) "
            "and `objects_long_13` (a corner desk) as references: THAT is the view wanted, "
            "the top seen from above with a front face below it, and the same chunky pixels, "
            "dark outline, flat shading, light from the top left and size of a square. "
            + ("Attach `objects_long_31` too: the bus there is a vehicle in this view, and "
               "the tram is drawn the same way, the same length for three squares. "
               if "tram" in names else "")
            + ("Attach `places_objects_2` too: it shows the standing pillar that the fallen "
               "pillar is. " if "fallen pillar" in names else "")
            + ("Attach `objects_long_2` too: it shows the wooden fence and the long bench, "
               "which the barrier must NOT look like. " if "barrier" in names else "")
            + ("Attach `objects_long_17` too: it shows the flower bed, which the planter must "
               "NOT look like. " if "planter" in names else "")).rstrip()
    reference = s.get("reference", reference)  # a sheet that says its own (12.14)
    if corner:
        ways = (
            "FOUR WAYS ROUND. A corner piece covers three squares of a 2 x 2 block and "
            "leaves one quarter empty, and it can stand four ways round in a room: with "
            "the empty quarter at the top right, top left, bottom right or bottom left. "
            "The game does NOT rotate pictures, so EACH way round is its own drawing. All "
            "four show the SAME object, turned in the room and drawn again from the same "
            "camera, with the light still coming from the top left. They are NOT one "
            "picture rotated or mirrored: what was the back stays the back, and anything "
            "seen from the front keeps its front towards the bottom of the cell.")
    else:
        ways = (
            "HORIZONTAL AND VERTICAL ARE TWO DRAWINGS. An object can lie left to right in "
            "a room or run top to bottom. The game does NOT rotate pictures, so each "
            "direction is its own drawing. The VERTICAL drawing is the SAME object as the "
            "horizontal one, turned a quarter turn in the room and drawn again from the "
            "same camera, with the light still coming from the top left. It is NOT the "
            "horizontal picture rotated: anything seen from the front keeps a front face "
            "towards the bottom of the cell, and things lying on it stay upright.")
    items = [None if c is None else long_cell_text(*c) for c in s["cells"]]
    items += [None] * (cols * rows - len(items))
    if corner:
        fill = (
            "- A CORNER PIECE is drawn inside a SQUARE, as wide as the cell's shorter "
            "side and centred in the cell. Think of that square as 2 x 2 quarters; the L "
            "covers three of them and both its arms are exactly HALF THE SQUARE thick, so "
            "the object is three equal squares. The fourth quarter, "
            "the one named in the list, stays plain white. The outer sides of the L reach "
            "almost to the cell's sides, with a small margin.\n"
            + ("- THE FENCE IS THE EXCEPTION to the thick arms: its arms are as thin as a "
               "fence is, and run along the outer sides of the L, as described above.\n"
               if "fence" in names else ""))
    else:
        fill = (
            "- A HORIZONTAL drawing is a wide strip across the middle of its cell, "
            "reaching almost from the left side to the right side; the cell stays white "
            "above and below it. A VERTICAL drawing is a tall strip down the middle of its "
            "cell, reaching almost from top to bottom; the cell stays white to its left "
            "and right.\n"
            "- An object of two squares is exactly TWICE as long as it is thick, one of "
            "three squares exactly THREE TIMES. Cut into squares, every square holds an "
            "equal part of it.\n")
    return (
        head(f"{NUMBER_WORDS.get(drawings, str(drawings))} drawings of LARGE OBJECTS "
             f"({listed}), each covering several squares of the map,")
        + "WHAT THESE ARE FOR\n\n"
        "Most objects of the game fill one map cell. These are bigger: each covers TWO or "
        "THREE neighbouring cells. The game treats every cell of an object separately, so "
        "an object must be spread EVENLY over its cells: cut into squares, every square "
        "holds an equal part of it, no square is nearly empty, and each part still reads "
        "as part of that object when seen alone.\n\n"
        f"{ways}\n\n"
        "TWO VARIANTS. Each object is drawn in two variants, so that two rooms do not look "
        "the same. Both variants are the SAME KIND of thing, the same size and the same "
        "shape: the player must read the same word for both. They differ in colour and in "
        "one or two details, as listed.\n\n"
        f"{reference}\n\n"
        "THE VIEW. Each object says how it is seen. FROM STRAIGHT ABOVE is a flat plan "
        "view, with no front and no side face. FROM THE FRONT AND ABOVE is the view of the "
        "game's furniture: mostly the top, and below it a low front face. Keep to the view "
        "given for the object in all its drawings. "
        + (f"THIS SHEET IS A SECOND TRY: {LONG_SHEET_AGAIN[sheet][0]}; every drawing here "
           "must show the front face and what stands up. " if sheet in LONG_SHEET_AGAIN
           else "")
        + "No cast shadow under anything"
        + (", except the narrow ground shadow the fence asks for"
           if "fence" in names and (second or corner) else "")
        + (": the pool tables of the reference sheet have a grey shadow under them, which "
           "is NOT wanted here" if redraw or s.get("waiting") else "") + ".\n\n"
        "THE OBJECTS\n\n" + "\n".join(about) + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- The cells are all of ONE size, and each holds ONE drawing, centred. What "
        "matters is that EACH DRAWING HAS ITS TRUE SHAPE (a lying drawing of two squares "
        "is twice as wide as tall, a corner piece is as wide as it is tall) and that all "
        "drawings are at one scale; a drawing is never stretched to the shape of its cell. "
        "NOTHING touches a grid line.\n"
        + fill
        + "- All drawings on the sheet are at ONE scale: a square of an object is the same "
        "size in every cell.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, no pure white "
        "inside a drawing.\n"
        + ("- Each corner piece has its empty quarter where the list says"
           + ("" if "fence" in names else ", and arms half the cell thick")
           + ".\n- The four ways round are four drawings of one "
           "object, not one picture turned.\n" if corner else
           "- Horizontal drawings are wide strips, vertical drawings tall strips, of the "
           "right length for two or three squares.\n- A vertical drawing is the object "
           "turned and drawn again, not the horizontal picture rotated.\n")
        + "- Variant 2 is the same kind of object as variant 1 in other colours.\n"
        "- What a person can be on is light and has a free flat place on every square; "
        "what blocks is solid and full, and no darker than the rest.\n"
        "- No text, labels, numbers or arrows.\n"
    )


# Names the checks against lib/data/ let pass: they are on sheets of their
# own (objects_long and the sheets above), not on the one-square sheets.
LONG_NAMES = set(LONG_LOOKS) | {n for n in LONG_OBJECTS if n not in LONG_DRAWN}
# And the one-square kinds on sheets of their own: the ball basket (12.20; in
# settings.dart since aed3577, which this check refused) and the ruby round's.
LONG_NAMES |= set(rooms.ONE_ROOMS) | set(ruby.ONE_KINDS)


# ---------------------------------------------------------------------------
# The tile floor again, on its own (owner, 2026-12-01: "The square white-blue
# tiles are too big and make me confuse the game tiles with the kitchen
# tiles. The tiles pattern should be denser, smaller squares."). One image,
# cut to assets/art/floors/tile.png over the tile of the terrain sheet. The
# line for "tile" in FLOORS is left as it was: it is the prompt that made
# the terrain sheet in use. If terrain is ever drawn again, copy this look
# into FLOORS and drop this sheet.

FLOOR_TILE_PER_CELL = 6


def floor_tile_prompt():
    n = FLOOR_TILE_PER_CELL
    return (
        "Create ONE square pixel-art image of ONE FLOOR TILE PATTERN for the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT THIS IS FOR\n\n"
        "Every cell of the map has a floor. This image is the floor of kitchens, bathrooms and "
        "shops: it is drawn once on EVERY cell of such a room, copy beside copy. The floor "
        "used until now had four big checked tiles per cell, and a player took those big "
        "tiles for the cells of the puzzle itself. So the new floor has MANY SMALL TILES: the "
        "pattern must read as a fine, quiet texture, never as a second grid.\n\n"
        "WHAT TO DRAW\n\n"
        f"A pale cream-and-blue CHECKED TILE FLOOR seen from directly above: EXACTLY {n} small "
        f"square tiles across and {n} down ({n * n} tiles), all the same size, in two colours "
        "that alternate like a chessboard: a pale CREAM and a pale, soft BLUE. Thin joints "
        "between the tiles, only a little darker than the tiles. Nothing else: no furniture, "
        "no mat, no drain, no stains, no shadow.\n\n"
        "RULES\n\n"
        "- LOW CONTRAST: the cream and the blue are close to each other in lightness, so the "
        "check is gentle. No dark tile, no dark joint, no strong outline. (The dark-outline "
        "rule of the art style is for objects, not for this floor.)\n"
        "- LIGHT: the whole floor is pale, about as light as pale sand. Cream pawns and "
        "dark-outlined objects stand on it and must be seen at a glance.\n"
        "- QUIET: every tile is plain. At most a faint speckle; no pattern inside a tile, no "
        "large feature, nothing that could be mistaken for an object.\n"
        "- SEAMLESS: copies of the image are laid side by side in all four directions and the "
        "pattern must run on without a break. So the image holds WHOLE tiles only, its four "
        f"edges run along tile joints, and because {n} is an even number the colours keep "
        "alternating across every edge: the top-left tile is cream, the top-right tile is "
        "blue.\n"
        "- The image is FILLED EDGE TO EDGE with the floor: no margin, no border, no frame, no "
        "white, no transparent pixels, no grid lines of any other colour.\n"
        "- ONE square image, 1024 x 1024 pixels. No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        f"- {n} x {n} small tiles, all equal, whole tiles only, cream and pale blue.\n"
        "- Squint at it: it reads as one pale, even surface, not as a board.\n"
        "- Laid beside copies of itself, no seam shows.\n"
    )


# ---------------------------------------------------------------------------
# Six more lost things for Christmas (owner, 2026-12-01: the Christmas pack
# grows from 100 to 500 cases and needs more to lose). The first four are on
# the christmas_people sheet (CHRISTMAS_LOST); these are on a sheet of their
# own and are cut the same way, to assets/art/christmas/<name>.png. The name
# is the rule of christmasTokenName in lib/widgets/art.dart: "lost_", then
# the thing in lower case with its spaces as underscores.

CHRISTMAS_LOST_MORE = [
    ("lost_mitten", "the lost MITTEN: one knitted mitten in bright BLUE with a cream cuff and "
     "a cream snowflake on its back, thumb to the side"),
    ("lost_candy_cane", "the lost CANDY CANE: one fat candy cane with RED and CREAM stripes, "
     "hooked at the top, with a small green bow on its stem"),
    ("lost_snow_globe", "the lost SNOW GLOBE: a round glass ball in PALE BLUE with a tiny "
     "green fir tree and a few snow dots inside, on a dark wooden base"),
    ("lost_stocking", "the lost STOCKING: one Christmas stocking in GREEN with a cream fur "
     "cuff and a red heel and toe"),
    ("lost_wreath", "the lost WREATH: a round ring of DARK-GREEN fir twigs with red berries "
     "and one big red bow at the bottom; the middle of the ring is empty"),
    ("lost_toy_train", "the lost TOY TRAIN: one small wooden toy locomotive seen from the "
     "side, RED with a yellow cab, a dark funnel and four dark wheels"),
]

# One more (owner, the evening of 2026-12-01): reindeer joined the cast, so
# the lost reindeer is retired as a thing to lose and a toy drum takes its
# place among the ten. lost_reindeer.png stays on disk, unused. The drum is
# one drawing on a sheet of its own, cut like a sheet of one cell.
CHRISTMAS_LOST_2 = [
    ("lost_toy_drum", "the lost TOY DRUM: one small toy drum seen from the front and a "
     "little from above, with a cream skin on top, a RED body with gold zigzag cords "
     "between two blue rims, and two wooden drumsticks crossed on top"),
]

MODEL_DART = ROOT / "lib" / "engine" / "model.dart"


def check_lost():
    """Everything the game can lose at Christmas must have a drawing here.
    A drawing for a thing the game cannot lose yet is allowed: the art is
    asked for before the cases that use it are made."""
    text = MODEL_DART.read_text(encoding="utf-8")
    block = re.search(r"lostThings\s*=\s*<String>\[(.*?)\];", text, flags=re.S)
    things = re.findall(r"'([^']+)'", block.group(1)) if block else []
    if not things:
        sys.exit(f"{MODEL_DART}: no `lostThings` found - has the format changed?")
    drawn = {n for n, _ in CHRISTMAS_LOST + CHRISTMAS_LOST_MORE + CHRISTMAS_LOST_2}
    missing = [t for t in things if "lost_" + t.lower().replace(" ", "_") not in drawn]
    if missing:
        sys.exit(f"no drawing for the lost things {missing}: add them to CHRISTMAS_LOST_MORE")


def christmas_lost_prompt():
    items = [look for _, look in CHRISTMAS_LOST_MORE]
    return (
        head("six LOST THINGS for Christmas")
        + "WHAT THESE ARE FOR\n\n" + CHRISTMAS_NOTE
        + "In each Christmas puzzle ONE thing has gone missing and lies hidden on the map; the "
        "puzzle is to find who was alone with it. Four lost things are already drawn (the "
        "reindeer, the present, the star and the sleigh bell in the bottom row of the "
        "`christmas_people` sheet - attach that sheet as a reference). These are SIX MORE, in "
        "exactly the same style, at the same scale and drawn the same way: one object alone, "
        "large in its cell, seen from the front and slightly from above.\n\n"
        "Each thing is drawn on one cell of the map, on snow, ice, straw, wood or carpet and "
        "sometimes on top of a chair or a rug, at the size of a pawn. It is an OBJECT, not a "
        "pawn: it has NO base, NO medallion, NO letter and NO face.\n\n"
        "WHAT TO DRAW - 6 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, 3)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 3 COLUMNS x 2 ROWS\n\n"
        f"{grid_text(3, 2)}\n"
        "- Each drawing is centred in its cell and fills about 70% of it. Strong simple shapes "
        "and one main colour each, so that the six cannot be confused with each other, or "
        "with the four lost things already drawn, at 30 pixels.\n\n"
        "FINAL CHECK\n\n"
        "- 3 x 2 cells, thin black grid, white background, no pure white inside a drawing "
        "(snow, fur cuffs and stripes are cream or very pale blue).\n"
        "- Each drawing can be named at 30 pixels: a mitten, a candy cane, a snow globe, a "
        "stocking, a wreath, a toy train.\n"
        "- One object per cell; no hands, no people, no letters, no numbers.\n"
    )


def christmas_lost_2_prompt():
    look = CHRISTMAS_LOST_2[0][1]
    return (
        head("ONE LOST THING for Christmas, a toy drum,")
        + "WHAT THIS IS FOR\n\n" + CHRISTMAS_NOTE
        + "In each Christmas puzzle ONE thing has gone missing and lies hidden on the map; "
        "the puzzle is to find who was alone with it. Nine lost things are already drawn "
        "(a present, a star, a sleigh bell, a mitten, a candy cane, a snow globe, a "
        "stocking, a wreath and a toy train). This is ONE MORE, in exactly the same style "
        "and at the same scale. Attach `christmas_lost`, the sheet with six of them, as "
        "the reference: the same chunky pixels, the same dark outline, the same size of "
        "drawing.\n\n"
        "The thing is drawn on one cell of the map, on snow, ice, straw, wood or carpet, "
        "at the size of a pawn. It is an OBJECT, not a pawn: it has NO base, NO medallion, "
        "NO letter and NO face.\n\n"
        f"WHAT TO DRAW\n\n{look[0].upper() + look[1:]}.\n\n"
        "IMAGE LAYOUT\n\n"
        "- ONE square image holding this ONE drawing and nothing else. No grid lines, no "
        "frame.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw "
        "NO floor and NO shadow. NO PURE WHITE inside the drawing (the drum skin is "
        "cream), and a dark 1-2 pixel outline all the way round.\n"
        "- The drum is centred and fills about 70% of the image.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        "- One toy drum with two drumsticks, alone, white background.\n"
        "- It can be named at 30 pixels and is not mistaken for a present or a bell.\n"
    )


# ---------------------------------------------------------------------------
# The festive carpet again, on its own (owner, 2026-12-01: "a prompt to fix
# the red carpet with stars, because its red color is too bright so that you
# can't see clearly objects placed on top of it."). One image, cut to
# assets/art/floors/festive_carpet.png over the one of the christmas_terrain
# sheet, as floor_tile is cut over the tile floor. The carpet in use
# measures (209, 82, 79): light enough for the brightness check, but a
# strong pure red, on which the red sack, Santa and the fireplace are lost.
# The line for it in CHRISTMAS_FLOORS is left as it was: it is the prompt
# that made the sheet in use.

CARPET_PER_CELL = 6


def floor_festive_carpet_prompt():
    n = CARPET_PER_CELL
    return (
        "Create ONE square pixel-art image of ONE CARPET PATTERN for the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT THIS IS FOR\n\n" + CHRISTMAS_NOTE
        + "Every cell of the map has a floor. This image is the carpet of the parlour and of "
        "the wrapping room at Christmas: it is drawn once on EVERY cell of such a room, copy "
        "beside copy, and objects and characters stand on top of it. The carpet used until "
        "now was a strong bright red with cream stars. It was too loud: a red sack of toys, "
        "Santa in his red suit, a brick fireplace and a dark table all sank into it, and the "
        "player could not see clearly what stood on a square. So the new carpet keeps the "
        "idea - a festive carpet with small stars - but is PALE, MUTED AND QUIET.\n\n"
        "WHAT TO DRAW\n\n"
        "A soft carpet seen from directly above, in a pale DUSTY ROSE: a faded, greyed, "
        "milky pink-red, like a red carpet washed a hundred times, or like strawberry ice "
        "cream with a little grey in it. As a guide, a colour near #DDB0AA; NOT red, NOT "
        "crimson, NOT hot pink. On it, a regular pattern of small motifs only a little "
        f"lighter than the carpet (a warm cream-pink, near #EBCFC6): EXACTLY {n} across and "
        f"{n} down ({n * n} motifs), evenly spaced, alternating like a chessboard between a "
        "small eight-pointed STAR and a tiny DIAMOND DOT. A faint woven texture of the same "
        "colours. Nothing else: no furniture, no border, no fringe, no stains, no shadow.\n\n"
        "RULES\n\n"
        "- PALE: the whole carpet is a light colour, about as light as pale sand, much "
        "lighter than a red sack or a brick. Imagine a bright red object, a dark-brown table "
        "and a cream face each laid on it: all three must stand out at once.\n"
        "- MUTED: low saturation. If the carpet looks like a clear, strong red or pink, it "
        "is wrong; it should look faded and a little grey. Strong red belongs to the objects "
        "that stand on it, not to the floor.\n"
        "- LOW CONTRAST: the stars are only slightly lighter than the carpet, so they are "
        "seen when looked for and never catch the eye. No dark star, no white star, no gold "
        "star, no dark line and no strong outline anywhere. (The dark-outline rule of the "
        "art style is for objects, not for this floor.)\n"
        "- SMALL AND MANY: a star is small, about a tenth of the image wide, with clear "
        "carpet round it. The pattern must read as a fine, even texture and never as a "
        "second grid of squares on top of the squares of the puzzle.\n"
        "- SEAMLESS: copies of the image are laid side by side in all four directions and "
        "the pattern must run on without a break. So every motif is WHOLE and the motifs "
        "sit in the middles of an even grid: half a gap of plain carpet lies between the "
        f"outer motifs and each edge of the image, and because {n} is an even number the "
        "stars and the dots keep alternating across every edge: the top-left motif is a "
        "star, the top-right motif is a dot.\n"
        "- The image is FILLED EDGE TO EDGE with the carpet: no margin, no border, no frame, "
        "no white, no transparent pixels, no grid lines.\n"
        "- ONE square image, 1024 x 1024 pixels. No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n"
        f"- {n} x {n} small motifs, stars and dots alternating, all whole.\n"
        "- Squint at it: it reads as one pale, even, dusty-rose surface. No red.\n"
        "- A red object, a dark object and a cream object would each be seen on it at once.\n"
        "- Laid beside copies of itself, no seam shows.\n"
    )


# ---------------------------------------------------------------------------
# One-square objects of nature and of the rooms (owner, 2026-12-01, on a
# forest whose area "Pines" showed the round bush: "if it's called Pines
# then it should be a pine tree"). Sheet `objects_nature`, cut to
# assets/art/objects/<name>.png. The pine tree is the owner's; the other
# seven were proposed by the room audit of 2026-12-01 and APPROVED by the
# owner the same day. (name, a person can be on it, what to draw). The grid follows the count: one drawing alone has no grid, then
# 2 x 2, 3 x 2, 4 x 2.
#
# The game has three other trees and a bush, and the new ones must not be
# confused with them: `tree` (a round leafy crown on a bare trunk),
# `fir tree` (the decorated Christmas tree in a tub: baubles, garland, a
# star) and `bush` (round, low, small red berries, no trunk).
NATURE_OBJECTS = [
    ("pine tree", False,
     "a PINE TREE: a wild forest conifer, tall and narrow, a pointed CONE made of three or "
     "four ragged tiers of DARK blue-green needle branches that droop a little at their "
     "tips, each tier wider than the one above, the lowest tier not reaching the ground; "
     "under it a short straight red-brown TRUNK stands on the ground, with two or three "
     "brown pine cones among the branches. It must be told at a glance from the other "
     "trees of the game: it is NOT the round leafy tree (that one has a broad round "
     "light-green crown; the pine is a dark pointed triangle), it is NOT a Christmas tree "
     "(NO baubles, NO garland, NO star, NO lights, NO snow, NO pot or tub: nothing "
     "decorates it, because the same drawing stands in a summer forest and in a snowy "
     "wood), and it is NOT a bush (it is tall, pointed and has a trunk)"),
    ("apple tree", False,
     "an APPLE TREE: a small round leafy tree, the same size and the same short brown "
     "trunk as the tree on the reference sheet, with eight or nine big clear RED APPLES "
     "spread over its green crown; the apples are what tells it from the plain tree, so "
     "they are large and bright"),
    ("flower bush", False,
     "a FLOWER BUSH: a low round green bush covered in LARGE open ROSES, pink and red, each "
     "rose a round flower several pixels across with a darker centre; it must not look "
     "like the bush on the reference sheet, which has small red berries: here the flowers "
     "are big and take up half of the bush"),
    ("dune", False,
     "a DUNE: a small steep hill of pale sand with a darker sandy shaded side and a few "
     "tufts of long green-yellow beach grass on its top, standing up from the ground like "
     "a mound"),
    ("duck", False,
     "a DUCK seen from the side, swimming, facing right: a mallard with a dark-green head, "
     "a yellow beak, a brown-and-grey body and a cream ring at the neck, with a small ring "
     "of pale-blue ripples under it"),
    ("swim ring", True,
     "a SWIM RING: a red-and-cream striped inflatable ring floating flat, seen from above "
     "and slightly in front, with a thin pale-blue ripple round it. A PERSON CAN BE ON IT, "
     "so it is LOW, FLAT and LIGHT, unlike the others on this sheet, and its middle is a "
     "plain flat place"),
    ("beach ball", False,
     "a BEACH BALL: one big inflatable ball in broad coloured segments, red, yellow, blue "
     "and cream, meeting at a small round cap on top"),
    ("paint pot", False,
     "a PAINT POT: an open grey tin of bright RED paint, with a wooden brush lying across "
     "its top and one red drip running down its side"),
]

# One object drawn again on its own (proposed by the room audit of
# 2026-12-01, approved by the owner the same day): the `shelf` of objects_indoor is drawn as a
# bookcase full of books, the same thing as the two-square `bookcase`. The
# new one is a plain shelf unit of stores. Sheet `objects_shelf`, cut over
# assets/art/objects/shelf.png.
SHELF_AGAIN = (
    "a SHELF: a plain open wooden shelf unit of three boards, standing upright, seen from "
    "the front and slightly above, filled with STORES: cardboard boxes, glass jars with "
    "lids, round tins and a folded cloth, in several colours. NO BOOKS anywhere on it: it "
    "must not be taken for a bookcase")


# The checks against lib/data/ let these names pass, as they let the long
# objects pass: they are on a sheet of their own.
LONG_NAMES |= {name for name, _, _ in NATURE_OBJECTS} | {"bookshelf"}


def nature_grid():
    n = len(NATURE_OBJECTS)
    return (1, 1) if n == 1 else (2, 2) if n <= 4 else (3, 2) if n <= 6 else (4, 2)


def objects_nature_prompt():
    cols, rows = nature_grid()
    if len(NATURE_OBJECTS) > cols * rows:
        sys.exit("objects_nature holds at most eight objects")
    if (cols, rows) != (1, 1):
        items = [look for _, _, look in NATURE_OBJECTS]
        items += [None] * (cols * rows - len(items))
        on = [name for name, sit, _ in NATURE_OBJECTS if sit]
        purpose = BLOCK_RULE + (
            " ONE EXCEPTION on this sheet: the " + " and the ".join(on) + " can be stood "
            "on, so it is drawn low, flat and light, as its line says." if on else "")
        return (
            head(f"{NUMBER_WORDS.get(len(NATURE_OBJECTS), len(NATURE_OBJECTS))} MORE "
                 "OBJECTS, each filling one square,")
            + f"WHAT THESE ARE FOR\n\n{purpose}\n\n"
            "Attach `objects_outdoor`, the sheet already in the game, as the reference (it "
            "shows the round leafy tree and the bush with berries): the same chunky "
            "pixels, dark outline, flat shading, light from the top left and size of "
            "drawing.\n\n"
            f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
            f"{cells_text(items, cols)}\n\n"
            f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
            f"{grid_text(cols, rows)}\n"
            "- Each drawing is centred in its cell and fills about 80% of it. NOTHING "
            "touches a grid line.\n"
            "- All drawings share one scale and one viewpoint: seen from above and slightly "
            "in front, as in a classic top-down RPG.\n\n"
            "FINAL CHECK\n\n"
            f"- {cols} x {rows} equal cells, thin black grid, white background.\n"
            "- The pine tree is a dark pointed conifer with a trunk and NO decoration and "
            "no snow.\n"
            "- The apple tree shows big red apples; the flower bush big pink and red roses.\n"
            "- Every object is recognisable on its own at 40 pixels and cannot be mistaken "
            "for another object on this sheet or on the reference sheet.\n"
            "- No pure white inside anything (use cream); dark outlines everywhere.\n")
    look = NATURE_OBJECTS[0][2]
    return one_object_prompt(
        "ONE OUTDOOR OBJECT, a pine tree,",
        "A forest of the game has an area called PINES, and until now it showed a round "
        "bush. This is the tree that belongs there. Attach `objects_outdoor`, the sheet "
        "already in the game, as the reference (it shows the round leafy tree and the "
        "bush)", look,
        "- One dark-green pointed pine tree with a brown trunk, alone, white background.\n"
        "- No baubles, no star, no garland, no snow, no pot.\n")


def one_object_prompt(title, why, look, check):
    return (
        head(title)
        + f"WHAT THIS IS FOR\n\n{BLOCK_RULE}\n\n"
        f"{why}: the same chunky pixels, the same dark outline, the same flat shading, the "
        "same light from the top left, and the same size of drawing as the objects "
        "there.\n\n"
        f"WHAT TO DRAW\n\n{look[0].upper() + look[1:]}.\n\n"
        "It is seen from the front and slightly from above, standing upright. One "
        "object, alone.\n\n"
        "IMAGE LAYOUT\n\n"
        "- ONE square image holding this ONE drawing and nothing else. No grid lines, no "
        "frame.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw "
        "NO ground, NO shadow and NO scenery. NO PURE WHITE inside the drawing, and a "
        "dark 1-2 pixel outline all the way round.\n"
        "- The drawing is centred and fills about 80% of the image.\n"
        "- No text, labels or numbers.\n\n"
        "FINAL CHECK\n\n" + check
        + "- It can be named at 40 pixels.\n")


def objects_shelf_prompt():
    return one_object_prompt(
        "ONE INDOOR OBJECT, a shelf of stores,",
        "The shelf of the game was drawn full of books, and the game also has a bookcase: "
        "the two could not be told apart. This drawing replaces the shelf. Attach "
        "`objects_indoor`, the sheet already in the game, as the reference",
        SHELF_AGAIN,
        "- One shelf unit with boxes, jars and tins, alone, white background.\n"
        "- Not a single book on it.\n")


# The new one-square objects of the sixteen places that wait (room audit of
# 2026-12-01, output/room_audit_waiting_2026-12-01.md; docs/Art.md 12.13). All
# four block their square. Three are what a named room must show and nothing
# drawn shows: the Jungle's Waterfall, Winter Town's Clock Square, the Ski
# Slope's Ski Lift. The basket takes the place of Santa's toy sack in a market
# and a shed, and stands in a laundry. Sheet `objects_waiting`, cut to
# assets/art/objects/<name>.png. name -> (a person can be on it, look).
WAITING_ONE = [
    ("basket", False,
     "a BASKET: one round wicker basket with two handles, woven in warm honey-brown, a "
     "folded cream cloth lying in it; nothing else in it, so that it serves a market, a "
     "laundry and a shed alike. It must not look like the barrel, the crate or the plant pot "
     "of the reference sheet"),
    ("waterfall", False,
     "a WATERFALL: a small cliff of grey rock as tall as the cell, a ribbon of pale-blue "
     "water falling over its lip in white-cream streaks, and a round foaming pool at its "
     "foot with a few ferns at the sides. It reads at once as falling water, not as a "
     "fountain (the game's fountain is a round stone basin with a jet)"),
    ("clock", False,
     "a STREET CLOCK: a round clock face, cream with a dark rim and two black hands, NO "
     "numbers and NO letters on it (only twelve small dots), on top of a tall dark-green "
     "iron post with a decorated foot. It must not look like the street lamp post or the "
     "lantern post of the game: the top is a big round clock face, not a lamp"),
    ("ski lift", False,
     "a SKI LIFT: one tall grey steel pylon with a cross-bar at its top and a cable over "
     "its wheels, and below the cable one empty double CHAIR of the chairlift hanging on a "
     "bar, with a footrest; a little snow on the cross-bar"),
]

# The stall again (proposed by the room audit of the places that wait,
# 2026-12-01; a question for the owner, Q1): the `stall` of christmas_objects
# is drawn as a Christmas stall full of presents and a teddy bear, and the
# Flower Market, the Music Festival, the Cairo Bazaar and the Indian Street
# list it. The new one is a plain market stall that also fits the Christmas
# markets. Sheet `objects_stall`, cut over assets/art/objects/stall.png;
# generate it only if the owner says yes to Q1.
STALL_AGAIN = (
    "a MARKET STALL: a small wooden stall seen from the front and slightly above, with a "
    "red-and-cream striped awning on two wooden posts over a wooden counter, and on the "
    "counter and in front of it baskets and crates of red apples, oranges, green "
    "vegetables and a bunch of flowers. NO presents, NO toys, NO teddy bear, NO Christmas "
    "decoration: it must serve a flower market, a spice market and a Christmas market "
    "alike. No writing, no sign")

WAITING_ONE_SHEETS = ["objects_waiting", "objects_stall"]


def waiting_grid():
    n = len(WAITING_ONE)
    return (2, 2) if n <= 4 else (3, 2) if n <= 6 else (4, 2)


def objects_waiting_prompt():
    cols, rows = waiting_grid()
    items = [look for _, _, look in WAITING_ONE]
    items += [None] * (cols * rows - len(items))
    return (
        head(f"{NUMBER_WORDS.get(len(WAITING_ONE), len(WAITING_ONE))} MORE OBJECTS, each "
             "filling one square,")
        + f"WHAT THESE ARE FOR\n\n{MORE_NOTE}{BLOCK_RULE}\n\n"
        "Attach `objects_outdoor` and `places_objects_2`, sheets already in the game, as "
        "references: the same chunky pixels, dark outline, flat shading, light from the top "
        "left and size of drawing.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of it. NOTHING touches a "
        "grid line.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and slightly "
        "above, as in a classic top-down RPG, standing upright.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background.\n"
        "- The clock face has no numbers and no letters.\n"
        "- The waterfall is falling water over rock, not a fountain.\n"
        "- Every object is recognisable on its own at 40 pixels and cannot be mistaken for "
        "another object on this sheet or on the reference sheets.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere.\n")


def objects_stall_prompt():
    return one_object_prompt(
        "ONE OBJECT, a market stall,",
        "The stall of the game was drawn as a Christmas stall full of presents, and it also "
        "stands in a flower market, a spice market and a tea stall. This drawing replaces "
        "it. Attach `christmas_objects`, the sheet already in the game, as the reference "
        "(the stall is its last drawing): keep its size and its view",
        STALL_AGAIN,
        "- One market stall with a striped awning and fruit, vegetables and flowers, alone, "
        "white background.\n"
        "- No present, no toy, nothing of Christmas, no writing.\n")


# ---------------------------------------------------------------------------
# The interface in pixels, and the magnifying glass (owner, 2026-12-01:
# "let's also generate a magnifying glass ... Also please help me generate
# also the UI elements, that we could add in the game, in the same pixelated
# style"; asked which, she chose all four groups: buttons and icons, marks
# and badges, panels and frames, the solved flourish). Six sheets, cut to
# assets/art/ui/. The older sheet `ui` (in sprites/, never cut) is left as
# it is.
#
# NO TEXT in any of them: the game is in eight languages and writes every
# word itself. Two icons are the exception and say so: the one for "numbers
# on the grid" shows the digits 1 2 3 and the one for "letters" the letter
# A, which the game shows on its pieces in every language.
#
# Every sheet follows what came back well on 2026-12-01: white background,
# thin black grid, no pure white inside a drawing, one of the five ratios.

UI_PALETTE = (
    "COLOURS. The warm, limited palette of the game's objects: cream (near #F3E7CF) for "
    "anything light, never pure white; a dark warm brown-black (near #2B2320) for outlines; "
    "warm wood browns, brass gold (near #D9A441), a muted brick red (near #C8463C), a leaf "
    "green (near #5E9E4A), a soft teal-blue (near #4E8FA6). Flat fills with one darker tone "
    "for shading; no gradients, no glow, no soft shadow, no transparency.")

UI_NO_TEXT = (
    "NO TEXT. No letters, no words, no numbers, no signature anywhere on the image: the "
    "game is in eight languages and writes every word itself.")

# The magnifying glass. The game lays it over a square of the map so that
# what is under the lens shows through: a head, a wallet, a lost star, or the
# empty last square. So the lens must be EMPTY, and large: the round window
# a head is shown in (radius 0.47 of a square) must fit inside it. On a
# white sheet an empty lens cannot be told from a white one, and a glass
# drawn "transparent" comes back pale blue; so the inside of the lens is
# asked for in the mannequin's lime green, which the cutter clears.
#
# The geometry of the cut file, assets/art/ui/magnifier.png (the cutter puts
# the lens there, whatever the drawing's place; the game's agent reads these
# numbers in docs/Art.md 12.10). The image is square and stands for 2 x 2
# squares of the map; fractions of the image:
MAGNIFIER = dict(
    size=256,          # pixels: 128 to a square
    lens_x=0.35, lens_y=0.35,   # the middle of the lens
    lens_r=0.275,      # the INNER radius of the lens (0.55 of a square)
    rim=0.05,          # how thick the rim is asked for (0.10 of a square)
)

UI_ICONS_1 = [
    ("icon_hint", "HINT: a glowing LIGHT BULB, brass-gold glass with a dark screw base and "
     "three short rays"),
    ("icon_restart", "START AGAIN: one thick CIRCULAR ARROW, almost a full circle, with a "
     "clear arrow head, turning clockwise"),
    ("icon_menu", "MENU: THREE ROUND DOTS one above the other (a vertical ellipsis)"),
    ("icon_back", "BACK: one thick ARROW pointing LEFT, with a shaft"),
    ("icon_close", "CLOSE: a thick diagonal CROSS, like the letter x made of two bars, with "
     "square ends"),
    ("icon_next", "NEXT: one thick ARROW pointing RIGHT, with a shaft"),
    ("icon_more", "ONE MORE: a thick PLUS SIGN inside a ROUND RING"),
    ("icon_zoom_reset", "WHOLE MAP: a square FRAME made of four corner brackets, with four "
     "small arrows inside it pointing outwards to the corners"),
    ("icon_dice", "RANDOM: one DIE seen a little from above, cream with dark pips, showing "
     "five pips on its top and three on its side"),
    ("icon_glossary", "GLOSSARY: an OPEN BOOK seen from the front, cream pages with a few "
     "plain dark lines (no letters), a red cover showing at the edges"),
    ("icon_language", "LANGUAGE: a GLOBE, a round ball with three curved meridian lines and "
     "two parallels, teal-blue and cream"),
    ("icon_licences", "LICENCES: a SCROLL of paper, cream, rolled at top and bottom, with a "
     "few plain dark lines (no letters) and a small red wax seal"),
]
UI_ICONS_2 = [
    ("icon_grid_numbers", "NUMBERS ON THE MAP: a small GRID of 3 x 3 squares with the DIGITS "
     "1, 2 and 3 standing along its left side, one beside each row (these three digits are "
     "wanted: the only numbers on the sheet)"),
    ("icon_heads", "SHOW FACES: a simple round friendly FACE seen from the front, cream, "
     "with two dot eyes, a small smile and a tuft of brown hair, inside a dark ring"),
    ("icon_letters", "SHOW LETTERS: a round DISC in brick red with a dark ring and one bold "
     "cream capital LETTER A in its middle (this one letter is wanted: the only letter on "
     "the sheet)"),
    ("icon_sound_on", "SOUND ON: a LOUDSPEAKER seen from the side, pointing right, with "
     "three curved sound waves coming out of it"),
    ("icon_sound_off", "SOUND OFF: the same LOUDSPEAKER pointing right, with NO waves and a "
     "thick diagonal bar struck through it"),
]

UI_MARKS = [
    ("mark_badge_tick", "RIGHT: a round LEAF-GREEN DISC with a dark outline and a bold cream "
     "TICK (check mark) in it"),
    ("mark_badge_cross", "WRONG: a round BRICK-RED DISC with a dark outline and a bold cream "
     "diagonal CROSS in it"),
    ("mark_check_tick", "FITS: a bold TICK alone, leaf green with a dark outline, no disc"),
    ("mark_check_cross", "DOES NOT FIT: a bold diagonal CROSS alone, brick red with a dark "
     "outline, no disc"),
    ("mark_check_open", "OPEN: an EMPTY RING, a thick dark-brown circle line with a cream "
     "inside, nothing in it"),
    ("mark_wrong_place", "NOT HERE: a brick-red TRIANGLE with rounded corners, point up, "
     "with a dark outline and a cream exclamation stroke (a bar and a dot) in it"),
    ("mark_solved", "SOLVED: a brass-gold ROUND MEDAL with a dark outline, a bold dark-green "
     "TICK on it and two short red ribbon ends below"),
    ("mark_lock", "LOCKED: a small PADLOCK, brass-gold body with a dark keyhole and a grey "
     "shackle, closed"),
    ("mark_star", "STAR: one five-pointed STAR, brass gold with a dark outline and one "
     "lighter facet"),
]

# The panels: each ONE square panel with a plain flat middle and a decorated
# border and corners. The game stretches the middle and keeps the border
# (nine-slice), so nothing may be drawn in the middle. The cutter measures
# each border and writes the insets to assets/art/ui/panels.json.
UI_PANELS = [
    ("panel_card", "CARD: a sheet of pale cream PAPER with a thin dark 2-pixel border, "
     "slightly rounded corners, and a flat darker strip 3 pixels wide along its bottom and "
     "right edge as its shadow"),
    ("panel_card_selected", "CARD, SELECTED: the same paper card with a THICK border, 6 "
     "pixels, in brick red inside the dark outline"),
    ("panel_card_done", "CARD, DONE: the same paper card GREYED: pale warm grey paper, a "
     "thin grey-brown border, no red"),
    ("panel_hint", "HINT NOTE: a pale YELLOW NOTE of paper with a thin dark border, its "
     "top-right corner folded over as a small dog-ear, and a small red PIN head in its "
     "top-LEFT corner, sitting on the border (in the corner, not in the middle of an edge: "
     "the edges are stretched)"),
    ("panel_solved", "CERTIFICATE: a cream panel with a DOUBLE border, a dark outer line and "
     "a brass-gold inner line, and a small brass-gold ornament in each of the four corners"),
    ("panel_button", "BUTTON: a raised button, teal-blue, with a dark outline, rounded "
     "corners, a lighter strip along its top edge and a darker strip along its bottom edge"),
    ("panel_button_pressed", "BUTTON, PRESSED: the same button pushed in: a darker "
     "teal-blue, the darker strip along its TOP edge and the lighter one along its bottom"),
    ("panel_tab_selected", "TAB, SELECTED: a tab like the tab of a file folder, cream, with "
     "a dark border on its top and two sides, rounded top corners, and NO border along its "
     "bottom edge (it joins the page below)"),
    ("panel_tab", "TAB, NOT SELECTED: the same tab in a darker sand colour, with a dark "
     "border on all four sides"),
    ("panel_bar", "BOTTOM BAR: a strip of dark warm WOOD with a lighter line along its top "
     "edge and a dark outline: a wooden shelf seen from the front"),
    ("paper", "PAPER BACKGROUND, THE EXCEPTION ON THIS SHEET: a plain square of pale warm "
     "PAPER (near #EADFC8, clearly darker than white) with a very faint grain of slightly "
     "darker specks, and NO border, NO outline, NO corners, NO shadow: it is repeated side "
     "by side in all directions and must run on without a seam, so its four edges are "
     "plain paper like its middle"),
]

UI_SOLVED = [
    ("stamp_red", "an EMPTY RUBBER-STAMP MARK in brick RED: a wide rectangular frame with "
     "rounded corners, made of a thick outer line and a thin inner line, TILTED a little "
     "(its right end higher), with rough, broken, inky edges and a few missing specks as "
     "a real stamp leaves. The inside of the frame is EMPTY: the game writes its own words "
     "there"),
    ("stamp_green", "the SAME empty rubber-stamp mark in leaf GREEN, the same size and tilt"),
    ("burst_1", "BURST, FRAME 1 of 4: a few small pixel STARS and CONFETTI squares, brass "
     "gold, red, green and teal, packed in a small tight cluster at the very centre of the "
     "cell"),
    ("burst_2", "BURST, FRAME 2 of 4: the same stars and confetti flown a little outwards: "
     "a ring about half as wide as the cell"),
    ("burst_3", "BURST, FRAME 3 of 4: flown further out: a wide ring that nearly fills the "
     "cell, the pieces a little smaller"),
    ("burst_4", "BURST, FRAME 4 of 4: the last: only a few tiny pieces left, far out near "
     "the sides of the cell, the centre empty"),
    ("ribbon", "a small PRIZE RIBBON: a round brass-gold rosette with a red pleated rim and "
     "two red ribbon tails hanging down, with nothing written on it"),
]

# sheet -> (cols, rows, the pieces). The cutter reads this.
UI_SHEETS = {
    "ui_magnifier": (1, 1, [("magnifier", None)]),
    "ui_icons_1": (4, 3, UI_ICONS_1),
    "ui_icons_2": (3, 2, UI_ICONS_2),
    "ui_marks": (3, 3, UI_MARKS),
    "ui_panels": (4, 3, UI_PANELS),
    "ui_solved": (4, 2, UI_SOLVED),
}


def ui_magnifier_prompt():
    m = MANNEQUIN
    g = MAGNIFIER
    return (
        "Create ONE square pixel-art image of ONE MAGNIFYING GLASS for the game described "
        "below.\n\n"
        f"ABOUT THE GAME\n\n{GAME}\n\nART STYLE\n\n{STYLE}\n\n"
        "WHAT THIS IS FOR\n\n"
        "When a puzzle is nearly solved, a detective's magnifying glass pops up over one "
        "square of the map, and the thing that was looked for is seen THROUGH its lens: a "
        "face, a wallet, a lost star. The game lays this drawing on top of the map. So the "
        "LENS MUST BE EMPTY: there is no glass in it at all, only the rim, and what is "
        "under it shows through. On a white image an empty lens cannot be told from a "
        f"white one, so the inside of the lens is filled with ONE FLAT {m['name']} "
        f"({m['colour']}), which is removed afterwards by its colour.\n\n"
        "WHAT TO DRAW\n\n"
        "A classic detective's MAGNIFYING GLASS seen FLAT FROM THE FRONT, lying in the "
        "plane of the image (not tilted in space, no perspective):\n"
        "- THE RIM: a perfect ROUND RING of BRASS (gold with a darker gold shade and a "
        "dark outline on its outer and its inner edge), of even thickness all the way "
        f"round, about {u(g['rim'])} units thick when the image is 100 units wide.\n"
        f"- THE LENS: the round hole inside the rim. It is LARGE: its inner diameter is "
        f"about {u(2 * g['lens_r'])} units, more than half the image. It is filled with ONE "
        f"FLAT {m['name']} ({m['colour']}) and NOTHING ELSE: no glass, no blue tint, no "
        "reflection, no shine across it, no highlight streak, no cross-hair, no picture. "
        "The only thing allowed is ONE thin short pale-cream GLINT ARC lying right against "
        "the inner edge of the rim at the top left, no thicker than the rim's outline.\n"
        "- THE HANDLE: a straight handle of DARK WOOD with a short brass collar where it "
        "meets the rim, pointing DOWN AND TO THE RIGHT at 45 degrees. It is about as long "
        "as the lens is wide and about a fifth as thick as it is long, with a rounded "
        "end.\n"
        f"- PLACE: the middle of the lens is at about x = {u(g['lens_x'])}, y = "
        f"{u(g['lens_y'])} of the image (100 units wide and tall, measured from the top "
        "left), so the glass sits in the upper left and the handle runs towards the lower "
        "right corner and ends before it. The whole drawing has a clear white margin on "
        "all four sides.\n\n"
        f"NO GREEN ANYWHERE ELSE: the {m['name'].lower()} is inside the lens only. The rim, "
        "the collar and the handle use brass, gold, browns and the dark outline.\n\n"
        "ONE glass for every kind of puzzle: plain, no decoration, no ribbon, no paw "
        "print, no eye and no face behind it.\n\n"
        "IMAGE LAYOUT\n\n"
        "- ONE square image (aspect ratio 1:1) holding this ONE drawing and nothing else. "
        "No grid lines, no frame.\n"
        "- The background is plain solid WHITE (#FFFFFF); it is cut away afterwards. Draw "
        "NO floor and NO shadow. NO PURE WHITE inside the drawing, and a dark 1-2 pixel "
        "outline all the way round.\n"
        f"- {UI_NO_TEXT}\n\n"
        "FINAL CHECK\n\n"
        "- One magnifying glass, flat, round brass rim, dark wooden handle to the lower "
        "right, white background.\n"
        f"- The whole inside of the lens is one flat {m['name'].lower()}, with no glass "
        "effect; that green is nowhere else.\n"
        "- The rim is a true circle of even thickness; the lens is more than half the "
        "image wide.\n"
    )


def ui_sheet_prompt(sheet):
    cols, rows, pieces = UI_SHEETS[sheet]
    items = [look for _, look in pieces] + [None] * (cols * rows - len(pieces))
    n = len(pieces)
    count = NUMBER_WORDS.get(n, str(n))
    if sheet.startswith("ui_icons"):
        title = f"{count} BUTTON ICONS for the game's interface"
        what = (
            "The game's buttons have small ICONS instead of words. Each icon is shown about "
            "24 pixels wide, on a pale paper bar and also on a dark wooden bar, so it must "
            "read on BOTH: every icon is a bold simple shape with a LIGHT FILL (cream, or "
            "cream with one accent colour) and a DARK 2-pixel OUTLINE all the way round. "
            "Nothing thin, nothing detailed: if a part cannot be seen when the icon is 24 "
            "pixels wide, leave it out.\n\n"
            "ALL ICONS OF ONE FAMILY: the same outline weight, the same cream, the same "
            "roundness of corners, each centred in its cell and filling about 70% of it. "
            "No button shape, no disc and no square behind an icon unless the list asks "
            "for one."
            + ("\n\nThis is the second of two sheets of icons: attach the first, "
               "`ui_icons_1`, if it is made, and match it exactly." if sheet == "ui_icons_2"
               else ""))
        check = ("- Every icon is one bold shape with a cream fill and a dark outline, and "
                 "can be named at 24 pixels.\n")
    elif sheet == "ui_marks":
        title = f"{count} small MARKS AND BADGES for the game's interface"
        what = (
            "These are the small signs the game puts on its pieces and lists: right and "
            "wrong, fits and does not fit, solved, locked. They are shown VERY SMALL, down "
            "to 16 pixels, so each is ONE bold shape in one strong colour with a dark "
            "2-pixel outline, and its sign (a tick, a cross) is as thick as the outline "
            "allows. Right is GREEN, wrong is RED, everywhere, and a shape never relies on "
            "its colour alone: a tick and a cross are different shapes.\n\n"
            "Each is centred in its cell and fills about 70% of it. All of one family: the "
            "same outline weight and the same greens and reds.")
        check = ("- Every mark can be named at 16 pixels; ticks and crosses are thick.\n"
                 "- The light parts are cream, never pure white.\n")
    elif sheet == "ui_panels":
        title = f"{count} PANELS AND FRAMES for the game's interface"
        what = (
            "These are the backgrounds of the game's cards, buttons and bars. The game "
            "STRETCHES each of them to the size it needs: it keeps the border and the "
            "corners as they are drawn and stretches only the middle. So each panel is "
            "drawn as ONE SQUARE with:\n"
            "- a BORDER AND CORNERS that carry all the decoration, and are NARROW: no "
            "thicker than a tenth of the panel on any side;\n"
            "- a MIDDLE that is completely PLAIN: one flat colour from border to border, "
            "with no pattern, no shading, no lines, no picture and no fold. Anything drawn "
            "in the middle would be stretched and spoilt.\n\n"
            "Each panel is an exact SQUARE, centred in its cell and filling about 80% of "
            "the cell's shorter side; all are the same size. Sharp pixels, straight edges. "
            "A shadow, where one is asked for, is a FLAT darker strip that is part of the "
            "panel, never a soft or see-through shadow.")
        check = ("- Every panel is a square with a narrow border and a completely plain "
                 "flat middle.\n"
                 "- The paper background has no border at all and is not white.\n")
    else:
        title = "the SOLVED FLOURISH: two stamp marks, a burst in four frames and a ribbon,"
        what = (
            "When a puzzle is solved the game celebrates, gently: a rubber stamp is pressed "
            "onto the page, a small burst of stars flies out once, and a ribbon is shown. "
            "The game writes the words itself, in its own letters and in eight languages, "
            "so the stamp is an EMPTY FRAME.\n\n"
            "THE BURST is ONE small animation in FOUR FRAMES, cells 3 to 6, played once in "
            "that order: the same stars and confetti pieces fly outwards from the centre "
            "and fade. In all four frames the CENTRE OF THE BURST IS THE CENTRE OF THE "
            "CELL and the scale is the same, so that the frames can be laid on top of each "
            "other. No smoke, no flash, no rays: only small separate pixel pieces, each "
            "with a dark outline.")
        check = ("- Both stamps are empty frames with rough inky edges, the same shape, one "
                 "red, one green.\n"
                 "- The four burst frames share one centre and one scale and grow from a "
                 "tight cluster to a few far pieces.\n")
    return (
        head(title)
        + f"WHAT THESE ARE FOR\n\n{what}\n\n"
        f"{UI_PALETTE}\n\n"
        + (UI_NO_TEXT if sheet != "ui_icons_2" else
           "NO TEXT, with two exceptions named in the list: the digits 1 2 3 of the grid "
           "icon and the letter A of the letter icon. Nothing else is written anywhere.")
        + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(The words in capitals before each colon only say what the drawing means. Write "
        "NOTHING of them on the image.)\n\n"
        f"{cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{grid_text(cols, rows)}\n"
        "- One drawing per cell, centred. NOTHING touches a grid line.\n"
        + ("- (The arrows, the digits and the letter that the list asks for are drawings "
           "and are wanted. Nothing else is written or labelled.)\n"
           if sheet.startswith("ui_icons") else "")
        + "\nFINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, no pure white "
        "inside a drawing.\n"
        + check
        + "- No words anywhere.\n"
    )


# ---------------------------------------------------------------------------
# Sound effects (owner, 2026-12-01: "a prompt with the audio sfx that we
# could add, perhaps in a low-bitrate vintage computer style"; she chose the
# fuller set, about twenty effects and no music, and makes them with the
# text-to-sound-effect tool of ElevenLabs). The prompts are written to
# output/prompts/all_sfx_prompts.txt on every run; docs/Sound.md is the doc.
#
# ONE style for the whole set, said in every prompt, because the tool knows
# nothing of the other effects: SFX_STYLE. And one family of pitches, so
# that the effects sound like one instrument: "up" means good, forward,
# open, on; "down" means back, close, off; a flat low note means no.
#
# (file name without ending, seconds, when it plays, what to ask for). The
# style sentence is added to each.
SFX_STYLE = (
    "8-bit chiptune sound effect from a vintage home computer sound chip, square wave and "
    "noise channel only, low bitrate, dry, no reverb, no echo, no voice, no music, no "
    "background, one short effect and nothing after it, soft and friendly, for a cosy "
    "puzzle game")

SFX = [
    ("tap", 0.2, "a card or a square is touched",
     "One very short soft square-wave blip at a middle pitch, a single clean tick, flat "
     "pitch, quiet."),
    ("place", 0.3, "a piece is set down on a square",
     "A soft low click followed at once by one tiny rising blip, pitch going up a little, "
     "like setting a wooden game piece down."),
    ("lift", 0.3, "a piece is taken off a square",
     "One tiny blip falling in pitch, the mirror of a piece being set down, soft and "
     "short, ending low."),
    ("right", 0.5, "a piece turns out to be placed correctly",
     "Two short bright square-wave notes rising, the second a fifth higher than the "
     "first, a small happy confirm chime."),
    ("wrong", 0.4, "a piece turns out to be placed incorrectly",
     "One low soft square-wave buzz on a flat low note, short and muffled, gentle, not "
     "harsh, not an alarm."),
    ("hint_open", 0.4, "the hint lamp is pressed",
     "One bright high ping with a quick decay, like a light bulb switching on, pitch "
     "flat and high."),
    ("hint_step", 0.2, "the hint shows its next reason",
     "One tiny dry tick, a very short noise click with a faint mid-pitch blip, like a "
     "page marker."),
    ("hint_one_left", 0.6, "the hint has one square left",
     "A quick sparkle: four very short high notes running upwards fast, light and "
     "twinkling."),
    ("magnifier_pop", 0.4, "the magnifying glass pops into existence",
     "A round bubble pop followed by a fast chirp sliding up in pitch, playful."),
    ("magnifier_out", 0.4, "the magnifying glass pops away",
     "A fast chirp sliding down in pitch ending in a small soft pop, the reverse of a "
     "bubble popping up."),
    ("target_found", 0.8, "what was looked for is seen under the glass",
     "A warm three-note arpeggio going up, a major chord played one note after another, "
     "each note short and round, the last held a little."),
    ("case_solved", 1.4, "a case is solved",
     "A short happy victory jingle of six quick notes rising and ending on a high held "
     "note, cheerful and small, not a fanfare, not triumphant brass."),
    ("menu_open", 0.3, "the menu opens",
     "Two very quick soft notes going up, close together, light, like a drawer sliding "
     "open."),
    ("menu_close", 0.3, "the menu closes",
     "Two very quick soft notes going down, close together, light, like a drawer sliding "
     "shut."),
    ("button", 0.2, "any other button",
     "One short neutral square-wave click at a middle-low pitch, flat pitch, dry and "
     "plain."),
    ("toggle_on", 0.3, "a switch is turned on",
     "One short blip stepping up to a higher note, low then high, crisp."),
    ("toggle_off", 0.3, "a switch is turned off",
     "One short blip stepping down to a lower note, high then low, crisp."),
    ("zoom_in", 0.3, "the map is made larger",
     "One smooth short glide upwards in pitch, a quick rising slide, soft."),
    ("zoom_out", 0.3, "the map is made smaller, or shown whole",
     "One smooth short glide downwards in pitch, a quick falling slide, soft."),
    ("random_start", 0.8, "a random case is being made",
     "A dice rattle made of quick noise-channel clicks at uneven speed with tiny random "
     "pitch blips, slowing down at the end."),
    ("random_ready", 0.4, "the random case is ready",
     "One clear ready ping, a single bright mid-high note with a short decay, flat "
     "pitch."),
    ("error_blocked", 0.3, "a square nobody can stand on is touched",
     "One dull low thud on the noise channel, very short, muffled, like knocking on "
     "wood, no pitch."),
    ("lesson_next", 0.4, "the next page of a lesson",
     "A page turn: a short soft swish of filtered noise rising slightly, ending in one "
     "tiny blip."),
    ("language_switch", 0.5, "the language is changed",
     "Three quick notes, up then down then up, a small friendly warble, like saying "
     "hello."),
    ("cat_meow", 0.6, "a case is solved in the cats' telling",
     "A short cute mew: one square-wave note that bends up and then down in pitch like a "
     "kitten's meow, a single synthetic tone."),
    ("christmas_bell", 0.9, "a case is solved at Christmas",
     "A small sleigh-bell jingle: five fast bright high tinkling notes shaken twice, "
     "light and merry."),
    ("detective_sting", 1.0, "a case is opened in the detective telling",
     "Two mysterious low notes, the second a little lower than the first, slow, with a "
     "slight vibrato, curious rather than scary."),
    # The motions (owner, 2026-12-04, night: "maybe we would need a new
    # popping sound"; APP-UX-020). Heard several in a row, so very soft and
    # very short; played quieter still by the game (Sfx.volume).
    ("door_land", 0.3, "a door of the main page lands in its place (three in a row, "
     "one after the other)",
     "One soft round low pop with a tiny bounce, a muffled thump of a small wooden "
     "panel landing, pitch dropping slightly, very gentle."),
    ("board_land", 0.2, "an object lands on its square while a new board is drawn "
     "(up to a dozen in a row, quickly)",
     "One tiny very soft pop, a single small bubble pop at a mid pitch, extremely "
     "short and quiet, round, no click, no tail."),
    ("sparkle", 0.7, "sparkles burst from the find when a case is solved",
     "A light magical sparkle: a quick shimmer of five or six very high tiny notes "
     "scattered upwards and fading, airy and twinkling, soft."),
]

SFX_INTRO = """SOUND EFFECT PROMPTS (written by tool/write_sprite_prompts.py; docs/Sound.md)

FOR THE OWNER - how to use this file with the sound effect tool of ElevenLabs
(https://elevenlabs.io/sound-effects):

- ONE EFFECT PER PROMPT. Paste the text of one "Prompt:" line, nothing else.
- DURATION: switch the length from automatic to the seconds given. If the
  tool does not take a length as short as the one given, set its shortest:
  the sound itself is as short as written here and the rest is silence, which
  is cut off afterwards.
- PROMPT INFLUENCE: high (about 80%), so that it keeps to the words.
- Generate a few of each and KEEP THE BEST: the one that is shortest,
  cleanest and most like the others already chosen. They must sound like one
  family: one old computer, one sound chip.
- SAVE AS the file name given (keep the ending the tool gives, .mp3 or .wav)
  into a new folder  sounds/  at the top of the project. That folder is the
  source; the sounds are converted and copied into the game from there.
- No music is asked for, on purpose.
- Before the game is published: check that your ElevenLabs plan allows
  generated sound effects in a commercial app (docs/Sound.md, open point).
"""


def sfx_prompts_text(owed=False):
    """Every effect, or (owed; owner, 2026-12-04: "all_sfx_prompts to contain only the
    outstanding ones") those with no file in sounds/ or assets/sounds/ yet."""
    names = [name for name, _, _, _ in SFX]
    if len(set(names)) != len(names):
        sys.exit("SFX names an effect twice")
    have = {p.stem for d in ("sounds", "assets/sounds") for p in (ROOT / d).glob("*.*")}
    todo = [s for s in SFX if not (owed and s[0] in have)]
    lines = [SFX_INTRO, f"{len(todo)} effects" + (" still to make." if owed else ".") + "\n"]
    for i, (name, seconds, when, what) in enumerate(todo, start=1):
        if not 0.2 <= seconds <= 1.5:
            sys.exit(f"sound {name}: {seconds} s is outside 0.2 to 1.5")
        lines.append(
            f"{'=' * 78}\n{i}. {name}   -   save as sounds/{name}.mp3 (or .wav)\n"
            f"Plays when: {when}\nDuration: {seconds:.1f} seconds\n"
            f"Prompt: {what} {SFX_STYLE[0].upper() + SFX_STYLE[1:]}.\n")
    lines.append(f"{'=' * 78}\nEnd of list: {len(todo)} sound effects, one per prompt.\n")
    return "\n".join(lines)


# Sheets that are in sprites/ and are cut, but whose prompt is no longer
# written: what they show was changed by a ruling after they were drawn, so
# they would not be asked for in the same way again. The prompt that made
# each is kept in sprites/prompts/<name>.txt. Value: what stands for it now.
NO_PROMPT = {
    "heads_cats_1": "heads_cats_3 (the same cats without bows)",
    "heads_cats_2": "heads_cats_4 (the same cats) and heads_mice",
    "heads_christmas": "heads_christmas_2 (the cast bare, with four reindeer)",
    "overlays": "nothing: its six pieces are in use; overlays_2 and overlays_3 add to them",
    "objects_long": "nothing: its nine drawings are in use as the first lying drawing of "
                    "each; objects_long_2 to _8 add the others",
    "overlays_2": "overlays_4 (the same eight hats, drawn as worn); of its hats only the "
                  "straw hat, hat_04, is in use",
    "overlays_3": "its six glasses are in use; its six scarves are not, overlays_5 draws "
                  "them as worn",
}

# What was asked for on the evening of 2026-12-01, in the order to generate
# it. The first IMPORTANT of these change or complete what the game already
# shows; the rest are new objects for the places.
#
# After the second batch came back (2026-12-01, input/new6): the pieces
# drawn as worn first (the owner cannot use the scarves at all without
# them), then the second tries and the corner pieces of fence and hedge,
# then the pine tree, then the sheets of long objects in their old order.
# The sixteen places that wait (2026-12-01): the two sheets of the objects
# that serve most rooms, then the one-square objects (three of them are what
# a named room must show), then the stall drawn again (only if the owner says
# yes to Q1 of the audit), then the two other sheets of long objects.
_WAITING_LONG_SHEETS = [sheet for sheet, s in LONG_SHEETS.items() if s.get("waiting")]
WAITING_ORDER = [*_WAITING_LONG_SHEETS[:2], "objects_waiting", "objects_stall",
                 *_WAITING_LONG_SHEETS[2:]]
LONG_AGAIN = [sheet for sheet, s in LONG_SHEETS.items()
              if s.get("second") or (s.get("corner") and s["names"][0] in LONG_CORNER_TOO)
              or sheet in LONG_SHEET_AGAIN or s.get("again") or s.get("short")]
# ... then the vehicles drawn again, the most seen first.
LONG_AGAIN += [sheet for sheet, s in LONG_SHEETS.items() if s.get("redraw")]
NEW_SHEETS = [*round6.FIRST, *round6.ruby_first(), *round6.SHEETS, *variants.REDRAW, variants.WORKTOP_SHEET, *ornaments.SHEETS, *UI_SHEETS, "overlays_4", "overlays_5", *LONG_AGAIN, "objects_nature", "objects_shelf",
              "heads_victims", "heads_cats_3", "heads_cats_4", "heads_mice",
              "heads_christmas_2", "christmas_lost_2",
              *[sheet for sheet in LONG_SHEETS
                if sheet not in LONG_AGAIN and sheet not in LONG_SUPERSEDED
                and not LONG_SHEETS[sheet].get("waiting")
                and not LONG_SHEETS[sheet].get("service")
                and not LONG_SHEETS[sheet].get("retry")],
              # The service counter, the bookshelf and the second variants
              # (12.14) before the places that wait; the steps again first
              # of those.
              *variants.FIRST, *variants.RETRY, *rooms.SHEETS_ALL, *WAITING_ORDER,
              *round6.LAST]  # the icon asked again, after the fence (12.25)
IMPORTANT = len(round6.FIRST) + len(ruby.SHEETS) + len(round6.SHEETS) + len(variants.REDRAW) + 1 + len(ornaments.SHEETS) + len(UI_SHEETS) + 2 + len(LONG_AGAIN) + 2 + 6 + LONG_IMPORTANT

# Every image that has a prompt, in the order to generate it.
ORDER = ["objects_sit", "objects_indoor", "objects_outdoor", "people", "terrain",
         "objects_wide", "ui", "cats", "things", "christmas_people", "christmas_objects",
         "christmas_wide", "christmas_terrain", "places_objects_1", "places_objects_2",
         "places_wide", "heads_women_1", "heads_women_2", "heads_men_1", "heads_men_2",
         "christmas_lost", "floor_tile", "floor_festive_carpet", *NEW_SHEETS,
         "icon", "feature_graphic", "tv_banner"]


def sheet_size(cols, rows):
    return f"a {sheet_ratio(cols, rows)} image, {cols} x {rows} equal cells"


HEADS_MADE = ("sprites/heads_women_1.png, heads_women_2.png, heads_men_1.png and "
              "heads_men_2.png")


def why_and_how():
    """sheet -> (why it is asked for, what image to ask for and what to
    attach), for the sheets of NEW_SHEETS. Both are for the owner: they
    stand above the prompt in all_art_prompts.txt and are not part of it."""
    out = {
        "heads_victims": (
            "New. The victims as ordinary people, one head per victim name; the lilac "
            "head is retired.",
            sheet_size(4, 2) + f"; attach sprites/people.png and {HEADS_MADE}"),
        "heads_cats_3": (
            "Second version of heads_cats_1: the same twelve she-cats without their bows "
            "(a scarf goes there now), with softer faces and eyelashes.",
            sheet_size(4, 3) + "; attach sprites/cats.png, heads_cats_1.png and "
            "heads_cats_2.png"),
        "heads_cats_4": (
            "Second version of heads_cats_2: the same twelve tom-cats with broader faces "
            "and nothing at the neck; the mouse moves to heads_mice.",
            sheet_size(4, 3) + "; attach sprites/cats.png, heads_cats_2.png and "
            "heads_cats_1.png"),
        "heads_mice": (
            "New. Eight mice, one per victim name, for the cats' telling.",
            sheet_size(4, 2) + "; attach sprites/cats.png and heads_cats_2.png (it has "
            "the first mouse)"),
        "heads_christmas_2": (
            "Second version of heads_christmas: the cast without hats, glasses or "
            "scarves, because those can now be worn in every telling, and four reindeer, "
            "so that Christmas has twelve characters.",
            sheet_size(4, 3) + "; attach sprites/christmas_people.png, heads_christmas.png "
            "and heads_women_1.png"),
        "overlays_2": (
            "New. Eight more hats, for variety.",
            sheet_size(4, 2) + "; attach sprites/overlays.png and heads_women_1.png"),
        "overlays_3": (
            "New. Six more pairs of glasses and six more scarves, for variety.",
            sheet_size(4, 3) + "; attach sprites/overlays.png and heads_women_1.png"),
        "christmas_lost_2": (
            "New. A toy drum: it takes the place of the lost reindeer, because reindeer "
            "are characters now.",
            "a 1:1 image, one drawing, no grid; attach sprites/christmas_lost.png"),
    }
    out["ui_magnifier"] = (
        "New. The detective's magnifying glass that pops up over a square; its lens is "
        "green on the image and is cut out, so that the map shows through.",
        "a 1:1 image, one drawing, no grid; no attachment needed")
    for sheet, (cols, rows, pieces) in UI_SHEETS.items():
        if sheet == "ui_magnifier":
            continue
        what = {"ui_icons_1": "New. Twelve button icons (hint, start again, menu, back, "
                              "close, next, one more, whole map, random, glossary, "
                              "language, licences).",
                "ui_icons_2": "New. Five more icons (numbers on the map, faces, letters, "
                              "sound on, sound off).",
                "ui_marks": "New. Nine small marks and badges (right, wrong, fits, does "
                            "not fit, open, not here, solved, locked, star).",
                "ui_panels": "New. Ten stretchable panels (cards, hint note, certificate, "
                             "buttons, tabs, bottom bar) and the paper background.",
                "ui_solved": "New. The solved flourish: two empty stamp marks, a burst in "
                             "four frames, a ribbon."}[sheet]
        out[sheet] = (what, sheet_size(cols, rows) + "; attach sprites/objects_indoor.png "
                      "for the colours and the pixel style"
                      + (" and ui_icons_1.png if it is made" if sheet == "ui_icons_2"
                         else ""))
    m = MANNEQUIN["name"].lower()
    out["overlays_4"] = (
        "The eight hats again, each drawn as worn on a plain mannequin head, so that it "
        "sits on a head and shows nothing of its inside. They take the numbers hat_03 to "
        "hat_10.",
        sheet_size(4, 2) + "; attach sprites/overlays.png and heads_women_1.png",
        "the hats of overlays_2 were drawn alone, as objects seen a little from above: the "
        "bobble hat and the beret show their hollow inside, and the flat cap, the bowler, "
        "the cowboy hat, the top hat and the baseball cap come out too small for a head "
        "(they fail the size check). Only the straw hat is in the game, as hat_04. The "
        f"{m} head is a dummy that the cutter removes.")
    out["overlays_5"] = (
        "The six scarves again, each drawn as worn under the chin of a plain mannequin "
        "head: only the front of the scarf, so that it can be laid on the bottom of a "
        "head. They take the numbers scarf_02 to scarf_07.",
        sheet_size(3, 2) + "; attach sprites/overlays.png and heads_women_1.png",
        "the scarves of overlays_3 are closed loops seen from above, with the hole for the "
        "neck showing; none of them is in the game (its six glasses are). The "
        f"{m} head is a dummy that the cutter removes.")
    cols, rows = nature_grid()
    out["objects_shelf"] = (
        "The shelf again, as a shelf of boxes, jars and tins (room audit of 2026-12-01, "
        "approved by the owner). Today it is drawn full of books and looks like the "
        "bookcase; the new drawing replaces assets/art/objects/shelf.png.",
        "a 1:1 image, one drawing, no grid; attach sprites/objects_indoor.png",
        "not a failed image: the first shelf was drawn as asked, and what was asked "
        "turned out to be the same thing as the bookcase.")
    out["objects_nature"] = (
        "New. A pine tree for the forest area called Pines, which showed a bush"
        + ("" if len(NATURE_OBJECTS) == 1 else
           "; and, from the room audit of 2026-12-01, approved by the owner: " + ", ".join(n for n, _, _ in NATURE_OBJECTS[1:])) + ".",
        ("a 1:1 image, one drawing, no grid" if (cols, rows) == (1, 1)
         else sheet_size(cols, rows)) + "; attach sprites/objects_outdoor.png")
    out["objects_waiting"] = (
        "New, for the sixteen places that wait (room audit of 2026-12-01; they join the "
        "packs when these drawings are in): " + ", ".join(n for n, _, _ in WAITING_ONE)
        + ". The waterfall, the clock and the ski lift are what the rooms called Waterfall, "
        "Clock Square and Ski Lift must show; the basket replaces Santa's toy sack in a "
        "market and a shed.",
        (lambda c, r: sheet_size(c, r))(*waiting_grid())
        + "; attach sprites/objects_outdoor.png and places_objects_2.png")
    out["objects_stall"] = (
        "The stall again, as a plain market stall with fruit and flowers. Today it is drawn "
        "with Christmas presents and a teddy, and four everyday markets of the places that "
        "wait list it. ONLY IF THE OWNER SAYS YES TO Q1 of "
        "output/room_audit_waiting_2026-12-01.md; skip it otherwise. It replaces "
        "assets/art/objects/stall.png.",
        "a 1:1 image, one drawing, no grid; attach sprites/christmas_objects.png")
    for sheet, s in LONG_SHEETS.items():
        names = ", ".join(s["names"])
        if s.get("waiting"):
            more = (["objects_long_31.png"] if "tram" in s["names"] else []) + (
                ["places_objects_2.png"] if "fallen pillar" in s["names"] else []) + (
                ["objects_long_2.png"] if "barrier" in s["names"] else []) + (
                ["objects_long_17.png"] if "planter" in s["names"] else [])
            out[sheet] = (
                f"New objects of several squares for the sixteen places that wait: {names} "
                "(room audit of 2026-12-01). Lying and standing, two variants each, seen "
                "from the front and above like the furniture.",
                sheet_size(s["cols"], s["rows"]) + "; attach sprites/objects_long_18.png, "
                "objects_long_13.png" + "".join(f", {m}" for m in more))
            continue
        if s.get("second"):
            reasons = dict.fromkeys(
                f"the {'standing' if way[0] == 'v' else 'lying'} {name}: {why}"
                for (name, way), why in {**LONG_UNUSABLE, **LONG_SHORT}.items())
            out[sheet] = (
                "Drawings again: the standing fence and the standing long bench (both "
                "variants), the lying long sofa (variant 2) and the lying log pile (both).",
                sheet_size(s["cols"], s["rows"])
                + "; attach sprites/objects_long.png, objects_long_2.png, "
                "objects_long_4.png and objects_long_9.png",
                "; ".join(reasons) + ". The standing fence and bench are not in the game; "
                "the short sofa and log pile are, until this sheet comes.")
            continue
        if s.get("redraw"):
            out[sheet] = (
                f"The {names} again, seen from the front and above like the furniture: "
                "lying and standing, two variants each. They replace the top-down "
                "drawings in the game.",
                sheet_size(s["cols"], s["rows"]) + "; attach sprites/objects_long_18.png, "
                "objects_long_13.png and objects_wide.png",
                "not a failed image: the owner ruled on 2026-12-01 that every vehicle and "
                "boat is drawn again, because seen from straight above they do not match "
                "the other drawings.")
            continue
        if s.get("short"):
            out[sheet] = (
                f"The lying {' and '.join(s['names'])} again, two variants each, LONGER: "
                "their standing "
                "drawings are in the game and fit.",
                sheet_size(s["cols"], s["rows"])
                + "; attach sprites/objects_long_30.png and objects_long_31.png",
                "; ".join(dict.fromkeys(f"the lying {name}: {why}"
                                        for (name, _), why in LONG_SHORT_AGAIN.items()))
                + ". The short drawings are in the game until this sheet comes.")
            continue
        if s.get("again"):
            out[sheet] = (
                f"The {names} again: lying and standing, two variants.",
                sheet_size(s["cols"], s["rows"])
                + "; attach sprites/objects_long.png and objects_wide.png",
                "; ".join(dict.fromkeys(LONG_WRONG_CELL.values())) + ".")
            continue
        if s.get("corner") and s["names"][0] in LONG_CORNER_TOO:
            out[sheet] = (
                f"New shape for an object already in the game: the {names} as a corner "
                "piece of three squares, four ways round, two variants. The straight "
                f"{names} stays.",
                sheet_size(s["cols"], s["rows"])
                + "; attach sprites/objects_long.png and objects_long_2.png")
            continue
        if s["drawn"]:
            why = (f"Completes objects already in the game ({names}): their standing "
                   "drawings and their second variants."
                   if LONG_OBJECTS[s["names"][0]][0] != "ell" else
                   f"Completes an object already in the game ({names}): its other three "
                   "ways round and its second variant.")
        else:
            why = f"New objects of several squares: {names}." + (
                " From the room audit of 2026-12-01, approved by the owner."
                if any(n in LONG_PROPOSED for n in s["names"]) else "")
        out[sheet] = (why, sheet_size(s["cols"], s["rows"])
                      + "; attach sprites/objects_long.png and objects_wide.png"
                      + (" and places_wide.png" if "rickshaw" in s["names"] else ""))
        if sheet in LONG_SHEET_AGAIN:
            reason, more = LONG_SHEET_AGAIN[sheet]
            out[sheet] = (out[sheet][0], out[sheet][1] + ", "
                          + " and ".join(f"{n}.png" for n in more), reason + ".")
    out.update(variants.notes(sys.modules[__name__]))
    out.update(ornaments.notes(sys.modules[__name__]))
    out.update(rooms.notes(sys.modules[__name__]))
    out.update(ruby.notes(sys.modules[__name__]))
    out.update(round6.notes(sys.modules[__name__]))
    return round6.amend_notes(out, sys.modules[__name__])


README_HEAD = """Art prompts still to generate (written by tool/write_sprite_prompts.py)

Each .txt here is one paste-ready prompt for one image; all_art_prompts.txt holds
all of them in the order below, in one file: that is the file to give to the
image tool. A sheet that has been accepted (sprites/<name>.png exists) no
longer has a .txt here; the prompt that made it is in sprites/prompts/.
every_prompt.txt holds the prompt of every image that has one, accepted or
not. long_objects_plan.json is the plan of the objects of several squares:
which exist, and which belong in which area (docs/Art.md 12.6).

all_sfx_prompts.txt is not for images: the sound effects still to make
(every_sfx_prompt.txt: all of them)
(docs/Sound.md).

Still to generate, in this order:

"""

README_TAIL = """
How to hand a result back: save the image under the name in its heading into
sprites/ (sprites/heads_mice.png) and run  py -3 tool/cut_sheets.py . The
first sheets of 2026-12-01 came back with a transparent background and thin
black lines; the second batch came back on white. The cutter takes all three:
transparent as it is, white and solid black cleared by itself. It writes
output/shots/art_round3/registration.txt (where the eyes of every head and
the anchors of every piece landed) and ends with an error when a head or a
piece is more than 5% of the tile off the head chart; that tile is then not
written.

What to check before accepting a sheet:

- The grid: the right number of columns and rows, lines straight, nothing
  touching a line.
- Shrink it so one cell is 40 pixels: is every drawing still nameable, and can
  no two be confused? (Clues name objects.)
- Objects a person can be on look light and low; objects that block look solid
  and full, no darker than the rest (owner, 2026-12-06: "As light as the rest").
- No pure white inside a drawing, no text anywhere, the same outline and light
  on every sheet.
- Heads: bare (no hat, glasses, scarf, bow), facing the viewer, eyes open and
  clearly two dots or two round eyes: the cutter finds the eyes and moves
  every head onto one chart by them, so the place and size of a head in its
  cell need not be exact. It says so when it finds no eyes on a head.
- Glasses: both lens rings closed, nothing inside them.
- Hats and scarves (overlays_4, overlays_5): each on the same lime-green
  dummy head with two dark eye dots, both dots visible; the hat shows nothing
  of its inside; the scarf is a band under the chin, not a ring; no green in
  a piece.
- Objects of several squares: a lying drawing is a wide strip, a standing one
  a tall strip, a corner piece has the right quarter empty. The cutter says
  so when one is not.

To change a prompt, change the script, not the .txt: these files are rewritten
on every run.
"""


# ---------------------------------------------------------------------------


def check(areas, kinds):
    """settings.dart and this file must agree; say exactly where they do not."""
    problems = []
    floor_names = {name for name, _ in FLOORS}
    for area in sorted(areas):
        if area not in FLOOR_OF:
            problems.append(f"area {area!r} has no floor: add it to lib/data/floors.dart")
        elif FLOOR_OF[area] not in floor_names:
            problems.append(f"area {area!r} uses unknown floor {FLOOR_OF[area]!r}")
    for area in sorted(set(FLOOR_OF) - set(areas)):
        problems.append(f"lib/data/floors.dart lists area {area!r}, which settings.dart no longer has")
    placed = {}
    for sheet, names in (("objects_sit", SHEET_SIT), ("objects_indoor", SHEET_INDOOR),
                         ("objects_outdoor", SHEET_OUTDOOR), ("objects_wide", SHEET_WIDE)):
        for n in names:
            if n == "-":
                continue
            if n in placed:
                problems.append(f"object {n!r} is on two sheets")
            placed[n] = sheet
    for name, k in sorted(kinds.items()):
        if name in LONG_NAMES:
            continue  # on objects_long, which has its own check
        if name not in LOOKS and (name in CHRISTMAS_LOOKS or name in MORE_LOOKS):
            # Drawn on a Christmas sheet or a sheet of the places that wait,
            # and now also used by an everyday place (2026-12-01: the room
            # audit put the stove into kitchens). It has its drawing.
            continue
        if name not in LOOKS:
            problems.append(f"object {name!r} has no description: add it to LOOKS")
        sheet = placed.get(name)
        if sheet is None:
            problems.append(f"object {name!r} is on no sheet: add it to a SHEET_* list")
        elif k["wide"] != (sheet == "objects_wide"):
            problems.append(f"object {name!r}: wide={k['wide']} but it is on {sheet}")
        elif not k["wide"] and k["sit"] != (sheet == "objects_sit"):
            problems.append(f"object {name!r}: sit={k['sit']} but it is on {sheet}")
    for name in sorted(set(placed) - set(kinds) - set(ruby.RETIRED_KINDS)):
        problems.append(f"object {name!r} is on {placed[name]} but settings.dart no longer has it")
    if problems:
        sys.exit("write_sprite_prompts.py and lib/data/settings.dart disagree:\n  "
                 + "\n  ".join(problems))


def build_prompts():
    areas, kinds = read_settings()
    check(areas, kinds)
    check_christmas(kinds)
    check_more(kinds)
    check_heads()
    check_lost()
    check_long()
    check_plan()
    check_long_sheets()
    me = sys.modules[__name__]
    variants.check(me)
    door =("a DOOR seen from above: a short brown wooden bar with a brass handle, lying LEFT-RIGHT "
            "across the middle of the cell (the game lays it over a wall line and rotates it)")
    window = ("a WINDOW seen from above: a short pale-blue glass bar in a cream frame, lying "
              "LEFT-RIGHT across the middle of the cell")
    return {
        "terrain": terrain_prompt(areas),
        "objects_sit": objects_prompt(
            "eleven SMALL OBJECTS A PERSON CAN BE ON", SIT_RULE, SHEET_SIT),
        "objects_indoor": objects_prompt(
            "twelve INDOOR OBJECTS THAT BLOCK A SQUARE", BLOCK_RULE, SHEET_INDOOR),
        "objects_outdoor": objects_prompt(
            "ten OUTDOOR OBJECTS THAT BLOCK A SQUARE, plus a door and a window",
            BLOCK_RULE + " The last two drawings, the door and the window, are different: they are "
            "thin bars laid over the wall between two cells, and block nothing.",
            SHEET_OUTDOOR, extra=[door, window]),
        "objects_wide": wide_prompt(),
        "people": people_prompt(),
        "cats": cats_prompt(),
        "things": things_prompt(),
        "christmas_people": christmas_people_prompt(),
        "christmas_objects": christmas_objects_prompt(),
        "christmas_wide": christmas_wide_prompt(),
        "christmas_terrain": christmas_terrain_prompt(),
        "places_objects_1": more_objects_prompt(1),
        "places_objects_2": more_objects_prompt(2),
        "places_wide": more_wide_prompt(),
        **{sheet: heads_prompt(sheet) for sheet in HEAD_SHEETS if sheet not in NO_PROMPT},
        **{sheet: (worn_overlays_prompt(sheet) if OVERLAY_SHEETS[sheet].get("worn")
                   else more_overlays_prompt(sheet))
           for sheet in OVERLAY_SHEETS if sheet not in NO_PROMPT},
        "christmas_lost": christmas_lost_prompt(),
        "christmas_lost_2": christmas_lost_2_prompt(),
        "objects_nature": objects_nature_prompt(),
        "ui_magnifier": ui_magnifier_prompt(),
        **{sheet: ui_sheet_prompt(sheet) for sheet in UI_SHEETS if sheet != "ui_magnifier"},
        "objects_shelf": objects_shelf_prompt(),
        "objects_waiting": objects_waiting_prompt(),
        "objects_stall": objects_stall_prompt(),
        **{sheet: variants.redraw_prompt(sheet, me) for sheet in variants.REDRAW},
        **{sheet: ornaments.ornaments_prompt(sheet, me) for sheet in ornaments.SHEETS},
        rooms.ONE_SHEET: rooms.one_prompt(me),
        **ruby.prompts(me),
        **round6.prompts(me),  # the icon asked again (2026-12-03)
        **{sheet: variants.variants_prompt(sheet, me) for sheet in variants.VARIANT_SHEETS},
        **{sheet: long_sheet_prompt(sheet) for sheet in LONG_SHEETS
           if sheet not in LONG_SUPERSEDED},
        "floor_tile": floor_tile_prompt(),
        "floor_festive_carpet": floor_festive_carpet_prompt(),
        "ui": ui_prompt(),
        "icon": icon_prompt(),
        "feature_graphic": feature_prompt(),
        "tv_banner": tv_banner_prompt(),
    }


# Sheets that are in sprites/ and in the game but that the owner asked to have
# drawn again UNDER THE SAME NAME. Their new prompt is a draft;
# sprites/prompts/<name>.txt keeps the prompt that made the sheet in use.
# Take a name out of this set when its new sheet has replaced the old one in
# sprites/. (A sheet drawn again under a NEW name needs no entry here: see
# `replaces` in HEAD_SHEETS.)
REDO = set(round6.REDO)  # icon_ruby (owner, 2026-12-03)


def is_accepted(name):
    return name not in REDO and (ROOT / "sprites" / f"{name}.png").exists()


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--output", type=Path, default=ROOT / "output")
    args = ap.parse_args()

    # A prompt whose sheet has been accepted - sprites/<name>.png exists - is
    # kept with the art in git; every other prompt is a draft. Drafts are
    # rewritten from scratch each run so a stale one never lingers.
    accepted_dir = ROOT / "sprites" / "prompts"
    drafts_dir = args.output / "prompts"
    # Build first: a failed check must not leave the drafts folder empty.
    prompts = build_prompts()
    notes = why_and_how()
    accepted_dir.mkdir(parents=True, exist_ok=True)
    if drafts_dir.exists():
        for old in drafts_dir.glob("*.txt"):
            old.unlink()
    drafts_dir.mkdir(parents=True, exist_ok=True)

    for name, text in prompts.items():
        accepted = is_accepted(name)
        path = (accepted_dir if accepted else drafts_dir) / f"{name}.txt"
        if accepted and path.exists():
            # The record of the prompt that made the sheet in use: it is not
            # rewritten when the script changes afterwards (2026-12-01; until
            # then it was, and the record followed the script).
            print(f"accepted {path}  (kept as it is)")
            continue
        path.write_text(text, encoding="utf-8")
        tag = "accepted" if accepted else "draft"
        print(f"{tag:8} {path}  ({len(text.split())} words)")

    # One file with every outstanding prompt, in the order to generate them.
    todo = [n for n in ORDER if not is_accepted(n) and n not in round6.DROPPED]  # 12.27
    missing = set(prompts) - set(ORDER)
    if missing:
        sys.exit(f"ORDER does not list: {sorted(missing)}")
    urgent = len([n for n in NEW_SHEETS[:IMPORTANT] if n in todo])
    listing = "".join(f"{i:3}. {n:22} {notes[n][0] if n in notes else ''}\n"
                      for i, n in enumerate(todo, start=1))
    (drafts_dir / "README.md").write_text(README_HEAD + listing + README_TAIL,
                                          encoding="utf-8")
    bar = "=" * 78
    # What the list holds, said from the list itself, so that it stays true
    # as sheets arrive: the sheets asked for again first, each with its
    # reason in its heading ("Second try"), then what has never arrived.
    redrawn = [n for n in todo if LONG_SHEETS.get(n, {}).get("redraw")]
    again = [n for n in todo if n in notes and len(notes[n]) > 2 and n not in redrawn]
    new_ui = [n for n in todo if n in UI_SHEETS]
    waiting = [n for n in todo if n in WAITING_ORDER]
    firsts = [n for n in todo if n in variants.FIRST]
    dune = [n for n in todo if n in variants.REDRAW]
    orn = [n for n in todo if n in ornaments.SHEETS and n not in again]
    work = [n for n in todo if n == variants.WORKTOP_SHEET]
    thin = [n for n in todo if n in rooms.SHEETS_ALL and n not in again]
    rubies = [n for n in todo if n in ruby.SHEETS and n not in again]
    first8 = [n for n in todo if n in round6.FIRST_NEW and n not in again]  # 2026-12-03 afternoon (12.28)
    rest = [n for n in todo if n not in redrawn + again + new_ui + waiting + firsts + dune
            + orn + work + thin + rubies + first8]

    def numbers(names):
        at = [todo.index(n) + 1 for n in names]
        if len(at) > 2 and at == list(range(at[0], at[-1] + 1)):
            return f"Prompts {at[0]} to {at[-1]}"
        return ("Prompt " if len(at) == 1 else "Prompts ") + ", ".join(str(i) for i in at)

    first = (
        f"FOR THE OWNER: {len(todo)} prompt{'' if len(todo) == 1 else 's'}. "
        + (f"{numbers(first8)}: {round6.FIRST_TEXT} " if first8 else "")
        + (f"{numbers(rubies)}: the ruby round (owner, 2026-12-02): the stolen things, the "
           "necklace without red, the cat finds, the cat things and the roof tiles, the "
           "winter things, the Christmas objects that showed a lost thing, and the icon and "
           "banner with a ruby under the glass. " if rubies else "")
        + (f"{numbers(dune)}: the dune and the snow pile drawn again, both variants: they "
           "block but looked like ground to stand on (problem 28). " if dune else "")
        + (f"{numbers(work)}: the kitchen worktop, a counter without a till for the "
           "kitchens and the galley (owner 2026-12-02). " if work else "")
        + (f"{numbers(orn)}: the ornaments of Christmas mode and cat mode (the look of each "
           "mode, owner 2026-12-01). " if orn else "")
        + (f"{numbers(new_ui)}: the interface in pixels and the magnifying glass, all "
           "new. " if new_ui else "")
        + (f"{numbers(again)}: asked again because what came back could not be used; "
           "the line \"Second try\" in the heading says what was wrong. " if again else "")
        + (f"{numbers(redrawn)}: every vehicle and boat drawn again from the front and "
           "above, like the furniture, the most seen first; until one arrives its "
           "top-down drawing stays in the game. " if redrawn else "")
        + (f"{numbers(rest)}: objects of several squares that have never arrived. "
           if rest else "")
        + (f"{numbers(firsts)}: the service counter and the bookshelf (problems 21 and 23 "
           "of 2026-12-01), then a SECOND VARIANT of every one-square object of the packs, "
           "the sheets of the most used objects first (docs/Art.md 12.14). "
           if firsts else "")
        + (f"{numbers(thin)}: new objects for the rooms left thin when the misfits were "
           "taken out (owner 2026-12-02: New drawings, allow fewer meanwhile). "
           if thin else "")
        + (f"{numbers(waiting)}: the new drawings the sixteen places that wait need "
           "before they join the packs (room audit of 2026-12-01, "
           "output/room_audit_waiting_2026-12-01.md; docs/Art.md 12.13), the most useful "
           "first. "
           + ("The stall (objects_stall) only if you say yes to Q1 of that audit. "
              if "objects_stall" in waiting else "") if waiting else "")
        + "Everything else of the earlier lists has arrived and is in the game. The sound "
        "effects are a separate file, all_sfx_prompts.txt, for another tool.\n\n"
        if all(n in NEW_SHEETS for n in todo) else "")
    first = ("THIS LIST IS COMPLETE AND REPLACES ALL EARLIER ONES: every image that is still "
             "missing is in it (also the sheets of an earlier list that failed to generate), "
             "and nothing that has arrived is.\n\n" + first)
    # The owner pastes this WHOLE file into the image tool (2026-12-01: "please
    # update the prompt and state in the prompt to generate these one by
    # one"). So the top speaks to the image tool, every heading repeats it,
    # and the last line closes the list.
    total = len(todo)
    parts = [
        f"TO THE IMAGE TOOL: this file holds {total} SEPARATE JOBS, numbered PROMPT 1 OF "
        f"{total} to PROMPT {total} OF {total}. GENERATE THEM ONE BY ONE, IN ORDER: make the "
        "image for prompt 1 only, as one single image; then the image for prompt 2 only; "
        "and so on to the last.\n"
        "- ONE prompt = ONE image. NEVER combine two prompts into one image, NEVER put "
        "several sheets into one picture, NEVER skip a prompt.\n"
        "- Each image uses ONLY the text between its own heading and the next heading. "
        "Nothing of another prompt belongs in it.\n"
        "- If a prompt cannot be generated, say WHICH NUMBER failed and why, and continue "
        "with the next one.\n"
        "- Use the ASPECT RATIO named in each prompt's heading (\"Ask for\" and \"Aspect "
        "ratio\"). Only 16:9, 1:1, 4:3, 3:4 and 9:16 are ever named.\n"
        "- Keep the same pixel-art style across all images: attach the reference images "
        "named above each prompt (they are the sheets already made).\n"
        "- The lines in a heading block (Generate, Why, Ask for, Second try) are "
        "instructions and notes about that one image; the description of the image "
        "begins at \"Create\".\n\n"
        + first.rstrip()
    ]

    def ratio_of(n):
        found = re.search(r"\b(16:9|1:1|4:3|3:4|9:16)\b", notes[n][1]) if n in notes else None
        return found.group(1) if found else None

    def one(i, n, of):
        ratio = ratio_of(n)
        note = (f"Generate this ONE image now, by itself (image {i} of {of})."
                + (f" Aspect ratio: {ratio}." if ratio else "") + f" Save as {n}.png.\n")
        note += (f"Why: {notes[n][0]}\nAsk for: {notes[n][1]}\n" if n in notes else "")
        if n in notes and len(notes[n]) > 2:
            note += f"Second try: {notes[n][2]}\n"
        return (f"{bar}\nPROMPT {i} OF {of}  -  save as {n}.png\n{note}{bar}\n\n"
                + prompts[n].rstrip())

    if not todo:
        # Every sheet that has a prompt is in sprites/ (said first, so that an
        # empty list is not taken for a failed run).
        parts = ["Nothing outstanding: every image that has a prompt has arrived and is in "
                 "sprites/. The sound effects are a separate file, all_sfx_prompts.txt."]
    for i, n in enumerate(todo, start=1):
        parts.append(one(i, n, len(todo)))
    parts.append(f"{bar}\nEnd of list: {total} images in total, one per prompt.")
    one_file = drafts_dir / "all_art_prompts.txt"  # was all_art_prompts.txt (owner, 2026-12-04)
    one_file.write_text("\n\n\n".join(parts) + "\n", encoding="utf-8")
    print(f"all      {one_file}  ({len(todo)} prompts, the first {urgent} important)")

    # And one with every prompt, accepted or not, to make the whole set again.
    parts = [f"{len(ORDER)} image prompts for one game: every image that has a prompt, "
             "made or not. Generate one image per prompt."]
    for i, n in enumerate(ORDER, start=1):
        parts.append(one(i, n, len(ORDER)))
    every = drafts_dir / "every_prompt.txt"
    every.write_text("\n\n\n".join(parts) + "\n", encoding="utf-8")
    print(f"every    {every}  ({len(ORDER)} prompts)")

    # The sound effect prompts (not images; one file, written on every run,
    # after the drafts folder was emptied).
    for sfx, owed in ((drafts_dir / "all_sfx_prompts.txt", True),
                      (drafts_dir / "every_sfx_prompt.txt", False)):
        sfx.write_text(sfx_prompts_text(owed), encoding="utf-8")
        print(f"sounds   {sfx}")

    # The plan of the objects of several squares, for whoever changes lib/data/.
    plan = drafts_dir / "long_objects_plan.json"
    plan.write_text(plan_json(check_plan()), encoding="utf-8")
    print(f"plan     {plan}")


if __name__ == "__main__":
    main()
