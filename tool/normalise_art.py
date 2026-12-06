"""Every drawing stored at its own resolution (owner, 2026-12-04).

The owner: "estimate the optimum resolution, and then try to analyze each image
of the grid in order to determine its respective resolution, then to
iteratively process the image until it matches the estimated resolution ...
This way we would decrease sprite size significantly". Rulings that day: both
smaller and even; a drawing finer than the target is brought down to about 80
art pixels a square; a coarser one is kept as it is (stored at its own grid,
no upscaling filter) until it is drawn again; the tool is built now, tried on
a copy, and run for real once the pending sheets are in.

The files under assets/art are 128 pixels a square (a square of the map is
one 128 x 128 tile; a wide drawing 256 x 128 and so on). The art drawn into
them has its own pixel, measured on its sheet by output/lowres_1204 (its
`measure.csv`: art pixels per square, P). The target is 80 (docs/Art.md
12.37). Each drawing of the board (objects/, wide/, floors/), the faces and
figures, the finds and the looks is written again at a new native size:

- P from OWN_BELOW (60) up, or not measured: DOWN to TARGET a square.
  Shrunk on premultiplied alpha (no dark fringes), Lanczos (as
  tool/pixel_pass.py, chosen there by looking), then: a pixel that is half
  the drawing's dark ink or more stays ink (INK_SHARE: thin shelves are not
  greyed away); the silhouette keeps its outline where the source had one
  (a line darker than the drawing, not only near black); colours snapped to
  the drawing's own palette (its flat colours) when one is near (not on
  floors, whose straws and seams are not flat colours); hard alpha.
- P under OWN_BELOW: OWN grid, one stored pixel per art pixel. The art
  pixel in the 128 file is 128 / P file pixels (2.1 to 4); its phase is
  found from the colour edges, each cell is read at its middle half, and the
  candidates N = round(P) - 1 .. + 3 a square (and a plain shrink to
  round(P)) are each compared with the file at phone size: the closest is
  kept (the "iterate until it matches" of the owner's idea). The brief said
  "own grid up to 80"; between 60 and 84 the grid cannot be found again in
  the 128 file (see OWN_BELOW), so those go to 80, within a quarter of their
  own.
- A file newer than the measure (cut again since) is measured on itself;
  a drawing finer than about 64 cannot be, and goes to TARGET.
- KEEP (the ball baskets) and everything else (ui/: icons, panels,
  ornaments, drawn at their own sizes, not per square): pixels kept as they
  are, only the PNG compressed better (lossless). `--ui-skip` copies ui/
  untouched.

A file of n x m squares comes out n*N x m*N; the game draws every drawing
whole into its rectangle with the nearest pixel (lib/widgets/art.dart
`artFilter`, case_grid.dart `_image`, piece.dart), so it needs no other
change. A manifest (`sizes.json`) lists for each file its squares, its
pixels a square, how it was made and how close it is to the original.

PNG: indexed (at most 255 colours and transparent: `limit_colours`), then
oxipng level 6 when the `pyoxipng` module can be imported (else Pillow's
optimiser; oxipng saves about a further 10%). `--zopfli` was tried: ten
times slower and no smaller.

    python tool/normalise_art.py run --dst output/normalise_try/art
    python tool/normalise_art.py run --dst output/normalise_try/art --only objects/table.png
    python tool/normalise_art.py check --src output/normalise_try/art

The cutters call `on_save(image, path)` for every file they write, and
`note_source(piece, scale)` where they shrink a piece of a sheet into its
tile (output/normalise_try/cutters.patch), so a new sheet comes out at its
own resolution with no second step.
"""

import argparse
import csv
import hashlib
import io
import json
import shutil
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

import hand_fixed  # the owner's hand fixes, never written over (problem 96, 2026-12-05)

ROOT = Path(__file__).resolve().parent.parent
ART = ROOT / "assets" / "art"
# Where each file's measure is (one row per file; art_px_per_square, sure,
# copy_of), made by output/lowres_1204/trace_cut.py + analyse.py.
MEASURE = ROOT / "output" / "lowres_1204" / "measure.csv"
TILE = 128          # file pixels a square in the files the cutters write
TARGET = 80         # art pixels a square (docs/Art.md 12.37)
KEEP_UP_TO = 84     # the brief's line (own grid up to here); see OWN_BELOW
# A drawing coarser than this is kept on its own grid; from here up it is
# brought to TARGET. Why not KEEP_UP_TO (agent, 2026-12-04, the trial in
# output/normalise_try): within the band an art pixel is only 1.5 to 2.1
# pixels of the 128 file, too few to find its grid again: the wood floor
# (measured 76) lost the dark seams between its planks, which are finer than
# the pixel measured, and the glasses (no sheet measure) came out jagged.
# Under 60 the pixel is 2.1 file pixels or more and the grid is found.
OWN_BELOW = 60
INK_FLOORS = True   # the ink rule on floors too (the wood's seams)
INK_SHARE = 0.5     # a pixel half dark ink or more stays ink (0.4 made the ball basket's wire heavy)
MIN_PER_SQUARE = 16
# Drawings left at 128 a square (only compressed better): a fine wire mesh
# whose bars are one or two pixels of the 128 file aliases at 80 into a
# dark tangle (the ball baskets, the trial of 2026-12-04). For the owner to
# confirm; empty the set to bring them down too.
KEEP = {"objects/ball_basket.png", "objects/ball_basket_2.png"}
PHONE = 110         # device pixels a square on the middle grids (list.md 2)

# Folders whose drawings are laid per square, and their group in the report.
GROUPS = {
    "objects": "board", "wide": "board", "floors": "floor",
    "people_heads": "face", "cats_heads": "face", "christmas_heads": "face",
    "people": "figure", "cats": "figure", "christmas": "figure",
    "things": "find", "overlays": "overlay",
}


def group_of(rel):
    folder = rel.split("/")[0]
    if folder == "christmas" and Path(rel).stem.startswith("lost_"):
        return "find"
    return GROUPS.get(folder, "ui")


# --------------------------------------------------------------------------
# The art pixel (the run-length measure of output/lowres_1204/blocks.py)

TOL = 14


def _runs(a, op):
    d = np.abs(np.diff(a, axis=1)).max(axis=2) > TOL
    same = (~d) & op[:, 1:] & op[:, :-1]
    out = []
    for row in same:
        if not row.any():
            continue
        r = np.concatenate(([0], row.astype(np.int8), [0]))
        dd = np.diff(r)
        out.append(np.where(dd == -1)[0] - np.where(dd == 1)[0] + 1)
    return np.concatenate(out) if out else np.array([], dtype=int)


def block_of(im, hi=48):
    """(the art pixel in pixels of [im], sureness 0..1): the most common
    one-colour stretch along rows and columns."""
    a = np.asarray(im.convert("RGBA"), dtype=np.int16)
    op = a[:, :, 3] > 200
    r = np.concatenate((_runs(a[:, :, :3], op), _runs(a[:, :, :3].transpose(1, 0, 2), op.T)))
    r = r[(r >= 2) & (r <= hi * 3)]
    if len(r) < 50:
        return float("nan"), 0.0
    hist = np.bincount(r, minlength=int(hi * 3) + 2).astype(float)
    k = np.array([0.25, 0.5, 1, 0.5, 0.25])
    hs = np.convolve(hist, k / k.sum(), mode="same")
    hs[:2] = 0
    top = hs[: int(hi) + 1].max()
    peak = None
    for n in range(2, int(hi) + 1):
        if hs[n] >= 0.6 * top and hs[n] >= hs[n - 1] and hs[n] >= hs[n + 1]:
            peak = n
            break
    if peak is None:
        peak = int(np.argmax(hs[: int(hi) + 1]))
    lo_i, hi_i = max(2, int(peak * 0.75)), int(peak * 1.25) + 1
    w = hist[lo_i:hi_i + 1]
    xs = np.arange(lo_i, hi_i + 1)
    b = float((w * xs).sum() / max(w.sum(), 1))
    return b, float(w.sum() / max(hist[2: int(hi) * 3].sum(), 1))


def per_square_of_source(piece, scale):
    """Art pixels a square of a drawing shrunk from sheet piece [piece] by
    [scale] into a TILE-a-square file, and the sureness."""
    b, sure = block_of(piece)
    if not b == b:  # nan
        return None, 0.0
    return TILE / (b * scale), sure


def per_square_of_file(im):
    """The same, measured on the 128-a-square file itself: only good for a
    drawing coarser than about 64 (its pixel two file pixels or more); a
    finer one has no stretches to count and answers None."""
    b, sure = block_of(im, hi=24)
    if not b == b or b < 2.0 or sure < 0.2:
        return None, sure
    return TILE / b, sure


def read_measure(path=MEASURE):
    out = {}
    if not Path(path).exists():
        return out
    with open(path, newline="") as f:
        for r in csv.DictReader(f):
            p = r.get("art_px_per_square") or ""
            out[r["file"]] = dict(
                p=float(p) if p else None,
                sure=float(r["sure"]) if r.get("sure") else 0.0,
                copy_of=r.get("copy_of") or "")
    for rel, m in out.items():
        src = out.get(m["copy_of"])
        if m["p"] is None and src is not None:
            m["p"], m["sure"] = src["p"], src["sure"]
    return out


# --------------------------------------------------------------------------
# Pixels


def premul(im):
    a = np.asarray(im.convert("RGBA"), dtype=np.float64)
    a[:, :, :3] *= a[:, :, 3:4] / 255.0
    return a


def from_premul(pm):
    """Straight RGBA uint8 with hard alpha (128) from premultiplied floats."""
    a = pm[:, :, 3]
    on = a >= 128
    rgb = np.zeros(pm.shape[:2] + (3,))
    np.divide(pm[:, :, :3] * 255.0, a[:, :, None], out=rgb, where=a[:, :, None] > 0)
    out = np.zeros(pm.shape[:2] + (4,), dtype=np.uint8)
    out[:, :, :3] = np.clip(np.round(rgb), 0, 255) * on[:, :, None]
    out[:, :, 3] = on * 255
    return out


def sample(pm, xs, ys, wrap):
    """Bilinear premultiplied samples of [pm] at (xs, ys), in pixel
    coordinates (a pixel's middle is i + 0.5). Outside: transparent, or the
    tile again when [wrap]."""
    h, w = pm.shape[:2]
    u, v = xs - 0.5, ys - 0.5
    x0, y0 = np.floor(u).astype(int), np.floor(v).astype(int)
    fx, fy = (u - x0)[..., None], (v - y0)[..., None]
    if wrap:
        def at(y, x):
            return pm[y % h, x % w]
    else:
        pad = np.pad(pm, ((1, 1), (1, 1), (0, 0)))

        def at(y, x):
            return pad[np.clip(y + 1, 0, h + 1), np.clip(x + 1, 0, w + 1)]
    return ((at(y0, x0) * (1 - fx) + at(y0, x0 + 1) * fx) * (1 - fy)
            + (at(y0 + 1, x0) * (1 - fx) + at(y0 + 1, x0 + 1) * fx) * fy)


def palette(rgba, colours=64):
    """The drawing's own colours: those of its flat parts (a pixel like its
    four neighbours), where the shrink to 128 left the sheet's colours."""
    a = rgba.astype(np.int16)
    op = a[:, :, 3] == 255
    flat = op.copy()
    for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
        n = np.roll(a, (dy, dx), axis=(0, 1))
        flat &= (n[:, :, 3] == 255) & (np.abs(n[:, :, :3] - a[:, :, :3]).max(2) <= 10)
    px = a[flat][:, :3] if flat.sum() >= 64 else a[op][:, :3]
    if len(px) == 0:
        return np.zeros((0, 3))
    q = Image.fromarray(px.reshape(1, -1, 3).astype(np.uint8), "RGB").quantize(
        colours, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    pal = np.array(q.getpalette()[: 3 * colours], dtype=np.float64).reshape(-1, 3)
    return pal[np.unique(np.asarray(q))]


def snap(out, pal, limit=36.0):
    """Each opaque colour of [out] (straight uint8) to the nearest colour of
    [pal] when one is within [limit]: no muddy in-between colours, while a
    small bright detail the palette lacks (a spark, a bead) keeps its own."""
    if len(pal) == 0:
        return out
    op = out[:, :, 3] > 0
    px = out[op][:, :3].astype(np.float64)
    d = ((px[:, None, :] - pal[None, :, :]) ** 2).sum(2)
    i = d.argmin(1)
    near = d[np.arange(len(px)), i] <= limit * limit
    px[near] = pal[i[near]]
    res = out.copy()
    res[op, :3] = np.round(px).astype(np.uint8)
    return res


def limit_colours(out, most=255):
    """At most [most] opaque colours (and transparent): what the snap left
    of its own (a spark the palette lacked) is merged to its nearest, so
    the file can be indexed (a quarter of the bytes of RGBA)."""
    op = out[:, :, 3] > 0
    px = out[op][:, :3]
    if len(np.unique(px.view([("", px.dtype)] * 3))) <= most:
        return out
    q = Image.fromarray(px.reshape(1, -1, 3), "RGB").quantize(
        most, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    pal = np.array(q.getpalette()[: 3 * most], dtype=np.uint8).reshape(-1, 3)
    res = out.copy()
    res[op, :3] = pal[np.asarray(q).reshape(-1)]
    return res


def luminance(rgb):
    return rgb @ np.array([0.3, 0.59, 0.11])


# --------------------------------------------------------------------------
# Own grid: one stored pixel per art pixel


def _edges(pm, axis):
    """The strength of the colour edges between neighbouring columns (axis
    1) or rows (0): entry j is the edge at coordinate j + 1."""
    d = np.abs(np.diff(pm, axis=axis)).sum(2)
    return d.sum(0) if axis == 1 else d.sum(1)


def _origin(profile, period):
    """Where the art pixels' edges fall, as an origin in -T/2 .. T/2: the
    phase of the edge profile at the period."""
    pos = np.arange(1, len(profile) + 1)
    z = (profile * np.exp(2j * np.pi * pos / period)).sum()
    o = (np.angle(z) / (2 * np.pi) * period) % period
    return o - period if o > period / 2 else o


def own_grid(pm, squares, n, wrap):
    """[pm] (a TILE-a-square file, premultiplied) read on a grid of [n] a
    square: (straight RGBA, the error of the rebuilt file)."""
    h, w = pm.shape[:2]
    t = TILE / n
    nx, ny = squares[0] * n, squares[1] * n
    # A floor tiles: n cells make exactly its 128, so only the phase moves.
    ox, oy = _origin(_edges(pm, 1), t), _origin(_edges(pm, 0), t)
    f =np.array([-0.25, 0.0, 0.25]) * t
    cx = ox + (np.arange(nx) + 0.5) * t
    cy = oy + (np.arange(ny) + 0.5) * t
    xs = cx[None, :, None, None] + f[None, None, None, :]
    ys = cy[:, None, None, None] + f[None, None, :, None]
    xs, ys = np.broadcast_arrays(xs, ys)
    cells = sample(pm, xs, ys, wrap).mean(axis=(2, 3))
    out = from_premul(cells)
    return out, (ox, oy, t)


def rebuild(out, grid, size, wrap):
    """[out] laid back on the TILE-a-square file it came from, as
    premultiplied floats: the check that the grid is the drawing's."""
    ox, oy, t = grid
    w, h = size
    kx = np.floor((np.arange(w) + 0.5 - ox) / t).astype(int)
    ky = np.floor((np.arange(h) + 0.5 - oy) / t).astype(int)
    if wrap:
        kx, ky = kx % out.shape[1], ky % out.shape[0]
    else:
        kx, ky = np.clip(kx, 0, out.shape[1] - 1), np.clip(ky, 0, out.shape[0] - 1)
    return premul(Image.fromarray(out[ky][:, kx], "RGBA"))


def rebuild_error(pm, back):
    on = (pm[:, :, 3] > 0) | (back[:, :, 3] > 0)
    if not on.any():
        return 0.0
    return float(np.abs(back - pm)[on].mean() / 255.0)


# --------------------------------------------------------------------------
# Down to the target


def down(im, squares, n, wrap, ink=True):
    """[im] (TILE a square) shrunk to [n] a square, pixel-art aware."""
    nx, ny = squares[0] * n, squares[1] * n
    src = np.asarray(im.convert("RGBA"), dtype=np.float64)
    big = im.convert("RGBA")
    if wrap:
        # Three by three, so the edges shrink as the tile repeats.
        w, h = big.size
        tiled = Image.new("RGBA", (3 * w, 3 * h))
        for i in range(3):
            for j in range(3):
                tiled.paste(big, (i * w, j * h))
        small = tiled.convert("RGBa").resize((3 * nx, 3 * ny), Image.LANCZOS)
        small = small.crop((nx, ny, 2 * nx, 2 * ny))
    else:
        small = big.convert("RGBa").resize((nx, ny), Image.LANCZOS)
    pm = np.asarray(small, dtype=np.float64).copy()
    out = from_premul(pm)
    opaque_src = src[:, :, 3] >= 128
    if ink and opaque_src.sum() > 20:
        lum = luminance(src[:, :, :3])
        cut = min(60.0, np.percentile(lum[opaque_src], 10) + 10)
        dark = (lum <= cut) & opaque_src

        def share_of(mask):
            return np.asarray(Image.fromarray((mask * 255).astype(np.uint8), "L")
                              .resize((nx, ny), Image.BOX), dtype=np.float64) / 255

        def mean_of(mask, share):
            s = np.asarray(Image.fromarray(np.where(mask[:, :, None], src[:, :, :3], 0)
                                           .astype(np.uint8), "RGB").resize((nx, ny), Image.BOX),
                           dtype=np.float64)
            m = np.zeros_like(s)
            np.divide(s, share[:, :, None], out=m, where=share[:, :, None] > 0)
            return np.clip(np.round(m), 0, 255).astype(np.uint8)

        share = share_of(dark)
        darkest = mean_of(dark, share)
        take = share >= INK_SHARE
        out[take, :3] = darkest[take]
        out[take, 3] = 255
        # The outline: where the source's silhouette is dark ink, the
        # shrunk silhouette's edge is too (a 1-pixel line of the 128 file is
        # 0.6 of a pixel here and the average loses it).
        pad = np.pad(opaque_src, 1)
        edge_src = opaque_src & ~(pad[:-2, 1:-1] & pad[2:, 1:-1] & pad[1:-1, :-2] & pad[1:-1, 2:])
        # An outline need not be near black: a brown or a dark blue line
        # round a pale drawing (a towel, a sand pile) is one too.
        line = min(140.0, max(cut, 0.65 * np.median(lum[opaque_src])))
        dark_edge = edge_src & (lum <= line)
        if dark_edge.sum() > 0.4 * max(1, edge_src.sum()):
            esh = share_of(dark_edge)
            ecol = mean_of(dark_edge, esh)
            op = out[:, :, 3] > 0
            p2 = np.pad(op, 1)
            edge = op & ~(p2[:-2, 1:-1] & p2[2:, 1:-1] & p2[1:-1, :-2] & p2[1:-1, 2:])
            put = edge & (esh > 0.12)
            out[put, :3] = ecol[put]
    return out


# --------------------------------------------------------------------------
# One file


def phone_diff(before, after, squares, px=PHONE):
    """How different two drawings look at phone size (nearest, as the game
    draws, on mid grey, softened by one device pixel): the mean difference
    0..1 and the share of pixels that differ by more than a quarter."""
    size = (squares[0] * px, squares[1] * px)

    def shown(im):
        g = Image.new("RGBA", size, (128, 128, 128, 255))
        g.alpha_composite(im.convert("RGBA").resize(size, Image.NEAREST))
        return np.asarray(g.convert("RGB").filter(ImageFilter.BoxBlur(1)), dtype=np.float64)

    d = np.abs(shown(before) - shown(after))
    return float(d.mean() / 255), float((d.max(2) > 64).mean())


def normalise_image(im, rel, per_square=None, sure=0.0):
    """[im], a file of TILE pixels a square at [rel] under assets/art, at its
    own resolution: (the new image, what was done)."""
    group = group_of(rel)
    w, h = im.size
    info = dict(group=group, before=[w, h], measured=per_square, sure=round(sure, 2))
    if group == "ui" or w % TILE or h % TILE or rel in KEEP:
        info.update(how="lossless", squares=None, per_square=None, size=[w, h])
        return im, info
    squares = (w // TILE, h // TILE)
    wrap = group == "floor"
    if per_square is None:
        per_square, sure = per_square_of_file(im)
        info.update(measured=None if per_square is None else round(per_square, 1),
                    sure=round(sure, 2), measured_on="file")
    rgb_only = im.mode == "RGB"
    pm = premul(im)
    trusted = info.get("measured_on") != "file" or (sure >= 0.5 and group != "overlay")
    if per_square is None or per_square >= OWN_BELOW or not trusted:
        n = TARGET
        out = down(im, squares, n, wrap, ink=INK_FLOORS or not wrap)
        how, err = "down", None
    else:
        n0 = max(MIN_PER_SQUARE, round(per_square))
        # The candidates: the plain shrink to n0 (where the cells do not fit
        # the drawing better, there is no grid to keep), and the grid read
        # at n0 - 1 .. n0 + 3 a square. The one that looks most like the
        # file at phone size wins. (The error of the file rebuilt at 128
        # chose too few cells: the toy drum's sticks smeared at 41 where 44
        # kept them; never fewer than n0 - 1, so no detail is given up.)
        plain = down(im, squares, n0, wrap, ink=False)
        cands = [(n0, plain, (0.0, 0.0, TILE / n0), "own-plain")]
        for n in range(max(MIN_PER_SQUARE, n0 - 1), min(OWN_BELOW - 1, n0 + 3) + 1):
            o, grid = own_grid(pm, squares, n, wrap)
            cands.append((n, o, grid, "own"))
        best = None
        for n, o, grid, how in cands:
            seen = phone_diff(im, Image.fromarray(o, "RGBA"), squares)[0]
            if best is None or seen < best[0]:
                best = (seen, n, o, how,
                        rebuild_error(pm, rebuild(o, grid, (w, h), wrap)))
        _, n, out, how, err = best
    if not wrap:
        # Not on floors: their thin straws and seams are not flat colours
        # and were snapped away (floors/straw, the trial of 2026-12-04).
        out = snap(out, palette(np.asarray(im.convert("RGBA"))))
    out = limit_colours(out)
    res = Image.fromarray(out, "RGBA")
    if rgb_only:
        res = res.convert("RGB")
    d, big = phone_diff(im, res, squares)
    info.update(how=how, squares=list(squares), per_square=n, size=list(res.size),
                rebuild_error=None if err is None else round(err, 4),
                phone_diff=round(d, 4), phone_changed=round(big, 4))
    return res, info


# --------------------------------------------------------------------------
# PNG

try:  # pip install pyoxipng
    import oxipng
except ImportError:  # pragma: no cover - the fallback is Pillow
    oxipng = None


def png_bytes(im, zopfli=False):
    """The smallest lossless PNG we can make of [im]: indexed when it has
    256 colours or fewer, then oxipng (zopfli) when it is installed."""
    im = im.copy()
    if im.mode not in ("RGB", "RGBA"):
        # A file already stored indexed (P, with its transparency), grey or
        # grey with alpha: read as RGBA (the rerun of 2026-12-05 stopped here
        # on the files of the first run).
        im = im.convert("RGBA")
    if im.mode == "RGBA":
        a = np.asarray(im)
        if a[:, :, 3].min() == 255:
            im = im.convert("RGB")
    buf = io.BytesIO()
    a = np.asarray(im)
    flat = a.reshape(-1, a.shape[2]).astype(np.uint32)
    packed = flat[:, 0] << 24 | flat[:, 1] << 16 | flat[:, 2] << 8 | (
        flat[:, 3] if a.shape[2] == 4 else 255)
    cols, inverse = np.unique(packed, return_inverse=True)
    if len(cols) <= 256:
        rgba = np.stack([(cols >> s) & 255 for s in (24, 16, 8, 0)], 1).astype(np.uint8)
        pal = Image.fromarray(inverse.reshape(a.shape[:2]).astype(np.uint8), "P")
        pal.putpalette(rgba[:, :3].flatten().tolist())
        if a.shape[2] == 4:
            pal.save(buf, format="PNG", optimize=True, transparency=bytes(rgba[:, 3].tolist()))
        else:
            pal.save(buf, format="PNG", optimize=True)
    else:
        im.save(buf, format="PNG", optimize=True)
    data = buf.getvalue()
    if oxipng is not None:
        deflate = oxipng.Deflaters.zopfli(15) if zopfli else oxipng.Deflaters.libdeflater(12)
        data = oxipng.optimize_from_memory(data, level=6, optimize_alpha=True,
                                           strip=oxipng.StripChunks.safe(), deflate=deflate)
    return data


def write_png(im, path, zopfli=False):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png_bytes(im, zopfli))


# --------------------------------------------------------------------------
# The hook for the cutters

_noted = {"source": None, "last": None}
# What the cutters wrote this run, for write_sizes.
SIZES = {}


def _rel(path):
    posix = Path(path).as_posix()
    return posix.rsplit("/art/", 1)[1] if "/art/" in posix else None


def handles(path):
    """True for a file on_save brings to its own resolution."""
    rel = _rel(path)
    return rel is not None and rel.endswith(".png") and group_of(rel) != "ui"


def write_sizes(art=ART, sizes=None):
    """Merges [sizes] (default: what on_save recorded) into
    <art>/sizes.json (not bundled: pubspec lists only the art's folders)."""
    path = Path(art) / "sizes.json"
    old = json.loads(path.read_text()) if path.exists() else dict(target=TARGET, files={})
    old["files"].update(sizes if sizes is not None else SIZES)
    path.write_text(json.dumps(old, indent=1, sort_keys=True) + "\n")
    return path


def note_source(piece, scale):
    """Called by a cutter where it shrinks [piece] of a sheet by [scale]
    into its TILE-a-square tile: the art pixel is measured there, where it
    is many sheet pixels wide."""
    _noted["source"] = per_square_of_source(piece, scale)


def on_save(image, path, sizes=None):
    """What a cutter writes for [image], a TILE-a-square tile, at [path]:
    the drawing at its own resolution. Uses the last `note_source`, once;
    a file saved again unchanged (a base copy of h1) gets the same answer.
    [sizes]: a manifest dict to record the file in. UI drawings and files
    outside the art folders come back as they are."""
    if not handles(path):
        return image
    rel = _rel(path)
    key = hashlib.sha1(image.tobytes() + repr(image.size).encode()).hexdigest()
    noted, _noted["source"] = _noted["source"], None
    last = _noted["last"]
    if noted is None and last is not None and last[0] == key:
        noted = last[1]
    p, sure = noted if noted is not None else (None, 0.0)
    _noted["last"] = (key, (p, sure))
    out, info = normalise_image(image, rel, p, sure)
    if sizes is not None:
        sizes[rel] = info
    return out


# --------------------------------------------------------------------------
# Commands


def cmd_run(args):
    measure = read_measure(args.measure)
    # The time the measure was taken: a file written later is measured
    # again. --measured-at gives it when the files were copied (a copy's
    # times are those of the copy unless copied with their times).
    stamp = args.measured_at or (args.measure.stat().st_mtime if args.measure.exists() else None)
    stale = []
    src = args.src.resolve()
    dst = args.dst.resolve()
    rows, sizes, done = [], {}, {}
    old_manifest = args.manifest or dst / "sizes.json"
    kept_sizes = (json.loads(old_manifest.read_text()).get("files", {})
                  if old_manifest.exists() else {})
    # The manifest of the source: a file it lists at its own resolution is
    # not normalised again (2026-12-05).
    own_sizes = (json.loads((src / "sizes.json").read_text()).get("files", {})
                 if (src / "sizes.json").exists() else {})
    paths = sorted(p for p in src.rglob("*") if p.is_file())
    if args.only:
        paths = [p for p in paths if p.relative_to(src).as_posix() in args.only]
    for i, p in enumerate(paths):
        rel = p.relative_to(src).as_posix()
        target = dst / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        if hand_fixed.is_fixed(target):
            # Fixed by hand (problem 96, 2026-12-05; assets/art/hand_fixed.txt):
            # never written over, and its manifest line is kept.
            print(f"  {rel}: kept as it is (fixed by hand, assets/art/hand_fixed.txt)")
            if rel in kept_sizes:
                sizes[rel] = kept_sizes[rel]
            continue
        if rel in hand_fixed.listed() and p.suffix == ".png":
            # A trial elsewhere: the hand-fixed drawing copied as it is.
            shutil.copy2(p, target)
            continue
        if p.suffix != ".png" or (args.ui_skip and group_of(rel) == "ui"):
            shutil.copy2(p, target)
            continue
        raw = p.read_bytes()
        key = hashlib.sha1(raw).hexdigest()
        own = own_sizes.get(rel)
        if own is not None and own.get("how") != "lossless" and own.get("size"):
            with Image.open(p) as probe:
                size = list(probe.size)
            if size == own["size"]:
                # Already at its own resolution (a rerun on the normalised
                # tree, 2026-12-05): its bytes and its manifest line as they
                # are; shrinking it again would treat 80 a square as 128.
                target.write_bytes(raw)
                sizes[rel] = own
                rows.append(dict(own, file=rel, bytes_before=len(raw), bytes_after=len(raw)))
                continue
        if key in done:  # the same drawing (a base copy of h1)
            data, info = done[key]
            info = dict(info, copy_of=info.get("file"))
        else:
            im = Image.open(p)
            im.load()
            m = measure.get(rel, {})
            if m and stamp is not None and p.stat().st_mtime > stamp:
                # Cut again after the measure was taken (a redrawn sheet):
                # its number is of the old drawing.
                m = {}
                stale.append(rel)
            out, info = normalise_image(im, rel, m.get("p"), m.get("sure", 0.0))
            data = raw if info["how"] == "lossless" and args.ui_keep_bytes else png_bytes(out, args.zopfli)
            if info["how"] == "lossless" and len(data) >= 0.99 * len(raw):
                # Lossless and not 1% smaller: the file's own bytes, so that a
                # rerun on files already compressed changes nothing (2026-12-05).
                data = raw
            info["file"] = rel
            done[key] = (data, info)
        target.write_bytes(data)
        info = dict(info, file=rel, bytes_before=len(raw), bytes_after=len(data))
        sizes[rel] = {k: v for k, v in info.items() if k != "file"}
        rows.append(info)
        if (i + 1) % 50 == 0:
            print(f"  {i + 1} / {len(paths)}", flush=True)
    manifest = dict(
        about="Each drawing's native size (tool/normalise_art.py, 2026-12-04): squares "
              "it covers, its pixels a square, how it was made (down to the target, "
              "own grid, lossless) and how close it is to the 128-a-square file.",
        target=TARGET, keep_up_to=KEEP_UP_TO, files=sizes)
    (args.manifest or dst / "sizes.json").write_text(json.dumps(manifest, indent=1) + "\n")
    if args.csv:
        keys = ["file", "group", "how", "measured", "sure", "per_square", "before", "size",
                "bytes_before", "bytes_after", "rebuild_error", "phone_diff", "phone_changed",
                "copy_of", "measured_on"]
        with open(args.csv, "w", newline="") as f:
            wr = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
            wr.writeheader()
            for r in rows:
                wr.writerow({k: r.get(k, "") for k in keys})
    report(rows)
    for rel in stale:
        print(f"  measured again (the file is newer than the measure): {rel}")


def report(rows):
    by = {}
    for r in rows:
        g = by.setdefault(r["group"], [0, 0, 0, {}])
        g[0] += 1
        g[1] += r["bytes_before"]
        g[2] += r["bytes_after"]
        g[3][r["how"]] = g[3].get(r["how"], 0) + 1
    tb = ta = 0
    print(f"{'group':8} {'files':>5} {'before':>12} {'after':>12} {'saved':>6}  how")
    for g, (n, b, a, how) in sorted(by.items()):
        tb, ta = tb + b, ta + a
        print(f"{g:8} {n:5} {b:12,} {a:12,} {1 - a / max(b, 1):6.0%}  {how}")
    print(f"{'all':8} {len(rows):5} {tb:12,} {ta:12,} {1 - ta / max(tb, 1):6.0%}")


def cmd_check(args):
    """Every file of the board at a whole number of pixels a square that
    agrees with the manifest, and on its grid (no in-between colours of a
    shrink: at most 256 colours, hard alpha)."""
    src = args.src.resolve()
    sizes = json.loads((src / "sizes.json").read_text())["files"]
    bad = []
    for rel, info in sorted(sizes.items()):
        if info["how"] == "lossless":
            continue
        im = Image.open(src / rel)
        n, (sw, sh) = info["per_square"], info["squares"]
        if im.size != (sw * n, sh * n):
            bad.append(f"{rel}: {im.size}, the manifest says {sw * n}x{sh * n}")
            continue
        a = np.asarray(im.convert("RGBA"))
        if not np.isin(a[:, :, 3], (0, 255)).all():
            bad.append(f"{rel}: soft alpha")
        if im.convert("RGBA").getcolors(256) is None:
            bad.append(f"{rel}: more than 256 colours")
    for b in bad:
        print(b)
    print(f"{len(sizes)} files, {len(bad)} wrong")
    return 1 if bad else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run")
    r.add_argument("--src", type=Path, default=ART)
    r.add_argument("--dst", type=Path, required=True)
    r.add_argument("--measure", type=Path, default=MEASURE)
    r.add_argument("--measured-at", type=float, help="epoch seconds of the measure")
    r.add_argument("--manifest", type=Path)
    r.add_argument("--csv", type=Path)
    r.add_argument("--only", nargs="*")
    r.add_argument("--ui-skip", action="store_true", help="copy ui/ untouched")
    r.add_argument("--ui-keep-bytes", action="store_true")
    r.add_argument("--zopfli", action="store_true",
                   help="zopfli instead of libdeflate: ten times slower, no smaller (trial)")
    c = sub.add_parser("check")
    c.add_argument("--src", type=Path, required=True)
    args = ap.parse_args()
    return {"run": cmd_run, "check": cmd_check}[args.cmd](args) or 0


if __name__ == "__main__":
    sys.exit(main())
