"""Writes `assets/art/top_spots.json`: where the tops stand on every blank
table and counter drawing (owner, 2026-12-13, on the disputed 44, of the toy
counter: "should define placement points for additional objects on these
counters"; like the critters' perch points, tool/make_perches.py).

For each blank drawing (`assets/art/**/<name>_blank.png`) it measures the
table's top surface as the view does (`topFaceOf`, lib/widgets/life_frames.dart:
the first run of rows under the outline whose middle third is near one
colour), then lays several points on it, in the drawing's own art pixels
from its top left, each where a top's foot (the bottom middle of what it
shows) stands:

- along the surface's longer side, per square of the table: one at the
  square's middle (lying) or a little below it (standing: a top rises from
  its foot, so its body stays on its square), and one or two beside it, so
  that a part of the surface always has a point near its middle;
- across it, four fifths of the way from the surface's back edge to its front
  edge (lying), or at its middle (standing);
- each point checked on the drawing: an opaque pixel of the surface's colour.
  A point that is not is moved towards the surface's middle until it is, or
  dropped; a square left with no point gets its main one unchecked (a grainy
  or glassy top whose colour wanders, a face not measured: where the view
  laid its top before). A top therefore never stands past the surface's edge (floating
  over the floor) and two points of a drawing are never closer than a top's
  half width along it, so tops on neighbouring points do not overlap.

The view (BoardObjects._topRects) lays each top of a table on the free point
nearest the middle of its part of the surface (`spotFor`, lib/widgets/
top_spots.dart). Hand fixes go in FIXES below, by drawing, so a rerun keeps
them.

    py -3 tool/make_top_spots.py
"""

import json
import re
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
ART = ROOT / "assets" / "art"
GRID = 64

# Points set by hand after looking at the drawing, by drawing key; they
# replace the measured ones. Every blank measured right on 2026-12-13
# (output/scratch/more78/spots_*.png) but the bank teller counter redrawn
# low that evening (r9): its glass screen's brass rail was taken for the
# top; the points stand on the wooden counter in front of the screen.
FIXES = {
    # The flat worktop only, never the sink, the hob or the wooden back
    # (owner, 2026-12-14, R26-7: the teapot stood in the sink).
    "wide/kitchen_corner_counter_ne1_blank": [[32, 30], [32, 48], [84, 92], [106, 92]],
    "wide/kitchen_corner_counter_ne2_blank": [[32, 30], [32, 48], [84, 92], [106, 92]],
    "wide/kitchen_corner_counter_nw1_blank": [[96, 30], [96, 48], [44, 92], [22, 92]],
    "wide/kitchen_corner_counter_nw2_blank": [[96, 30], [96, 48], [44, 92], [22, 92]],
    "wide/kitchen_worktop_h1_blank": [[58, 27], [71, 27]],
    "wide/bank_teller_counter_h1_blank": [
        [22, 28], [38, 28], [54, 28], [75, 28], [91, 28], [107, 28]],
}


def top_face(px, w, h, elbow=None):
    """Port of topFaceOf (lib/widgets/life_frames.dart): (l, t, r, b)."""
    def solid(x, y):
        return px[x, y][3] >= 128

    xs = [x for x in range(w) for y in range(h) if solid(x, y)]
    ys = [y for y in range(h) for x in range(w) if solid(x, y)]
    if not xs:
        return None
    x0, x1, y0, y1 = min(xs), max(xs) + 1, min(ys), max(ys) + 1
    if elbow is not None:
        qx, qy = elbow
        if qx == 0:
            x1 = min(x1, w // 2)
        else:
            x0 = max(x0, w // 2)
        if qy == 0:
            y1 = min(y1, h // 2)
        else:
            y0 = max(y0, h // 2)
    span = x1 - x0
    c0 = x0 + span // 3
    c1 = max(c0 + 1, x1 - span // 3)
    rows = []
    for y in range(y0, y1):
        n, s = 0, [0.0, 0.0, 0.0]
        for x in range(c0, c1):
            if not solid(x, y):
                continue
            n += 1
            for k in range(3):
                s[k] += px[x, y][k]
        rows.append(None if n * 2 < c1 - c0 else [v / n for v in s])

    def lum(c):
        return 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2]

    i = 0
    while i < len(rows) and (rows[i] is None or lum(rows[i]) < 70):
        i += 1
    if i >= len(rows):
        return None
    first = [r for r in rows[i:i + 4] if r is not None]
    ref = [sum(r[k] for r in first) / len(first) for k in range(3)]

    def near(c):
        return c is not None and sum(abs(c[k] - ref[k]) for k in range(3)) < 100

    end = j = i
    while j < len(rows):
        if near(rows[j]):
            end = j
            j += 1
            continue
        r = rows[j]
        if (j + 2 < len(rows) and r is not None and lum(r) >= 40
                and (near(rows[j + 1]) or near(rows[j + 2]))):
            j += 1
            continue
        break
    top, bottom = y0 + i, y0 + end + 1
    my, cx = (top + bottom) // 2, (c0 + c1) // 2
    mid = px[cx, my][:3]

    def same(x):
        return solid(x, my) and sum(abs(px[x, my][k] - mid[k]) for k in range(3)) < 100

    lo, hi = (0, w) if elbow is None else (x0, x1)
    left = cx
    while left - 1 >= lo and (same(left - 1) or (left - 2 >= lo and same(left - 2))):
        left -= 1
    right = cx
    while right + 1 < hi and (same(right + 1) or (right + 2 < hi and same(right + 2))):
        right += 1
    return (left, top, right + 1, bottom), ref


def elbow_of(key):
    m = re.search(r"_(ne|nw|se|sw)\d", key)
    return {"ne": (0, 1), "nw": (1, 1), "se": (0, 0), "sw": (1, 0)}.get(
        m.group(1) if m else None)


def on_surface(px, w, h, x, y, ref):
    if not (0 <= x < w and 0 <= y < h):
        return False
    p = px[x, y]
    return p[3] >= 128 and sum(abs(p[k] - ref[k]) for k in range(3)) < 110


def spots_of(key, image):
    w, h = image.size
    px = image.load()
    elbow = elbow_of(key)
    measured = top_face(px, w, h, elbow)
    if measured is None:
        # Not measured: the upper half of what it shows, as the view takes
        # it then (BoardObjects._topRects), every point on it unchecked.
        box = image.getchannel("A").getbbox()
        if box is None:
            return []
        l, t, r, b = box[0], box[1], box[2], (box[1] + box[3]) // 2
        ref = (-999, -999, -999)
    else:
        (l, t, r, b), ref = measured
    along_x = (r - l) >= (b - t)
    if elbow is not None:
        n = 1
    else:
        n = max(1, round((w if along_x else h - (h % GRID)) / GRID))
    lo, hi = (l, r) if along_x else (t, b)
    # Shares of each square's stretch of the surface: the main point first.
    shares = (0.5, 0.2, 0.8) if along_x else (0.65, 0.3)
    if n == 1 and along_x:
        shares = (0.5, 0.25, 0.75)
    out = []
    for k in range(n):
        for s in shares:
            a = lo + (hi - lo) * (k + s) / n
            if along_x:
                x, y = round(a), round(t + (b - t) * 0.8)
                step = (0, -1)
            else:
                x, y = round((l + r) / 2), round(a)
                step = (1 if x < (l + r) / 2 else -1, 0)
            # Inside the surface: moved towards its middle until it is.
            for _ in range(max(w, h)):
                if on_surface(px, w, h, x, y, ref):
                    break
                x, y = x + step[0], y + step[1]
                if not (l <= x < r and t <= y < b):
                    x = None
                    break
            else:
                x = None
            if x is None or not on_surface(px, w, h, x, y, ref):
                continue
            # Never two points closer than a top's half width (12 px) along.
            if any(abs((x if along_x else y) - (p[0] if along_x else p[1])) < 12
                   for p in out):
                continue
            out.append([x, y])
    # A square of the table with no checked point (a grainy or glassy top
    # whose colour wanders, a cornered face measured short) gets its main
    # point on the measured face anyway: where the view laid it before.
    for k in range(n):
        a0, a1 = lo + (hi - lo) * k / n, lo + (hi - lo) * (k + 1) / n
        if any(a0 <= (p[0] if along_x else p[1]) <= a1 for p in out):
            continue
        a = lo + (hi - lo) * (k + shares[0]) / n
        if along_x:
            point = [round(a), round(t + (b - t) * 0.8)]
        else:
            point = [round((l + r) / 2), round(a)]
        if all(abs(point[0] - p[0]) + abs(point[1] - p[1]) >= 12 for p in out):
            out.append(point)
    return out


def main():
    drawings = {}
    for path in sorted(ART.rglob("*_blank.png")):
        key = path.relative_to(ART).as_posix()[:-4]
        if key in FIXES:
            drawings[key] = FIXES[key]
            continue
        spots = spots_of(key, Image.open(path).convert("RGBA"))
        if spots:
            drawings[key] = spots
        else:
            print("no spot on", key)
    data = {
        "about": (
            "Where the tops stand on each blank table and counter drawing, in "
            "its art pixels from its top left: a top's foot (owner, "
            "2026-12-13: \"placement points for additional objects on these "
            "counters\"). Several a drawing; the view lays each top on the "
            "free point nearest the middle of its part of the surface. "
            "Written by tool/make_top_spots.py (lib/widgets/top_spots.dart)."
        ),
        "drawings": drawings,
    }
    out = ART / "top_spots.json"
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        json.dump(data, f, indent=1)
        f.write("\n")
    print(f"{out.relative_to(ROOT)}: {len(drawings)} drawings, "
          f"{sum(len(v) for v in drawings.values())} points")


if __name__ == "__main__":
    main()
