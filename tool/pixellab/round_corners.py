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
  height) in the box; the line side runs on the lines into V, the far side a quarter
  circle round V (since 2026-12-13, cat-easy-019); nothing is drawn on the other area's
  square.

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
    'deck_land_edge',
    'platform_edge',
    'gutter',
)


def bend(row: Image.Image, tr: int, tc: int, inner: bool) -> Image.Image:
    out = Image.new('RGBA', (R, R), (0, 0, 0, 0))
    src = row.load()
    px = out.load()
    w = row.width
    if inner:
        return bend_inner(row, tr, tc)
    # The ring's centre, in box pixels.
    cx, cy = 0, 0
    for y in range(R):
        for x in range(R):
            dx, dy = x + 0.5 - cx, y + 0.5 - cy
            r = math.hypot(dx, dy)
            # Down from the centre (the row leg) is 0, right (the column leg) 1.
            a = math.atan2(dx, dy) / (math.pi / 2)
            if a < 0 or a > 1:
                continue
            t = tr + (tc - tr) * a
            lo = R - t
            if r < lo or r >= R:
                continue
            depth = (r - lo) / t  # 0 at the inner radius, 1 at the outer
            # The line side is the bottom row of the row piece (row tr - 1): the
            # outer radius of an outer corner.
            src_row = min(tr - 1, max(0, int(depth * tr)))
            along = int(a * (math.pi / 2) * (R - t / 2)) % w
            px[x, y] = src[along, src_row]
    return out


def bend_inner(row: Image.Image, tr: int, tc: int) -> Image.Image:
    """The inner corner (owner, 2026-12-13, cat-easy-019: "every low edge follows its
    boundary exactly"): its line side runs on the two lines into the corner point V
    itself, sharp, and its far side is a quarter circle round V of the strip's
    thickness; until then the ring turned round a centre four pixels inside the other
    area's square and the band swung out in a hook. The box's parts beyond V (each
    leg's last R - tc or R - tr pixels) are the straight strip."""
    out = Image.new('RGBA', (R, R), (0, 0, 0, 0))
    src = row.load()
    px = out.load()
    w = row.width
    for y in range(R):
        for x in range(R):
            if x >= tc and y >= tr:
                continue  # the other area's square
            if x >= tc:
                # The row leg, straight: the line at y = tr.
                depth = (tr - (y + 0.5)) / tr
                along = x % w
            elif y >= tr:
                # The column leg, straight: the line at x = tc.
                depth = (tc - (x + 0.5)) / tc
                along = y % w
            else:
                dx, dy = tc - (x + 0.5), tr - (y + 0.5)
                r = math.hypot(dx, dy)
                # Up from V (the row leg) is 0, left (the column leg) 1.
                a = math.atan2(dx, dy) / (math.pi / 2)
                t = tr + (tc - tr) * a
                if r >= t:
                    continue
                depth = r / t
                along = int(a * (math.pi / 2) * (t / 2)) % w
            # The line side is the row piece's bottom row (depth 0).
            src_row = min(tr - 1, max(0, tr - 1 - int(depth * tr)))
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
