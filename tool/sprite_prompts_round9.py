"""More of the train's own objects (owner, 2026-12-03, by multiple choice):
train rooms are to reach three long kinds (two squares or more) per room.
Prompts now; the rule, and the kinds in lib/data/, wait for the drawings
(GEN-064). Wired in by tool/sprite_prompts_round6.py like round 8, so that
tool/write_sprite_prompts.py, which has a line cap, does not change; FIRST
in all_art_prompts.txt (the owner asked for the new prompts first). Cut by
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
small icons please add them to the all_prompts" (now all_art_prompts.txt); docs/Art.md 12.32), cut by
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
        # Since the second try (2026-12-04, objects_long_67): a LOW ROW, not two
        # tall piles, which came back 1.3 times as long as thick.
        "a PILE OF TRUNKS of a luggage car seen FROM THE FRONT AND ABOVE like the "
        "game's other furniture: a LOW ROW of old travel TRUNKS along the wall, two or "
        "three trunks long and at most two high, a smaller trunk lying on a bigger one here "
        "and there; domed or flat lids, brass corners, leather straps and handles, a strap "
        "tying them together across the join between the two squares. "
        "The trunks' lids are seen from above, the front faces below them. " + LYING + ". "
        + BACK + ": "
        "the trunks are pushed against it, their straps and handles towards the room. "
        "Heavy and full, packed tight: nobody can be on it. NOT the single trunk of the "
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
    # Not `even`: on a made-up sheet (2026-12-03) the standing drawings'
    # outlines passed for grid lines, but the sheet that came (input/new19,
    # 2026-12-04) has columns of unequal width (its lines at 720, 1200 and
    # 1920 of 2400, the lying cells wider), which an even split cuts through;
    # its drawn grid lines are found whole (docs/Art.md 12.33).
    return dict(cols=4, rows=3, names=list(OBJECTS), drawn=False, service=True,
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
# small icons please add them to the all_prompts" (now all_art_prompts.txt)): the vibration switch of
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


# ---------------------------------------------------------------------------
# 4. The Engine's own objects (owner, 2026-12-04, problem 66: "the stove
# doesn't make sense to be inside the locomotive ... modern locomotive
# controls in 1 tile, several variants, display with joystick, some panel
# with buttons, a train driver chair"; rulings "Control desk + driver seat"
# and "Modern in both trains"). One sheet AFTER the icons. Kinds (ids with
# underscores for the files): `control desk`, one square, blocks, THREE
# variants (objects/control_desk.png, _2, _3); `driver seat`, one square, one
# can be on it like a seat, two variants (objects/driver_seat.png, _2). The
# data waits for the drawings (GEN-064): then the stove, the coal heap and
# the log pile leave both Engines and the Engine must show a control desk.
# 3 x 2 cells on 3:2, the sixth cell empty; cut on an even split, as the
# trolley's sheet (cut_sheets_round9.cut_engine).
ENGINE_SHEET = "objects_train_3"
ENGINE_OWNER = ("owner, 2026-12-04: \"the stove doesn't make sense to be inside the "
                "locomotive ... modern locomotive controls in 1 tile, several variants, "
                "display with joystick, some panel with buttons, a train driver chair\"")
MODERN = ("a MODERN electric or diesel LOCOMOTIVE CAB, never a steam engine: no firebox, no "
          "coal, no boiler, no pipes with steam, no shovel")
ENGINE = [
    ("control desk", False,
     "CONTROL DESK, VARIANT 1: the driver's desk of a modern locomotive cab seen from the "
     "front and above: a low grey console with a sloping top; on it a dark SCREEN with a "
     "simple bright line graph (no letters, no numbers) and beside it a short black "
     "JOYSTICK with a red knob; a few small square buttons along its front edge. Solid "
     "and in the way: nobody can be on it. NOT a computer desk of an office (no keyboard, "
     "no mouse, no monitor on a stand), NOT the shop counter; " + MODERN + "; " + NO_FIND),
    ("control desk_2", False,
     "CONTROL DESK, VARIANT 2: the same kind of console, dark blue-grey, its sloping top "
     "covered by a PANEL OF BUTTONS AND DIALS: rows of round coloured buttons (red, green, "
     "yellow) and two or three round dials with needles; no screen"),
    ("control desk_3", False,
     "CONTROL DESK, VARIANT 3: the same kind of console, olive-green and cream, with two or "
     "three upright LEVERS with black knobs standing out of its top and a row of round "
     "GAUGES with needles along its back edge; no screen"),
    ("driver seat", True,
     "DRIVER'S SEAT, VARIANT 1: the train driver's chair seen from the front and above, a "
     "padded seat with a high back and armrests on ONE thick pedestal with a round foot, "
     "dark grey with black cushions; empty, a person could sit on it. Its back is at the "
     "TOP of the drawing. NOT the game's seat or chair (attach `objects_sit`: this one has "
     "armrests and stands on one pedestal), NOT an office chair on five wheels; " + MODERN),
    ("driver seat_2", True,
     "DRIVER'S SEAT, VARIANT 2: the same chair, the same view, with blue-grey cushions and "
     "a darker frame"),
]
ENGINE_GRID = (3, 2)
ENGINE_ATTACH = ["objects_train_1", "objects_train_2", "objects_sit", "objects_indoor"]
KINDS += [n for name in ("control desk", "driver seat")
          for n in (name, name.replace(" ", "_"))]


def engine_files():
    return [name.replace(" ", "_") for name, _, _ in ENGINE]


def engine_prompt(p):
    cols, rows = ENGINE_GRID
    looks = [look for _, _, look in ENGINE] + [None] * (cols * rows - len(ENGINE))
    return (
        p.head(f"{len(ENGINE)} DRAWINGS OF TRAIN OBJECTS THAT FILL ONE SQUARE (CONTROL DESK, "
               "DRIVER'S SEAT)")
        + "WHAT THESE ARE FOR\n\n"
        "Each of these fills ONE map cell. The CONTROL DESK blocks the square (a suspect can "
        "only be beside it): it must read as solid and in the way, with a strong "
        "silhouette, in medium colours, not dark. The DRIVER'S SEAT is a seat a token can be placed on: it must read as "
        "a seat, open and inviting, like the game's chairs.\n\n"
        f"These are NEW objects for the ENGINE of the train ({ENGINE_OWNER}). The engine is "
        f"{MODERN}. The CONTROL DESK blocks (nobody stands on it); the DRIVER'S SEAT is a "
        "seat a person can sit on. They stand beside the train objects already drawn and "
        "must look as if they came from the same hand: attach "
        + ", ".join(f"`{a}`" for a in ENGINE_ATTACH)
        + " for the chunky pixels, the dark outline, the flat shading, the light from the "
        f"top left and the size of a drawing in its cell. {NO_TRAIN}.\n\n"
        "VARIANTS. The control desk is drawn THREE times and the seat TWICE; the drawings of "
        "one object are the SAME KIND of thing, the same size, view and footprint, and the "
        "player must read the same word for all of them; they differ in colour and in the "
        "details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text(looks, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line. The sixth "
        "cell stays EMPTY.\n"
        "- All drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; five drawings "
        "and one empty cell; no floor drawn round anything.\n"
        "- Nothing of steam: no stove, firebox, coal, boiler or shovel.\n"
        "- The screen shows no letters or numbers; no text anywhere.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere.\n"
        "- Each can be named at 40 pixels.\n")


# ---------------------------------------------------------------------------
# 5. input/new19 (2026-12-04): objects_long_66 accepted, but some of its
# drawings are short for their two squares (docs/Art.md 12.33); owner,
# 2026-12-04, by multiple choice: "Ask again". The short ones are cut and in
# use until this second try is accepted; it is cut OVER exactly them (and the
# base files of the trunk stack and the bar, from h1), the long sheet's
# `retry`. Not `even`: objects_long_66 came with unequal columns.
AGAIN_SHEET = "objects_long_67"
AGAIN_CELLS = [("trunk stack", "h1"), ("trunk stack", "v1"), ("trunk stack", "h2"),
               ("trunk stack", "v2"), ("mail sacks", "v1"), ("mail sacks", "v2"),
               ("bar counter", "h1"), ("bar counter", "h2")]
AGAIN_SHORT = {
    "trunk stack": "all four drawings are two PILES seen from the front corner, 1.3 times "
                   "as long as thick, so a third of each end square is bare",
    "mail sacks": "the standing drawings are a round PILE, 1.2 times as tall as wide, so "
                  "two fifths of each end square is bare",
    "bar counter": "the lying drawings show the bar from its front corner, 1.3 times as "
                   "long as tall, so a third of each end square is bare",
}
AGAIN_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of some drawings of three train objects (owner, 2026-12-04: "
    "\"Ask again\"). Attach `objects_long_66`, the sheet they came on: every drawing there "
    "is in the game; keep their colours, details, straps, stools and pixels EXACTLY and "
    "change ONLY their proportions. What went wrong: "
    + "; ".join(f"the {name}: {why}" for name, why in AGAIN_SHORT.items())
    + ". Each drawing here is EXACTLY TWICE as long as it is thick: a lying one twice as "
    "wide as tall, a standing one twice as tall as wide. So: the PILE OF TRUNKS is a LOW "
    "ROW of trunks along the wall, two or three trunks long, stacked at most two high, seen "
    "mostly from above (their lids), not two tall piles; the MAIL BAGS standing are a long "
    "low heap running top to bottom, bags lying end to end, not a round pile; the BAR "
    "COUNTER lying is the long bar seen mostly from above, its top a long strip with the "
    "brass rail and a low panelled front below it and the two stools along the bottom edge, "
    "not seen from its corner. Attach `objects_long_64` and `objects_long_42` for that view: "
    "mostly the TOP seen from above, a LOW front face below it.")


def again_sheet():
    return dict(cols=4, rows=2, names=["trunk stack", "mail sacks", "bar counter"],
                drawn=False, retry=True, replace=True, reference=AGAIN_REFERENCE,
                cells=list(AGAIN_CELLS))


# ---------------------------------------------------------------------------
# 6. The modern Engine's long object (owner, 2026-12-04, by multiple choice:
# "Long control console"): with the log pile and the coal heap leaving the
# Engines ("Modern in both trains"), a two-square driver's CONSOLE along the
# front window keeps a long object there. Blocks; its back is the front
# window (top lying, left standing). Kind id `control console`; data waits
# for the drawings (GEN-064). Cut by cut_long_sheet like every long sheet.
CONSOLE_SHEET = "objects_long_68"
CONSOLE = {
    "control console": (
        "two", False, False,
        "the long DRIVER'S CONSOLE of a modern electric or diesel locomotive cab, seen FROM "
        "THE FRONT AND ABOVE like the kitchen worktop of `objects_long_42`: a long low desk "
        "running along the cab's front window, its sloping top seen from above and covered "
        "end to end with controls (two small dark screens with simple bright lines, rows of "
        "round coloured buttons, a few dials, a short joystick and a lever), a low plain "
        "front face below it. " + LYING + ". Its BACK is the front window: along the TOP "
        "edge when it lies left to right, along the LEFT edge when it runs top to bottom; "
        "the controls face the room. It blocks: nobody can be on it. NOT a steam engine's "
        "boiler or firebox (no coal, no pipes with steam), NOT an office desk with a "
        "keyboard, NOT the shop counter; no letters or numbers on any screen. "
        + NO_FIND + ". " + NO_TRAIN,
        "light grey with a dark grey top, blue screens, red and green buttons",
        "dark blue-grey with a black top, green screens, yellow and red buttons"),
}


def console_sheet():
    reference = (
        "The object on this sheet is NEW, for the ENGINE of the train, a MODERN locomotive "
        f"cab ({ENGINE_OWNER}; and, of this object, owner, 2026-12-04: \"Long control "
        "console\"). It stands beside the train objects already drawn and must look as if it "
        "came from the same hand. Attach `objects_long_66` (the train's trunks, mail bags "
        "and bar) and `objects_long_42` (a kitchen worktop): THAT is the view wanted, the "
        "top seen from above with a low front face below it, the same chunky pixels, dark "
        "outline, flat shading, light from the top left and size of a square. Attach "
        "`objects_train_3` if it is made (the one-square control desks): this is their long "
        "brother along the window.")
    return dict(cols=2, rows=2, names=list(CONSOLE), drawn=False, service=True,
                reference=reference,
                cells=[("control console", w) for w in ("h1", "v1", "h2", "v2")])


KINDS += ["control console", "control_console"]

SHEETS = [LONG_SHEET, ONE_SHEET, ICONS_SHEET, ENGINE_SHEET, AGAIN_SHEET, CONSOLE_SHEET]
# The two train sheets came on 2026-12-04 (input/new19, docs/Art.md 12.33):
# the list names what is left.
FIRST_TEXT = ("the two button icons still drawn in code, VIBRATION (on and off) for the "
              "menu and UNDO for the case bar (owner, 2026-12-03); then the ENGINE's own "
              "objects, a modern CONTROL DESK (three variants) and a DRIVER'S SEAT (two), in "
              "place of the stove (owner, 2026-12-04, problem 66); the PILE OF TRUNKS, the "
              "MAIL BAGS standing and the BAR COUNTER lying again, twice as long as thick "
              "(owner, 2026-12-04: \"Ask again\"); and the Engine's long CONTROL CONSOLE "
              "(owner, 2026-12-04: \"Long control console\").")


def prompts(p):
    return {ONE_SHEET: one_prompt(p), ICONS_SHEET: icons_prompt(p),
            ENGINE_SHEET: engine_prompt(p)}


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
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
        ENGINE_SHEET: (
            f"New for the ENGINE of both trains ({ENGINE_OWNER}): a modern CONTROL DESK "
            "(blocks; three variants: screen and joystick, buttons and dials, levers and "
            "gauges) and a DRIVER'S SEAT (one can be on it; two variants), one square each. "
            "Cut to objects/control_desk.png, _2, _3 and objects/driver_seat.png, _2.",
            p.sheet_size(*ENGINE_GRID) + "; attach sprites/"
            + ", ".join(f"{a}.png" for a in ENGINE_ATTACH)),
        AGAIN_SHEET: (
            "Again (owner, 2026-12-04: \"Ask again\"): the PILE OF TRUNKS (all four drawings), "
            "the MAIL BAGS standing and the BAR COUNTER lying, each exactly twice as long as "
            "thick; the rest of objects_long_66 is in the game. Cut OVER "
            "wide/trunk_stack_h1 ... _v2, wide/mail_sacks_v1, _v2, wide/bar_counter_h1, _h2 "
            "(and trunk_stack.png, bar_counter.png).",
            p.sheet_size(4, 2) + "; attach sprites/objects_long_66.png, objects_long_64.png, "
            "objects_long_42.png",
            "objects_long_66 (input/new19, 2026-12-04): "
            + "; ".join(f"the {name}: {why}" for name, why in AGAIN_SHORT.items()) + "."),
        CONSOLE_SHEET: (
            "New for the ENGINE of both trains (owner, 2026-12-04: \"Long control console\"): "
            "a two-square driver's CONTROL CONSOLE along the front window (blocks), lying and "
            "standing, two variants, so that the modern Engine keeps a long object. Cut to "
            "wide/control_console_h1 ... _v2.",
            p.sheet_size(2, 2) + "; attach sprites/objects_long_66.png, objects_long_42.png, "
            "objects_train_3.png (if made)"),
    }


# The plan's additions (the art side's proposal; lib/data/ decides once the
# drawings are in, GEN-064). (place id, area) -> kinds.
LONG_ADD = {
    ("train", "Luggage Car"): ["trunk stack", "mail sacks"],
    ("train", "Dining Car"): ["bar counter"],
    ("snowtrain", "Luggage Car"): ["trunk stack", "mail sacks"],
    ("snowtrain", "Dining Car"): ["bar counter"],
    # The modern Engine (owner, 2026-12-04, problem 66): the console.
    ("train", "Engine"): ["control console"],
    ("snowtrain", "Engine"): ["control console"],
}


def setup(p):
    """Wire this round into the prompt writer `p` (write_sprite_prompts)."""
    for (place, area), names in LONG_ADD.items():
        p.LONG_ADD.setdefault(place, {}).setdefault(area, []).extend(names)
    p.LONG_OBJECTS.update(OBJECTS)
    p.LONG_OBJECTS.update(CONSOLE)
    p.LONG_PROPOSED.extend(OBJECTS)  # in no area of the packs yet: lib/data/ decides
    p.LONG_PROPOSED.extend(CONSOLE)
    p.LONG_SHEETS[LONG_SHEET] = long_sheet()
    p.LONG_SHEETS[AGAIN_SHEET] = again_sheet()
    p.LONG_SHEETS[CONSOLE_SHEET] = console_sheet()
    p.ruby.ONE_KINDS.extend(KINDS)  # the check of settings.dart lets them pass


# ---------------------------------------------------------------------------
# 7. The coarse drawings drawn again at the common detail (owner, 2026-12-04:
# "identify the ones that are lower resolution than the others ... regenerate
# some of them to look better in slightly higher resolution rather than
# regenerating everything. See for example the table"; and: "determine what
# would be the optimal resolution to display in each tile ... simply redraw the
# ones that deviate too much"). The audit is output/lowres_1204/list.md: every
# file traced to the sheet and cell that made it (output/lowres_1204/trace_cut.py)
# and its art pixel measured ON THE SHEET. The target: about 80 art pixels across
# a square (band 60 to 120); a square is 70 to 210 device pixels on the phones
# the game is for (27 to 61 dp, 6 x 6 to 12 x 12 grids, 360 and 411 dp wide,
# 2.6 to 3.5 device pixels per dp), about 110 on the middle grids, so an art
# pixel at 80 is 1.2 to 1.6 device pixels there: crisp, and every detail still
# shown. The trial at 34 a square lost detail (owner, 2026-12-04: "Don't apply").
# The coarse sheets below draw at 35 to 56: their pixels are about twice those
# of their first variants and neighbours (the table is 112, table_2 56).
# Each sheet here REPLACES exactly the files listed, nothing else. One-square
# sheets: cut like the second variants (cut_objects, 4 x 2 or 3 x 2), over the
# files in use, the old ones kept in output/old/ (tool/cut_sheets_round9.py,
# cut_fine). Owner, 2026-12-04: "All seven sheets".
# Long sheets: cut_long_sheet, `retry` + `replace` like objects_long_67.

FINE_OWNER = ("owner, 2026-12-04: \"identify the ones that are lower resolution than the "
              "others ... regenerate some of them to look better in slightly higher "
              "resolution\"")
FINE_TARGET = 80  # art pixels across one square (output/lowres_1204/list.md)


def ticked(sheets):
    """`a`, `b` and `c`."""
    names = [f"`{s}`" for s in sheets]
    return names[0] if len(names) == 1 else ", ".join(names[:-1]) + " and " + names[-1]


def fine_words(currents, models):
    """The sentence every redraw sheet carries: what to keep, what to change."""
    model = ticked(models)
    return (
        "THIS SHEET DRAWS AGAIN, AT FINER PIXELS, drawings that are ALREADY IN THE GAME "
        f"({FINE_OWNER}). Attach {ticked(currents)}, the "
        + ("sheet" if len(currents) == 1 else "sheets") + " they came on: keep EVERYTHING of "
        "each drawing there, the same object, the same shape and proportions, the same "
        "view, the same colours and the same details in the same places; change ONLY the "
        "size of the pixels. On that sheet the pixels are about TWICE as big as on the "
        "rest of the game's drawings, so beside them these look blocky and blurred. Draw "
        "them with pixels HALF that size: about " + str(FINE_TARGET) + " pixels across "
        "each square the object covers (a one-square drawing about 75 pixels wide, a "
        "lying two-square drawing about 160 pixels long), the same as on " + model
        + ", which show the size of pixel, the outline and the amount of detail wanted. "
        "Still crisp square pixel art with a dark outline and flat shading: NOT smoother, "
        "NOT painted, NOT blurred, NO anti-aliasing; finer pixels let the edges and the "
        "small details (wood grain, stitching, buttons, leaves) show, nothing more is "
        "added.")


# The one-square sheets: sheet -> (the sheet the drawings came on, the detail
# reference sheets, grid, [(name, folder, file) or None]). The looks are read
# from the prompts that drew them (variants.VARIANTS / BOOKSHELF, ruby.THINGS_2,
# CHRISTMAS_LOST_2) when the prompt is written, so the two cannot disagree.
FINE_ONE = {
    # Measured 45 to 62 a square; their first variants 76 to 112 (the table 112,
    # table_2 56: the owner's example). The bookshelf (both variants) is on it.
    "objects_variants_1_fine": (
        "objects_variants_1", ["objects_indoor", "objects_sit", "objects_outdoor"], (4, 2),
        [("bookshelf", "objects", "bookshelf"), ("bookshelf_2", "objects", "bookshelf_2"),
         ("chair", "objects", "chair_2"), ("table", "objects", "table_2"),
         ("shelf", "objects", "shelf_2"), ("stool", "objects", "stool_2"),
         ("armchair", "objects", "armchair_2"), ("desk", "objects", "desk_2")]),
    # 41 to 61; first variants 78 to 112 (the duck 89, duck_2 41).
    "objects_variants_7_fine": (
        "objects_variants_7", ["objects_outdoor", "objects_nature", "objects_sit"], (4, 2),
        [(n, "objects", n.replace(" ", "_") + "_2")
         for n in ("cow", "pig", "duck", "skeleton", "swim ring", "beach ball", "swing",
                   "umbrella")]),
    # 46 to 65; first variants 88 to 173. The rug_2 (120) and bench_2 (108) of the
    # same sheet are fine and are not asked.
    "objects_variants_6_fine": (
        "objects_variants_6", ["objects_sit", "objects_outdoor"], (3, 2),
        [(n, "objects", n + "_2") for n in ("seat", "log", "tent", "mat", "towel", "sunbed")]),
    # The finds of Detective mode drawn at 42 to 68 (the other finds 76 to 110),
    # and the lost toy drum of Christmas mode (44; the other lost things 72 to 88).
    # The ruby of things_2 is no longer in use (things_ruby) and is not asked.
    "things_2_fine": (
        "things_2", ["things_3", "things", "christmas_lost"], (4, 2),
        [("crown", "things", "crown"), ("pocket watch", "things", "pocket_watch"),
         ("painting", "things", "painting"), ("gold coin", "things", "gold_coin"),
         ("diamond ring", "things", "diamond_ring"), ("key", "things", "key"),
         ("piggy bank", "things", "piggy_bank"),
         ("lost_toy_drum", "christmas", "lost_toy_drum")]),
}


def fine_files(sheet):
    """[(folder, file stem)] in cell order, for the cutter."""
    return [(folder, stem) for _, folder, stem in FINE_ONE[sheet][3]]


def _fine_look(p, sheet, name):
    if sheet.startswith("things_2_fine"):  # and its second try (section 9)
        looks = dict(p.ruby.THINGS_2)
        looks.update(dict(p.CHRISTMAS_LOST_2))
        return looks[name]
    if name in p.variants.BOOKSHELF:
        return p.variants.BOOKSHELF[name]
    return p.variants.VARIANTS[name][1]


def fine_one_prompt(p, sheet):
    current, models, (cols, rows), cells = FINE_ONE[sheet]
    # A later try may ask fewer drawings (section 10): a drawing keeps the
    # number of its cell on the attached sheet, that of the first try.
    first = FINE_ONE[globals().get("FINE_AGAIN", {}).get(sheet, sheet)][3]
    at = {name: i for i, (name, _, _) in enumerate(first, 1)}
    looks = [f"{name.replace('_', ' ').upper()} (cell {at[name]} of `{current}`): "
             + _fine_look(p, sheet, name) for name, _, _ in cells]
    looks += [None] * (cols * rows - len(looks))
    model = ticked(models)
    return (
        p.head(f"{len(cells)} DRAWINGS DRAWN AGAIN AT FINER PIXELS")
        + "WHAT THESE ARE FOR\n\n"
        + fine_words([current], models) + "\n\n"
        "Each drawing fills ONE square of the map, as it does now; the player must read "
        "the SAME word for it as before. Nothing on the sheet is new.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Each is the drawing of the attached sheet named in brackets; the words only "
        "remind what it shows. Write NOTHING of them on the image.)\n\n"
        f"{p.cells_text(looks, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint, those of the attached sheet.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; no floor drawn "
        "round anything.\n"
        "- Laid beside the attached sheet, every drawing is the SAME drawing, with pixels "
        "about HALF as big; beside " + model + " the pixels are the same size.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


# The long sheets: (name, way) cells of the drawings measured coarse, cut OVER
# exactly them (and wide/<name>.png from h1, `replace`).
FINE_LONG = {
    # The train's facing seats and standing berths, 34 to 40 a square (the seats
    # lying h1 85; the lying berths of objects_long_65 158, the trunks and bar of
    # objects_long_66 110 to 200): the coarsest drawings of the game, in the
    # place shown most this week. All four seats, so that the two variants match.
    "objects_long_fine_1": (
        ["objects_long_64"], (3, 2), [("seat pair table", w) for w in ("h1", "v1", "h2", "v2")]
        + [("bunk berth", "v1"), ("bunk berth", "v2")]),
    # The lane rope (35, three squares) and the haystack (41 to 43).
    "objects_long_fine_2": (
        ["objects_long_50", "objects_long_46"], (4, 2),
        [("lane rope", w) for w in ("h1", "v1", "h2", "v2")]
        + [("haystack", w) for w in ("h1", "v1", "h2", "v2")]),
    # The air mattress (42 to 44) and the long bench (39 to 51; its standing
    # variant 1 came on objects_long_61, the other three on objects_long_52).
    "objects_long_fine_3": (
        ["objects_long_21", "objects_long_52", "objects_long_61"], (4, 2),
        [("air mattress", w) for w in ("h1", "v1", "h2", "v2")]
        + [("long bench", w) for w in ("h1", "v1", "h2", "v2")]),
}
# The detail wanted on the long sheets: a cat tree and a bathtub, 79 and 80 a
# square, the middle of the game's drawings.
FINE_LONG_MODELS = ["objects_long_60", "objects_long_22"]


def fine_long_sheet(sheet):
    currents, (cols, rows), cells = FINE_LONG[sheet]
    names = list(dict.fromkeys(name for name, _ in cells))
    reference = (fine_words(currents, FINE_LONG_MODELS) + " Only the drawings listed below are asked; "
                 "every other drawing of these objects is in the game and stays.")
    return dict(cols=cols, rows=rows, names=names, drawn=False, retry=True, replace=True,
                reference=reference, cells=list(cells))


FINE_SHEETS = [*FINE_ONE, *FINE_LONG]
SHEETS += FINE_SHEETS
FIRST_TEXT += (" Then the drawings measured COARSER than the rest, drawn again at the "
               "game's common detail (" + FINE_OWNER + "; output/lowres_1204/list.md): the "
               "second variants of the furniture, the animals and the beach things, the "
               "finds, the train's facing seats and standing berths, the lane rope, the "
               "haystack, the air mattress and the long bench.")


def _fine_note(sheet):
    if sheet in FINE_ONE:
        current, _, (cols, rows), cells = FINE_ONE[sheet]
        files = ", ".join(f"{folder}/{stem}.png" for _, folder, stem in cells)
        return current, cols, rows, files, [current, *FINE_ONE[sheet][1]]
    currents, (cols, rows), cells = FINE_LONG[sheet]
    files = ", ".join(f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in cells)
    return " and ".join(currents), cols, rows, files, [*currents, *FINE_LONG_MODELS]


_prompts_before_fine = prompts
_notes_before_fine = notes
_setup_before_fine = setup


def prompts(p):  # noqa: F811  (section 7 adds its one-square sheets)
    return {**_prompts_before_fine(p),
            **{sheet: fine_one_prompt(p, sheet) for sheet in FINE_ONE}}


def notes(p):  # noqa: F811
    out = _notes_before_fine(p)
    for sheet in FINE_SHEETS:
        current, cols, rows, files, attach = _fine_note(sheet)
        out[sheet] = (
            f"Drawn again at FINER pixels ({FINE_OWNER}): the drawings of {current} that "
            "are measured at about half the detail of the rest (output/lowres_1204/"
            f"list.md; the owner's example: objects/table.png 112 art pixels a square, "
            f"table_2.png 56). Same drawings, pixels half as big. Cut OVER {files}"
            + (" (and the base files from h1)" if sheet in FINE_LONG else "") + ".",
            p.sheet_size(cols, rows) + "; attach sprites/"
            + ", ".join(f"{a}.png" for a in attach))
    return out


def setup(p):  # noqa: F811
    _setup_before_fine(p)
    for sheet in FINE_LONG:
        p.LONG_SHEETS[sheet] = fine_long_sheet(sheet)


# ---------------------------------------------------------------------------
# 8. The crowded drawings drawn again SIMPLER (owner, 2026-12-04: "some of the
# objects e.g. counters with things on it are way too detailed, perhaps we can
# lessen the details, maybe we should regenerate some of those, as they are too
# crowded"). The audit is output/crowded_1204/list.md: every board drawing
# measured for clutter (output/crowded_1204/clutter.py) and LOOKED AT at 40
# pixels a square, the size of a square on a small phone with a big grid;
# these are the ones whose tops melt into speckle there. Same object, same
# colours, same shape; fewer and BIGGER things on it. A blocking object still
# says "blocked" by its top being taken up (docs/Art.md 12.3, 2026-12-01), but by
# two or three big things, not by a crowd of small ones.
# Each sheet REPLACES exactly the files it lists, the old ones kept in
# output/old/<folder>_<name>_before_simple.png (tool/cut_sheets_round9.py,
# cut_simple). The long sheets are NOT in LONG_SHEETS, so cut_sheets.main does
# not cut them before the old files are kept: cut_simple lends them to
# cut_long_sheet for the one cut, and prompts() lends them to long_sheet_prompt
# with their simpler looks for the one prompt.

from pathlib import Path  # noqa: E402

SIMPLE_OWNER = ("owner, 2026-12-04: \"some of the objects e.g. counters with things on it "
                "are way too detailed, perhaps we can lessen the details ... as they are too "
                "crowded\"")
SIMPLE_STYLE = ("the SAME object, the same colours and the same shape, but SIMPLER: big "
                "readable shapes, at most 2-3 objects on top (e.g. a till and one cake dome), "
                "no clutter of tiny items, readable at 40 pixels a square")
# The calm detail wanted (a bathtub and a cat tree, 80 and 79 art pixels a
# square, few big shapes; output/lowres_1204/list.md).
SIMPLE_MODELS = ["objects_long_22", "objects_long_60"]


def simple_words(currents, models):
    """The sentence every simpler sheet carries: what to keep, what to drop."""
    return (
        "THIS SHEET DRAWS AGAIN, SIMPLER, drawings that are ALREADY IN THE GAME ("
        + SIMPLE_OWNER + "). Attach " + ticked(currents) + ", the "
        + ("sheet" if len(currents) == 1 else "sheets") + " they came on, and draw each "
        "drawing named below as " + SIMPLE_STYLE + ". In the game a map square is often "
        "only 40 pixels wide, and at that size the many small things on the attached "
        "drawings (jars, cups, crumbs, loose papers, small tools, thin stands) melt into a "
        "speckled noise in which the object can no longer be named. Keep the object itself "
        "exactly: its kind, its outline and proportions, its view, its colours, its frame, "
        "legs and front. Of what stands on it or in it, keep ONLY the two or three things "
        "named below, and draw each of them BIG, with its own clear dark outline and a "
        "little bare surface round it. Pixel size: about " + str(FINE_TARGET) + " pixels "
        "across each square the object covers, the same as on " + ticked(models)
        + ", which also show the calm amount of detail wanted. Still crisp square pixel art "
        "with a dark outline and flat shading: NOT smoother, NOT painted, NO anti-aliasing.")


# The one-square sheet: (label, file stem, the sheet it came on, what to draw),
# or None for an empty cell. skeleton_2 came on objects_variants_7 and was
# drawn again on objects_variants_7_fine (2026-12-04): the newer one is named.
SIMPLE_ONE_SHEET = "objects_simple_1"
SIMPLE_ONE_GRID = (4, 3)
SIMPLE_ONE = [
    ("shelf", "shelf", "objects_shelf",
     "the honey-wood SHELF of three shelves; keep its frame. On it only THREE big things, "
     "one per shelf: a cardboard box, ONE big glass jar of jam, a folded cloth. No rows of "
     "small jars or tins"),
    ("luggage rack", "luggage_rack", "objects_train_1",
     "the train's black-and-brass LUGGAGE RACK of shelves; keep its frame. Only THREE "
     "big things: a round red hatbox on top, ONE big brown suitcase on the middle shelf, "
     "ONE plain parcel tied with string below. No stacks of small parcels"),
    ("luggage rack 2", "luggage_rack_2", "objects_train_1",
     "the train's dark-green LUGGAGE RACK; keep its frame. Only THREE big things: a "
     "striped hatbox on top, ONE big blue suitcase in the middle, ONE dark trunk below"),
    ("serving trolley", "serving_trolley", "objects_train_2",
     "the wooden SERVING TROLLEY on wheels; keep its frame, handle and wheels. On the top "
     "only a big silver teapot and ONE cup and saucer; on the lower shelf ONE stack of "
     "plates. No row of cups, no cake stand"),
    ("serving trolley 2", "serving_trolley_2", "objects_train_2",
     "the green-framed SERVING TROLLEY; keep its frame. On the top only a big copper "
     "coffee pot and ONE bowl of oranges; on the lower shelf ONE cup and saucer"),
    ("ball basket", "ball_basket", "objects_ball_basket",
     "the grey wire BALL BASKET on wheels; draw its wire as FEW THICK bars, a big open grid "
     "of about four by four openings, not a fine mesh, and in it only FOUR big round balls: "
     "an orange basketball, a black-and-white football, a red ball and a yellow ball"),
    ("ball basket 2", "ball_basket_2", "objects_ball_basket",
     "the blue wire BALL BASKET on wheels; the same big open grid of thick bars, and in "
     "it only THREE big balls: a brown rugby ball, a green ball and a cream volleyball"),
    ("skeleton", "skeleton", "objects_indoor",
     "the DINOSAUR SKELETON on its wooden stand; keep its pose and its stand. Draw it with "
     "FEW, THICK bones: a big skull, the spine as one thick curve, five or six thick ribs, "
     "four thick legs and the tail as one tapering row of a few big bones. No tiny "
     "vertebrae, no thin rods"),
    ("skeleton 2", "skeleton_2", "objects_variants_7_fine",
     "the long-necked DINOSAUR SKELETON on its wooden stand; keep its pose and stand. FEW, "
     "THICK bones, as for the skeleton beside it: a big skull, the neck and spine as one "
     "thick curve, five or six thick ribs, four thick legs, a short tail of a few big bones"),
    ("drum kit", "drum_kit", "places_objects_2",
     "the red DRUM KIT; keep its colours. Only THREE things: the big bass drum in front with "
     "its pale skin, ONE tom-tom on top of it and ONE cymbal on ONE thick stand. No tangle "
     "of thin stands, no small extra drums"),
    ("stall", "stall", "objects_stall",
     "the MARKET STALL with its red-and-cream striped awning; keep the awning and the "
     "wooden counter. On the counter only THREE big crates side by side (oranges, red "
     "apples, green cabbages), each a crate with a few BIG round fruits; nothing on the "
     "ground in front"),
    None,
]


def simple_one_cells(p):
    """[(label, stem, sheet it came on, look)] in cell order, the newer sheet named
    when it has arrived."""
    out = []
    for cell in SIMPLE_ONE:
        if cell is None:
            out.append(None)
            continue
        label, stem, came, look = cell
        if came.endswith("_fine") and not (p.ROOT / "sprites" / f"{came}.png").exists():
            came = came[:-len("_fine")]
        out.append((label, stem, came, look))
    return out


def simple_files():
    """[stem or None] in cell order, for the cutter (all in objects/)."""
    return [None if cell is None else cell[1] for cell in SIMPLE_ONE]


def simple_one_prompt(p):
    cols, rows = SIMPLE_ONE_GRID
    cells = simple_one_cells(p)
    came = list(dict.fromkeys(c[2] for c in cells if c))
    looks = [None if c is None else f"{c[0].upper()} (the drawing on `{c[2]}`): {c[3]}"
             for c in cells]
    n = len([c for c in cells if c])
    return (
        p.head(f"{n} DRAWINGS DRAWN AGAIN, SIMPLER")
        + "WHAT THESE ARE FOR\n\n"
        + simple_words(came, SIMPLE_MODELS) + "\n\n"
        "Each drawing fills ONE square of the map, as it does now; the player must read "
        "the SAME word for it as before. Nothing on the sheet is new. " + NO_FIND + ".\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        "(Each is the drawing of the attached sheet named in brackets, made simpler as "
        "said. Write NOTHING of these words on the image.)\n\n"
        f"{p.cells_text(looks, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line.\n"
        "- All drawings share one scale and one viewpoint, those of the attached sheets.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; the last cell "
        "empty; no floor drawn round anything.\n"
        "- Laid beside the attached sheets, every drawing is the SAME object in the same "
        "colours, with only two or three BIG things on or in it.\n"
        "- Shrunk to 40 pixels wide, each can still be named at a glance.\n"
        "- No pure white inside anything (use cream); dark outlines everywhere; no text.\n")


# The long sheets: sheet -> (the sheets the drawings came on, grid, cells).
CORNER = ("ne", "nw", "se", "sw")
SIMPLE_LONG = {
    # The shop counter with its till and cakes, the banquet table laid end to end,
    # the kitchen worktop.
    "objects_long_simple_1": (
        ["places_wide", "objects_long_3", "objects_long_42"], (4, 3),
        [(n, w) for n in ("counter", "long table", "kitchen worktop")
         for w in ("h1", "v1", "h2", "v2")]),
    # The toy workshop's work table and paint drying rack, the garage tool bench.
    "objects_long_simple_2": (
        ["objects_long_47", "objects_long_51", "objects_long_46"], (4, 3),
        [(n, w) for n in ("work table", "drying rack", "tool bench")
         for w in ("h1", "v1", "h2", "v2")]),
    # The L-shaped kitchen counter, all eight corner pieces.
    "objects_long_simple_3": (
        ["places_wide", "objects_long_7"], (4, 2),
        [("corner counter", f"{w}{v}") for v in (1, 2) for w in CORNER]),
    # The L-shaped office desk, all eight corner pieces.
    "objects_long_simple_4": (
        ["objects_long_13"], (4, 2),
        [("corner desk", f"{w}{v}") for v in (1, 2) for w in CORNER]),
}

# The simpler looks, lent to LONG_OBJECTS for the prompt only: (description,
# variant 1, variant 2). Shape and "can be on it" are the object's own.
SIMPLE_LOOKS = {
    "counter": (
        "a shop or kitchen COUNTER seen from the front and above: a wooden cabinet with a "
        "stone top, and on the top only TWO BIG things, one over each square, each with "
        "bare top round it",
        "a grey stone top on dark wood, with a big brass TILL at one end and ONE big bread "
        "board with a loaf at the other",
        "a pale wooden top on a dark-blue cabinet, with ONE big glass CAKE DOME over a cake "
        "at one end and ONE coffee machine at the other"),
    "long table": (
        "a LONG DINING TABLE seen from the front and above, laid for a meal SIMPLY: one row "
        "of a few BIG plates along each long side and ONE big dish in the middle of each "
        "square; no cutlery, no glasses, no small bowls",
        "dark brown wood, cream plates, one roast on a big platter and one big bowl of fruit",
        "a pale-green tablecloth, cream plates, one big soup tureen and one cake on a stand"),
    "kitchen worktop": (
        "a plain KITCHEN WORKTOP of a home kitchen or a ship's galley, seen FROM THE FRONT "
        "AND ABOVE: a long, solid run of kitchen cupboards twice as long as it is deep, a "
        "flat worktop with a narrow upstand along its back edge and a front face of "
        "cupboard doors and drawers below, built like the CORNER COUNTER of the game. On "
        "its top only THREE BIG things: a HOB of two black cooking rings at one end, a big "
        "KETTLE, and a wooden CHOPPING BOARD with ONE big vegetable on it. No knife, no pot "
        "of spoons, no scattered vegetables. It is a place to COOK: NO till, NO cake, NO "
        "coffee machine, NO sink",
        "a grey stone top on dark wood; the hob at the FIRST end (left when lying, top when "
        "standing), a black kettle beside it, the board with a leek at the other end",
        "a cream top on a dark-red cabinet; the hob at the SECOND end (right when lying, "
        "bottom when standing) with a copper pan on one ring, a silver kettle, the board "
        "with a carrot at the other end"),
    "work table": (
        "a long plain WORK TABLE of a toy workshop seen FROM THE FRONT AND ABOVE: a heavy "
        "wooden table twice as long as it is deep on four square legs, and on its top only "
        "THREE BIG things spaced along it: ONE half-made wooden toy boat, ONE mallet and ONE "
        "pot of brushes. No wood shavings, no small scattered parts. NO food, NO plates: it "
        "is NOT the long table of a dining room",
        "honey wood",
        "dark wood with a green felt strip along it"),
    "drying rack": (
        "a PAINT DRYING RACK seen FROM THE FRONT AND ABOVE: a wooden frame of THREE slatted "
        "shelves twice as long as it is deep, on each shelf only THREE or FOUR BIG freshly "
        "painted wooden toys of one kind with clear space between them (a row of big ducks, "
        "a row of big cars, a row of big spinning tops). No rows of tiny toys, no drips. NOT "
        "a bookcase (no books), NOT a shelf of jars",
        "honey wood, the toys in red, blue and yellow",
        "pale grey-painted wood, the toys in green, pink and cream"),
    "tool bench": (
        "a long TOOL BENCH of a garage seen FROM THE FRONT AND ABOVE: a heavy wooden "
        "workbench twice as long as it is deep with a vice at one end; on its top only a "
        "big TOOLBOX and ONE hammer, and along its back edge a low pegboard with THREE big "
        "hanging tools (a saw, a spanner, a hammer). No tins of screws, no rope, no small "
        "scattered tools. NO food. NOT the toy workbench of Christmas",
        "honey wood with a red toolbox and a green pegboard",
        "dark stained wood with a blue metal toolbox and a grey pegboard"),
    "corner counter": (
        "an L-shaped CORNER COUNTER seen from above: a stone top with a SINK in the corner "
        "square, and on each arm only ONE or TWO BIG kitchen things (a big pan on one arm, a "
        "chopping board with a loaf on the other). No rows of jars, no small pots",
        "a grey stone top on dark wood",
        "a cream top on a red cabinet, with two cooker rings in the corner square instead of "
        "the sink"),
    "corner desk": (
        "an L-shaped CORNER DESK seen from the front and above, with a front face of drawers "
        "and panels below its top; on its arms only THREE BIG things: a screen with a "
        "keyboard, a desk lamp and ONE neat stack of books. No loose sheets of paper, no "
        "pens, no small things",
        "oak wood",
        "a cream-white desk with a green lamp"),
}


def simple_long_sheet(sheet):
    currents, (cols, rows), cells = SIMPLE_LONG[sheet]
    names = list(dict.fromkeys(name for name, _ in cells))
    reference = (simple_words(currents, SIMPLE_MODELS) + " Every square of an object "
                 "still carries one of the big things kept, so that it still reads as full "
                 "and blocking; but full of FEW BIG things, not many small ones. Only the "
                 "drawings listed below are asked; every other object is in the game and "
                 "stays.")
    # "even": the long straight edges of counters and racks must not pass for
    # grid lines (the kitchen worktop's did, 2026-12-02).
    return dict(cols=cols, rows=rows, names=names, drawn=False, retry=True, replace=True,
                even=True, reference=reference, cells=list(cells))


class lent_long:
    """`with lent_long(p, sheet):` the sheet is in p.LONG_SHEETS and its
    objects have their simpler looks, for one prompt or one cut; both are put
    back after."""

    def __init__(self, p, sheet, looks=True):
        self.p, self.sheet, self.looks = p, sheet, looks

    def __enter__(self):
        self.saved = {n: self.p.LONG_OBJECTS[n] for n in SIMPLE_LOOKS}
        self.p.LONG_SHEETS[self.sheet] = simple_long_sheet(self.sheet)
        if self.looks:
            for name, (look, one, two) in SIMPLE_LOOKS.items():
                shape, sit, third = self.saved[name][:3]
                self.p.LONG_OBJECTS[name] = (shape, sit, third, look, one, two)
        return self

    def __exit__(self, *_):
        self.p.LONG_SHEETS.pop(self.sheet, None)
        self.p.LONG_OBJECTS.update(self.saved)


SIMPLE_SHEETS = [SIMPLE_ONE_SHEET, *SIMPLE_LONG]
SHEETS += SIMPLE_SHEETS
_SIMPLE_TEXT = ("the drawings too CROWDED to read at phone size, drawn again simpler, "
                "with two or three big things on them instead of many small ones ("
               + SIMPLE_OWNER + "; output/crowded_1204/list.md): the shelf, the train's "
               "luggage racks and serving trolleys, the ball baskets, the dinosaur "
               "skeletons, the drum kit and the market stall; the shop counter, the long "
               "dining table and the kitchen worktop; the work table, the paint drying rack "
               "and the tool bench; the corner counter; the corner desk.")
# The owner line of all_art_prompts.txt says what is outstanding: once every
# earlier sheet of this round has arrived (input/new20, 2026-12-04), only these.
_SPRITES = Path(__file__).resolve().parents[1] / "sprites"
if all((_SPRITES / f"{s}.png").exists() for s in SHEETS if s not in SIMPLE_SHEETS):
    FIRST_TEXT = _SIMPLE_TEXT[0].upper() + _SIMPLE_TEXT[1:]
else:
    FIRST_TEXT += " Then " + _SIMPLE_TEXT

_prompts_before_simple = prompts
_notes_before_simple = notes


def prompts(p):  # noqa: F811  (section 8 adds its simpler sheets)
    out = dict(_prompts_before_simple(p))
    out[SIMPLE_ONE_SHEET] = simple_one_prompt(p)
    for sheet in SIMPLE_LONG:
        with lent_long(p, sheet):
            out[sheet] = p.long_sheet_prompt(sheet)
    return out


def notes(p):  # noqa: F811
    out = _notes_before_simple(p)
    cols, rows = SIMPLE_ONE_GRID
    cells = simple_one_cells(p)
    came = list(dict.fromkeys(c[2] for c in cells if c))
    out[SIMPLE_ONE_SHEET] = (
        f"Drawn again SIMPLER ({SIMPLE_OWNER}): one-square drawings whose many small things "
        "melt into speckle at 40 pixels a square (output/crowded_1204/list.md). Same objects, "
        "same colours, two or three big things each. Cut OVER "
        + ", ".join(f"objects/{c[1]}.png" for c in cells if c) + ".",
        p.sheet_size(cols, rows) + "; attach sprites/"
        + ", ".join(f"{a}.png" for a in [*came, *SIMPLE_MODELS]))
    for sheet, (currents, (cols, rows), cells) in SIMPLE_LONG.items():
        files = ", ".join(f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in cells)
        out[sheet] = (
            f"Drawn again SIMPLER ({SIMPLE_OWNER}): the drawings of " + " and ".join(currents)
            + " whose tops are covered with small things that melt into speckle at 40 "
            "pixels a square (output/crowded_1204/list.md). Same objects, same colours, two "
            f"or three big things on each. Cut OVER {files} (and the base file from the "
            "first drawing).",
            p.sheet_size(cols, rows) + "; attach sprites/"
            + ", ".join(f"{a}.png" for a in [*currents, *SIMPLE_MODELS]))
    return out


# ---------------------------------------------------------------------------
# 9. input/new20 (2026-12-04, docs/Art.md 12.39): how its sheets are cut, what
# was refused, and the refused drawings asked again.
#
# Cutting. The default line finder failed on four sheets: the cells of
# objects_long_67, _68 and objects_long_fine_1 are equal, but the trunks'
# lids, the consoles' edges and the seat backs line up and passed for grid
# lines (`even`: lines only near an even split); objects_long_fine_3 came with
# unequal columns and its bench rails passed for lines (`share` 0.9).
NEW20_EVEN = ["objects_long_67", "objects_long_68", "objects_long_fine_1"]
NEW20_SHARE = {"objects_long_fine_3": 0.9}

# Refused one-square sheets: cut_fine (tool/cut_sheets_round9.py) skips them,
# the files in use stay. Measured on the sheet (output/lowres_1204/blocks.py).
FINE_REFUSED = {
    "objects_variants_7_fine": "came back at the SAME pixel as the drawings it was to "
                               "replace (40 to 59 art pixels a square, against 41 to 61)",
    "things_2_fine": "came back at the SAME pixel as the drawings it was to replace (46 to "
                     "57 art pixels a square, against 42 to 68), and the painting turned "
                     "upright and the key diagonal",
}
# Refused cells of the long sheets (cut_long_sheet reads variants.NOT_CUT).
LONG_REFUSED = {
    **{("objects_long_fine_3", "air mattress", w): (
        "came back COARSER (33 to 39 art pixels a square, against 42 to 44) and lost its "
        "ridges: a flat cushion, not an inflatable mattress") for w in ("h1", "v1", "h2", "v2")},
    ("objects_long_fine_1", "seat pair table", "v2"): (
        "drawn LYING (left to right, 1.3 times as wide as tall) in the cell of the STANDING "
        "drawing"),
    **{("objects_long_fine_1", "bunk berth", w): (
        "drawn as a bunk bed seen from the SIDE, lying, 1.2 times as tall as wide, not the "
        "berth seen from above running top to bottom") for w in ("v1", "v2")},
}

# The second tries. What went wrong is said first, in capitals where it
# matters: the image tool copied the PIXEL SIZE of the attached sheet along
# with its drawings, so the attached sheet is now named only for the object
# and the finer models are attached FIRST and named as the pixel to copy.
RETRY_WORDS = (
    "THIS IS A SECOND TRY. The first try (input/new20, 2026-12-04) was REFUSED: {why}. The "
    "image tool copied the PIXEL SIZE of the attached old sheet together with its drawings. "
    "This time: take ONLY the object (shape, colours, details) from {current}; take the SIZE "
    "OF THE PIXELS from {models}, which are attached FIRST. The pixels must be FINER than on "
    "{current}: HALF their size, about 75 art pixels across a one-square drawing and about "
    "160 along a two-square one, an outline ONE such pixel thick. If a drawing looks as "
    "blocky as on {current}, it is WRONG; draw it again with smaller pixels before "
    "finishing.")

FINE_AGAIN = {"objects_variants_7_fine_2": "objects_variants_7_fine",
              "things_2_fine_2": "things_2_fine"}
for _new, _old in FINE_AGAIN.items():
    FINE_ONE[_new] = FINE_ONE[_old]

LONG_AGAIN_SHEET = "objects_long_fine_4"
FINE_LONG[LONG_AGAIN_SHEET] = (
    ["objects_long_21", "objects_long_64"], (4, 2),
    [("air mattress", w) for w in ("h1", "v1", "h2", "v2")]
    + [("seat pair table", "v2"), ("bunk berth", "v1"), ("bunk berth", "v2")])
LONG_AGAIN_EXTRA = (
    " The STANDING drawings (cells 2, 4, 5, 6 and 7) run TOP TO BOTTOM over two squares, "
    "TWICE as TALL as wide, seen FROM ABOVE like the standing drawings of `objects_long_64`: "
    "on the first try the red seats were drawn lying and the bunk berths as a bunk bed seen "
    "from the SIDE. A standing BUNK BERTH is the berth's mattress top seen from above, the "
    "pillow at the TOP end, the blanket over the lower half, the carriage wall along the LEFT "
    "edge, the short brass ladder at the bottom; NOT a side view with two beds one above the "
    "other. The standing RED SEATS: one seat at the top and one at the bottom facing each "
    "other, the little table across the middle, the window along the LEFT edge. The AIR "
    "MATTRESS keeps its long puffed RIDGES and raised pillow end of `objects_long_21`; NOT a "
    "flat cushion or a sofa seat.")

RETRY_SHEETS = [*FINE_AGAIN, LONG_AGAIN_SHEET]
SHEETS += RETRY_SHEETS
# (The owner line lists them itself: notes with a "Second try" are "asked again".)


def _retry_why(sheet):
    if sheet in FINE_AGAIN:
        return FINE_REFUSED[FINE_AGAIN[sheet]]
    return ("the air mattress " + LONG_REFUSED[("objects_long_fine_3", "air mattress", "h1")]
            + "; the red facing seats standing were "
            + LONG_REFUSED[("objects_long_fine_1", "seat pair table", "v2")]
            + "; the bunk berths standing were "
            + LONG_REFUSED[("objects_long_fine_1", "bunk berth", "v1")])


def _retry_text(sheet):
    if sheet in FINE_AGAIN:
        current, models = FINE_ONE[sheet][0], FINE_ONE[sheet][1]
        current = f"`{current}`"
    else:
        current = ticked(FINE_LONG[sheet][0])
        models = FINE_LONG_MODELS
    return RETRY_WORDS.format(why=_retry_why(sheet), current=current, models=ticked(models))


_prompts_before_retry = prompts
_notes_before_retry = notes
_setup_before_retry = setup


def prompts(p):  # noqa: F811  (section 9: the second tries of the one-square sheets)
    out = dict(_prompts_before_retry(p))
    for sheet in FINE_AGAIN:
        out[sheet] = out[sheet].replace(
            "WHAT THESE ARE FOR\n\n", "WHAT THESE ARE FOR\n\n" + _retry_text(sheet) + "\n\n", 1)
    return out


def notes(p):  # noqa: F811
    out = _notes_before_retry(p)
    for sheet in RETRY_SHEETS:
        first = FINE_AGAIN.get(sheet, "objects_long_fine_1 and objects_long_fine_3")
        if sheet in FINE_AGAIN:
            current, _, (cols, rows), cells = FINE_ONE[sheet]
            files = ", ".join(f"{folder}/{stem}.png" for _, folder, stem in cells)
            attach = [*FINE_ONE[sheet][1], current]
        else:
            currents, (cols, rows), cells = FINE_LONG[sheet]
            files = ", ".join(f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in cells)
            attach = [*FINE_LONG_MODELS, *currents]
        out[sheet] = (
            f"SECOND TRY of {first} ({FINE_OWNER}), refused on 2026-12-04 (input/new20). "
            f"Same drawings, pixels half as big. Cut OVER {files}.",
            p.sheet_size(cols, rows) + "; attach FIRST sprites/"
            + ", ".join(f"{a}.png" for a in attach),
            _retry_why(sheet) + ".")
    return out


def setup(p):  # noqa: F811
    _setup_before_retry(p)
    for sheet in NEW20_EVEN:
        p.LONG_SHEETS[sheet]["even"] = True
    for sheet, share in NEW20_SHARE.items():
        p.LONG_SHEETS[sheet]["share"] = share
    p.variants.NOT_CUT.update(LONG_REFUSED)
    spec = fine_long_sheet(LONG_AGAIN_SHEET)
    spec["reference"] = _retry_text(LONG_AGAIN_SHEET) + " " + spec["reference"] + LONG_AGAIN_EXTRA
    p.LONG_SHEETS[LONG_AGAIN_SHEET] = spec


# ---------------------------------------------------------------------------
# 10. input/new21 (2026-12-04, docs/Art.md 12.40): seven images for the eight
# prompts of all_art_prompts.txt (objects_long_simple_4, the corner desk, did
# not come). Each was matched to its prompt by looking at it, cut into a
# scratch folder, measured and looked at beside the drawing in use at 40
# pixels a square (output/new21_check/).
#
# Cutting. objects_long_simple_1 and _2 came with unequal columns (the lying
# drawings in wide cells, the standing ones in narrow), and the upstands of
# the standing worktops and benches pass for lines under an even split:
# `by_row` with the line share at 0.9 (cut_sheets.cells_by_row: only a line
# that runs the whole height of its row). objects_long_fine_4 came with row 1
# split unequally and row 2 evenly: `by_row`.
NEW21_BY_ROW = {"objects_long_simple_1": 0.9, "objects_long_simple_2": 0.9,
                "objects_long_fine_4": 0.5}

_simple_long_sheet_before_new21 = simple_long_sheet


def simple_long_sheet(sheet):  # noqa: F811  (lent_long calls it by name)
    spec = _simple_long_sheet_before_new21(sheet)
    if sheet in NEW21_BY_ROW:
        spec.update(even=False, by_row=True, share=NEW21_BY_ROW[sheet])
    return spec


# Refused whole, NOT in sprites/ (kept in output/new21_check/held/): asked
# again under the same name, the "Second try" line saying both refusals.
NEW21_REFUSED = {
    "objects_variants_7_fine_2": "came back AGAIN at the same pixel as the drawings it was "
                                 "to replace (45 to 61 art pixels a square, against 41 to "
                                 "61)",
    "things_2_fine_2": "came back AGAIN at the same pixel as the drawings it was to replace "
                       "(47 to 61 art pixels a square, against 42 to 68), and its grid had "
                       "no line between the two rows and no frame, so it cannot be cut",
}
# skeleton_2 is no longer asked at finer pixels: the simpler long-necked
# skeleton of objects_simple_1 (126 art pixels a square) replaced it.
FINE_ONE["objects_variants_7_fine_2"] = (
    *FINE_ONE["objects_variants_7_fine"][:3],
    [c for c in FINE_ONE["objects_variants_7_fine"][3] if c[0] != "skeleton"])

# Refused cells of the sheets taken (cut_long_sheet reads variants.NOT_CUT).
NEW21_LONG_REFUSED = {
    **{("objects_long_simple_3", "corner counter", f"{w}2"): (
        "variant 2 does not keep its cooker rings in the corner square (the first drawing "
        "has none at all, two pans instead; the second has two more rings on an arm), and "
        "the fourth has its TOP left quarter empty, not the bottom left") for w in CORNER},
    ("objects_long_fine_4", "seat pair table", "v2"): (
        "its window wall runs from the top grid line to the bottom one, touching both, and "
        "passed for a grid line: the cut lost the window"),
    **{("objects_long_fine_4", "bunk berth", w): (
        "drawn AGAIN as a bunk bed seen from the SIDE, two beds one above the other with a "
        "ladder, 1.2 times as tall as wide, touching the grid lines; not the berth's "
        "mattress top seen from above running top to bottom") for w in ("v1", "v2")},
}

# The refused cells asked again, each on a sheet of its own.
SIMPLE_AGAIN_SHEET = "objects_long_simple_3_2"
SIMPLE_LONG[SIMPLE_AGAIN_SHEET] = (
    ["places_wide", "objects_long_7", "objects_long_simple_3"], (2, 2),
    [("corner counter", f"{w}2") for w in CORNER])
SIMPLE_AGAIN_WORDS = (
    "THIS IS A SECOND TRY of variant 2 only. On the first try (input/new21, 2026-12-04) "
    "variant 1 came out right and is in the game (attach `objects_long_simple_3`: its top "
    "row is the model of the shape, the view and the few big things), but variant 2 was "
    "REFUSED: {why}. This time, in ALL FOUR drawings: the TWO black cooker rings sit in "
    "the CORNER SQUARE, the one where the two arms meet, and nowhere else; ONE big pan on one "
    "arm and ONE chopping board with a loaf on the other; and the empty quarter is exactly "
    "where the list below says.")

LONG_THIRD_SHEET = "objects_long_fine_5"
FINE_LONG[LONG_THIRD_SHEET] = (
    ["objects_long_64"], (2, 2),
    [("seat pair table", "v2"), ("bunk berth", "v1"), ("bunk berth", "v2")])
LONG_THIRD_WORDS = (
    "THIS IS A THIRD TRY. The air mattresses of the second try (input/new21, 2026-12-04) are "
    "in the game; these three were REFUSED: the red facing seats standing because {seat}; "
    "the bunk berths standing because they were {berth}. That was the SECOND time the berth "
    "came back as a bunk bed seen from the side. THE STANDING BUNK BERTH IS SEEN FROM "
    "STRAIGHT ABOVE, like a single bed on a floor plan: a long narrow cream mattress running "
    "from the top of the cell to the bottom, the pillow at the TOP end, the blanket over its "
    "lower half, a strip of carriage wall along its LEFT side and a short brass ladder lying "
    "flat at its bottom end. ONE mattress, not two; NO second bed below it; NO posts or "
    "frame standing up; nothing seen from the side. Leave white round every drawing: "
    "NOTHING touches a grid line, the carriage wall and the window included. The standing "
    "RED SEATS as before: one seat at the top and one at the bottom facing each other, the "
    "little table across the middle, the window along the LEFT edge INSIDE the cell.")
# The berth's own look says "two narrow fold-down berths one above the other"
# (right for the lying drawings, which show the lower berth's front face); for
# a sheet of STANDING drawings only, it is lent this look, so that the prompt
# does not say both. The sheet is therefore not in LONG_SHEETS (as the simpler
# sheets of section 8): lent for its one prompt here and its one cut in
# tool/cut_sheets_round9.py (cut_third).
BERTH_STANDING = (
    "a BUNK BERTH of a sleeper carriage, here only STANDING (running top to bottom) and so "
    "seen FROM STRAIGHT ABOVE: only the upper berth shows, ONE long narrow mattress from the "
    "top of the drawing to the bottom with a small pillow at the TOP end and a folded "
    "blanket over its lower half, a little brass rail along its RIGHT edge, a strip of "
    "carriage wall along its LEFT edge and a short brass ladder lying flat at the bottom "
    "end; the mattress top LIGHT, flat and empty in each square. NOT a bunk bed seen from "
    "the side, NOT two beds one above the other, NOT the single bed of the game (a wooden "
    "bedstead with a quilt), " + NO_TRAIN)


class lent_third:
    """`with lent_third(p):` objects_long_fine_5 is in p.LONG_SHEETS and the
    bunk berth has its standing look, for one prompt or one cut."""

    def __init__(self, p):
        self.p = p

    def __enter__(self):
        self.saved = self.p.LONG_OBJECTS["bunk berth"]
        shape, sit, third, _, one, two = self.saved
        self.p.LONG_OBJECTS["bunk berth"] = (shape, sit, third, BERTH_STANDING, one, two)
        spec = fine_long_sheet(LONG_THIRD_SHEET)
        spec["reference"] = (LONG_THIRD_WORDS.format(
            seat=NEW21_LONG_REFUSED[("objects_long_fine_4", "seat pair table", "v2")],
            berth=NEW21_LONG_REFUSED[("objects_long_fine_4", "bunk berth", "v1")])
            + " " + spec["reference"])
        # input/new23: the window wall of the red seats, a long dark line from the
        # top of its cell nearly to the bottom, passed for a grid line and the cut
        # lost it: lines only near an even split (the cells are equal).
        spec["even"] = True
        self.p.LONG_SHEETS[LONG_THIRD_SHEET] = spec
        return self

    def __exit__(self, *_):
        self.p.LONG_SHEETS.pop(LONG_THIRD_SHEET, None)
        self.p.LONG_OBJECTS["bunk berth"] = self.saved

NEW21_SHEETS = [SIMPLE_AGAIN_SHEET, LONG_THIRD_SHEET]
SHEETS += NEW21_SHEETS

# What the owner line calls "the drawings too crowded": only what is still owed.
_SIMPLE_WHAT = {
    SIMPLE_ONE_SHEET: "the shelf, the train's luggage racks and serving trolleys, the ball "
                      "baskets, the dinosaur skeletons, the drum kit and the market stall",
    "objects_long_simple_1": "the shop counter, the long dining table and the kitchen worktop",
    "objects_long_simple_2": "the work table, the paint drying rack and the tool bench",
    "objects_long_simple_3": "the corner counter",
    "objects_long_simple_4": "the corner desk",
}
_owed = [s for s in _SIMPLE_WHAT if not (_SPRITES / f"{s}.png").exists()]
if _owed and FIRST_TEXT.startswith("The drawings too CROWDED"):
    FIRST_TEXT = (
        "The drawing" + ("s" if len(_owed) > 1 else "") + " too CROWDED to read at phone "
        "size, drawn again simpler, with two or three big things on " + ("them" if len(_owed)
        > 1 else "it") + " instead of many small ones (" + SIMPLE_OWNER
        + "; output/crowded_1204/list.md): "
        + "; ".join(_SIMPLE_WHAT[s] for s in _owed) + ".")


def _new21_why(sheet):
    if sheet == SIMPLE_AGAIN_SHEET:
        return NEW21_LONG_REFUSED[("objects_long_simple_3", "corner counter", "ne2")]
    return ("the red facing seats standing: "
            + NEW21_LONG_REFUSED[("objects_long_fine_4", "seat pair table", "v2")]
            + "; the bunk berths standing were "
            + NEW21_LONG_REFUSED[("objects_long_fine_4", "bunk berth", "v1")])


def _third_text(sheet):
    old = FINE_AGAIN[sheet]
    return (
        "THIS IS A THIRD TRY. BOTH earlier tries were REFUSED: the first (input/new20) "
        + FINE_REFUSED[old] + "; the second (input/new21) " + NEW21_REFUSED[sheet] + ". "
        "Twice the image tool copied the PIXEL SIZE of the attached old sheet. This time: "
        "take ONLY the object (shape, colours, details) from `" + FINE_ONE[sheet][0] + "`; "
        "take the SIZE OF THE PIXELS from " + ticked(FINE_ONE[sheet][1]) + ", which are "
        "attached FIRST. Count it: a one-square drawing is about 75 art pixels wide, so a "
        "drawing about 600 image pixels wide is drawn with blocks of about 8 image pixels, "
        "NOT 10 to 12 as on the earlier tries; the outline is ONE such block thick. Draw "
        "the grid exactly as asked: a closed box round EVERY cell, a line between the rows "
        "too.")


_prompts_before_new21 = prompts
_notes_before_new21 = notes
_setup_before_new21 = setup


def prompts(p):  # noqa: F811  (section 10: the third tries and the refused cells)
    out = dict(_prompts_before_new21(p))
    for sheet in NEW21_REFUSED:
        out[sheet] = out[sheet].replace(_retry_text(sheet), _third_text(sheet), 1)
    out[SIMPLE_AGAIN_SHEET] = out[SIMPLE_AGAIN_SHEET].replace(
        "WHAT THESE ARE FOR\n\n", "WHAT THESE ARE FOR\n\n" + SIMPLE_AGAIN_WORDS.format(
            why=_new21_why(SIMPLE_AGAIN_SHEET)) + "\n\n", 1)
    with lent_third(p):
        out[LONG_THIRD_SHEET] = p.long_sheet_prompt(LONG_THIRD_SHEET)
    return out


def notes(p):  # noqa: F811
    out = _notes_before_new21(p)
    for sheet, why in NEW21_REFUSED.items():
        first, how, before = out[sheet]
        out[sheet] = (first.replace("SECOND TRY", "THIRD TRY").replace(
            "refused on 2026-12-04 (input/new20)", "refused twice on 2026-12-04 (input/new20 "
            "and input/new21)"), how,
            f"first try (input/new20): {before.rstrip('.')}; second try (input/new21): {why}.")
    for sheet in NEW21_SHEETS:
        cols, rows = (SIMPLE_LONG[sheet][1] if sheet == SIMPLE_AGAIN_SHEET
                      else FINE_LONG[sheet][1])
        cells = (SIMPLE_LONG[sheet][2] if sheet == SIMPLE_AGAIN_SHEET
                 else FINE_LONG[sheet][2])
        files = ", ".join(f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in cells)
        attach = (SIMPLE_LONG[sheet][0][2:] + SIMPLE_LONG[sheet][0][:2] + SIMPLE_MODELS
                  if sheet == SIMPLE_AGAIN_SHEET else [*FINE_LONG_MODELS, *FINE_LONG[sheet][0]])
        first = ("objects_long_simple_3, variant 2" if sheet == SIMPLE_AGAIN_SHEET
                 else "objects_long_fine_4, the standing seats and berths")
        out[sheet] = (
            f"ASKED AGAIN: the refused drawings of {first} (input/new21, 2026-12-04). "
            f"Cut OVER {files}.",
            p.sheet_size(cols, rows) + "; attach FIRST sprites/"
            + ", ".join(f"{a}.png" for a in attach),
            _new21_why(sheet) + ".")
    return out


def setup(p):  # noqa: F811
    _setup_before_new21(p)
    p.variants.NOT_CUT.update(NEW21_LONG_REFUSED)
    p.LONG_SHEETS[LONG_AGAIN_SHEET].update(by_row=True, share=NEW21_BY_ROW[LONG_AGAIN_SHEET])
    # Section 7's setup put every FINE_LONG sheet in LONG_SHEETS; this one is
    # lent instead (lent_third).
    p.LONG_SHEETS.pop(LONG_THIRD_SHEET, None)


# ---------------------------------------------------------------------------
# 11. The X button's icon and a top for every place (owner, 2026-12-04;
# docs/Art.md 12.41): the prompts are in tool/sprite_prompts_round10.py (this
# file nears its cap); here they join the list, after the sheets above.
import sprite_prompts_round10 as round10  # noqa: E402

SHEETS += round10.SHEETS
FIRST_TEXT += " " + round10.FIRST_TEXT
_prompts_before_round10 = prompts
_notes_before_round10 = notes


def prompts(p):  # noqa: F811  (section 11)
    return {**_prompts_before_round10(p), **round10.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round10(p), **round10.notes(p)}


# ---------------------------------------------------------------------------
# 12. input/new23 (2026-12-04, docs/Art.md 12.43): the object sheets of its
# fifteen images (the icon and the place strips are another round). Accepted
# and in sprites/: things_2_fine_2 (98 to 129 art pixels a square, against 42
# to 68), objects_long_simple_3_2, objects_long_fine_5 (cut `even`, lent_third),
# objects_deck. Refused, NOT in sprites/ (kept in output/new23_objects/held/):
# objects_variants_7_fine_2 a third time, objects_long_simple_4 a first time.
NEW23_REFUSED_FINE = {
    "objects_variants_7_fine_2": "came back a THIRD time at the same pixel as the drawings "
                                 "it was to replace (47 to 61 art pixels a square, blocks of "
                                 "10 to 11 sheet pixels, against 41 to 61)",
}
# things_2_fine_2 came right on its third try under the same words: its sheet
# is attached FIRST as the pixel to copy.
NEW23_PIXEL_MODEL = "things_2_fine_2"
NEW23_DESK_SHEET = "objects_long_simple_4"
NEW23_DESK_REFUSED = (
    "all eight drawings are in a DIAGONAL (isometric) view, the arms running slantwise "
    "across the cell, not the game's view from the front and above with every edge "
    "straight along the grid; the arms are about a third of the square thick, not half, "
    "so the L does not fill three equal squares (the four ways round with the top right "
    "empty are a flat wedge 1.6 times as wide as tall, a third of the empty quarter drawn "
    "on); and one drawing has two screens")
NEW23_DESK_WORDS = (
    "THIS IS A SECOND TRY. The first try (input/new23, 2026-12-04) was REFUSED: {why}. "
    "Attach `objects_long_simple_3` FIRST: its CORNER COUNTER is the model of the SHAPE and "
    "the VIEW (seen from above with a low front face, every edge straight and parallel to "
    "the cell's sides, never slanting). The corner desk is drawn the SAME WAY: a flat L of "
    "three equal squares, each arm exactly HALF the square thick, its outer sides along the "
    "cell's sides, a low front face of drawers along the lower edges only; on it ONE screen "
    "with its keyboard, ONE desk lamp and ONE stack of books, ONE thing on each of the "
    "three squares. Take the desk's colours and its drawers from `objects_long_13`.")


def _fourth_text(sheet):
    return (_third_text(sheet).replace("THIS IS A THIRD TRY. BOTH earlier tries were",
                                       "THIS IS A FOURTH TRY. ALL THREE earlier tries were")
            .replace(". Twice the image tool", "; the third (input/new23) "
                     + NEW23_REFUSED_FINE[sheet] + ". Three times the image tool")
            .replace("which are attached FIRST.", "which are attached FIRST, and above all "
                     "from `" + NEW23_PIXEL_MODEL + "`, attached before them: drawn under "
                     "these same words, it came back right (blocks of about 5 image pixels "
                     "in cells of the same size) and is the pixel to copy."))


_prompts_before_new23 = prompts
_notes_before_new23 = notes


def prompts(p):  # noqa: F811  (section 12: the fourth try and the desk's second)
    out = dict(_prompts_before_new23(p))
    for sheet in NEW23_REFUSED_FINE:
        out[sheet] = out[sheet].replace(_third_text(sheet), _fourth_text(sheet), 1)
    out[NEW23_DESK_SHEET] = out[NEW23_DESK_SHEET].replace(
        "WHAT THESE ARE FOR\n\n", "WHAT THESE ARE FOR\n\n" + NEW23_DESK_WORDS.format(
            why=NEW23_DESK_REFUSED) + "\n\n", 1)
    return out


def notes(p):  # noqa: F811
    out = _notes_before_new23(p)
    for sheet, why in NEW23_REFUSED_FINE.items():
        first, how, before = out[sheet]
        out[sheet] = (
            first.replace("THIRD TRY", "FOURTH TRY").replace(
                "refused twice on 2026-12-04 (input/new20 and input/new21)",
                "refused three times on 2026-12-04 (input/new20, input/new21 and input/new23)"),
            how.replace("attach FIRST sprites/", f"attach FIRST sprites/{NEW23_PIXEL_MODEL}.png, "),
            f"{before.rstrip('.')}; third try (input/new23): {why}.")
    first, how = out[NEW23_DESK_SHEET][:2]
    out[NEW23_DESK_SHEET] = (
        "SECOND TRY: " + first,
        how.replace("attach sprites/", "attach FIRST sprites/objects_long_simple_3.png, "),
        NEW23_DESK_REFUSED + ".")
    return out


# ---------------------------------------------------------------------------
# 13. input/new24 (2026-12-05, docs/Art.md 12.45): three images for the three
# prompts. objects_long_simple_4 (the corner desk, second try) is in sprites/:
# its oak row came right (seen from the front and above, every edge straight,
# one screen), cut over corner_desk_*1; its cream row is refused and asked
# again on a sheet of its own (owner, 2026-12-05: "Cut oak, re-ask cream").
# The sheet for objects_variants_7_fine_2 came back as other objects, and the
# Christmas strips as other strips: both refused and asked again (owner,
# 2026-12-05: "Refuse both, re-ask"; held in output/new24_check/held/).
NEW24_DESK_REFUSED = (
    "variant 2 (cream) came back wrong: two of its four drawings are slanted, a corner "
    "cut off on a diagonal and the front faces drawn at an angle; one has a second screen "
    "standing on its side arm; two have no screen at all")
NEW24_LONG_REFUSED = {("objects_long_simple_4", "corner desk", f"{w}2"): NEW24_DESK_REFUSED
                      for w in CORNER}
DESK_AGAIN_SHEET = "objects_long_simple_4_2"
SIMPLE_LONG[DESK_AGAIN_SHEET] = (
    ["objects_long_13", "objects_long_simple_4"], (2, 2),
    [("corner desk", f"{w}2") for w in CORNER])
SHEETS += [DESK_AGAIN_SHEET]
DESK_AGAIN_WORDS = (
    "THIS IS A THIRD TRY, of variant 2 only. On the second try (input/new24, 2026-12-05) "
    "variant 1, the oak desk, came out right and is in the game: attach `objects_long_simple_4` "
    "FIRST, its TOP ROW is the model of the shape, the view and the three big things. "
    "Variant 2 was REFUSED: {why}. This time draw the four cream drawings EXACTLY as the oak "
    "row, the same L, the same view from the front and above with every edge straight along "
    "the cell's sides and NO slanted or cut-off corner, the same low front face of drawers; "
    "ONLY the colours change: a cream-white desk with a green lamp. On each, ONE screen with "
    "its keyboard (never two, never none), ONE green desk lamp and ONE stack of books.")
NEW24_REFUSED_FINE = {
    "objects_variants_7_fine_2": "came back as a sheet of OTHER objects (control desks and "
                                 "pilot seats in a slanted view), not the seven drawings "
                                 "asked",
}

_prompts_before_new24 = prompts
_notes_before_new24 = notes
_setup_before_new24 = setup


def _fifth_text(sheet):
    return (_fourth_text(sheet).replace("THIS IS A FOURTH TRY. ALL THREE earlier tries were",
                                        "THIS IS A FIFTH TRY. ALL FOUR earlier tries were")
            .replace(". Three times the image tool", "; the fourth (input/new24) "
                     + NEW24_REFUSED_FINE[sheet] + ". Three times the image tool")
            + " Draw ONLY the seven drawings named below, the cow, the pig, the duck, the "
              "swim ring, the beach ball, the swing and the umbrella: no other object.")


def prompts(p):  # noqa: F811  (section 13: the cream desk again, the fifth try)
    out = dict(_prompts_before_new24(p))
    for sheet in NEW24_REFUSED_FINE:
        out[sheet] = out[sheet].replace(_fourth_text(sheet), _fifth_text(sheet), 1)
    out[DESK_AGAIN_SHEET] = out[DESK_AGAIN_SHEET].replace(
        "WHAT THESE ARE FOR\n\n", "WHAT THESE ARE FOR\n\n" + DESK_AGAIN_WORDS.format(
            why=NEW24_DESK_REFUSED) + "\n\n", 1)
    return out


def notes(p):  # noqa: F811
    out = _notes_before_new24(p)
    for sheet, why in NEW24_REFUSED_FINE.items():
        first, how, before = out[sheet]
        out[sheet] = (
            first.replace("FOURTH TRY", "FIFTH TRY").replace(
                "refused three times on 2026-12-04 (input/new20, input/new21 and input/new23)",
                "refused four times (input/new20, input/new21, input/new23 on 2026-12-04 and "
                "input/new24 on 2026-12-05)"),
            how, f"{before.rstrip('.')}; fourth try (input/new24): {why}.")
    cells = SIMPLE_LONG[DESK_AGAIN_SHEET][2]
    files = ", ".join(f"wide/{n.replace(' ', '_')}_{w}.png" for n, w in cells)
    out[DESK_AGAIN_SHEET] = (
        "THIRD TRY of the corner desk, variant 2 only (input/new24, 2026-12-05: the oak row "
        f"is in the game, the cream row refused). Cut OVER {files}.",
        p.sheet_size(2, 2) + "; attach FIRST sprites/objects_long_simple_4.png, "
        "objects_long_simple_3.png, objects_long_13.png, " + ", ".join(
            f"{a}.png" for a in SIMPLE_MODELS),
        NEW24_DESK_REFUSED + ".")
    return out


def setup(p):  # noqa: F811
    _setup_before_new24(p)
    p.variants.NOT_CUT.update(NEW24_LONG_REFUSED)


# ---------------------------------------------------------------------------
# 14. input/new25 (2026-12-05, docs/Art.md 12.46): all three accepted by the
# owner and in sprites/: objects_variants_7_fine_2 (fifth try, about 100 art
# pixels a square), place_tops_christmas_3 (third try) and
# objects_long_simple_4_2 (the cream corner desk, "Accept it" although coarser,
# about 47 a square, its screen edge-on in three). The refusals above name the
# earlier sheets (FINE_REFUSED, NEW24_LONG_REFUSED of objects_long_simple_4),
# so none of them stops these cuts.
# Then the new shop objects (owner, 2026-12-05, problems 82 to 84: "New shop
# objects"): their prompts are in tool/sprite_prompts_round11.py (this file
# nears its cap); here they join the list. The owner line names only them once
# every earlier sheet of this round has arrived.
import sprite_prompts_round11 as round11  # noqa: E402

if all((_SPRITES / f"{s}.png").exists() for s in SHEETS):
    FIRST_TEXT = round11.FIRST_TEXT
else:
    FIRST_TEXT += " " + round11.FIRST_TEXT
SHEETS += round11.SHEETS
_prompts_before_round11 = prompts
_notes_before_round11 = notes
_setup_before_round11 = setup


def prompts(p):  # noqa: F811  (section 14)
    return {**_prompts_before_round11(p), **round11.prompts(p)}


def notes(p):  # noqa: F811
    return {**_notes_before_round11(p), **round11.notes(p)}


def setup(p):  # noqa: F811
    _setup_before_round11(p)
    round11.setup(p)
