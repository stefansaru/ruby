"""Preview sheet: a plain 6 x 6 board in the middle of each surrounding.

Run from the repo root: python sprites/pixellab/preview/make_surroundings.py

The board is drawn as a plain cream grid of 64 px squares (the art size of a square);
around it two squares of the surrounding tile on every side. Where an edge piece exists
(fence, hedge, snow bank) it stands along the top and bottom edges of the board, just
outside it. The beach is sand next to the board and sea beyond it. Writes
sprites/pixellab/preview/surroundings.png (full size; each cell 640 x 640).
"""
import os

from PIL import Image, ImageDraw

ROOT = os.getcwd()
SUR = os.path.join(ROOT, 'sprites/pixellab/surroundings')
OUT = os.path.join(ROOT, 'sprites/pixellab/preview/surroundings.png')
Q = 64
N = 6
M = 2  # squares of surrounding on each side
SIZE = (N + 2 * M) * Q

# (label, tile, outer tile or None, edge piece or None)
CELLS = []
for v in (1, 2):
    CELLS += [
        (f'grass v{v} + fence v{v} (farm, camp)', f'grass_v{v}', None, f'edge_fence_v{v}'),
        (f'grass v{v} + hedge v{v} (park, home)', f'grass_v{v}', None, f'edge_hedge_v{v}'),
        (f'sand v{v} + sea v{v} (beach)', f'sand_v{v}', f'sea_v{v}', None),
        (f'sea v{v} (ship)', f'sea_v{v}', None, None),
        (f'pavement v{v} (city, paris, flats)', f'street_v{v}', None, None),
        (f'asphalt v{v} (street, option)', f'asphalt_v{v}', None, None),
        (f'forest v{v} (forest)', f'forest_v{v}', None, None),
        (f'snow v{v} + snow bank v{v} (Christmas)', f'snow_v{v}', None, f'edge_snowbank_v{v}'),
        (f'wood floor v{v} (indoor places)', f'woodfloor_v{v}', None, None),
    ]


def load(name):
    return Image.open(os.path.join(SUR, name + '.png')).convert('RGBA')


def cell(label, tile, outer, edge):
    c = Image.new('RGBA', (SIZE, SIZE))
    t = load(tile)
    o = load(outer) if outer else None
    for y in range(N + 2 * M):
        for x in range(N + 2 * M):
            ring = min(x, y, N + 2 * M - 1 - x, N + 2 * M - 1 - y)
            src = o if (o is not None and ring < M - 1) else t
            c.paste(src, (x * Q, y * Q))
    # the board: a plain cream grid
    b0 = M * Q
    d = ImageDraw.Draw(c)
    d.rectangle([b0 - 3, b0 - 3, b0 + N * Q + 2, b0 + N * Q + 2], fill=(74, 52, 40))
    d.rectangle([b0, b0, b0 + N * Q - 1, b0 + N * Q - 1], fill=(241, 230, 206))
    for i in range(1, N):
        d.line([b0 + i * Q, b0, b0 + i * Q, b0 + N * Q - 1], fill=(200, 184, 156))
        d.line([b0, b0 + i * Q, b0 + N * Q - 1, b0 + i * Q], fill=(200, 184, 156))
    if edge and os.path.exists(os.path.join(SUR, edge + '.png')):
        e = load(edge)
        bb = e.getbbox()
        strip = e.crop((0, bb[1], Q, bb[3]))
        for x in range(M - 1, N + M + 1):
            c.alpha_composite(strip, (x * Q, b0 - 4 - strip.height))      # above the board
            c.alpha_composite(strip, (x * Q, b0 + N * Q + 4))             # below the board
    lab = Image.new('RGBA', (SIZE, 22), (40, 30, 25, 220))
    ImageDraw.Draw(lab).text((6, 5), label, fill=(255, 255, 255))
    c.alpha_composite(lab, (0, 0))
    return c


COLS = 6
rows = (len(CELLS) + COLS - 1) // COLS
G = 12
sheet = Image.new('RGB', (COLS * (SIZE + G), rows * (SIZE + G)), (60, 50, 45))
for k, args in enumerate(CELLS):
    im = cell(*args)
    sheet.paste(im, ((k % COLS) * (SIZE + G), (k // COLS) * (SIZE + G)), im)
sheet.save(OUT)
print(OUT, sheet.size)
