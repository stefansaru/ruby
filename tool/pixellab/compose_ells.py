"""Makes the broken L drawings whole again (owner, 2026-12-14, R26-9, R26-14).

  py -3 tool/pixellab/compose_ells.py

fill_ell_footprints.py had stretched drawings piece by piece. Here each is
made whole for its footprint, never cut and stretched:

- the corner sofa's flat `_nw` and `_sw` drawings (no ink contour) are the
  inked `_ne` and `_se` ones mirrored;
- the corner bench is drawn here in its four ways, one cushion a square, the
  back on the outside of the L;
- the kitchen corner counter's `_se` and `_sw` are built from the worktop,
  cabinet fronts and sink of its `_ne` drawing, which is sound.

Run tool/make_perches.py and tool/make_top_spots.py after it. Deterministic.
"""

import json
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

ART = Path("assets/art")
WIDE = ART / "wide"
INK = (34, 22, 30, 255)
WOOD = (201, 146, 102, 255)
WOOD_LIGHT = (232, 188, 134, 255)
WOOD_DARK = (148, 94, 72, 255)
GREENS = ((88, 116, 76, 255), (116, 142, 94, 255), (62, 84, 60, 255))
BLUES = ((74, 100, 130, 255), (102, 130, 158, 255), (52, 72, 100, 255))


def load(name):
    return Image.open(WIDE / f"{name}.png").convert("RGBA")


def inked_l(fill):
    """An L with its empty quarter bottom right, its mask and drawing."""
    mask = Image.new("L", (128, 128), 0)
    d = ImageDraw.Draw(mask)
    d.rectangle([3, 3, 124, 63], fill=255)
    d.rectangle([3, 3, 63, 124], fill=255)
    im = Image.new("RGBA", (128, 128), (0, 0, 0, 0))
    im.paste(fill, (0, 0), mask)
    return im, mask


def ink(im):
    """A one pixel ink contour round what is drawn."""
    a = im.getchannel("A").point(lambda v: 255 if v >= 128 else 0)
    edge = ImageChops.subtract(a, a.filter(ImageFilter.MinFilter(3)))
    # The canvas's own border counts as outside.
    px, e, al = im.load(), edge.load(), a.load()
    w, h = im.size
    for y in range(h):
        for x in range(w):
            if e[x, y] or (al[x, y] and (x in (0, w - 1) or y in (0, h - 1))):
                px[x, y] = INK
    return im


def pad(d, box, colours):
    base, light, dark = colours
    x0, y0, x1, y1 = box
    d.rounded_rectangle(box, radius=5, fill=base, outline=INK)
    d.line([x0 + 4, y0 + 2, x1 - 4, y0 + 2], fill=light, width=2)
    d.line([x0 + 4, y1 - 2, x1 - 4, y1 - 2], fill=dark, width=2)


def bench(empty_bottom, colours):
    """The bench with its empty quarter bottom right (se) or top right (ne):
    the back runs down the left and along the arm's outer side."""
    im, _ = inked_l(WOOD)
    if not empty_bottom:
        im = ImageOps.flip(im)
    d = ImageDraw.Draw(im)
    # Panels of the back, a lighter field each square.
    across = (3, 19) if empty_bottom else (108, 124)
    for x0, x1 in ((24, 61), (68, 118)):
        d.rectangle([x0, across[0] + 3, x1, across[1] - 3],
                    fill=WOOD_LIGHT, outline=WOOD_DARK)
    for y0, y1 in ((24, 61), (68, 116)) if empty_bottom else ((12, 58), (66, 103)):
        d.rectangle([6, y0, 16, y1], fill=WOOD_LIGHT, outline=WOOD_DARK)
    if empty_bottom:
        cushions = ([20, 20, 63, 60], [66, 20, 116, 60], [20, 63, 60, 116])
        arms = ([117, 20, 124, 63], [20, 117, 63, 124])
    else:
        cushions = ([20, 67, 63, 107], [66, 67, 116, 107], [20, 11, 60, 64])
        arms = ([117, 64, 124, 107], [20, 3, 63, 10])
    for box in arms:
        d.rectangle(box, fill=WOOD_DARK, outline=INK)
    for box in cushions:
        pad(d, box, colours)
    return ink(im)


def counter_se(n, blank):
    ne = load(f"kitchen_corner_counter_ne{n}")
    top = ne.getpixel((30, 12))
    lip = tuple(int(c * 0.78) for c in top[:3]) + (255,)
    light = tuple(min(255, int(c * 1.12)) for c in top[:3]) + (255,)
    im = Image.new("RGBA", (128, 128), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    # The leg's worktop down to its cabinet, the arm's over its own.
    d.rectangle([3, 3, 124, 33], fill=top)
    d.rectangle([3, 3, 63, 95], fill=top)
    d.line([5, 5, 122, 5], fill=light, width=2)
    d.line([5, 5, 5, 93], fill=light, width=2)
    d.rectangle([64, 31, 124, 33], fill=lip)
    d.rectangle([3, 93, 63, 95], fill=lip)
    # The cabinet fronts of the sound drawing: its doors and its drawers.
    im.paste(ne.crop((3, 96, 64, 127)), (3, 96))
    im.paste(ne.crop((66, 96, 125, 127)), (64, 34))
    d.line([64, 34, 64, 64], fill=INK)
    if not blank:
        sink = ne.crop((9, 52, 60, 91))
        im.alpha_composite(sink, (8, 34))
    return ink(im)


def save(name, im, sizes, note):
    im.save(WIDE / f"{name}.png")
    entry = sizes[f"wide/{name}.png"]
    entry["size"] = list(im.size)
    entry.update(rise=0, how="pixellab64", per_square=64, status="draft")
    entry.pop("source", None)
    entry["note"] = note


RAW = Path("sprites/pixellab/raw_r26")


def fit(name):
    """A PixelLab drawing (owner, 2026-12-14: the same view, from above and
    in front, as the other sofas), scaled whole onto its two by two
    squares, three art pixels free at each side."""
    im = Image.open(RAW / f"{name}.png").convert("RGBA")
    im = im.crop(im.getbbox()).resize((122, 122), Image.NEAREST)
    out = Image.new("RGBA", (128, 128), (0, 0, 0, 0))
    out.paste(im, (3, 3))
    return out


def main():
    doc = json.load(open(ART / "sizes.json"))
    sizes = doc["files"]
    for n in (1, 2):
        drawn = fit(f"corner_sofa_ne{n}")
        note = "PixelLab, raw_r26, fitted by tool/pixellab/compose_ells.py"
        save(f"corner_sofa_ne{n}", drawn, sizes, note)
        save(f"corner_sofa_nw{n}", ImageOps.mirror(drawn), sizes, note + ", mirrored")
        for blank in ("", "_blank"):
            im = counter_se(n, bool(blank))
            note = ("built by tool/pixellab/compose_ells.py from the _ne "
                    "drawing (R26-9)")
            save(f"kitchen_corner_counter_se{n}{blank}", im, sizes, note)
            save(f"kitchen_corner_counter_sw{n}{blank}", ImageOps.mirror(im),
                 sizes, note)
    note = "PixelLab, raw_r26, fitted by tool/pixellab/compose_ells.py"
    for way in ("se", "ne"):
        im = fit(f"corner_bench_{way}1")
        save(f"corner_bench_{way}1", im, sizes, note)
        save(f"corner_bench_{way.replace('e', 'w')}1", ImageOps.mirror(im),
             sizes, note + ", mirrored")
    with open(ART / "sizes.json", "w", newline="\n", encoding="utf-8") as out:
        json.dump(doc, out, indent=1)


if __name__ == "__main__":
    main()
