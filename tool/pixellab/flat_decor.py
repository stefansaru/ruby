"""The Hills without mounds: a rippled dune floor, and the decor as small
flat things lying straight on it (owner, 2026-12-13, input/hills_mounds.png:
"remove the pale round mounds under the decor; give the Hills area (and the
desert's dunes) a rippled dune floor"; and the rule of the same day: "if the
objects are like flip-flops or sand toys, then characters can be on them. If
the objects are like driftwood then characters can't be on them": decor lies
on squares people may stand on, so only small flat things).

1. floors/dunes.png: the sand floor's own four colours
   (assets/art/floors/sand.png) with soft wind ripples, long ridges a little
   lighter on their crest and a little darker in the trough below it. Every
   wave has a whole number of periods across the 64 pixels, so the tile is
   seamless; the floor brightness check (check_art.py floor_dark, APP-AST-004)
   passes with room to spare.
2. decor/hills_beach_*: the mound drawings as they were laid on the grid
   until 2026-12-13 (kept as sprites/pixellab/replaced/decor_hills_*_r14.png)
   with every sand pixel taken
   out (the mound, its soft rim, the shadows on it: sand_tones.is_sand and the
   floor's four colours), and specks under 6 pixels; what is left is the
   items, where they lay. The drafts with a sand castle are left out (the
   castle is sand: it went with the mound, and it would stand up off the
   floor).
3. decor/hills_desert_*: drawn here, no PixelLab: lizard tracks (a wavy tail
   line between two rows of tiny feet) and a line of small footprints, a
   step darker than the sand's shade, flat on the floor. The tumbleweed and the twig went
   (they look like something in the way).

    py -3 tool/pixellab/flat_decor.py
"""

import math
import os
import sys

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sand_tones import BASE, LIGHT, MID, SHADE, is_sand  # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
ART = os.path.join(ROOT, 'assets', 'art')
REPLACED = os.path.join(ROOT, 'sprites', 'pixellab', 'replaced')
TILES = os.path.join(ROOT, 'sprites', 'pixellab', 'tiles')
SQUARE = 64

# The tracks: a step darker than the sand's shade, so they read on the
# ripples (whose troughs are the shade).
TRACK = (204, 168, 110)

# The beach drawings kept, by size: (old number, what it shows).
BEACH = {
    (1, 1): [
        (1, ['toy bucket', 'toy spade']),
        (2, ['flip-flops']),
        (3, ['seashells', 'starfish']),
        (4, ['flip-flops', 'seashell']),
        (5, ['seashells']),
    ],
    (2, 1): [
        (2, ['toy bucket', 'toy spade', 'seashells']),
        (3, ['flip-flops', 'starfish', 'seashells']),
    ],
    (1, 2): [
        (2, ['toy bucket', 'toy spade', 'seashell']),
        (3, ['flip-flops', 'starfish']),
        (4, ['seashells']),
    ],
}


def dunes_tile():
    """The rippled dune floor, 64 x 64, seamless."""
    im = Image.new('RGB', (SQUARE, SQUARE), BASE)
    px = im.load()
    for y in range(SQUARE):
        for x in range(SQUARE):
            u = x / SQUARE
            v = y / SQUARE
            # Ripples running across, bent by a slow wave: 5 ridges a tile,
            # each swaying twice across it; a second, fainter set.
            a = v * 5 + 0.18 * math.sin(2 * math.pi * (u * 2 + v)) \
                + 0.06 * math.sin(2 * math.pi * u * 3)
            w = math.sin(2 * math.pi * a)
            b = math.sin(2 * math.pi * (v * 9 - u * 1 + 0.3 * math.sin(
                2 * math.pi * u)))
            if w > 0.82:
                px[x, y] = LIGHT
            elif -0.35 < w < -0.05:
                px[x, y] = MID
            elif w <= -0.35 and w > -0.6:
                px[x, y] = SHADE if b > 0.2 else MID
            elif b > 0.93:
                px[x, y] = MID
    return im


def flat_beach(draft):
    """[draft] with its sand taken out: the items alone, where they lay."""
    im = Image.open(draft).convert('RGBA')
    w, h = im.size
    px = im.load()
    floor = {LIGHT, BASE, MID, SHADE}
    keep = [[False] * w for _ in range(h)]
    for y in range(h):
        for x in range(w):
            p = px[x, y]
            keep[y][x] = p[3] >= 128 and not is_sand(p) and p[:3] not in floor
    # Specks under 6 pixels go (a stray dot by the mound's rim).
    seen = [[False] * w for _ in range(h)]
    for y in range(h):
        for x in range(w):
            if not keep[y][x] or seen[y][x]:
                continue
            patch = [(x, y)]
            seen[y][x] = True
            todo = [(x, y)]
            while todo:
                cx, cy = todo.pop()
                for nx, ny in ((cx + 1, cy), (cx - 1, cy), (cx, cy + 1),
                               (cx, cy - 1), (cx + 1, cy + 1), (cx - 1, cy - 1),
                               (cx + 1, cy - 1), (cx - 1, cy + 1)):
                    if 0 <= nx < w and 0 <= ny < h and keep[ny][nx] \
                            and not seen[ny][nx]:
                        seen[ny][nx] = True
                        patch.append((nx, ny))
                        todo.append((nx, ny))
            if len(patch) < 6:
                for (sx, sy) in patch:
                    keep[sy][sx] = False
    # The inside of an item's outline keeps its colours, sand-coloured or
    # not (a big shell's fill): whatever the floor outside cannot reach.
    outside = [[False] * w for _ in range(h)]
    todo = [(x, y) for x in range(w) for y in (0, h - 1)] + \
        [(x, y) for y in range(h) for x in (0, w - 1)]
    todo = [(x, y) for (x, y) in todo if not keep[y][x]]
    for (x, y) in todo:
        outside[y][x] = True
    while todo:
        cx, cy = todo.pop()
        for nx, ny in ((cx + 1, cy), (cx - 1, cy), (cx, cy + 1), (cx, cy - 1)):
            if 0 <= nx < w and 0 <= ny < h and not keep[ny][nx] \
                    and not outside[ny][nx]:
                outside[ny][nx] = True
                todo.append((nx, ny))
    for y in range(h):
        for x in range(w):
            if not outside[y][x] and px[x, y][3] >= 128:
                keep[y][x] = True
    out = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    op = out.load()
    for y in range(h):
        for x in range(w):
            if keep[y][x]:
                op[x, y] = px[x, y][:3] + (255,)
    return out


def lizard_tracks(draw, x0, y0, x1, y1, seed):
    """A wavy tail line from (x0, y0) to (x1, y1) with feet either side."""
    n = 40
    for i in range(n + 1):
        t = i / n
        x = x0 + (x1 - x0) * t
        y = y0 + (y1 - y0) * t
        dx, dy = (x1 - x0), (y1 - y0)
        length = math.hypot(dx, dy)
        nx, ny = -dy / length, dx / length
        s = 1.5 * math.sin(2 * math.pi * (t * 3 + seed))
        draw.point((round(x + nx * s), round(y + ny * s)), fill=TRACK + (255,))
        if i % 5 == 0 and 0 < i < n:
            side = 1 if (i // 5) % 2 else -1
            fx = x + nx * 4 * side
            fy = y + ny * 4 * side
            draw.point((round(fx), round(fy)), fill=TRACK + (255,))
            draw.point((round(fx + dx / length), round(fy + dy / length)),
                       fill=TRACK + (255,))


def footprints(draw, x0, y0, x1, y1):
    """A line of small bare footprints from (x0, y0) to (x1, y1)."""
    dx, dy = (x1 - x0), (y1 - y0)
    length = math.hypot(dx, dy)
    nx, ny = -dy / length, dx / length
    steps = max(2, int(length // 9))
    for i in range(steps + 1):
        t = i / steps
        side = 1 if i % 2 else -1
        x = x0 + dx * t + nx * 2.5 * side
        y = y0 + dy * t + ny * 2.5 * side
        draw.ellipse((round(x) - 1, round(y) - 2, round(x) + 1, round(y) + 1),
                     fill=TRACK + (255,))
        draw.point((round(x + dx / length * 3), round(y + dy / length * 3)),
                   fill=TRACK + (255,))


DESERT = {
    (1, 1): [['lizard tracks'], ['footprints']],
    (2, 1): [['lizard tracks'], ['footprints']],
    (1, 2): [['lizard tracks'], ['footprints']],
}


def desert(size, n):
    across, down = size
    w, h = across * SQUARE, down * SQUARE
    im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    draw = ImageDraw.Draw(im)
    if n == 1:
        lizard_tracks(draw, 10, h - 12, w - 10, 12, 0.1 * across + 0.2 * down)
    else:
        footprints(draw, 12, 14, w - 12, h - 14)
    return im


def main():
    os.makedirs(TILES, exist_ok=True)
    tile = dunes_tile()
    tile.save(os.path.join(ART, 'floors', 'dunes.png'))
    tile.save(os.path.join(TILES, 'dunes.png'))
    decor = os.path.join(ART, 'decor')
    for name in os.listdir(decor):
        if name.startswith('hills_beach_') or name.startswith('hills_desert_'):
            os.remove(os.path.join(decor, name))
    for (across, down), kept in BEACH.items():
        for n, (v, _) in enumerate(kept, start=1):
            draft = os.path.join(
                REPLACED, f'decor_hills_beach_{across}x{down}_{v}_r14.png')
            flat_beach(draft).save(
                os.path.join(decor, f'hills_beach_{across}x{down}_{n}.png'))
    for size, kept in DESERT.items():
        for n in range(1, len(kept) + 1):
            desert(size, n).save(os.path.join(
                decor, f'hills_desert_{size[0]}x{size[1]}_{n}.png'))
    print('ok')


if __name__ == '__main__':
    main()
