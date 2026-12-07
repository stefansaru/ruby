"""The object drawings measured too DARK, drawn anew and lighter (owner,
2026-12-06; docs/Art.md 12.56). Wired in at the end of
tool/sprite_prompts_round13.py (its SHEETS, FIRST_TEXT, prompts, notes and
cut_all), as round 13 is in round 12, so that tool/write_sprite_prompts.py,
which has a line cap, does not change. Cut by cut_all below, called from
cut_all of round 13 (c.prompts.round6.round9.round11.round12.round13.round14);
a sheet not in sprites/ is skipped.

The owner's rulings of 2026-12-06, by multiple choice:
1. "As light as the rest": the art rule that an object which blocks its
   squares is drawn "DARKER, solid and heavy" ("objects that block look dark
   and full", "a strong DARK silhouette") is dropped. A blocking object is no
   darker in tone than the other furniture: medium warm colours like the
   wardrobe, the shelf, the stool; no near-black, no deep maroon, no dark
   walnut. Still solid and full (it still blocks), just not dark. Changed the
   same day in every generator that carried it and in docs/Art.md section 1.
2. "Only the dark drawings": only the drawings measured dark are asked (mean
   brightness of their opaque pixels, 0-255, on 2026-12-06; the median
   drawing of the game is about 108): the wide drawings below at 51 to 111,
   their light variants and the rest left as they are; ten second drawings
   of one square at 41 to 63 where their first drawings are 65 to 114, and
   both drawings of the anchor winch (52 and 38).
3. "Fresh drawings": each is drawn ANEW from its description (the same kind,
   size in squares, shape, view and variant, so the player reads the same
   word), not recoloured; the old sheet is attached only for kind, view,
   size and pixel style, never for its colours. The simplicity rules of
   objects_long_simple_* (few big things on top, readable at 40 px a square)
   hold.

  sprites/objects_light_1.png (4 x 4, 1:1): the coffee bar h1 v1 h2 v2, the
      reception desk h1 v1 h2 v2, the counter h1 v1 and the bar counter h1 v1,
      the kitchen worktop h1 v1 and the shop counter h1 v1
  sprites/objects_light_2.png (4 x 3, 4:3): the service counter h1 v1 and the
      bank teller counter h1 v1, the display case h1 v1 and the praline counter
      h1 v1, the long table h1 v1 and two empty cells
      -> OVER wide/<name>_<way>.png, and wide/<name>.png (the copy of h1)
  sprites/objects_light_3.png (4 x 3, 4:3): crate_2, chair_2, bush_2,
      table_2, barrel_2, workbench_2, trunk_2, saddle_rack_2, stove_2,
      bookshelf_2, anchor_winch, anchor_winch_2
      -> OVER objects/<name>.png

Every object here is two squares long (Shape.two in lib/data/); the wide
sheets keep one scale. The files replaced are kept once in
output/old/<name>_before_light.png. The cut warns when a drawing is still
dark (DARK below).

Writes the three prompts on their own: py -3 tool/sprite_prompts_round14.py
(to output/prompts_light/); tool/write_sprite_prompts.py also writes them with
the rest, into output/prompts/ and all_art_prompts.txt.
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

OWNER = ("owner, 2026-12-06, by multiple choice: \"As light as the rest\", \"Only the dark "
         "drawings\", \"Fresh drawings\"")

# The tone every drawing here is asked in (ruling 1).
BLOCKS_ALL = ("Every one of these objects still BLOCKS its squares (nobody can be on it): it "
              "stays SOLID and FULL, every square of it carrying part of the object, but it is "
              "NOT dark: the game no longer tells blocking things by darkness.")
BLOCKS_BUT_CHAIR = ("The objects that BLOCK their square (all but the chair) stay SOLID and "
                    "FULL, but they are NOT dark: the game no longer tells blocking things by "
                    "darkness. The chair stays light, open and inviting.")


def light_text(blocks):
    """Rulings 1 and 3 as the image tool reads them; `blocks` says which
    of the drawings block."""
    return (
        "AS LIGHT AS THE REST (" + OWNER + "). The drawings asked here are ALREADY IN THE "
        "GAME, but they were drawn far DARKER than the rest of its furniture (near-black wood, "
        "deep maroon, dark walnut, bottle green, black paint), and they stand out in the map "
        "as dark blots. Draw each one ANEW, from the description below, in MEDIUM and LIGHT "
        "WARM colours: no darker in tone than the game's honey-wood shelf, stool, table and "
        "wardrobe. The big surfaces of a drawing (its top, its front, its panels, its body) "
        "are mid to light tones; the only dark colour is the 1-2 pixel outline and a few small "
        "shadows. NO near-black, NO deep maroon or mahogany, NO dark walnut, NO dark "
        "chocolate brown, NO bottle green, NO navy. " + blocks + "\n\n"
        "FRESH DRAWINGS, NOT RECOLOURED COPIES. The old drawings are attached ONLY to show the "
        "KIND of object, its VIEW, its SIZE in squares, its SHAPE and the PIXEL STYLE. Do NOT "
        "copy their colours, do NOT darken anything to match them, and do NOT trace them: "
        "draw the object again from its description, in the colours named here.")

SIMPLE_TEXT = (
    "SIMPLE AND READABLE. In the game a map square is often only 40 pixels wide. On or in "
    "each object draw ONLY the few things named, each BIG, with its own clear dark outline "
    "and a little bare surface round it; no clutter of tiny items (no rows of jars, cups, "
    "crumbs, loose papers, small tools). Pixel size: about 80 pixels across each square "
    "the object covers. Crisp square pixel art with a dark outline and flat shading, the "
    "light from the top left: NOT smoother, NOT painted, NO anti-aliasing.")

# ---------------------------------------------------------------------------
# The wide drawings. Every object is two squares long (lib/data/: Shape.two).
# name -> (file stem, the sheets its drawings in use came on, what it is,
# where its back is or None, {variant: (short look, look)} of the variants
# asked, the look of variant 2 kept in the game or None when it is asked).
# The descriptions are those of the prompts that drew them (round 9's
# SIMPLE_LOOKS: counter, long table, kitchen worktop; round 9's bar counter;
# round 11's shop counter, praline counter, coffee bar, bank teller counter;
# variants.SERVICE_COUNTER; rooms.DESK as round 6 and round 7 changed it; the
# display case of write_sprite_prompts.LONG_OBJECTS), with the few big
# things of the simpler sheets and nothing that is a find (NO_FIND: no bell,
# no key, no crown, no parcel, no toy).
WIDE = {
    "coffee bar": (
        "coffee_bar", ["objects_long_shops_1"],
        "a COFFEE BAR of a coffee house, seen FROM THE FRONT AND ABOVE: a counter twice as "
        "long as it is deep, its top seen from above, a low tiled front face below it. On its "
        "top only TWO BIG things, one over each square: a big shiny ESPRESSO MACHINE (a boxy "
        "machine with two spouts, a round dial and a steam wand) on one, and a COFFEE "
        "GRINDER (a tall hopper of brown beans on a base) beside a short stack of three big "
        "cups on the other. NO stools, NO till, NO cake, NO bottles, NO bread. No letters",
        None,
        {1: ("light oak, sage-green tiles",
             "LIGHT OAK wood with SAGE-GREEN tiles (a soft mid green) on its front and a "
             "CHROME espresso machine"),
         2: ("dusty blue, cream tiles",
             "painted DUSTY BLUE wood (a soft mid blue-grey) with a CREAM tiled front and a "
             "COPPER espresso machine")},
        None),
    "reception desk": (
        "reception_desk", ["objects_long_53", "objects_long_63"],
        "a HOTEL RECEPTION DESK seen FROM THE FRONT AND ABOVE: a polished counter twice as "
        "long as it is deep, a panelled front face below its top, and on its top only THREE "
        "BIG things: an open GUEST BOOK with a pen, a small brass desk LAMP with a green "
        "shade, and a small FLAT wooden TRAY of folded letters at one end, lying flat. "
        "Nothing stands up above the counter but the lamp: NO rack of pigeon-holes. NO bell, "
        "NO keys, NO key board. NOT a school desk, NOT the bank's counter (no till, no glass "
        "screen), NOT a kitchen counter (no food)",
        None,
        {1: ("light cherry, cream marble top",
             "LIGHT CHERRY wood (a soft rosy reddish-tan, far lighter than mahogany) with a "
             "CREAM marble top"),
         2: ("honey oak, green leather top",
             "warm HONEY OAK with a MID-GREEN leather top (a fresh leaf green, not bottle "
             "green) and a small vase of yellow flowers")},
        None),
    "counter": (
        "counter", ["objects_long_simple_1"],
        "a shop or kitchen COUNTER seen FROM THE FRONT AND ABOVE: a wooden cabinet twice as "
        "long as it is deep with a stone top, a low front face of panels below it, and on the "
        "top only TWO BIG things, one over each square, each with bare top round it: a big "
        "brass TILL at one end and ONE big bread board with a round loaf at the other",
        None,
        {1: ("honey wood, pale grey stone top",
             "warm HONEY-BROWN wood with a PALE GREY stone top, a brass till and a loaf on a "
             "pale wooden board")},
        "a pale wooden top on a DARK-BLUE cabinet, a glass cake dome and a coffee machine"),
    "bar counter": (
        "bar_counter", ["objects_long_66", "objects_long_67"],
        "a LONG BAR COUNTER of a dining car seen FROM THE FRONT AND ABOVE: a polished BAR, "
        "its top seen from above with a brass rail along its front edge, a low panelled front "
        "face below it, and in front of it TWO round bar STOOLS on brass legs, one in each "
        "square, their seats seen from above. On its top only THREE BIG things: a teapot, a "
        "cake under a glass dome and two glasses. The stools belong to it. NO "
        "till, NO bottles of drink",
        ("its back (the wall behind the bar) along the TOP edge and the two stools along the "
         "BOTTOM edge, in front",
         "the bar running up the LEFT side, its back along the LEFT edge, the two stools "
         "standing at its RIGHT, one beside each square"),
        {1: ("cream panels, red stools",
             "a warm reddish-tan CHERRY-wood top with CREAM-painted front panels, a brass rail "
             "and RED-cushioned stools")},
        "honey-coloured oak with a brass rail and DARK-GREEN stools"),
    "kitchen worktop": (
        "kitchen_worktop", ["objects_long_simple_1", "objects_long_42"],
        "a plain KITCHEN WORKTOP of a home kitchen or a ship's galley, seen FROM THE FRONT AND "
        "ABOVE: a long, solid run of kitchen cupboards twice as long as it is deep, a flat "
        "worktop with a narrow upstand along its back edge and a front face of cupboard doors "
        "below. On its top only THREE BIG things: a HOB of two cooking rings at one end, a big "
        "KETTLE, and a wooden CHOPPING BOARD with ONE big leek on it. A place to COOK: NO "
        "till, NO cake, NO coffee machine, NO sink",
        ("its upstand (its back, against the wall) along the TOP edge, the cupboard doors "
         "along the bottom",
         "its upstand (its back, against the wall) along the LEFT edge, the worktop running "
         "up the cell"),
        {1: ("sage cupboards, beech top",
             "PALE SAGE-GREEN painted cupboards with a light BEECH wooden worktop, a light "
             "grey hob, a BLUE enamel kettle; the hob at the FIRST end (left when lying, top "
             "when standing)")},
        "a cream top on a DARK-RED cabinet, a copper pan on the hob, a silver kettle and a "
        "carrot on the board"),
    "shop counter": (
        "shop_counter", ["objects_long_shops_1"],
        "a plain SHOP COUNTER of a shop that is not a bakery, seen FROM THE FRONT AND ABOVE: a "
        "solid wooden counter twice as long as it is deep, a plain flat top seen from above, "
        "a low panelled front face below it. On its top only TWO BIG things, one over each "
        "square: a big brass TILL (a cash register with a few round buttons and a "
        "little drawer) at one end, and a neat stack of folded plain brown PAPER BAGS at the other. "
        "NO bread, NO cake, NO coffee machine, NO jars, NO glass. No letters or numbers on "
        "the till",
        None,
        {1: ("terracotta front, honey top",
             "soft TERRACOTTA-red painted front panels (a warm light brick red) under a HONEY "
             "wooden top, a brass till")},
        "pale oak with a sage-green painted front, a cream top and a red-and-cream till"),
    "service counter": (
        "service_counter", ["objects_long_43", "objects_long_40"],
        "a SERVICE COUNTER of a bank, a post office or a shop till, seen FROM THE FRONT AND "
        "ABOVE: a long, solid counter twice as long as it is deep, a panelled front face "
        "below its top, and on its top only THREE BIG things: a small brass TILL at one end, "
        "an open LEDGER with a pen in a stand, and a neat stack of papers. NO bell, NO "
        "parcels, NO food, NO cups, NO coffee machine",
        None,
        {1: ("honey oak, green leather top",
             "warm HONEY OAK with a MID-GREEN leather top (a fresh leaf green, not bottle "
             "green)")},
        "pale oak with a cream-grey top and a low pale-blue glass screen along its back"),
    "bank teller counter": (
        "bank_teller_counter", ["objects_long_rooms_1"],
        "a BANK TELLER COUNTER, seen FROM THE FRONT AND ABOVE: a solid wooden counter twice as "
        "long as it is deep, a panelled front face below its top, and standing along its BACK "
        "edge a low GLASS SCREEN with a little arched WINDOW in the middle of each square; on "
        "its top only a pen on a little stand and a small stack of forms (no writing). NO "
        "coins, NO banknotes, NO keys, NO gold, NO bell",
        None,
        {1: ("light cherry, cream top",
             "LIGHT CHERRY wood (a soft rosy reddish-tan, far lighter than mahogany) with a "
             "CREAM top and a BRASS-framed glass screen")},
        "pale oak with a green marble top and a silver-framed glass screen"),
    "display case": (
        "display_case", ["objects_long_19"],
        "a museum's glass DISPLAY CASE on a wooden base, seen FROM THE FRONT AND ABOVE: a low "
        "wooden base with a panelled front, and on it a glass box running its whole length, "
        "its glass pale blue with a few light streaks; inside it, one BIG thing on each "
        "square: a tall blue-and-cream VASE, and a big spiral SEASHELL beside a small stone "
        "ammonite fossil. NO crown, NO jewels, NO coins, NO painting",
        None,
        {1: ("honey-wood base",
             "a warm HONEY-WOOD base and frame")},
        "a cream base with gold trim"),
    "praline counter": (
        "praline_counter", ["objects_long_shops_1"],
        "a PRALINE COUNTER of a chocolate shop, seen FROM THE FRONT AND ABOVE: a low counter "
        "twice as long as it is deep; its top is a shallow GLASS-FRONTED tray running its "
        "whole length, and under the clear glass, seen from above, about six BIG chocolates on "
        "paper cups in each square (rounds, squares and hearts, milk brown and cream white, "
        "a few dark ones, some with a pink swirl), each with a dark outline and room between "
        "them; a low front face of the counter below. It reads at once as CHOCOLATES FOR "
        "SALE. NOT the tall museum display case, NOT a box of chocolates with a lid or ribbon. "
        "NO stars, NO bells, NO gold coins, NO candy canes, NO bread",
        None,
        {1: ("pink wood, striped front",
             "soft PINK-painted wood with a PINK-AND-CREAM striped front, the chocolates "
             "mostly milk brown and cream")},
        "cream-painted wood with a mint-green front, milk and white chocolates with pink "
        "tops"),
    "long table": (
        "long_table", ["objects_long_simple_1"],
        "a LONG DINING TABLE seen FROM THE FRONT AND ABOVE, laid for a meal SIMPLY: a long "
        "wooden table twice as long as it is deep on sturdy legs, one row of a few BIG cream "
        "plates along each long side and ONE big dish in the middle of each square; no "
        "cutlery, no glasses, no small bowls",
        None,
        {1: ("honey wood, roast and fruit",
             "bare warm HONEY wood (no cloth), cream plates, one roast on a big platter and "
             "one big bowl of fruit")},
        "a PALE-GREEN tablecloth, a soup tureen and a cake on a stand"),
}

WIDE_1 = "objects_light_1"
WIDE_2 = "objects_light_2"
ONE_SHEET = "objects_light_3"
# sheet -> (columns, rows, aspect ratio, [(object, way) or None] in cell order).
WIDE_SHEETS = {
    WIDE_1: (4, 4, "1:1", [
        *[("coffee bar", w) for w in ("h1", "v1", "h2", "v2")],
        *[("reception desk", w) for w in ("h1", "v1", "h2", "v2")],
        ("counter", "h1"), ("counter", "v1"), ("bar counter", "h1"), ("bar counter", "v1"),
        ("kitchen worktop", "h1"), ("kitchen worktop", "v1"),
        ("shop counter", "h1"), ("shop counter", "v1")]),
    WIDE_2: (4, 3, "4:3", [
        ("service counter", "h1"), ("service counter", "v1"),
        ("bank teller counter", "h1"), ("bank teller counter", "v1"),
        ("display case", "h1"), ("display case", "v1"),
        ("praline counter", "h1"), ("praline counter", "v1"),
        ("long table", "h1"), ("long table", "v1"), None, None]),
}
# The second try (owner, 2026-12-06, on input/new31: "Keep old, ask again" and
# "Accept, redo the bank one"). Sheet 1's eight LYING drawings came back seen
# from a corner, a side face showing, only 1.2 times as long as deep (filling
# some 60% of their two squares); the standing bank teller counter of sheet 2
# had its glass screen as one thin diagonal line. Those nine are asked again;
# the old drawings stay in the game until then.
WIDE_4 = "objects_light_4"
WIDE_SHEETS[WIDE_4] = (3, 3, "1:1", [
    ("coffee bar", "h1"), ("coffee bar", "h2"), ("reception desk", "h1"),
    ("reception desk", "h2"), ("counter", "h1"), ("bar counter", "h1"),
    ("kitchen worktop", "h1"), ("shop counter", "h1"), ("bank teller counter", "v1")])
# (sheet, file stem) -> why it is not cut: refused by the owner, 2026-12-06.
SLANTED = ("NOT cut: lying, drawn seen from a CORNER with a side face showing, 1.2 times as "
           "long as deep, not 2 (owner, 2026-12-06: \"Keep old, ask again\"; asked again "
           "on " + WIDE_4 + ")")
NOT_CUT = {(WIDE_1, stem): SLANTED
           for stem in ("coffee_bar_h1", "coffee_bar_h2", "reception_desk_h1",
                        "reception_desk_h2", "counter_h1", "bar_counter_h1",
                        "kitchen_worktop_h1", "shop_counter_h1")}
NOT_CUT[(WIDE_2, "bank_teller_counter_v1")] = (
    "NOT cut: standing, its glass screen is one thin diagonal line (owner, 2026-12-06: "
    "\"Accept, redo the bank one\"; asked again on " + WIDE_4 + ")")
SECOND_TRY = (
    "SECOND TRY. These nine were drawn once already (`objects_light_1`, `objects_light_2`); "
    "the other drawings of those two sheets are ACCEPTED and in the game. Attach those two "
    "sheets FIRST: draw each object here in EXACTLY the colours, wood, tiles and things on "
    "top of its accepted drawing there (the standing drawing beside it), so that lying and "
    "standing are plainly the same object. What was wrong: the LYING counters were drawn "
    "SEEN FROM A CORNER, at a slant, a side face showing at one end, and as deep as a box, "
    "only a little longer than deep. Draw every lying one SQUARE FROM THE FRONT, never from a "
    "corner: its top seen from above, a low front face below it, NO side face at either "
    "end, its left and right ends straight vertical edges, and the whole drawing exactly "
    "TWICE AS WIDE AS IT IS TALL, as the attached `objects_light_2` service counter and "
    "long table are. The standing bank teller counter: its glass screen was one thin "
    "diagonal line; draw the screen as a clear pale-blue GLASS PANEL in a brass frame "
    "running up the LEFT edge of the counter's top, seen from above as a band about a "
    "fifth of the counter's width, with its two little arched windows in it, one per "
    "square.")
# The style and tone wanted: the game's honey-wood furniture (objects_indoor:
# the table 114, the shelf 100, the crate 108) and the toy counter (107), a
# shop counter drawn in the house style.
TONE_SHEETS = ["objects_indoor", "objects_long_toys_1"]


def wide_cell(name, way):
    stem, came, what, back, looks, kept = WIDE[name]
    n = int(way[1])
    short = looks[n][0]
    if way[0] == "h":
        how = "HORIZONTAL (lying left to right, twice as wide as tall)"
        side = back[0] if back else None
    else:
        how = "VERTICAL (running top to bottom, twice as tall as wide)"
        side = back[1] if back else None
    return f"{name.upper()}, VARIANT {n} ({short}), {how}" + (f"; {side}" if side else "")


def wide_object_text(name):
    stem, came, what, back, looks, kept = WIDE[name]
    lines = [f"- {name.upper()} - TWO squares in a line. {what[0].upper() + what[1:]}."]
    for n, (_, look) in looks.items():
        lines.append(f"  Variant {n}, to draw: {look}.")
    if kept:
        lines.append(f"  Variant 2 is in the game and STAYS; do NOT draw it: {kept}. The new "
                     "variant 1 must be clearly different in colour from it, and the same "
                     "kind, size and shape.")
    return "\n".join(lines)


def wide_prompt(p, sheet):
    import sprite_prompts_round11 as round11
    cols, rows, ratio, cells = WIDE_SHEETS[sheet]
    names = list(dict.fromkeys(c[0] for c in cells if c))
    came = list(dict.fromkeys(s for n in names for s in WIDE[n][1]))
    n = len([c for c in cells if c])
    empty = cols * rows - n
    texts = [None if c is None else wide_cell(*c) for c in cells]
    listing = ", ".join(x.upper() for x in names[:-1]) + " and " + names[-1].upper()
    return (
        p.head(f"{n} drawings of LARGE OBJECTS ({listing}), each covering TWO squares of the "
               "map, drawn again LIGHTER,")
        + "WHAT THESE ARE FOR\n\n"
        "Most objects of the game fill one map cell. These are bigger: each covers TWO "
        "neighbouring cells. The game treats every cell of an object separately, so an "
        "object must be spread EVENLY over its two cells: cut in half, each half holds an "
        "equal part of it, and each part still reads as part of that object when seen "
        "alone.\n\n"
        "HORIZONTAL AND VERTICAL ARE TWO DRAWINGS. An object can lie left to right in a room "
        "or run top to bottom. The game does NOT rotate pictures, so each direction is its "
        "own drawing. The VERTICAL drawing is the SAME object as the horizontal one, turned a "
        "quarter turn in the room and drawn again from the same camera, with the light still "
        "coming from the top left. It is NOT the horizontal picture rotated: anything seen "
        "from the front keeps a front face towards the bottom of the cell, and things lying "
        "on it stay upright.\n\n"
        + light_text(BLOCKS_ALL) + "\n\n"
        + (SECOND_TRY + "\n\n" if sheet == WIDE_4 else "")
        + "Attach " + ("THEN " if sheet == WIDE_4 else "FIRST ")
        + ", ".join(f"`{s}`" for s in TONE_SHEETS) + ": the TONE wanted, the "
        "game's honey-wood furniture and a shop counter in the house style. Then attach "
        + ", ".join(f"`{s}`" for s in came) + ", the sheets the old dark drawings came on: "
        "for the kind, view, size and pixel style ONLY, not their colours. Only the drawings "
        "listed below are asked; every other drawing on those sheets is in the game and "
        "stays.\n\n"
        + SIMPLE_TEXT + "\n\n"
        "THE VIEW. Every object here is seen FROM THE FRONT AND ABOVE, the view of the "
        "game's furniture: mostly the top, and below it a low front face; nothing standing "
        "up high above the top. No cast shadow under anything.\n\n"
        "THE OBJECTS\n\n"
        "Each BLOCKS its two squares (nobody can be on it): solid and full, its whole top "
        "taken up by the object itself and the few big things named, but in LIGHT and MEDIUM "
        "colours, never dark.\n\n"
        + "\n".join(wide_object_text(name) for name in names) + "\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(texts, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- The cells are all of ONE size, and each holds ONE drawing, centred. Each drawing "
        "has its TRUE SHAPE: a lying drawing is twice as wide as tall, a standing one twice "
        "as tall as wide; never stretched to the shape of its cell. NOTHING touches a grid "
        "line.\n"
        "- A HORIZONTAL drawing is a wide strip across the middle of its cell, reaching "
        "almost from the left side to the right side; the cell stays white above and below "
        "it. A VERTICAL drawing is a tall strip down the middle of its cell, reaching almost "
        "from top to bottom; the cell stays white to its left and right.\n"
        "- All drawings on the sheet are at ONE scale: a square of an object is the same size "
        "in every cell.\n"
        + (f"- The last {empty} cells stay EMPTY: plain white, nothing drawn.\n" if empty else "")
        + "\nFINAL CHECK\n\n"
        f"- {cols} x {rows} equal square cells, thin black grid, white background, {n} "
        "drawings in the order above"
        + (f", the last {empty} cells empty" if empty else "") + ".\n"
        "- Every drawing is in MEDIUM and LIGHT warm colours, as light as the attached "
        "honey-wood furniture: no big dark surface anywhere, the dark only in the outline "
        "and small shadows. Laid beside the old dark drawings, each new one is plainly "
        "LIGHTER, and plainly the same kind of object.\n"
        "- Lying drawings twice as wide as tall, standing ones twice as tall as wide; a "
        "standing drawing is the object turned and drawn again, not the lying one rotated.\n"
        "- Every drawing is solid and full (it blocks), with only the few big things named "
        "on it, each nameable at 40 pixels a square.\n"
        "- No pure white inside a drawing (use cream); no text, labels, numbers or "
        "arrows.\n")


# ---------------------------------------------------------------------------
# The drawings of one square: (file stem, label, the first drawing that stays
# (not to copy), the new look). All block but the chair. The first drawings
# looked at on 2026-12-06 in assets/art/objects/; the descriptions are those
# of the prompts that drew them (variants.VARIANTS and BOOKSHELF, round 11's
# saddle rack, round 10's DECK), lighter, and with no toy and no bell (NO_FIND).
ONE = [
    ("crate_2", "CRATE, SECOND DRAWING",
     "a honey-wood crate with crossed planks",
     "a wooden CRATE with crossed planks on its sides and golden STRAW poking out from "
     "under its lid, in PALE SILVER-GREY weathered wood"),
    ("chair_2", "CHAIR, SECOND DRAWING",
     "a ladder-back chair of honey-brown wood with a red seat cushion",
     "a LADDER-BACK CHAIR with a gently curved top rail, in PALE ASH wood (a light cream-"
     "beige) with a MID-BLUE seat cushion; seen from the front and above like the first "
     "chair, its backrest on the LEFT and the seat to the right, a plain flat seat where a "
     "token sits. A person CAN be on it: light, open and inviting"),
    ("bush_2", "BUSH, SECOND DRAWING",
     "a thick round bright-green bush with small red berries",
     "a thick round BUSH of soft SAGE and MID-GREEN leaves (as light as the first bush, "
     "never dark green) with small LILAC-BLUE berries"),
    ("table_2", "TABLE, SECOND DRAWING",
     "a square honey-brown wooden table with a small vase of green sprigs",
     "a square TABLE on four legs, in light GREY-BLUE painted wood, with a small cream lace "
     "doily in the middle and a little bowl of red apples on it"),
    ("barrel_2", "BARREL, SECOND DRAWING",
     "a mid-brown wooden barrel with grey iron hoops",
     "a wooden BARREL standing upright, in pale GOLDEN OAK (lighter and more yellow than the "
     "first barrel), with BRASS hoops and a small wooden tap near the bottom"),
    ("workbench_2", "WORKBENCH, SECOND DRAWING",
     "a heavy bright honey-orange workbench with a hammer on it",
     "a heavy WORKBENCH of Santa's workshop with a light BEECH top (a pale cream-tan) on "
     "soft RED painted legs, and on its top only a small pot of paint with a brush, a small "
     "saw and a plain block of wood. NO toy of any kind"),
    ("trunk_2", "TRUNK, SECOND DRAWING",
     "a mid-brown leather travel trunk with brass corners and two straps",
     "a travel TRUNK in a fresh MID-GREEN (a leaf green, never bottle green) with brass "
     "corners and studs and ONE wide TAN leather strap round it"),
    ("saddle_rack_2", "SADDLE RACK, SECOND DRAWING",
     "a brown wooden rack with a brown leather saddle and a bridle",
     "a SADDLE RACK of a stable's tack room: a sturdy stand like a little sawhorse in PALE "
     "grey weathered wood, a mid-brown SADDLE resting on it over a RED-AND-CREAM checked "
     "saddle cloth, its stirrups hanging at the sides, a bridle hanging coiled from a peg "
     "on the RIGHT post. NO horse, NO horseshoe, NO bells"),
    ("stove_2", "STOVE, SECOND DRAWING",
     "a grey iron kitchen stove on legs with a chimney pipe and a kettle",
     "an old kitchen STOVE on short legs with its chimney pipe, in soft DUCK-EGG BLUE "
     "enamel (a light blue-green) with BRASS handles, the pipe mid grey, a copper pot on "
     "top"),
    ("bookshelf_2", "BOOKSHELF, SECOND DRAWING",
     "a low honey-wood bookshelf with books and a small plant on top",
     "a LOW BOOKSHELF, about as wide as it is tall and only waist high, painted light SAGE "
     "GREEN, two shelves of upright books in cream, red and mustard with two leaning, and "
     "on its top a short stack of two books and a cream candle in a brass holder. ONLY "
     "books on its shelves"),
    ("anchor_winch", "ANCHOR WINCH, FIRST DRAWING",
     None,
     "the WINDLASS on a ship's bow that hauls up the anchor chain, seen from the front and "
     "above: a heavy DRUM lying across between two solid SIDE FRAMES bolted to a low square "
     "base, a thick CHAIN wound round the drum with a short end hanging down in front and "
     "ending inside the drawing, a big toothed GEAR WHEEL on the left side and two crank "
     "HANDLES. Painted a light SHIP'S GREY (a pale mid grey) on a warm HONEY-WOOD base, the "
     "chain mid grey, brass bolt heads"),
    ("anchor_winch_2", "ANCHOR WINCH, SECOND DRAWING",
     None,
     "the same windlass, the same size and view: painted a fresh MID-GREEN with a light "
     "grey drum and chain on a PALE GREY base, its gear wheel on the RIGHT side, and a short "
     "brass lever instead of the crank handles"),
]
ONE_COLS, ONE_ROWS, ONE_RATIO = 4, 3, "4:3"
# The sheets the dark drawings came on, then those of the first drawings.
ONE_CAME = ["objects_variants_4", "objects_variants_1_fine", "objects_variants_2",
            "objects_variants_5", "objects_rooms_2", "objects_deck"]
ONE_FIRSTS = ["objects_indoor", "objects_outdoor", "objects_sit", "christmas_objects"]


def one_prompt(p):
    import sprite_prompts_round10 as round10
    import sprite_prompts_round11 as round11
    cells = [f"{label}: {look}" + (f" (NOT the first drawing, which stays: {first})"
                                    if first else "")
             for _, label, first, look in ONE]
    return (
        p.head(f"{len(ONE)} drawings of OBJECTS THAT FILL ONE SQUARE, drawn again LIGHTER,")
        + "WHAT THESE ARE FOR\n\n"
        "Each of these fills ONE map cell. All of them BLOCK their square (a person can only "
        "be beside them) except the CHAIR, which a person can be placed ON. Most objects of "
        "the game have two drawings, so that two rooms do not look the same; here the "
        "SECOND drawing of ten objects is asked again, and both drawings of the ANCHOR "
        "WINCH. A second drawing is the SAME KIND of thing as the first, the same size and "
        "view, so that the player reads the same word for both; it differs in colour and in "
        "one or two details, as listed, and it must stay clearly DIFFERENT from the first "
        "drawing, which is in the game and stays (do NOT draw the first drawings).\n\n"
        + light_text(BLOCKS_BUT_CHAIR) + "\n\n"
        "Attach FIRST " + ", ".join(f"`{s}`" for s in ONE_FIRSTS) + ": the first drawings, "
        "the TONE wanted, and what the second drawings must differ from. Then, if the tool "
        "takes more, " + ", ".join(f"`{s}`" for s in ONE_CAME) + ", the sheets the old dark "
        "drawings came on: for the kind, view, size and pixel style ONLY, not their "
        "colours.\n\n"
        + SIMPLE_TEXT + "\n\n"
        "Every drawing is seen from the front and slightly above, as in a classic top-down "
        "RPG, like the attached sheets. The blocking ones read as tall, solid and in the "
        "way, filling their cell with a strong silhouette and a dark outline, in medium "
        "warm colours: NOT dark. The anchor winch is a ship's deck thing: "
        + round10.NOT_BOAT + ".\n\n"
        + round11.NO_FIND + "\n\n"
        f"WHAT TO DRAW - {len(ONE)} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(cells, ONE_COLS)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {ONE_COLS} COLUMNS x {ONE_ROWS} ROWS\n\n"
        f"{p.grid_text(ONE_COLS, ONE_ROWS)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, with "
        "a clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint, those of the attached sheets.\n\n"
        "FINAL CHECK\n\n"
        f"- {ONE_COLS} x {ONE_ROWS} equal square cells, thin black grid, white background, "
        f"{len(ONE)} drawings in the order above; no floor drawn round anything.\n"
        "- Every drawing in MEDIUM and LIGHT warm colours, as light as the attached first "
        "drawings: no big dark surface anywhere, the dark only in the outline and small "
        "shadows. Laid beside the old dark drawings, each is plainly LIGHTER.\n"
        "- Each second drawing is the same kind of object as its first drawing, and plainly "
        "different from it in colour.\n"
        "- Shrunk to 40 pixels wide, each can still be named at a glance.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# ---------------------------------------------------------------------------
# Joined into the prompt writer by tool/sprite_prompts_round13.py.
SHEETS = [WIDE_1, WIDE_2, ONE_SHEET, WIDE_4]
RATIOS = {WIDE_1: "1:1", WIDE_2: "4:3", ONE_SHEET: ONE_RATIO, WIDE_4: "1:1"}
FIRST_TEXT = ("The object drawings measured too DARK drawn anew, lighter (" + OWNER
              + "): eleven counters, desks and tables of two squares, ten second "
              "drawings of one square and the anchor winch. Since input/new31 "
              "(2026-12-06) only the second try is left: the eight lying counters that "
              "came back seen from a corner and the standing bank teller counter.")


def prompts(p):
    return {WIDE_1: wide_prompt(p, WIDE_1), WIDE_2: wide_prompt(p, WIDE_2),
            ONE_SHEET: one_prompt(p), WIDE_4: wide_prompt(p, WIDE_4)}


def wide_files(sheet):
    """[file stem or None] in cell order (wide/)."""
    return [None if c is None else f"{WIDE[c[0]][0]}_{c[1]}" for c in WIDE_SHEETS[sheet][3]]


def one_files():
    return [stem for stem, _, _, _ in ONE]


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    out = {}
    for sheet, (cols, rows, ratio, cells) in WIDE_SHEETS.items():
        names = list(dict.fromkeys(c[0] for c in cells if c))
        came = list(dict.fromkeys(s for n in names for s in WIDE[n][1]))
        out[sheet] = (
            f"Drawn anew, lighter ({OWNER}): the drawings of two squares measured too dark "
            "(51 to 111 on a scale of 0 to 255; the median drawing of the game is 108): " + ", ".join(names) + ". Cut "
            "OVER " + ", ".join(f"wide/{f}.png" for f in wide_files(sheet) if f)
            + ", and wide/<name>.png from each h1 (docs/Art.md 12.56).",
            f"a {ratio} image, {cols} x {rows} equal square cells; attach FIRST "
            + ", ".join(f"sprites/{s}.png" for s in TONE_SHEETS) + " (the tone wanted), then "
            + ", ".join(f"{s}.png" for s in came) + " (the old dark drawings: kind, view and "
            "size only, NOT their colours)")
    out[WIDE_4] = (
        "Second try (owner, 2026-12-06, on input/new31: \"Keep old, ask again\", \"Accept, "
        "redo the bank one\"): the eight LYING counters of objects_light_1 came back seen "
        "from a corner and only 1.2 times as long as deep, the standing bank teller counter "
        "of objects_light_2 with its glass screen as a thin line. Cut OVER "
        + ", ".join(f"wide/{f}.png" for f in wide_files(WIDE_4))
        + ", and wide/<name>.png from each h1 (docs/Art.md 12.56).",
        out[WIDE_4][1].replace("attach FIRST ", "attach FIRST sprites/objects_light_1.png, "
                               "sprites/objects_light_2.png (the accepted drawings: match "
                               "their colours), then "))
    out[ONE_SHEET] = (
        f"Drawn anew, lighter ({OWNER}): ten second drawings of one square much darker than "
        "their first drawings (41 to 63 against 65 to 114), and both anchor winches (52, 38). "
        "Cut OVER "
        + ", ".join(f"objects/{f}.png" for f in one_files()) + " (docs/Art.md 12.56).",
        f"a {ONE_RATIO} image, {ONE_COLS} x {ONE_ROWS} equal square cells; attach FIRST "
        + ", ".join(f"sprites/{s}.png" for s in ONE_FIRSTS) + " (the first drawings: the "
        "tone), then " + ", ".join(f"{s}.png" for s in ONE_CAME) + " (the old dark drawings: "
        "kind, view and size only, NOT their colours)")
    return out


# ---------------------------------------------------------------------------
# The cut, called from cut_all of tool/sprite_prompts_round13.py with the
# cutter as `c`. Nothing happens until a sheet is in sprites/.

# A cut drawing whose opaque pixels are darker than this on average (0-255,
# 0.299 R + 0.587 G + 0.114 B) is still dark: the cut says so (it is still
# cut; the owner judges). The drawings replaced measured 38 to 111, the
# median drawing of the game 108.
DARK = 95
# A two-square drawing drawn shorter than this many times its thickness is
# said (it is still cut, centred in its two squares).
SHORT = 1.7


def keep_old(c, folder, name):
    """<folder>/<name>.png to output/old/<name>_before_light.png, once."""
    path = c.ART / folder / f"{name}.png"
    keep = c.ROOT / "output" / "old" / f"{name}_before_light.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def brightness(tile):
    """The mean brightness of the opaque pixels of a tile, 0-255."""
    import numpy as np
    a = np.asarray(tile.convert("RGBA")).astype(float)
    seen = a[..., 3] > 40
    if not seen.any():
        return 255.0
    y = 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]
    return float(y[seen].mean())


def say_if_dark(sheet, name, tile):
    light = brightness(tile)
    if light < DARK:
        print(f"     {sheet}, {name}: still dark, {light:.0f} (at least {DARK} wanted)")


def pieces(c, sheet, cols, rows, names):
    """(name, piece) of each drawn cell of a sheet, cleaned as round 13's
    are (`even` cells: a counter's long straight edge must not pass for a
    grid line); a None name is a cell asked empty and skipped. [] when the
    sheet is not in sprites/."""
    im = c.load(sheet)
    if im is None:
        return []
    c.must_be_cut_out(im, sheet)
    # The drawn grid lines first: input/new31 (2026-12-06) came with uneven
    # columns, the lying cells about half again as wide as the standing ones,
    # 5 to 6% off an even split, beyond the 4% even_cells looks within. A
    # line must run across half the sheet, which a counter's edge does not.
    # The even split when the lines are not found.
    try:
        grid = c.cells_of(im, c.is_black, cols, rows, sheet)
    except SystemExit as e:
        print(f"     {sheet}: {e}; cut on an even split")
        grid = c.even_cells(im, cols, rows)
    out = []
    for i, name in enumerate(names):
        if name is None:
            continue
        if (sheet, name) in NOT_CUT:
            print(f"     {sheet}, {name}: {NOT_CUT[(sheet, name)]}")
            continue
        box = c.drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {sheet}: the cell of {name} is empty; NOT cut")
            continue
        what = f"{sheet}, {name}"
        out.append((name, c.without_ground_shadow(c.without_specks(im.crop(box), what), what)))
    return out


def cut_wide(c, sheet):
    cols, rows = WIDE_SHEETS[sheet][:2]
    t = c.TILE
    done = 0
    for name, piece in pieces(c, sheet, cols, rows, wide_files(sheet)):
        lying = name[-2] == "h"
        long_side, short_side = ((piece.width, piece.height) if lying
                                 else (piece.height, piece.width))
        if long_side < SHORT * short_side:
            print(f"     {sheet}, {name}: drawn {piece.width} x {piece.height}, "
                  f"{long_side / short_side:.2f} times as long as thick, not 2")
        tile = c.fit(piece, *((2 * t, t) if lying else (t, 2 * t)))
        say_if_dark(sheet, name, tile)
        keep_old(c, "wide", name)
        c.save(tile, "wide", name)
        if name.endswith("_h1"):
            base = name[:-3]
            keep_old(c, "wide", base)
            c.save(tile, "wide", base)
        done += 1
    return done


def cut_one(c):
    done = 0
    for name, piece in pieces(c, ONE_SHEET, ONE_COLS, ONE_ROWS, one_files()):
        tile = c.fit(piece, c.TILE, c.TILE)
        say_if_dark(ONE_SHEET, name, tile)
        keep_old(c, "objects", name)
        c.save(tile, "objects", name)
        done += 1
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-06: the dark counters and tables, lighter, sheet 1": cut_wide(c, WIDE_1),
            "2026-12-06: the dark counters and tables, lighter, sheet 2": cut_wide(c, WIDE_2),
            "2026-12-06: the lying counters and the bank one, second try": cut_wide(c, WIDE_4),
            "2026-12-06: the dark one-square drawings, lighter": cut_one(c)}


# ---------------------------------------------------------------------------
# The standing washing line asked again with its washing on ONE side (owner,
# 2026-12-07, problem 129; docs/Art.md 12.57): tool/sprite_prompts_round15.py,
# joined here as this file is joined in round 13. Once every sheet of this
# round has arrived, the owner line names only the new round.
import sprite_prompts_round15 as round15  # noqa: E402

LIGHT_SHEETS = list(SHEETS)
if all((ROOT / "sprites" / f"{s}.png").exists() for s in LIGHT_SHEETS):
    FIRST_TEXT = round15.FIRST_TEXT
else:
    FIRST_TEXT += " " + round15.FIRST_TEXT
SHEETS += round15.SHEETS
RATIOS.update(round15.RATIOS)
_prompts_before_round15 = prompts
_notes_before_round15 = notes
_cut_all_before_round15 = cut_all


def prompts(p):  # noqa: F811
    return {**_prompts_before_round15(p), **round15.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round15(p), **round15.notes(p)}


def cut_all(c):  # noqa: F811
    return {**_cut_all_before_round15(c), **round15.cut_all(c)}


def main():
    """The light round's prompts, each with its heading, to
    output/prompts_light/ (the washing line of round 15 too; it also writes
    its own: tool/sprite_prompts_round15.py)."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import write_sprite_prompts as p
    out = ROOT / "output" / "prompts_light"
    out.mkdir(parents=True, exist_ok=True)
    texts = prompts(p)
    why = notes(p)
    bar = "=" * 78
    parts = []
    for i, sheet in enumerate(SHEETS, start=1):
        text = (f"{bar}\nPROMPT {i} OF {len(SHEETS)}  -  save as {sheet}.png\n"
                f"Generate this ONE image now, by itself (image {i} of {len(SHEETS)}). "
                f"Aspect ratio: {RATIOS[sheet]}. Save as {sheet}.png.\n"
                f"Why: {why[sheet][0]}\nAsk for: {why[sheet][1]}\n{bar}\n\n"
                + texts[sheet].rstrip() + "\n")
        (out / f"{sheet}.txt").write_text(texts[sheet], encoding="utf-8")
        parts.append(text)
    every = out / "light_prompts.txt"
    every.write_text(
        f"TO THE IMAGE TOOL: {len(SHEETS)} SEPARATE jobs. Make the image for prompt 1 only, "
        "then the image for prompt 2 only, and so on. One prompt = one image.\n\n\n"
        + "\n\n\n".join(parts), encoding="utf-8")
    for sheet in SHEETS:
        print(f"wrote {out / (sheet + '.txt')}")
    print(f"wrote {every}")


if __name__ == "__main__":
    main()
