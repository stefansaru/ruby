"""More of the train's own objects (owner, 2026-12-03, by multiple choice):
train rooms are to reach three long kinds (two squares or more) per room.
Prompts now; the rule, and the kinds in lib/data/, wait for the drawings
(GEN-064). Wired in by tool/sprite_prompts_round6.py like round 8, so that
tool/write_sprite_prompts.py, which has a line cap, does not change; FIRST
in all_prompts.txt (the owner asked for the new prompts first). Cut by
tool/cut_sheets_round9.py (the one-square sheet) and by cut_long_sheet in
cut_sheets.py (the long sheet, like every long sheet). docs/Art.md 12.31.

The owner's ruling (2026-12-03): "add train objects so train rooms reach
three long kinds (two squares or more) per room; prompts now, the rule waits
for the drawings". Chosen:
- Luggage Car: a row of stacked trunks (2 squares, blocks: cannot stand on
  it) and a heap of mail sacks (2 squares, can stand on it).
- Dining Car: a long bar counter with stools (2 squares, blocks) and a
  serving trolley (1 square).
Same objects in both trains (the everyday Train and the Christmas Snow
Train).

Third, after the two train sheets: one sheet of the two interface icons that
had no prompt, vibration (on and off) and undo (owner, 2026-12-03: "The other
small icons please add them to the all_prompts"; docs/Art.md 12.32), cut by
tool/cut_sheets_round9.py into assets/art/ui/.
"""

import sprite_prompts_round8 as round8

OWNER = ("owner, 2026-12-03: train rooms are to reach three long kinds (two squares or "
         "more) per room; the Luggage Car gets a row of stacked trunks and a heap of mail "
         "sacks, the Dining Car a long bar counter with stools and a serving trolley, the "
         "same in both trains")
NO_TRAIN = round8.NO_TRAIN
# Nothing on these sheets may look like a thing a case is about (places spec
# 2.2): the finds of the three modes.
NO_FIND = ("NOTHING on it may look like a thing a case is about: no present or parcel "
           "with a ribbon, star, bell, mitten, candy cane, snow globe, stocking, wreath, "
           "toy train or drum; no mouse, kitten, fish or ball of wool; no ruby, wallet, "
           "crown, key, coin or pocket watch")

# ---------------------------------------------------------------------------
# 1. Three objects of two squares on one long sheet (h1, v1, h2, v2 each, one
# object per row, cut by cut_long_sheet). The kind ids are these names with
# spaces as underscores (trunk_stack, mail_sacks, bar_counter). Footprints as
# the owner chose them: the trunks and the bar block, the mail sacks are to be
# on. The trunks stand against the carriage wall and the bar's back is the
# wall behind it, so both are drawn with a back, as the berth is (12.23).
LONG_SHEET = "objects_long_66"
# input/new17: the first lying berths came back as a tall front view, 1.2 and
# 1.3 times as long as tall, and were asked again (objects_long_65); the
# trunks and the bar, piled up and with stools, risk the same.
LYING = ("LYING, it is seen mostly from ABOVE: the tops fill the drawing and the front "
         "faces are a LOW strip below them; NOTHING stands up above the top, and the whole "
         "lying drawing is exactly TWICE as wide as it is tall (a front view of a tall pile "
         "is wrong: it leaves the ends of its squares bare)")
BACK = ("Its BACK is the carriage wall: along the TOP edge when it lies left to right, "
        "along the LEFT edge when it runs top to bottom")
OBJECTS = {
    "trunk stack": (
        "two", False, False,
        "a ROW OF STACKED TRUNKS of a luggage car seen FROM THE FRONT AND ABOVE like the "
        "game's other furniture: two STACKS side by side, one in each square, each of two "
        "or three old travel TRUNKS piled one on another, the biggest at the bottom; domed "
        "or flat lids, brass corners, leather straps and handles, one stack a little lower "
        "than the other, a rope or a strap tying the two stacks together across the join. "
        "The trunks' lids are seen from above, the front faces below them. " + LYING + ". "
        + BACK + ": "
        "the trunks are pushed against it, their straps and handles towards the room. "
        "Heavy and dark, packed tight: nobody can be on it. NOT the single trunk of the "
        "game (attach `objects_indoor`: this is SEVERAL trunks, piled), NOT a chest of "
        "drawers, NOT a wardrobe, NOT the luggage rack (no rack, no shelves, no brass "
        "rails), NOT a pile of crates; no labels, stickers or writing on any trunk. "
        + NO_FIND + ". " + NO_TRAIN,
        "mid-brown leather trunks with brass corners and dark straps, one green trunk among "
        "them",
        "dark wine-red and black trunks with brass corners and tan straps, one striped "
        "canvas trunk among them"),
    "mail sacks": (
        "two", True, False,
        "a HEAP OF MAIL SACKS of a luggage car seen FROM THE FRONT AND ABOVE: plump, soft "
        "CANVAS SACKS lying in a low heap along the floor, a few leaning on each other, "
        "their necks tied with cord and a small brass tag, a bundle of letters tied with "
        "string tucked at one end; low and rounded, never higher than half the drawing's "
        "length. In the middle of EACH square the sacks lie FLAT and plain, a soft LIGHT "
        "place where someone could sit. No back: it is a heap. NOT the red Christmas sack "
        "of the game (attach `objects_christmas_redraw`: that is one big red sack with a "
        "gold cord; these are many plain canvas sacks), NOT a pile of pillows, NOT a "
        "haystack, NOT a rug; no letters or words on the sacks, only a plain darker "
        "stripe. " + NO_FIND + ". " + NO_TRAIN,
        "pale grey-beige canvas with a dark-blue stripe and brass tags",
        "warm oatmeal canvas with a dark-red stripe and copper tags"),
    "bar counter": (
        "two", False, False,
        "a LONG BAR COUNTER of a dining car seen FROM THE FRONT AND ABOVE like the kitchen "
        "worktop of `objects_long_42`: a polished wooden BAR, its top seen from above with a "
        "brass rail along its front edge, a low panelled front face below it, and in front "
        "of it TWO round bar STOOLS on brass legs, one in each square, their leather seats "
        "seen from above. On its top: a few glasses, a teapot, a small coffee urn, a "
        "bowl of lemons and a cake under a glass dome, spread from end to end. " + LYING + "; the stools are round seats seen "
        "from above along the front, inside that shape. " + BACK
        + ": the stools stand at its FRONT, along the bottom edge when it lies left to "
        "right, along the RIGHT edge when it runs top to bottom. It blocks: the stools "
        "belong to it and are NOT to be stood on. NOT the shop counter of the game (attach "
        "`objects_long_3`: a stone top with a till and jars, and no stools), NOT the "
        "kitchen worktop, NOT the dining table (no cloth, no lamp); NO till, NO bottles of "
        "drink. " + NO_FIND + ". " + NO_TRAIN,
        "dark polished mahogany with a brass rail and red stools",
        "honey-coloured oak with a brass rail and dark-green stools"),
}
KINDS_LONG = list(OBJECTS)

# ---------------------------------------------------------------------------
# 2. The serving trolley, one square, two variants (objects/<name>.png and
# _2.png). The owner said one square and nothing more; drawn as BLOCKING (a
# trolley is not stood on), for lib/data/ to follow or overrule.
ONE_SHEET = "objects_train_2"
ONE = [
    ("serving trolley", False,
     "SERVING TROLLEY, VARIANT 1: a small two-tier SERVING TROLLEY of a dining car seen from "
     "the front and above, the size of a small table: a brass frame with a handle at one "
     "side and four little wheels, two wooden trays one above the other; on the top tray a "
     "silver teapot, two cups on saucers and a small cake stand with little cakes, on the "
     "lower tray a stack of plates and folded napkins. Full and in the way: nobody can be "
     "on it. NOT the dining table (no cloth, no lamp), NOT a cart of a shop, NOT a pram; "
     + NO_FIND),
    ("serving trolley_2", False,
     "SERVING TROLLEY, VARIANT 2: the same trolley with a dark-green painted frame and pale "
     "wooden trays, a copper coffee pot, two tall glasses and a bowl of fruit on top, a "
     "folded cream cloth and cups on the lower tray"),
]
ONE_GRID = (2, 1)
ONE_ATTACH = ["objects_train_1", "objects_indoor", "objects_variants_1"]
# Kinds lib/data/ may name, in both spellings (the prompt writer's check of
# settings.dart lets them pass).
KINDS = [n for name in [*OBJECTS, "serving trolley"]
         for n in (name, name.replace(" ", "_"))]


def one_files():
    return [name.replace(" ", "_") for name, _, _ in ONE]


def long_sheet():
    reference = (
        "The objects on this sheet are NEW, for the TRAIN (its Luggage Car and its Dining "
        f"Car; {OWNER}). They stand beside the objects already drawn and must look as if "
        "they came from the same hand. Attach `objects_long_64` (the train's bunk berth and "
        "facing seats, drawn for the same carriages: the same hand, the same pixels and "
        "colours) and `objects_long_42` (a kitchen worktop): THAT is the view wanted, the "
        "top seen from above with a low front face below it, the same chunky pixels, dark "
        "outline, flat shading, light from the top left and size of a square. Attach "
        "`objects_indoor` for the game's single TRUNK, `objects_christmas_redraw` for its "
        "red SACK and `objects_long_3` for its shop COUNTER: each of the new objects must "
        "NOT look like those.")
    # even: the standing drawings of columns 2 and 4 sit one above another in
    # three rows, and their straight outlines passed for grid lines on a
    # made-up sheet (2026-12-03): the lines are looked for near an even split.
    return dict(cols=4, rows=3, names=list(OBJECTS), drawn=False, service=True, even=True,
                reference=reference,
                cells=[(n, w) for n in OBJECTS for w in ("h1", "v1", "h2", "v2")])


def one_prompt(p):
    cols, rows = ONE_GRID
    return (
        p.head(f"{cols * rows} DRAWINGS OF A TRAIN OBJECT THAT FILLS ONE SQUARE (SERVING "
               "TROLLEY)")
        + "WHAT THESE ARE FOR\n\n" + p.BLOCK_RULE + "\n\n"
        "This is a NEW object for the TRAIN: the serving trolley of its Dining Car, beside "
        "the dining car's small table already drawn. It must look as if it came from the "
        "same hand: attach " + ", ".join(f"`{a}`" for a in ONE_ATTACH)
        + " (`objects_train_1` holds the train's luggage rack and dining table) for the "
        "chunky pixels, the dark outline, the flat shading, the light from the top left and "
        f"the size of a drawing in its cell. {NO_TRAIN}.\n\n"
        "TWO VARIANTS. The object is drawn twice; the two drawings are the SAME KIND of "
        "thing, the same size, view and footprint, and the player must read the same word "
        "for both; they differ in colour and in the details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT\n\n"
        f"{p.cells_text([look for _, _, look in ONE], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROW\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line.\n"
        "- Both drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        "- 2 x 1 equal cells, thin black grid, white background; no floor drawn round "
        "anything.\n"
        "- The trolley is not the dining table (no cloth hanging down, no lamp): a frame "
        "on wheels with two trays and a handle.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


# ---------------------------------------------------------------------------
# 3. The two interface icons with no prompt yet (owner, 2026-12-03: "The other
# small icons please add them to the all_prompts"): the vibration switch of
# the menu (APP-UX-018, TODO 222; Material's icon stands in) and the undo
# arrow of the case bar (APP-GAM-005, TODO 192; PixelUndo stands in). ONE
# sheet, AFTER the two train sheets. Drawn like ui_icons_1 and ui_icons_2
# (cream fill, dark 2-pixel outline, about 70% of the cell), cut like them by
# cut_objects into assets/art/ui/<name>.png, 128 x 128 (cut_sheets_round9.py).
# The vibration switch gets an ON and an OFF drawing as the sound switch has
# (icon_sound_on, icon_sound_off): the ON one is `icon_vibration`, the name
# UiArt.vibration loads now; `icon_vibration_off` waits for lib/ to show it
# when the switch is off, as the sound entry does. Undo has one drawing, as
# start again has. 2 x 2 on 1:1 (square cells, as the 128 x 128 tiles), the
# fourth cell empty, as ui_icons_2 leaves its sixth.
ICONS_SHEET = "ui_icons_3"
ICONS_OWNER = "owner, 2026-12-03: \"The other small icons please add them to the all_prompts\""
ICONS_GRID = (2, 2)
ICONS = [
    ("icon_vibration", "VIBRATION ON: a MOBILE PHONE standing UPRIGHT, seen flat from the "
     "front: a tall rounded rectangle, cream body, a plain soft teal-blue SCREEN filling "
     "most of its front (nothing on the screen) and one small dark round button below it; "
     "on EACH side of the phone, left and right, TWO short thick straight VIBRATION MARKS "
     "standing upright beside its long sides, the inner one a little longer, as a comic "
     "draws something buzzing. The marks are cream with the dark outline, like the sound "
     "waves of SOUND ON; the phone and its marks together about as wide as they are tall"),
    ("icon_vibration_off", "VIBRATION OFF: the SAME PHONE, the same size and place, with NO "
     "vibration marks, and a thick brick-red diagonal BAR with a dark outline struck "
     "through it from the top left to the bottom right, exactly as the bar of SOUND OFF"),
    ("icon_undo", "UNDO: one thick ARROW that turns back on itself, a hook: its head "
     "pointing LEFT at the upper left, its shaft running right and curling down and round "
     "to the left below, like a U on its side; cream with the dark outline and the same "
     "shading as the BACK arrow; it must NOT look like the circular START AGAIN arrow (that "
     "one is almost a full circle; this one is half a turn with a long straight top)"),
]
ICONS_ATTACH = ["ui_icons_1", "ui_icons_2"]


def icon_files():
    return [name for name, _ in ICONS]


def icons_prompt(p):
    cols, rows = ICONS_GRID
    items = [look for _, look in ICONS] + [None] * (cols * rows - len(ICONS))
    return (
        p.head("THREE BUTTON ICONS for the game's interface")
        + "WHAT THESE ARE FOR\n\n"
        "The game's buttons have small ICONS instead of words. Each icon is shown about 24 "
        "pixels wide, on a pale paper bar and also on a dark wooden bar, so it must read on "
        "BOTH: every icon is a bold simple shape with a LIGHT FILL (cream, or cream with one "
        "accent colour) and a DARK 2-pixel OUTLINE all the way round. Nothing thin, nothing "
        "detailed: if a part cannot be seen when the icon is 24 pixels wide, leave it out.\n\n"
        "These three join SEVENTEEN ICONS ALREADY DRAWN and in the game. Attach "
        + " and ".join(f"`{a}`" for a in ICONS_ATTACH)
        + " (the two sheets they came on) and MATCH THEM EXACTLY: the same chunky pixels, "
        "the same outline weight, the same cream, the same one darker shade, the same "
        "roundness of corners, each icon centred in its cell and filling about 70% of it. "
        "The new ones are partners of old ones: VIBRATION ON and OFF sit next to SOUND ON "
        "and SOUND OFF (`ui_icons_2`) in the same menu, and UNDO sits next to START AGAIN "
        "and BACK (`ui_icons_1`) in the same bar. No button shape, no disc and no square "
        "behind an icon.\n\n"
        f"{p.UI_PALETTE}\n\n{p.UI_NO_TEXT}\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(The words in capitals before each colon only say what the drawing means. Write "
        "NOTHING of them on the image.)\n\n"
        f"{p.cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- One drawing per cell, centred. NOTHING touches a grid line. The fourth cell "
        "stays EMPTY.\n"
        "- (The arrow and the marks that the list asks for are drawings and are wanted. "
        "Nothing else is written or labelled.)\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, no pure white "
        "inside a drawing; three icons and one empty cell.\n"
        "- Every icon is one bold shape with a cream fill and a dark outline, and can be "
        "named at 24 pixels; they look like the icons of `ui_icons_1` and `ui_icons_2`.\n"
        "- The phone's screen is plain: no apps, no picture, no letters, no numbers.\n"
        "- VIBRATION OFF is VIBRATION ON without its marks and with the red bar.\n"
        "- UNDO is a hook, not a circle.\n"
        "- No words anywhere.\n")


SHEETS = [LONG_SHEET, ONE_SHEET, ICONS_SHEET]
FIRST_TEXT = ("more of the train's own objects (owner, 2026-12-03: three long kinds in "
              "every train room): stacked trunks and mail sacks for the Luggage Car, a bar "
              "counter with stools and a serving trolley for the Dining Car; then the two "
              "button icons still drawn in code, VIBRATION (on and off) for the menu and "
              "UNDO for the case bar (owner, 2026-12-03).")


def prompts(p):
    return {ONE_SHEET: one_prompt(p), ICONS_SHEET: icons_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_prompts.txt."""
    return {
        LONG_SHEET: (
            "New for the TRAIN, both trains (owner, 2026-12-03: three long kinds in every "
            "train room): the STACKED TRUNKS (blocks) and the MAIL SACKS (one can be on "
            "them) for the Luggage Car, the BAR COUNTER with stools (blocks) for the Dining "
            "Car, two squares each, lying and standing, two variants. Cut to "
            "wide/trunk_stack_h1 ... _v2, wide/mail_sacks_h1 ... _v2, "
            "wide/bar_counter_h1 ... _v2.",
            p.sheet_size(4, 3) + "; attach sprites/objects_long_64.png, objects_long_42.png, "
            "objects_indoor.png, objects_christmas_redraw.png, objects_long_3.png"),
        ONE_SHEET: (
            "New for the TRAIN, both trains (owner, 2026-12-03): the SERVING TROLLEY of the "
            "Dining Car, one square, two variants. Cut to objects/serving_trolley.png and "
            "_2.png.",
            p.sheet_size(*ONE_GRID) + "; attach sprites/"
            + ", ".join(f"{a}.png" for a in ONE_ATTACH)),
        ICONS_SHEET: (
            f"The two button icons still drawn in code ({ICONS_OWNER}): VIBRATION on and "
            "off for the menu, next to Sound, and UNDO for the case bar. Cut to "
            "ui/icon_vibration.png, icon_vibration_off.png and icon_undo.png.",
            p.sheet_size(*ICONS_GRID) + "; attach sprites/"
            + ", ".join(f"{a}.png" for a in ICONS_ATTACH)),
    }


# The plan's additions (the art side's proposal; lib/data/ decides once the
# drawings are in, GEN-064). (place id, area) -> kinds.
LONG_ADD = {
    ("train", "Luggage Car"): ["trunk stack", "mail sacks"],
    ("train", "Dining Car"): ["bar counter"],
    ("snowtrain", "Luggage Car"): ["trunk stack", "mail sacks"],
    ("snowtrain", "Dining Car"): ["bar counter"],
}


def setup(p):
    """Wire this round into the prompt writer `p` (write_sprite_prompts)."""
    for (place, area), names in LONG_ADD.items():
        p.LONG_ADD.setdefault(place, {}).setdefault(area, []).extend(names)
    p.LONG_OBJECTS.update(OBJECTS)
    p.LONG_PROPOSED.extend(OBJECTS)  # in no area of the packs yet: lib/data/ decides
    p.LONG_SHEETS[LONG_SHEET] = long_sheet()
    p.ruby.ONE_KINDS.extend(KINDS)  # the check of settings.dart lets them pass
