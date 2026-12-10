"""BLANK TABLES AND TOPS: the tables and counters drawn again with nothing on
them, and small things to lay on them, chosen by the room (owner, 2026-12-10,
evening, TODO 332; docs/Art.md 12.62). Wired in at the end of
tool/sprite_prompts_round18.py (its SHEETS, FIRST_TEXT, prompts, notes and
cut_all), as round 18 is in round 17, so that tool/write_sprite_prompts.py,
which has a line cap, does not change. Cut by cut_all below, called from
cut_all of round 18; a sheet not in sprites/ is skipped.

The owner, 2026-12-10, evening, on more4/hotel-7 and train-4: "Objects such
as the tables, kitchen counters, or similar, should be drawn blank, so that
we can add different objects on top of them depending on which room we're
in. I know this means generating more objects." Ruled by multiple choice: the
things on top are drawn by the VIEW on a blank table, chosen by the room; no
new kinds. The data table lib/data/table_tops.dart says which tops a room
gets; nothing reads it yet (the view is wired later).

  sprites/objects_blank_1.png (3 x 3, 1:1): table, dining table, desk (one
      square each); long table, counter, kitchen worktop, work table, long
      desk (lying, two squares); corner counter (an L, empty quarter top
      right) -> objects/table_blank.png, dining_table_blank.png,
      desk_blank.png; wide/long_table_h1_blank.png, counter_h1_blank.png,
      kitchen_worktop_h1_blank.png, work_table_h1_blank.png,
      long_desk_h1_blank.png; wide/corner_counter_ne1_blank.png
      (NEW files beside the drawings in use, which stay until the view
      switches)
  sprites/objects_tops_1.png (4 x 3, 4:3): a teapot and cups, a stack of
      books, a cake on a stand, a vase of flowers, a bowl of fruit, papers
      and a pen, a lantern, a bread basket, a toolbox, a sewing basket, a
      chess board, a candle -> tops/<name>.png (a NEW folder; each fitted to
      one square by the cutter, drawn at about half a square by the view)

The blank long drawings are asked HALF A SQUARE DEEP (the owner's width
ruling of the same evening, round 18), so that turned standing they are
half a square wide; the corner counter's arms the same.

Writes the prompts on their own: py -3 tool/sprite_prompts_round19.py (to
output/prompts_blank/); tool/write_sprite_prompts.py also writes them with
the rest. Generated through the local MCP (docs/Art.md 12.59).
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER = ("owner, 2026-12-10, evening: \"Objects such as the tables, kitchen counters, or "
         "similar, should be drawn blank, so that we can add different objects on top of them "
         "depending on which room we're in. I know this means generating more objects.\"")

BLANK, TOPS = "objects_blank_1", "objects_tops_1"
BLANK_COLS, BLANK_ROWS, BLANK_RATIO = 3, 3, "1:1"
TOPS_COLS, TOPS_ROWS, TOPS_RATIO = 4, 3, "4:3"

# Cell order of the blank sheet: (folder, file stem, squares across, squares
# down, what to draw). The look is that of each drawing in use, attached.
BLANK_CELLS = [
    ("objects", "table_blank", 1, 1,
     "TABLE, one square: a square honey-brown wooden table seen from the front and above, "
     "its top a plain bare wooden square, four legs below; NOTHING on it"),
    ("objects", "dining_table_blank", 1, 1,
     "DINING TABLE, one square: the dining car's small table with a CREAM tablecloth "
     "hanging down at the front, the cloth plain and bare; NO lamp, NO plates, NOTHING on it"),
    ("objects", "desk_blank", 1, 1,
     "DESK, one square: a school desk, a honey-wood top on grey metal legs, the top plain "
     "and bare; NO book, NO pencil, NOTHING on it"),
    ("wide", "long_table_h1_blank", 2, 1,
     "LONG TABLE, lying, two squares wide and HALF a square deep: a long bare honey-wood "
     "dining table on sturdy legs, its top a plain long strip; NO plates, NO dish, NOTHING "
     "on it"),
    ("wide", "counter_h1_blank", 2, 1,
     "COUNTER, lying, two squares wide and HALF a square deep: a honey-wood cabinet with a "
     "PALE GREY stone top and a low panelled front face; the top plain and bare; NO till, NO "
     "loaf, NOTHING on it"),
    ("wide", "kitchen_worktop_h1_blank", 2, 1,
     "KITCHEN WORKTOP, lying, two squares wide and HALF a square deep: PALE SAGE-GREEN "
     "cupboards with a light BEECH worktop and a narrow upstand along its back (top) edge, "
     "cupboard doors on the front face; the worktop plain and bare; NO hob, NO kettle, NO "
     "board, NOTHING on it"),
    ("wide", "work_table_h1_blank", 2, 1,
     "WORK TABLE, lying, two squares wide and HALF a square deep: a heavy honey-wood "
     "workshop table on four square legs, its top plain and bare; NO toy, NO tool, NOTHING "
     "on it"),
    ("wide", "long_desk_h1_blank", 2, 1,
     "LONG DESK, lying, two squares wide and HALF a square deep: a long office desk in "
     "honey wood with a cream-white top and a drawer front below, the top plain and bare; "
     "NO lamp, NO papers, NOTHING on it"),
    ("wide", "corner_counter_ne1_blank", 2, 2,
     "CORNER COUNTER, an L of two squares by two with the TOP-RIGHT quarter EMPTY (plain "
     "white): a grey stone top on honey wood, its two arms each HALF a square deep, running "
     "down the left side and along the bottom, meeting in the bottom-left corner; the top "
     "plain and bare, NO sink, NO pan, NO board, NOTHING on it"),
]
BLANK_REFS = ["objects/table.png", "objects/dining_table.png", "objects/desk.png",
              "wide/long_table_h1.png", "wide/counter_h1.png", "wide/kitchen_worktop_h1.png",
              "wide/work_table_h1.png", "wide/long_desk_h1.png", "wide/corner_counter_ne1.png"]

# Cell order of the tops sheet: (file stem, what to draw).
TOPS_CELLS = [
    ("teapot", "a TEAPOT AND CUPS: a round cream teapot with a blue band and two small cups "
               "on saucers beside it"),
    ("books", "a STACK OF BOOKS: three or four books lying flat in a pile, red, green and "
              "blue covers, the top one a little askew"),
    ("cake", "a CAKE ON A STAND: a round cream cake with pink icing on a low glass cake "
             "stand"),
    ("vase", "a VASE OF FLOWERS: a cream-and-blue vase with a few yellow and red flowers "
             "and green leaves"),
    ("fruit_bowl", "a BOWL OF FRUIT: a wide pale bowl with red apples, a bunch of purple "
                   "grapes, an orange and a yellow banana"),
    ("papers", "PAPERS AND A PEN: a few cream sheets lying in a loose pile, a dark pen "
               "across them; no writing, just a few short grey lines"),
    ("lantern", "a LANTERN: a small brass lantern with glass sides and a ring handle, a "
                "warm yellow glow inside"),
    ("bread_basket", "a BREAD BASKET: a woven wicker basket with a round loaf and two "
                     "bread rolls in it, a cream cloth under them"),
    ("toolbox", "a TOOLBOX: a red metal toolbox with a handle, open a little, the yellow "
                "handle of a screwdriver and a spanner showing"),
    ("sewing_basket", "a SEWING BASKET: a round wicker basket with a few spools of red, "
                      "blue and green thread, a pincushion and a pair of scissors"),
    ("chess_board", "a CHESS BOARD: a small cream-and-brown chequered board seen from "
                    "above with a few big chess pieces on it, pale and dark"),
    ("candle", "a CANDLE: a short cream candle in a brass holder with a round drip tray and "
               "a little ring handle, lit, a small orange flame"),
]


REFS = ROOT / "output" / "round_1210"
BLANK_DEPTH = 0.5  # of a square: the depth the lying drawings are squashed to


def refs_path():
    return REFS / f"{BLANK}_refs.png"


def make_refs(cell=320):
    """The drawings in use laid in the blank sheet's cells, the lying ones
    SQUASHED to half a square deep: try 1 of 2026-12-10, with the files
    attached one by one, drew the one-square tables from a corner (isometric)
    and the lying ones 1.2 squares deep. The model follows a picture more
    than words (round 18 learnt the same), so the picture shows the shape
    wanted in each cell. Returns the path."""
    from PIL import Image, ImageDraw
    cols, rows = BLANK_COLS, BLANK_ROWS
    im = Image.new("RGBA", (cols * cell + 1, rows * cell + 1), (255, 255, 255, 255))
    draw = ImageDraw.Draw(im)
    for i, ((_, _, across, down, _), ref) in enumerate(zip(BLANK_CELLS, BLANK_REFS)):
        x0, y0 = (i % cols) * cell, (i // cols) * cell
        path = ROOT / "assets" / "art" / ref
        if not path.exists():
            continue
        piece = Image.open(path).convert("RGBA")
        box = piece.getchannel("A").point(lambda a: 255 if a > 40 else 0).getbbox()
        if box:
            piece = piece.crop(box)
        if (across, down) == (2, 1):
            wide = cell * 0.9
            size = (round(wide), round(wide / 2 * BLANK_DEPTH))
        else:
            scale = min(cell * 0.8 / piece.width, cell * 0.8 / piece.height)
            size = (max(1, round(piece.width * scale)), max(1, round(piece.height * scale)))
        small = piece.resize(size, Image.NEAREST)
        im.alpha_composite(small, (x0 + (cell - size[0]) // 2, y0 + (cell - size[1]) // 2))
    for k in range(cols + 1):
        draw.line([(k * cell, 0), (k * cell, rows * cell)], fill=(0, 0, 0, 255), width=1)
        draw.line([(0, k * cell), (cols * cell, k * cell)], fill=(0, 0, 0, 255), width=1)
    out = refs_path()
    out.parent.mkdir(parents=True, exist_ok=True)
    im.convert("RGB").save(out, format="PNG", optimize=True)
    return out


def blank_prompt(p):
    import sprite_prompts_round11 as round11
    cols, rows = BLANK_COLS, BLANK_ROWS
    return (
        p.head("NINE BLANK tables and counters of the game, drawn with NOTHING on them,")
        + "WHAT THESE ARE FOR. The game's tables, counters and worktops are drawn with "
        "things on top (plates, a till, a hob). The owner wants them BLANK, so that the game "
        "lays different small things on them by room: a teapot in a kitchen, books in a "
        "library (" + OWNER + "). Each cell holds one table or counter of the game, the SAME "
        "kind, colours and view as its drawing in use (attached, in the same order), with a "
        "PLAIN BARE TOP: no object, no cloth pattern, no cutlery, nothing. The one-square "
        "ones (the first row) fill about 0.8 of their cell; the lying ones (the second row) "
        "are two squares wide (about 0.9 of the cell's width) and HALF A SQUARE DEEP (about "
        "0.22 of the cell's height), the top strip and the front face together, so that a "
        "person fits beside them; the corner counter (the last cell) is an L of two squares "
        "by two, its arms half a square deep, the top-right quarter empty.\n\n"
        "THE VIEW. Seen FROM THE FRONT AND ABOVE, the view of all the game's furniture: the "
        "top face seen from above, the front face (legs, doors, panels) below it. NO floor, "
        "NO wall, NO rug, NO cast shadow: nothing but the piece on plain white.\n\n"
        "PIXEL ART, FLAT. Crisp square pixels at about 80 pixels across one map square, a "
        "dark 1-2 pixel outline, flat shading, NO anti-aliasing, NO blur, NO wood-grain "
        "texture beyond a few pixel lines. Medium and light warm colours as the drawings in "
        "use: honey wood, pale grey stone, sage green, cream; no near-black.\n\n"
        f"Attach `{BLANK}_refs`: the nine drawings in use in the SAME {cols} x {rows} cells, "
        "the lying ones SQUASHED to the depth wanted. Each cell of yours has EXACTLY the "
        "outline, size and view of the attached cell's shape: the one-square tables seen "
        "FROM THE FRONT AND ABOVE as there (a top face above a front face, NOT from a corner, "
        "NOT isometric), the lying ones that long and that shallow (a plain strip of top over "
        "a low front, legs or doors). Keep each one's colours; take EVERYTHING off its top; "
        "draw the front faces properly, not squashed.\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text([c[4] for c in BLANK_CELLS], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell with clear white round it. NOTHING touches a "
        "grid line.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal square cells, thin black grid, white background, nine "
        "drawings in the order above.\n"
        "- EVERY top is plain and bare: not one object, cup, plate, book or tool on any of "
        "them.\n"
        "- The lying ones are twice as wide as a square and only half a square deep; the "
        "corner counter's top-right quarter is empty white.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; NO text: no "
        "caption, no file name, no label under or beside any drawing (try 2 of 2026-12-10 "
        "wrote a file name under each one and could not be cut).\n")


def tops_prompt(p):
    import sprite_prompts_round11 as round11
    cols, rows = TOPS_COLS, TOPS_ROWS
    return (
        p.head("TWELVE small things that stand on a table, each alone,")
        + "WHAT THESE ARE FOR. The game lays one of these on a blank table or counter, chosen "
        "by the room it stands in: a teapot in a kitchen, books in a library, a toolbox in a "
        "garage (" + OWNER + "). Each is drawn ALONE on plain white, seen FROM THE FRONT AND "
        "ABOVE as the game's furniture is, and fills about HALF of its cell (its height or "
        "its width, whichever is larger), centred, so that it reads as a small thing on a "
        "table and not as a piece of furniture. NO table under it, NO cloth, NO shadow on the "
        "ground: the thing only.\n\n"
        "PIXEL ART, FLAT. Crisp square pixels at about 40 art pixels across each thing, a "
        "dark 1-2 pixel outline, flat shading with two or three tones, NO anti-aliasing, NO "
        "blur. Medium and light warm colours: cream, honey, brass, soft red, green and blue; "
        "no near-black.\n\n"
        "Attach `objects_indoor`: the game's indoor furniture, the tone and the view wanted "
        "(do NOT draw its furniture).\n\n"
        + round11.NO_FIND + " None of these is a thing the player looks for: no ruby, no "
        "gem, no key, no crown, no wrapped present, no toy.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text([c[1] for c in TOPS_CELLS], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each thing is centred in its cell and fills about half of it, with wide white "
        "round it. NOTHING touches a grid line.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, twelve things "
        "in the order above, each alone and about half its cell.\n"
        "- Shrunk to 20 pixels wide, each can still be named at a glance.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round18.py.
SHEETS = [BLANK, TOPS]
RATIOS = {BLANK: BLANK_RATIO, TOPS: TOPS_RATIO}
FIRST_TEXT = ("Blank tables and counters, and twelve small tops to lay on them by room "
              "(" + OWNER + "; docs/Art.md 12.62, lib/data/table_tops.dart).")


def prompts(p):
    return {BLANK: blank_prompt(p), TOPS: tops_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {
        BLANK: (
            "The tables and counters are drawn with things on top; the owner wants them blank "
            "so the view lays things on them by room (" + OWNER + "). Cut to NEW files "
            + ", ".join(f"{f}/{s}.png" for f, s, _, _, _ in BLANK_CELLS)
            + " beside the drawings in use (docs/Art.md 12.62).",
            f"a {BLANK_RATIO} image, {BLANK_COLS} x {BLANK_ROWS} equal square cells; attach "
            f"output/round_1210/{BLANK}_refs.png (the drawings in use in the same cells, the "
            "lying ones squashed to half a square deep; made by `py -3 "
            "tool/sprite_prompts_round19.py`)"),
        TOPS: (
            "Twelve small things the view lays on a blank table by room (" + OWNER + "): "
            + ", ".join(s for s, _ in TOPS_CELLS) + ". Cut to tops/<name>.png, a new folder "
            "(docs/Art.md 12.62).",
            f"a {TOPS_RATIO} image, {TOPS_COLS} x {TOPS_ROWS} equal cells; attach "
            "sprites/objects_indoor.png (the tone and view)"),
    }


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round18.py with the
# cutter as `c`. New files only: nothing is written over.


def cut_blank(c):
    import sprite_prompts_round14 as round14
    t = c.TILE
    names = [s for _, s, _, _, _ in BLANK_CELLS]
    by_name = {s: (f, a, d) for f, s, a, d, _ in BLANK_CELLS}
    done = 0
    for name, piece in round14.pieces(c, BLANK, BLANK_COLS, BLANK_ROWS, names):
        folder, across, down = by_name[name]
        if across == 2 and down == 1:
            depth = piece.height / (piece.width / 2)
            if depth > 0.65:
                print(f"     {BLANK}, {name}: {depth:.2f} of a square deep (half wanted); "
                      "cut all the same, the owner judges")
        tile = c.fit(piece, across * t, down * t)
        round14.say_if_dark(BLANK, name, tile)
        c.save(tile, folder, name)
        done += 1
    return done


def cut_tops(c):
    import sprite_prompts_round14 as round14
    (c.ART / "tops").mkdir(parents=True, exist_ok=True)
    done = 0
    for name, piece in round14.pieces(c, TOPS, TOPS_COLS, TOPS_ROWS, [s for s, _ in TOPS_CELLS]):
        tile = c.fit(piece, c.TILE, c.TILE)
        round14.say_if_dark(TOPS, name, tile)
        c.save(tile, "tops", name)
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-10: the blank tables and counters": cut_blank(c),
            "2026-12-10: the tops laid on a table by room": cut_tops(c)}


def main():
    """The prompts, with their headings, to output/prompts_blank/."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_blank"
    out.mkdir(parents=True, exist_ok=True)
    texts, why = prompts(p), notes(p)
    bar = "=" * 78
    for i, sheet in enumerate(SHEETS, start=1):
        (out / f"{sheet}.txt").write_text(
            f"{bar}\nPROMPT {i} OF {len(SHEETS)}  -  save as {sheet}.png\n"
            f"Generate this ONE image now, by itself. Aspect ratio: {RATIOS[sheet]}. "
            f"Save as {sheet}.png.\nWhy: {why[sheet][0]}\nAsk for: {why[sheet][1]}\n{bar}\n\n"
            + texts[sheet].rstrip() + "\n", encoding="utf-8")
        print(f"wrote {out / (sheet + '.txt')}")
    print(f"wrote {make_refs()}")


if __name__ == "__main__":
    main()
