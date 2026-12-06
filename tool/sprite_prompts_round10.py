"""The X button's icon and a top for every place (owner, 2026-12-04).
docs/Art.md 12.41. Wired in by section 11 of tool/sprite_prompts_round9.py
(its SHEETS, prompts and notes), so that tool/write_sprite_prompts.py, which
has a line cap, does not change; in all_art_prompts.txt after the sheets of
round 9 still owed.

1. `ui_icons_4`: the X button of the case bar, a PENCIL DRAWING AN X, in two
   looks: `icon_x_mode` (off, the button not pressed) and `icon_x_mode_on`
   (on: taps put crosses). Owner: "I think we need graphics for the new X
   button active or inactive. Maybe the icon should be a pencil drawing an X,
   to be more clear in the meaning." 2 x 1 on 16:9; to cut like ui_icons_3
   (cut_objects, folder "ui", 128 x 128, `even`).

2. `place_tops_<mode>_<n>`: one decorative STRIP per place of the packs, for
   the top of the CASE SCREEN only (owner: "in cat mode, christmas mode and
   detective mode we should have a separate decoration at the top of the
   screen depending on which setting we are in, e.g. boat, jungle, school
   etc... The idea is to improve visual variety"; ruled "Case screen only,
   per place"; the case's title is no longer in the bar and shows when the
   strip is tapped). Every SettingDef of settings.dart, cats.dart and
   christmas.dart once: the five Detective places the cats share (park,
   city, school, ship, beach) are drawn once, on the Detective sheets. Four
   strips per sheet, 1 column x 4 rows on 16:9, the sheets of one mode
   together so that a mode keeps one palette. To cut when they come
   (docs/Art.md 12.41): each row to assets/art/ui/place_tops/<setting id>.png.

3. `objects_deck`: two deck things for the Ship's Bow and Deck in place of
   the lifeboat (owner, 2026-12-04, problem 79: "for the decks i think we
   shouldn't show boats, maybe for "prova"/"pupa" in Romanian we could use
   different objects that normally stay on the deck, like rope"; ruled "No
   boat; add deck things"). A COIL OF ROPE (one square, one can be on it) and
   an ANCHOR WINCH (one square, blocks), two variants each. 2 x 2 on 1:1; to
   cut like objects_train_3 (cut_objects, folder "objects", `even`) to
   objects/rope_coil.png, _2 and objects/anchor_winch.png, _2. docs/Art.md
   12.42. The data waits for the drawings (GEN-064).
"""

import re
import sys
from pathlib import Path

import sprite_prompts_ruby as ruby

ROOT = Path(__file__).resolve().parents[1]

# The finds of the three modes (lib/engine/story.dart, lib/engine/model.dart
# lostThings): nothing on a strip may look like one (places spec 2.2).
NO_FIND = (
    "NOTHING on a strip may look like a thing a case is about, in ANY mode: no ruby or other "
    "gem, wallet, necklace, crown, pocket watch, painting or framed picture, coin, ring, key "
    "or piggy bank; no mouse, kitten, fish, ball of wool or knitting, toy bird or any bird, "
    "bell of any kind, feather, bag of treats, tin of sardines or sock; no present or parcel "
    "with a ribbon, star of any kind (no starfish, no star on a tree), mitten, candy cane, "
    "snow globe, stocking, wreath, toy train, any toy or drum. The player looks for the find "
    "on the screen, so a find drawn here would mislead.")

# ---------------------------------------------------------------------------
# 1. The X button's icon.
ICONS_SHEET = "ui_icons_4"
ICONS_OWNER = ("owner, 2026-12-04: \"I think we need graphics for the new X button active or "
               "inactive. Maybe the icon should be a pencil drawing an X, to be more clear in "
               "the meaning.\"")
ICONS_GRID = (2, 1)
PENCIL = (
    "a short thick PENCIL lying DIAGONALLY, its blunt end with a small ERASER and a brass "
    "FERRULE at the UPPER RIGHT, its sharpened wooden cone and dark graphite TIP at the "
    "LOWER LEFT, the tip resting on the end of the last stroke of a bold X drawn just below "
    "and left of it: the X is two thick crossed strokes, about HALF the height of the icon, "
    "in the lower left of the cell, the pencil's tip touching the X's upper right end as if it "
    "had just drawn it. The pencil is the BIG shape (it reaches from the upper right corner "
    "area to the X); the X is smaller, so it must never read as the CLOSE icon (a big lone "
    "X in `ui_icons_1`)")
ICONS = [
    ("icon_x_mode", "X MODE OFF (the button not pressed): " + PENCIL + ". Colours QUIET, as "
     "the other icons at rest: the pencil's body CREAM with its one darker cream shade, the "
     "ferrule a muted brass, the eraser a dull pale pink-brown, the wooden cone pale tan; "
     "the X CREAM with the dark outline, like the icons' cream. No marks, no glow"),
    ("icon_x_mode_on", "X MODE ON (the button pressed, the same drawing LIT): the SAME pencil "
     "and the SAME X, the same size and the same place, pixel for pixel the same shapes; only "
     "the colours are BRIGHT, as the hint's light bulb in `ui_icons_1` is lit: the pencil's "
     "body a warm GOLDEN YELLOW (the bulb's gold) with its darker gold shade, the ferrule "
     "bright brass, the eraser brick red (the red of the SOUND OFF bar), and the X BRICK RED "
     "with the dark outline; and THREE short thick straight cream MARKS fanning out from the "
     "pencil's tip towards the upper left, like the rays of the lit bulb, saying \"it is "
     "drawing now\". Nothing else changes"),
]
ICONS_ATTACH = ["ui_icons_1", "ui_icons_2", "ui_icons_3"]


def icon_files():
    return [name for name, _ in ICONS]


def icons_prompt(p):
    cols, rows = ICONS_GRID
    items = [look for _, look in ICONS]
    return (
        p.head("TWO BUTTON ICONS for the game's interface, the same drawing twice, at rest "
               "and pressed,")
        + "WHAT THESE ARE FOR\n\n"
        "The game's buttons have small ICONS instead of words. Each icon is shown about 24 "
        "pixels wide, on a pale paper bar and also on a deep coloured bar (oxblood, caramel "
        "brown or pine green), so it must read on BOTH: a bold simple shape with LIGHT FILLS "
        "and a DARK 2-pixel OUTLINE all the way round. Nothing thin, nothing detailed.\n\n"
        "These two are for the new X BUTTON of the case screen: while it is ON, a tap on a "
        "square of the map puts the player's own CROSS there (a note that nobody stands on "
        "it) instead of a person; while it is OFF, a tap places a person as usual. So the icon "
        "is a PENCIL DRAWING AN X, and the two drawings must be told apart AT ONCE at 24 "
        "pixels: OFF quiet and cream, ON lit in gold and red.\n\n"
        "They join TWENTY ICONS ALREADY DRAWN and in the game. Attach "
        + ", ".join(f"`{a}`" for a in ICONS_ATTACH)
        + " (the three sheets they came on) and MATCH THEM EXACTLY: the same chunky pixels, "
        "the same outline weight, the same cream, the same one darker shade, the same "
        "roundness of corners, each icon centred in its cell and filling about 70% of it. The "
        "pair is drawn like the game's other pairs: SOUND ON and OFF, VIBRATION ON and OFF "
        "(`ui_icons_2`, `ui_icons_3`) are the same object in the same place, only the marks "
        "and colours differ. No button shape, no disc and no square behind an icon.\n\n"
        f"{p.UI_PALETTE}\n\n{p.UI_NO_TEXT}\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT\n\n"
        "(The words in capitals before each colon only say what the drawing means. Write "
        "NOTHING of them on the image.)\n\n"
        f"{p.cells_text(items, cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROW\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- One drawing per cell, centred. NOTHING touches a grid line.\n"
        "- (The X and the marks that the list asks for are drawings and are wanted. Nothing "
        "is written or labelled.)\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background, no pure white "
        "inside a drawing; two icons.\n"
        "- The two drawings have the SAME outline, pixel for pixel, but for the three marks "
        "of ON: laid one over the other, the pencil and the X match.\n"
        "- OFF is cream all over; ON has a golden pencil, a red X and three cream marks.\n"
        "- The pencil is the big shape; the X is smaller and touches its tip; it does not look "
        "like the lone X of CLOSE.\n"
        "- No words anywhere.\n")


# ---------------------------------------------------------------------------
# 2. A top for every place. (id, the place's name in English, what to draw.)
# The base runs the whole length; three to five big motifs on it.
DETECTIVE = [
    ("home", "Home", "a dark wooden SHELF running the whole length, a short cream LACE "
     "curtain VALANCE hanging below it with a scalloped lower edge; on the shelf a potted "
     "green PLANT near each end, a plain TEAPOT and two cups, and a few BOOKS leaning "
     "together (plain spines, no letters)"),
    ("beach", "Beach", "a low band of pale golden SAND with a gently wavy top running the "
     "whole length, a thin pale-blue line of SURF along it; on it a big SCALLOP SHELL, a "
     "spiral CONCH, a small striped BEACH SPADE stuck in the sand, tufts of green MARRAM "
     "GRASS near both ends and a weathered wooden GROYNE POST"),
    ("forest", "Forest", "PINE BRANCHES with dark green needles hanging from the top of the "
     "strip along its whole length, like a fringe; brown PINE CONES hanging from them, a "
     "cluster of FERN fronds rising at each end and one red-capped MUSHROOM with cream "
     "spots at one end"),
    ("city", "City", "a SHOP AWNING running the whole length in muted green and cream "
     "stripes with a scalloped lower edge, its metal rod along the top; an old iron STREET "
     "LAMP with a lit lantern rising at one end and a blank hanging SHOP SIGN on a bracket "
     "(no letters, no picture) at the other; a WINDOW BOX of red geraniums under the awning"),
    ("farm", "Farm", "a weathered wooden FENCE of posts and two rails running the whole "
     "length; a round golden HAY BALE against it at each end, a SHEAF OF WHEAT tied with "
     "twine, two tall SUNFLOWERS leaning over the fence and a tin MILK CHURN"),
    ("school", "School", "a string of plain triangular BUNTING flags in muted red, mustard "
     "and teal swagging along the whole length; below them a long wooden RULER as the base "
     "(its marks plain ticks, NO numbers); three big coloured PENCILS standing upright at "
     "one end like a fence, a green CHALKBOARD corner with a stick of chalk at the other, "
     "an APPLE on the ruler (no letters on anything)"),
    ("train", "Train", "a polished brass LUGGAGE RACK of a railway carriage running the whole "
     "length, its rail and net seen from the front; on it a brown leather SUITCASE with "
     "straps, a round HATBOX and a rolled umbrella; a small round brass carriage LAMP hanging "
     "below it near each end; dark varnished wood PANELLING behind the rack as a thin band"),
    ("ship", "Ship", "a varnished wooden SHIP'S RAIL on short white-and-cream posts running "
     "the whole length, a thick ROPE swagging from post to post; a red-and-cream LIFE RING "
     "hanging on the rail near one end, a dark iron ANCHOR at the other, a COIL OF ROPE on "
     "the deck and a small brass PORTHOLE"),
    ("camp", "Camp", "the scalloped edge of a khaki CANVAS TENT running along the top the "
     "whole length, with GUY ROPES to little wooden pegs; a black CAMPING LANTERN hanging "
     "from it, an enamel MUG hung on a peg, a pair of crossed wooden PADDLES at one end and "
     "pine sprigs at the other"),
    ("hotel", "Hotel", "a deep burgundy velvet VALANCE with a gold FRINGE and two gold "
     "TASSELS hanging from a polished brass RAIL running the whole length; a brass WALL "
     "LAMP with a cream shade near each end, a potted PALM at one end and a brass LUGGAGE "
     "TROLLEY at the other (no bell on any desk, no keys)"),
    ("park", "Park", "a low clipped green HEDGE running the whole length, a black wrought-"
     "iron PARK RAILING with spear-tipped posts along its top; a leafy TREE BRANCH reaching "
     "in from one end, pink ROSE blooms in the hedge and a green wooden PARK BENCH end at "
     "the other end"),
    ("museum", "Museum", "a pale stone classical CORNICE running the whole length, carved "
     "with a simple egg-and-dart MOULDING; a short fluted COLUMN capital at each end, a red "
     "velvet ROPE BARRIER swagging between two brass POSTS below it, and a cream DINOSAUR "
     "SKULL fossil on a plinth in the middle (no picture frame, no crown, no jewel)"),
]
CATS = [
    ("home_cat", "Home", "a wooden CURTAIN ROD running the whole length with a soft peach "
     "GINGHAM valance hanging from it, gathered in soft folds; a sunny WINDOW SILL below with "
     "two potted plants, a pink CUSHION and a steaming TEACUP; warm and cosy"),
    ("farm_cat", "Farm", "the eaves of a warm red BARN running the whole length, golden HAY "
     "poking out from under them; a low wooden FENCE below with a HAY BALE at one end, a "
     "row of SUNFLOWERS and a little wooden WHEELBARROW of pumpkins at the other (no birds, "
     "no weathervane)"),
    ("flowers", "Flower Market", "the scalloped edge of a striped pink-and-cream market "
     "AWNING running along the top the whole length; below it a wooden STALL SHELF with "
     "zinc BUCKETS of TULIPS (red, yellow, pink), a bunch of lavender, a watering can and a "
     "little wooden crate of potted daisies"),
    ("paris", "Paris Crossroads", "a red-and-cream striped BISTRO AWNING with a scalloped "
     "edge running the whole length, a black wrought-iron BALCONY RAIL with curls below it; "
     "red geraniums in a flower box, a round bistro TABLE with a coffee cup and a "
     "CROISSANT at one end, a small dark EIFFEL TOWER silhouette rising at the other"),
    ("flats", "Apartment Building", "a warm brick LEDGE of an apartment building running "
     "the whole length, with three small WINDOW BOXES of herbs and flowers on it, a black "
     "FIRE-ESCAPE railing at one end, a striped deck CHAIR on a roof terrace at the other "
     "and a string of warm round LIGHT BULBS swagging above (no washing on a line)"),
    ("catcafe", "Cat Cafe", "a wooden CAFE SHELF running the whole length with a peach "
     "scalloped valance; on it teacups, a CAKE STAND with a pink cake, a fat round "
     "CUSHION, a sisal SCRATCHING POST at one end and a cat-ear-shaped wicker BASKET "
     "(empty) at the other; paw-print BUNTING swagging above (paw prints only, no cat)"),
    ("rooftops", "Rooftops", "a row of terracotta CHIMNEY STACKS with round chimney pots and "
     "a ridge of roof tiles running the whole length, a thin curl of SMOKE from one pot, "
     "an old TV AERIAL on one stack, a small attic WINDOW (dormer) in the middle and a "
     "flower POT on a ledge (no birds, no washing)"),
]
CHRISTMAS = [
    ("cabin", "Cabin", "the EAVES of a LOG CABIN running the whole length, round logs seen "
     "end-on at both ends, thick SNOW lying on top and ICICLES hanging below; a warm lit "
     "LANTERN hanging from a hook, PINE SPRIGS with cones, and a stack of chopped "
     "FIREWOOD at one end"),
    ("workshop", "Workshop", "a dark wooden TOOL BEAM running the whole length with hanging "
     "TOOLS on pegs (a saw, a hammer, a mallet, a row of chisels), SPOOLS of red and green "
     "RIBBON on a rod, a lit warm LAMP; a frosted window corner with snow at one end (no "
     "toys of any kind, no parcels)"),
    ("stable", "Stable", "the top of a wooden STABLE DOOR and beam running the whole length "
     "with SNOW on its top; golden HAY hanging over the beam, a lucky HORSESHOE (no bell), "
     "a leather HARNESS on a peg, a warm LANTERN, and a pitchfork at one end (no animals)"),
    ("village", "Village", "the snowy ROOFTOPS of little village houses running the whole "
     "length, thick SNOW on every roof, CHIMNEYS with soft curls of smoke, small warm-lit "
     "WINDOWS, a church spire (no bell visible) and an old LAMP POST at one end"),
    ("wintertown", "Winter Town", "the snowy pitched ROOFS of wooden MARKET STALLS running "
     "the whole length, thick snow and icicles on their eaves, a garland of FIR along them "
     "with warm round LIGHTS; GINGERBREAD hearts hanging on ribbons and a steaming pot of "
     "hot CHOCOLATE at one end"),
    ("wintercity", "Winter City", "a snowy city SKYLINE of tall buildings with warm lit "
     "WINDOWS running the whole length, a department store AWNING with snow on it in "
     "front, an iron STREET LAMP and a bus-stop SHELTER roof at the ends (no signs, no "
     "letters)"),
    ("ski", "Ski Slope", "snowy MOUNTAIN PEAKS running the whole length, snow-laden PINE "
     "tops in front; a SKI-LIFT cable crossing with one empty CHAIR hanging from it, and a "
     "pair of crossed SKIS with POLES standing in the snow at one end"),
    ("frozenlake", "Frozen Lake", "a band of pale blue ICE with cracks and snowdrifts "
     "running the whole length, the end of a snowy wooden JETTY at one end, frosted REEDS "
     "and bulrushes, a pair of ICE SKATES hanging by their laces from a post and a small "
     "wooden ROWING BOAT frozen in at the other end (no fish, no rods)"),
    ("grandma", "Grandma's House", "a cosy kitchen SHELF running the whole length with a "
     "red-and-cream CHECKED valance; on it a TEAPOT, a round PIE, a jar of COOKIES and a "
     "warm LAMP; a frosted WINDOW PANE corner with snow at one end and a sprig of HOLLY "
     "with red berries at the other"),
    ("snowtrain", "Snow Train", "the curved ROOF EDGE of a railway carriage running the "
     "whole length, deep red with a gold line, thick SNOW on top and ICICLES below; a row "
     "of frosted round WINDOW TOPS glowing warm, a brass carriage LANTERN at each end and "
     "a puff of white-blue STEAM (no whole train, no engine)"),
    ("winterpark", "Winter Park", "a black iron PARK RAILING running the whole length, every "
     "spear tip capped with SNOW, snowy round BUSHES with red BERRIES below it, a wooden "
     "SLEDGE leaning on it at one end and a snowy PARK BENCH end at the other (no snowman)"),
    ("school_xmas", "School at Christmas", "a red-and-green PAPER CHAIN garland swagging "
     "along the whole length; below it a long wooden RULER as the base (plain ticks, NO "
     "numbers); cut-out paper SNOWFLAKES with six feathery arms (clearly snowflakes, never "
     "stars) hanging on threads, three big coloured PENCILS "
     "standing at one end, a frosted WINDOW corner with snow at the other (no stars)"),
]
MODES = {
    "detective": dict(
        places=DETECTIVE, bar="deep OXBLOOD red (#6B1A22) in Detective mode, and for five "
        "of these places (Beach, City, School, Ship, Park) also a deep CARAMEL brown "
        "(#7A4A2A), since Cats mode uses them too",
        palette="SOBER: the quiet, warm colours of an old detective story, browns, brass, "
        "muted greens, slate blue and cream; few bright spots, nothing loud. Five of these "
        "places are shared with the cosy Cats mode, so keep them warm and friendly, never "
        "gloomy",
        attach=["ui_tops", "ui_panels"]),
    "cats": dict(
        places=CATS, bar="deep CARAMEL brown (#7A4A2A), the colour of Cats mode",
        palette="COSY: warm creams, peach, soft pink, honey, ginger and leaf green, like a "
        "sunny afternoon at home; rounded friendly shapes",
        attach=["ui_tops", "ui_ornaments_cats_2", "ui_panels"]),
    "christmas": dict(
        places=CHRISTMAS, bar="deep PINE green (#24503A), the colour of Christmas mode",
        palette="SNOWY: thick pale blue-white SNOW (never pure white) on tops and edges, "
        "icicles, warm lit windows and lamps, pine green, berry red and gold; cold air, "
        "warm light",
        attach=["ui_tops", "ui_ornaments_christmas", "ui_panels"]),
}
PER_SHEET = 4


def tops_sheets():
    """sheet -> (mode, [place or None] * 4), in the order they are asked."""
    out = {}
    for mode, m in MODES.items():
        places = m["places"]
        for n, at in enumerate(range(0, len(places), PER_SHEET), start=1):
            cells = places[at:at + PER_SHEET]
            out[f"place_tops_{mode}_{n}"] = (mode, cells + [None] * (PER_SHEET - len(cells)))
    return out


TOPS_SHEETS = tops_sheets()

# ---------------------------------------------------------------------------
# 3. Deck things for the Ship (owner, 2026-12-04, problem 79, input/problem79.jpeg:
# a lifeboat drawn in the Bow). Kinds `rope coil` (one can be on it: light and
# low) and `anchor winch` (blocks: full; "dark and full" until the owner's
# "As light as the rest", 2026-12-06), one square each, two
# variants (objects/<name>.png and _2.png, as every one-square object). The
# Ship is a place of Detective and of Cats, so nothing may look like a find of
# either: a coil of rope is the nearest thing to the cats' BALL OF WOOL.
DECK_SHEET = "objects_deck"
DECK_OWNER = ("owner, 2026-12-04: \"for the decks i think we shouldn't show boats, maybe for "
              "\"prova\"/\"pupa\" in Romanian we could use different objects that normally "
              "stay on the deck, like rope\"; ruled \"No boat; add deck things\"")
NOT_WOOL = ("NOT a ball of wool or yarn (it is a FLAT spiral lying on the deck, never a round "
            "ball; thick ROPE with a twisted strand pattern, never thin soft yarn; no knitting "
            "needles), NOT a snake, NOT a round rug or doormat, NOT a basket")
NOT_BOAT = ("NOT a boat or any part of one (no lifeboat, no oars), NOT a cannon or anything "
            "like a weapon, NOT a barrel lying on its side (attach `objects_indoor`: the "
            "game's barrel), NOT the ship's steering wheel")
DECK = [
    ("rope coil", True,
     "COIL OF ROPE, VARIANT 1: a thick ship's ROPE lying COILED FLAT on the deck, seen from "
     "above: three or four big round turns in a neat flat SPIRAL, each turn drawn wide enough "
     "to show the rope's twisted strands as a few slanting marks, the loose END of the rope "
     "lying out to one side and finished with a little whipped tip. LOW and FLAT, no part "
     "standing up; the middle of the spiral plain, a light place where someone could stand. "
     "Warm pale HEMP colour, honey-tan with one darker tan shade. " + NOT_WOOL),
    ("rope coil_2", True,
     "COIL OF ROPE, VARIANT 2: the same flat spiral of thick rope, the same size and view, "
     "drawn in a pale CREAM-WHITE rope (never pure white) with one blue-grey shade and a "
     "thin dark-blue marker strand running along it; its loose end lying out the other way"),
    ("anchor winch", False,
     "ANCHOR WINCH, VARIANT 1: the WINDLASS on a ship's bow that hauls up the anchor chain, "
     "seen from the front and above: a heavy black iron DRUM lying across between two solid "
     "iron SIDE FRAMES bolted to a low square base, a thick iron CHAIN wound round the drum, "
     "a short end of it hanging down in front and ending inside the drawing, a big toothed "
     "GEAR WHEEL on one side and two "
     "crank HANDLES. Heavy, solid and full, filling the square: nobody can be on it. Dark "
     "iron grey with a red-brown base and brass bolt heads. " + NOT_BOAT),
    ("anchor winch_2", False,
     "ANCHOR WINCH, VARIANT 2: the same windlass, the same size and view, painted deep "
     "bottle GREEN with a black drum and a black chain, its gear wheel on the other side, "
     "and a short brass lever instead of the crank handles"),
]
DECK_GRID = (2, 2)
DECK_ATTACH = ["objects_indoor", "objects_long_45", "objects_long_12", "objects_sit"]
DECK_KINDS = [n for name in ("rope coil", "anchor winch")
              for n in (name, name.replace(" ", "_"))]
# The check of settings.dart lets them pass once lib/data/ names them (as
# round 9's setup does for its kinds; this module is imported before setup).
ruby.ONE_KINDS.extend(DECK_KINDS)
# Drawn on an accepted sheet but in no place any more: the lifeboat left the
# Ship (owner, 2026-12-04: "Yes, no boat on any deck"). Its drawing and its
# cell on objects_wide stay; the check of settings.dart lets it pass.
ruby.RETIRED_KINDS = ["lifeboat"]
# Rooms of the plan with fewer than three long kinds by the owner's ruling,
# not for want of a drawing: the open decks without the lifeboat (the rope and
# the anchor are one square each; test/data/mapping_test.dart, fewLong).
ruby.FEW_LONG = ["ship/Deck", "ship/Bow"]


def deck_files():
    return [name.replace(" ", "_") for name, _, _ in DECK]


def deck_prompt(p):
    cols, rows = DECK_GRID
    return (
        p.head(f"{len(DECK)} DRAWINGS OF SHIP'S DECK OBJECTS THAT FILL ONE SQUARE (COIL OF "
               "ROPE, ANCHOR WINCH)")
        + "WHAT THESE ARE FOR\n\n"
        "Each of these fills ONE map cell. The COIL OF ROPE is something a token can be "
        "placed ON (\"She was on a coil of rope\"): it must read as LOW, FLAT and LIGHT, with "
        "a plain middle that leaves room for the token. The ANCHOR WINCH blocks the square (a "
        "suspect can only be beside it): it must read as heavy, solid and in the way, with a "
        "strong silhouette, in medium colours, not dark. Low and flat for one, tall and full "
        "for the other: this is "
        "how the player tells them apart at a glance.\n\n"
        f"These are NEW objects for the open decks of the SHIP, its Bow and its Deck "
        f"({DECK_OWNER}). They take the place of the LIFEBOAT there: draw NO boat. They stand "
        "beside the ship's objects already drawn (the CRATE and BARREL of `objects_indoor`, "
        "the CARGO PALLET and CARGO NET of `objects_long_45`, the LADDER of "
        "`objects_long_12`) and must look as if they came from the same hand: attach "
        + ", ".join(f"`{a}`" for a in DECK_ATTACH)
        + " for the chunky pixels, the dark outline, the flat shading, the light from the "
        "top left, the top-down three-quarter view and the size of a drawing in its cell "
        "(`objects_sit` for how light and low a thing to be ON looks). Few big shapes: each "
        "must be nameable at 40 pixels a square.\n\n"
        + NO_FIND.replace("on a strip", "on these drawings") + "\n\n"
        "VARIANTS. Each object is drawn TWICE; the two drawings of one object are the SAME "
        "KIND of thing, the same size, view and footprint, and the player must read the same "
        "word for both; they differ in colour and in the details listed.\n\n"
        f"WHAT TO DRAW - {cols * rows} CELLS, LEFT TO RIGHT, ROW BY ROW\n\n"
        f"{p.cells_text([look for _, _, look in DECK], cols)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, {cols} COLUMNS x {rows} ROWS\n\n"
        f"{p.grid_text(cols, rows)}\n"
        "- Each drawing is centred in its cell and fills about 80% of the cell's WIDTH, "
        "with a clear white margin on every side. NOTHING touches a grid line (the winch's "
        "chain ends inside its cell).\n"
        "- All drawings share one scale and one viewpoint: seen from the front and "
        "slightly above, as in a classic top-down RPG.\n\n"
        "FINAL CHECK\n\n"
        f"- {cols} x {rows} equal cells, thin black grid, white background; four drawings, "
        "the two coils in the top row, the two winches in the bottom row; no deck or floor "
        "drawn round anything.\n"
        "- The coils are flat spirals of thick twisted rope, light and low: not a ball of "
        "wool, not a rug.\n"
        "- The winches are dark, heavy iron drums with a chain: not a barrel, not a cannon.\n"
        "- No boat anywhere. No pure white inside anything (use cream); dark outlines "
        "everywhere; no text.\n"
        "- Each can be named at 40 pixels.\n")


SHEETS = [ICONS_SHEET, *TOPS_SHEETS, DECK_SHEET]


def check_places():
    """Every SettingDef of the three pack files has one strip, and no strip is
    for a place that is not there (a place added to a pack needs its top)."""
    found = set()
    for name in ("settings", "cats", "christmas"):
        text = (ROOT / "lib" / "data" / f"{name}.dart").read_text(encoding="utf-8")
        found |= set(re.findall(r"SettingDef\(\s*'([a-z_]+)'", text))
    drawn = {pid for m in MODES.values() for pid, _, _ in m["places"]}
    if found != drawn:
        sys.exit(f"place tops: no strip for {sorted(found - drawn)}; "
                 f"a strip for no place: {sorted(drawn - found)}")


def tops_prompt(p, sheet):
    mode, cells = TOPS_SHEETS[sheet]
    m = MODES[mode]
    real = [c for c in cells if c]
    items = [None if c is None else f"{c[1].upper()}: {c[2]}" for c in cells]
    grid = p.WHITE_GRID.format(
        cols=1, rows=PER_SHEET, n=PER_SHEET, ratio="16:9",
        shape_note=("With this aspect ratio a cell is very WIDE and LOW, about seven times "
                    "as wide as it is tall. That is wanted: each cell holds one long strip."))
    empty = len(cells) - len(real)
    return (
        p.head(f"{len(real)} long decorative STRIPS for the top of the game's case screen, one "
               f"for each of {len(real)} places of its {mode.upper()} mode,")
        + "WHAT THESE ARE FOR\n\n"
        "Every case of the game happens in a PLACE (a home, a beach, a ship, a school...). "
        "While the player solves a case, a decorative STRIP runs across the top of the "
        "screen, along the top of the screen's coloured bar, and says at a glance WHERE the "
        "case is: a ship's rail and a life ring for the Ship, pine branches for the Forest. "
        "Tapping it shows the case's title, so it carries no words. It is drawn ONCE across "
        "the full width of a phone, so each strip is about EIGHT times as wide as it is tall "
        "and shows about 45 points tall on the phone: everything on it must be BIG and "
        "simple enough to read at that size. It does not move and covers no text or button.\n\n"
        f"It lies on the bar, whose colour is a {m['bar']}. Everything that is not drawn is "
        "cut away, and the bar shows through between the motifs. So light and middle tones "
        "with a dark outline read best; no large dark areas that would melt into the bar.\n\n"
        "Attach " + " and ".join(f"`{a}`" for a in m["attach"]) + ": the strips of `ui_tops` "
        "(the snow band and the roof-tile band) already lie along the same bar, one per "
        "mode; these are their partners, one per place, and are drawn by the same hand: the "
        "same chunky square pixels, the same dark 1-2 pixel outline, flat shading with one "
        "darker tone, light from the top left. A strip is about 40 art pixels tall.\n\n"
        "HOW EVERY STRIP IS BUILT (the same for all, so that they belong together):\n"
        "- ONE continuous BASE runs the WHOLE length, from the left end to the right end (a "
        "rail, a fence, a shelf, a band of sand or snow, a garland: named for each strip "
        "below). Both its ends are cut STRAIGHT at the strip's two ends, as if it ran on past "
        "the edges of the screen.\n"
        "- On and around that base, THREE TO FIVE BIG MOTIFS that name the place, spread "
        "along the length with room between them, the tallest towards the two ends; never a "
        "crowd of small things (a small thing turns to speckle at phone size).\n"
        "- Seen from the FRONT, as a shelf is seen across a room, NOT from above like the "
        "map's objects. Nothing sticks out of the strip's rectangle.\n"
        "- ONLY the base and the motifs, each with its outline: no sky, no ground, no wall "
        "and no scenery filling the strip behind them, no frame round it.\n"
        "- No people, no faces, no animals: the game's people are drawn as heads, and in "
        "Cats mode the cats are the people, so a face on a strip would read as one of them.\n\n"
        f"PALETTE OF THIS SHEET: {m['palette']}.\n\n"
        f"{NO_FIND}\n\n{p.UI_NO_TEXT}\n\n"
        f"WHAT TO DRAW - {PER_SHEET} CELLS, ONE STRIP PER ROW, TOP TO BOTTOM\n\n"
        "(The place's name in capitals before each colon only says what the strip is for. "
        "Write NOTHING of it on the image.)\n\n"
        f"{p.cells_text(items, 1)}\n\n"
        f"SHEET LAYOUT - ONE IMAGE, 1 COLUMN x {PER_SHEET} ROWS\n\n"
        f"{grid}\n"
        "- (A transparent background instead of the white is fine too; the grid lines stay.)\n"
        "- Each strip lies left to right across its cell, filling the cell's WIDTH but for a "
        "thin white margin at both ends, and about four fifths of its HEIGHT, with white above "
        "and below. NOTHING touches a grid line. One strip per row, never two.\n"
        + ("- The last row stays EMPTY (plain white).\n" if empty else "")
        + "\nFINAL CHECK\n\n"
        f"- 1 column x {PER_SHEET} rows of equal, very wide cells, a thin black line between "
        "every two rows and round the outside; one strip per row"
        + (", the last row empty" if empty else "") + ".\n"
        "- Every strip is about eight times as wide as tall, its base running from end to "
        "end, both ends cut straight.\n"
        "- Three to five big motifs per strip; each place can be named at a glance.\n"
        "- No people, faces or animals; nothing that looks like a find; no pure white; dark "
        "outlines; no text, letters or numbers anywhere (no signs, no labels).\n")


# Refused whole on 2026-12-04 (input/new23, docs/Art.md 12.43b), NOT in
# sprites/ (kept in output/new23_check/held/): asked again under the same
# name, the "Second try" line of all_art_prompts.txt saying why.
TOPS_REFUSED = {
    "place_tops_christmas_3": (
        "every strip was drawn on a BAND OF DARK GREEN painted behind its motifs (the bar's "
        "colour, copied as a filled rectangle), and the lamps and lanterns have soft pale "
        "GLOW discs round them; on the real bar the band shows as a box of another green and "
        "the glows as pale blots"),
}
# Refused again on 2026-12-05 (input/new24, docs/Art.md 12.45; owner: "Refuse
# both, re-ask"; held in output/new24_check/held/): a third try.
TOPS_REFUSED_AGAIN = {
    "place_tops_christmas_3": (
        "four generic Christmas garlands came back (a mantel garland with bows and baubles, "
        "a curtain rod with stars and stockings, a snowy plank with a wreath, a paper "
        "swag with nutcrackers and gingerbread men), none of the four places asked, and "
        "with things the list forbids: stars, stockings, a wreath, and figures with faces"),
}
TOPS_RETRY = (
    "THIS IS A SECOND TRY. The first try (input/new23, 2026-12-04) was REFUSED: {why}. This "
    "time: NOTHING behind the motifs, no band, no strip of colour, no rectangle of the bar's "
    "green: the background inside every cell is plain WHITE (or transparent) right up to the "
    "outlines of the motifs, so that the real bar shows through between them. No glow, no "
    "halo, no light disc round any lamp: a lit lamp is shown by its warm yellow glass only. "
    "The other sheets of this set (attached as models if you have them) came back right: "
    "match them.")


def prompts(p):
    check_places()
    out = {ICONS_SHEET: icons_prompt(p),
           **{sheet: tops_prompt(p, sheet) for sheet in TOPS_SHEETS},
           DECK_SHEET: deck_prompt(p)}
    for sheet, why in TOPS_REFUSED.items():
        head = "WHAT THESE ARE FOR\n\n"
        retry = TOPS_RETRY.format(why=why)
        if sheet in TOPS_REFUSED_AGAIN:
            retry = retry.replace(
                "THIS IS A SECOND TRY. The first try", "THIS IS A THIRD TRY. The first try"
            ).replace(" This time:", " The second try (input/new24, 2026-12-05) was REFUSED "
                      "too: " + TOPS_REFUSED_AGAIN[sheet] + ". Draw EXACTLY the four places "
                      "listed below, each with its own base and motifs as written, and "
                      "nothing of the forbidden list. This time:", 1)
        out[sheet] = out[sheet].replace(head, head + retry + "\n\n", 1)
    return out


TOPS_OWNER = ("owner, 2026-12-04: \"in cat mode, christmas mode and detective mode we should "
              "have a separate decoration at the top of the screen depending on which setting "
              "we are in ... The idea is to improve visual variety\"; ruled \"Case screen "
              "only, per place\"")


def notes(p):
    """sheet -> (why, ask for) for all_art_prompts.txt."""
    out = {
        ICONS_SHEET: (
            f"New ({ICONS_OWNER}): the X button of the case screen, a pencil drawing an X, "
            "OFF (cream) and ON (lit: golden pencil, red X). Cut to ui/icon_x_mode.png and "
            "ui/icon_x_mode_on.png, 128 x 128, as the other icons.",
            "a 16:9 image, 2 x 1 equal cells; attach sprites/"
            + ", ".join(f"{a}.png" for a in ICONS_ATTACH)),
    }
    for sheet, (mode, cells) in TOPS_SHEETS.items():
        real = [c for c in cells if c]
        out[sheet] = (
            f"New ({TOPS_OWNER}): the top strip of the case screen for "
            + ", ".join(c[1] for c in real) + f" ({mode.capitalize()} mode), one per row. "
            "Each row is cut to its drawing, to ui/place_tops/"
            + ", ".join(f"{c[0]}.png" for c in real) + " (docs/Art.md 12.41).",
            f"a 16:9 image, 1 x {PER_SHEET} equal cells, one long strip per row; attach "
            "sprites/" + ", ".join(f"{a}.png" for a in MODES[mode]["attach"]))
    for sheet, why in TOPS_REFUSED.items():
        first, how = out[sheet]
        out[sheet] = ("SECOND TRY, refused on 2026-12-04 (input/new23). " + first, how,
                      f"first try (input/new23): {why}.")
        if sheet in TOPS_REFUSED_AGAIN:
            first, how, before = out[sheet]
            out[sheet] = (first.replace("SECOND TRY, refused on 2026-12-04 (input/new23)",
                                        "THIRD TRY, refused twice (input/new23 on 2026-12-04, "
                                        "input/new24 on 2026-12-05)"), how,
                          f"{before.rstrip('.')}; second try (input/new24): "
                          f"{TOPS_REFUSED_AGAIN[sheet]}.")
    out[DECK_SHEET] = (
        f"New for the SHIP's Bow and Deck ({DECK_OWNER}): a COIL OF ROPE (one can be on it) "
        "and an ANCHOR WINCH (blocks), one square each, two variants, in place of the "
        "lifeboat there. Cut to objects/rope_coil.png, _2 and objects/anchor_winch.png, _2 "
        "(docs/Art.md 12.42).",
        p.sheet_size(*DECK_GRID) + "; attach sprites/"
        + ", ".join(f"{a}.png" for a in DECK_ATTACH))
    return out


FIRST_TEXT = ("Then, new (owner, 2026-12-04): the X button's icon, a pencil drawing an X, off "
              "and on; and a decorative top strip for the case screen for EVERY place of the "
              f"three modes ({sum(len(m['places']) for m in MODES.values())} strips on "
              f"{len(TOPS_SHEETS)} sheets: Detective, then Cats, then Christmas). Last, two "
              "deck things for the Ship's Bow and Deck instead of the lifeboat, a coil of rope "
              "and an anchor winch (owner, 2026-12-04: \"No boat; add deck things\").")
