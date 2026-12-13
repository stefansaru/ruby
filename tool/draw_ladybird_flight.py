"""Draws the ladybird's flight frames from its resting drawing (owner,
2026-12-13: "The ladybug animation is inaccurate. She is flapping her red
wing covers rather than her wings"): the red wing covers (elytra) lift once
and stay open and still while the thin clear hind wings beat under them; at
rest the covers are closed and no wing shows.

Eight frames, played in a loop while she stops (critters.dart, `fly`): 1 at
rest, 2 the covers open and the wings unfolding, 3 to 7 lifted off a little
with the wings beating (up, down, up, down, up), 8 the covers still open as
she lands, the wings folding. The covers are the same pixels in frames 2 to
8: only the hind wings and the lift change.

    py -3 tool/draw_ladybird_flight.py [<rest.png> <out folder>]

Defaults: the rest frame sprites/pixellab/anim/critter_ladybird_hop_f0.png
(48 x 48), out sprites/pixellab/anim/critter_ladybird_fly_f<0..7>.png.
"""
import math
import os
import sys

from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REST = os.path.join(ROOT, 'sprites', 'pixellab', 'replaced',
                    'critter_ladybird_hop_f0_r1.png')
OUT = os.path.join(ROOT, 'sprites', 'pixellab', 'anim')

INK = (18, 12, 16, 255)
BELLY = (52, 30, 34, 255)
BELLY_LIT = (78, 44, 46, 255)
WING = (226, 236, 244, 150)
WING_EDGE = (120, 132, 150, 220)
VEIN = (160, 172, 188, 190)


def is_red(p):
    r, g, b, a = p
    return a > 0 and r > 80 and r > g + 40


def dome_of(rest):
    """The covers: the red pixels and the outline that touches them above
    the legs, and the head left out (its dark pixels lie left and low)."""
    w, h = rest.size
    red = {(x, y) for y in range(h) for x in range(w) if is_red(rest.getpixel((x, y)))}
    top = min(y for _, y in red)
    low = max(y for _, y in red)
    left = min(x for x, _ in red)
    dome = set(red)
    for (x, y) in red:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                q = (x + dx, y + dy)
                if q in dome or not (0 <= q[0] < w and 0 <= q[1] < h):
                    continue
                if rest.getpixel(q)[3] > 0 and q[1] <= low + 1:
                    dome.add(q)
    return dome, top, low, left


def rotate_points(points, pivot, degrees, size):
    """[points] turned round [pivot] by [degrees] (positive lifts the back,
    the right, up): each pixel of the result takes the pixel it came from,
    so the turned covers have no holes."""
    a = math.radians(degrees)
    c, s = math.cos(a), math.sin(a)
    px, py = pivot
    w, h = size
    out = {}
    for ty in range(h):
        for tx in range(w):
            dx, dy = tx - px, ty - py
            # The inverse turn.
            x = round(px + dx * c - dy * s)
            y = round(py + dx * s + dy * c)
            if (x, y) in points:
                out[(tx, ty)] = (x, y)
    return out


def wing(draw, root, length, angle, width):
    """A hind wing: a long thin clear blade from [root] at [angle] (degrees,
    0 to the right, up positive), [length] art pixels, with an edge and a
    vein."""
    a = math.radians(angle)
    ux, uy = math.cos(a), -math.sin(a)
    nx, ny = -uy, ux
    rx, ry = root
    tip = (rx + ux * length, ry + uy * length)
    pts = [
        (rx + nx * 1, ry + ny * 1),
        (rx + ux * length * 0.55 + nx * width, ry + uy * length * 0.55 + ny * width),
        tip,
        (rx + ux * length * 0.6 - nx * width * 0.6, ry + uy * length * 0.6 - ny * width * 0.6),
        (rx - nx * 1, ry - ny * 1),
    ]
    draw.polygon(pts, fill=WING, outline=WING_EDGE)
    draw.line([root, (rx + ux * length * 0.8, ry + uy * length * 0.8)], fill=VEIN)


def frames(rest):
    w, h = rest.size
    dome, top, low, left = dome_of(rest)
    right = max(x for x, _ in dome)
    # The covers hinge at their front, by the head; they lift their back.
    pivot = (left + 2, low - 3)
    opened = rotate_points(dome, pivot, 28, (w, h))
    lift_up = 3

    def body(lift):
        """The ladybird with her covers off: the rest drawing without the
        covers, a dark belly where they were."""
        im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
        base = rest.copy()
        for q in dome:
            base.putpixel(q, (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        # The belly under the covers, an oval over their lower half.
        d.ellipse((left + 1, (top + low) // 2 + 1, right - 1, low + 1),
                  fill=BELLY, outline=INK)
        d.line(((left + 4, (top + low) // 2 + 4), (right - 4, (top + low) // 2 + 4)),
               fill=BELLY_LIT)
        im.alpha_composite(base)
        return im.transform(im.size, Image.AFFINE, (1, 0, 0, 0, 1, lift))

    def covers(im, lift):
        for (nx, ny), (x, y) in opened.items():
            q = (nx, ny - lift)
            if 0 <= q[0] < w and 0 <= q[1] < h:
                im.putpixel(q, rest.getpixel((x, y)))
        return im

    # The wings' root under the back of the lifted covers: they reach out
    # behind her, past the covers, where they can be seen.
    root = (right - 9, low - 4)
    out = [rest.copy()]
    plan = [
        (0, None),        # 2: covers open, wings still folded
        (lift_up, 48),    # 3: up
        (lift_up, -22),   # 4: down
        (lift_up, 48),    # 5: up
        (lift_up, -22),   # 6: down
        (lift_up, 48),    # 7: up
        (0, 8),           # 8: landing, wings folding back
    ]
    for lift, angle in plan:
        im = body(lift)
        if angle is not None:
            layer = Image.new('RGBA', (w, h), (0, 0, 0, 0))
            d = ImageDraw.Draw(layer)
            r = (root[0], root[1] - lift)
            wing(d, r, 17, angle + 7, 3.5)
            wing(d, (r[0] + 1, r[1] + 1), 15, angle - 7, 3)
            im.alpha_composite(layer)
        out.append(covers(im, lift))
    return out


def main():
    rest_path = sys.argv[1] if len(sys.argv) > 1 else REST
    out_dir = sys.argv[2] if len(sys.argv) > 2 else OUT
    rest = Image.open(rest_path).convert('RGBA')
    for n, im in enumerate(frames(rest)):
        path = os.path.join(out_dir, f'critter_ladybird_fly_f{n}.png')
        im.save(path, optimize=True)
        print('drew', path)


if __name__ == '__main__':
    main()
