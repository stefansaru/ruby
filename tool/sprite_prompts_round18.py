"""The wide STANDING drawings asked again NARROWER, and the BAR COUNTER asked
again BIGGER (owner, 2026-12-10, evening, TODO 332; docs/Art.md 12.61).
Wired in at the end of tool/sprite_prompts_round17.py (its SHEETS,
FIRST_TEXT, prompts, notes and cut_all), as round 17 is in round 16, so that
tool/write_sprite_prompts.py, which has a line cap, does not change. Cut by
cut_all below, called from cut_all of round 17; a sheet not in sprites/ is
skipped.

The owner, 2026-12-10, evening, on more4/home-23-rect: "The vertical kitchen
object is too wide and gives the impression that no-one can sit beside it,
perhaps it should be slightly smaller, narrower. Maybe there are other
objects in this situation. Please analyze." And on hotel-7 and train-4: "the
bar object with two stools could be drawn bigger."

tool/measure_widths.py measured every long drawing as the player sees it
(docs/Art.md 12.61): of the furniture people sit or stand AT, sixteen kinds
stand 0.78 to 0.95 of their square wide (the kitchen worktop 0.90 and 0.95),
so a standing counter fills its column edge to edge like a wall. Those are
asked again here, standing only, two fifths to a half of a square wide with
the floor showing beside them, as the benches were asked (12.54); each keeps
the colours and the things on top of its drawing in use, which is attached.
The bar counter (0.54 and 0.70 of its two squares long when lying) is asked
again in all four drawings, filling its squares' length, the stools in front.

  sprites/objects_narrow_1.png (8 x 2, 16:9): the standing drawings v1 and v2 of
      kitchen worktop, counter, long table, coffee bar, reception desk, shop
      counter, service counter, bank teller counter
  sprites/objects_narrow_2.png (8 x 2, 16:9): the same of display case, praline
      counter, pastry case, serving counter, long desk, work table, wrapping
      table, tool bench
      -> wide/<name>_v1.png and _v2.png (replaced; the old kept in
         output/old/<name>_before_narrow.png)
  sprites/objects_bar_big.png (2 x 2, 1:1): bar counter h1, h2, v1, v2
      -> wide/bar_counter_h1.png, _h2, _v1, _v2 and bar_counter.png (the old
         kept in output/old/<name>_before_big.png)

The reference for each narrow sheet is one picture made here from the
drawings in use, laid in the same cells (output/round_1210/<sheet>_refs.png;
`py -3 tool/sprite_prompts_round18.py refs`), so the model sees what each
cell's object looks like and only changes its width.

Writes the prompts on their own: py -3 tool/sprite_prompts_round18.py (to
output/prompts_narrow/); tool/write_sprite_prompts.py also writes them with
the rest. Generated through the local MCP (docs/Art.md 12.59): Gemini first,
OpenAI after two failures, five tries a sheet at most.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REFS = ROOT / "output" / "round_1210"

OWNER = ("owner, 2026-12-10, evening: \"The vertical kitchen object is too wide and gives the "
         "impression that no-one can sit beside it, perhaps it should be slightly smaller, "
         "narrower. Maybe there are other objects in this situation. Please analyze.\" and "
         "\"the bar object with two stools could be drawn bigger\"")

NARROW_1, NARROW_2, BAR = "objects_narrow_1", "objects_narrow_2", "objects_bar_big"
NARROW_COLS, NARROW_ROWS, NARROW_RATIO = 8, 2, "16:9"
BAR_COLS, BAR_ROWS, BAR_RATIO = 2, 2, "1:1"
NARROW_WIDTH = 0.45  # of a square: the width the reference picture is squashed to

# file stem -> (name in the game, what it is in a few words: the attached
# drawing in use shows the rest).
KINDS = {
    "kitchen_worktop": ("KITCHEN WORKTOP", "a run of kitchen cupboards with a worktop, a hob of "
                        "two rings at the top end, a kettle and a chopping board"),
    "counter": ("COUNTER", "a shop or kitchen counter with a stone top, a brass till at one end "
                "and a bread board with a loaf at the other"),
    "long_table": ("LONG TABLE", "a long dining table on legs, laid simply with plates and one "
                   "big dish on each square"),
    "coffee_bar": ("COFFEE BAR", "a coffee house counter with a tiled front, an espresso machine "
                   "on one square and a grinder with cups on the other"),
    "reception_desk": ("RECEPTION DESK", "a hotel reception desk with a guest book, a small brass "
                       "lamp and a tray of letters"),
    "shop_counter": ("SHOP COUNTER", "a plain shop counter with a brass till at one end and a "
                     "stack of paper bags at the other"),
    "service_counter": ("SERVICE COUNTER", "a bank or post office counter with a till, an open "
                        "ledger and a stack of papers"),
    "bank_teller_counter": ("BANK TELLER COUNTER", "a counter with a low glass screen along its "
                            "back edge, an arched window in each square"),
    "display_case": ("DISPLAY CASE", "a museum's glass case on a wooden base, a vase and a "
                     "seashell with a fossil inside"),
    "praline_counter": ("PRALINE COUNTER", "a chocolate shop's low glass-fronted counter with "
                        "big chocolates in paper cups under the glass"),
    "pastry_case": ("PASTRY CASE", "a bakery's low glass counter with loaves, croissants and a "
                    "tart under the glass"),
    "serving_counter": ("SERVING COUNTER", "a canteen's steel counter with square food trays, a "
                        "soup pot and a stack of plates"),
    "long_desk": ("LONG DESK", "a long office desk with a lamp, papers and a few books"),
    "work_table": ("WORK TABLE", "a toy workshop's heavy table with a half-made toy boat, a "
                   "mallet and a pot of brushes"),
    "wrapping_table": ("WRAPPING TABLE", "a workshop table with a roll of striped or dotted "
                       "paper, scissors and spools of ribbon"),
    "tool_bench": ("TOOL BENCH", "a garage workbench with a vice, a toolbox, a hammer and a low "
                   "pegboard of three tools"),
}
NARROW_SHEETS = {
    NARROW_1: ["kitchen_worktop", "counter", "long_table", "coffee_bar", "reception_desk",
               "shop_counter", "service_counter", "bank_teller_counter"],
    NARROW_2: ["display_case", "praline_counter", "pastry_case", "serving_counter", "long_desk",
               "work_table", "wrapping_table", "tool_bench"],
}
BAR_FILES = ["bar_counter_h1", "bar_counter_h2", "bar_counter_v1", "bar_counter_v2"]


def narrow_files(sheet):
    """[file stem] in cell order: v1 then v2 of each kind, row by row."""
    return [f"{k}_{v}" for k in NARROW_SHEETS[sheet] for v in ("v1", "v2")]


# ---------------------------------------------------------------------------
# The reference picture: the drawings in use in the cells they are asked
# again in. Made from assets/art/wide/, white cells, thin black lines.


def refs_path(sheet):
    return REFS / f"{sheet}_refs.png"


def make_refs(sheet, cell=256):
    """The drawings in use laid in the sheet's cells; returns the path."""
    from PIL import Image, ImageDraw
    cols, rows = NARROW_COLS, NARROW_ROWS
    cw, ch = cell, int(cell * 2.25)  # the cells of an 8 x 2 sheet at 16:9
    im = Image.new("RGBA", (cols * cw + 1, rows * ch + 1), (255, 255, 255, 255))
    draw = ImageDraw.Draw(im)
    for i, stem in enumerate(narrow_files(sheet)):
        x0, y0 = (i % cols) * cw, (i // cols) * ch
        path = ROOT / "assets" / "art" / "wide" / f"{stem}.png"
        if path.exists():
            piece = Image.open(path).convert("RGBA")
            box = piece.getchannel("A").point(lambda a: 255 if a > 40 else 0).getbbox()
            if box:
                piece = piece.crop(box)
            # Squashed to the width wanted (try 1 of 2026-12-10 copied the
            # reference's width, 0.65 to 0.8 of a square: the model follows
            # the picture more than the words, so the picture is narrow).
            tall = ch * 0.8
            size = (max(1, round(tall / 2 * NARROW_WIDTH)), round(tall))
            small = piece.resize(size, Image.NEAREST)
            im.alpha_composite(small, (x0 + (cw - size[0]) // 2, y0 + (ch - size[1]) // 2))
    for k in range(cols + 1):
        draw.line([(k * cw, 0), (k * cw, rows * ch)], fill=(0, 0, 0, 255), width=1)
    for k in range(rows + 1):
        draw.line([(0, k * ch), (cols * cw, k * ch)], fill=(0, 0, 0, 255), width=1)
    out = refs_path(sheet)
    out.parent.mkdir(parents=True, exist_ok=True)
    im.convert("RGB").save(out, format="PNG", optimize=True)
    return out


# ---------------------------------------------------------------------------
# The prompts.

WHAT_NARROW = (
    "WHAT THESE ARE FOR. Each cell holds ONE piece of long furniture of the game STANDING: "
    "it covers two map squares one above the other, so it runs from near the top of its cell "
    "to near the bottom, seen FROM THE FRONT AND ABOVE as all the game's furniture is. "
    "People sit or stand AT these: a cook at the worktop, a clerk at the counter, a family "
    "at the table. The drawings in use fill their column EDGE TO EDGE, nearly a whole square "
    "wide, so a standing counter reads as a wall and nobody seems able to sit at it. Each is "
    "drawn again NARROWER: the SAME object, the SAME colours and the SAME things on its top "
    "as its drawing in use (attached, in the same cell), but only TWO FIFTHS TO A HALF of a "
    "square wide, with floor (white here) showing on BOTH sides of it. Its length does not "
    "change: it still runs the two squares.")

NARROW_RULES = (
    "THE WIDTH RULE. A cell is about 1 unit wide and 2.25 units tall. The drawing is about "
    "1.8 units tall (two squares, 0.9 of each) and between 0.36 and 0.45 units wide, "
    "centred left to right: a tall slim shape with clear white on its left and right, more "
    "white than drawing. NEVER wider than half the cell. The things on top are drawn "
    "SMALLER to fit the narrower top, fewer if they must (two or three big things, never a "
    "crowd), but the object stays recognisable as the same kind: a hob is still a hob, a "
    "till still a till, a glass screen still a glass screen.")

SAME_LOOK = (
    "THE SAME LOOK. The attached picture shows the drawing in use for every cell, in the "
    "same cell: keep its wood, its paint, its top colour, its tiles and its things on top, "
    "so that the player reads the same object; only the width changes. The second drawing "
    "of each pair (the right-hand cell) keeps ITS colours, which differ from the first's.")


def narrow_cells(sheet):
    out = []
    for stem in NARROW_SHEETS[sheet]:
        name, what = KINDS[stem]
        out.append(f"{name}, first drawing, STANDING: {what}; its colours as in the attached "
                   "cell; two fifths to a half of a square wide")
        out.append(f"{name}, second drawing, STANDING: the same kind, the same size and view, "
                   "in the colours of the attached cell (they differ from the first's)")
    return out


def narrow_prompt(p, sheet):
    import sprite_prompts_round11 as round11
    p.RATIOS.setdefault((NARROW_COLS, NARROW_ROWS), NARROW_RATIO)  # tall cells, this round only
    cols, rows = NARROW_COLS, NARROW_ROWS
    return (
        p.head("SIXTEEN STANDING drawings of the game's long counters, tables and desks, "
               "each covering two squares one above the other, drawn NARROWER,")
        + WHAT_NARROW + "\n\n"
        + NARROW_RULES + "\n\n"
        + SAME_LOOK + "\n\n"
        f"Attach `{sheet}_refs`: the sixteen drawings in use in the same {cols} x {rows} "
        "cells, SQUASHED to the width wanted. Each cell of yours has EXACTLY the outline, "
        "height and width of the attached cell's shape (that narrow), with the LOOK of its "
        "colours and things; but draw the things on top properly, in their true round or "
        "square proportions and smaller, not squashed as they are in the attached picture.\n\n"
        "THE VIEW. Exactly the view of the drawings in use: the object's TOP FACE is a long "
        "narrow strip running from the top of the cell to near the bottom, with its things "
        "on it seen from above, and its FRONT FACE (the cupboard doors, the panels, the legs) "
        "is the short end at the BOTTOM of the strip, as if the object ran away from the "
        "viewer. NOT seen from a corner, NOT slanting, NO side face along the long sides. NO "
        "floor, NO wall, NO rug, NO cast shadow: nothing but the object on plain white.\n\n"
        "PIXEL ART, FLAT. Crisp square pixels at about 80 pixels across one map square, "
        "so about 160 art pixels tall and 32 to 40 wide for each drawing; a dark 1-2 pixel "
        "outline round the object and round each thing on it; flat shading; NO "
        "anti-aliasing, NO blur, NO painted texture. Medium and light warm colours, as the "
        "drawings in use (no near-black, no deep maroon).\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(narrow_cells(sheet), cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell, about 0.8 of the cell's HEIGHT and no more "
        "than HALF the cell's WIDTH, with clear white on every side. NOTHING touches a grid "
        "line.\n"
        "- All drawings share one scale and one viewpoint.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal tall cells, thin black grid, white background, sixteen "
        "drawings in the order above, each STANDING (tall, not lying).\n"
        "- EVERY drawing is narrower than half its cell: hold a finger over the middle "
        "half of a cell and the drawing is hidden.\n"
        "- Each pair is the same kind of object twice, the first in the first cell's "
        "colours and the second in the second's, as attached.\n"
        "- Shrunk to 40 pixels wide a square, each can still be named at a glance.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


BAR_CELLS = [
    "BAR COUNTER, first drawing, LYING: the bar running the WHOLE width of the cell (its two "
    "squares side by side), its top seen from above with a brass rail along its front edge, "
    "its back (the wall side) along the TOP, a low panelled front face below the top, and "
    "in front of it along the BOTTOM edge TWO round bar STOOLS on brass legs, one under each "
    "square, their seats seen from above; on its top only three big things: a teapot, a "
    "cake under a glass dome and two glasses. A warm reddish-tan CHERRY-wood top with "
    "CREAM-painted front panels, a brass rail and RED-cushioned stools",
    "BAR COUNTER, second drawing, LYING: the same bar, the same size and view, in "
    "honey-coloured OAK with a brass rail and DARK-GREEN cushioned stools",
    "BAR COUNTER, first drawing, STANDING: the same first bar turned upright, running the "
    "WHOLE height of the cell (its two squares one above the other), its back along the "
    "LEFT edge, its front face and brass rail on the right, and the two stools standing at "
    "its RIGHT, one beside each square; cherry wood, cream panels, red stools",
    "BAR COUNTER, second drawing, STANDING: the same as the third cell in the colours of "
    "the second: honey oak, dark-green stools",
]


def bar_prompt(p):
    import sprite_prompts_round11 as round11
    cols, rows = BAR_COLS, BAR_ROWS
    return (
        p.head("FOUR drawings of the game's BAR COUNTER with its two stools, lying and "
               "standing, each covering two squares, drawn BIGGER,")
        + "WHAT THESE ARE FOR. The bar counter of the game's hotel bar and dining car covers "
        "two map squares in a row, with a stool in front of each square; the drawings in use "
        "fill only 0.54 and 0.70 of their two squares' length and look small on the map (" +
        OWNER.split(" and ")[-1] + "). Drawn again BIGGER: the bar runs the FULL length of its "
        "two squares, nearly edge to edge of the cell, the stools in front of it inside the "
        "same depth, so bar and stools together are twice as long as deep.\n\n"
        "THE SIZE RULE. Lying (the first row): the drawing is about 0.92 of the cell's width "
        "and about 0.46 of its height (two squares long, one deep: the bar's top and front "
        "take the upper half of that depth, the stools the lower half). Standing (the second "
        "row): about 0.92 of the cell's height and 0.46 of its width, the bar on the left "
        "and the stools on the right. The bar is LONG and the stools belong to it: nothing "
        "else is drawn.\n\n"
        "THE VIEW. Seen FROM THE FRONT AND ABOVE as all the game's furniture: the bar's top "
        "a long strip seen from above, its front face below (lying) or at its right "
        "(standing), the stool seats as round discs seen from above. NOT seen from a corner, "
        "NO side face at the end. NO floor, NO wall, NO people, NO cast shadow: nothing but "
        "the bar and its stools on plain white.\n\n"
        "PIXEL ART, FLAT. Crisp square pixels at about 80 pixels across one map square (so "
        "about 160 art pixels along the bar), a dark 1-2 pixel outline, flat shading, NO "
        "anti-aliasing, NO blur. Medium and light warm colours: cherry and honey wood, cream "
        "panels, brass; no near-black. NO till, NO bottles of drink, NO taps.\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(BAR_CELLS, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell; the lying ones span about 0.92 of the cell's "
        "width, the standing ones about 0.92 of its height. NOTHING touches a grid line.\n"
        "- ONLY the 2 x 2 grid: ONE vertical and ONE horizontal black line through the "
        "middle and the outer frame, NOTHING else. NO graph paper, NO lattice of small "
        "squares, NO guide lines behind or across the drawings (try 1 of 2026-12-10 drew an "
        "8 x 8 lattice over the whole image and could not be cut).\n"
        "- DEPTH: bar top, front face and stools TOGETHER are HALF as deep as the bar is "
        "long: lying, 0.92 of the cell wide and 0.46 of the cell tall in all; the stools are "
        "round seats SEEN STRAIGHT FROM ABOVE, a disc with its cushion and NO legs showing "
        "(the legs are under the seat), touching the bar's front, so that they do not add a "
        "second row (try 2 of 2026-12-10 gave them long legs and the whole came out 1.4 "
        "times as long as deep, not 2). The bar's front face is LOW, a quarter of the top's "
        "depth. Standing, 0.92 tall and 0.46 wide in all, the stools touching the bar's "
        "right side.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal square cells, thin black grid, white background, two "
        "lying bars above two standing bars; no other line anywhere on the image.\n"
        "- Each lying drawing (bar AND stools) fits a box twice as wide as tall; each "
        "standing one a box twice as tall as wide.\n"
        "- Every bar runs the full length of its two squares: twice as long as bar and "
        "stools together are deep.\n"
        "- Two stools in front of each bar, one for each square; cells 1 and 3 cherry and "
        "red, cells 2 and 4 oak and green.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round17.py.
SHEETS = [NARROW_1, NARROW_2, BAR]
RATIOS = {NARROW_1: NARROW_RATIO, NARROW_2: NARROW_RATIO, BAR: BAR_RATIO}
FIRST_TEXT = ("The wide standing counters, tables and desks asked again narrower, two fifths to a "
              "half of a square wide, and the bar counter asked again bigger (" + OWNER + "; "
              "measured by tool/measure_widths.py, docs/Art.md 12.61).")


def prompts(p):
    return {NARROW_1: narrow_prompt(p, NARROW_1), NARROW_2: narrow_prompt(p, NARROW_2),
            BAR: bar_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    out = {}
    for sheet in (NARROW_1, NARROW_2):
        files = narrow_files(sheet)
        out[sheet] = (
            "The standing drawings of these counters, tables and desks fill 0.78 to 0.95 of "
            "their square's width, so no one seems able to sit at them (" + OWNER + "). Drawn "
            "again two fifths to a half of a square wide, the same look. Cut OVER "
            + ", ".join(f"wide/{f}.png" for f in files) + " (docs/Art.md 12.61); the old kept "
            "in output/old/<name>_before_narrow.png.",
            f"a {NARROW_RATIO} image, {NARROW_COLS} x {NARROW_ROWS} equal tall cells; attach "
            f"output/round_1210/{sheet}_refs.png (the drawings in use, the look of each cell)")
    out[BAR] = (
        "The bar counter fills 0.54 and 0.70 of its two squares' length (" + OWNER + "). Drawn "
        "again filling them, the stools in front. Cut OVER "
        + ", ".join(f"wide/{f}.png" for f in BAR_FILES) + " and wide/bar_counter.png "
        "(docs/Art.md 12.61); the old kept in output/old/<name>_before_big.png.",
        f"a {BAR_RATIO} image, {BAR_COLS} x {BAR_ROWS} equal square cells; attach "
        "assets/art/wide/bar_counter_h1.png and bar_counter_h2.png (the look)")
    return out


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round17.py with the
# cutter as `c`. Nothing happens until a sheet is in sprites/.

NARROW_MAX = 0.55  # a standing drawing's width as a share of its square, after the cut
BAR_MIN = 0.85     # the bar's length as a share of its two squares


def keep_old(c, name, tag):
    """wide/<name>.png to output/old/<name>_before_<tag>.png, once."""
    path = c.ART / "wide" / f"{name}.png"
    keep = c.ROOT / "output" / "old" / f"{name}_before_{tag}.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def shares(piece, lying):
    """(length share of its two squares, depth share of one) as the view fits it."""
    long_px, short_px = (piece.width, piece.height) if lying else (piece.height, piece.width)
    scale = min(1.9 / long_px, 0.95 / short_px)
    return long_px * scale / 2, short_px * scale


def cut_narrow(c, sheet):
    import sprite_prompts_round14 as round14
    t = c.TILE
    done = 0
    for name, piece in round14.pieces(c, sheet, NARROW_COLS, NARROW_ROWS, narrow_files(sheet)):
        length, width = shares(piece, lying=False)
        if width > NARROW_MAX:
            print(f"     {sheet}, {name}: still {width:.2f} of a square wide (at most "
                  f"{NARROW_MAX} wanted); cut all the same, the owner judges")
        if piece.height < 1.7 * piece.width:
            print(f"     {sheet}, {name}: drawn {piece.width} x {piece.height}, "
                  f"{piece.height / piece.width:.2f} times as tall as wide, not 2")
        tile = c.fit(piece, t, 2 * t)
        round14.say_if_dark(sheet, name, tile)
        keep_old(c, name, "narrow")
        c.save(tile, "wide", name)
        print(f"     {sheet}, {name}: {width:.2f} of a square wide, {length:.2f} of its "
              "squares long")
        done += 1
    return done


def cut_bar(c):
    import sprite_prompts_round14 as round14
    t = c.TILE
    done = 0
    for name, piece in round14.pieces(c, BAR, BAR_COLS, BAR_ROWS, BAR_FILES):
        lying = name[-2] == "h"
        length, depth = shares(piece, lying)
        if length < BAR_MIN:
            print(f"     {BAR}, {name}: only {length:.2f} of its two squares long (at least "
                  f"{BAR_MIN} wanted); cut all the same, the owner judges")
        tile = c.fit(piece, *((2 * t, t) if lying else (t, 2 * t)))
        round14.say_if_dark(BAR, name, tile)
        keep_old(c, name, "big")
        c.save(tile, "wide", name)
        if name.endswith("_h1"):
            keep_old(c, "bar_counter", "big")
            c.save(tile, "wide", "bar_counter")
        print(f"     {BAR}, {name}: {length:.2f} of its squares long, {depth:.2f} deep")
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-10: the wide standing drawings narrower, sheet 1": cut_narrow(c, NARROW_1),
            "2026-12-10: the wide standing drawings narrower, sheet 2": cut_narrow(c, NARROW_2),
            "2026-12-10: the bar counter bigger": cut_bar(c)}


# ---------------------------------------------------------------------------
# Blank tables and counters, and the tops laid on them by room (owner,
# 2026-12-10, evening, TODO 332; docs/Art.md 12.62):
# tool/sprite_prompts_round19.py, joined here as this file is joined in
# round 17. Once this round's sheets have arrived, the owner line names only
# the new round.
import sprite_prompts_round19 as round19  # noqa: E402

NARROW_SHEET_NAMES = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in NARROW_SHEET_NAMES):
    FIRST_TEXT = round19.FIRST_TEXT
else:
    FIRST_TEXT += " " + round19.FIRST_TEXT
SHEETS += round19.SHEETS
RATIOS.update(round19.RATIOS)
_prompts_before_round19 = prompts
_notes_before_round19 = notes
_cut_all_before_round19 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round19(p), **round19.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round19(p), **round19.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round19(c), **round19.cut_all(c)}


def main(argv=None):
    """The prompts, with their headings, to output/prompts_narrow/; `refs`
    makes the reference pictures only."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    argv = sys.argv[1:] if argv is None else argv
    if argv[:1] == ["refs"]:
        for sheet in (NARROW_1, NARROW_2):
            print(f"wrote {make_refs(sheet)}")
        return
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_narrow"
    out.mkdir(parents=True, exist_ok=True)
    texts, why = prompts(p), notes(p)
    bar = "=" * 78
    own = [NARROW_1, NARROW_2, BAR]  # round 19's go to their own folder
    for i, sheet in enumerate(own, start=1):
        (out / f"{sheet}.txt").write_text(
            f"{bar}\nPROMPT {i} OF {len(own)}  -  save as {sheet}.png\n"
            f"Generate this ONE image now, by itself. Aspect ratio: {RATIOS[sheet]}. "
            f"Save as {sheet}.png.\nWhy: {why[sheet][0]}\nAsk for: {why[sheet][1]}\n{bar}\n\n"
            + texts[sheet].rstrip() + "\n", encoding="utf-8")
        print(f"wrote {out / (sheet + '.txt')}")
    for sheet in (NARROW_1, NARROW_2):
        print(f"wrote {make_refs(sheet)}")


if __name__ == "__main__":
    main()
