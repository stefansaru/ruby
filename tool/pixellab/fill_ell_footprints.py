"""Lays every L drawing over exactly its three squares.

  py -3 tool/pixellab/fill_ell_footprints.py [--dry-run] [--sheet DIR] [--only NAME...]

The owner, 2026-12-14 (input/kitchen_L_offset.png: the kitchen corner counter
on rows 3-4 of a house drawn half a square low, its top row looking like free
floor "though nobody can stand there"); 00:22: "every object's drawing must
visibly cover exactly the squares it blocks". fill_footprints.py did it for
the straight drawings; this does it for the L kinds (`_ne1`, `_sw2_blank`...,
the way naming the empty quarter of the two by two).

Each L drawing is measured on its opaque pixels (alpha >= 128), in the
drawing's footprint (the canvas less its rise):

- its outer edges: left, right, top, bottom, each the first or last line of
  pixels at least a quarter opaque across the squares of the L on that side;
- its inner edges: where its leg beside the empty quarter stops across, and
  where its arm above or below the empty quarter stops down, each the last
  line at least half opaque (lines of the empty quarter that run through the
  arm or the leg are left out of each measure).

The drawing is then remapped (nearest neighbour, piecewise linear on each
axis, so the pixels stay the palette's): the outer edges to END art pixels of
the canvas's sides and the inner edges onto the line between the squares.
An edge already within TOLERANCE of the canvas's side, or of that line,
stays where it is. What lies past an outer
edge (a tap over a counter's back) moves with that edge unstretched; above
the top it becomes a rise over the square above (the view draws a rise
there, as for every drawing on the grid of 64). Frames (`_f1`...) move with
their still.

test/widgets/ell_footprint_art_test.dart measures the same edges with the
same tolerances. Kinds left out, with their reasons, are in KEEP.
Deterministic: a second run changes nothing.
"""

import json
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ART = Path("assets/art")
END = 3  # art pixels of 64 a square left free at an outer edge
TOLERANCE = 6  # art pixels of 64 a square an edge may be off
OPAQUE = 128
# A line across the L's squares on one side is in the drawing when this
# share of it is opaque: a quarter, so that an L drawn low in its frame (the
# kitchen counter's top arm over half a square) is measured, and a tap or a
# flower over its back edge is not.
SEEN = 0.25
# A line of the empty quarter at least this full runs through the leg or the
# arm, and is left out of the other's inner edge.
THROUGH = 0.7
MAX_RISE = 64
KEEP = {
    # Thin by nature: a rail on posts, stretched to fill a square it reads
    # as a wall.
    "fence": "a rail on posts, thin by nature",
    # Loose stems in water: the clump's gaps are the drawing.
    "reeds": "loose stems in the water",
    # Made whole by compose_ells.py (R26-9): never stretched in pieces.
    "corner_bench": "compose_ells.py",
    "corner_sofa": "compose_ells.py",
    "kitchen_corner_counter": "compose_ells.py",
}
# Drawings the view turns a quarter for another way (art.dart
# turnedFromSouth): no rise, which a turn would lay sideways.
NO_RISE = {"corner_bench_se", "corner_bench_sw", "corner_sofa_sw"}
EMPTY = {"ne": (1, 0), "nw": (0, 0), "se": (1, 1), "sw": (0, 1)}
NAME = re.compile(r"^(.*)_(ne|nw|se|sw)(\d+)(_blank)?$")


def ells(sizes):
    out = {}
    for key, e in sizes.items():
        if not key.startswith("wide/") or re.search(r"_f\d+\.png$", key):
            continue
        name = key[len("wide/"):-len(".png")]
        m = NAME.match(name)
        if not m:
            continue
        out[name] = (m.group(1), m.group(2), int(e["per_square"]))
    return out


def frames_of(name):
    return sorted(
        (ART / "wide").glob(f"{name}_f*.png"),
        key=lambda p: int(re.search(r"_f(\d+)$", p.stem).group(1)),
    )


class Mask:
    def __init__(self, im, rise):
        self.w, self.h = im.size
        self.rise = rise
        a = im.getchannel("A").load()
        self.on = [[a[x, y + rise] >= OPAQUE for x in range(self.w)]
                   for y in range(self.h - rise)]

    def col(self, x, y0, y1):
        ys = range(max(0, y0), min(len(self.on), y1))
        return sum(self.on[y][x] for y in ys) / max(1, len(ys))

    def row(self, y, x0, x1):
        xs = range(max(0, x0), min(self.w, x1))
        return sum(self.on[y][x] for x in xs) / max(1, len(xs))


def edges(m, way, ps):
    """(left, inner x, right), (top, inner y, bottom) in footprint pixels,
    right and bottom exclusive; None where the drawing has no such line."""
    qx, qy = EMPTY[way]
    size = 2 * ps

    def span(i):
        return (i * ps, i * ps + ps)

    # The rows each column of squares is in, the columns each row is in.
    rows_of = [span(1 - qy) if qx == c else (0, size) for c in (0, 1)]
    cols_of = [span(1 - qx) if qy == r else (0, size) for r in (0, 1)]

    def first(vals, share=SEEN):
        return next((i for i, v in enumerate(vals) if v >= share), None)

    def last(vals, share=SEEN):
        i = first(list(reversed(vals)), share)
        return None if i is None else len(vals) - i

    left = first([m.col(x, *rows_of[0]) for x in range(size)])
    right = last([m.col(x, *rows_of[1]) for x in range(size)])
    top = first([m.row(y, *cols_of[0]) for y in range(size)])
    bottom = last([m.row(y, *cols_of[1]) for y in range(size)])
    # The leg beside the empty quarter: the rows of the empty quarter's row
    # that do not run through the arm (little drawn over the empty column).
    ex = span(qx)
    leg_rows = [y for y in range(*span(qy)) if m.row(y, *ex) < THROUGH]
    ey = span(qy)
    arm_cols = [x for x in range(*span(qx)) if m.col(x, *ey) < THROUGH]
    inner_x = inner_y = None
    if leg_rows:
        vals = [sum(m.on[y][x] for y in leg_rows) / len(leg_rows) for x in range(size)]
        inner_x = last(vals, 0.5) if qx == 1 else first(vals, 0.5)
    if arm_cols:
        vals = [sum(m.on[y][x] for x in arm_cols) / len(arm_cols) for y in range(size)]
        inner_y = last(vals, 0.5) if qy == 1 else first(vals, 0.5)
    return (left, inner_x, right), (top, inner_y, bottom)


def anchors(src, ps, qx):
    """Source and target anchors on one axis: (outer, inner, outer)."""
    end = round(END * ps / 64)
    tol = round(TOLERANCE * ps / 64)
    lo, mid, hi = src
    want = (end, ps, 2 * ps - end)
    pairs = []
    # How far each edge is from where it belongs: the outer ones from the
    # canvas's sides, the inner one from the line between the squares.
    off = (lo, None if mid is None else abs(mid - ps), None if hi is None else 2 * ps - hi)
    for s, t, d in zip((lo, mid, hi), want, off):
        if s is None:
            continue
        pairs.append((s, t if d > tol else s))
    pairs.sort()
    return pairs


def forward(pairs):
    """Source to target: piecewise linear between anchors, slope 1 past
    them."""

    def f(s):
        if s <= pairs[0][0]:
            return s - pairs[0][0] + pairs[0][1]
        if s >= pairs[-1][0]:
            return s - pairs[-1][0] + pairs[-1][1]
        for (s0, t0), (s1, t1) in zip(pairs, pairs[1:]):
            if s0 <= s <= s1:
                return t0 + (s - s0) * (t1 - t0) / (s1 - s0)
        raise AssertionError

    return f


def inverse(pairs):
    return forward([(t, s) for s, t in pairs])


def plan(im, way, ps, stem):
    w, h = im.size
    rise = h - 2 * ps
    m = Mask(im, rise)
    (l, ix, r), (t, iy, b) = edges(m, way, ps)
    if None in (l, r, t, b):
        return None, [f"no edge {(l, ix, r, t, iy, b)}"]
    qx, qy = EMPTY[way]
    px = anchors((l, ix, r), ps, qx)
    py = anchors((t, iy, b), ps, qy)
    notes = []
    for axis, pairs in (("x", px), ("y", py)):
        for (s0, t0), (s1, t1) in zip(pairs, pairs[1:]):
            if s1 <= s0 or t1 <= t0:
                return None, [f"{axis} anchors out of order {pairs}"]
            k = (t1 - t0) / (s1 - s0)
            if k > 1.8 or k < 0.55:
                notes.append(f"{axis} stretched {k:.2f}")
    if all(s == t for s, t in px + py):
        return None, notes
    # The rise the drawing needs: what shows above its top, moved with it.
    fy = forward(py)
    box = im.getchannel("A").getbbox()
    above = 0 if box is None else max(0, -int(round(fy(box[1] - rise))))
    new_rise = rise if stem in NO_RISE else min(MAX_RISE, max(rise if rise else 0, above))
    if stem in NO_RISE and above > rise:
        notes.append(f"top cut by {above - rise}")
    return (px, py, rise, new_rise), notes


def apply(im, move):
    px, py, rise, new_rise = move
    w = im.width
    gx, gy = inverse(px), inverse(py)
    src = im.load()
    out = Image.new("RGBA", (w, im.height - rise + new_rise), (0, 0, 0, 0))
    dst = out.load()
    sx = [int(gx(x + 0.5)) for x in range(w)]
    for y in range(out.height):
        s = int(gy(y - new_rise + 0.5) // 1) + rise
        if not 0 <= s < im.height:
            continue
        for x in range(w):
            if 0 <= sx[x] < w:
                dst[x, y] = src[sx[x], s]
    return out


def tile(im, ps, scale):
    w, h = im.size
    rise = h - 2 * ps
    pad = ps
    k = scale * 128 // (2 * ps)
    bg = Image.new("RGBA", (w * k, (h + pad - rise) * k + rise * k), (205, 198, 182, 255))
    d = ImageDraw.Draw(bg)
    top = (pad + rise) * k
    for i in range(2):
        for j in range(2):
            x0, y0 = i * ps * k, top + j * ps * k
            c = (226, 219, 200, 255) if (i + j) % 2 == 0 else (214, 206, 186, 255)
            d.rectangle([x0, y0, x0 + ps * k - 1, y0 + ps * k - 1], fill=c)
    d.line([ps * k, top, ps * k, top + 2 * ps * k], fill=(200, 30, 30, 255))
    d.line([0, top + ps * k, w * k, top + ps * k], fill=(200, 30, 30, 255))
    d.rectangle([0, top, w * k - 1, top + 2 * ps * k - 1], outline=(200, 30, 30, 255), width=2)
    bg.alpha_composite(im.resize((w * k, h * k), Image.NEAREST), (0, pad * k))
    return bg


def sheet(pairs, path):
    tiles = []
    for name, before, after, ps in pairs:
        a, b = tile(before, ps, 2), tile(after, ps, 2)
        t = Image.new("RGBA", (a.width + b.width + 30, max(a.height, b.height) + 18),
                      (255, 255, 255, 255))
        t.alpha_composite(a, (0, 18 + max(0, b.height - a.height)))
        t.alpha_composite(b, (a.width + 30, 18 + max(0, a.height - b.height)))
        ImageDraw.Draw(t).text((2, 2), name, fill=(0, 0, 0, 255))
        tiles.append(t)
    if not tiles:
        return
    cols = 3
    colw = max(t.width for t in tiles) + 16
    rows = [tiles[i:i + cols] for i in range(0, len(tiles), cols)]
    out = Image.new("RGB", (colw * cols, sum(max(t.height for t in r) + 12 for r in rows) + 24),
                    (255, 255, 255))
    ImageDraw.Draw(out).text((4, 4), "before (left) and after (right), squares in red",
                             fill=(0, 0, 0))
    y = 24
    for r in rows:
        for i, t in enumerate(r):
            out.paste(t.convert("RGB"), (i * colw, y))
        y += max(t.height for t in r) + 12
    out.save(path)


def main():
    args = sys.argv[1:]
    dry = "--dry-run" in args
    sheet_dir = None
    if "--sheet" in args:
        sheet_dir = Path(args[args.index("--sheet") + 1])
        sheet_dir.mkdir(parents=True, exist_ok=True)
    only = set(args[args.index("--only") + 1:]) if "--only" in args else None
    sizes_doc = json.load(open(ART / "sizes.json"))
    sizes = sizes_doc["files"]
    changed, notes, pairs = [], [], []
    for name, (kind, way, ps) in sorted(ells(sizes).items()):
        if kind in KEEP or (only and name not in only and kind not in only):
            continue
        path = ART / "wide" / f"{name}.png"
        if not path.exists():
            continue
        im = Image.open(path).convert("RGBA")
        if im.width != 2 * ps:
            notes.append(f"{name}: {im.size} is not two squares of {ps}")
            continue
        move, note = plan(im, way, ps, f"{kind}_{way}")
        notes += [f"{name}: {n}" for n in note]
        if move is None:
            continue
        after = apply(im, move)
        changed.append(f"{name}: x {move[0]} y {move[1]} rise {move[2]}->{move[3]}")
        pairs.append((name, im, after, ps))
        if not dry:
            after.save(path)
            entry = sizes[f"wide/{name}.png"]
            entry["size"] = [after.width, after.height]
            if "rise" in entry or move[3]:
                entry["rise"] = move[3]
            for p in frames_of(name):
                f = apply(Image.open(p).convert("RGBA"), move)
                f.save(p)
                key = f"wide/{p.name}"
                if key in sizes:
                    sizes[key]["size"] = [f.width, f.height]
                    if "rise" in sizes[key] or move[3]:
                        sizes[key]["rise"] = move[3]
    if not dry:
        with open(ART / "sizes.json", "w", newline="\n", encoding="utf-8") as out:
            json.dump(sizes_doc, out, indent=1)
    if sheet_dir:
        for i in range(0, len(pairs), 12):
            sheet(pairs[i:i + 12], sheet_dir / f"ell_footprints_{i // 12 + 1:02d}.png")
    print(f"{len(changed)} laid{' (dry run)' if dry else ''}")
    for c in changed:
        print("  " + c)
    print(f"{len(notes)} notes")
    for n in notes:
        print("  " + n)


if __name__ == "__main__":
    main()
