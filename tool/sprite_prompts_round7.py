"""What came back on 2026-12-03 (input/new16) and what is asked again. Wired
in by tool/sprite_prompts_round6.py (its setup calls this one's), so that
tool/write_sprite_prompts.py, which has a line cap, barely changes.
docs/Art.md 12.27.

Every cell of the eight images was looked at against its prompt and measured
by the cutter (a dry run into a scratch folder first). The accepted images
are in sprites/ (copied by output/shots/art_round7/prep_round7.py, which
records the touch-ups); the cells refused on them are in NOT_CUT, which the
cutter reads, and are asked again on LYING_SHEET. The fence's last try was
refused whole and is no longer asked (DROPPED): the owner chooses what
stands in its place.
"""

import sprite_prompts_rooms as rooms

# ---------------------------------------------------------------------------
# The cells refused on sheets that are otherwise in sprites/: (sheet, object,
# drawing) -> why; merged into variants.NOT_CUT, which the cutter reads.
TOBOGGAN_SIDE = ("again drawn from the SIDE as a sledge on curled runners with posts "
                 "under its slats (third time), so that it looks like the one-square "
                 "SLEDGE of Christmas mode")
FEED_BIN_LID = ("again a chest with its lid standing open above it, 1.1 times as long as "
                "tall, not 2 (third time)")
DESK_RACK = ("its rack of pigeon-holes stands up above the counter, so the lying desk is "
             "1.3 times as long as tall, not 2 (the standing ones are in the game)")
NOT_CUT = {
    **{("objects_long_60", "toboggan", w): f"lying, {TOBOGGAN_SIDE}" for w in ("h1", "h2")},
    **{("objects_long_60", "feed bin", w): f"lying, {FEED_BIN_LID}" for w in ("h1", "h2")},
    **{("objects_long_53", "reception desk", w): f"lying, {DESK_RACK}"
       for w in ("h1", "h2")},
}

# The fence's LAST try (objects_long_54, owner 2026-12-02: "if it doesn't work
# this time, maybe we can choose a different object altogether") came back on
# input/new16 and neither way reads as a fence standing up: row 1 (from
# above) is a thin stick with a row of knobs, a pole or a chain at game size;
# row 2 is ONE short section stretched over the three squares (not three
# stacked) on a broken grid, a post with knobs. Not cut; no further prompt.
DROPPED = {rooms.FENCE_SHEET}

# ---------------------------------------------------------------------------
# The third tries, lying. The looks change for the drafts only (the record of
# an accepted sheet's prompt is kept as it was, sprites/prompts/).
LYING_SHEET = "objects_long_63"
TOBOGGAN_LOOK = (
    "a TOBOGGAN seen FROM STRAIGHT ABOVE, flat as a rug on the floor: a long flat board of "
    "wooden slats with its FRONT CURLED back over itself (a rounded roll at one end, seen "
    "from above), a rope along its two long edges; NOTHING is seen from the side: NO "
    "runners, NO posts, NO legs, nothing under it (it is NOT the one-square sledge on "
    "curled runners, NOT a sleigh); its flat slats are LIGHT and empty in each square, a "
    "seat for a person")
FEED_BIN_LOOK = (
    "a FEED BIN of a stable seen FROM THE FRONT AND ABOVE like the kitchen worktop: a long "
    "wooden bin twice as long as it is deep, its hinged lid CLOSED and lying flat, a metal "
    "scoop and a little heap of spilled golden OATS lying on the lid; heavy and full, "
    "nothing standing up above it. NOT a trough (no water), NOT a crate, NOT a chest with "
    "an open lid")
FEED_BIN_TWO = "grey-green painted wood, a small sack of oats lying flat on the lid"
DESK_TRAY = ("a small FLAT wooden TRAY of folded letters at one end of its top, lying flat "
             "(no rack standing up above the counter)")
LYING = {
    "toboggan": (TOBOGGAN_SIDE, "objects_long_55",
                 "seen from STRAIGHT ABOVE like its standing drawing, which is right: the "
                 "same toboggan turned a quarter turn, its slats running left to right, its "
                 "curled front at the LEFT end, the rope along its top and bottom edges; no "
                 "side view at all, nothing under it"),
    "feed bin": (FEED_BIN_LID, "objects_long_56",
                 "its lid CLOSED and lying flat, the scoop and a few oats on the lid, the "
                 "whole bin square to the camera, the top seen from above and a low front "
                 "face below it"),
    "reception desk": (DESK_RACK, "objects_long_53",
                       "NO rack of pigeon-holes this time: the letters lie in a small FLAT "
                       "tray at one end of the counter's top, beside the bell, the guest "
                       "book and the lamp; nothing taller than the lamp"),
}
VIEW = ("THE VIEW of a lying drawing here is that of the piano and the pool table of "
        "`objects_long_18` and the kitchen worktop of `objects_long_42`: mostly the TOP seen "
        "from above, and below it a LOW front face; NOTHING standing up above the top, and "
        "the whole lying drawing exactly TWICE as wide as it is tall. The toboggan is lower "
        "still: seen from straight above, flat.")


def _reference():
    sheets = list(dict.fromkeys(s for _, s, _ in LYING.values()))
    return (
        "THIS SHEET IS A THIRD TRY of some LYING drawings whose STANDING drawings came back "
        "well and are in the game. Attach " + ", ".join(f"`{s}`" for s in sheets)
        + ", the sheets they came on: keep each object's colours, details and pixel style, "
        "and change ONLY what is said here. What went wrong: "
        + "; ".join(f"the lying {n}: {why}" for n, (why, _, _) in LYING.items()) + ". "
        + VIEW + " So: " + "; ".join(f"the {n}: {how}" for n, (_, _, how) in LYING.items())
        + ".")


def sheet():
    cells = [(n, w) for n in LYING for w in ("h1", "h2")]
    return dict(cols=4, rows=2, names=list(LYING), drawn=False, retry=True, even=True,
                reference=_reference(), cells=cells + [None, None])


SHEETS = [LYING_SHEET]

# ---------------------------------------------------------------------------
# The banner, asked again (owner, 2026-12-03: "Ask again"). The banner of
# input/new16 is accepted and stays in use until the new one is accepted
# (REDO keeps it in the list although sprites/feature_graphic_ruby.png
# exists). Its six heads break the game's first rule (two share a row in the
# kitchen, two in the bedroom, two a column). The new map is a 6 x 6 grid,
# each room 3 x 3 squares; five heads and the ruby on six rows and six
# columns, one each, like the icon (12.26). Take the name out of REDO when
# the new banner is accepted.
BANNER_SHEET = "feature_graphic_ruby"
REDO = set()  # the banner of input/new18 is accepted (2026-12-03, docs/Art.md 12.30)
BANNER_WHY = ("feature_graphic_ruby (input/new17, 2026-12-03, refused by the owner: \"Ask "
              "again, stricter prompt\"): the faces were generic men in caps, not the game's "
              "people; the bowler hat and the grey cap stood in one column, and so did the "
              "green cap and the ruby; the table also held pocket watches, which are a thing "
              "to find. (input/new16: two heads shared a row in the kitchen and in the "
              "bedroom)")
# The 5 x 5 map of the banner (owner, 2026-12-03, after input/new17: the game's
# own faces, a clear square grid on the floor, each piece on its own row and
# column, said twice and numbered, no hats). Rows from the top, columns from
# the left. Rooms: kitchen rows 1-2 x columns 1-3, living room rows 1-2 x
# columns 4-5, bedroom rows 3-5 x columns 1-2, garden rows 3-5 x columns 3-5.
# Dan shares the garden with the ruby: the one alone with it, as in a case.
BANNER_PIECES = [
    (1, 2, "kitchen", "ANNA: long straight BLONDE hair with a centre parting falling to the "
     "chin, pale skin, a BLUE collar (the first head of `heads_women_1`)"),
    (2, 5, "living room", "BEN: close-cropped BLACK curls, dark brown skin, a YELLOW "
     "collar (the second head of `heads_men_1`)"),
    (3, 1, "bedroom", "CORA: a CHESTNUT-BROWN bob with a straight fringe, light tan skin, "
     "a RED collar (the third head of `heads_women_1`)"),
    (4, 3, "garden", "DAN: black hair cut in a square FLAT TOP, medium brown skin, a RED "
     "collar (the fourth head of `heads_men_1`)"),
    (5, 4, "garden", "the RUBY, seen magnified through the brass lens"),
]


def _positions():
    return "\n".join(f"{i}. Row {r}, column {c} ({room}): {what}."
                      for i, (r, c, room, what) in enumerate(BANNER_PIECES, start=1))


def banner_prompt(p):
    cols = ", ".join(f"row {r} column {c}" for r, c, _, _ in BANNER_PIECES)
    return (
        "Create ONE wide banner image for the store page of the game described below, in "
        "the aspect ratio 16:9 (it is cropped afterwards to 1024 x 500).\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "Keep the LAYOUT of the banner in use (attach `feature_graphic_ruby`): a wooden "
        "table; a closed deep-red book on the LEFT third, its cover left EMPTY for the "
        "game's name; on the right a FLOOR PLAN of a small house seen from straight above; "
        "a brass magnifying glass at the lower right of the plan. Nothing else lies on the "
        "table: NO pocket watch, NO pen, NO key, NO coin, NO jewel (those are things a case "
        "can be about).\n\n"
        "THE FLOOR PLAN IS A GRID OF 5 x 5 EQUAL SQUARES. Draw the grid CLEARLY on the "
        "floor: thin dark lines between all squares, every square the same size, so that "
        "anyone can count 5 rows and 5 columns, as on the game's board. Thick dark walls "
        "divide it into four rooms along the grid lines: the KITCHEN (checked tiles) rows 1-2, "
        "columns 1-3; the LIVING ROOM (wooden boards) rows 1-2, columns 4-5; the BEDROOM "
        "(red carpet) rows 3-5, columns 1-2; the GARDEN (grass) rows 3-5, columns 3-5. Rows "
        "are counted 1 to 5 from the TOP, columns 1 to 5 from the LEFT. Furniture and trees "
        "stand on a few other squares (a stove, a sofa, a bed, two small trees), never on "
        "the five squares below.\n\n"
        "THE PEOPLE ARE THE GAME'S OWN FACES. Attach `heads_women_1` and `heads_men_1`: "
        "copy the heads exactly, the same hair, skin, collar and pixels, each a bare head "
        "seen from the front, about as big as one square. NO hats, NO caps, NO glasses, NO "
        "moustaches, NO pawns, NO bodies, NO disc or ring behind a head. The ruby is the gem "
        "of the game's icon (attach `icon_ruby`): flat top, widest a third of the way down, "
        "a point at the bottom, crimson, a cream sparkle.\n\n"
        "EXACTLY FIVE PIECES ON THE PLAN, each in the middle of its own square:\n"
        + _positions() + "\n\n"
        "THE RULE: in this game no two pieces share a ROW and no two share a COLUMN. Each of "
        "the 5 rows holds exactly ONE piece and each of the 5 columns holds exactly ONE "
        "piece. Check it: rows 1, 2, 3, 4, 5 hold the pieces in columns 2, 5, 1, 3, 4: five "
        "different columns.\n\n"
        "THE FIVE POSITIONS AGAIN, the same as above: " + cols + ". Every other square of "
        "the plan is floor, furniture or a tree with NO face and NO gem on it.\n\n"
        "RULES\n\n"
        "- Exactly FOUR faces (Anna, Ben, Cora, Dan) and ONE ruby on the plan. No other "
        "person, no second gem.\n"
        "- The lens covers only the ruby's square (row 5, column 4) and a little around it; "
        "it hides no face and no grid line of another square.\n"
        "- ASPECT RATIO 16:9, filled edge to edge, no transparent pixels, no border.\n"
        "- The top 7% and the bottom 7% are cropped away: nothing important there.\n"
        "- NO text, NO letters, NO numbers (the row and column numbers are for you, not "
        "drawn), no logos.\n"
        "- Cosy and inviting: a puzzle to settle into, not a crime scene.\n\n"
        "FINAL CHECK\n\n"
        "- Count the grid: 5 x 5 equal squares, lines visible.\n"
        "- Row by row from the top: Anna in column 2, Ben in column 5, Cora in column 1, Dan "
        "in column 3, the ruby in column 4. No row and no column holds two pieces.\n"
        "- The faces are the game's heads, bare: no hat, cap, glasses or moustache.\n")


def prompts(p):
    return {BANNER_SHEET: banner_prompt(p)}


def notes(p):
    """sheet -> (why, ask for, second try) for all_art_prompts.txt."""
    why = "; ".join(f"the {n}: {w}" for n, (w, _, _) in LYING.items())
    return {BANNER_SHEET: (
        "The store banner again, stricter (owner, 2026-12-03, after input/new17): the "
        "game's own faces, a 5 x 5 grid drawn on the floor, the four faces and the ruby "
        "each on a row and a column of their own, no hats. The banner in use stays until "
        "this one is accepted; then it is cropped to 1024 x 500 over "
        "sprites/feature_graphic.png as before (the old one kept in output/old/).",
        "a 16:9 image; attach sprites/feature_graphic_ruby.png, heads_women_1.png, "
        "heads_men_1.png, icon_ruby.png",
        BANNER_WHY + "."), LYING_SHEET: (
        "The toboggan, the feed bin and the reception desk LYING, again (two variants "
        "each): their standing drawings are in the game; the lying ones are not.",
        p.sheet_size(4, 2) + "; attach sprites/objects_long_55.png, objects_long_56.png, "
        "objects_long_53.png, objects_long_18.png, objects_long_42.png",
        f"input/new16 (2026-12-03), lying: {why}.")}


def setup(p):
    """Wire this round into the prompt writer `p` (write_sprite_prompts)."""
    p.variants.NOT_CUT.update(NOT_CUT)
    p.LONG_SHEETS[LYING_SHEET] = sheet()
    shape, sit, mark, _, one, _ = p.LONG_OBJECTS["toboggan"]
    p.LONG_OBJECTS["toboggan"] = (shape, sit, mark, TOBOGGAN_LOOK, one,
                                  p.LONG_OBJECTS["toboggan"][5])
    shape, sit, mark, _, one, _ = p.LONG_OBJECTS["feed bin"]
    p.LONG_OBJECTS["feed bin"] = (shape, sit, mark, FEED_BIN_LOOK, one, FEED_BIN_TWO)
    desk = p.LONG_OBJECTS["reception desk"]
    look = desk[3].replace(
        "a small rack of wooden PIGEON-HOLES with folded letters along its back edge",
        DESK_TRAY)
    if look == desk[3]:
        raise SystemExit("round7: the reception desk's look no longer names its rack")
    p.LONG_OBJECTS["reception desk"] = desk[:3] + (look,) + desk[4:]
