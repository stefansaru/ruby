"""Shared helpers for the border pieces (agent scratch, 2026-12-12)."""
import numpy as np
from PIL import Image

RAW = 'C:/Users/stefa/github/ruby/sprites/pixellab/borders/raw/'
OUT = 'C:/Users/stefa/github/ruby/sprites/pixellab/borders/'


def load(name, i):
    im = Image.open(f'{RAW}{name}/{i}.png').convert('RGBA')
    a = np.array(im)
    a[..., 3] = np.where(a[..., 3] >= 128, 255, 0)
    a[a[..., 3] == 0] = 0
    return a


def components(alpha):
    """8-connected components of alpha>0: label array and count."""
    h, w = alpha.shape
    lab = np.zeros((h, w), int)
    n = 0
    for y in range(h):
        for x in range(w):
            if alpha[y, x] and not lab[y, x]:
                n += 1
                stack = [(y, x)]
                lab[y, x] = n
                while stack:
                    cy, cx = stack.pop()
                    for dy in (-1, 0, 1):
                        for dx in (-1, 0, 1):
                            ny, nx = cy + dy, cx + dx
                            if 0 <= ny < h and 0 <= nx < w and alpha[ny, nx] and not lab[ny, nx]:
                                lab[ny, nx] = n
                                stack.append((ny, nx))
    return lab, n


def drop_left_stubs(a):
    """Remove components touching the left edge that are not the largest (bleed from a neighbour cell)."""
    lab, n = components(a[..., 3] > 0)
    if n <= 1:
        return a
    a = a.copy()
    for k in range(1, n + 1):
        ys, xs = np.nonzero(lab == k)
        if xs.min() <= 1 and xs.max() < 36 and (ys.max() - ys.min()) < 50:
            a[lab == k] = 0
    return a


def crop(a):
    ys, xs = np.nonzero(a[..., 3])
    return a[ys.min():ys.max() + 1, xs.min():xs.max() + 1]


def crop_rows(a):
    ys, xs = np.nonzero(a[..., 3])
    return a[ys.min():ys.max() + 1]


def coldiff(c1, c2):
    return float(np.abs(c1.astype(int) - c2.astype(int)).sum())


def periodic(a, T_choices=(32, 16, 64), slack=7, margin=2):
    """a: rows x cols RGBA, content running left-right. Returns a 64-wide piece that repeats seamlessly,
    built from a segment [s, s+L) whose following column s+L matches column s, adjusted to length T
    by duplicating or removing the flattest columns. Also returns the seam score."""
    ys, xs = np.nonzero(a[..., 3])
    x0, x1 = xs.min() + margin, xs.max() - margin
    best = None
    for T in T_choices:
        for L in range(max(4, T - slack), T + slack + 1):
            for s in range(x0, x1 - L + 1):
                if s + L > x1:
                    break
                sc = coldiff(a[:, s], a[:, s + L]) + 0.5 * coldiff(a[:, s + L - 1], a[:, s - 1])
                sc = sc / a.shape[0] + 2.0 * abs(L - T)
                if T == 64:
                    sc += 3
                if best is None or sc < best[0]:
                    best = (sc, T, L, s)
    sc, T, L, s = best
    seg = [a[:, s + k].copy() for k in range(L)]
    while len(seg) < T:
        d = [coldiff(seg[k], seg[k + 1]) for k in range(len(seg) - 1)]
        k = int(np.argmin(d))
        seg.insert(k, seg[k].copy())
    while len(seg) > T:
        d = [coldiff(seg[k], seg[k + 1]) for k in range(len(seg) - 1)]
        k = int(np.argmin(d))
        seg.pop(k)
    seg = np.stack(seg, axis=1)
    out = np.concatenate([seg] * (64 // T), axis=1)
    return out, sc


def wrap_score(a):
    """seam score of a 64-wide piece repeated: last column vs first."""
    return coldiff(a[:, -1], a[:, 0]) / a.shape[0]


def save(a, path):
    Image.fromarray(a.astype(np.uint8), 'RGBA').save(path)


def tile4(a, horizontal=True):
    if horizontal:
        return np.concatenate([a] * 4, axis=1)
    return np.concatenate([a] * 4, axis=0)
