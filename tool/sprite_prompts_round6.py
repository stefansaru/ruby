"""What came back on 2026-12-02 (input/new15) and what is asked again. Part
of tool/write_sprite_prompts.py, which imports this module and passes itself
in as `p` where a function needs its shared text. Kept apart because that
file has a line cap (test/architecture_test.dart). docs/Art.md 12.25.

Every cell of the seventeen images was looked at against its prompt and
measured by the cutter (a dry run into a scratch folder first). The sheets
that were accepted, whole or in part, are in sprites/ (copied by
output/shots/art_round6/prep_round6.py, which records the few touch-ups);
the cells refused on them are in NOT_CUT, which the cutter reads, and are
asked again on the sheets below. Two images were refused whole and are not
in sprites/ (the roof tiles, the reception desk); the standing fence did not
come at all. Their prompts stay in the list with a "Second try" line.
"""

import sprite_prompts_rooms as rooms
import sprite_prompts_round7 as round7  # input/new16 (2026-12-03, docs/Art.md 12.27)
import sprite_prompts_round8 as round8  # problems 52-60 (2026-12-03, docs/Art.md 12.28)
import sprite_prompts_round9 as round9  # more train objects (2026-12-03, docs/Art.md 12.31)
import sprite_prompts_ruby as ruby

# ---------------------------------------------------------------------------
# The cells refused on sheets that are otherwise in sprites/: (sheet, object,
# drawing) -> why; merged into variants.NOT_CUT, which the cutter reads.
TOBOGGAN_SIDE = ("drawn from the SIDE as a sledge on two long runners with posts under "
                 "its slats, the runners the prompt said it must not have")
CAT_TREE_TALL = "a front view as tall as it is long, 1.1 times as long as tall, not 2"
WINDOW_SEAT_TALL = ("its window stands up above the back of the seat, so the drawing is "
                    "1.3 times as long as tall, not 2")
FEED_BIN_TALL = ("a chest seen at a slant with its lid standing open above it, 1.1 and "
                 "1.4 times as long as tall, not 2")
ICE_TALL = ("the swan's neck and the leaping dolphin stand high above the plinth, 1.2 and "
            "1.3 times as long as tall, not 2")
COAL_TALL = ("again the shovel stands up out of the bunker, 1.4 and 1.3 times as long as "
             "tall, not 2")
STALAG_TALL = "again tall pointed columns, 1.4 times as long as tall, not 2"
BENCH_DOOR = ("its seat is drawn as framed pale panels with knobs along its side: at "
              "game size it reads as a cupboard door, not a seat")
LINE_SOCKS = ("SOCKS hang on the line (the sock is a find of cat mode: never drawn as "
              "decoration); the lying ones are 2.4 and 1.9 times as long as tall, not 3, "
              "and the standing ones are a post with the washing bunched over it, which "
              "reads as a coat stand")
NOT_CUT = {
    **{("objects_long_55", "toboggan", w): f"lying, {TOBOGGAN_SIDE}" for w in ("h1", "h2")},
    **{("objects_long_57", "cat tree", w): f"lying, {CAT_TREE_TALL}" for w in ("h1", "h2")},
    **{("objects_long_57", "window seat", w): f"lying, {WINDOW_SEAT_TALL}"
       for w in ("h1", "h2")},
    **{("objects_long_56", "feed bin", w): f"lying, {FEED_BIN_TALL}" for w in ("h1", "h2")},
    **{("objects_long_56", "ice sculpture", w): f"lying, {ICE_TALL}" for w in ("h1", "h2")},
    **{("objects_long_51", "coal heap", w): f"lying, {COAL_TALL}" for w in ("h1", "h2")},
    **{("objects_long_51", "stalagmites", w): f"lying, {STALAG_TALL}" for w in ("h1", "h2")},
    ("objects_long_52", "long bench", "v1"): f"standing, {BENCH_DOOR}",
    **{("objects_long_58", "washing line", w): LINE_SOCKS for w in ("h1", "v1", "h2", "v2")},
}
# Sheets whose drawings have long straight edges of their own that passed for
# grid lines (the skylight's frames, the tunnels' hoops, the trams' roofs):
# cut on an even split (the lines near it are still used).
EVEN = ["objects_long_44", "objects_long_58", "objects_long_59"]

# ---------------------------------------------------------------------------
# The second tries.
VIEW = ("Seen FROM THE FRONT AND ABOVE like the piano and the pool table of "
        "`objects_long_18` and the kitchen worktop of `objects_long_42`: mostly the TOP seen "
        "from above, and below it a LOW front face; NOTHING standing up above the top, and "
        "the whole lying drawing exactly TWICE as wide as it is tall. Where an object is "
        "called tall, that says nobody could step onto it, NOT that its drawing may be "
        "taller than half its length.")
LYING_SHEET = "objects_long_60"
LYING = {
    "toboggan": (TOBOGGAN_SIDE, "objects_long_55",
                 "draw it as its standing drawing turned a quarter turn: seen from above, "
                 "its slats running left to right, its curled front at the LEFT end, the "
                 "rope along its top and bottom edges, NOTHING under it (no runners, no "
                 "posts, no legs)"),
    "cat tree": (CAT_TREE_TALL, "objects_long_57",
                 "a LOW and WIDE cat tree: its carpeted base runs the whole length, the "
                 "hidey-hole box at one end, two platforms on SHORT posts side by side along "
                 "it, none higher than half the drawing's length"),
    "window seat": (WINDOW_SEAT_TALL, "objects_long_57",
                    "the window lies FLAT along the back edge as a narrow strip of pale-blue "
                    "glass in a cream frame, NOT standing up above the seat (as in its "
                    "standing drawings, where it lies along the side)"),
    "feed bin": (FEED_BIN_TALL, "objects_long_56",
                 "square to the camera, NOT at a slant; its lid OPEN and lying flat behind "
                 "it, or closed with the oats showing at one end, never standing up"),
}
MORE_SHEET = "objects_long_61"
MORE = {
    "ice sculpture": (ICE_TALL, "objects_long_56",
                      "the swan swimming left to right, low and long on its long plinth, its "
                      "neck curved back low over its body; the dolphin leaping LOW along a "
                      "long wave, its nose and tail at the two ends"),
    "coal heap": (COAL_TALL + " (third try)", "objects_long_51",
                  "the low bunker's top FULL of coal seen from above, the shovel LYING FLAT "
                  "on the coal, never standing up, and the bucket of variant 2 small and "
                  "low at one end"),
    "stalagmites": (STALAG_TALL + " (third try)", "objects_long_51",
                    "a long low ridge of cave rock with MANY SHORT rounded stalagmites "
                    "along it, the tallest no higher than a third of the drawing's length"),
}


def _reference(objects, extra=""):
    sheets = list(dict.fromkeys(s for _, s, _ in objects.values()))
    return (
        "THIS SHEET IS A SECOND TRY of some drawings whose other drawings came back well "
        "and are in the game. Attach " + ", ".join(f"`{s}`" for s in sheets)
        + ", the sheets they came on: keep each object's colours, details and pixel style "
        "exactly, and change ONLY what is said here. What went wrong: "
        + "; ".join(f"the lying {n}: {why}" for n, (why, _, _) in objects.items()) + ". "
        + VIEW + " So: "
        + "; ".join(f"the {n}: {how}" for n, (_, _, how) in objects.items()) + "."
        + extra)


BENCH_AGAIN = (
    " And the STANDING long bench of variant 1 (honey wood), as variant 2 of "
    "`objects_long_52` is drawn (dark walnut, red cushion, backrest along its LEFT side): "
    f"what went wrong: {BENCH_DOOR}. Its seat is plain PLANKS running up the cell, NO "
    "panels, NO knobs or handles. It is three squares long while the others are two: it "
    "is drawn three times as tall as wide.")
LINE_SHEET = "objects_long_62"
LINE_REFERENCE = (
    "THIS SHEET IS A SECOND TRY of the WASHING LINE of the cats' rooftops. Attach "
    "`objects_long_58`, the sheet it came on (its cat tunnels are in the game; its washing "
    "lines are not), and `objects_long_18` and `objects_long_42` for the view. What went "
    f"wrong: {LINE_SOCKS}. NO sock, NO stocking, NO woollens anywhere. LYING: a short post "
    "at each end, the line taut between them, and SHIRTS, TOWELS and a dress hanging from "
    "it side by side so that the washing fills all three squares; the posts no taller "
    "than the washing, the whole drawing THREE times as wide as it is tall. STANDING: the "
    "line runs from a short post at the TOP of the cell to a short post at the BOTTOM; "
    "the washing is seen from above and a little in front, each piece a flat shape pegged "
    "to the line at its middle and spreading a little to its left and right, one piece "
    "after another down the whole line, like towels laid along a rope; nothing bunched, "
    "nothing hanging off to one side.")


def sheets():
    """sheet -> spec, for LONG_SHEETS. `retry`: variant 1 keeps the colours
    of the drawing on its reference sheet; `even`: drawings side by side
    passed for grid lines before."""
    return {
        LYING_SHEET: dict(cols=4, rows=2, names=list(LYING), drawn=False, retry=True,
                          even=True, reference=_reference(LYING),
                          cells=[(n, w) for n in LYING for w in ("h1", "h2")]),
        MORE_SHEET: dict(cols=4, rows=2, names=[*MORE, "long bench"], drawn=False,
                         retry=True, even=True, reference=_reference(MORE, BENCH_AGAIN),
                         cells=[(n, w) for n in MORE for w in ("h1", "h2")]
                         + [("long bench", "v1"), None]),
        LINE_SHEET: dict(cols=2, rows=2, names=["washing line"], drawn=False, retry=True,
                         even=True, reference=LINE_REFERENCE,
                         cells=[("washing line", w) for w in ("h1", "v1", "h2", "v2")]),
    }


SHEETS = [LYING_SHEET, MORE_SHEET, LINE_SHEET, *round7.SHEETS]
# The round of 2026-12-03 afternoon, FIRST in the list (owner: new prompts first).
# The banner asked again, stricter, goes before them (owner, 2026-12-03).
# The train's second sheets (round 9, owner 2026-12-03 evening) go first: every
# sheet of round 8 is in sprites/, so the line names round 9 only.
FIRST = [round7.BANNER_SHEET, *round9.SHEETS, *round8.SHEETS]
FIRST_NEW = [*round9.SHEETS, *round8.SHEETS]  # what the "FOR THE OWNER" line calls this round
FIRST_TEXT = round9.FIRST_TEXT
# Sheets no longer asked for (the fence's last try, refused on 2026-12-03):
# the prompt writer leaves them out of the list.
DROPPED = round7.DROPPED

# ---------------------------------------------------------------------------
# The reception desk, refused whole: a board of room KEYS on it, and since the
# ruby round a key is a thing to find in Detective mode (the stolen key): no
# drawing shows a find of its mode (places spec 2.2). The look is changed in
# place (rooms.DESK is what the prompt reads) and the sheet stays in the list.
DESK_KEYS = ("it drew a board of room KEYS on the desk, and a KEY is now a thing to find "
             "in Detective mode (the stolen key): no drawing may show one")
rooms.OBJECTS["reception desk"] = (
    rooms.DESK[:3] + (rooms.DESK[3].replace(
        "and a row of room KEYS on brass tags on a little board along its back edge",
        "and a small rack of wooden PIGEON-HOLES with folded letters along its back edge")
        + ". NO keys anywhere, NO key board, NO key tags",) + rooms.DESK_LOOKS)

# The standing fence: asked on 2026-12-02 evening, NOT in input/new15. Owner:
# "the vertical fence is quite hard to generate by AI, can we try once more?
# if it doesn't work this time, maybe we can choose a different object
# altogether." One last image with TWO ways of drawing it, one per row; the
# owner keeps the row that reads (the cutter writes row 2 to fence_va1.png,
# fence_va2.png beside fence_v1, fence_v2 of row 1).
FENCE_REFERENCE = (
    "THIS SHEET IS THE LAST TRY of the two STANDING drawings of the wooden PICKET FENCE; "
    "its lying drawings and corner pieces are in the game and are not asked for. Attach "
    "`objects_long_2` (the lying fence in both variants: dark brown wood; cream-white with "
    "square caps): copy its posts, caps, pickets, colours and pixels. Attach "
    "`objects_long_37` too: its standing BARRIER is three front-facing panels stacked one "
    f"above the other, which reads well. What went wrong before: {rooms.FENCE_WHY}. This "
    "sheet draws the standing fence in TWO WAYS, one per row; both rows show the same two "
    "variants.\n\n"
    "ROW 1, THE FENCE SEEN FROM STRAIGHT ABOVE, AS ON A MAP. Imagine looking straight down "
    "on the lying fence: each POST is a small SQUARE with its cap seen from above (a "
    "lighter square inside a dark outline); the two RAILS are ONE narrow wooden strip "
    "running from post to post; the PICKETS are a row of small pointed tips sitting along "
    "that strip, one after another like a dashed line, each tip pointing UP the cell. FOUR "
    "posts: at the top, at one third, at two thirds and at the bottom; FIVE picket tips "
    "between each two posts. The strip with its picket tips is one narrow upright band; "
    "the post squares stick out a little on both sides of it. In this row ONLY, the rule "
    "below that a vertical drawing is not the horizontal one turned does not hold: this "
    "row IS the plan of the fence, as a map shows it.\n\n"
    "ROW 2, THREE SHORT FRONT VIEWS STACKED. Draw THREE short sections of the SAME picket "
    "fence, each exactly one square long and seen from the FRONT exactly as the lying "
    "fence is seen (posts at both ends, pointed pickets, two rails), stacked one above the "
    "other up the cell, the lower post of one section touching the upper post of the next, "
    "like the standing barrier of `objects_long_37`. One section per square.\n\n"
    "Both rows: the drawing is a tall strip THREE TIMES as tall as it is wide or narrower, "
    "NOT a row of poles, NOT a ladder or a railway track, NOT a grey strip.")
FENCE_CELLS = [("fence", "v1"), ("fence", "v2"), ("fence", "va1"), ("fence", "va2")]


def fence_sheet():
    return dict(cols=2, rows=2, names=["fence"], drawn=False, retry=True, even=True,
                reference=FENCE_REFERENCE, cells=FENCE_CELLS)


# The roof tiles, refused whole: the floor prompt reads ROOF_AGAIN.
ROOF_WHY = ("floor_roof_tiles (input/new15, 2026-12-02): its top and bottom edges do not "
            "join (a straight break every copy), and one row of tiles is twice as tall as "
            "the others, so each copy shows a band: laid on every cell it reads as stripes")
ruby.ROOF_AGAIN = (
    "SECOND TRY. The first one did not join top to bottom and had one row of tiles twice "
    "as tall as the others. EVERY row the SAME height, EXACTLY 4 rows, and the bottom "
    "row's tiles overlap the top row's exactly as the rows overlap each other, so that a "
    "copy laid below it runs on without a line.")


# ---------------------------------------------------------------------------
# The icon, asked again (owner, 2026-12-03): "the new icon reads well" but its
# two detectives stand on the same ROW of the little map, which the game's
# first rule (one person per row and per column) never allows: "Ask again".
# The silent piece takes the square that is left (docs/GameRules.md 1), so
# the ruby too has a row and a column of its own: three pieces on three rows
# and three columns of the 3 x 3 map. The detective with glasses stays where
# it is (row 1, column 2), the ruby stays under the lens (row 3, column 3),
# and the other detective moves from row 1, column 1 down to the grass of row
# 2, column 1: the one free square that is neither water nor the tree, and so
# the smallest change to the picture. Same name, `icon_ruby`, in REDO of the
# prompt writer: the icon in use stays in sprites/ and on the phone until the
# new one is accepted. Last in the list, after the fence (the coordinator's).
ICON_SHEET = ruby.ICON_SHEET
# The new icon came on 2026-12-03 (input/new16) and is accepted (docs/Art.md
# 12.27): sprites/icon_ruby.png is the new one, so nothing is redone.
REDO = set(round7.REDO)  # the banner asked again (2026-12-03, 12.27)
LAST = [ICON_SHEET]
ICON_WHY = ("icon_ruby (input/new15, 2026-12-02, accepted and in the game): both "
            "detectives stand on the TOP ROW of the map, side by side, and the game's "
            "first rule is one person per row and per column (owner, 2026-12-03: "
            "\"Ask again\")")


def ruby_first():
    """The ruby round's sheets but those moved to the end or the front of the list."""
    return [s for s in ruby.SHEETS if s not in LAST and s not in FIRST]


def icon_prompt(p):
    return (
        "Create ONE square app icon, 1024 x 1024 pixels, for the game described below.\n\n"
        f"ABOUT THE GAME\n\n{p.GAME}\n\nART STYLE\n\n{p.STYLE}\n\n"
        "WHAT TO DRAW\n\n"
        "THE SAME PICTURE AS THE ICON IN USE, with ONE change. Attach `icon_ruby` (sprites/"
        "icon_ruby.png, the icon the game has now) and copy it: the same warm deep-red "
        "background and frame, the same grey stone walls between the cells, the same "
        "colours, the same brass magnifying glass with the RUBY under its lens, the same "
        "chunky pixels, the same size of everything.\n\n"
        "THE MAP IS 3 x 3 CELLS. Number the rows 1 to 3 from the TOP and the columns 1 to 3 "
        "from the LEFT. Every cell, exactly:\n"
        "- Row 1: column 1 wooden boards, EMPTY (nobody stands here now); column 2 wooden "
        "boards with DETECTIVE B (cream pawn, dark hat, round glasses), exactly as in the "
        "icon in use; column 3 grass with the wooden chair.\n"
        "- Row 2: column 1 grass with DETECTIVE A (cream pawn, dark hat, NO glasses), "
        "standing in the middle of this cell; column 2 blue water, empty; column 3 grass "
        "with the round green tree.\n"
        "- Row 3: column 1 grass, empty; column 2 blue water, empty; column 3 grass with the "
        "RUBY lying on it (a small cut crimson gem with two cream glints and a dark "
        "outline), seen magnified through the brass lens, as in the icon in use.\n\n"
        "THE CHANGE, AND WHY: in the icon in use both detectives stand side by side on row "
        "1. In this game two people NEVER share a row or a column. So DETECTIVE A moves "
        "from row 1, column 1 DOWN ONE CELL to the grass of row 2, column 1. Then detective "
        "B (row 1, column 2), detective A (row 2, column 1) and the ruby (row 3, column 3) "
        "are on three DIFFERENT rows AND three DIFFERENT columns: like a sudoku, each row "
        "and each column of the map holds exactly one of the three.\n\n"
        "RULES\n\n"
        "- Exactly TWO detectives and ONE ruby on the map. No third pawn, no second gem.\n"
        "- The lens covers ONLY the cell of row 3, column 3; it does not hide either "
        "detective.\n"
        "- Filled edge to edge, no transparent pixels, no border, no drop shadow.\n"
        "- Keep everything important inside the central 66% of the square: the icon is "
        "cropped to a circle or a rounded square on some phones.\n"
        "- NO text, NO letters, NO numbers (the row and column numbers above are for you, "
        "not drawn).\n\n"
        "FINAL CHECK\n\n"
        "- Row 1 has ONE detective (column 2), row 2 has ONE detective (column 1), row 3 "
        "has the ruby (column 3). Column 1 has ONE detective, column 2 ONE detective, "
        "column 3 the ruby. Nothing shares a row or a column.\n"
        "- It still reads at 48 x 48 pixels: a grid, two detectives, a magnifying glass "
        "over a red gem.\n")


def prompts(p):
    return {ICON_SHEET: icon_prompt(p), **round7.prompts(p),  # + the banner (12.27)
            **round8.prompts(p),  # the train, the ruby, the tops (12.28)
            **round9.prompts(p)}  # the train's trolley (12.31)


def notes(p):
    """sheet -> (why, ask for, second try) for all_art_prompts.txt."""
    lying = "; ".join(f"the {n}: {why}" for n, (why, _, _) in LYING.items())
    more = "; ".join(f"the {n}: {why}" for n, (why, _, _) in MORE.items())
    return {
        ICON_SHEET: (
            "The app icon again, the same picture with the two detectives on DIFFERENT rows "
            "and columns (owner, 2026-12-03). The icon in use stays until this one is "
            "accepted; then it is cut to the Android launcher icons as before (the old "
            "sprites/icon_ruby.png kept in output/old/).",
            "a 1:1 image, 1024 x 1024; attach sprites/icon_ruby.png",
            ICON_WHY + "."),
        LYING_SHEET: (
            "The toboggan, the cat tree, the window seat and the feed bin LYING, again (two "
            "variants each): their standing drawings from objects_long_55 to _57 are in; "
            "the lying ones are not.",
            p.sheet_size(4, 2) + "; attach sprites/objects_long_55.png, objects_long_56.png, "
            "objects_long_57.png, objects_long_18.png, objects_long_42.png",
            f"input/new15 (2026-12-02), lying: {lying}."),
        MORE_SHEET: (
            "The ice sculpture lying, the coal heap and the stalagmites lying (third try), "
            "and the standing long bench of variant 1: the other drawings of each are in.",
            p.sheet_size(4, 2) + "; attach sprites/objects_long_56.png, objects_long_51.png, "
            "objects_long_52.png, objects_long_18.png, objects_long_42.png",
            f"input/new15 (2026-12-02), lying: {more}; the standing long bench of variant 1: "
            f"{BENCH_DOOR}."),
        LINE_SHEET: (
            "The WASHING LINE of the Rooftops (Roofs, Back Yard), lying and standing, two "
            "variants, again.",
            p.sheet_size(2, 2) + "; attach sprites/objects_long_58.png, objects_long_18.png, "
            "objects_long_42.png",
            f"objects_long_58 (input/new15, 2026-12-02): {LINE_SOCKS}."),
        **round7.notes(p),
        **round8.notes(p),
        **round9.notes(p),
    }


def amend_notes(out, p):
    """The 'Second try' lines of the sheets refused whole or not come."""
    desk, fence, roof = rooms.DESK_SHEET, rooms.FENCE_SHEET, ruby.FLOOR_SHEET
    out[desk] = out[desk][:2] + (f"objects_long_53 (input/new15, 2026-12-02): {DESK_KEYS}.",)
    out[fence] = (
        "The FENCE standing, a LAST try (owner, 2026-12-02: \"the vertical fence is quite "
        "hard to generate by AI, can we try once more? if it doesn't work this time, maybe "
        "we can choose a different object altogether\"), in two ways, one per row. Cut "
        "over wide/fence_v1.png, fence_v2.png (row 1) and to fence_va1.png, fence_va2.png "
        "(row 2).",
        p.sheet_size(2, 2) + "; attach sprites/objects_long_2.png, objects_long_37.png",
        "owner, 2026-12-02: the standing fence reads as a row of poles; the try asked on "
        "objects_long_54 did not come in input/new15.")
    out[roof] = out[roof][:2] + (ROOF_WHY + ".",)
    return out


def setup(p):
    """Wire this round into the prompt writer `p` (write_sprite_prompts)."""
    for sheet in EVEN:
        p.LONG_SHEETS[sheet]["even"] = True
    p.LONG_SHEETS[rooms.FENCE_SHEET] = fence_sheet()
    p.LONG_SHEETS.update(sheets())
    p.variants.NOT_CUT.update(NOT_CUT)
    round7.setup(p)
    round8.setup(p)
    round9.setup(p)
