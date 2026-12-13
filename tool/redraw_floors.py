"""Redraws the floors of big square tiles as plain ground (owner, 2026-12-13
morning, on the phone: "Square tiles in the square are hard to tell apart
from the grid lines. Should regenerate that into something that can be told
apart easier. Basic asphalt should be ok"; docs/drafts/Borders.md R5: no big
square floor tiles).

  python tool/redraw_floors.py [out_dir]

Writes `stone.png` (the Square's paving and every other stone floor: plain
light asphalt, a fine grain of aggregate and soft patches) and `tile.png`
(the kitchen and shop tiles: a plain cream floor with a faint grain, no
joints) into `assets/art/floors/` or [out_dir]: 64 by 64 pixels, one square
of PixelLab's grid, seamless (every texture wraps round the tile's edges),
light enough to see a head on (APP-AST-004: mean brightness over 115).
Deterministic: the same files every run.
"""

import math
import random
import sys
from pathlib import Path

from PIL import Image

SIZE = 64


def _wave(x, y, seed):
    """A soft tone in -1..1 that wraps round the tile: sines of whole periods."""
    r = random.Random(seed)
    v = 0.0
    for _ in range(4):
        kx, ky = r.randint(1, 3), r.randint(1, 3)
        ph = r.random() * math.tau
        v += math.sin(math.tau * (kx * x + ky * y) / SIZE + ph)
    return v / 4


def _clamp(c):
    return max(0, min(255, int(round(c))))


def ground(base, grain, light, dark, seed, patch=6.0, spots=0.10, clusters=18):
    """A plain ground: [base] RGB, a soft patchiness of [patch], single
    pixels of [light] and [dark] at [spots], and a few clusters of two to
    three pixels (the bigger stones of the aggregate)."""
    r = random.Random(seed)
    img = Image.new("RGB", (SIZE, SIZE))
    px = img.load()
    for y in range(SIZE):
        for x in range(SIZE):
            t = _wave(x, y, seed) * patch + r.uniform(-grain, grain)
            px[x, y] = tuple(_clamp(c + t) for c in base)
    for y in range(SIZE):
        for x in range(SIZE):
            u = r.random()
            if u < spots / 2:
                px[x, y] = light
            elif u < spots:
                px[x, y] = dark
    for _ in range(clusters):
        x, y = r.randrange(SIZE), r.randrange(SIZE)
        tone = light if r.random() < 0.5 else dark
        for dx, dy in ((0, 0), (1, 0), (0, 1))[: r.randint(2, 3)]:
            px[(x + dx) % SIZE, (y + dy) % SIZE] = tone
    return img.convert("RGBA")


def main():
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("assets/art/floors")
    out.mkdir(parents=True, exist_ok=True)
    # Light asphalt: a warm grey, its aggregate a shade either side.
    ground(
        base=(150, 148, 144),
        grain=3,
        light=(176, 174, 169),
        dark=(122, 120, 117),
        seed=2026_12_13,
    ).save(out / "stone.png")
    # A plain cream floor: the old tile's cream, a faint grain, no joints.
    ground(
        base=(232, 220, 194),
        grain=2,
        light=(244, 234, 212),
        dark=(214, 200, 172),
        seed=2026_12_14,
        patch=4.0,
        spots=0.06,
        clusters=8,
    ).save(out / "tile.png")


if __name__ == "__main__":
    main()
