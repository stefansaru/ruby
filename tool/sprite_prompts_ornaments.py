"""Ornaments for the screens of cat mode and Christmas mode (owner,
2026-12-01). Part of tool/write_sprite_prompts.py, which imports this module
and passes itself in as `p` for its shared text (head, grid_text,
cells_text). Kept apart because that file has a line cap
(test/architecture_test.dart). docs/Art.md 12.16; the investigation is
output/progress/theme_investigation_2026-12-01.md.

The owner asked: "update the theme for Christmas mode and for cat mode. We
should change the background / border colours and add some kind of
ornaments." Her answers to the investigation, the same night:

- Approach (c): colours plus a few ornament sprites laid OVER the drawn
  interface that exists (`assets/art/ui/`), not a second interface.
- Christmas: snowy pale-blue paper; holly and snow on the wooden top bar;
  fairy lights. Cats: cream paper with faint paw prints, a ginger accent, a
  cat peeking over a corner. Detective mode unchanged.
- Ornaments on the top bar and on the corners of the hint note and of the
  solved card; never over the grid, a statement or a button. Still: no
  animation.
- No yarn; the grid's border and crosses do not change with the mode.

No ornament shows a thing a case is about: at Christmas the ten lost things,
for the cats a mouse, a kitten, a fish or a ball of wool (the player looks
for the find on the screen). The code waits until the drawings come.

Cut by tool/cut_sheets.py (`cut_ornaments`) to
assets/art/ui/ornaments/<mode>/<name>.png, <mode> the name of the mode in
lib/engine/story.dart (`christmas`, `cat`), with ornaments.json beside them.
Three kinds of cell:

- "piece": cropped to the drawing, longer side 128 pixels, NOT centred in a
  box: a corner piece's corner is the image's corner, so the game lays it
  flush in a corner.
- "strip": a long band laid along an edge (snow on the bar, a string of
  lights, a trail of paws), cropped, longer side 384; the game stretches its
  middle, so ornaments.json gives its ends as nine-slice insets (a quarter of
  the width each; to be checked by eye when the sheet arrives).
- "paper": the paper of the mode, a tile repeated behind every screen,
  cropped inside its edge and made 128 x 128, opaque (as ui/paper.png).
"""

MODES = {"ui_ornaments_christmas": "christmas", "ui_ornaments_cats": "cat"}

CHRISTMAS_NOT = ("a present, a star, a sleigh bell, a mitten, a candy cane, a snow globe, a "
                 "stocking, a wreath, a toy train or a toy drum")
CATS_NOT = "a mouse, a kitten, a fish or a ball of wool (or any yarn)"

# sheet -> [(file name, kind, look)], 4 x 2 cells, left to right, row by row.
ORNAMENTS = {
    "ui_ornaments_christmas": [
        ("holly_left", "piece",
         "HOLLY, TOP-LEFT CORNER: two glossy dark-green holly leaves with spiky edges and "
         "three round red berries, tucked into the TOP-LEFT corner of the cell, as if pinned "
         "to the top-left corner of a card; about a third of the cell wide, the rest of the "
         "cell empty"),
        ("holly_right", "piece",
         "HOLLY, TOP-RIGHT CORNER: the same holly, two leaves and three berries, arranged "
         "for the TOP-RIGHT corner of the cell (drawn anew, not mirrored: the light still "
         "comes from the top left)"),
        ("snow_cap", "strip",
         "SNOW ON A BEAM: a long band of soft fresh snow as it lies on top of a wooden beam, "
         "about five times as long as it is thick, its underside STRAIGHT and its top gently "
         "lumpy; its two ENDS rounded and drawn, its MIDDLE an even band of snow (the game "
         "stretches the middle to the length of the bar); pale blue-white with light-blue "
         "shadows along its underside, never pure white"),
        ("lights", "strip",
         "FAIRY LIGHTS: a dark-green wire hanging in two gentle shallow loops, with seven "
         "small round bulbs along it in red, gold, green, blue, red, gold, green, each with "
         "a one-pixel glint; the two ends of the wire at the left and right ends of the "
         "drawing, at the same height; about five times as long as it is tall"),
        ("snow_left", "piece",
         "SNOW, TOP-LEFT CORNER: a small drift of snow lying over the TOP-LEFT corner of a "
         "card, as if it had settled there, with two short icicles hanging from it; pale "
         "blue-white with light-blue shadows; about a third of the cell wide"),
        ("snow_right", "piece",
         "SNOW, TOP-RIGHT CORNER: the same drift and two icicles, arranged for the TOP-RIGHT "
         "corner (drawn anew, light from the top left)"),
        ("holly_sprig", "piece",
         "A SMALL HOLLY SPRIG lying on its side, three leaves and a cluster of three red "
         "berries, with a tiny red ribbon bow at its stem; it will sit on the wooden top "
         "bar beside the title"),
        ("paper", "paper",
         "SNOWY PAPER, THE EXCEPTION ON THIS SHEET: a plain square of pale, cool PALE-BLUE "
         "paper (near #E3ECF2, clearly darker than white) with a faint grain and a FEW very "
         "faint, small, slightly darker blue six-armed snowflakes scattered over it, low in "
         "contrast; NO border, NO outline, NO corners, NO shadow, and it FILLS ITS CELL to "
         "the grid lines. It is repeated side by side in all directions behind the screens, "
         "so it must run on without a seam: its left edge continues its right, its top its "
         "bottom, and no snowflake is cut by an edge"),
    ],
    "ui_ornaments_cats": [
        ("peek_left", "piece",
         "A GINGER CAT PEEKING ROUND THE TOP-LEFT CORNER: a ginger tabby's head (two ears, "
         "round eyes, pink nose, a few whiskers) and two front paws hooked over the corner, "
         "as if the cat were looking over the TOP-LEFT corner of a card from behind it; "
         "nothing of the cat below its paws; about half the cell wide, tucked into the "
         "top-left corner"),
        ("peek_right", "piece",
         "A CAT PEEKING ROUND THE TOP-RIGHT CORNER: the same pose for the TOP-RIGHT corner, "
         "a ginger-and-cream cat with one ear folded a little (drawn anew, not mirrored: "
         "the light still comes from the top left)"),
        ("peek_bar", "piece",
         "A GINGER CAT PEEKING OVER AN EDGE: the top of a ginger tabby's head, two ears and "
         "two eyes and nothing below the eyes, rising over a STRAIGHT bottom edge, as if "
         "peeking over the top of the wooden bar; twice as wide as it is tall"),
        ("paw", "piece",
         "ONE PAW PRINT: a round ginger-brown paw print, a big pad and four toes, with a dark "
         "outline"),
        ("paws_corner", "piece",
         "PAW PRINTS ACROSS A CORNER: three small ginger-brown paw prints walking diagonally "
         "across the TOP-RIGHT corner of the cell, as if a cat had walked over a card's "
         "corner"),
        ("paw_trail", "strip",
         "A TRAIL OF PAWS: six small ginger-brown paw prints walking left to right in a "
         "straight line, left and right paws in turn, about five times as long as it is "
         "tall; even spacing, so that the game can stretch the middle of the trail"),
        ("tail_left", "piece",
         "A GINGER TAIL ROUND THE TOP-LEFT CORNER: a striped ginger cat's tail curling round "
         "the TOP-LEFT corner of the cell, its tip curled up, as if the cat sat behind a "
         "card"),
        ("paper", "paper",
         "PAW PRINT PAPER, THE EXCEPTION ON THIS SHEET: a plain square of pale warm CREAM "
         "paper (near #EADFC8, the paper the game already has, clearly darker than white) "
         "with a faint grain and a FEW very faint, small, warm-grey paw prints scattered "
         "over it, low in contrast; NO border, NO outline, NO corners, NO shadow, and it "
         "FILLS ITS CELL to the grid lines. It is repeated side by side in all directions "
         "behind the screens, so it must run on without a seam: its left edge continues its "
         "right, its top its bottom, and no paw print is cut by an edge"),
    ],
}
SHEETS = list(ORNAMENTS)


def ornaments_prompt(sheet, p):
    christmas = sheet.endswith("christmas")
    mode = "CHRISTMAS MODE" if christmas else "CAT MODE (the suspects are drawn as cats)"
    banned = CHRISTMAS_NOT if christmas else CATS_NOT
    items = [look for _, _, look in ORNAMENTS[sheet]]
    colours = (
        "COLOURS: the warm limited palette of the game (attach `ui_panels`), with holly "
        "green, berry red, gold and the pale blues of snow; cream or pale blue for anything "
        "light, never pure white."
        if christmas else
        "COLOURS: the warm limited palette of the game (attach `ui_panels` and `cats`), "
        "with GINGER (warm orange, near #D9822B, with darker orange stripes) as the accent "
        "of this mode; cream for anything light, never pure white.")
    return (
        p.head(f"eight small DECORATIONS for the screens of the game, in its {mode},")
        + "WHAT THESE ARE FOR\n\n"
        "The game's screens are already drawn in pixel art: a dark wooden bar at the top, "
        "cream paper cards, a pale yellow hint note with a red pin, a certificate-like "
        "card when a case is solved, blue buttons and a cream paper background. Attach "
        "`ui_panels`, the sheet they come from. In this mode the game lays a few small "
        "DECORATIONS OVER those screens: along the top bar and in the top corners of the "
        "hint note and the solved card, and a paper of its own behind everything. They "
        "never cover the puzzle, the text or a button, so each is SMALL and sits at an "
        "edge or in a corner. They do not move.\n\n"
        "They must look as if drawn by the same hand as `ui_panels` and the game's "
        "objects: the same chunky square pixels, the same dark 1-2 pixel outline, flat "
        "shading with one darker tone, light from the top left. "
        + colours + "\n\n"
        f"NOTHING on this sheet may look like {banned}: those are what the cases of this "
        "mode are about, and the player looks for them on the screen. No text.\n\n"
        "WHAT TO DRAW - 8 CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(items, 4)}\n\n"
        "SHEET LAYOUT - ONE IMAGE, 4 COLUMNS x 2 ROWS\n\n"
        f"{p.grid_text(4, 2)}\n"
        "- A corner piece is tucked into the corner of its cell that its line names, with "
        "a small white margin from the grid lines; every other drawing is centred in its "
        "cell. NOTHING touches a grid line, but for the paper, which fills its cell.\n"
        "- The long bands (their lines say \"times as long as\") lie left to right across "
        "the middle of their cell and fill most of its width.\n\n"
        "FINAL CHECK\n\n"
        "- 4 x 2 equal cells, thin black grid, white background around every drawing but "
        "the paper.\n"
        "- Every decoration is small, sits at an edge or a corner, and has a dark outline.\n"
        f"- Nothing looks like {banned}; no text.\n"
        "- The paper tile repeats without a seam and is not white.\n")


def notes(p):
    """sheet -> (why, what to ask for and attach) for all_prompts.txt."""
    return {
        "ui_ornaments_christmas": (
            "New (owner, 2026-12-01): the look of Christmas mode. Holly and snow on the "
            "wooden top bar, fairy lights, holly and snow on the top corners of the hint "
            "note and the solved card, and a snowy pale-blue paper behind the screens. "
            "Laid over the interface that exists; the code waits for this sheet. Cut to "
            "assets/art/ui/ornaments/christmas/.",
            p.sheet_size(4, 2) + "; attach sprites/ui_panels.png, ui_icons_1.png"),
        "ui_ornaments_cats": (
            "New (owner, 2026-12-01): the look of cat mode. Cats peeking over the corners, "
            "paw prints, a ginger tail, and a cream paper with faint paw prints. No yarn "
            "(a ball of wool is a cat find). Cut to assets/art/ui/ornaments/cat/.",
            p.sheet_size(4, 2) + "; attach sprites/ui_panels.png, cats.png"),
    }
