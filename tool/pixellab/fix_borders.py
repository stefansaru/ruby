"""The border pieces of the game, made from the PixelLab drafts (docs/Borders.md 5).

Reads sprites/pixellab/borders/ (the drafts, 64 art px a square, never changed here)
and writes assets/art/borders/, the pieces the board lays (lib/widgets/border_paint.dart).
Run from the repo root: python tool/pixellab/fix_borders.py

The faults it fixes, cheaply, with Pillow (owner, 2026-12-12: "The pieces in
sprites/pixellab/borders/ need fixing first (strips too tall, castle openings too
wide, railings without posts)"; agent, 2026-12-13):

- A low edge rises at most 16 px (docs/Borders.md 1, so that it hides no head): a
  strip along a row taller than 16 is cut down by removing the rows most like their
  neighbour (the long middle of a picket, the plain body of a kerb), one at a time, so
  the rails, the tips and the outline stay; an organic strip (hedge, bush lines) is
  halved instead and laid twice, keeping its leaves round. A strip down a column is
  cut to 16 px wide the same way.
- A wall's see-through face is 34 px under a 5 px cap (R2): the drafts are 34 to 37;
  the face rows most like their neighbour are removed, the same rows from the plain
  wall, its door and its window so that their courses line up.
- The bottom lip (18 px, R2) is the cap and the face's last 13 rows; with a window,
  the 13 rows down to the window's sill; with a closed door, the door's foot.
- The railings without posts (wood, iron) get a post every square, at its left edge.
- The castle's window openings are narrowed to 6 px (an arrow slit), filled from the
  plain wall.
"""
import os
import sys

import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC = os.path.join(ROOT, 'sprites', 'pixellab', 'borders')
OUT = os.path.join(ROOT, 'assets', 'art', 'borders')

CAP = 5
FACE = 34
LIP = 18
LOW = 16
CAP_WIDE = 8

WALLS = ['brick', 'car', 'castle', 'cave', 'glass', 'house', 'log', 'plank', 'ship', 'stone']
STRIPS = [
    'bollards', 'brick_yard_wall', 'bush_line', 'deck_edge', 'float_line', 'gutter', 'hedge',
    'iron_railing', 'kerb', 'low_stone_wall', 'marker_poles', 'picket_fence', 'platform_edge',
    'post_rail_fence', 'quay_edge', 'rink_boards', 'rope_pegs', 'rope_posts', 'sand_fence',
    'sett_band', 'ship_rail', 'snow_fence', 'snow_kerb', 'snowy_bush_line', 'station_railing',
    'wood_railing',
]
# Halved and laid twice rather than cut: their leaves would turn to stripes.
ORGANIC = {'hedge', 'bush_line', 'snowy_bush_line'}
# A post every square, at the left edge of the row and the top of the column.
POSTS = {'wood_railing', 'iron_railing'}


def load(name):
    return np.asarray(Image.open(os.path.join(SRC, name + '.png')).convert('RGBA')).astype(np.int32)


def save(a, name):
    Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, name + '.png'))


def trim_rows(a):
    """The rows from the first to the last with an opaque pixel."""
    rows = np.nonzero(a[..., 3].max(1) > 0)[0]
    return a[rows.min():rows.max() + 1] if len(rows) else a


def row_cost(a, i):
    """How unlike row i is its neighbours: what removing it would lose."""
    up = np.abs(a[i] - a[i - 1]).sum()
    down = np.abs(a[i] - a[i + 1]).sum() if i + 1 < len(a) else up
    return min(up, down)


def carve_rows(a, target, keep_top=0, keep_bottom=0):
    """Remove rows of a, most like their neighbour first, until target rows remain.
    Returns the kept row indices (into the original)."""
    kept = list(range(len(a)))
    while len(kept) > target:
        cur = a[kept]
        lo, hi = max(1, keep_top), len(kept) - max(1, keep_bottom)
        if hi <= lo:
            break
        best = min(range(lo, hi), key=lambda i: row_cost(cur, i))
        kept.pop(best)
    return kept


def halve(a):
    """Every second pixel each way (nearest), laid twice along the row."""
    h = a[::2, ::2]
    return np.concatenate([h, h], 1)[:, :64] if h.shape[1] * 2 >= 64 else h


def add_posts(a, vertical=False):
    """A post at the start of the strip: the strip's darkest opaque colour, a
    lighter middle, the strip's full height (its width for a column)."""
    a = a.copy()
    if vertical:
        a = a.transpose(1, 0, 2)
    op = a[..., 3] > 0
    if not op.any():
        return a
    rgb = a[..., :3][op]
    lum = rgb.sum(1)
    dark = rgb[lum.argmin()]
    mid = rgb[np.argsort(lum)[len(lum) // 2]]
    rows = np.nonzero(op.any(1))[0]
    top, bottom = rows.min(), rows.max() + 1
    for x, colour in ((1, dark), (2, mid), (3, mid), (4, dark)):
        a[top:bottom, x, :3] = colour
        a[top:bottom, x, 3] = 255
    a[top, 1:5, :3] = dark
    if vertical:
        a = a.transpose(1, 0, 2)
    return a


def low_row(name):
    a = trim_rows(load(name + '_row'))
    if name in POSTS:
        a = add_posts(a)
    if len(a) > LOW:
        if name in ORGANIC:
            a = halve(a)
            if len(a) > LOW:
                a = a[carve_rows(a, LOW)]
        else:
            a = a[carve_rows(a, LOW)]
    return a


def low_col(name):
    a = load(name + '_col')
    cols = np.nonzero(a[..., 3].max(0) > 0)[0]
    a = a[:, cols.min():cols.max() + 1]
    if name in POSTS:
        a = add_posts(a, vertical=True)
    if a.shape[1] > LOW:
        t = a.transpose(1, 0, 2)
        if name in ORGANIC:
            t = halve(t)
        if t.shape[0] > LOW:
            t = t[carve_rows(t, LOW)]
        a = t.transpose(1, 0, 2)
    return a


def narrow_window(win, wall, width=6):
    """The window's opening narrowed to [width] px, filled from the plain wall."""
    win = win.copy()
    clear = win[..., 3] == 0
    cols = np.nonzero(clear.any(0))[0]
    if not len(cols):
        return win
    left, right = cols.min(), cols.max() + 1
    mid = (left + right) // 2
    keep = range(mid - width // 2, mid + width - width // 2)
    for x in range(left - 2, right + 2):
        if x in keep or x < 0 or x >= win.shape[1]:
            continue
        rows = np.nonzero(clear[:, max(left, min(x, right - 1))])[0]
        if not len(rows):
            continue
        y0, y1 = max(CAP, rows.min() - 2), rows.max() + 1
        win[y0:y1, x] = wall[y0:y1, x]
    # the frame round the slit: the wall's darkest colour, one pixel
    op = wall[..., 3] > 0
    dark = wall[..., :3][op][wall[..., :3][op].sum(1).argmin()]
    rows = np.nonzero(clear[:, mid])[0]
    for x in (keep.start - 1, keep.stop):
        win[rows.min():rows.max() + 1, x, :3] = dark
        win[rows.min():rows.max() + 1, x, 3] = 255
    return win


def darkest(a):
    """The material's darkest step: the colour at the darkest 3% of its
    opaque pixels (docs/Borders.md 1: "Every border is drawn in its own
    material's darkest step ... never in the outline brown-black")."""
    op = a[..., 3] > 0
    rgb = a[..., :3][op]
    lum = rgb @ np.array([299, 587, 114])
    return rgb[np.argsort(lum)[max(0, len(lum) * 3 // 100)]]


def edged(a, rows=(), cols=(), colour=None):
    """[a] with the given rows and columns in [colour], where opaque."""
    a = a.copy()
    for r in rows:
        m = a[r, :, 3] > 0
        a[r, m, :3] = colour
    for c in cols:
        m = a[:, c, 3] > 0
        a[m, c, :3] = colour
    return a


def wall_set(mat):
    row = load(f'{mat}_wall_row')
    door = load(f'{mat}_door_closed')
    window = load(f'{mat}_window')
    if mat == 'castle':
        window = narrow_window(window, row)
        shut = narrow_window(load('castle_window_shuttered'), row, width=10)
    h = min(len(row), len(door), len(window))
    row, door, window = row[:h], door[:h], window[:h]
    # The same face rows out of all three, chosen on the plain wall; the
    # window's opening rows are kept whole.
    open_rows = set(np.nonzero((window[..., 3] == 0).any(1))[0].tolist())
    face = row[CAP:]
    kept = list(range(len(face)))
    while len(kept) > FACE:
        cur = face[kept]
        options = [i for i in range(1, len(kept) - 1) if kept[i] + CAP not in open_rows] or \
            list(range(1, len(kept) - 1))
        best = min(options, key=lambda i: row_cost(cur, i))
        kept.pop(best)
    rows = list(range(CAP)) + [CAP + k for k in kept]
    out = {'face': row[rows], 'face_door': door[rows], 'face_window': window[rows]}
    if mat == 'castle':
        out['face_window_shuttered'] = shut[:h][rows]
    f = out['face']
    body = LIP - CAP
    out['lip'] = np.concatenate([f[:CAP], f[-body:]], 0)
    out['lip_door'] = np.concatenate([out['face_door'][:CAP], out['face_door'][-body:]], 0)
    w = out['face_window']
    clear_rows = np.nonzero((w[..., 3] == 0).any(1))[0]
    sill = min(len(w), (clear_rows.max() + 4) if len(clear_rows) else len(w))
    out['lip_window'] = np.concatenate([w[:CAP], w[max(CAP, sill - body):sill]], 0)
    # The closed door alone (the columns where it differs from the plain
    # wall), drawn solid over the see-through face (R2: a closed door stands
    # in the wall).
    diff = np.abs(out['face_door'][CAP:] - out['face'][CAP:]).sum((0, 2))
    cols = np.nonzero(diff > 40 * FACE)[0]
    leaf = np.zeros_like(out['face_door'])
    if len(cols):
        a, b = max(0, cols.min() - 1), min(64, cols.max() + 2)
        leaf[CAP:, a:b] = out['face_door'][CAP:, a:b]
    out['door_leaf'] = leaf
    # The jamb of an open door's gap: the end piece's shaded last columns.
    end = load(f'{mat}_end')[:h][rows]
    out['face_jamb'] = end[:, -3:]
    out['lip_jamb'] = np.concatenate([end[:CAP, -3:], end[-body:, -3:]], 0)
    # The side cap, CAP_WIDE px wide (docs/Borders.md 1: "its side cap 7 px
    # inside the line"; 8 so that a party wall splits 4 + 4): the drafts' 4
    # to 9 columns laid out to 8 by repeating or dropping their middle ones.
    cap = load(f'{mat}_cap_col')
    idx = np.round(np.linspace(0, cap.shape[1] - 1, CAP_WIDE)).astype(int)
    out['cap'] = cap[:, idx]
    # The edges in the material's darkest step, so that the wall reads
    # without a dark line: the cap's two sides, the top of every face and
    # lip (their cap's edge on the line).
    dark = darkest(row)
    out['cap'] = edged(out['cap'], cols=(0, CAP_WIDE - 1), colour=dark)
    for k in list(out):
        if k.startswith(('face', 'lip')) and 'jamb' not in k:
            out[k] = edged(out[k], rows=(0,), colour=dark)
    return out


def main():
    os.makedirs(OUT, exist_ok=True)
    report = []
    for mat in WALLS:
        for piece, a in wall_set(mat).items():
            save(a, f'{mat}_{piece}')
            report.append(f'{mat}_{piece} {a.shape[1]}x{a.shape[0]}')
    for name in STRIPS:
        r = low_row(name)
        c = low_col(name)
        assert len(r) <= LOW and c.shape[1] <= LOW, name
        save(r, f'{name}_row')
        save(c, f'{name}_col')
        report.append(f'{name}_row {r.shape[1]}x{r.shape[0]}, {name}_col {c.shape[1]}x{c.shape[0]}')
    print('\n'.join(report))
    print(len(os.listdir(OUT)), 'files in', OUT, file=sys.stderr)


if __name__ == '__main__':
    main()
