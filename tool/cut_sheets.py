"""Cut the accepted art sheets in sprites/ into the game's assets.

  sprites/objects_sit.png      -> assets/art/objects/<name>.png   128 x 128
  sprites/objects_indoor.png   -> assets/art/objects/<name>.png
  sprites/objects_outdoor.png  -> assets/art/objects/<name>.png
                                  (and door.png, window.png)
  sprites/objects_wide.png     -> assets/art/wide/<name>.png      256 x 128
  sprites/people.png           -> assets/art/people/<name>.png    128 x 128
  sprites/cats.png             -> assets/art/cats/<name>.png      (when it exists)
  sprites/things.png           -> assets/art/things/<name>.png    (when it exists;
                                  then add assets/art/things/ to pubspec.yaml)
  sprites/terrain.png          -> assets/art/floors/<name>.png    128 x 128
  sprites/christmas_people.png -> assets/art/christmas/<name>.png (when it exists;
                                  then add assets/art/christmas/ to pubspec.yaml)
  sprites/christmas_objects.png, christmas_wide.png, christmas_terrain.png
                               -> objects/, wide/ and floors/ beside the others
  sprites/heads_women_1.png, heads_women_2.png, heads_men_1.png, heads_men_2.png,
  heads_victims.png            -> assets/art/people_heads/<name>.png    128 x 128
                                  (anna.png ... zak.png, vera.png ... val.png;
                                  victim.png, the lilac head, retired)
  sprites/heads_cats_1.png, heads_cats_2.png, and over them heads_cats_3.png,
  heads_cats_4.png (the same cats without bows); heads_mice.png
                               -> assets/art/cats_heads/woman_01.png ... man_12.png,
                                  mouse_<name>.png, victim.png (the first mouse)
  sprites/heads_christmas.png, and over it heads_christmas_2.png (bare,
  with four reindeer)          -> assets/art/christmas_heads/<name>.png
  sprites/overlays.png, overlays_2.png, overlays_3.png, and over them
  overlays_4.png, overlays_5.png (hats and scarves drawn as worn on a
  mannequin head, which is erased)
                               -> assets/art/overlays/hat_01.png ...,
                                  glasses_01.png ..., scarf_01.png ...
                                  (and the six of the first sheet under
                                  their first names, people_hat.png ...);
                                  not the pieces of OVERLAY_UNUSABLE
  sprites/objects_nature.png, objects_shelf.png
                               -> assets/art/objects/pine_tree.png ...,
                                  shelf.png (over the one of objects_indoor)
  sprites/christmas_lost.png, christmas_lost_2.png
                               -> assets/art/christmas/lost_<thing>.png
  sprites/floor_festive_carpet.png
                               -> assets/art/floors/festive_carpet.png, over
                                  the carpet of the christmas_terrain sheet,
                                  if it passes its checks
  sprites/objects_long.png     -> assets/art/wide/<name>.png: 256 x 128 for two
                                  squares, 384 x 128 for three, 256 x 256 for
                                  an L (its top-right quarter empty)
  sprites/objects_long_2.png ... -> assets/art/wide/<name>_h1.png, _h2 (lying),
                                  _v1, _v2 (standing: 128 wide), and for an L
                                  _ne1, _nw1, _se1, _sw1, _ne2 ... (the letters
                                  name the empty quarter); a fence and a
                                  hedge have both kinds; not the drawings
                                  of LONG_UNUSABLE
  sprites/places_objects_1.png, places_objects_2.png, places_wide.png
                               -> objects/ and wide/ beside the others
  sprites/objects_waiting.png  -> assets/art/objects/basket.png, waterfall.png,
                                  clock.png, ski_lift.png (the places that
                                  wait, 2026-12-01; prompts.WAITING_ONE); the
                                  long objects of those places are on
                                  objects_long_36 to _39 (prompts.WAITING_SHEETS)
  sprites/objects_stall.png    -> assets/art/objects/stall.png, over the one
                                  of christmas_objects (only if the owner says
                                  yes to the stall drawn again)
  sprites/objects_variants_1.png ... _7.png
                               -> assets/art/objects/<name>_2.png, the second
                                  variant of every one-square object of the
                                  packs, and bookshelf.png, bookshelf_2.png
                                  (2026-12-01; prompts.variants)
  sprites/objects_long_40.png  -> assets/art/wide/service_counter_h1.png, _v1,
                                  _h2, _v2 and service_counter.png; _42 the
                                  same for kitchen_worktop (2026-12-02)
  sprites/objects_long_45.png ... _51.png, objects_ball_basket.png
                               -> wide/<name>_h1 ... _v2.png, objects/ball_basket.png,
                                  _2.png: the rooms left thin (docs/Art.md 12.20, 12.21)
  sprites/floor_tile.png       -> assets/art/floors/tile.png, over the tile of
                                  the terrain sheet, if it passes its check
  sprites/ui_magnifier.png, ui_icons_1.png, ui_icons_2.png, ui_marks.png,
  ui_panels.png, ui_solved.png -> assets/art/ui/ (see cut_magnifier and the
                                  note above it), with ui/panels.json
  sprites/icon.png             -> the Android launcher icons
  the ruby round (2026-12-02)  -> tool/cut_sheets_ruby.py: things_2, things_3,
                                  objects_cats_1, _2, objects_christmas_redraw,
                                  floor_roof_tiles, icon_ruby (wins over icon.png),
                                  feature_graphic_ruby; objects_long_55 to _59 above

A sheet that is not in sprites/ is skipped, never an error.

Which drawing is in which cell is not listed here: it is read from
write_sprite_prompts.py, the file that asked for the sheet, so the two cannot
disagree.

How a sheet is cut (lessons from pushy's cutter):

- Grid lines are FOUND, never assumed: a row or column of the image that is a
  line for most of its length. Generated sheets drift by a few pixels.
- A sheet arrives transparent (what is left in a cell is the drawing), on
  WHITE or on solid BLACK; the last two are cleared here (see ON_WHITE and
  ON_BLACK below). Until 2026-12-01 a sheet on white was refused.
- An object is cropped to its drawing and fitted into its tile, so every
  object fills its square. People are different: all tokens are cropped with
  the SAME box, so they keep one size and stand on one line.
- Heads and the pieces laid on them (hat, glasses, scarf) are different
  again: each is moved and scaled onto one chart, a head by its eyes, a
  piece by its kind (prompts.HEAD_TEMPLATE; cut_heads, cut_overlays). The
  game then lays tile on tile. Every tile is measured afterwards and the
  cut FAILS when an anchor is more than 5% of the tile off the chart
  (registered; the table goes to output/shots/art_round3/registration.txt).
- Floors are cut inside the magenta lines, a few pixels in, so no magenta
  fringe is left.

Needs Pillow and numpy.

Usage:  py -3 tool/cut_sheets.py
"""

import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageChops

sys.path.insert(0, str(Path(__file__).resolve().parent))
import write_sprite_prompts as prompts  # noqa: E402
import cut_sheets_extra as extra  # noqa: E402  (atomic writes, ornaments; 2026-12-02)
import cut_sheets_ruby as ruby  # noqa: E402  (the ruby round's sheets, docs/Art.md 12.24)

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "sprites"
ART = ROOT / "assets" / "art"
TILE = 128

PEOPLE = ["woman", "woman_hat", "woman_glasses", "woman_hat_glasses",
          "man", "man_hat", "man_glasses", "man_hat_glasses",
          "victim", "unknown", "caught", None]
CATS = PEOPLE[:8] + ["victim", "unknown", "caught", "paw"]

# Stopgaps until the owner's new sheets arrive (asked for on 2026-11-26; the
# new prompts ask for the real thing). Remove each with its sheet.
# A floor darker than this (mean brightness, 0-255) hides the pawns and the
# objects on it; such a floor is lightened to LIFT_TO. docs/Art.md section 2.
MIN_FLOOR_LIGHT = 115
LIFT_TO = 128

ICON_SIZES = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}


def file_name(name):
    return name.replace(" ", "_")


def runs(flags):
    """[(start, end)] of the stretches where flags is true."""
    out, start = [], None
    for i, f in enumerate(flags):
        if f and start is None:
            start = i
        elif not f and start is not None:
            out.append((start, i))
            start = None
    if start is not None:
        out.append((start, len(flags)))
    return out


def find_lines(im, is_line, share=0.5):
    """The grid lines of a sheet: (columns, rows), each a list of (start, end).

    A column is a line when more than `share` of its pixels are line pixels.
    The image is sampled, which is enough to find a line and much faster."""
    w, h = im.size
    px = im.load()
    step = 4
    cols = [sum(is_line(px[x, y]) for y in range(0, h, step)) > share * h / step
            for x in range(w)]
    rows = [sum(is_line(px[x, y]) for x in range(0, w, step)) > share * w / step
            for y in range(h)]
    return runs(cols), runs(rows)


def gaps(lines, size):
    """The stretches between lines, counting the image edges as lines."""
    edges = [(0, 0)] + lines + [(size, size)]
    return [(a[1], b[0]) for a, b in zip(edges, edges[1:]) if b[0] - a[1] > size // 20]


def is_black(p):
    return p[3] > 128 and p[0] < 60 and p[1] < 60 and p[2] < 60


def is_magenta(p):
    return p[0] > 180 and p[1] < 110 and p[2] > 180


def cells_of(im, is_line, cols, rows, name, share=0.5):
    if name in ON_BLACK:
        return grey_cells(name, cols, rows)
    vertical, horizontal = find_lines(im, is_line, share)
    xs, ys = gaps(vertical, im.size[0]), gaps(horizontal, im.size[1])

    def without_margin(spans, want):
        # A sheet whose frame stands inside the image has a margin outside
        # it, which is not a cell (objects_long_13, 2026-12-01: a margin of
        # 6% above and below its frame counted as two more rows). Outer
        # stretches less than half as large as the usual one are dropped.
        spans = list(spans)
        while len(spans) > want:
            usual = sorted(b - a for a, b in spans)[len(spans) // 2]
            if spans[0][1] - spans[0][0] < usual / 2:
                spans.pop(0)
            elif spans[-1][1] - spans[-1][0] < usual / 2:
                spans.pop()
            else:
                break
        return spans

    xs, ys = without_margin(xs, cols), without_margin(ys, rows)
    if len(xs) != cols or len(ys) != rows:
        sys.exit(f"{name}: expected {cols} x {rows} cells, found {len(xs)} x {len(ys)}. "
                 "Are the grid lines drawn and unbroken?")
    return [[(x0, y0, x1, y1) for x0, x1 in xs] for y0, y1 in ys]


def cells_by_row(im, is_line, cols, rows, name, share=0.5):
    """The cells of a sheet whose rows are split each its own way
    (objects_long_fine_4, input/new21, 2026-12-04: the lying air mattresses
    came in wider cells than the standing ones, and row 2 was split evenly):
    the rows from the lines near an even split (the mattresses' lower edges
    line up and passed for a line), the columns of each row from the lines
    of that row alone."""
    grid = []
    for _, y0, _, y1 in (r[0] for r in even_cells(im, 1, rows)):
        band = im.crop((0, y0, im.size[0], y1))
        xs = gaps(find_lines(band, is_line, share)[0], im.size[0])
        if len(xs) != cols:
            sys.exit(f"{name}: expected {cols} cells in a row, found {len(xs)}.")
        grid.append([(x0, y0, x1, y1) for x0, x1 in xs])
    return grid


# ---------------------------------------------------------------------------
# Sheets that come on BLACK (2026-12-01: the image tool returned every sheet
# of that day on a solid black background with thin grey lines, not on white
# with black lines, and nobody removed the background by hand). Such a sheet
# is opaque and its rim is black; `load` clears its background itself.
#
# - The grid lines are thin and grey and need not be straight to the pixel.
#   A line is a long thin run of pixels that are not black (`thin_lines`).
#   Lines are cleared first; the cells are read from the lines near where an
#   even split puts them, and from the even split itself where no line is
#   found (`grey_cells`, which says which it used).
# - The background is what is black AND reachable from the rim of the sheet
#   through black. Dark hair, a black cat and a dark hat are not eaten: they
#   are closed in by an outline that is dark but not black (the background
#   measured 0 with a little noise up to 8 of 255). BLACK is the limit.
# - A black patch closed in by a drawing is background too when it is large:
#   the inside of a lens, the middle of a wreath, the gap between a plait
#   and a neck. A small one is left: it may be a pupil.

BLACK = 12        # a pixel no channel of which is above this is background
LIT = 4           # a pixel of a grid line is above this
ON_BLACK = {}     # sheet name -> (line mask, width, height) for grey_cells


def regions(mask):
    """The connected regions of a boolean array: a list of dicts with the
    area, the box [x0, y0, x1, y1], whether the region touches the rim of
    the array, and its runs [(y, x0, x1)]. Four-connected."""
    h, w = mask.shape
    parent, info = [], []

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    previous = []
    for y in range(h):
        row = mask[y]
        if not row.any():
            previous = []
            continue
        d = np.diff(np.concatenate(([0], row.astype(np.int8), [0])))
        current, j = [], 0
        for x0, x1 in zip(np.flatnonzero(d == 1).tolist(), np.flatnonzero(d == -1).tolist()):
            i = len(parent)
            parent.append(i)
            info.append((y, x0, x1))
            while j < len(previous) and previous[j][1] <= x0:
                j += 1
            k = j
            while k < len(previous) and previous[k][0] < x1:
                a, b = find(i), find(previous[k][2])
                if a != b:
                    parent[a] = b
                k += 1
            current.append((x0, x1, i))
        previous = current
    out = {}
    for i, (y, x0, x1) in enumerate(info):
        r = out.setdefault(find(i), dict(area=0, box=[x0, y, x1, y + 1], rim=False, runs=[]))
        r["area"] += x1 - x0
        b = r["box"]
        b[0], b[1], b[2], b[3] = min(b[0], x0), min(b[1], y), max(b[2], x1), max(b[3], y + 1)
        r["rim"] = r["rim"] or y in (0, h - 1) or x0 == 0 or x1 == w
        r["runs"].append((y, x0, x1))
    return list(out.values())


def thin_lines(lit, drawn=None):
    """Where a sheet has its grid lines: every long, thin run of line
    pixels, lying or upright. `lit` is a boolean array of what could be a
    line, `drawn` one of everything that is drawn (the same, when not
    given). A run is long from 8% of the sheet; it is thin when nothing is
    drawn 9 pixels to either side of most of it. Where a drawing crosses a
    line the drawing is kept: there something is drawn on both sides."""
    drawn = lit if drawn is None else drawn

    def lying(a, around):
        h, w = a.shape
        out = np.zeros_like(a)
        need = max(40, round(0.08 * w))
        for y in range(h):
            row = a[y]
            if row.sum() < need:
                continue
            d = np.diff(np.concatenate(([0], row.astype(np.int8), [0])))
            above = around[y - 9] if y >= 9 else np.zeros(w, bool)
            below = around[y + 9] if y + 9 < h else np.zeros(w, bool)
            for x0, x1 in zip(np.flatnonzero(d == 1).tolist(),
                              np.flatnonzero(d == -1).tolist()):
                if x1 - x0 < need:
                    continue
                if above[x0:x1].mean() < 0.35 and below[x0:x1].mean() < 0.35:
                    out[y, x0:x1] = ~(above[x0:x1] & below[x0:x1])
        return out
    return lying(lit, drawn) | lying(lit.T, drawn.T).T


def without_black(im, name):
    """`im`, a sheet drawn on black, with its lines and background clear."""
    a = np.asarray(im.convert("RGB"))
    top = a.max(axis=2)
    lines = thin_lines(top > LIT)
    # A line has a soft edge: clear two pixels more on either side.
    wide = lines.copy()
    for step in (1, 2):
        wide[step:, :] |= lines[:-step, :]
        wide[:-step, :] |= lines[step:, :]
        wide[:, step:] |= lines[:, :-step]
        wide[:, :-step] |= lines[:, step:]
    dark = (top <= BLACK) | wide
    h, w = dark.shape
    # A hole must be this large to be background: a pupil is smaller.
    hole = max(30, round(0.00002 * w * h))
    alpha = np.full((h, w), 255, np.uint8)
    for r in regions(dark):
        if r["rim"] or r["area"] >= hole:
            for y, x0, x1 in r["runs"]:
                alpha[y, x0:x1] = 0
    alpha[wide] = 0
    out = im.convert("RGBA")
    out.putalpha(Image.fromarray(alpha))
    ON_BLACK[name] = (lines, w, h)
    return out


def grey_cells(name, cols, rows):
    """The cells of a sheet on black: between its grid lines where they are
    found near an even split, else the even split."""
    lines, w, h = ON_BLACK[name]

    def spans(share, size, parts):
        found = runs([s > 0.3 for s in share])
        out, guessed = [(0, 0)], 0
        for k in range(1, parts):
            want = size * k / parts
            near = [r for r in found if abs((r[0] + r[1]) / 2 - want) < 0.03 * size]
            if near:
                out.append((near[0][0], near[-1][1]))
            else:
                out.append((round(want), round(want)))
                guessed += 1
        return out + [(size, size)], guessed

    xs, gx = spans(lines.mean(axis=0), w, cols)
    ys, gy = spans(lines.mean(axis=1), h, rows)
    how = ("grid lines found" if gx + gy == 0 else
           f"{gx + gy} of {cols + rows - 2} grid lines not found, an even split used there")
    print(f"     {name}: on black, {how}")
    pad = 3
    return [[(x0[1] + pad, y0[1] + pad, x1[0] - pad, y1[0] - pad)
             for x0, x1 in zip(xs, xs[1:])] for y0, y1 in zip(ys, ys[1:])]


# ---------------------------------------------------------------------------
# Sheets that come on WHITE (2026-12-01, the second batch, input/new6: all
# but one of sixteen sheets came back opaque, on the white the prompts ask
# for, with black grid lines; the first batch had come back transparent).
# Until then such a sheet was refused and its background had to be removed
# by hand. Now `load` clears it:
#
# - Background is what is WHITE and belongs to a large white region: a cell
#   of the grid, the margin round the sheet, the gutter between two frames.
#   The grid lines stay; the cells are found from them as on any sheet.
# - A white patch closed in by a drawing is background too when it is
#   large: the inside of a lens, the gap between a plait and a neck, the
#   empty quarter inside a corner piece. A small one is left: it may be the
#   light in an eye or a tooth. (The prompts forbid pure white inside a
#   drawing; cream hair and snow measured below WHITE.)
# - The soft edge between a drawing and the white is cleared with it: a
#   pale pixel within two pixels of background goes too, so no white halo
#   is left round a head on a dark ring.
#
# The mouse sheet has a thick black frame, so its RIM is black although it
# is a sheet on white: a sheet is on white when a third of it is white,
# and that is asked first.

WHITE = 244       # a pixel every channel of which is at least this is white
PALE = 205        # the soft edge next to white is at least this
ON_WHITE = set()  # the sheets that were cleared of white, for the report


def without_white(im, name):
    """`im`, a sheet drawn on white, with its background clear."""
    a = np.asarray(im.convert("RGB"))
    low = a.min(axis=2)
    white = low >= WHITE
    h, w = white.shape
    # A hole must be this large to be background: the light in an eye and a
    # tooth are smaller (they measured up to 0.00007 of the sheet).
    hole = max(60, round(0.00012 * w * h))
    if name.startswith("heads_"):
        # On a head nothing closed in is background (hair hangs free of the
        # neck), and white hair has pure white lights in it as large as a
        # gap between two pickets: Santa lost a patch of his hair to the
        # rule above. So on head sheets only a very large hole is cleared.
        hole = round(0.0006 * w * h)
    clear = np.zeros((h, w), bool)
    for r in regions(white):
        if r["rim"] or r["area"] >= hole:
            for y, x0, x1 in r["runs"]:
                clear[y, x0:x1] = True
    near = clear.copy()
    for step in (1, 2):
        near[step:, :] |= clear[:-step, :]
        near[:-step, :] |= clear[step:, :]
        near[:, step:] |= clear[:, :-step]
        near[:, :-step] |= clear[:, step:]
    clear |= near & (low >= PALE)
    out = im.convert("RGBA")
    out.putalpha(Image.fromarray(np.where(clear, 0, 255).astype(np.uint8)))
    ON_WHITE.add(name)
    return out


def load(name):
    path = SPRITES / f"{name}.png"
    if not path.exists():
        return None
    im = Image.open(path).convert("RGBA")
    if im.getchannel("A").getextrema()[0] == 255:
        rgb = np.asarray(im.convert("RGB"))[::4, ::4]
        if (rgb.min(axis=2) >= WHITE).mean() > 0.33:
            return without_white(im, name)
        grey = np.asarray(im.convert("L"))
        rim = np.concatenate((grey[:4].ravel(), grey[-4:].ravel(),
                              grey[:, :4].ravel(), grey[:, -4:].ravel()))
        if np.median(rim) <= BLACK:
            im = without_black(im, name)
    return im


def drawing_box(im, box, inset=6):
    """The box of what is drawn inside a cell, or None for an empty cell."""
    x0, y0, x1, y1 = box
    cell = im.crop((x0 + inset, y0 + inset, x1 - inset, y1 - inset))
    alpha = cell.getchannel("A").point(lambda a: 255 if a > 40 else 0)
    found = alpha.getbbox()
    if found is None:
        return None
    return (x0 + inset + found[0], y0 + inset + found[1],
            x0 + inset + found[2], y0 + inset + found[3])


def fit(piece, width, height, pad=2):
    """`piece` scaled to fit a transparent width x height tile, centred."""
    scale = min((width - 2 * pad) / piece.width, (height - 2 * pad) / piece.height)
    size = (max(1, round(piece.width * scale)), max(1, round(piece.height * scale)))
    small = piece.resize(size, Image.LANCZOS)
    extra.note_source(piece, scale)  # its art pixel, for save_png (2026-12-04)
    tile = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    tile.alpha_composite(small, ((width - size[0]) // 2, (height - size[1]) // 2))
    return tile


def must_be_cut_out(im, name):
    if im.getchannel("A").getextrema()[0] > 0:
        sys.exit(f"{name}: the sheet has no transparent pixels. Remove its white "
                 "background first (the grid lines stay).")


def save(tile, folder, name):
    extra.save_png(tile, ART / folder / f"{file_name(name)}.png")  # atomic


def cut_objects(sheet, names, cols=4, rows=3, folder="objects", even=False):
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    if (cols, rows) == (1, 1):
        # One drawing alone has no grid, and no lines are looked for: the
        # dark upright of a shelf passed for a grid line (2026-12-01).
        grid = [[(0, 0, im.width, im.height)]]
    elif even:
        # The wire of the ball baskets ran from top to bottom and passed for
        # grid lines (input/new14, 2026-12-02): lines only near an even split.
        grid = even_cells(im, cols, rows)
    else:
        grid = cells_of(im, is_black, cols, rows, sheet)
    done = 0
    for i, name in enumerate(names):
        if name in (None, "-"):
            continue
        box = drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            sys.exit(f"{sheet}: cell {i + 1} ({name}) is empty")
        save(fit(im.crop(box), TILE, TILE), folder, name)
        done += 1
    return done


def cut_wide():
    im = load("objects_wide")
    if im is None:
        return 0
    must_be_cut_out(im, "objects_wide")
    grid = cells_of(im, is_black, 2, 4, "objects_wide")
    for i, name in enumerate(prompts.SHEET_WIDE):
        box = drawing_box(im, grid[i // 2][i % 2])
        if box is None:
            sys.exit(f"objects_wide: slot {i + 1} ({name}) is empty")
        save(fit(im.crop(box), 2 * TILE, TILE), "wide", name)
    return len(prompts.SHEET_WIDE)


# ---------------------------------------------------------------------------
# Heads and the pieces laid on them (owner, 2026-12-01).
#
# The plan of that morning was that every head and every piece is DRAWN at
# the place the head chart gives it, and the cutter keeps it there. The
# sheets came back that evening and did not follow the chart: heads of one
# sheet share a place, but the sheets differ from each other, the Christmas
# heads are each somewhere else, and every piece was drawn large in the
# middle of its cell. So the chart is now met AT CUT TIME:
#
# - The eyes of each head are found on the sheet (`find_eyes`), and the head
#   is scaled and moved so that they land on the two eye points of the chart
#   (`on_chart`). Nothing else of a head is measured: where the eyes are,
#   glasses fit; a hat and a scarf follow, because a head is as tall as its
#   eyes are far apart.
# - A piece is scaled and moved onto the chart by its kind: glasses by the
#   middles of their two lenses, a hat by its width and its lower edge, a
#   scarf by its width and its upper edge.
#
# After that every head tile and every piece tile agree, and the game lays
# one on the other without any number of its own.

# Eyes the cutter cannot find, or finds wrongly, measured by hand on the
# sheet: (sheet, name) -> (left eye x, y, right eye x, y), as fractions of
# the cell. Looked up before anything is measured.
EYES = {
    # Santa: his eyes touch the dark line of his cheeks.
    ("heads_christmas", "santa"): (0.386, 0.543, 0.592, 0.543),
    # Ginger: icing eyes, light on a brown biscuit.
    ("heads_christmas", "ginger"): (0.386, 0.526, 0.618, 0.526),
    # The bare cast (2026-12-01): these three have brown eyes with a light in
    # them, between dark brows and lashes, not two plain dots.
    ("heads_christmas_2", "santa"): (0.382, 0.472, 0.615, 0.472),
    ("heads_christmas_2", "mrs_claus"): (0.357, 0.577, 0.627, 0.577),
    ("heads_christmas_2", "noel"): (0.348, 0.525, 0.633, 0.525),
}

MEASURED = {}  # (sheet, name) -> what was found, for --measure

# The registration check (owner, 2026-12-01: "please make sure that the
# characters and glasses are scaled so that the distance between their eyes
# is consistent with the glasses size. Same goes for the hats and scarves").
# Moving every head and piece onto the chart was a rule; now it is also a
# CHECK. After a tile is made its anchors are MEASURED ON THE TILE and
# compared with the chart: the two eyes of a head, the two lens middles of
# a pair of glasses, the middle, lower edge and width of a hat (against the
# skull), the top edge of a scarf (against the chin line). An anchor more
# than LIMIT of the tile off its target FAILS: the tile is not written, the
# reason is printed, and the cutter ends with an error after everything
# else is cut. Reason for 5%: at 40 pixels that is two pixels, the most a
# pair of glasses can be off and still sit on the eyes. The table goes to
# output/shots/art_round3/registration.txt on every run.
LIMIT = 0.05
REGISTRATION = []  # rows: dict(sheet, name, kind, how, anchors, worst, ok)
FAILED = []


def registered(sheet, name, kind, how, anchors):
    """Records the anchors of a cut tile, [(what, measured, target)] in
    fractions of the tile, and says whether all are within LIMIT."""
    worst = max(anchors, key=lambda a: abs(a[1] - a[2]))
    off = abs(worst[1] - worst[2])
    ok = off <= LIMIT
    REGISTRATION.append(dict(sheet=sheet, name=name, kind=kind, how=how, anchors=anchors,
                             worst=(worst[0], off), ok=ok))
    if not ok:
        FAILED.append(
            f"{sheet}, {name}: {worst[0]} is at {worst[1]:.3f}, the chart wants "
            f"{worst[2]:.3f}: {off:.1%} of the tile off, more than {LIMIT:.0%}. NOT written")
        print("     REGISTRATION FAILED: " + FAILED[-1])
    return ok


def write_registration():
    """The table of every head and piece: where its anchors are, where the
    chart wants them, the worst offset."""
    t = prompts.HEAD_TEMPLATE
    out = ROOT / "output" / "shots" / "art_round3"
    out.mkdir(parents=True, exist_ok=True)
    lines = [
        "Registration of heads and pieces on the head chart (tool/cut_sheets.py).",
        "All values are fractions of the 128 x 128 tile, measured on the tile after the cut.",
        f"Targets: eyes and lens middles at ({0.5 - t['eye_dx']:.2f}, {t['eye_y']:.2f}) and "
        f"({0.5 + t['eye_dx']:.2f}, {t['eye_y']:.2f}); hat: middle x 0.50, lower edge y "
        f"{t['hat_brim_y'] + t['hat_brim_h'] / 2:.2f}, at least as wide as the skull "
        f"({t['face_d']:.2f}); scarf: top edge y {t['scarf_top']:.2f}, reaching below the "
        f"chin ({prompts.CHIN:.2f}).",
        f"An anchor more than {LIMIT:.2f} off fails and its tile is not written.",
        "How: found = the cutter found the eyes; again = and found them again on the tile; "
        "by hand = from EYES; as the others = no eyes found, placed like the others of the "
        "sheet (the anchors are then where the others have theirs, not measured).",
        "",
        f"{'sheet':20} {'name':16} {'kind':8} {'how':14} {'worst anchor':28} {'off':>6}  "
        "result   anchors (measured -> target)",
    ]
    for r in REGISTRATION:
        anchors = "; ".join(f"{w} {m:.3f}->{g:.3f}" for w, m, g in r["anchors"])
        lines.append(f"{r['sheet']:20} {r['name']:16} {r['kind']:8} {r['how']:14} "
                     f"{r['worst'][0]:28} {r['worst'][1]:6.3f}  "
                     f"{'ok' if r['ok'] else 'FAILED'}   {anchors}")
    lines.append("")
    for kind in ("head", "glasses", "hat", "scarf"):
        rows = [r for r in REGISTRATION if r["kind"] == kind]
        if rows:
            worst = max(rows, key=lambda r: r["worst"][1])
            lines.append(f"{kind:8} {len(rows):3} tiles, worst offset {worst['worst'][1]:.3f} "
                         f"({worst['sheet']}, {worst['name']}: {worst['worst'][0]}); "
                         f"{len([r for r in rows if not r['ok']])} failed")
    (out / "registration.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    return out / "registration.txt"


def find_eyes(cell, kind, width):
    """The middles of the two eyes of the head drawn in `cell` (an RGBA
    image cropped to the drawing), in its pixels: ((lx, ly), (rx, ry)), or
    None. `width` is the width of the whole cell of the sheet, in pixels:
    sizes are judged against it.

    kind "dots": the eyes are two small dark blobs on the face (people, the
    mouse, the Christmas cast). kind "iris": they are two round patches of
    strong colour (cats). Of all pairs of such blobs the one is taken that
    is level, as far apart as eyes are, and astride the middle of the head.
    An iris is often cut in two by its pupil, so patches that lie against
    each other count as one."""
    k = 192 / width
    small = cell.resize((max(1, round(cell.width * k)), max(1, round(cell.height * k))),
                        Image.LANCZOS)
    a = np.asarray(small).astype(int)
    r, g, b, alpha = a[..., 0], a[..., 1], a[..., 2], a[..., 3]
    solid = alpha > 128
    if not solid.any():
        return None
    ys, xs = np.nonzero(solid)
    left, right, top, bottom = xs.min(), xs.max() + 1, ys.min(), ys.max() + 1
    middle = (left + right) / 2
    if kind == "iris":
        high = np.maximum(np.maximum(r, g), b)
        low = np.minimum(np.minimum(r, g), b)
        mask = solid & (high > 110) & ((high - low) * 100 > 42 * high)
        smallest, largest = 0.002, 0.03
    else:
        mask = solid & ((299 * r + 587 * g + 114 * b) < 62000)
        smallest, largest = 0.0006, 0.012
    unit = 192 * 192
    parts = [(r["box"], r["area"]) for r in regions(mask)
             if 0.0003 * unit <= r["area"] <= largest * unit]
    if kind == "iris":
        merged = True
        while merged:
            merged = False
            for i in range(len(parts)):
                for j in range(i + 1, len(parts)):
                    (a, area_a), (b, area_b) = parts[i], parts[j]
                    if (a[0] - 3 < b[2] and b[0] - 3 < a[2]
                            and a[1] - 3 < b[3] and b[1] - 3 < a[3]):
                        parts[i] = ([min(a[0], b[0]), min(a[1], b[1]),
                                     max(a[2], b[2]), max(a[3], b[3])], area_a + area_b)
                        del parts[j]
                        merged = True
                        break
                if merged:
                    break
    found = []
    for (x0, y0, x1, y1), area in parts:
        region = dict(area=area)
        wide, tall = x1 - x0, y1 - y0
        if not smallest * unit <= area <= largest * unit:
            continue
        if wide > 2.2 * tall or tall > 2.2 * wide or area < 0.4 * wide * tall:
            continue
        y = (y0 + y1) / 2
        if not top + 0.25 * (bottom - top) <= y <= top + 0.78 * (bottom - top):
            continue
        found.append(((x0 + x1) / 2, y, region["area"]))
    best = None
    for one in found:
        for two in found:
            apart = two[0] - one[0]
            if not 0.15 * 192 <= apart <= 0.36 * 192:
                continue
            if abs(one[1] - two[1]) > 0.03 * 192:
                continue
            if max(one[2], two[2]) > 2.5 * min(one[2], two[2]):
                continue
            off = abs((one[0] + two[0]) / 2 - middle)
            if off > 0.07 * 192:
                continue
            score = off + abs(one[1] - two[1]) - 0.5 * min(one[2], two[2]) ** 0.5
            if best is None or score < best[0]:
                best = (score, one, two)
    if best is None:
        return None
    _, one, two = best
    return (one[0] / k, one[1] / k), (two[0] / k, two[1] / k)


def on_chart(piece, at, to, scale, what):
    """`piece` scaled by `scale` on a TILE x TILE tile, so that its point
    `at` (in its own pixels) lies on `to` (a point of the chart, fractions
    of the tile). Says so when part of the drawing falls off the tile."""
    size = (max(1, round(piece.width * scale)), max(1, round(piece.height * scale)))
    small = piece.resize(size, Image.LANCZOS)
    extra.note_source(piece, scale)  # its art pixel, for save_png (2026-12-04)
    x = round(to[0] * TILE - at[0] * scale)
    y = round(to[1] * TILE - at[1] * scale)
    lost = max(-x, -y, x + size[0] - TILE, y + size[1] - TILE)
    # (`what` is None for a worn scarf: the end that hangs from its knot is
    # meant to run off the tile.)
    if lost > 1 and what is not None:
        print(f"     {what}: {lost} of {TILE} pixels of it fall off its tile")
    pad = max(TILE, *size)
    canvas = Image.new("RGBA", (TILE + 2 * pad, TILE + 2 * pad), (0, 0, 0, 0))
    if -pad <= x <= TILE + pad - 1 and -pad <= y <= TILE + pad - 1:
        canvas.alpha_composite(small, (x + pad, y + pad))
    return canvas.crop((pad, pad, pad + TILE, pad + TILE))


def cut_heads(sheet):
    """The heads of a sheet, each moved onto the head chart by its eyes."""
    spec = prompts.HEAD_SHEETS[sheet]
    cols, rows = spec["cols"], spec["rows"]
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    grid = cells_of(im, is_black, cols, rows, sheet)
    t = prompts.HEAD_TEMPLATE
    heads = []
    for i, head in enumerate(spec["heads"]):
        if head is None:
            continue
        name = head[0]
        cell = grid[i // cols][i % cols]
        box = drawing_box(im, cell)
        if box is None:
            sys.exit(f"{sheet}: cell {i + 1} ({name}) is empty")
        piece = im.crop(box)
        kind = "iris" if spec["group"] in ("she-cats", "tom-cats") and name != "victim" else "dots"
        by_hand = EYES.get((sheet, name))
        if by_hand is not None:
            cw, ch = cell[2] - cell[0], cell[3] - cell[1]
            eyes = ((by_hand[0] * cw + cell[0] - box[0], by_hand[1] * ch + cell[1] - box[1]),
                    (by_hand[2] * cw + cell[0] - box[0], by_hand[3] * ch + cell[1] - box[1]))
            how = "by hand"
        else:
            eyes = find_eyes(piece, kind, cell[2] - cell[0])
            how = "found"
        heads.append(dict(name=name, cell=cell, box=box, piece=piece, eyes=eyes, how=how,
                          kind=kind))

    # The heads of one sheet are drawn on one base, so the eyes of a head on
    # which none were found are taken to be where the others have theirs.
    # Not at Christmas: there every head is its own shape.
    def in_cell(h):
        cw, ch = h["cell"][2] - h["cell"][0], h["cell"][3] - h["cell"][1]
        ox, oy = h["box"][0] - h["cell"][0], h["box"][1] - h["cell"][1]
        (lx, ly), (rx, ry) = h["eyes"]
        return ((lx + ox) / cw, (ly + oy) / ch, (rx + ox) / cw, (ry + oy) / ch)

    # (The mouse is not a cat: only heads of one kind are compared.)
    usual_of = {}
    for kind in {h["kind"] for h in heads}:
        known = [in_cell(h) for h in heads
                 if h["kind"] == kind and h["eyes"] is not None and h["how"] == "found"]
        usual_of[kind] = ([float(np.median([k[j] for k in known])) for j in range(4)]
                          if known else None)
    done = 0
    for h in heads:
        usual = usual_of[h["kind"]]
        what = f"{sheet}, {h['name']}"
        if h["eyes"] is None:
            if usual is None or spec["group"] == "christmas":
                print(f"     {what}: NO EYES FOUND, so this head is NOT cut. Measure its eyes "
                      "on the sheet and add them to EYES in tool/cut_sheets.py")
                continue
            cw, ch = h["cell"][2] - h["cell"][0], h["cell"][3] - h["cell"][1]
            ox, oy = h["box"][0] - h["cell"][0], h["box"][1] - h["cell"][1]
            h["eyes"] = ((usual[0] * cw - ox, usual[1] * ch - oy),
                         (usual[2] * cw - ox, usual[3] * ch - oy))
            h["how"] = "as the others of the sheet"
            print(f"     {what}: no eyes found, taken to be where the others have theirs")
        at = in_cell(h)
        if (usual is not None and spec["group"] != "christmas" and h["how"] == "found"
                and max(abs(a - b) for a, b in zip(at, usual)) > 0.04):
            print(f"     {what}: eyes at ({at[0]:.3f}, {at[1]:.3f}) and ({at[2]:.3f}, "
                  f"{at[3]:.3f}), the others of the sheet at ({usual[0]:.3f}, {usual[1]:.3f}) "
                  f"and ({usual[2]:.3f}, {usual[3]:.3f}): look at this head")
        (lx, ly), (rx, ry) = h["eyes"]
        scale = 2 * t["eye_dx"] * TILE / (rx - lx)
        tile = on_chart(h["piece"], ((lx + rx) / 2, (ly + ry) / 2), (0.5, t["eye_y"]), scale,
                        what)
        # Where the eyes are on the tile: looked for again on the tile itself
        # when the cutter found them on the sheet; else where the move put
        # the points it was given (on_chart rounds to whole pixels).
        left = round(0.5 * TILE - (lx + rx) / 2 * scale)
        top = round(t["eye_y"] * TILE - (ly + ry) / 2 * scale)
        on_tile = (((left + lx * scale) / TILE, (top + ly * scale) / TILE),
                   ((left + rx * scale) / TILE, (top + ry * scale) / TILE))
        how = h["how"]
        if how == "found":
            again = find_eyes(tile, h["kind"], TILE)
            if again is not None:
                on_tile = tuple((x / TILE, y / TILE) for x, y in again)
                how = "again"
        how = "as the others" if how.startswith("as the others") else how
        if not registered(sheet, h["name"], "head", how, [
                ("left eye x", on_tile[0][0], 0.5 - t["eye_dx"]),
                ("left eye y", on_tile[0][1], t["eye_y"]),
                ("right eye x", on_tile[1][0], 0.5 + t["eye_dx"]),
                ("right eye y", on_tile[1][1], t["eye_y"])]):
            continue
        box = h["box"]
        MEASURED[(sheet, h["name"])] = dict(
            how=h["how"], eyes=at,
            drawn=tuple((v - o) / s for v, o, s in zip(
                box, h["cell"][:2] * 2,
                (h["cell"][2] - h["cell"][0], h["cell"][3] - h["cell"][1]) * 2)),
            tile=tile.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox())
        save(tile, spec["folder"], h["name"])
        done += 1
    return done


def lenses(piece):
    """The middles of the two lenses of a pair of glasses: the two largest
    holes of the drawing, left first. None when it has not two."""
    clear = np.asarray(piece.getchannel("A")) <= 40
    holes = sorted((r for r in regions(clear) if not r["rim"]),
                   key=lambda r: r["area"], reverse=True)[:2]
    if len(holes) < 2 or holes[1]["area"] < 0.3 * holes[0]["area"]:
        return None
    middles = sorted(((r["box"][0] + r["box"][2]) / 2, (r["box"][1] + r["box"][3]) / 2)
                     for r in holes)
    return middles[0], middles[1]


def is_mannequin(a):
    """Where an RGBA array (ints) shows the mannequin of the sheets drawn as
    worn: its lime green (prompts.MANNEQUIN, #7FD858) and darker shades of
    it. Green well above red and far above blue: no hat or scarf of the
    game is that (teal has as much blue as green, pine green is darker,
    tweed is nearly grey, straw has more red than green)."""
    r, g, b, alpha = a[..., 0], a[..., 1], a[..., 2], a[..., 3]
    return (alpha > 128) & (g > 110) & (g - r > 35) & (g - b > 55)


def grown(mask, by):
    out = mask.copy()
    for step in range(1, by + 1):
        out[step:, :] |= mask[:-step, :]
        out[:-step, :] |= mask[step:, :]
        out[:, step:] |= mask[:, :-step]
        out[:, :-step] |= mask[:, step:]
    return out


def off_mannequin(cell, what):
    """A cell of a sheet drawn AS WORN: (the piece alone, the middles of
    the mannequin's two eye dots in the cell's pixels), or None with the
    reason printed. The mannequin is found by its green; its eye dots are
    the two dark blobs that lie IN the green, level with each other; green
    and dots are erased, and the soft greenish edge with them."""
    a = np.asarray(cell).astype(int)
    green = is_mannequin(a)
    h, w = green.shape
    if green.mean() < 0.02:
        print(f"     {what}: no mannequin found (no green head in the cell); NOT cut")
        return None
    r, g, b, alpha = a[..., 0], a[..., 1], a[..., 2], a[..., 3]
    dark = (alpha > 128) & ((299 * r + 587 * g + 114 * b) < 70000)
    near = grown(green, max(2, w // 150))
    dots = []
    for region in regions(dark):
        x0, y0, x1, y1 = region["box"]
        wide, tall = x1 - x0, y1 - y0
        if not 0.0004 * w * h <= region["area"] <= 0.012 * w * h:
            continue
        if wide > 2 * tall or tall > 2 * wide:
            continue
        # A dot of the mannequin has green all round it: the frame of its
        # box, a little outside, is green.
        m = max(2, w // 150)
        fx0, fy0, fx1, fy1 = max(0, x0 - m), max(0, y0 - m), min(w, x1 + m), min(h, y1 + m)
        frame = np.concatenate((near[fy0, fx0:fx1], near[fy1 - 1, fx0:fx1],
                                near[fy0:fy1, fx0], near[fy0:fy1, fx1 - 1]))
        if frame.mean() < 0.8:
            continue
        dots.append(((x0 + x1) / 2, (y0 + y1) / 2, region))
    best = None
    for one in dots:
        for two in dots:
            apart = two[0] - one[0]
            if apart < 0.1 * w or abs(one[1] - two[1]) > 0.03 * h:
                continue
            score = abs(one[1] - two[1]) + abs(one[2]["area"] - two[2]["area"]) ** 0.5
            if best is None or score < best[0]:
                best = (score, one, two)
    if best is None:
        print(f"     {what}: the mannequin's two eye dots were not found; NOT cut")
        return None
    _, one, two = best
    gone = green.copy()
    for dot in (one, two):
        for y, x0, x1 in dot[2]["runs"]:
            gone[y, x0:x1] = True
    # The soft edge: greenish or pale pixels next to what is erased.
    edge = grown(gone, max(2, w // 200)) & (
        ((g - r > 12) & (g - b > 20)) | (np.minimum(np.minimum(r, g), b) >= PALE))
    gone |= edge
    out = cell.copy()
    out.putalpha(Image.fromarray(np.where(gone, 0, alpha).astype(np.uint8)))
    # Specks left over are dropped: what is kept is every part at least a
    # twentieth as large as the largest.
    solid = np.asarray(out.getchannel("A")) > 40
    parts = regions(solid)
    if not parts:
        print(f"     {what}: nothing but the mannequin in the cell; NOT cut")
        return None
    largest = max(p["area"] for p in parts)
    keep = np.zeros_like(solid)
    for part in parts:
        if part["area"] >= largest / 20:
            for y, x0, x1 in part["runs"]:
                keep[y, x0:x1] = True
    out.putalpha(Image.fromarray(np.where(keep, np.asarray(out.getchannel("A")), 0)
                                 .astype(np.uint8)))
    cols = np.flatnonzero(green.any(axis=0))
    return out, (one[:2], two[:2]), int(cols[-1] - cols[0] + 1)


def edge_between(image, x0, x1, lowest):
    """In the columns x0..x1 of an RGBA image: the row where the drawing
    ends (its lowest solid pixel, `lowest`) or begins (its topmost), the
    median over the columns that hold anything. None when they hold
    nothing. This is the edge of a worn hat across the forehead and of a
    worn scarf under the chin: both are measured between the eyes."""
    solid = np.asarray(image.getchannel("A"))[:, max(0, round(x0)):round(x1) + 1] > 40
    found = []
    for column in solid.T:
        rows = np.flatnonzero(column)
        if rows.size:
            found.append(rows[-1] + 1 if lowest else rows[0])
    return float(np.median(found)) if found else None


def piece_anchors(kind, tile, worn_on=None):
    """The anchors of a hat or scarf tile for the registration check.
    `worn_on`: for a piece cut from a mannequin, how wide the mannequin's
    head is on the tile (a fraction)."""
    t = prompts.HEAD_TEMPLATE
    box = tile.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox()
    if box is None:
        return [("nothing drawn", 1.0, 0.0)]
    x0, y0, x1, y1 = (v / TILE for v in box)
    if worn_on is not None:
        # A piece drawn as worn is measured where it meets the head, between
        # the eyes: a brim hangs lower at its sides and a scarf stands higher
        # beside the jaw, so the box of the drawing says nothing. And a worn
        # hat is as wide as the head it was drawn on, the mannequin's, which
        # is narrower than the skull of the chart (0.50 against 0.58 on the
        # first sheet): that head is what its width is held against.
        left, right = (0.5 - t["eye_dx"]) * TILE, (0.5 + t["eye_dx"]) * TILE
        edge = edge_between(tile, left, right, lowest=kind == "hat")
        edge = 9.0 if edge is None else edge / TILE
        if kind == "hat":
            return [("middle x", (x0 + x1) / 2, 0.5),
                    ("lower edge on the forehead y", edge, t["hat_worn_low"]),
                    ("top above the window", max(0.0, t["worn_top"] - y0), 0.0),
                    ("width short of the mannequin's head", max(0.0, worn_on - (x1 - x0)),
                     0.0)]
        return [("top edge under the chin y", edge, t["scarf_worn_top"]),
                ("short of the chin", max(0.0, prompts.CHIN - y1), 0.0)]
    if kind == "hat":
        low = t["hat_brim_y"] + t["hat_brim_h"] / 2
        return [("middle x", (x0 + x1) / 2, 0.5), ("lower edge y", y1, low),
                ("width short of the skull", max(0.0, t["face_d"] - (x1 - x0)), 0.0)]
    return [("top edge y", y0, t["scarf_top"]),
            ("short of the chin", max(0.0, prompts.CHIN - y1), 0.0)]


def cut_overlays(sheet):
    """The hats, glasses and scarves of a sheet, each moved onto the head
    chart: glasses by their lenses, a hat by its width and lower edge, a
    scarf by its width and upper edge; on a sheet drawn AS WORN, a piece by
    the eye dots of the mannequin it is drawn on, which is then erased
    (off_mannequin). The six pieces that came first are also saved under
    the names the first design gave them. A piece listed in
    prompts.OVERLAY_UNUSABLE is not cut; one that fails the registration
    check is not written."""
    spec = prompts.OVERLAY_SHEETS[sheet]
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    cols, rows = spec["cols"], spec["rows"]
    grid = cells_of(im, is_black, cols, rows, sheet)
    t = prompts.HEAD_TEMPLATE
    done = 0
    for i, (name, kind, width, _) in enumerate(spec["pieces"]):
        what = f"{sheet}, {name}"
        why_not = prompts.OVERLAY_UNUSABLE.get((sheet, name))
        if why_not is not None:
            print(f"     {what}: NOT cut: {why_not}")
            continue
        cell = grid[i // cols][i % cols]
        box = drawing_box(im, cell)
        if box is None:
            sys.exit(f"{sheet}: cell {i + 1} ({name}) is empty")
        how = kind
        if spec.get("worn"):
            inset = 6
            whole = im.crop((cell[0] + inset, cell[1] + inset, cell[2] - inset,
                             cell[3] - inset))
            found = off_mannequin(whole, what)
            if found is None:
                continue
            piece, ((lx, ly), (rx, ry)), head_wide = found
            # Cropped to the piece, so that on_chart speaks of the piece and
            # not of the empty cell round it when something falls off.
            x0, y0, x1, y1 = piece.getchannel("A").point(
                lambda v: 255 if v > 40 else 0).getbbox()
            piece = piece.crop((x0, y0, x1, y1))
            lx, rx, ly, ry = lx - x0, rx - x0, ly - y0, ry - y0
            # The eye dots give the SIZE and the place left-right. The height
            # is set by the piece: its edge between the eyes goes onto its
            # line of the chart (prompts.HEAD_TEMPLATE, hat_worn_low and
            # scarf_worn_top, where the reasons are).
            scale = 2 * t["eye_dx"] * TILE / (rx - lx)
            edge = edge_between(piece, lx, rx, lowest=kind == "hat")
            if edge is None:
                print(f"     {what}: nothing of the piece lies between the eyes; NOT cut")
                continue
            line = t["hat_worn_low"] if kind == "hat" else t["scarf_worn_top"]
            by_eyes = t["eye_y"] + (edge - (ly + ry) / 2) * scale / TILE
            if kind == "hat":
                # A hat too tall for the room above its line is made smaller,
                # about the middle of its lower edge, not cut off.
                room = (line - t["worn_top"]) * TILE
                if edge * scale > room:
                    print(f"     {what}: {edge * scale / TILE:.2f} of the tile tall above "
                          f"its edge, made {room / (edge * scale):.2f} times as large to fit")
                    scale = room / edge
            print(f"     {what}: by the eye dots its edge is at y {by_eyes:.3f}; moved "
                  f"{by_eyes - line:+.3f} of the tile up onto {line:.2f}")
            tile = on_chart(piece, ((lx + rx) / 2, edge), (0.5, line), scale,
                            what if kind == "hat" else None)
            anchors = piece_anchors(kind, tile, head_wide * scale / TILE)
            how = "mannequin"
        else:
            piece = im.crop(box)
            by_width = width * TILE / piece.width
            if kind == "glasses":
                eyes = lenses(piece)
                if eyes is None:
                    print(f"     {what}: its two lenses are not closed rings; laid by its "
                          "width, so it may not sit on the eyes")
                    tile = on_chart(piece, (piece.width / 2, piece.height / 2),
                                    (0.5, t["eye_y"]), by_width, what)
                else:
                    (lx, ly), (rx, ry) = eyes
                    tile = on_chart(piece, ((lx + rx) / 2, (ly + ry) / 2),
                                    (0.5, t["eye_y"]), 2 * t["eye_dx"] * TILE / (rx - lx),
                                    what)
                # Measured on the tile: its two lenses, found again.
                seen = lenses(tile)
                if seen is None:
                    anchors = [("lenses not found on the tile", 1.0, 0.0)]
                else:
                    anchors = [("left lens x", seen[0][0] / TILE, 0.5 - t["eye_dx"]),
                               ("left lens y", seen[0][1] / TILE, t["eye_y"]),
                               ("right lens x", seen[1][0] / TILE, 0.5 + t["eye_dx"]),
                               ("right lens y", seen[1][1] / TILE, t["eye_y"])]
                how = "lenses"
            elif kind == "hat":
                # As wide as its row says, but never taller than the room above
                # the brim line: a tall hat is made smaller, not cut off.
                low = t["hat_brim_y"] + t["hat_brim_h"] / 2
                scale = min(by_width, (low - t["top"]) * TILE / piece.height)
                tile = on_chart(piece, (piece.width / 2, piece.height), (0.5, low), scale,
                                what)
                anchors = piece_anchors(kind, tile)
                how = "width, edge"
            else:
                # Likewise a scarf with a long hanging end is made smaller.
                scale = min(by_width, (1 - t["scarf_top"]) * TILE / piece.height)
                tile = on_chart(piece, (piece.width / 2, 0), (0.5, t["scarf_top"]), scale,
                                what)
                anchors = piece_anchors(kind, tile)
                how = "width, edge"
        MEASURED[(sheet, name)] = dict(
            how=kind, drawn=tuple(
                (v - o) / s for v, o, s in zip(
                    box, cell[:2] * 2, (cell[2] - cell[0], cell[3] - cell[1]) * 2)),
            tile=tile.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox())
        if not registered(sheet, name, kind, how, anchors):
            continue
        save(tile, "overlays", name)
        for old, new in prompts.OVERLAY_FIRST_NAMES.items():
            if new == name:
                save(tile, "overlays", old)
        done += 1
    return done


def black_mask(im):
    """An L image, 255 where `im` has a grid-line pixel (see is_black)."""
    r, g, b, a = im.split()
    dark = [c.point(lambda v: 255 if v < 60 else 0) for c in (r, g, b)]
    mask = a.point(lambda v: 255 if v > 128 else 0)
    for c in dark:
        mask = ImageChops.darker(mask, c)
    return mask


def line_shares(mask, box, upright):
    """For each column of `box` (each row when not upright): the share of
    its pixels that are line pixels, 0.0 to 1.0."""
    piece = mask.crop(box)
    size = (piece.width, 1) if upright else (1, piece.height)
    return [v / 255 for v in piece.resize(size, Image.BOX).getdata()]


def stretches(shares, parts, what):
    """The stretches between the lines that split `shares` into `parts`
    (a list of relative sizes, [1, 1, 2] for two parts and one twice as
    large).

    objects_long has slots of several sizes, so a line does not cross the
    whole sheet and an object's straight outline can look like one. A line
    is therefore looked for NEAR WHERE IT SHOULD BE, and of what is found
    there the most complete one is taken: a drawn line fills its whole
    length, an outline never does."""
    size = len(shares)
    found = runs([s >= 0.5 for s in shares])
    edge = size * 0.08
    first = next((r for r in found if r[1] <= edge), (0, 0))
    last = next((r for r in reversed(found) if r[0] >= size - edge), (size, size))
    lines = [first]
    total, at = sum(parts), 0
    for part, after in zip(parts, parts[1:]):
        at += part
        want = first[1] + (last[0] - first[1]) * at / total
        reach = 0.25 * min(part, after) / total * (last[0] - first[1])
        near = [r for r in found if r[1] > want - reach and r[0] < want + reach
                and r not in (first, last)]
        if not near:
            sys.exit(f"{what}: no line found near {round(want)} of {size}. "
                     "Is every slot closed by black lines?")
        lines.append(max(near, key=lambda r: max(shares[r[0]:r[1]])))
    lines.append(last)
    return [(a[1], b[0]) for a, b in zip(lines, lines[1:])]


LONG_SIZES = {"line2": (2, 1), "line3": (3, 1), "corner": (2, 2)}


def cut_long():
    """objects_long: slots of two and three cells in a line and of 2 x 2
    cells, laid out in bands (prompts.LONG_BANDS)."""
    sheet = "objects_long"
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    mask = black_mask(im)
    # The frames of the slots are drawn one inside the other in places, so
    # a slot can hold a stray line beside its object. Every thin black line
    # with nothing drawn on either side of it goes before the cut.
    solid = np.asarray(im.getchannel("A")) > 40
    lines = thin_lines(np.asarray(mask) > 0, solid)
    for step in (1, 2, 3):
        grown = lines.copy()
        grown[step:, :] |= lines[:-step, :]
        grown[:-step, :] |= lines[step:, :]
        grown[:, step:] |= lines[:, :-step]
        grown[:, :-step] |= lines[:, step:]
        lines = grown
    im = im.copy()
    im.putalpha(Image.fromarray(np.where(lines, 0, np.asarray(im.getchannel("A")))
                                .astype(np.uint8)))
    w, h = im.size
    bands = stretches(line_shares(mask, (0, 0, w, h), False),
                      [height for height, _ in prompts.LONG_BANDS], sheet)
    done = 0
    for n, ((y0, y1), (_, slots)) in enumerate(zip(bands, prompts.LONG_BANDS), start=1):
        columns = stretches(line_shares(mask, (0, y0, w, y1), True),
                            [1] * len(slots), f"{sheet}, band {n}")
        for (x0, x1), name in zip(columns, slots):
            if name is None:
                continue
            box = drawing_box(im, (x0, y0, x1, y1))
            if box is None:
                sys.exit(f"{sheet}: the slot of {name} is empty")
            shape = prompts.LONG_LOOKS[name][0]
            across, down = LONG_SIZES[shape]
            tile = fit(im.crop(box), across * TILE, down * TILE)
            if shape == "corner":
                quarter = tile.crop((TILE, 0, 2 * TILE, TILE)).getchannel("A")
                filled = sum(a > 40 for a in quarter.getdata()) / (TILE * TILE)
                if filled > 0.1:
                    print(f"     {name}: {filled:.0%} of its top-right quarter is drawn on; "
                          "it must be empty (an L with its corner at the bottom left)")
            save(tile, "wide", name)
            done += 1
    return done


LONG_SQUARES = {"two": 2, "three": 3}
# Where the empty quarter of a corner piece is, by the two letters of its
# file name: (left, top) of that quarter in the 2 x 2 tile.
EMPTY_QUARTER = {"ne": (TILE, 0), "nw": (0, 0), "se": (TILE, TILE), "sw": (0, TILE)}


def first_long_drawings():
    """The objects of several squares that were drawn before 2026-12-01 as
    ONE drawing, wide/<name>.png, have that drawing as their first lying one
    (or, for a corner piece, the one with its top-right quarter empty). It
    is saved again under the name of the series, so that the game finds
    every drawing of an object by one rule."""
    done = 0
    for name in prompts.LONG_DRAWN:
        source = ART / "wide" / f"{file_name(name)}.png"
        if not source.exists():
            continue
        way = "ne1" if prompts.LONG_OBJECTS[name][0] == "ell" else "h1"
        save(Image.open(source).convert("RGBA"), "wide", prompts.long_file(name, way))
        done += 1
    return done


def without_ground_shadow(piece, what):
    """`piece` without the flat pale grey shadow an image tool lays under a
    drawing although the prompt forbids it (2026-12-01: the pool tables and
    the bathtubs came back standing on one). A shadow is a patch of cool
    pale grey (measured 183 to 194, 187 to 197, 192 to 202) that is large
    and lies OPEN to the background: a seventh or more of what lies round it
    is empty. Pale grey closed in by an outline (a stone, a pane of glass,
    the keys of a piano) is part of the drawing and stays."""
    a = np.asarray(piece).astype(int)
    r, g, b, alpha = a[..., 0], a[..., 1], a[..., 2], a[..., 3]
    solid = alpha > 40
    grey = (solid & (r >= 170) & (r <= 215) & (np.abs(r - g) <= 8) & (b - r >= 0)
            & (b - r <= 18))
    if grey.sum() < 0.002 * grey.size:
        return piece
    gone = np.zeros_like(grey)
    for region in regions(grey):
        if region["area"] < 0.002 * grey.size:
            continue
        mask = np.zeros_like(grey)
        for y, x0, x1 in region["runs"]:
            mask[y, x0:x1] = True
        # (Six pixels out: a shadow has a soft edge of its own, which is
        # solid but no longer grey enough, and hides the open side from a
        # rim taken right at the patch.)
        rim = grown(mask, 6) & ~mask
        if rim.any() and (rim & ~solid).sum() >= 0.15 * rim.sum():
            gone |= mask
    if not gone.any():
        return piece
    # with its soft edge
    gone |= grown(gone, 2) & solid & (r >= 160) & (np.abs(r - g) <= 12) & (np.abs(b - r) <= 24)
    print(f"     {what}: a pale grey ground shadow removed "
          f"({gone.sum() / max(1, solid.sum()):.0%} of the drawing)")
    out = piece.copy()
    out.putalpha(Image.fromarray(np.where(gone, 0, alpha).astype(np.uint8)))
    box = out.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox()
    return out.crop(box) if box else piece


def without_specks(piece, what, share=0.002):
    """`piece` without the small loose bits (fewer pixels than `share` of the
    piece) that lie apart from the drawing, cropped to what is left; and
    without the near-white fringe the image tool leaves round a drawing on a
    transparent sheet (a drawing has a dark outline and no pure white, so
    white touching the outside is never part of it)."""
    a = np.asarray(piece).astype(int)
    alpha = a[..., 3].copy()
    light = a[..., :3].min(axis=2) >= 215
    for _ in range(4):
        outside = alpha <= 40
        fringe = light & ~outside & grown(outside, 1)
        if not fringe.any():
            break
        alpha[fringe] = 0
    gone = int((alpha != a[..., 3]).sum())
    if gone:
        piece = piece.copy()
        piece.putalpha(Image.fromarray(alpha.astype(np.uint8)))
        print(f"     {what}: {gone} pixels of white fringe cleared")
    solid = alpha > 40
    keep = np.zeros_like(solid)
    specks = 0
    for region in regions(solid):
        if region["area"] < share * solid.size:
            specks += 1
            continue
        for y, x0, x1 in region["runs"]:
            keep[y, x0:x1] = True
    out = piece
    if specks:
        out = piece.copy()
        out.putalpha(Image.fromarray(np.where(grown(keep, 2), alpha, 0).astype(np.uint8)))
        print(f"     {what}: {specks} stray speck{'' if specks == 1 else 's'} dropped")
    box = out.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox()
    return out.crop(box) if box else piece


def cut_long_sheet(sheet):
    """A sheet of lying and standing drawings and corner pieces of objects of
    several squares (prompts.LONG_SHEETS): square cells, one drawing each.
    A lying drawing is fitted into N x 1 squares, a standing one into
    1 x N, a corner piece into 2 x 2. The first drawing of a new object is
    also saved as wide/<name>.png, the name the game has used so far."""
    spec = prompts.LONG_SHEETS[sheet]
    if sheet in prompts.LONG_SUPERSEDED:
        # Its drawings are asked for on other sheets now; whatever is in
        # sprites/ under this name is not cut.
        return 0
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    cols, rows = spec["cols"], spec["rows"]
    # A sheet of long lying drawings side by side (spec "short"): the dark
    # outlines of the roofs and sills of two long buses line up across the
    # whole sheet and pass for grid lines (objects_long_35, 2026-12-01:
    # "2 x 4 cells"), so the lines are looked for only near an even split.
    # (Also a sheet marked "even": the kitchen worktop's standing outlines
    # line up across both rows and passed for grid lines, 2026-12-02.)
    grid = (even_cells(im, cols, rows) if spec.get("short") or spec.get("even")
            else cells_by_row(im, is_black, cols, rows, sheet, spec.get("share", 0.5))
            if spec.get("by_row")
            else cells_of(im, is_black, cols, rows, sheet, spec.get("share", 0.5)))
    done = 0
    for i, cell in enumerate(spec["cells"]):
        if cell is None:
            continue
        name, way = cell
        what = f"{sheet}, {name} {way}"
        # A sheet of second tries (retry) draws again what those lists refuse
        # elsewhere (the long bench and the standing fence, 2026-12-02).
        why_not = None if spec.get("retry") else prompts.LONG_UNUSABLE.get(cell)
        if why_not is None and not spec.get("again") and not spec.get("retry"):
            why_not = prompts.LONG_WRONG_CELL.get(cell)
        if why_not is None:  # judged on one sheet only (input/new12, 2026-12-01)
            why_not = prompts.variants.NOT_CUT.get((sheet, *cell))
        if why_not is not None and not spec.get("second"):
            # Looked at and found not to read as its object: asked for again
            # on the sheet of second tries, and not in the game until then.
            print(f"     {what}: NOT cut: {why_not}")
            continue
        box = drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {what}: its cell is empty; NOT cut")
            continue
        piece = im.crop(box)
        if spec.get("waiting") or spec.get("service") or spec.get("retry"):
            # The sheets from input/new12 on (2026-12-01) carry a few stray
            # specks of grid line in the corners of a cell, which widened the
            # box of the long desk to 1.1 times as long as thick. Only these
            # sheets: the older ones are cut as they were.
            piece = without_specks(piece, what)
        piece = without_ground_shadow(piece, what)
        shape = prompts.LONG_OBJECTS[name][0]
        # A corner piece is known by its drawing, not by its object: a fence
        # and a hedge are a line and also a corner piece (2026-12-01).
        if way[:2] in EMPTY_QUARTER:
            tile = fit(piece, 2 * TILE, 2 * TILE)
            for letters, (x, y) in EMPTY_QUARTER.items():
                quarter = tile.crop((x, y, x + TILE, y + TILE)).getchannel("A")
                filled = sum(a > 40 for a in quarter.getdata()) / (TILE * TILE)
                if letters == way[:2] and filled > 0.1:
                    print(f"     {what}: {filled:.0%} of the quarter that must be empty is "
                          "drawn on")
                if letters != way[:2] and filled < (0.08 if name == "fence" else 0.5):
                    print(f"     {what}: only {filled:.0%} of a quarter that must be full "
                          "is drawn on: is the empty quarter in the right place?")
        else:
            n = LONG_SQUARES[shape]
            lying = way[0] == "h"
            size = (n * TILE, TILE) if lying else (TILE, n * TILE)
            long_side, short_side = ((piece.width, piece.height) if lying
                                     else (piece.height, piece.width))
            if long_side < short_side:
                print(f"     {what}: drawn {piece.width} x {piece.height}, the wrong way "
                      "round for a " + ("lying" if lying else "standing") + " drawing")
            elif long_side < 0.75 * n * short_side:
                print(f"     {what}: {long_side / short_side:.1f} times as long as thick, "
                      f"not {n}: it will not fill its {n} squares")
            tile = fit(piece, *size)
        save(tile, "wide", prompts.long_file(name, way))
        # wide/<name>.png is the first drawing: of a new object, and of a
        # vehicle drawn again (its sheet replaces the top-down one in use).
        # The same for a lying vehicle drawn again longer (spec "short").
        if way in ("h1", "ne1") and (name not in prompts.LONG_DRAWN or spec.get("redraw")
                                     or spec.get("short") or spec.get("replace")):
            save(tile, "wide", name)
        done += 1
    return done


def cut_tokens(sheet, names, folder):
    """All tokens of a sheet share one crop box, so they keep one size."""
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    grid = cells_of(im, is_black, 4, 3, sheet)
    found = {}
    for i, name in enumerate(names):
        if name is None:
            continue
        cell = grid[i // 4][i % 4]
        box = drawing_box(im, cell)
        if box is None:
            sys.exit(f"{sheet}: cell {i + 1} ({name}) is empty")
        found[name] = (cell, box)
    # The shared box, measured from each cell's own corner.
    left = min(b[0] - c[0] for c, b in found.values())
    top = min(b[1] - c[1] for c, b in found.values())
    right = max(b[2] - c[0] for c, b in found.values())
    bottom = max(b[3] - c[1] for c, b in found.values())
    for name, (cell, _) in found.items():
        piece = im.crop((cell[0] + left, cell[1] + top, cell[0] + right, cell[1] + bottom))
        if name == "victim" and folder == "people":
            # Owner, 2026-11-26: the victim is drawn standing like the others
            # and turned here. A sheet whose victim already lies is left alone.
            box = found[name][1]
            if box[3] - box[1] > box[2] - box[0]:
                piece = laid_down(im.crop(box))
        save(fit(piece, TILE, TILE), folder, name)
    return len(found)


def laid_down(piece):
    """A standing token without what floats above it, turned on its side
    with the head to the left."""
    body = largest_part(piece)
    return body.crop(body.getchannel("A").getbbox()).rotate(90, expand=True)


def largest_part(piece):
    """`piece` with everything but its largest connected drawing cleared."""
    w, h = piece.size
    solid = [a > 40 for a in piece.getchannel("A").getdata()]
    label = [0] * (w * h)
    sizes = {}
    for start in range(w * h):
        if not solid[start] or label[start]:
            continue
        n = len(sizes) + 1
        label[start] = n
        stack, count = [start], 0
        while stack:
            i = stack.pop()
            count += 1
            x = i % w
            for j in (i - w, i + w, i - 1 if x else -1, i + 1 if x < w - 1 else -1):
                if 0 <= j < w * h and solid[j] and not label[j]:
                    label[j] = n
                    stack.append(j)
        sizes[n] = count
    keep = max(sizes, key=sizes.get)
    out = piece.copy()
    out.putalpha(Image.frombytes(
        "L", (w, h), bytes(a if label[i] == keep else 0
                           for i, a in enumerate(piece.getchannel("A").getdata()))))
    return out


def light_of(tile):
    """Mean brightness of a tile, 0-255."""
    return tile.convert("L").resize((1, 1), Image.BOX).getpixel((0, 0))


def lifted(tile, name):
    """`tile`, lightened when it is too dark to see a pawn on."""
    light = light_of(tile)
    if light >= MIN_FLOOR_LIGHT:
        return tile
    share = (LIFT_TO - light) / (255 - light)
    pale = Image.new("RGB", tile.size, (255, 250, 235))
    print(f"     floor {name}: brightness {light}, lightened to {LIFT_TO}")
    return Image.blend(tile, pale, share)


# The festive carpet of the first Christmas sheet measured a saturation of
# 0.62 (owner, 2026-12-01: too bright a red to see the objects on it). A
# floor asked for as pale and muted is checked against these two.
QUIET_LIGHT = 150
QUIET_SATURATION = 0.35


def say_if_loud(tile, name):
    """Says so when a floor that must be pale and muted is not."""
    r, g, b = tile.convert("RGB").resize((1, 1), Image.BOX).getpixel((0, 0))
    saturation = (max(r, g, b) - min(r, g, b)) / max(1, max(r, g, b))
    light = light_of(tile)
    loud = light < QUIET_LIGHT or saturation > QUIET_SATURATION
    print(f"     floor {name}: brightness {light} (wanted {QUIET_LIGHT} or more), "
          f"saturation {saturation:.2f} (wanted {QUIET_SATURATION} or less): "
          + ("objects will be hard to see on it" if loud else "quiet enough"))
    return loud


def cut_floors(sheet="terrain", floors=None, cols=4, rows=4, quiet=False, alone=False):
    """: the sheet is ONE floor filled edge to edge, drawn again to
    replace the one of a floor sheet. Nothing is cut off its rim (it must
    still run on into its own copies), and it replaces the floor in use
    only when it passes its checks; a floor that fails is left out, with
    the reason, and the old one stays."""
    floors = prompts.FLOORS if floors is None else floors
    path = SPRITES / f"{sheet}.png"
    if not path.exists():
        return 0
    im = Image.open(path).convert("RGBA")
    grid = cells_of(im, is_magenta, cols, rows, sheet)
    inset = 0 if alone else 8  # past the soft edge of a magenta line
    done = 0
    for i, (name, _) in enumerate(floors):
        x0, y0, x1, y1 = grid[i // cols][i % cols]
        piece = im.crop((x0 + inset, y0 + inset, x1 - inset, y1 - inset))
        tile = piece.resize((TILE, TILE), Image.LANCZOS).convert("RGB")
        extra.note_source(piece, TILE / piece.width)  # for save_png (2026-12-04)
        if alone:
            light = light_of(tile)
            bad = light < MIN_FLOOR_LIGHT
            print(f"     floor {name}: brightness {light} (wanted {MIN_FLOOR_LIGHT} or more)")
            if quiet:
                bad = say_if_loud(tile, name) or bad
            if bad:
                print(f"     floor {name}: {sheet} fails its check and is NOT used; "
                      "the floor in use stays")
                continue
        else:
            tile = lifted(tile, name)
            if quiet:
                say_if_loud(tile, name)
        save(tile, "floors", name)
        done += 1
    return done


def cut_christmas_tokens():
    """The cast share one crop box, like the people; each lost thing is
    cropped to its own drawing, like an object."""
    cast = [name for name, _ in prompts.CHRISTMAS_CAST]
    lost = [name for name, _ in prompts.CHRISTMAS_LOST]
    done = cut_tokens("christmas_people", cast + [None] * len(lost), "christmas")
    im = load("christmas_people")
    if im is None:
        return 0
    grid = cells_of(im, is_black, 4, 3, "christmas_people")
    for i, name in enumerate(lost, start=len(cast)):
        box = drawing_box(im, grid[i // 4][i % 4])
        if box is None:
            sys.exit(f"christmas_people: cell {i + 1} ({name}) is empty")
        save(fit(im.crop(box), TILE, TILE), "christmas", name)
    return done + len(lost)


def cut_alone(sheet, name):
    """A sheet that is one two-square drawing on its own, with no grid:
    the sleigh, the rickshaw."""
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    box = im.getchannel("A").point(lambda a: 255 if a > 40 else 0).getbbox()
    if box is None:
        sys.exit(f"{sheet}: the image is empty")
    save(fit(im.crop(box), 2 * TILE, TILE), "wide", name)
    return 1


# ---------------------------------------------------------------------------
# The interface in pixels (owner, 2026-12-01; prompts.UI_SHEETS), cut to
# assets/art/ui/. No such sheet has been drawn yet: these paths were tried on
# made-up sheets only (output/shots/art_round3/test_ui.py).
#
#   ui_magnifier  -> ui/magnifier.png, 256 x 256 (2 x 2 squares). The lens is
#                    green on the sheet; it is found, the drawing is scaled
#                    and moved so that the lens lies where prompts.MAGNIFIER
#                    says, and the green is cleared.
#   ui_icons_1/2  -> ui/icon_<name>.png, 128 x 128, each fitted in its tile
#   ui_marks      -> ui/mark_<name>.png, 128 x 128, likewise
#   ui_panels     -> ui/panel_<name>.png, cropped to the panel with NO margin
#                    (its edges are the panel's edges), longer side 192;
#                    ui/paper.png, 128 x 128, opaque; and ui/panels.json with
#                    the measured border of each panel
#   ui_solved     -> ui/stamp_red.png, stamp_green.png (fitted in 256 x 128),
#                    ui/burst_1.png ... burst_4.png (128 x 128, all four cut
#                    with ONE box round the middle of their cells, so that
#                    they lie on each other), ui/ribbon.png (128 x 128)

PANEL_SIDE = 192


def cut_magnifier():
    sheet = "ui_magnifier"
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    g = prompts.MAGNIFIER
    a = np.asarray(im).astype(int)
    green = is_mannequin(a)
    parts = regions(green)
    if not parts or max(p["area"] for p in parts) < 0.02 * green.size:
        # The first real sheet (2026-12-01) came with its background already
        # removed, and the green of the lens with it: the lens was a hole.
        # Then the lens is the largest empty patch closed in by the drawing.
        parts = [p for p in regions(a[..., 3] <= 40) if not p["rim"]]
        if not parts or max(p["area"] for p in parts) < 0.02 * green.size:
            print(f"     {sheet}: no lens found, neither green nor an empty hole closed "
                  "in by the rim; NOT cut")
            return 0
        print(f"     {sheet}: the lens is already empty (no green); taken as the hole "
              "inside the rim")
    lens = max(parts, key=lambda p: p["area"])
    x0, y0, x1, y1 = lens["box"]
    wide, tall = x1 - x0, y1 - y0
    if abs(wide - tall) > 0.08 * max(wide, tall):
        print(f"     {sheet}: the lens is {wide} x {tall} pixels, not round: look at it")
    cx, cy, radius = (x0 + x1) / 2, (y0 + y1) / 2, (wide + tall) / 4
    r, gr, b, alpha = a[..., 0], a[..., 1], a[..., 2], a[..., 3]
    gone = green.copy()
    gone |= grown(gone, max(2, im.width // 300)) & (
        ((gr - r > 12) & (gr - b > 20)) | (np.minimum(np.minimum(r, gr), b) >= PALE))
    out = im.copy()
    out.putalpha(Image.fromarray(np.where(gone, 0, alpha).astype(np.uint8)))
    size = g["size"]
    scale = g["lens_r"] * size / radius
    small = out.resize((max(1, round(im.width * scale)), max(1, round(im.height * scale))),
                       Image.LANCZOS)
    left = round(g["lens_x"] * size - cx * scale)
    top = round(g["lens_y"] * size - cy * scale)
    pad = max(size, *small.size)
    canvas = Image.new("RGBA", (size + 2 * pad, size + 2 * pad), (0, 0, 0, 0))
    canvas.alpha_composite(small, (left + pad, top + pad))
    box = canvas.getchannel("A").point(lambda v: 255 if v > 40 else 0).getbbox()
    lost = max(pad - box[0], pad - box[1], box[2] - pad - size, box[3] - pad - size)
    if lost > 1:
        print(f"     {sheet}: {lost} of {size} pixels of the glass fall off its tile (the "
              "handle is too long for a lens this large)")
    tile = canvas.crop((pad, pad, pad + size, pad + size))
    # Measured on the tile: the hole round the middle of the lens.
    clear = np.asarray(tile.getchannel("A")) <= 40
    here = [p for p in regions(clear)
            if p["box"][0] <= g["lens_x"] * size < p["box"][2]
            and p["box"][1] <= g["lens_y"] * size < p["box"][3] and not p["rim"]]
    if not here:
        print(f"     {sheet}: the lens is not closed all round (the rim has a gap), so the "
              "hole could not be measured on the tile")
    else:
        hx0, hy0, hx1, hy1 = max(here, key=lambda p: p["area"])["box"]
        print(f"     {sheet}: lens on the tile: middle ({(hx0 + hx1) / 2 / size:.3f}, "
              f"{(hy0 + hy1) / 2 / size:.3f}), inner radius "
              f"{(hx1 - hx0 + hy1 - hy0) / 4 / size:.3f} of the image (wanted "
              f"{g['lens_x']}, {g['lens_y']}, {g['lens_r']})")
    save(tile, "ui", "magnifier")
    return 1


def border_of(panel):
    """The border of a panel image (RGBA, cropped to the panel): how many
    pixels from each side its plain middle begins: dict(left, top, right,
    bottom). The middle is the colour of the centre of the panel. From each
    side every line is read up to the middle of the panel, and its border
    ends after its last pixel that is not of that colour. Two readings are taken and the larger, and one pixel more,
    is the border:
    - the EDGE: the usual reach of the lines through the middle half of the
      side, read strictly (a strip of light or shadow along an edge is only
      a little off the middle's colour and belongs to the border);
    - the CORNERS: the furthest reach of any line (but for the furthest 3%:
      stray pixels), read loosely, so that an ornament in a corner, a fold
      or a pin makes the border as wide as it reaches, and the soft shading
      a generated panel has in its middle does not.
    Set on the first real sheet (2026-12-01): read strictly everywhere, the
    shading of the buttons gave borders of 83 of 192 pixels."""
    a = np.asarray(panel.convert("RGBA")).astype(int)
    h, w = a.shape[:2]
    core = a[int(h * 0.4):int(h * 0.6) + 1, int(w * 0.4):int(w * 0.6) + 1, :3]
    middle = np.median(core.reshape(-1, 3), axis=0)
    off = np.where(a[..., 3] > 128, np.abs(a[..., :3] - middle).max(axis=2), 255)

    def firsts(mask):
        # Per line: one past its LAST pixel that is not plain, looking from
        # the side to the middle of the panel (not the first plain pixel:
        # between the two lines of a double border the paper is plain too).
        # A line that is not plain right up to the middle lies in the
        # border of another side and does not count.
        reach = mask.shape[1] // 2
        out = []
        for line in mask[:, :reach]:
            bad = np.flatnonzero(~line)
            last = int(bad[-1]) + 1 if bad.size else 0
            if last < 0.9 * reach:
                out.append(last)
        return out

    def side(d):
        # d: lines along axis 0, walked along axis 1 from index 0
        n = d.shape[0]
        strict = firsts(d[n // 4:n - n // 4] <= 16)
        loose = firsts(d <= 34)
        edge = float(np.median(strict)) if strict else 0.0
        corners = float(np.percentile(loose, 97)) if loose else 0.0
        return int(round(max(edge, corners))) + 1

    return dict(left=side(off), top=side(off.T), right=side(off[:, ::-1]),
                bottom=side(off.T[:, ::-1]))


def even_cells(im, cols, rows):
    """The cells of a sheet whose drawings have long straight dark edges of
    their own (panels): a grid line is only looked for NEAR WHERE AN EVEN
    SPLIT PUTS IT (within 4% of the sheet), and the even split is taken
    where none is found. Reason: the dark border of three panels in a column
    is a line for most of the sheet's height and passes for a grid line
    under the rule of cells_of (seen on a made-up sheet, 2026-12-01)."""
    vertical, horizontal = find_lines(im, is_black)

    def spans(found, size, parts):
        edges = []
        for k in range(parts + 1):
            want = size * k / parts
            near = [r for r in found if abs((r[0] + r[1]) / 2 - want) < 0.04 * size]
            edges.append(min(near, key=lambda r: abs((r[0] + r[1]) / 2 - want)) if near
                         else (round(want), round(want)))
        return [(a[1], b[0]) for a, b in zip(edges, edges[1:])]

    xs, ys = spans(vertical, im.width, cols), spans(horizontal, im.height, rows)
    return [[(x0, y0, x1, y1) for x0, x1 in xs] for y0, y1 in ys]


def cut_panels():
    import json
    sheet = "ui_panels"
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    cols, rows, pieces = prompts.UI_SHEETS[sheet]
    grid = even_cells(im, cols, rows)
    table, done = {}, 0
    for i, (name, _) in enumerate(pieces):
        box = drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {sheet}: cell {i + 1} ({name}) is empty; NOT cut")
            continue
        piece = im.crop(box)
        if name == "paper":
            # Well inside its edge, so that nothing of a rim is repeated.
            inset = round(0.06 * min(piece.size))
            tile = piece.crop((inset, inset, piece.width - inset, piece.height - inset))
            tile = tile.resize((TILE, TILE), Image.LANCZOS).convert("RGB")
            save(tile, "ui", name)
            table[name] = dict(width=TILE, height=TILE, tile=True)
        else:
            k = PANEL_SIDE / max(piece.size)
            tile = piece.resize((max(1, round(piece.width * k)),
                                 max(1, round(piece.height * k))), Image.LANCZOS)
            border = border_of(tile)
            if max(border.values()) > 0.3 * PANEL_SIDE:
                print(f"     {sheet}, {name}: a border of {max(border.values())} of "
                      f"{PANEL_SIDE} pixels: is its middle plain? Look at it")
            save(tile, "ui", name)
            table[name] = dict(width=tile.width, height=tile.height, **border)
        done += 1
    extra.write_text(ART / "ui" / "panels.json", json.dumps(table, indent=1) + "\n")
    return done


def cut_solved():
    sheet = "ui_solved"
    im = load(sheet)
    if im is None:
        return 0
    must_be_cut_out(im, sheet)
    cols, rows, pieces = prompts.UI_SHEETS[sheet]
    grid = cells_of(im, is_black, cols, rows, sheet)
    frames, done = [], 0
    for i, (name, _) in enumerate(pieces):
        cell = grid[i // cols][i % cols]
        box = drawing_box(im, cell)
        if box is None:
            print(f"     {sheet}: cell {i + 1} ({name}) is empty; NOT cut")
            continue
        if name.startswith("burst"):
            frames.append((name, cell, box))
            continue
        size = (2 * TILE, TILE) if name.startswith("stamp") else (TILE, TILE)
        save(fit(im.crop(box), *size), "ui", name)
        done += 1
    # The frames of the burst share one square box round the middle of their
    # cells: the widest any frame reaches from that middle.
    reach = 0
    for name, cell, box in frames:
        mx, my = (cell[0] + cell[2]) / 2, (cell[1] + cell[3]) / 2
        reach = max(reach, mx - box[0], box[2] - mx, my - box[1], box[3] - my)
    for name, cell, box in frames:
        mx, my = (cell[0] + cell[2]) / 2, (cell[1] + cell[3]) / 2
        half = reach + 4
        piece = im.crop((round(mx - half), round(my - half), round(mx + half),
                         round(my + half)))
        save(piece.resize((TILE, TILE), Image.LANCZOS), "ui", name)
        done += 1
    return done


def cut_redraw(sheet):
    """A one-square object that blocks, drawn again with both variants
    (docs/Art.md 12.15: the dune, the snow pile): the old drawing is copied
    to output/old/<name>_before.png once, before the first cut writes over
    it."""
    files = prompts.variants.REDRAWS[sheet]["files"]
    if load(sheet) is None:
        return 0
    old = ART / "objects" / f"{files[0]}.png"
    keep = ROOT / "output" / "old" / f"{files[0]}_before.png"
    if old.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(old.read_bytes())
    return cut_objects(sheet, files, 2, 1)


def cut_ornaments(sheet):
    """The ornaments of a mode (docs/Art.md 12.16): tool/cut_sheets_extra.py."""
    return extra.cut_ornaments(sheet, sys.modules[__name__])


def cut_icon():
    """From sprites/icon_ruby.png once it has come, else icon.png
    (tool/cut_sheets_ruby.py: atomic, the old icons kept in output/old/)."""
    return ruby.launcher_icons(sys.modules[__name__])


def main():
    counts = {
        "objects a person can be on": cut_objects("objects_sit", prompts.SHEET_SIT),
        "indoor objects": cut_objects("objects_indoor", prompts.SHEET_INDOOR),
        # After the indoor sheet: this one drawing replaces its shelf.
        "the shelf again": cut_objects("objects_shelf", ["shelf"], 1, 1),
        "objects of nature": cut_objects(
            "objects_nature", [name for name, _, _ in prompts.NATURE_OBJECTS],
            *prompts.nature_grid()),
        "outdoor objects": cut_objects(
            "objects_outdoor", prompts.SHEET_OUTDOOR + ["door", "window"]),
        "wide objects": cut_wide(),
        "people": cut_tokens("people", PEOPLE, "people"),
        "cats": cut_tokens("cats", CATS, "cats"),
        "things to find": cut_objects(
            "things", [name for name, _ in prompts.THINGS], 3, 2, folder="things"),
        "floors": cut_floors(),
        # After the terrain sheet: this one image replaces its tile floor.
        "tile floor with small tiles": cut_floors(
            "floor_tile", [("tile", None)], 1, 1, alone=True),
        **{f"heads: {sheet}": cut_heads(sheet) for sheet in prompts.HEAD_SHEETS},
        **{f"pieces laid on heads: {sheet}": cut_overlays(sheet)
           for sheet in prompts.OVERLAY_SHEETS},
        "long and L-shaped objects": cut_long(),
        "Christmas cast and lost things": cut_christmas_tokens(),
        "more Christmas lost things": cut_objects(
            "christmas_lost", [name for name, _ in prompts.CHRISTMAS_LOST_MORE], 3, 2,
            folder="christmas"),
        "the toy drum": cut_objects(
            "christmas_lost_2", [name for name, _ in prompts.CHRISTMAS_LOST_2], 1, 1,
            folder="christmas"),
        "Christmas objects": cut_objects("christmas_objects", prompts.CHRISTMAS_SHEET),
        # After the Christmas objects: this one drawing replaces their stall.
        "the stall again": cut_objects("objects_stall", ["stall"], 1, 1),
        # After the objects of nature and of Christmas: the dune and the snow
        # pile drawn again, both variants over theirs (12.15).
        **{f"drawn again: {sheet}": cut_redraw(sheet) for sheet in prompts.variants.REDRAW},
        "the places that wait: one-square objects": cut_objects(
            "objects_waiting", [name for name, _, _ in prompts.WAITING_ONE],
            *prompts.waiting_grid()),
        # The second variants and the bookshelf (2026-12-01, docs/Art.md
        # 12.14): new files only, objects/<name>_2.png and bookshelf.png,
        # cut and fitted like every one-square object. The service counter
        # is a long sheet, objects_long_40, cut with the others below.
        **{f"second variants: {sheet}": cut_objects(
            sheet, prompts.variants.variant_files(sheet), 4, 2)
           for sheet in prompts.variants.VARIANT_SHEETS},
        # The ball basket of the Gym (2026-12-02, docs/Art.md 12.20): new files.
        "ball basket": cut_objects(prompts.rooms.ONE_SHEET, prompts.rooms.ONE_FILES, 2, 1,
                                   even=True),
        "Christmas sleigh": cut_alone("christmas_wide", prompts.CHRISTMAS_WIDE[0]),
        "new places: objects, sheet 1": cut_objects("places_objects_1", prompts.MORE_SHEET_1),
        "new places: objects, sheet 2": cut_objects(
            "places_objects_2", prompts.MORE_SHEET_2, 3, 3),
        "new places: rickshaw": cut_alone("places_wide", prompts.MORE_WIDE[0]),
        # After everything that writes wide/<name>.png.
        "first drawings of long objects, under their series names": first_long_drawings(),
        **{f"long objects: {sheet}": cut_long_sheet(sheet) for sheet in prompts.LONG_SHEETS},
        "Christmas floors": cut_floors("christmas_terrain", prompts.CHRISTMAS_FLOORS, 3, 2),
        # After the Christmas floors: this one image replaces their carpet.
        "festive carpet, pale": cut_floors(
            "floor_festive_carpet", [("festive_carpet", None)], 1, 1, quiet=True, alone=True),
        "the magnifying glass": cut_magnifier(),
        **{f"interface: {sheet}": cut_objects(
            sheet, [name for name, _ in prompts.UI_SHEETS[sheet][2]],
            *prompts.UI_SHEETS[sheet][:2], folder="ui")
           for sheet in ("ui_icons_1", "ui_icons_2", "ui_marks")},
        "interface: panels and paper": cut_panels(),
        "interface: the solved flourish": cut_solved(),
        **{f"ornaments: {sheet}": cut_ornaments(sheet) for sheet in prompts.ornaments.SHEETS},
        # The ruby round (12.24): last, so that its redraws and the necklace
        # go over what the older sheets above wrote.
        **ruby.cut_all(sys.modules[__name__]),
        "launcher icons": cut_icon(),
    }
    for what, n in counts.items():
        print(f"{n:3}  {what}" if n else f"  -  {what}: no sheet in sprites/")
    if ON_WHITE:
        print("cleared of a white background: " + ", ".join(sorted(ON_WHITE)))
    if ON_BLACK:
        print("cleared of a black background: " + ", ".join(sorted(ON_BLACK)))
    print(f"registration: {len(REGISTRATION)} heads and pieces measured, "
          f"{len(FAILED)} failed -> {write_registration()}")
    print(f"own resolution: {len(extra.normalise_art.SIZES)} drawings -> "
          f"{extra.normalise_art.write_sizes(ART)}")
    if FAILED:
        sys.exit("REGISTRATION FAILED (an anchor more than "
                 f"{LIMIT:.0%} of the tile off the head chart; these tiles were not "
                 "written):\n  " + "\n  ".join(FAILED))


if __name__ == "__main__":
    # It takes no arguments: any argument (even --help) stops it before it
    # cuts, since a cut rewrites the art in place (2026-12-05: a run with
    # --help rewrote 107 drawings, restored from git).
    if len(sys.argv) > 1:
        sys.exit("cut_sheets.py takes no arguments; run it bare to cut every "
                 "sheet in sprites/ (docs/Art.md).")
    main()
