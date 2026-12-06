"""The corner bench and the long bench drawn again, slimmer (owner,
2026-12-05, problems 98 and 99; docs/Art.md 12.51). Wired in at the end of
tool/sprite_prompts_round12.py (its SHEETS, prompts, notes), as round 12 is in
round 11, so that tool/write_sprite_prompts.py, which has a line cap, does not
change. Cut by cut_all below, called from cut_all of tool/cut_sheets_round10.py
(c.prompts.round6.round9.round11.round12.round13); a sheet not in sprites/ is
skipped. Round 14 (the dark drawings drawn lighter, 2026-12-06) is joined at
the end of this file the same way.

The owner, 2026-12-05, problem 98 (input/problem98.jpeg, the corner bench in a
Sports Hall): "The bench is too big, and we should perhaps regenerate it". And
problem 99 (input/problem99.jpeg, the standing long bench at column 3, rows 3
to 5): "this other bench also appears too big and we should regenerate it".

What was wrong (the drawings in use, wide/corner_bench_*.png from
objects_long_11 and wide/long_bench_*.png from objects_long_fine_3):
- Both fill their squares edge to edge: the corner bench is a block of three
  whole squares with a back as tall as a wardrobe, the long bench lying is a
  whole square deep (138 x 46 stored, 3:1), standing a whole square wide. No
  floor shows round them; at game size they read as a cupboard or a table.
- The corner bench with its top (north) quarter empty (ne, nw) has its back
  on ONE outer side only and a front face, not a back, along the other outer
  side (the bottom): its seats face out of the L. Since 2026-12-05 (GEN-079,
  `cornerBackKinds` of lib/data/settings.dart, ruled "One back on a wall") at
  least one of the L's two OUTER sides lies along a wall, so the back must run
  along BOTH outer sides and the seat face the empty quarter.

Asked: the same benches, slim. The corner bench: a backrest along the two
outer sides of the L, the seat inside, each arm half a square deep, the rest
of its squares empty. The long bench: half a square deep (lying) or wide
(standing), the floor showing round it.

  sprites/objects_corner_bench_slim.png (4 x 2, 16:9)
      -> OVER wide/corner_bench_ne1, nw1, se1, sw1, ne2, nw2, se2, sw2 and
         wide/corner_bench.png (the copy of ne1)
  sprites/objects_long_bench_slim.png (2 x 2, 1:1)
      -> OVER wide/long_bench_h1, v1, h2, v2 and wide/long_bench.png (the copy
         of h1)

The files replaced are kept once in output/old/<name>_before_slim.png.

The second try (owner, 2026-12-06, input/new29, cut the same day over the
drawings in use; docs/Art.md 12.54): slim, but the wooden ne1 and nw1 again
had a backrest on ONE outer side only (a seat front with legs along the
bottom), and the long bench lying was still 0.82 of a square deep (standing
0.62). Shown the two (output/round_1206/explain_corner_bench.png,
explain_long_bench.png), the owner: "Redo the whole benches. Make them
slightly more narrow" and "Redo everything". So the sheets are asked a third
time under new names (the second-try sheets stay in sprites/ as the
reference): every arm and the long bench TWO FIFTHS of a square deep, the
backrest on both outer edges in all eight, the lying bench as thin as the
standing one.

  sprites/objects_corner_bench_slim2.png -> the same files as the first
  sprites/objects_long_bench_slim2.png   -> the same files as the first

Writes the two prompts on their own: py -3 tool/sprite_prompts_round13.py
(to output/prompts_1206/); tool/write_sprite_prompts.py also writes them with
the rest, into output/prompts/ and all_art_prompts.txt.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER_98 = ("owner, 2026-12-05, problem 98: \"The bench is too big, and we should perhaps "
            "regenerate it\"")
OWNER_99 = ("owner, 2026-12-05, problem 99: \"this other bench also appears too big and we "
            "should regenerate it\"")

# ---------------------------------------------------------------------------
# The corner bench.
CORNER_SHEET = "objects_corner_bench_slim2"
# The second try (input/new29), the reference for the third.
CORNER_TRY = "objects_corner_bench_slim"
CORNER_COLS, CORNER_ROWS = 4, 2
CORNER_RATIO = "16:9"
# Cell order of objects_long_11, the sheet it replaces.
CORNER_CELLS = [(way, n) for n in (1, 2) for way in ("ne", "nw", "se", "sw")]
# The empty quarter -> (the three squares of the L, the two outer edges the
# backrest runs along). The outer sides are the two away from the empty
# quarter: they meet at the bend, the square diagonally opposite it.
CORNER_SHAPES = {
    "ne": ("TOP-LEFT, BOTTOM-LEFT and BOTTOM-RIGHT", "LEFT", "BOTTOM", "TOP-RIGHT"),
    "nw": ("TOP-RIGHT, BOTTOM-RIGHT and BOTTOM-LEFT", "RIGHT", "BOTTOM", "TOP-LEFT"),
    "se": ("TOP-LEFT, TOP-RIGHT and BOTTOM-LEFT", "LEFT", "TOP", "BOTTOM-RIGHT"),
    "sw": ("TOP-LEFT, TOP-RIGHT and BOTTOM-RIGHT", "RIGHT", "TOP", "BOTTOM-LEFT"),
}
CORNER_LOOKS = {
    1: "HONEY-COLOURED WOOD: plank seat, plank backrest with a darker top rail",
    2: "painted TEAL wood with a thin STRIPED cushion (coral and cream stripes) along the "
       "seat",
}
CORNER_SHORT = {1: "honey wood", 2: "teal, striped cushion"}


def corner_cell(way, n):
    squares, side, across, empty = CORNER_SHAPES[way]
    return (f"corner bench, variant {n} ({CORNER_SHORT[n]}), its {empty} quarter EMPTY: the "
            f"L covers the {squares} squares; the BACKREST runs along the WHOLE {side} edge "
            f"and the WHOLE {across} edge of the drawing, the two meeting in its {across}-"
            f"{side} corner; the slim seat lies just inside the backrest and faces the empty "
            f"{empty} quarter")


CORNER_WHAT = (
    "a SLIM L-shaped wooden CORNER BENCH, the kind that stands against the two walls of a "
    "room's corner, seen FROM THE FRONT AND ABOVE exactly like the corner sofa of the "
    "reference sheet `objects_long_8`: you look down on a narrow seat and see a LOW "
    "BACKREST standing up behind it. It covers three squares of a 2 x 2 block in an L, "
    "but it is SLIM:\n"
    "- Each ARM is only TWO FIFTHS OF A SQUARE DEEP, backrest included: a fifth of the "
    "whole drawing's width. The backrest is about an eighth of a square thick, the seat "
    "the rest; short legs stand UNDER the seat, inside that depth, never outside it.\n"
    "- The backrest runs along the TWO OUTER EDGES of the L (the two edges away from the "
    "empty quarter), all the way along each, and the two backrests join in the outer "
    "corner. Along the inner side, towards the empty quarter, there is NO backrest: that "
    "is where one sits.\n"
    "- Where the backrest is at the BOTTOM of the drawing, you see it from behind: a low "
    "plain plank face with the seat just above it. Where it is at the TOP, you see its "
    "front face rising behind the seat. Where it runs down a SIDE, you see its top edge "
    "and its inner face.\n"
    "- The rest of each square is EMPTY WHITE: inside the L, between the arms, an empty "
    "white square more than ONE AND A HALF squares wide (four fifths of the drawing's "
    "width and height), touching the empty quarter. The floor of the game shows there.\n"
    "- Three plain free stretches of seat, one per square, where a round token lies in "
    "the game.\n"
    "It must read at once as a bench to sit on, in a corner: NOT a box, NOT a cupboard, "
    "NOT a tray or a picture frame, NOT a flat floor plan.")


def corner_prompt(p):
    cells = [corner_cell(way, n) for way, n in CORNER_CELLS]
    n = CORNER_COLS * CORNER_ROWS
    return (
        p.head("EIGHT drawings of a slim L-shaped CORNER BENCH,")
        + "WHAT THESE ARE FOR\n\n"
        "THE CORNER BENCH DRAWN AGAIN, SLIMMER, THIRD TRY (" + OWNER_98 + "; owner, "
        "2026-12-06, of the second try: \"Redo the whole benches. Make them slightly more "
        "narrow\"). Attach `" + CORNER_TRY + "` FIRST: the second try, close to what is "
        "wanted. Keep its look and colours; its row 2 (teal) is right about the backrest. "
        "But its arms are still too deep (make each about a fifth narrower), and in its "
        "row 1 the first two drawings (top quarter empty) have the backrest along the LEFT "
        "or RIGHT edge only, with a seat front and legs along the BOTTOM edge: there too "
        "the backrest must run along the bottom edge, as in row 2. Then attach "
        "`objects_long_11`, the first bench in the game, "
        "FIRST: the corner bench in the game, in its two colours, which IS TOO BIG. Every "
        "arm of it fills its square edge to edge, its back stands as tall as a wardrobe, "
        "and in its top row (top quarter empty) the back runs along ONE outer side only, "
        "with a front face along the bottom, so that the seats face out of the L. Keep its "
        "WOOD, its COLOURS and its pixel style; do NOT keep its size or its shape. Attach "
        "`objects_long_8` (the corner sofa) for the VIEW and the way the back runs along "
        "both outer sides: the new bench is like that sofa, only slimmer still and of "
        "wood.\n\n"
        "In the game a bench of this kind now always has at least one of its two backs "
        "against a wall, so its backs are on the OUTER sides and it faces into the room.\n\n"
        "THE OBJECT\n\n" + CORNER_WHAT + "\n\n"
        "THE TWO VARIANTS\n\n"
        f"- Variant 1 (row 1): {CORNER_LOOKS[1]}.\n"
        f"- Variant 2 (row 2): {CORNER_LOOKS[2]}.\n\n"
        "WHAT TO DRAW - EIGHT CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "In every cell the drawing is the 2 x 2 block: a SQUARE drawing, its L along two "
        "edges of that square, one quarter of it empty. (The quarter names say where the "
        "empty quarter is in the drawing; write nothing of them on the image.)\n\n"
        f"{p.cells_text(cells, CORNER_COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {CORNER_COLS} COLUMNS x {CORNER_ROWS} ROWS\n\n"
        f"{p.grid_text(CORNER_COLS, CORNER_ROWS)}\n"
        "- Each drawing is SQUARE (the 2 x 2 block) and centred in its cell, with a thin "
        "white margin; it does not touch a grid line.\n\n"
        "FINAL CHECK\n\n"
        f"- {CORNER_COLS} x {CORNER_ROWS} equal cells, thin black grid, white background, "
        f"{n} drawings in the order above.\n"
        "- Every arm is TWO FIFTHS OF A SQUARE deep; inside the L an empty white square "
        "more than one and a half squares wide; the empty quarter wholly white.\n"
        "- ALL EIGHT have the backrest along both outer edges: in the drawings with the "
        "TOP quarter empty, the bottom edge is a backrest seen from behind, never a seat "
        "front with legs.\n"
        "- The backrest runs along BOTH outer edges, the seat inside it, facing the empty "
        "quarter; no backrest on the inner side.\n"
        "- Row 1 honey wood, row 2 teal with a striped cushion; the four drawings of a row "
        "are the same bench turned, not mirrored copies with the back on the wrong side.\n")


# ---------------------------------------------------------------------------
# The long bench.
LONG_SHEET = "objects_long_bench_slim2"
# The second try (input/new29), the reference for the third.
LONG_TRY = "objects_long_bench_slim"
LONG_COLS, LONG_ROWS = 2, 2
LONG_RATIO = "1:1"
# Cell order of objects_long_52, the sheet before it.
LONG_CELLS = ["h1", "v1", "h2", "v2"]
# The looks of the bench in use (objects_long_fine_3, accepted 2026-12-04):
# both fit for indoors. (lib/data/settings.dart still says, of FirstOnly.indoor,
# that the second drawing is the green iron park bench; that was true before
# 2026-12-02, docs/Art.md 12.22.)
LONG_LOOKS = {
    1: "PALE HONEY-COLOURED WOOD with a darker rail along the backrest",
    2: "DARK WALNUT WOOD with a thin deep RED cushion pad along the seat",
}
LONG_WAYS = {
    "h": ("LYING ACROSS the cell, three squares long: the low BACKREST (one rail on short "
          "posts) along its TOP edge, the narrow SEAT of planks below it running its whole "
          "length, short LEGS under the seat's front edge at each end and in the middle. "
          "The whole drawing, backrest and legs included, is SEVEN TIMES AS LONG AS IT IS "
          "TALL (two fifths of a square deep): as thin as the standing one"),
    "v": ("STANDING, running from the bottom of the cell to the top, three squares long: "
          "the seat planks running up the cell, the low BACKREST as a thin raised rail along "
          "its RIGHT side, the end of the seat and two short legs showing at the bottom. The "
          "whole drawing is SEVEN TIMES AS TALL AS IT IS WIDE (two fifths of a square wide)"),
}


def long_cell(way):
    n = int(way[1])
    return (f"long bench, variant {n} ({LONG_LOOKS[n].split(' with')[0].lower()}), "
            f"{LONG_WAYS[way[0]]}")


LONG_WHAT = (
    "a SLIM LONG indoor wooden BENCH, a SEAT, seen FROM THE FRONT AND ABOVE like the "
    "furniture of the game. It is three squares long and only TWO FIFTHS OF A SQUARE deep, "
    "backrest and legs included: a narrow seat with a low backrest, like a bench along "
    "a corridor wall, so that the floor shows on both sides of it in the game. Three "
    "equal sections, one per square, each with a plain free stretch of seat where a "
    "round token lies. It must read at once as something to SIT on: NOT a table (a table "
    "has a wide bare top and no backrest), NOT a fence or a rail (the seat is the main "
    "shape), NOT a crate, a door or a cupboard. Fit for indoors: NO iron park-bench ends, "
    "NO grass.")


def long_prompt(p):
    cells = [long_cell(way) for way in LONG_CELLS]
    return (
        p.head("FOUR drawings of a slim LONG BENCH,")
        + "WHAT THESE ARE FOR\n\n"
        "THE LONG BENCH DRAWN AGAIN, SLIMMER, THIRD TRY (" + OWNER_99 + "; owner, "
        "2026-12-06, of the second try: \"Redo everything\", \"slightly more narrow\"). "
        "Attach `" + LONG_TRY + "` FIRST: the second try. Keep its look and colours. Its "
        "STANDING benches (right column) are nearly right: make them a little thinner "
        "still. Its LYING benches (left column) are far too deep, about as deep as the old "
        "bench: draw them as THIN as the standing ones, turned on their side. Then attach "
        "`objects_long_fine_3`, the first bench in the game: "
        "FIRST: its BOTTOM ROW is the long bench in the game, lying and standing, in its "
        "two colours, which IS TOO BIG: lying it is a whole square deep (three times as "
        "long as tall), standing a whole square wide, a wide plank top that fills its "
        "squares like a table or a door. Keep its WOOD, its COLOURS, its backrest rail and "
        "its pixel style; make it HALF AS DEEP. Attach `objects_long_8` (the corner sofa) "
        "for the view of the game's furniture.\n\n"
        "THE OBJECT\n\n" + LONG_WHAT + "\n\n"
        "THE TWO VARIANTS\n\n"
        f"- Variant 1 (row 1): {LONG_LOOKS[1]}.\n"
        f"- Variant 2 (row 2): {LONG_LOOKS[2]}.\n\n"
        "WHAT TO DRAW - FOUR CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(cells, LONG_COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {LONG_COLS} COLUMNS x {LONG_ROWS} ROWS\n\n"
        f"{p.grid_text(LONG_COLS, LONG_ROWS)}\n"
        "- A lying bench spans nearly the whole WIDTH of its cell and is centred, with "
        "plenty of white above and below it; a standing bench spans nearly the whole "
        "HEIGHT of its cell, with plenty of white left and right. Never stretched or "
        "thickened to fill the cell.\n\n"
        "FINAL CHECK\n\n"
        f"- {LONG_COLS} x {LONG_ROWS} equal square cells, thin black grid, white "
        "background, four drawings in the order above.\n"
        "- Lying: SEVEN times as long as tall, as thin as the standing one. Standing: "
        "seven times as tall as wide. The "
        "backrest, seat and legs all inside that slim shape.\n"
        "- Row 1 pale honey wood, row 2 dark walnut with a red cushion; it reads as a "
        "bench to sit on, not a table, a door or a fence.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round12.py.
SHEETS = [CORNER_SHEET, LONG_SHEET]
FIRST_TEXT = ("Then the corner bench and the long bench drawn again, slimmer, a third "
              "time (owner, 2026-12-05, problems 98 and 99: \"too big\"; 2026-12-06: "
              "\"Redo the whole benches. Make them slightly more narrow\").")


def prompts(p):
    return {CORNER_SHEET: corner_prompt(p), LONG_SHEET: long_prompt(p)}


def corner_files():
    return [f"corner_bench_{way}{n}" for way, n in CORNER_CELLS]


def long_files():
    return [f"long_bench_{way}" for way in LONG_CELLS]


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {
        CORNER_SHEET: (
            f"Drawn again, third try ({OWNER_98}; 2026-12-06: \"Redo the whole benches. "
            "Make them slightly more narrow\"): the second try (input/new29) was slim but "
            "two of its wooden turns had the back on one outer side only. Two fifths of a "
            "square deep, the backrest along both outer sides in all eight. Cut OVER "
            + ", ".join(f"wide/{f}.png" for f in corner_files())
            + " and wide/corner_bench.png (docs/Art.md 12.51).",
            f"a {CORNER_RATIO} image, {CORNER_COLS} x {CORNER_ROWS} equal cells; attach FIRST "
            f"sprites/{CORNER_TRY}.png (the second try: the look), then "
            "sprites/objects_long_11.png (the bench in use: the colours, and too big), then "
            "objects_long_8.png (the corner sofa: the view)"),
        LONG_SHEET: (
            f"Drawn again, third try ({OWNER_99}; 2026-12-06: \"Redo everything\"): the "
            "second try (input/new29) lay 0.82 of a square deep. Two fifths of a square "
            "deep, lying and standing. Cut OVER "
            + ", ".join(f"wide/{f}.png" for f in long_files())
            + " and wide/long_bench.png (docs/Art.md 12.51).",
            f"a {LONG_RATIO} image, {LONG_COLS} x {LONG_ROWS} equal square cells; attach "
            f"FIRST sprites/{LONG_TRY}.png (the second try: the look), then "
            "sprites/objects_long_fine_3.png (its bottom row: the bench in use, too "
            "deep), then objects_long_8.png (the view)"),
    }


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/cut_sheets_round10.py with the cutter
# as `c`. Nothing happens until a sheet is in sprites/.

# A slim arm is two fifths of a square deep (the third try, 2026-12-06; half a
# square until then): drawn deeper than this share of a square, the cut says
# so (it is still cut; the owner judges).
DEEP = 0.5
# Inside the L, the square of one and a half squares at the empty quarter is
# floor; drawn on more than this share of it, the bench is not slim.
INSIDE_FILLED = 0.15


def keep_old(c, name):
    """wide/<name>.png to output/old/<name>_before_slim.png, once."""
    path = c.ART / "wide" / f"{name}.png"
    keep = c.ROOT / "output" / "old" / f"{name}_before_slim.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def filled(tile, box):
    alpha = tile.crop(box).getchannel("A")
    return sum(a > 40 for a in alpha.getdata()) / max(1, alpha.width * alpha.height)


def pieces(c, sheet, cols, rows, names):
    """(name, piece) of each drawn cell of a sheet, cleaned as the sheets of
    second tries are; [] when the sheet is not in sprites/."""
    im = c.load(sheet)
    if im is None:
        return []
    c.must_be_cut_out(im, sheet)
    # `even`: a backrest is a long straight dark line and must not pass for a
    # grid line (the kitchen worktop, 2026-12-02).
    grid = c.even_cells(im, cols, rows)
    out = []
    for i, name in enumerate(names):
        box = c.drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {sheet}: the cell of {name} is empty; NOT cut")
            continue
        what = f"{sheet}, {name}"
        piece = c.without_ground_shadow(c.without_specks(im.crop(box), what), what)
        out.append((name, piece))
    return out


def cut_corner(c):
    t = c.TILE
    done = 0
    for name, piece in pieces(c, CORNER_SHEET, CORNER_COLS, CORNER_ROWS, corner_files()):
        way = name[len("corner_bench_"):][:2]
        tile = c.fit(piece, 2 * t, 2 * t)
        x, y = c.EMPTY_QUARTER[way]
        share = filled(tile, (x, y, x + t, y + t))
        if share > 0.1:
            print(f"     {CORNER_SHEET}, {name}: {share:.0%} of the quarter that must be "
                  "empty is drawn on")
        # The floor inside the L: 1.5 squares at the empty quarter's corner.
        x0 = t // 2 if way[1] == "e" else 0
        y0 = 0 if way[0] == "n" else t // 2
        share = filled(tile, (x0, y0, x0 + 3 * t // 2, y0 + 3 * t // 2))
        if share > INSIDE_FILLED:
            print(f"     {CORNER_SHEET}, {name}: {share:.0%} of the floor inside the L is "
                  "drawn on: the arms are not half a square deep")
        keep_old(c, name)
        c.save(tile, "wide", name)
        if name == "corner_bench_ne1":
            keep_old(c, "corner_bench")
            c.save(tile, "wide", "corner_bench")
        done += 1
    return done


def cut_long(c):
    t = c.TILE
    done = 0
    for name, piece in pieces(c, LONG_SHEET, LONG_COLS, LONG_ROWS, long_files()):
        lying = name.endswith(("h1", "h2"))
        size = (3 * t, t) if lying else (t, 3 * t)
        long_side, short_side = ((piece.width, piece.height) if lying
                                 else (piece.height, piece.width))
        if long_side < short_side:
            print(f"     {LONG_SHEET}, {name}: drawn {piece.width} x {piece.height}, the "
                  "wrong way round")
        tile = c.fit(piece, *size)
        depth = 3 * short_side / long_side  # in squares, once fitted
        if depth > DEEP:
            print(f"     {LONG_SHEET}, {name}: {depth:.2f} of a square deep, not about half")
        keep_old(c, name)
        c.save(tile, "wide", name)
        if name == "long_bench_h1":
            keep_old(c, "long_bench")
            c.save(tile, "wide", "long_bench")
        done += 1
    return done


# The hint's lightbulb drawn again (owner, 2026-12-05: "please see
# new28/use_just_lightbulb_from_this.png from which please cut only the
# lightbulb"; docs/Art.md 12.52). The owner's sheet of every bold icon, 1200
# x 896, with the one cell to cut filled black: rays filled cream and a
# screw base with its seam, where the bulb of ui_icons_bold has thin dark
# rays. Copied to sprites/ under this name; only that cell is cut, over
# ui/icon_hint.png, after the bold icons (cut_sheets_round10.cut_all).
BULB_SHEET = "ui_icon_hint_bulb"
BULB_SIZE = (1200, 896)
# The black cell, inside the white lines round it (sheet pixels).
BULB_CELL = (386, 0, 600, 180)
# The black of the cell: no channel above this. The bulb's outline is a
# dark brown, 8 to 20 at most; the fill from the cell's rim stops at it.
BULB_BLACK = 6


def cut_hint_bulb(c):
    """The marked cell of BULB_SHEET -> ui/icon_hint.png: the black round
    the bulb made clear by a fill from the cell's rim, then the glyph read
    on its own art grid and stored as the bold icons are
    (`cut_sheets_round10.icon_on_grid`, `cut_bold_icons`)."""
    import numpy as np
    from PIL import Image
    import cut_sheets_round10 as r10
    path = c.SPRITES / f"{BULB_SHEET}.png"
    if not path.exists():
        return 0
    im = Image.open(path).convert("RGBA")
    if im.size != BULB_SIZE:
        print(f"     {BULB_SHEET}: {im.size[0]} x {im.size[1]}, not "
              f"{BULB_SIZE[0]} x {BULB_SIZE[1]}; NOT cut")
        return 0
    cell = np.asarray(im.crop(BULB_CELL)).copy()
    black = cell[..., :3].max(axis=2) <= BULB_BLACK
    h, w = black.shape
    clear = np.zeros_like(black)
    todo = [(y, x) for y in range(h) for x in (0, w - 1)] + \
           [(y, x) for x in range(w) for y in (0, h - 1)]
    while todo:
        y, x = todo.pop()
        if y < 0 or x < 0 or y >= h or x >= w or clear[y, x] or not black[y, x]:
            continue
        clear[y, x] = True
        todo += [(y + 1, x), (y - 1, x), (y, x + 1), (y, x - 1)]
    cell[clear, 3] = 0
    piece = Image.fromarray(cell, "RGBA")
    piece = piece.crop(piece.getchannel("A").getbbox())
    # The sheet is half the size of ui_icons_bold (2400 x 1792): an art
    # pixel is 5 to 6 of its pixels, and icon_on_grid looks for 8 to 11,
    # where it finds two art pixels as one. Made twice as large first.
    piece = piece.resize((piece.width * 2, piece.height * 2), Image.NEAREST)
    glyph, t = r10.icon_on_grid(c, piece)
    side = max(glyph.size)
    square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    square.alpha_composite(glyph, ((side - glyph.width) // 2, (side - glyph.height) // 2))
    k = -(-c.TILE // side)
    print(f"     {BULB_SHEET}: icon_hint {glyph.width} x {glyph.height} art pixels "
          f"(a pixel {t:.2f} of the sheet), stored {side * k} ({k} x)")
    c.save(square.resize((side * k, side * k), Image.NEAREST), "ui", "icon_hint")
    return 1


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-05: the corner bench, slim": cut_corner(c),
            "2026-12-05: the long bench, slim": cut_long(c),
            "2026-12-05: the hint's lightbulb, again": cut_hint_bulb(c)}


# ---------------------------------------------------------------------------
# The object drawings measured too dark, drawn anew and lighter (owner,
# 2026-12-06: "As light as the rest", "Only the dark drawings", "Fresh
# drawings"; docs/Art.md 12.56): tool/sprite_prompts_round14.py, joined here
# as this file is joined in round 12. Once both bench sheets have arrived,
# the owner line names only the new round.
import sprite_prompts_round14 as round14  # noqa: E402

BENCH_SHEETS = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in BENCH_SHEETS):
    FIRST_TEXT = round14.FIRST_TEXT
else:
    FIRST_TEXT += " " + round14.FIRST_TEXT
SHEETS += round14.SHEETS
_prompts_before_round14 = prompts
_notes_before_round14 = notes
_cut_all_before_round14 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round14(p), **round14.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round14(p), **round14.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round14(c), **round14.cut_all(c)}


def main():
    """The two prompts, each with its heading, to output/prompts_1206/ (the
    third try; the first two went to output/prompts_1205/). The light round
    writes its own: tool/sprite_prompts_round14.py."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_1206"
    out.mkdir(parents=True, exist_ok=True)
    texts = prompts(p)
    why = notes(p)
    bar = "=" * 78
    parts = []
    for i, sheet in enumerate(BENCH_SHEETS, start=1):
        ratio = CORNER_RATIO if sheet == CORNER_SHEET else LONG_RATIO
        text = (f"{bar}\nPROMPT {i} OF {len(BENCH_SHEETS)}  -  save as {sheet}.png\n"
                f"Generate this ONE image now, by itself (image {i} of {len(BENCH_SHEETS)}). "
                f"Aspect ratio: {ratio}. Save as {sheet}.png.\n"
                f"Why: {why[sheet][0]}\nAsk for: {why[sheet][1]}\n{bar}\n\n"
                + texts[sheet].rstrip() + "\n")
        (out / f"{sheet}.txt").write_text(texts[sheet], encoding="utf-8")
        parts.append(text)
    both = out / "bench_prompts.txt"
    both.write_text(
        "TO THE IMAGE TOOL: two SEPARATE jobs. Make the image for prompt 1 only, then the "
        "image for prompt 2 only. One prompt = one image.\n\n\n" + "\n\n\n".join(parts),
        encoding="utf-8")
    for sheet in BENCH_SHEETS:
        print(f"wrote {out / (sheet + '.txt')}")
    print(f"wrote {both}")


if __name__ == "__main__":
    main()
