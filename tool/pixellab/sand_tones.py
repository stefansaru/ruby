"""Recolour the sand of a PixelLab drawing to the sand floor's own colours
(owner, 2026-12-13 11:13, input/dune.png: "Dunes should have the same shade
of sand"; 11:08, input/decor_beachgrass.png: the decor mounds redrawn).

The sand is every warm yellow-orange pixel bright enough to be sand (hue 25
to 58 degrees, saturation 0.2 to 0.95, value 0.5 or more); it takes the
floor's light, base or shade colour (assets/art/floors/sand.png) by its
brightness among the sand pixels of the drawing. Everything else (the items,
the driftwood, the fence, the outlines inside) keeps its colours.

With --soft (the decor): the dark outline round the mound's outer edge
becomes the floor's shade, so the mound is a low swell of the floor and not
an object with an outline; outlines inside it (of a shell, a castle, a
bucket) stay.

    py -3 tool/pixellab/sand_tones.py <in.png> <out.png> [--soft]
"""
import colorsys
import sys

from PIL import Image

LIGHT = (245, 226, 166)
BASE = (238, 215, 148)
MID = (233, 202, 140)
SHADE = (225, 192, 130)


def hsv(p):
    r, g, b = (c / 255 for c in p[:3])
    h, s, v = colorsys.rgb_to_hsv(r, g, b)
    return h * 360, s, v


def is_sand(p):
    if p[3] < 128:
        return False
    h, s, v = hsv(p)
    return 25 <= h <= 58 and 0.2 <= s <= 0.95 and v >= 0.5


def tones(im, soft=False):
    im = im.convert('RGBA')
    w, h = im.size
    px = im.load()
    sand = [(x, y) for y in range(h) for x in range(w) if is_sand(px[x, y])]
    if not sand:
        return im
    if soft:
        # Only the mound: the largest patch of sand pixels touching each
        # other. A sand castle is its own patches inside its outline and
        # keeps its golden colours, as an item on the mound.
        left = set(sand)
        best = []
        while left:
            seed = left.pop()
            patch = [seed]
            todo = [seed]
            while todo:
                x, y = todo.pop()
                for q in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                    if q in left:
                        left.remove(q)
                        patch.append(q)
                        todo.append(q)
            if len(patch) > len(best):
                best = patch
        sand = best
    bright = sorted(hsv(px[x, y])[2] for x, y in sand)

    def at(q):
        return bright[min(len(bright) - 1, int(q * len(bright)))]

    hi, mid, lo = at(0.7), at(0.4), at(0.15)
    out = im.copy()
    o = out.load()
    for x, y in sand:
        v = hsv(px[x, y])[2]
        c = LIGHT if v >= hi else BASE if v >= mid else MID if v >= lo else SHADE
        o[x, y] = c + (255,)
    if soft:
        sandy = set(sand)

        def clear(q):
            x, y = q
            return not (0 <= x < w and 0 <= y < h) or px[x, y][3] < 128

        for y in range(h):
            for x in range(w):
                p = px[x, y]
                if p[3] < 128 or (x, y) in sandy:
                    continue
                if hsv(p)[2] >= 0.5:
                    continue
                # A dark pixel on the outer edge, next to the outside and
                # to the sand: the mound's outline.
                near = [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]
                if any(clear(q) for q in near) and any(q in sandy for q in near):
                    o[x, y] = SHADE + (255,)
        # Specks: a dark pixel left on the outer edge with at most one dark
        # neighbour (a corner of the old outline) goes to the shade too, or
        # away when nothing but the outside and the shade is round it.
        for y in range(h):
            for x in range(w):
                p = o[x, y]
                if p[3] < 128 or hsv(p)[2] >= 0.5:
                    continue
                ring = [(x + dx, y + dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1)
                        if (dx, dy) != (0, 0)]
                dark = sum(1 for a, b in ring if 0 <= a < w and 0 <= b < h
                           and o[a, b][3] >= 128 and hsv(o[a, b])[2] < 0.5)
                beside = any(0 <= a < w and 0 <= b < h and o[a, b][:3] == SHADE
                             for a, b in ring)
                lone = all(clear(q) or o[q][:3] == SHADE for q in ring)
                if lone:
                    o[x, y] = (0, 0, 0, 0)
                elif dark <= 1 and beside and any(clear(q) for q in ring):
                    o[x, y] = SHADE + (255,)
    return out


def main():
    soft = '--soft' in sys.argv
    args = [a for a in sys.argv[1:] if a != '--soft']
    tones(Image.open(args[0]), soft).save(args[1], optimize=True)


if __name__ == '__main__':
    main()
