"""Composes the Beach's place top, `assets/art/ui/place_tops/beach.png`
(owner, 2026-12-13 morning: "The design at the top with a beach, above the
menu icons, is hardly legible. Please regenerate it"): a daytime strip of
strong bands (sky, sea, sand) with a few large beach things, palms, striped
huts and umbrellas, drawn by PixelLab (create_image_pro, 48 x 48, the
farm's top as the style; 30 generations) and laid here on a canvas of 384 x
44 art pixels, doubled to the 768 x 88 of the old file, as the city's and
the farm's tops are drawn.

  python tool/pixellab/beach_top.py <raw_dir> [out.png]

<raw_dir> holds the candidates as downloaded (`<job8>_<n>.png`); the ones
picked are named in PICKS. Deterministic.
"""

import random
import sys
from pathlib import Path

from PIL import Image

W, H = 384, 44
HORIZON = 17  # first row of the sea
SHORE = 26  # first row of the sand

SKY_TOP = (96, 196, 236)
SKY_LOW = (170, 228, 246)
CLOUD = (250, 252, 255)
CLOUD_SHADE = (214, 236, 248)
SEA_FAR = (28, 120, 186)
SEA_NEAR = (46, 160, 206)
WAVE = (150, 218, 238)
FOAM = (250, 250, 244)
SAND = (244, 214, 140)
SAND_DARK = (222, 186, 110)
SAND_WET = (206, 170, 104)
SHADOW = (196, 156, 88)

PALM, HUT, UMBRELLA = "777537e4", "500f8831", "8dcd829e"

# (job, candidate, x of its left edge on the strip)
PICKS = [
    (PALM, 0, 4),
    (HUT, 0, 52),
    (UMBRELLA, 13, 98),
    (PALM, 4, 146),
    (HUT, 4, 190),
    (UMBRELLA, 0, 238),
    (PALM, 15, 284),
    (HUT, 20, 330),
]


def lerp(a, b, t):
    return tuple(int(round(x + (y - x) * t)) for x, y in zip(a, b))


def backdrop():
    r = random.Random(20261213)
    img = Image.new("RGBA", (W, H))
    px = img.load()
    for y in range(H):
        for x in range(W):
            if y < HORIZON:
                c = lerp(SKY_TOP, SKY_LOW, y / (HORIZON - 1))
            elif y < SHORE:
                c = lerp(SEA_FAR, SEA_NEAR, (y - HORIZON) / (SHORE - HORIZON))
            else:
                c = SAND
            px[x, y] = c + (255,)
    # Clouds: a few soft lumps in the sky.
    for cx, cy, w in ((40, 5, 22), (150, 3, 16), (232, 6, 26), (330, 4, 18)):
        for x in range(cx - w // 2, cx + w // 2):
            u = abs(x - cx) / (w / 2)
            top = cy - int(3 * (1 - u * u))
            for y in range(max(0, top), cy + 2):
                px[x % W, y] = (CLOUD if y < cy + 1 else CLOUD_SHADE) + (255,)
    # Waves: short light dashes on the sea, a foam line at the shore.
    for y in range(HORIZON + 2, SHORE - 1, 3):
        for x in range(r.randrange(6), W, r.randint(14, 22)):
            for d in range(r.randint(3, 6)):
                if x + d < W:
                    px[x + d, y] = WAVE + (255,)
    for x in range(W):
        px[x, SHORE - 1] = FOAM + (255,)
        if (x // 5) % 3 != 0:
            px[x, SHORE] = FOAM + (255,)
        px[x, SHORE + 1] = SAND_WET + (255,)
    # Sand grains.
    for _ in range(260):
        x, y = r.randrange(W), r.randrange(SHORE + 3, H)
        px[x, y] = SAND_DARK + (255,)
    return img


def trimmed(path):
    img = Image.open(path).convert("RGBA")
    # The sand some candidates stand on is left out: the strip has its own.
    px = img.load()
    for y in range(img.height):
        for x in range(img.width):
            r, g, b, a = px[x, y]
            if a and r > 200 and g > 160 and b < 150 and y > img.height - 8:
                px[x, y] = (0, 0, 0, 0)
    return img.crop(img.getbbox())


def main():
    raw = Path(sys.argv[1])
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else Path(
        "assets/art/ui/place_tops/beach.png"
    )
    strip = backdrop()
    for job, n, x in PICKS:
        thing = trimmed(raw / f"{job}_{n}.png")
        foot = H - 2
        y = foot - thing.height
        # Its shadow on the sand, an oval under its foot.
        sp = strip.load()
        half = max(4, thing.width // 3)
        cx = x + thing.width // 2
        for dx in range(-half, half + 1):
            for dy in (0, 1):
                if abs(dx) <= half - dy * 2 and 0 <= cx + dx < W:
                    sp[cx + dx, foot - 1 + dy] = SHADOW + (255,)
        if y < 0:
            thing = thing.crop((0, -y, thing.width, thing.height))
            y = 0
        strip.alpha_composite(thing, (x, y))
    strip = strip.resize((W * 2, H * 2), Image.NEAREST)
    out.parent.mkdir(parents=True, exist_ok=True)
    strip.save(out)


if __name__ == "__main__":
    main()
