"""The X button's icon and the place tops (owner, 2026-12-04; docs/Art.md 12.41,
12.43b), cut by tool/cut_sheets.py through tool/cut_sheets_ruby.py, which
passes the cutter in as `c`. Kept apart because cut_sheets.py and
cut_sheets_round9.py near their line caps.

  sprites/ui_icons_4.png -> assets/art/ui/icon_x_mode.png, icon_x_mode_on.png
                (2 x 1, `even`, 128 x 128, as ui_icons_3)
  sprites/place_tops_<mode>_<n>.png (1 column x 4 rows)
                -> assets/art/ui/place_tops/<setting id>.png, 768 px wide,
                   and assets/art/ui/place_tops/place_tops.json

How a place sheet is cut (12.41, "To cut when they come"):
- the rows from the horizontal lines near an even split (`even_cells`): a
  rail, a shelf or a ruler is a long straight dark line and must not pass for
  a grid line;
- each row's drawing cropped to its alpha box (inset from the grid lines);
- scaled to STRIP_WIDTH pixels wide with nearest-neighbour, its height
  following its own ratio (never stretched);
- an empty row (the fourth of place_tops_cats_2) skipped;
- each strip's ratio printed, with a warning outside 6:1 to 11:1;
- place_tops.json: {id: {"width": w, "height": h}} for every strip on disk,
  so that the app knows each strip's height before it is drawn.

A strip the owner (or the agent) refused is named in TOPS_REFUSED and not cut:
its row stays a hole until a second try comes. A sheet that is not in
sprites/ is skipped.
"""

import json

STRIP_WIDTH = 768
RATIO_LOW, RATIO_HIGH = 6.0, 11.0
FOLDER = "ui/place_tops"
# A row whose drawing covers less than this share of the row is empty: a
# stray pixel of the grid line must not make a strip.
EMPTY_SHARE = 0.01

# (sheet, setting id) -> why it was refused; the row is not cut. Filled by
# the judging of input/new23 (docs/Art.md 12.43b).
TOPS_REFUSED = {}


def round10(c):
    return c.prompts.round6.round9.round10


def cut_x_icons(c):
    """ui_icons_4 -> ui/icon_x_mode.png, icon_x_mode_on.png, 128 x 128,
    fitted as the icons of ui_icons_3 are. `even`: the pencil's long straight
    sides must not pass for grid lines."""
    r = round10(c)
    if not (c.SPRITES / f"{r.ICONS_SHEET}.png").exists():
        return 0
    cols, rows = r.ICONS_GRID
    return c.cut_objects(r.ICONS_SHEET, r.icon_files(), cols, rows, folder="ui", even=True)


def strip_of(c, im, box):
    """The drawing of one row of a place sheet, or None for an empty row."""
    found = c.drawing_box(im, box, inset=8)
    if found is None:
        return None
    piece = im.crop(found)
    alpha = piece.getchannel("A").point(lambda a: 255 if a > 40 else 0)
    x0, y0, x1, y1 = box
    if sum(alpha.histogram()[255:]) < EMPTY_SHARE * (x1 - x0) * (y1 - y0):
        return None
    return piece


def scaled(piece):
    from PIL import Image
    height = max(1, round(piece.height * STRIP_WIDTH / piece.width))
    return piece.resize((STRIP_WIDTH, height), Image.NEAREST)


def cut_tops_sheet(c, sheet, places, write=True):
    """[(id, strip at STRIP_WIDTH, ratio)] of one sheet; written unless `write`
    is False (the check of a batch before the real cut)."""
    im = c.load(sheet)
    if im is None:
        return []
    c.must_be_cut_out(im, sheet)
    grid = c.even_cells(im, 1, len(places))
    out = []
    for (box,), place in zip(grid, places):
        if place is None:
            continue
        pid = place[0]
        if (sheet, pid) in TOPS_REFUSED:
            print(f"     {sheet}: {pid} NOT cut: {TOPS_REFUSED[(sheet, pid)]}")
            continue
        piece = strip_of(c, im, box)
        if piece is None:
            print(f"     {sheet}: the row of {pid} is empty; NOT cut")
            continue
        ratio = piece.width / piece.height
        warn = "" if RATIO_LOW <= ratio <= RATIO_HIGH else (
            f"  WARNING: outside {RATIO_LOW:g}:1 to {RATIO_HIGH:g}:1")
        print(f"     {sheet}: {pid} {piece.width} x {piece.height}, ratio {ratio:.2f}:1{warn}")
        strip = scaled(piece)
        if write:
            c.save(strip, FOLDER, pid)
        out.append((pid, strip, ratio))
    return out


def write_table(c):
    """place_tops.json from the strips on disk."""
    from PIL import Image
    folder = c.ART / FOLDER
    if not folder.exists():
        return
    table = {}
    for path in sorted(folder.glob("*.png")):
        with Image.open(path) as im:
            table[path.stem] = {"width": im.width, "height": im.height}
    c.extra.write_text(folder / "place_tops.json", json.dumps(table, indent=2) + "\n")


def cut_place_tops(c):
    done = 0
    for sheet, (_, places) in round10(c).TOPS_SHEETS.items():
        if (c.SPRITES / f"{sheet}.png").exists():
            done += len(cut_tops_sheet(c, sheet, places))
    if done:
        write_table(c)
    return done


def cut_shops(c):
    """The one-square sheets of tool/sprite_prompts_round11.py (owner,
    2026-12-05: "New shop objects" and the room audit's "Approve all";
    docs/Art.md 12.46): objects_<tag>_<n> -> objects/<name>.png and _2.png,
    4 x 2 or 4 x 3 cells, an empty cell skipped. `even`, as the deck things'
    sheet: shelves and counters have long straight edges. New files only.
    (Their long sheets are LONG_SHEETS entries, cut by cut_long_sheet.)"""
    r = c.prompts.round6.round9.round11
    done = 0
    for sheet, (_, _, cols, rows) in r.ONE_SHEETS.items():
        if (c.SPRITES / f"{sheet}.png").exists():
            done += c.cut_objects(sheet, r.one_files(sheet), cols, rows, even=True)
    return done


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-04: the X button's icon": cut_x_icons(c),
            "2026-12-04: the place tops": cut_place_tops(c),
            "2026-12-05: the shop and room objects of one square": cut_shops(c)}
