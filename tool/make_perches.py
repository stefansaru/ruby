"""Writes `assets/art/perches.json`: where the perching critters (the
sparrow, the robin, the parrot, the owl, the butterfly, the bee) land on
each drawing (owner, 2026-12-13 morning, on the phone: "Bird lands on top
of square not on top of object itself. Should define bird landing point
coordinates on objects. An object can have several bird landing points, for
example a tree can allow bird to land in it in several places").

  python tool/make_perches.py [--sheet out.png]

For every kind of PERCH_KINDS and every drawing of it (`objects/<name>`,
its variants `_2`..., `wide/<name>` in each lie and corner, and each
period's own under `vintage/`), the points are found on the drawing itself,
in its art pixels from its top left: where its top edge is near the top of
the drawing (a tree's crown, a bench's back rail, a fence's top, a lamp's
head; never its foot or base), a few across, and inside a crown a few
more. Each point is where the critter's foot is. With --sheet, a picture of
every drawing with its points, to look at. Deterministic.
"""

import json
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ART = Path("assets/art")

# Kind -> its class: "crown" (foliage: points on its top and inside it) or
# "edge" (points on its top edge only).
PERCH_KINDS = {
    "tree": "crown",
    "apple tree": "crown",
    "pine tree": "crown",
    "fir tree": "crown",
    "palm": "crown",
    "bamboo": "crown",
    "bush": "crown",
    "hedge": "crown",
    "flower bush": "crown",
    "flower bed": "edge",
    "flower stall": "edge",
    "garden bench": "edge",
    "park bench": "edge",
    "fence": "edge",
    "street lamp": "edge",
    "postbox": "edge",
    "statue": "edge",
    "fountain": "edge",
    "big rock": "edge",
    "log pile": "edge",
    "fallen tree": "edge",
    "swing": "edge",
    "volleyball net": "edge",
    "barrier": "edge",
    "washing line": "edge",
    "trough": "edge",
    "hay bale": "edge",
    "phone box": "edge",
}

# How near the top a point of the top edge must be, as a share of the
# drawing's seen height: the head of a lamp, not its base.
NEAR_TOP = 0.35

# How far below its topmost pixel the top edge of a thing that is no crown
# may be, in art pixels.
EDGE_REACH = 3


def art_name(kind):
    return kind.replace(" ", "_").replace("-", "-")


def drawings_of(kind):
    name = re.escape(art_name(kind))
    single = re.compile(rf"^{name}(_\d+)?$")
    wide = re.compile(rf"^{name}(_(h|v)\d*|_(ne|nw|se|sw)\d*|_\d+)?$")
    out = []
    for prefix in ("", "vintage/"):
        for folder, pattern in (("objects", single), ("wide", wide)):
            d = ART / prefix / folder
            if not d.is_dir():
                continue
            for f in sorted(d.glob("*.png")):
                if pattern.match(f.stem):
                    out.append((f"{prefix}{folder}/{f.stem}", f))
    return out


def points_of(path, how):
    img = Image.open(path).convert("RGBA")
    w, h = img.size
    a = img.getchannel("A").load()
    tops = {}
    for x in range(w):
        for y in range(h):
            if a[x, y] > 128:
                tops[x] = y
                break
    if not tops:
        return []
    bottom = max(y for x in range(w) for y in range(h) if a[x, y] > 128)
    pts = []
    # Square by square across (64 art pixels each), so that both arms of a
    # hedge round a corner and every square of a fence have their points.
    band = 64 if w > 96 else w
    for b0 in range(0, w, band):
        cols = {x: y for x, y in tops.items() if b0 <= x < b0 + band}
        if not cols:
            continue
        seen_top = min(cols.values())
        tall = max(1, bottom - seen_top)
        # A crown anywhere on its rounded top; anything else on its topmost
        # part only (a fence's posts, a bench's back rail, a lamp's head),
        # never in a gap between pickets.
        reach = NEAR_TOP * tall if how == "crown" else EDGE_REACH
        near = [x for x, y in cols.items() if y - seen_top <= reach]
        x0, x1 = min(near), max(near)
        # About one point to each 16 art pixels across, at least three
        # where there is room.
        span = x1 - x0 + 1
        n = max(1 if span < 6 else 3, span // 16)
        for i in range(n):
            x = x0 + int((i + 0.5) * span / n)
            x = min(near, key=lambda c: abs(c - x))
            pts.append((x, tops[x] + 1))
        if how == "crown":
            # Inside the crown: a little below its top, where it is foliage.
            for f in (0.3, 0.7):
                x = x0 + int(f * span)
                x = min(near, key=lambda c: abs(c - x))
                y = tops[x] + max(4, tall // 6)
                if y < h and a[x, y] > 128:
                    pts.append((x, y))
    # No two within 4 art pixels.
    kept = []
    for p in pts:
        if all(abs(p[0] - q[0]) + abs(p[1] - q[1]) > 4 for q in kept):
            kept.append(p)
    return kept


def main():
    sheet = None
    if "--sheet" in sys.argv:
        sheet = Path(sys.argv[sys.argv.index("--sheet") + 1])
    kinds = {}
    shown = []
    for kind, how in PERCH_KINDS.items():
        drawn = {}
        for key, path in drawings_of(kind):
            pts = points_of(path, how)
            if pts:
                drawn[key] = [list(p) for p in pts]
                shown.append((key, path, pts))
        if drawn:
            kinds[kind] = drawn
    data = {
        "about": (
            "Where the perching critters land on each drawing, in its art "
            "pixels from its top left: the critter's foot (owner, 2026-12-13 "
            "morning: \"Should define bird landing point coordinates on "
            "objects. An object can have several bird landing points\"). By "
            "kind, then by drawing (its variants, lies, corners and periods). "
            "Written by tool/make_perches.py; a kind not here has no landing "
            "(lib/widgets/perches.dart, docs/features/BoardLife.md 14)."
        ),
        "kinds": kinds,
    }
    out = ART / "perches.json"
    out.write_text(
        json.dumps(data, indent=1, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print(f"{len(kinds)} kinds, {len(shown)} drawings")
    if sheet:
        cells = []
        for key, path, pts in shown:
            img = Image.open(path).convert("RGBA")
            s = 3
            big = img.resize((img.width * s, img.height * s), Image.NEAREST)
            canvas = Image.new("RGBA", (max(big.width, 200), big.height + 14), (70, 110, 70, 255))
            canvas.alpha_composite(big, (0, 14))
            d = ImageDraw.Draw(canvas)
            for x, y in pts:
                cx, cy = x * s + 1, y * s + 14 + 1
                d.ellipse((cx - 3, cy - 3, cx + 3, cy + 3), fill=(255, 0, 255, 255))
            d.text((2, 1), key.split("/", 1)[-1][:28], fill=(255, 255, 255, 255))
            cells.append(canvas)
        cols = 8
        cw = max(c.width for c in cells)
        rows = [cells[i : i + cols] for i in range(0, len(cells), cols)]
        heights = [max(c.height for c in r) for r in rows]
        W = Image.new("RGBA", (cw * cols, sum(heights)), (40, 40, 40, 255))
        y = 0
        for r, hgt in zip(rows, heights):
            for i, c in enumerate(r):
                W.alpha_composite(c, (i * cw, y))
            y += hgt
        sheet.parent.mkdir(parents=True, exist_ok=True)
        W.save(sheet)


if __name__ == "__main__":
    main()
