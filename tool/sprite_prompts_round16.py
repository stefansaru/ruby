"""The lamps indoors: a FLOOR LAMP, a TABLE LAMP and a CANDLE, two drawings
each, on one sheet (owner, 2026-12-10, evening; docs/Art.md 12.58). Wired in
at the end of tool/sprite_prompts_round15.py (its SHEETS, FIRST_TEXT, prompts,
notes and cut_all), as round 15 is in round 14, so that
tool/write_sprite_prompts.py, which has a line cap, does not change. Cut by
cut_all below, called from cut_all of round 15; a sheet not in sprites/ is
skipped.

The owner, 2026-12-10, evening, after the rooms indoors went into shade
(APP-UX-037) and 79% of them turned out to have no light at all: "Please
let's add some indoor lamps objects too, Especially to dark areas", and by
multiple choice "Floor lamp (new drawing)", "Reading lamp (new drawing)",
"Candle or candlestick (new drawing)", with the rule "Every room with no
window gets one lamp" (GEN-088). The game has no lamp that stands indoors:
the City's lamp is a street lamp post, the lantern, the stove and the
fireplace are Christmas things.

Each is an object of ONE square that BLOCKS it (a person can only be beside
it), a light kind (`lightKinds` in lib/data/settings.dart): the view lifts the
shade round it in a warm disc. When the sheet arrives the three join the
everyday places' rooms (Home, Hotel, Cat Cafe, Apartment Building, Museum,
School, Train, Ship, the cafes; the candle the Cabin, the Cave, the Barn,
the Attic and the Christmas rooms) and the packs are made again.

  sprites/objects_lamps.png (4 x 2, 16:9): floor lamp 1, floor lamp 2,
      reading lamp 1, reading lamp 2; candle 1, candle 2, two empty cells
      -> objects/floor_lamp.png, floor_lamp_2.png, reading_lamp.png,
         reading_lamp_2.png, candle.png, candle_2.png (new files)

Writes the prompt on its own: py -3 tool/sprite_prompts_round16.py (to
output/prompts_lamps/); tool/write_sprite_prompts.py also writes it with the
rest, into output/prompts/ and all_art_prompts.txt.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER = ("owner, 2026-12-10, evening: \"Please let's add some indoor lamps objects too, "
         "Especially to dark areas\"; by multiple choice a floor lamp, a reading lamp and a "
         "candle or candlestick, new drawings")

SHEET = "objects_lamps"
COLS, ROWS, RATIO = 4, 2, "16:9"
# Cell order, left to right, row by row; None is a cell asked empty.
FILES = ["floor_lamp", "floor_lamp_2", "reading_lamp", "reading_lamp_2",
         "candle", "candle_2", None, None]
# The tone and the view wanted: the game's indoor furniture, and the sheets
# that hold the lantern, the stove and the fireplace (the lights the game has).
TONE_SHEETS = ["objects_indoor", "objects_sit"]
LIGHT_SHEETS = ["objects_variants_5", "christmas_objects"]

CELLS = [
    "FLOOR LAMP, first drawing: a tall standing lamp on a round brass base, a slim brass "
    "pole and a wide CREAM fabric shade, lit (a soft yellow glow inside the shade, a few "
    "pale rays); as tall as the cell",
    "FLOOR LAMP, second drawing: the same kind of standing lamp, the same size and view, "
    "on a dark-green painted wooden tripod with a SAGE-GREEN shade with a thin red band, "
    "lit",
    "TABLE LAMP, first drawing: a small round side table in honey wood with a LIT lamp on "
    "it: a squat blue ceramic base and a small cream shade with a yellow glow; the lamp "
    "about half the cell tall, the table under it",
    "TABLE LAMP, second drawing: the same kind, the same size and view: a square cream "
    "side table with a lit lamp of a slim brass stem and a CORAL-PINK shade",
    "CANDLE, first drawing: a tall CREAM candle in a brass candlestick with a wide drip "
    "tray and a little ring handle, lit, a small orange flame with a soft glow; about two "
    "thirds of the cell tall, standing on nothing but the cell",
    "CANDLE, second drawing: the same kind, the same size and view: three shorter candles "
    "of RED, cream and green in a dark-green painted wooden holder, all lit",
    "EMPTY CELL: leave it pure white, draw nothing in it",
    "EMPTY CELL: leave it pure white, draw nothing in it",
]

WHAT = (
    "WHAT THESE ARE FOR. The rooms indoors of the game lie in shade, and a lamp lifts the "
    "shade round it in a warm circle: these three are the lights of the everyday rooms "
    "(a living room, a bedroom, a hall, a hotel lobby, a cafe, a library, a cabin, an "
    "attic). Each fills ONE map cell and BLOCKS it: a person can only be beside it, never "
    "on it. Each kind has TWO drawings, so that two rooms do not look the same: the second "
    "drawing is the SAME KIND of thing as the first, the same size and the same view, so "
    "that the player reads the same word for both, and differs in colour and in one or two "
    "details as listed, plainly different from the first at a glance.")

LIT = (
    "EVERY LAMP AND CANDLE IS LIT. A lit shade shows a soft warm YELLOW glow inside it and "
    "a few short pale-yellow rays or a faint halo round it, on the white of the cell; a "
    "candle a small orange teardrop flame with a yellow heart. The glow is part of the "
    "drawing and stays small: it must not fill the cell or spill to the frame. No smoke.")

COLOURS = (
    "COLOURS. Medium and light warm colours, as light as the game's honey-wood shelf, "
    "stool, table and wardrobe (the attached `objects_indoor`): brass in a warm pale gold, "
    "wood in honey or sage green, shades in cream, sage, coral and blue; NOT dark, no "
    "near-black, no deep maroon. The only dark colour is the 1-2 pixel outline and a few "
    "small shadows under a shade or a tray. The light comes from the top left, as on every "
    "drawing of the game, and the lamp's own glow is warm yellow.")


def prompt(p):
    import sprite_prompts_round11 as round11
    return (
        p.head("SIX drawings of OBJECTS THAT FILL ONE SQUARE: a FLOOR LAMP, a TABLE LAMP and "
               "a CANDLE, two drawings each, all lit,")
        + WHAT + "\n\n"
        + LIT + "\n\n"
        + COLOURS + "\n\n"
        "Attach FIRST " + ", ".join(f"`{s}`" for s in TONE_SHEETS) + ": the game's indoor "
        "furniture, the TONE, the size and the view wanted. Then "
        + ", ".join(f"`{s}`" for s in LIGHT_SHEETS) + ": the lantern, the stove and the "
        "fireplace of the game's Christmas places, the only lights drawn so far, for how a "
        "lit thing glows in this style (do NOT draw them again).\n\n"
        "SIMPLE AND READABLE. In the game a map square is often only 40 pixels wide. Draw "
        "ONLY the lamp (or the candle), its base or table and its glow, each part with its "
        "own clear dark outline; no clutter, no books or cups beside it. Pixel size: about "
        "80 pixels across the cell. Crisp square pixel art with a dark outline and flat "
        "shading: NOT smoother, NOT painted, NO anti-aliasing.\n\n"
        "THE VIEW. Seen FROM THE FRONT AND ABOVE, the view of the game's furniture, so the "
        "top of a shade and of a table shows a little. NO cast shadow on the ground, NO "
        "floor, NO wall, NO rug drawn round anything: nothing but the object and its small "
        "glow on plain white.\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {COLS * ROWS} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(CELLS, COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {COLS} COLUMNS x {ROWS} ROWS\n\n"
        f"{p.grid_text(COLS, ROWS)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's HEIGHT "
        "(a floor lamp) or less (a reading lamp, a candle), with a clear white margin on every "
        "side. NOTHING touches a grid line. The last two cells stay EMPTY and white.\n"
        "- All drawings share one scale and one viewpoint, those of the attached sheets: a "
        "floor lamp is about as tall as the game's wardrobe, a reading lamp about as tall as "
        "its chair, a candle a little shorter.\n\n"
        "FINAL CHECK\n\n"
        f"- {COLS} x {ROWS} equal square cells, thin black grid, white background, six "
        "drawings in the order above and two empty cells; no floor drawn round anything.\n"
        "- Every lamp and candle is LIT, with a small warm glow that stays inside its cell.\n"
        "- Each second drawing is the same kind of object as its first, the same size and "
        "view, and plainly different from it in colour.\n"
        "- Medium and light warm colours, as light as the attached indoor furniture: no big "
        "dark surface anywhere.\n"
        "- Shrunk to 40 pixels wide, each can still be named at a glance: a standing lamp, "
        "a lamp on a little table, a candle.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round15.py.
SHEETS = [SHEET]
RATIOS = {SHEET: RATIO}
FIRST_TEXT = ("The lamps indoors asked: a floor lamp, a reading lamp and a candle, two drawings "
              "each, on one sheet (" + OWNER + "). They light the shaded rooms (APP-UX-037) "
              "and join the everyday places' rooms when the sheet arrives (GEN-088).")


def prompts(p):
    return {SHEET: prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {SHEET: (
        "The game has no lamp that stands indoors, and the rooms indoors lie in shade since "
        "2026-12-10 (" + OWNER + "). Six NEW drawings of one square, all lit: a floor lamp, "
        "a reading lamp and a candle, two of each. Cut to "
        + ", ".join(f"objects/{f}.png" for f in FILES if f) + " (docs/Art.md 12.58).",
        f"a {RATIO} image, {COLS} x {ROWS} equal square cells, the last two empty; attach "
        "FIRST " + ", ".join(f"sprites/{s}.png" for s in TONE_SHEETS) + " (the tone, size "
        "and view), then " + ", ".join(f"sprites/{s}.png" for s in LIGHT_SHEETS)
        + " (how a lit lantern, stove and fireplace glow in this style)")}


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round15.py with the
# cutter as `c`. Nothing happens until the sheet is in sprites/. New files:
# nothing is kept in output/old/.


def cut_lamps(c):
    import sprite_prompts_round14 as round14
    done = 0
    for name, piece in round14.pieces(c, SHEET, COLS, ROWS, FILES):
        tile = c.fit(piece, c.TILE, c.TILE)
        round14.say_if_dark(SHEET, name, tile)
        c.save(tile, "objects", name)
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-10: the lamps indoors, a floor lamp, a reading lamp, a candle":
            cut_lamps(c)}


# ---------------------------------------------------------------------------
# The coarse floors drawn again finer, metal, stone and concrete (owner,
# 2026-12-10, night; docs/Art.md 12.60): tool/sprite_prompts_round17.py,
# joined here as this file is joined in round 15. Once the lamps have
# arrived, the owner line names only the new round.
import sprite_prompts_round17 as round17  # noqa: E402

LAMP_SHEETS = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in LAMP_SHEETS):
    FIRST_TEXT = round17.FIRST_TEXT
else:
    FIRST_TEXT += " " + round17.FIRST_TEXT
SHEETS += round17.SHEETS
RATIOS.update(round17.RATIOS)
_prompts_before_round17 = prompts
_notes_before_round17 = notes
_cut_all_before_round17 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round17(p), **round17.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round17(p), **round17.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round17(c), **round17.cut_all(c)}


def main():
    """The prompt, with its heading, to output/prompts_lamps/."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_lamps"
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
