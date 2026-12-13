"""The rounded corners of the low edges (docs/Borders.md 9, round 4).

Owner, 2026-12-13, on output/scratch/more71/corners.png: "Corners C": where two
stretches of one low edge meet at an outer or an inner corner, a rounded join of about
20 px (of a square's 64), "one corner drawing per edge kind rotated/mirrored". Made with
Pillow from each strip's own row piece (no generation spent): the row is bent round a
quarter ring whose thickness runs from the row piece's height (where it meets the edge
across the board) to the column piece's width (where it meets the edge down the board).

Two drawings a strip, each R x R (R = 20), in one orientation; the board mirrors them:

- `<strip>_round_out`: the owner's square's bottom-right corner (its south edge and its
  east edge carry the strip). The ring's centre is the box's top-left; its outer radius
  R lies on the two lines.
- `<strip>_round_in`: the corner where the owner's area turns round a square of another
  area that lies to the bottom right of the corner point V (the strip on the north
  square's south edge and on the west square's east edge). V is at (column width, row
  height) in the box; the ring's centre is the box's bottom-right; its inner side lies
  on the lines; nothing is drawn on the other area's square.

Only the solid strips are rounded (ROUNDED below): a fence, railing, rope or row of
poles keeps its square corner, where a post reads better than a bent rail.

    py -3 tool/pixellab/round_corners.py     writes assets/art/borders/<strip>_round_*.png
"""

from __future__ import annotations

import math
import os

from PIL import Image

R = 20
DIR = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'art', 'borders')

ROUNDED = (
    'bush_line',
    'snowy_bush_line',
    'hedge',
    'low_stone_wall',
    'brick_yard_wall',
    'kerb',
    'snow_kerb',
    'sett_band',
    'quay_edge',
    'deck_edge',
    'platform_edge',
    'gutter',
)


def bend(row: Image.Image, tr: int, tc: int, inner: bool) -> Image.Image:
    out = Image.new('RGBA', (R, R), (0, 0, 0, 0))
    src = row.load()
    px = out.load()
    w = row.width
    # The ring's centre, in box pixels.
    cx, cy = (R, R) if inner else (0, 0)
    for y in range(R):
        for x in range(R):
            if inner and x >= tc and y >= tr:
                continue  # the other area's square
            dx, dy = x + 0.5 - cx, y + 0.5 - cy
            r = math.hypot(dx, dy)
            # The angle from the edge across the board (0) to the one down (1).
            if inner:
                # Up from the centre (the row leg) is 0, left (the column leg) 1.
                a = math.atan2(-dx, -dy) / (math.pi / 2)
            else:
                # Down from the centre (the row leg) is 0, right (the column leg) 1.
                a = math.atan2(dx, dy) / (math.pi / 2)
            if a < 0 or a > 1:
                continue
            t = tr + (tc - tr) * a
            lo = R - t
            if r < lo or r >= R:
                continue
            depth = (r - lo) / t  # 0 at the inner radius, 1 at the outer
            # The line side is the bottom row of the row piece (row tr - 1): the outer
            # radius of an outer corner, the inner radius of an inner one.
            k = depth if not inner else 1 - depth
            src_row = min(tr - 1, max(0, int(k * tr)))
            along = int(a * (math.pi / 2) * (R - t / 2)) % w
            px[x, y] = src[along, src_row]
    return out


def main() -> None:
    for strip in ROUNDED:
        row = Image.open(os.path.join(DIR, f'{strip}_row.png')).convert('RGBA')
        col = Image.open(os.path.join(DIR, f'{strip}_col.png')).convert('RGBA')
        tr, tc = row.height, col.width
        for inner, name in ((False, 'out'), (True, 'in')):
            bend(row, tr, tc, inner).save(os.path.join(DIR, f'{strip}_round_{name}.png'))
        print(strip, tr, tc)


if __name__ == '__main__':
    main()
