"""The standing washing line asked again with its washing on ONE side of the
line (owner, 2026-12-07, problem 129; docs/Art.md 12.57). Wired in at the
end of tool/sprite_prompts_round14.py (its SHEETS, FIRST_TEXT, prompts,
notes and cut_all), as round 14 is in round 13, so that
tool/write_sprite_prompts.py, which has a line cap, does not change. Cut by
cut_all below, called from cut_all of round 14; a sheet not in sprites/ is
skipped.

The owner, 2026-12-07, on a page of the Cats book (input/problem129.png, the
washing line standing in column 6, rows 7 to 9 of the Rooftops): "The thing
on which clothes are dried has clothes on both left and right sides. Clothes
should be on only one side. I think we should regenerate that image."

The drawing is wide/washing_line_v1.png, variant 1 STANDING (objects_long_62,
2026-12-03): its washing is pegged at its middle and spread both ways, left
and right of the line, as that prompt asked ("nothing hanging off to one
side"); that ask is reversed here. The other three drawings of the washing
line stay: the two lying ones hang below their line, and the standing
variant 2 already hangs all its washing to the LEFT. The washing line is
three squares long (Shape.three in lib/data/cats.dart) and blocks them.

  sprites/objects_washing_line_1.png (1 x 1, 1:1): the washing line,
      variant 1, standing -> OVER wide/washing_line_v1.png

The file replaced is kept once in output/old/washing_line_v1_before_one_side.png.

Writes the prompt on its own: py -3 tool/sprite_prompts_round15.py (to
output/prompts_washing_line/); tool/write_sprite_prompts.py also writes it
with the rest, into output/prompts/ and all_art_prompts.txt.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER = ("owner, 2026-12-07, problem 129: \"The thing on which clothes are dried has "
         "clothes on both left and right sides. Clothes should be on only one side. I think "
         "we should regenerate that image.\"")

SHEET = "objects_washing_line_1"
COLS, ROWS, RATIO = 1, 1, "1:1"
# The file the one cell is cut over (wide/), three squares standing.
NAME = "washing_line_v1"
# The sheet the washing lines in the game came on (all four accepted,
# docs/Art.md 12.27), and the sheets that show the view of the game's long
# objects standing.
CAME = "objects_long_62"
VIEW_SHEETS = ["objects_long_18", "objects_long_42"]
# The tone wanted: the game's honey-wood furniture (docs/Art.md 12.56).
TONE_SHEETS = ["objects_indoor"]

CELL = ("WASHING LINE, VARIANT 1 (honey-wood posts, blue shirts and yellow towels), "
        "VERTICAL (running top to bottom, THREE times as tall as wide); every piece of "
        "washing hangs to the LEFT of the line, nothing to its right")

WHAT = (
    "A WASHING LINE on the flat roofs of a town, where cats roam: a line to dry clothes "
    "on, taut between two short wooden POSTS, one at each end, with the washing pegged to "
    "it. It covers THREE squares of the map in a line and BLOCKS them (nobody can be on "
    "it). This drawing is the line STANDING: it runs from a short post at the TOP of the "
    "cell to a short post at the BOTTOM, the line a thin straight rope down the cell, seen "
    "from the front and above as the game's other long objects are.")

ONE_SIDE = (
    "THE ONE CHANGE: ALL THE WASHING ON ONE SIDE (" + OWNER + "). The drawing in the game "
    "has its washing pegged at the middle and spread out BOTH ways, to the left AND to the "
    "right of the line, so that at game size it reads as a fishbone or a coat stand. Draw "
    "every piece of washing hanging off the line to its LEFT ONLY: each piece pegged to "
    "the line by its top edge with one or two little pegs, and hanging away from the line "
    "towards the left, a little longer than wide, its far edge loose. NOTHING of the "
    "washing crosses to the RIGHT of the line: to the right of the rope there is only the "
    "white of the cell. The line itself runs down the RIGHT part of the drawing, its two "
    "posts there, and the washing fills the space to its left. Four or five pieces, one "
    "after another down the whole line, so that each of the three squares holds an equal "
    "part of the washing: two BLUE SHIRTS (short sleeves, a collar, a few buttons) and "
    "two or three YELLOW TOWELS (plain, with a thin darker stripe near one end), "
    "alternating. The game's other standing washing line (variant 2 on the attached "
    "`" + CAME + "`, grey metal posts, a striped towel, green dresses and a pillowcase) "
    "already hangs its washing to the left: this one does the same, in its own colours.")

COLOURS = (
    "COLOURS. The same object as the LYING washing line of variant 1 on `" + CAME + "` "
    "(it stays in the game): its BLUE SHIRTS and YELLOW TOWELS and its wooden posts, so "
    "that lying and standing are plainly the same washing line. The posts in a MEDIUM "
    "HONEY-BROWN wood, the rope a light tan, the shirts a mid sky blue, the towels a warm "
    "sunny yellow: no darker in tone than the game's honey-wood shelf, stool, table and "
    "wardrobe (the attached `objects_indoor`), and NOT darker than the drawing it replaces. "
    "The only dark colour is the 1-2 pixel outline and a few small shadows inside a fold. "
    "The light comes from the top left, as on every drawing of the game.")


def prompt(p):
    import sprite_prompts_round11 as round11
    return (
        p.head("ONE drawing of a LARGE OBJECT, the WASHING LINE, standing, covering THREE "
               "squares of the map, drawn again with its washing on ONE side,")
        + "WHAT THIS IS FOR\n\n"
        "Most objects of the game fill one map cell. This one covers THREE neighbouring "
        "cells in a line. The game treats every cell of an object separately, so the "
        "object must be spread EVENLY over its three cells: cut in three, each third holds "
        "an equal part of it, and each part still reads as part of a washing line seen "
        "alone. An object can lie left to right in a room or run top to bottom; the game "
        "does NOT rotate pictures, so each direction is its own drawing. This sheet asks "
        "ONLY the standing (top to bottom) drawing of variant 1; the lying drawings and "
        "the standing variant 2 are in the game and stay.\n\n"
        + WHAT + "\n\n"
        + ONE_SIDE + "\n\n"
        + COLOURS + "\n\n"
        "Attach FIRST `" + CAME + "`, the sheet the washing lines in the game came on: "
        "its lying variant 1 for the colours, its standing variant 2 for washing hung to "
        "one side, and all of it for the size, view and pixel style. Then attach "
        + ", ".join(f"`{s}`" for s in TONE_SHEETS) + " (the tone wanted) and "
        + ", ".join(f"`{s}`" for s in VIEW_SHEETS) + " (the view of the game's long "
        "objects, standing).\n\n"
        "SIMPLE AND READABLE. In the game a map square is often only 40 pixels wide. Draw "
        "ONLY the posts, the rope, the pegs and the four or five big pieces of washing, each "
        "with its own clear dark outline; no clutter. Pixel size: about 80 pixels across "
        "each square the object covers. Crisp square pixel art with a dark outline and flat "
        "shading: NOT smoother, NOT painted, NO anti-aliasing.\n\n"
        "THE VIEW. Seen FROM THE FRONT AND ABOVE, the view of the game's furniture. NO cast "
        "shadow under the line, the posts or the washing, and NO shadow on the ground: "
        "nothing but the object on plain white. NO roof tiles, NO floor, NO chimney drawn "
        "round it.\n\n"
        "NO SOCKS. NO sock, NO stocking, NO woollens and NO knitting anywhere on the line "
        "(the sock is a find of cat mode, never drawn as decoration).\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {COLS * ROWS} CELL\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text([CELL], COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {COLS} COLUMN x {ROWS} ROW\n\n"
        f"{p.grid_text(COLS, ROWS)}\n"
        "- The one cell holds ONE drawing, centred. The drawing has its TRUE SHAPE: a tall "
        "strip down the middle of the cell, THREE times as tall as it is wide, reaching "
        "almost from the top of the cell to the bottom; the cell stays white to its left "
        "and right. Never stretched to the shape of the cell. NOTHING touches the frame.\n"
        "- The background is plain WHITE all round, so that the drawing can be cut out "
        "cleanly: no pale grey, no texture, no vignette.\n\n"
        "FINAL CHECK\n\n"
        "- One square cell framed by a thin black line, white background, one drawing.\n"
        "- The rope runs straight from a short post at the top to a short post at the "
        "bottom, down the RIGHT part of the drawing.\n"
        "- EVERY piece of washing hangs to the LEFT of the rope; NOTHING sticks out to the "
        "right of it. Seen at 40 pixels a square it reads as a washing line with clothes "
        "on it, not a fishbone, a feather or a coat stand.\n"
        "- Blue shirts and yellow towels, honey-wood posts: the same washing line as the "
        "lying variant 1, no darker than the game's honey-wood furniture.\n"
        "- Three times as tall as wide, the washing spread evenly over the three squares.\n"
        "- No shadow, no ground, no socks; no pure white inside the drawing (use cream); "
        "no text, labels, numbers or arrows.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round14.py.
SHEETS = [SHEET]
RATIOS = {SHEET: RATIO}
FIRST_TEXT = ("The standing washing line of the cats' rooftops asked again with all its "
              "washing on ONE side of the line (owner, 2026-12-07, problem 129).")


def prompts(p):
    return {SHEET: prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {SHEET: (
        "The standing washing line, variant 1, has its washing on BOTH sides of the line ("
        + OWNER + "). Drawn again with every piece hanging to the LEFT, in the colours of "
        "the lying variant 1. Cut OVER wide/" + NAME + ".png (docs/Art.md 12.57).",
        f"a {RATIO} image, {COLS} x {ROWS} square cell; attach FIRST sprites/{CAME}.png "
        "(the washing lines in the game: the colours of variant 1, the one-sided washing "
        "of variant 2), then "
        + ", ".join(f"sprites/{s}.png" for s in TONE_SHEETS + VIEW_SHEETS)
        + " (the tone and the view)")}


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round14.py with the
# cutter as `c`. Nothing happens until the sheet is in sprites/.


def keep_old(c, name):
    """wide/<name>.png to output/old/<name>_before_one_side.png, once."""
    path = c.ART / "wide" / f"{name}.png"
    keep = c.ROOT / "output" / "old" / f"{name}_before_one_side.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def cut_line(c):
    import sprite_prompts_round14 as round14
    done = 0
    for name, piece in round14.pieces(c, SHEET, COLS, ROWS, [NAME]):
        if piece.height < 2.5 * piece.width:
            print(f"     {SHEET}, {name}: drawn {piece.width} x {piece.height}, "
                  f"{piece.height / piece.width:.2f} times as tall as wide, not 3")
        tile = c.fit(piece, c.TILE, 3 * c.TILE)
        round14.say_if_dark(SHEET, name, tile)
        keep_old(c, name)
        c.save(tile, "wide", name)
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-07: the standing washing line, washing on one side": cut_line(c)}


# ---------------------------------------------------------------------------
# The lamps indoors, a floor lamp, a reading lamp and a candle (owner,
# 2026-12-10, evening; docs/Art.md 12.58): tool/sprite_prompts_round16.py,
# joined here as this file is joined in round 14. Once the washing line has
# arrived, the owner line names only the new round.
import sprite_prompts_round16 as round16  # noqa: E402

LINE_SHEETS = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in LINE_SHEETS):
    FIRST_TEXT = round16.FIRST_TEXT
else:
    FIRST_TEXT += " " + round16.FIRST_TEXT
SHEETS += round16.SHEETS
RATIOS.update(round16.RATIOS)
_prompts_before_round16 = prompts
_notes_before_round16 = notes
_cut_all_before_round16 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round16(p), **round16.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round16(p), **round16.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round16(c), **round16.cut_all(c)}


def main():
    """The prompt, with its heading, to output/prompts_washing_line/."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_washing_line"
    out.mkdir(parents=True, exist_ok=True)
    text = prompts(p)[SHEET]
    why = notes(p)[SHEET]
    bar = "=" * 78
    (out / f"{SHEET}.txt").write_text(
        f"{bar}\nPROMPT 1 OF 1  -  save as {SHEET}.png\n"
        f"Generate this ONE image now, by itself. Aspect ratio: {RATIO}. "
        f"Save as {SHEET}.png.\nWhy: {why[0]}\nAsk for: {why[1]}\n{bar}\n\n"
        + text.rstrip() + "\n", encoding="utf-8")
    print(f"wrote {out / (SHEET + '.txt')}")


if __name__ == "__main__":
    main()
