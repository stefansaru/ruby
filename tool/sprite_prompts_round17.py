"""The coarse floors drawn again finer: METAL, STONE and CONCRETE as seamless
tiles with six to eight repeats to a square, on one sheet (owner, 2026-12-10,
night; docs/Art.md 12.60, TODO 333). Wired in at the end of
tool/sprite_prompts_round16.py (its SHEETS, FIRST_TEXT, prompts, notes and
cut_all), as round 16 is in round 15, so that tool/write_sprite_prompts.py,
which has a line cap, does not change. Cut by cut_all below, called from
cut_all of round 16; a sheet not in sprites/ is skipped.

The owner, 2026-12-10, night: "The baggage car/engine car floors have too
big squares. Those kind of tiles should be finer like in the restaurant for
instance. I think we need to redraw those." tool/measure_floors.py measured
every floor's pitch: metal.png is 2 x 2 riveted plates to a square, stone.png
3 x 2 flags, concrete.png 2 x 2 slabs; tile.png (the restaurant's Dining Car,
drawn finer on 2026-12-01, docs/Art.md 12.44) is 6 x 6. Those three are the
coarse ones; every other tiled floor has 4 to 10 repeats, and the rest (grass,
snow, water...) have no pitch.

  sprites/floors_fine_1.png (2 x 2, 1:1): metal, stone, concrete, a second
      metal -> floors/metal.png, stone.png, concrete.png (replaced; the old
      ones kept in output/old/<name>_before_fine.png) and
      output/generated/floors_fine/metal_2.png (a choice for the owner, in
      no pack)

Each cell is a SEAMLESS TILE: the game repeats one 80 x 80 square edge to
edge over every square of an area, so a cell must run on into its own copy.
The cut takes each cell, shaves the grid line, and box-averages it down to
80 x 80 (a floor is one square; docs/Art.md 12.44). The result is a draft
until the owner has seen it on the phone (section 1's rule).

Writes the prompt on its own: py -3 tool/sprite_prompts_round17.py (to
output/prompts_floors_fine/); tool/write_sprite_prompts.py also writes it with
the rest, into output/prompts/ and all_art_prompts.txt. Generated through the
local MCP (docs/Art.md 12.59): Gemini first, then OpenAI.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER = ("owner, 2026-12-10, night: \"The baggage car/engine car floors have too big squares. "
         "Those kind of tiles should be finer like in the restaurant for instance. I think we "
         "need to redraw those.\"")

SHEET = "floors_fine_1"
COLS, ROWS, RATIO = 2, 2, "1:1"
# Cell order, left to right, row by row. The first three replace the floors
# of the same name; the fourth is kept in output/ only.
FILES = ["metal", "stone", "concrete", "metal_2"]
REPLACED = FILES[:3]
TILE = 80
# The floors attached: the three to draw again (their colours) and the fine
# tile floor, the pitch wanted.
REF_FLOORS = ["metal", "stone", "concrete", "tile"]
REF_SHEETS = ["floor_tile"]

CELLS = [
    "METAL, riveted steel floor plates: a grid of 6 x 6 small square plates in the cell, "
    "each plate one flat pale steel grey (about #BCC3C6) with a one-pixel lighter top and "
    "left edge and a one-pixel darker bottom and right edge, thin darker grey joints between "
    "the plates, one tiny round rivet in each corner of each plate; cool grey, light like "
    "brushed aluminium, the same tone as the attached `metal` floor. Every plate the SAME "
    "flat grey: NO diagonal light streak, NO reflection, NO sheen across the plates",
    "STONE, grey stone flags: 6 x 6 small square flags in the cell, warm light grey (about "
    "#C9C2B6) with a little variation from flag to flag (a touch lighter, a touch warmer, "
    "never pink or purple), joints only a little darker than the flags, no flag larger than "
    "the others, a few faint flecks; the same tone as the attached `stone` floor",
    "CONCRETE, plain poured concrete: light grey (about #C7C6C1) with a fine even speckle, "
    "divided by hairline joints into 6 x 6 faint small slabs (SIX across and SIX down, the "
    "joints only a little darker than the surface, barely there), and no cracks at all; the "
    "same tone as the attached `concrete` floor",
    "METAL, second drawing: the same riveted steel plates as the first cell, the same flat "
    "cool grey, but 8 x 8 plates in the cell, the rivets only at the plates' corners",
]

WHAT = (
    "WHAT THESE ARE FOR. Each cell is a FLOOR TEXTURE of the game's map: the game takes one "
    "cell, shrinks it to one map square (80 pixels), and repeats it edge to edge over every "
    "square of an area (an Engine room, a Luggage Car, a Hold, a Lobby, a Garage). People, "
    "objects and labels are drawn ON it, so it must stay quiet: low contrast, no large "
    "feature, no bright spot, no dark patch, nothing that reads as a thing. The floors in use "
    "have plates and flags so large that two to three fill a square, and the player mistakes "
    "them for the map's grid; these are drawn again FINER, six to eight small repeats to a "
    "square, like the fine cream-and-blue tiles of the attached `tile` floor.")

SEAMLESS = (
    "EVERY CELL IS A SEAMLESS TILE. The pattern runs edge to edge with no margin, no border "
    "and no frame inside the cell; its left edge continues its right edge and its top edge "
    "its bottom edge, so that copies of the cell laid side by side join without a visible "
    "seam: a whole number of plates or flags across and down, the joints at the cell's edges "
    "falling where a joint of the next copy begins. Flat, even lighting over the whole cell: "
    "NO shading gradient across the cell, NO vignette, NO lighter middle or darker corners, "
    "no cast shadow, no light streak or reflection running across the plates. Seen straight down from above (a plan view), not at an angle.")


def prompt(p):
    import sprite_prompts_round11 as round11
    return (
        p.head("FOUR SEAMLESS FLOOR TEXTURES, riveted metal plates, stone flags and plain "
               "concrete, each a fine tile that repeats edge to edge,")
        + WHAT + "\n\n"
        + SEAMLESS + "\n\n"
        "Attach FIRST " + ", ".join(f"`{s}`" for s in REF_FLOORS[:3]) + ": the three floors "
        "in use, for their COLOURS and tone only (their plates and flags are too big: do NOT "
        "copy the size). Then `tile` and `floor_tile`: the fine tile floor, six small tiles to "
        "a square, the PITCH wanted (do not draw its colours).\n\n"
        "PIXEL ART, FLAT. Crisp square pixels at about 80 pixels across each cell's shrunk "
        "copy, so draw each cell as if it were 80 x 80 art pixels blown up: a plate of a 6 x 6 "
        "grid is about 13 art pixels wide, its joint one art pixel, its rivet one or two. "
        "Flat shading only (two or three tones per material), NO anti-aliasing, NO blur, NO "
        "gradient, NO painted texture, NO photorealism. Subtle: the joints a little darker "
        "than the surface, never black.\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {COLS * ROWS} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(CELLS, COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {COLS} COLUMNS x {ROWS} ROWS\n\n"
        f"{p.grid_text(COLS, ROWS)}\n"
        "- Each cell is FILLED to its grid line with its texture: no white margin, no "
        "rounded corners, no label, no drop shadow, no frame.\n"
        "- The four cells are exactly equal squares; the grid lines are thin and black, "
        "and nothing else is drawn on the image.\n\n"
        "FINAL CHECK\n\n"
        f"- {COLS} x {ROWS} equal square cells, each filled edge to edge with one texture, "
        "a thin black grid between them, nothing outside them.\n"
        "- Six (or eight) small repeats across and down each cell; no plate, flag or slab "
        "larger than its neighbours; a whole number of repeats across the cell.\n"
        "- Light and quiet: mean brightness above 180 of 255 on every cell; no black joints; "
        "no feature a player could take for an object.\n"
        "- No shading gradient across a cell; a copy of the cell beside itself shows no seam.\n"
        "- No text, no numbers, no arrows, no watermark.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round16.py.
SHEETS = [SHEET]
RATIOS = {SHEET: RATIO}
FIRST_TEXT = ("The coarse floors drawn again finer: metal, stone and concrete as seamless "
              "tiles of six to eight repeats to a square, on one sheet (" + OWNER + "; "
              "measured by tool/measure_floors.py, docs/Art.md 12.60).")


def prompts(p):
    return {SHEET: prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {SHEET: (
        "metal.png is 2 x 2 riveted plates to a square, stone.png 3 x 2 flags, concrete.png "
        "2 x 2 slabs; the player takes them for the map's grid (" + OWNER + "). Drawn again as "
        "seamless tiles of 6 to 8 repeats, like tile.png's 6 x 6. Cut to "
        + ", ".join(f"floors/{f}.png" for f in REPLACED) + " (docs/Art.md 12.60); the fourth "
        "cell, a second metal, to output/generated/floors_fine/ for the owner's choice.",
        f"a {RATIO} image, {COLS} x {ROWS} equal square cells filled edge to edge; attach "
        "FIRST " + ", ".join(f"assets/art/floors/{s}.png" for s in REF_FLOORS[:3])
        + " (the colours), then assets/art/floors/tile.png and "
        + ", ".join(f"sprites/{s}.png" for s in REF_SHEETS) + " (the pitch wanted)")}


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round16.py with the
# cutter as `c`. Nothing happens until the sheet is in sprites/. The three
# floors are written over; the old files go to output/old/<name>_before_fine.png
# once (never written over).


def cell_boxes(c, im):
    """The four cells by the black grid, else an even split."""
    try:
        return c.cells_of(im, c.is_black, COLS, ROWS, SHEET)
    except SystemExit as e:
        print(f"     {SHEET}: {e}; cut on an even split")
        return c.even_cells(im, COLS, ROWS)


def floor_of_cell(piece, inset):
    """A cell shaved of its grid line and box-averaged to one square, RGB."""
    from PIL import Image
    w, h = piece.size
    side = min(w, h) - 2 * inset
    box = ((w - side) // 2, (h - side) // 2, (w - side) // 2 + side, (h - side) // 2 + side)
    return piece.crop(box).convert("RGB").resize((TILE, TILE), Image.BOX)


def cut_floors_fine(c, keep_old=True):
    from PIL import Image
    path = ROOT / "sprites" / f"{SHEET}.png"
    if not path.exists():
        return 0
    im = Image.open(path).convert("RGBA")
    grid = cell_boxes(c, im)
    inset = max(4, im.width // 200)  # past the grid line and its soft edge
    done = 0
    for i, name in enumerate(FILES):
        x0, y0, x1, y1 = grid[i // COLS][i % COLS]
        tile = floor_of_cell(im.crop((x0, y0, x1, y1)), inset)
        light = c.light_of(tile)
        if light < c.MIN_FLOOR_LIGHT:
            print(f"     floor {name}: brightness {light} (wanted {c.MIN_FLOOR_LIGHT} or more); "
                  "NOT used, the floor in use stays")
            continue
        if name in REPLACED:
            target = c.ART / "floors" / f"{name}.png"
            old = ROOT / "output" / "old" / f"{name}_before_fine.png"
            if keep_old and target.exists() and not old.exists():
                old.parent.mkdir(parents=True, exist_ok=True)
                old.write_bytes(target.read_bytes())
        else:
            target = ROOT / "output" / "generated" / "floors_fine" / f"{name}.png"
            target.parent.mkdir(parents=True, exist_ok=True)
        tile.save(target, format="PNG", optimize=True)
        print(f"     floor {name}: brightness {light}, {TILE} x {TILE} -> {target.relative_to(ROOT)}")
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-10: the coarse floors drawn again finer (metal, stone, concrete)":
            cut_floors_fine(c)}


# ---------------------------------------------------------------------------
# The wide standing drawings asked narrower and the bar counter bigger
# (owner, 2026-12-10, evening, TODO 332; docs/Art.md 12.61):
# tool/sprite_prompts_round18.py, joined here as this file is joined in
# round 16. Once the floors have arrived, the owner line names only the new
# round.
import sprite_prompts_round18 as round18  # noqa: E402

FLOOR_SHEETS = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in FLOOR_SHEETS):
    FIRST_TEXT = round18.FIRST_TEXT
else:
    FIRST_TEXT += " " + round18.FIRST_TEXT
SHEETS += round18.SHEETS
RATIOS.update(round18.RATIOS)
_prompts_before_round18 = prompts
_notes_before_round18 = notes
_cut_all_before_round18 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round18(p), **round18.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round18(p), **round18.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round18(c), **round18.cut_all(c)}


def main():
    """The prompt, with its heading, to output/prompts_floors_fine/."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_floors_fine"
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
