"""The UI icons again, all on one sheet, as bold pixel glyphs (owner,
2026-12-05; docs/Art.md 12.48). Wired in at the end of
tool/sprite_prompts_round11.py (its SHEETS, prompts, notes), as round 11 is in
round 9, so that tool/write_sprite_prompts.py, which has a line cap, does not
change.

The owner, 2026-12-05: "Ui icons should be clear and easy to understand when
seen from far away. They should have very few details and be more
minimalistic. Regenerate ui icons all in one grid for visual consistency."
Ruled "Bold pixel glyphs": the same pixel art, each icon a thick single-colour
shape (cream with one dark outline), 2-3 colours at most, readable at 24 px
from arm's length; one grid sheet of every UI icon the game uses.

Which icons: every `UiArt` name of lib/widgets/ui_art.dart that is an icon or
a mark the game shows (the 23 `icon_*`, `icon_about` among them, which is not
drawn yet, and the five marks of the checklist and the solved list), each with
the file it replaces in assets/art/ui/. Left out: the panels, the paper, the
bars and their tops, the ornaments, the place tops, the stamps, the bursts and
the ribbon, the magnifying glass (a picture laid on the grid, not a glyph),
the badges (`mark_badge_*`, not drawn by the game since 2026-12-03) and the
lock and star (`mark_lock`, `mark_star`, which no screen shows). Fonts are not
art.

The sheet is cut like the icon sheets before it (128 x 128 each, fitted in
its tile; tool/cut_sheets_round9.py cut_ui_icons) once it has come and the
owner has accepted it; until then the icons in use stay.
"""

SHEET = "ui_icons_bold"
COLS, ROWS = 6, 5
RATIO = "6:5"
OWNER = ("owner, 2026-12-05: \"Ui icons should be clear and easy to understand when seen from "
         "far away. They should have very few details and be more minimalistic. Regenerate ui "
         "icons all in one grid for visual consistency.\"; ruled \"Bold pixel glyphs\"")

# (file under assets/art/ui/, what it means, the glyph). In cell order: the
# bar's buttons first, then the menu, then the marks.
ICONS = [
    ("icon_back", "BACK", "one thick ARROW pointing LEFT: a short shaft and a big head"),
    ("icon_menu", "MENU", "THREE big round DOTS one above the other"),
    ("icon_hint", "HINT", "a LIGHT BULB: a round bulb on a short square base, two short rays "
     "above it, no filament drawn"),
    ("icon_undo", "UNDO", "one thick CURVED ARROW turning back to the LEFT, like a hook, its "
     "head at the left"),
    ("icon_restart", "START AGAIN", "one thick CIRCULAR ARROW, three quarters of a ring, its "
     "head turning clockwise"),
    ("icon_zoom_reset", "WHOLE MAP", "FOUR thick CORNER BRACKETS forming a square, nothing "
     "inside"),
    ("icon_x_mode", "CROSS MODE, OFF", "a thick short PENCIL lying diagonally, tip at the "
     "lower left, and a small bold X under its tip; the X is SMALLER than the pencil"),
    ("icon_x_mode_on", "CROSS MODE, ON", "the SAME pencil and X, the same shapes, the ONE "
     "difference: the X is filled BRICK RED instead of cream"),
    ("icon_next", "NEXT", "one thick ARROW pointing RIGHT: a short shaft and a big head"),
    ("icon_close", "CLOSE", "a big bold X of two thick bars with square ends"),
    ("icon_more", "ONE MORE", "a thick PLUS sign inside a thick RING"),
    ("icon_dice", "RANDOM", "one DIE seen flat from the front, a rounded square with FIVE big "
     "dark dots on its face"),
    ("icon_heads", "SHOW FACES", "a round FACE: a circle with two dot eyes and a short smile "
     "line, nothing else"),
    ("icon_letters", "SHOW LETTERS", "a round DISC with one bold capital letter A cut out of "
     "it (this one letter is wanted)"),
    ("icon_grid_numbers", "NUMBERS ON THE MAP", "a small GRID of 3 x 3 squares with the digits "
     "1 2 3 along its left side (these three digits are wanted)"),
    ("icon_sound_on", "SOUND ON", "a LOUDSPEAKER pointing right with TWO thick curved waves"),
    ("icon_sound_off", "SOUND OFF", "the SAME loudspeaker with NO waves and one thick "
     "diagonal BAR across it"),
    ("icon_vibration", "VIBRATION ON", "a PHONE standing upright, a plain rounded rectangle "
     "with a thick frame, and two short thick WAVE marks on each side"),
    ("icon_vibration_off", "VIBRATION OFF", "the SAME phone with NO wave marks and one thick "
     "diagonal BAR across it"),
    ("icon_language", "LANGUAGE", "a GLOBE: a circle with one upright oval and one level line "
     "through its middle"),
    ("icon_glossary", "GLOSSARY", "an OPEN BOOK seen from the front: two pages and a spine, "
     "two short lines on each page, no letters"),
    ("icon_licences", "LICENCES", "a SCROLL: a sheet rolled at top and bottom, two short "
     "lines on it, no letters, no seal"),
    ("icon_about", "ABOUT", "a thick lower-case i in a thick RING: a dot above a short bar "
     "(this one letter-shape is wanted)"),
    ("mark_check_tick", "FITS", "a bold TICK alone, LEAF GREEN, no ring"),
    ("mark_check_cross", "DOES NOT FIT", "a bold X alone, BRICK RED, no ring"),
    ("mark_check_open", "NOT YET", "an EMPTY thick RING, cream inside, nothing in it"),
    ("mark_wrong_place", "NOT HERE", "a TRIANGLE point up, BRICK RED, with a thick cream "
     "exclamation mark (a bar and a dot) in it"),
    ("mark_solved", "SOLVED", "a round MEDAL, BRASS GOLD, with a bold dark TICK on it, no "
     "ribbon"),
]

STYLE = (
    "STYLE: BOLD PIXEL GLYPHS. The same chunky square-pixel art as the game (attach "
    "`ui_icons_1`, `ui_icons_2`, `ui_icons_3` and `ui_icons_4`: the icons in use, whose "
    "MEANINGS these keep), but each icon is now ONE THICK SIMPLE SHAPE, like a road sign: "
    "a CREAM (near #F3E7CF) shape with ONE dark warm brown-black outline (near #2B2320) "
    "2 to 3 art pixels thick all the way round. TWO colours per icon, THREE at most: only "
    "where the meaning needs it, one flat accent (leaf green #5E9E4A for the tick, brick "
    "red #C8463C for the cross, the struck-through bars, the X of cross mode on and the "
    "triangle, brass gold #D9A441 for the medal). NO shading, NO highlights, NO gradients, "
    "NO texture, NO small details: every stroke at least as thick as an eighth of the "
    "icon. Each icon must read from arm's length at 24 x 24 pixels on a phone: if a part "
    "would vanish at that size, leave it out. All icons share one weight of line, one "
    "outline and one size: each fills about 70% of its cell, centred.")

NO_COPY = (
    "Original drawings only: no icon, glyph or picture taken from another game, app, icon "
    "set or book (in particular nothing from the Murdoku books or any other puzzle book), "
    "and no puzzle, logo or brand.")


def items():
    return [f"{label}: {glyph}" for _, label, glyph in ICONS]


def grid_text():
    n = COLS * ROWS
    return (
        f"- ONE image with the aspect ratio {RATIO}, divided into EXACTLY {COLS} columns x "
        f"{ROWS} rows = {n} cells OF EQUAL SIZE; with this ratio every cell is exactly "
        "square.\n"
        "- Draw the cell borders as THIN 1-PIXEL SOLID BLACK LINES (#000000) between all "
        "cells and around the outside edge, so every cell is a closed box.\n"
        "- The background inside every cell is plain solid WHITE (#FFFFFF). It is cut away "
        "afterwards, so draw NO ground, NO button, NO disc and NO shadow behind an icon.\n"
        "- NO PURE WHITE INSIDE AN ICON: white is cut away by colour; the light colour is "
        "cream.\n"
        "- Nothing touches a grid line.")


def prompt(p):
    cells = items() + [None] * (COLS * ROWS - len(ICONS))
    empty = COLS * ROWS - len(ICONS)
    return (
        p.head(f"ALL {len(ICONS)} BUTTON ICONS AND MARKS of the game's interface, in one "
               "style,")
        + "WHAT THESE ARE FOR\n\n"
        "The icons of the game's buttons, its three-dots menu and the marks beside its "
        "statements, ALL redrawn together on ONE sheet so that they match (" + OWNER + "). "
        "They are drawn small on a phone, 24 to 32 pixels, on cream paper and on dark wood "
        "bars: the player must know each at a glance from arm's length.\n\n"
        + STYLE + "\n\n"
        "NO TEXT. No words, no numbers, no signature: the game is in eight languages and "
        "writes every word itself. The three exceptions are named in their cells (the "
        "letter A, the digits 1 2 3, the i of ABOUT).\n\n"
        + NO_COPY + "\n\n"
        f"WHAT TO DRAW - {COLS * ROWS} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(The words in capitals before each colon only say what the icon means. Write "
        "NOTHING of them on the image.)\n\n"
        f"{p.cells_text(cells, COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {COLS} COLUMNS x {ROWS} ROWS\n\n"
        f"{grid_text()}\n"
        f"- The last {empty} cells stay EMPTY (plain white).\n\n"
        "FINAL CHECK\n\n"
        f"- {COLS} x {ROWS} equal square cells, thin black grid, white background, "
        f"{len(ICONS)} icons in the order above, the last {empty} cells empty.\n"
        "- Every icon is cream with one dark outline, two colours, three at most; the same "
        "line weight and size in every cell.\n"
        "- Shrunk to 24 x 24 pixels, every icon is still plainly itself; the ON and OFF "
        "pairs differ by one clear thing (the waves, the bar, the red X).\n"
        "- No text but the letter A, the digits 1 2 3 and the i.\n")


# ---------------------------------------------------------------------------
# The corner cafe counter, variant 2, south-west, asked again (owner,
# 2026-12-05: "Ask again"; docs/Art.md 12.49). On objects_long_rooms_3
# (input/new26) it came as a U of four squares, not an L of three, and was
# held back (NEW26_HELD of tool/sprite_prompts_round11.py). One drawing on an
# image of its own, cut over wide/corner_cafe_counter_sw2.png by
# cut_cafe_sw2 of tool/cut_sheets_round10.py.
AGAIN_SHEET = "objects_long_rooms_3_sw2"
AGAIN_OWNER = ("owner, 2026-12-05: \"Ask again\", on the corner cafe counter's variant 2 facing "
               "south-west, which came back as a U (input/new26)")
AGAIN_TEXT = ("ONE drawing asked again: the corner cafe counter, variant 2, its south-west "
              "drawing (" + AGAIN_OWNER + ").")


def again_prompt(p):
    return (
        p.head("ONE drawing: an L-shaped CAFE COUNTER (variant 2, its south-west drawing),")
        + "WHAT THIS IS FOR\n\n"
        "THIS IS A SECOND TRY of ONE drawing (" + AGAIN_OWNER + "). The other seven "
        "drawings of this counter are in the game: attach `objects_long_rooms_3` FIRST. Its "
        "TOP-RIGHT drawing (variant 1, facing south-west) is the MODEL of the shape, the view "
        "and the three things; its BOTTOM ROW (variant 2) is the model of the colours. The "
        "bottom-right drawing of that sheet is the one that came back WRONG: it is a U of FOUR "
        "squares, its counter running along the bottom of the lower-left quarter, which must "
        "stay EMPTY. Do NOT draw that U.\n\n"
        "The counter stands on a map of square cells. It covers THREE squares of a 2 x 2 "
        "block, in an L: the TOP-LEFT, the TOP-RIGHT and the BOTTOM-RIGHT square. The "
        "BOTTOM-LEFT quarter of the image is EMPTY: plain white, nothing drawn in it, not a "
        "panel, not a corner, not a shadow; a person stands there in the game.\n\n"
        "WHAT TO DRAW\n\n"
        "- The SHAPE, exactly as the variant-1 drawing facing south-west: one arm runs left "
        "to right across the whole TOP half (the top-left and top-right squares), the other "
        "arm runs from the top-right corner DOWN the whole RIGHT half (the top-right and "
        "bottom-right squares). Each arm is as thick as in the model (about half a "
        "square), seen FROM THE FRONT AND ABOVE: a flat top seen from above, and below the top a low "
        "FRONT FACE of panels, showing under the top arm (along its lower edge, in the "
        "top-left square) and at the lower end of the right arm. Every edge straight along "
        "the image's sides; only the outer lower corner of the right arm's end cut short at "
        "a slant, as in the model.\n"
        "- The COLOURS of variant 2: a CREAM-WHITE MARBLE top with a few faint grey-beige "
        "veins, a MINT-GREEN panelled front face with darker green panel lines, a dark "
        "outline one pixel thick round everything.\n"
        "- On the top, only THREE BIG things, as on the model: a short cluster of big CREAM "
        "CUPS stacked two high at the LEFT end of the top arm (top-left square); a boxy "
        "COPPER ESPRESSO MACHINE with two small cups under its spouts in the CORNER (the "
        "top-right square); a pale aqua GLASS CAKE DOME over one round cake at the LOWER end "
        "of the right arm (bottom-right square). Nothing else.\n"
        "- " + NOT_KITCHEN_AGAIN + "\n\n"
        "IMAGE LAYOUT - ONE IMAGE, ONE DRAWING\n\n"
        "- A SQUARE image (1:1), WHITE background, NO grid, NO frame, NO border line.\n"
        "- The L fills the image edge to edge with only a thin white margin, so that the "
        "image is the 2 x 2 block: the top arm along the top edge, the right arm along the "
        "right edge, the bottom-left quarter white.\n"
        "- No floor, no ground shadow, no text, no pure white inside the drawing (use "
        "cream).\n\n"
        "FINAL CHECK\n\n"
        "- An L of THREE squares, NOT a U, NOT a C: the bottom-left quarter is empty white.\n"
        "- The same shape and view as the variant-1 drawing facing south-west; the marble top "
        "and mint-green front of variant 2.\n"
        "- Cups top-left, copper espresso machine top-right, cake dome bottom-right.\n")


NOT_KITCHEN_AGAIN = ("NOT a kitchen: NO hob, NO cooking rings, NO sink; NO bread, NO till. "
                     "Nothing that looks like a thing to find: no star, bell, candy cane, "
                     "present with a ribbon, toy train, drum, crown, gem, coin, key, mouse or "
                     "fish.")

SHEETS = [SHEET, AGAIN_SHEET]
FIRST_TEXT = ("Then the UI icons again, all on one sheet as bold pixel glyphs (owner, "
              "2026-12-05: \"Bold pixel glyphs\").")


def prompts(p):
    return {SHEET: prompt(p), AGAIN_SHEET: again_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    return {AGAIN_SHEET: (
        f"Second try ({AGAIN_OWNER}): the one drawing held back from objects_long_rooms_3, "
        "an L of three squares in a 2 x 2 block, the bottom-left quarter empty. Cut OVER "
        "wide/corner_cafe_counter_sw2.png (docs/Art.md 12.49).",
        "a 1:1 image, one drawing, no grid; attach FIRST sprites/objects_long_rooms_3.png "
        "(its top-right drawing is the shape, its bottom row the colours), then "
        "objects_long_simple_3.png"),
        SHEET: (
        f"New ({OWNER}): every UI icon and mark the game shows, {len(ICONS)} on one {COLS} x "
        f"{ROWS} sheet, in one bolder, simpler style. Cut, once accepted, over "
        + ", ".join(f"ui/{name}.png" for name, _, _ in ICONS)
        + " (128 x 128 each; ui/icon_about.png is new); the old sheets stay in sprites/ "
        "(docs/Art.md 12.48).",
        f"a {RATIO} image, {COLS} x {ROWS} equal square cells; attach FIRST sprites/"
        "ui_icons_1.png, ui_icons_2.png, ui_icons_3.png, ui_icons_4.png")}


# ---------------------------------------------------------------------------
# The corner bench and the long bench drawn again, slim (owner, 2026-12-05,
# problems 98 and 99; docs/Art.md 12.51): tool/sprite_prompts_round13.py,
# joined here as this file is joined in round 11. AGAIN_TEXT ends the owner
# line of round 11 in both of its forms, so the benches follow it there.
from pathlib import Path  # noqa: E402

import sprite_prompts_round13 as round13  # noqa: E402

# Once the drawing asked again has arrived, the owner line names only what
# round 13 (and the rounds joined to it) still asks (2026-12-06).
if (Path(__file__).resolve().parents[1] / "sprites" / f"{AGAIN_SHEET}.png").exists():
    AGAIN_TEXT = round13.FIRST_TEXT
else:
    AGAIN_TEXT += " " + round13.FIRST_TEXT
SHEETS += round13.SHEETS
_prompts_before_round13 = prompts
_notes_before_round13 = notes


def prompts(p):  # noqa: F811
    return {**_prompts_before_round13(p), **round13.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round13(p), **round13.notes(p)}
