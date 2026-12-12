"""Cut and assemble the wall pieces from the PixelLab wall tiles (one tiles_pro call a material)."""
import json, sys
import numpy as np
from common import *

MATS = {
    # class: (raw folder, plain candidates, door, window, label)
    'house': ('plaster', [0, 1, 2, 3, 8, 9, 12, 13], 4, 6, 'cream rendered plaster with a white skirting'),
    'brick': ('brick', [0, 2, 3, 8, 12, 13], 4, 6, 'terracotta brick in running bond'),
    'stone': ('stone', [0, 1, 2, 3, 8, 9, 12], 4, 6, 'dressed pale stone blocks (stations)'),
    'log': ('log', [0, 2, 3, 8, 12, 13], 4, 6, 'stacked round logs'),
    'plank': ('plank', [0, 1, 2, 8, 9, 12], 4, 6, 'weathered weatherboard planks'),
    'glass': ('glass', [0, 2, 8, 12], 4, 6, 'pale glass panes in white frames'),
    'car': ('car', [0, 1, 2, 3, 8, 12, 13], 4, 6, 'train car partition, mahogany panelling, sliding door'),
    'ship': ('ship', [0, 8, 9, 12], 4, 6, 'riveted white steel bulkhead, brass porthole'),
    'cave': ('cave', [0, 3, 8, 9, 13], 4, 6, 'rough cave rock'),
    'castle': ('castle', [0, 1, 2, 3, 8, 9, 12, 13], 4, 6, 'rough castle blocks, narrow shuttered opening'),
}
OVR = json.load(open('wall_override.json')) if __import__('os').path.exists('wall_override.json') else {}
only = sys.argv[1:]


def adjdiff(a):
    return np.median([coldiff(a[:, x], a[:, x + 1]) / a.shape[0] for x in range(a.shape[1] - 1)])


def cap_rows(a):
    m = a[:14, :, :3].astype(float).mean(axis=1)
    d = [np.abs(m[r] - m[r + 1]).sum() for r in range(3, 11)]
    return 3 + int(np.argmax(d)) + 1


def deviating_cols(t, med, c):
    """columns of tile t (below the cap) that differ from the per-pixel median of the plain tiles."""
    d = np.abs(t[..., :3].astype(int) - med[..., :3]).sum(axis=2)
    prof = d[c + 3:].mean(axis=0)
    thr = np.median(prof) * 2 + 20
    cols = np.nonzero(prof > thr)[0]
    runs, cur = [], [cols[0]]
    for x in cols[1:]:
        if x - cur[-1] <= 3:
            cur.append(x)
        else:
            runs.append(cur); cur = [x]
    runs.append(cur)
    run = max(runs, key=len)
    return max(0, run[0] - 2), min(63, run[-1] + 2)


report = {}
for cls, (folder, plains, door_i, win_i, label) in MATS.items():
    if only and cls not in only:
        continue
    o = OVR.get(cls, {})
    plains = o.get('plains', plains); door_i = o.get('door', door_i); win_i = o.get('window', win_i)
    tiles = {i: load(folder, i) for i in range(16)}
    ys, xs = np.nonzero(tiles[plains[0]][..., 3])
    y0, y1 = ys.min(), ys.max() + 1
    tiles = {i: t[y0:y1] for i, t in tiles.items()}
    H = y1 - y0
    # wall along a row
    best = None
    for i in plains:
        t = tiles[i]
        s = wrap_score(t) / max(adjdiff(t), 1)
        if (t[..., 3] == 0).any():
            s += 100
        if best is None or s < best[0]:
            best = (s, i)
    s, pi = best
    med = np.median(np.stack([tiles[i].astype(int) for i in plains]), axis=0)
    base = tiles[pi]
    if s <= 1.6 or o.get('keep_whole'):
        row = base.copy(); how = f'tile {pi} whole (seam ratio {s:.2f})'
    else:
        row, sc = periodic(base, T_choices=(64, 32), slack=9, margin=o.get('margin', 1))
        row = row.copy(); how = f'tile {pi} made periodic (seam ratio was {s:.2f})'
    c = o.get('cap', cap_rows(row))
    save(row, f'{OUT}{cls}_wall_row.png')
    # cap along a column: the top band seen from above, turned so its lit edge faces left
    band = row[:c]
    cap = np.rot90(band, 1).copy()          # c wide x 64 tall
    save(cap, f'{OUT}{cls}_cap_col.png')
    S = 64
    def canvas():
        return np.zeros((S, S, 4), np.uint8)
    def paste(dst, src, x, y):
        h, w = src.shape[:2]
        h2 = min(h, S - y); w2 = min(w, S - x)
        if h2 <= 0 or w2 <= 0:
            return
        m = src[:h2, :w2, 3] > 0
        dst[y:y + h2, x:x + w2][m] = src[:h2, :w2][m]
    post = band[:, :c].copy()
    post_sq = np.rot90(band, 1)[:c].copy()   # c x c from the cap turned
    # outer corner: wall runs right from the corner, cap runs down from it (a room's top-left corner)
    oc = canvas(); paste(oc, row, 0, 0); paste(oc, cap, 0, 0); paste(oc, post_sq, 0, 0)
    save(oc, f'{OUT}{cls}_outer_corner.png')
    # inner corner: a cap coming down from above meets the top of a wall that runs right
    ic = canvas(); yy = S - H; paste(ic, row, 0, yy); paste(ic, cap[:yy + c], 0, 0); paste(ic, post_sq, 0, yy)
    save(ic, f'{OUT}{cls}_inner_corner.png')
    # T-join: a wall along the row, a cap leaving it downward in the middle
    tj = canvas(); paste(tj, row, 0, 0); mx = S // 2 - c // 2; paste(tj, cap, mx, 0); paste(tj, post_sq, mx, 0)
    save(tj, f'{OUT}{cls}_t_join.png')
    # end: the wall stops on the right; its end face in shade
    en = row.copy().astype(float)
    en[:, -5:, :3] *= 0.72
    en[:, -1:, :3] *= 0.7
    en[:c, -5:, :3] = row[:c, -5:, :3] * 0.9
    en = en.astype(np.uint8)
    save(en, f'{OUT}{cls}_end.png')
    # closed door and window: their slice pasted into the row so both edges continue the row
    out = {}
    for piece, ti in [('door_closed', door_i), ('window', win_i)] + list(o.get('extra', {}).items()):
        t = tiles[ti]
        a0, a1 = deviating_cols(t, med, c)
        a0, a1 = o.get(piece + '_cols', [a0, a1])
        p = row.copy()
        p[c:, a0:a1 + 1] = t[c:, a0:a1 + 1]
        if piece == 'window':
            sl = p[c:, a0:a1 + 1]
            lum = sl[..., :3].astype(int).sum(axis=2)
            hole = lum < o.get('dark', 140)
            lab, n = components(hole)
            sizes = [(lab == k).sum() for k in range(1, n + 1)]
            if n:
                for k in range(1, n + 1):
                    if sizes[k - 1] >= 12:
                        sl[lab == k] = 0
        save(p, f'{OUT}{cls}_{piece}.png')
        out[piece] = f'tile {ti}, columns {a0}-{a1}'
    report[cls] = {'label': label, 'height': int(H), 'cap': int(c), 'row': how, **out}
    print(cls, report[cls])
old = json.load(open('walls_report.json')) if __import__('os').path.exists('walls_report.json') else {}
old.update(report)
json.dump(old, open('walls_report.json', 'w'), indent=1)
