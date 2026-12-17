"""Calm floors and floor styles (owner, 2026-12-14, findings 18 to 25).

18 and 19: "the platform floor too detailed (objects hard to tell apart):
regenerated dimmer with little detail; floor tiles in general low-detail";
"the woods floor likewise". 22, 23 and 25: two rooms side by side on one
floor read as one: "more floor styles, adjacent areas never share one"
(lib/widgets/floor_styles.dart picks them).

What it writes into assets/art/floors/ (and records in sizes.json):

- the snowy path and the snowy forest from the calm PixelLab redraw
  (sprites/pixellab/tiles/r11/, create_tiles_pro, 2026-12-14), dimmed to a
  mean brightness a little under the snow's so the platform and the woods
  are calm and still not glare; the cobbles from the redraw as they came;
- the busiest of the other floors (measured: the mean step between
  neighbouring pixels, straw 52, meadow 46, metal 40, rock 33, forest 30)
  calmed by halving each pixel's distance from the tile's mean colour:
  the same drawing, half the contrast, still seamless, its mean unchanged;
- the second and third drawings of the floors of floor_styles.dart, from
  the redraw (pale ash planks and an oak herringbone, blue and sage carpets,
  small terracotta hexagons, sandstone, pale teak, hay) or recoloured from
  the floor's own drawing by code where no drawing came out right (the
  painted metal's big plates, L14; the green Christmas carpet too dark).

Every result is checked: mean brightness over 115 (APP-AST-004, L15) and
its edges meeting (a seam no rougher than three times the tile's own
grain, or than its own lines). Pillow only. Run from the repository root:
    py -3 tool/pixellab/calm_floors.py
"""
import colorsys
import json
import os
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SPRITES = os.path.join(ROOT, 'sprites', 'pixellab', 'tiles')
REDRAW = os.path.join(SPRITES, 'r11')
FLOORS = os.path.join(ROOT, 'assets', 'art', 'floors')
SIZES = os.path.join(ROOT, 'assets', 'art', 'sizes.json')


def luma(rgb):
    r, g, b = rgb[:3]
    return 0.299 * r + 0.587 * g + 0.114 * b


def mean_of(im):
    px = list(im.convert('RGB').getdata())
    return sum(map(luma, px)) / len(px)


def calm(im, keep):
    """Each pixel's distance from the tile's mean colour times [keep]."""
    im = im.convert('RGB')
    px = list(im.getdata())
    n = len(px)
    mean = [sum(p[k] for p in px) / n for k in range(3)]
    out = Image.new('RGB', im.size)
    out.putdata([tuple(round(mean[k] + (p[k] - mean[k]) * keep)
                       for k in range(3)) for p in px])
    return out


def dim_to(im, target):
    """Scaled so that its mean brightness is [target]."""
    im = im.convert('RGB')
    f = target / mean_of(im)
    out = Image.new('RGB', im.size)
    out.putdata([tuple(min(255, round(c * f)) for c in p)
                 for p in im.getdata()])
    return out


def lift_to(im, target):
    """Blended towards white until its mean brightness is [target]."""
    im = im.convert('RGB')
    m = mean_of(im)
    if m >= target:
        return im
    t = (target - m) / (255 - m)
    out = Image.new('RGB', im.size)
    out.putdata([tuple(round(c + (255 - c) * t) for c in p)
                 for p in im.getdata()])
    return out


def tint(im, colour, share):
    """Each pixel blended [share] of the way to [colour]."""
    im = im.convert('RGB')
    out = Image.new('RGB', im.size)
    out.putdata([tuple(round(c + (k - c) * share) for c, k in zip(p, colour))
                 for p in im.getdata()])
    return out


def hue_shift(im, degrees, sat=1.0):
    im = im.convert('RGB')
    out = []
    for r, g, b in im.getdata():
        h, l, s = colorsys.rgb_to_hls(r / 255, g / 255, b / 255)
        r2, g2, b2 = colorsys.hls_to_rgb((h + degrees / 360) % 1, l,
                                         min(1, s * sat))
        out.append((round(r2 * 255), round(g2 * 255), round(b2 * 255)))
    res = Image.new('RGB', im.size)
    res.putdata(out)
    return res


def grain(im):
    """The mean step between neighbouring pixels inside the tile, and
    across its wrapped edges."""
    im = im.convert('RGB')
    w, h = im.size
    p = im.load()
    steps = sorted(
        [abs(luma(p[x, y]) - luma(p[x + 1, y]))
         for y in range(h) for x in range(w - 1)] +
        [abs(luma(p[x, y]) - luma(p[x, y + 1]))
         for y in range(h - 1) for x in range(w)])
    inner = sum(steps) / len(steps)
    # A tile of lines (planks, a deck's seams) steps hard at each line: a
    # seam is rough only when it is rougher than its own lines.
    lines = sum(steps[-len(steps) // 10:]) / (len(steps) // 10)
    seam = (sum(abs(luma(p[w - 1, y]) - luma(p[0, y])) for y in range(h)) +
            sum(abs(luma(p[x, h - 1]) - luma(p[x, 0])) for x in range(w))) / (2 * w)
    return inner, seam, lines


def redraw(name):
    return Image.open(os.path.join(REDRAW, name + '.png')).convert('RGB')


def own(name):
    """The floor's drawing as it was before this round (the first run
    keeps it in sprites/pixellab/tiles/r11/was_<name>.png)."""
    was = os.path.join(REDRAW, f'was_{name}.png')
    if not os.path.exists(was):
        Image.open(os.path.join(FLOORS, name + '.png')).convert('RGB').save(was)
    return Image.open(was).convert('RGB')


def plan():
    """(floor file, picture, source note)."""
    return [
        ('snowy_path', dim_to(redraw('snowy_path_c2'), 222),
         'tiles/r11/snowy_path_c2.png, dimmed to 222'),
        # A pale pine-green cast, so the woods are not taken for the snowy
        # asphalt beside them (more93, the ski resort's Woods and Car Park).
        ('snowy_forest',
         tint(dim_to(redraw('snowy_forest_c1'), 222), (0x9C, 0xBE, 0xA4), 0.22),
         'tiles/r11/snowy_forest_c1.png, dimmed and tinted pine green'),
        ('cobble', redraw('cobble_c2'), 'tiles/r11/cobble_c2.png'),
        ('straw', calm(own('straw'), 0.45), 'its own drawing, calmed (0.45)'),
        ('meadow', calm(own('meadow'), 0.5), 'its own drawing, calmed (0.5)'),
        ('metal', calm(own('metal'), 0.5), 'its own drawing, calmed (0.5)'),
        ('rock', calm(own('rock'), 0.55), 'its own drawing, calmed (0.55)'),
        ('forest', calm(own('forest'), 0.6), 'its own drawing, calmed (0.6)'),
        # The styles (floor_styles.dart).
        ('wood_2', redraw('wood_ash'), 'tiles/r11/wood_ash.png'),
        ('wood_3', redraw('wood_herringbone'), 'tiles/r11/wood_herringbone.png'),
        ('carpet_2', redraw('carpet_blue'), 'tiles/r11/carpet_blue.png'),
        ('carpet_3', redraw('carpet_sage'), 'tiles/r11/carpet_sage.png'),
        ('tile_2', redraw('tile_hex'), 'tiles/r11/tile_hex.png'),
        # stone_2 is since 2026-12-18 tiles/r12/stone_c1.png (the sandstone
        # had bright patches and a broken bond; owner, Platform 1).
        ('stone_2', Image.open(os.path.join(SPRITES, 'r12', 'stone_c1.png')).convert('RGB'),
         'tiles/r12/stone_c1.png'),
        ('deck_2', redraw('deck_teak'), 'tiles/r11/deck_teak.png'),
        ('straw_2', calm(redraw('straw_hay'), 0.5),
         'tiles/r11/straw_hay.png, calmed (0.5)'),
        ('metal_2', lift_to(hue_shift(calm(own('metal'), 0.5), -95, 1.8), 124),
         'the calmed metal recoloured green-grey by code'),
        ('festive_carpet_2', lift_to(redraw('festive_green'), 128),
         'tiles/r11/festive_green.png, lifted to 128'),
    ]


def main():
    sizes = json.load(open(SIZES, encoding='utf8'))
    bad = []
    for name, im, note in plan():
        light = mean_of(im)
        inner, seam, lines = grain(im)
        ok = light > 115 and seam <= max(6.0, 3 * inner, lines)
        print(f'{name:18} mean {light:5.1f} grain {inner:4.1f} seam {seam:4.1f}'
              f' {"ok" if ok else "FAIL"}')
        if not ok:
            bad.append(name)
            continue
        im.save(os.path.join(FLOORS, name + '.png'))
        sizes['files'][f'floors/{name}.png'] = {
            'how': 'pixellab64',
            'note': 'calm floors and floor styles, tool/pixellab/calm_floors.py, '
                    '2026-12-14 (owner, findings 18 to 25): ' + note,
            'per_square': 64,
            'rise': 0,
            'size': [64, 64],
            'source': note.split(',')[0],
            'squares': [1, 1],
            'status': 'draft',
        }
    with open(SIZES, 'w', encoding='utf8') as f:
        json.dump(sizes, f, indent=1)
    if bad:
        print('not written:', ', '.join(bad))
        sys.exit(1)


if __name__ == '__main__':
    main()
