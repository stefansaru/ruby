"""Draws the clue dune low and rounded with a little beach grass, front-on
3/4, on a transparent canvas of one square of PixelLab's grid (owner,
2026-12-13 morning, assumed answer on the beach Hills of Cats Very easy 7:
the dune "redrawn low and rounded with beach grass", not a pyramid), and
takes the thin dark line off the decor mounds of the sand hills.

  python tool/draw_dune.py [out_dir]

Writes `objects/dune.png` and `objects/dune_2.png` (64 x 64) and, unless
[out_dir] is given, recolours the near-black outline pixels of
`decor/hills_sand_*.png` in place to the sand's own darker tone. With
[out_dir] all goes there instead. Deterministic.
"""

import math
import random
import sys
from pathlib import Path

from PIL import Image

SIZE = 64

# The dune's sand: golden, as before, so it reads apart from the pale decor
# mounds; light from the top left (docs/ArtStyle.md 10.1).
HIGH = (246, 206, 108)
LIGHT = (234, 186, 82)
MID = (214, 162, 64)
SHADE = (184, 132, 48)
DEEP = (150, 104, 38)
LINE = (92, 60, 26)
GRASS = [(100, 126, 56), (128, 150, 70), (160, 170, 92)]  # olive beach grass, no cactus green


def dune(seed, width, height, peak, grass):
    """A low mound [width] across and [height] high, its top at [peak]
    (0 left, 1 right), standing on the canvas's bottom row with a row of
    air, [grass] tufts on it."""
    r = random.Random(seed)
    img = Image.new("RGBA", (SIZE, SIZE), (0, 0, 0, 0))
    px = img.load()
    left = (SIZE - width) // 2
    base = SIZE - 3
    tops = {}
    for x in range(left, left + width):
        u = (x - left + 0.5) / width  # 0..1 across
        # A rounded hump, its top off-centre at [peak]: two half-ellipses.
        span = peak if u < peak else 1 - peak
        d = (u - peak) / span
        h = height * math.sqrt(max(0.0, 1 - d * d)) ** 1.25
        tops[x] = base - int(round(h))
    for x, top in tops.items():
        u = (x - left + 0.5) / width
        span = peak if u < peak else 1 - peak
        a = (u - peak) / span  # -1 left .. 1 right of the top
        for y in range(top, base + 1):
            b = (base - y) / height  # 0 at the foot .. 1 at the top
            # A dome lit from the top left: its face turned left and up is
            # light, right and low is shaded; a pixel's dither on the edges
            # between tones keeps them soft.
            lit = 0.55 - 0.45 * a + 0.35 * b + r.uniform(-0.06, 0.06)
            tones = (DEEP, SHADE, MID, LIGHT, HIGH)
            c = tones[max(0, min(4, int(lit * 4.2)))]
            if y >= base:
                c = SHADE if a < 0.4 else DEEP
            px[x, y] = c + (255,)
    # Wind ripples: two soft arcs across the lit face.
    for k in range(2):
        y0 = base - int(height * (0.35 + 0.25 * k))
        for x in range(left + 6 + 4 * k, left + width - 10 - 3 * k):
            y = y0 + int(round(1.5 * math.sin((x + 3 * k) / 4.0)))
            if px[x, y][3] and tops[x] < y - 1:
                px[x, y] = MID + (255,) if px[x, y][:3] != SHADE else DEEP + (255,)
    # The outline: the top edge and the two ends, one pixel, dark brown.
    for x, top in tops.items():
        px[x, top - 1] = LINE + (255,)
    for x in (left - 1, left + width):
        for y in range(base - 1, base + 1):
            px[x, y] = LINE + (255,)
    for x in range(left, left + width):
        px[x, base + 1] = LINE + (255,)
    # Close the steps of the top edge so the outline is unbroken.
    xs = sorted(tops)
    for a, b in zip(xs, xs[1:]):
        lo, hi = sorted((tops[a], tops[b]))
        for y in range(lo, hi):
            x = a if tops[a] > tops[b] else b
            if px[x, y - 1][:3] != LINE:
                px[x, y - 1] = LINE + (255,)
    # Beach grass: thin blades leaning with the wind, rooted on the top.
    for g in grass:
        x0 = left + int(g * width)
        y0 = tops[x0]
        for blade in range(r.randint(4, 5)):
            lean = r.choice((-1, 1, 1, 2))
            tall = r.randint(6, 11)
            for t in range(tall):
                x = x0 + blade - 1 + (lean * t) // 3
                y = y0 - t
                if 0 <= x < SIZE and 0 <= y < SIZE:
                    px[x, y] = GRASS[min(2, t * 3 // tall)] + (255,)
    return img


def soften_decor(folder, out):
    """The thin dark line across the decor mounds: each near-black pixel
    takes the darkest sand tone of the mound it edges."""
    for f in sorted(folder.glob("hills_sand_*.png")):
        img = Image.open(f).convert("RGBA")
        px = img.load()
        warm = [
            p
            for p in img.getdata()
            if p[3] and p[0] - p[1] >= 12 and p[1] > p[2] and sum(p[:3]) > 450
        ]
        edge = min(warm, key=lambda p: sum(p[:3])) if warm else (200, 180, 140)
        for y in range(img.height):
            for x in range(img.width):
                p = px[x, y]
                if p[3] and sum(p[:3]) < 90:
                    px[x, y] = edge[:3] + (p[3],)
        img.save(out / f.name)


def main():
    root = Path("assets/art")
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else None
    objects = out or root / "objects"
    decor = out or root / "decor"
    objects.mkdir(parents=True, exist_ok=True)
    dune(2026_12_13, width=58, height=24, peak=0.42, grass=(0.3, 0.62)).save(
        objects / "dune.png"
    )
    dune(2026_12_15, width=54, height=20, peak=0.58, grass=(0.45,)).save(
        objects / "dune_2.png"
    )
    soften_decor(root / "decor", decor)


if __name__ == "__main__":
    main()
