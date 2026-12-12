"""Turn a PixelLab 64 x 64 texture candidate into a tile that repeats seamlessly.

python make_seamless.py IN.png OUT.png [band]

1. PixelLab's candidate sheets leave a 1 px dark line on some edges: every edge row
   and column that is much darker than its neighbour is replaced by that neighbour.
2. The seams: B is the tile shifted by half its size, so B's own edges are the middle
   of the tile and meet without a seam. Near the edges the result takes B's pixel,
   in the middle A's, and in a band between them it picks one or the other by a
   fixed Bayer dither, so no new colour is made (the palette stays the same).
"""
import sys

from PIL import Image

BAYER = [[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]


def lum(p):
    return 0.3 * p[0] + 0.59 * p[1] + 0.11 * p[2]


def fix_border(im):
    w, h = im.size
    px = im.load()
    for x in (0, w - 1):
        nx = 1 if x == 0 else w - 2
        if sum(lum(px[x, y]) for y in range(h)) < 0.6 * sum(lum(px[nx, y]) for y in range(h)):
            for y in range(h):
                px[x, y] = px[nx, y]
    for y in (0, h - 1):
        ny = 1 if y == 0 else h - 2
        if sum(lum(px[x, y]) for x in range(w)) < 0.6 * sum(lum(px[x, ny]) for x in range(w)):
            for x in range(w):
                px[x, y] = px[x, ny]
    return im


def seamless(im, band=12):
    w, h = im.size
    a = im.load()
    out = im.copy()
    o = out.load()
    for y in range(h):
        for x in range(w):
            d = min(x, w - 1 - x, y, h - 1 - y)
            t = min(1.0, d / band)  # 0 at the edge (take B), 1 inside (take A)
            if BAYER[y % 4][x % 4] / 16.0 >= t:
                o[x, y] = a[(x + w // 2) % w, (y + h // 2) % h]
    return out


if __name__ == '__main__':
    src, dst = sys.argv[1], sys.argv[2]
    band = int(sys.argv[3]) if len(sys.argv) > 3 else 12
    im = fix_border(Image.open(src).convert('RGBA'))
    if band > 0:
        im = seamless(im, band)
    im.save(dst)
