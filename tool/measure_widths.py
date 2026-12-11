"""How much of its squares each drawing fills (owner, 2026-12-10, evening, TODO
332: "The vertical kitchen object is too wide and gives the impression that
no-one can sit beside it, perhaps it should be slightly smaller, narrower.
Maybe there are other objects in this situation. Please analyze.").

    py -3 tool/measure_widths.py [--out output/widths_measure_<date>.md]

Reads every drawing of assets/art/wide/ (the long objects: <name>_h1.png and
_h2 lying, _v1 and _v2 standing; the bare <name>.png is a copy of _h1 and the
corner drawings _ne1 ... _sw2 are an L, both left out) and of
assets/art/objects/ (one square each), and measures the box of what is drawn
(alpha over 40, as `drawing_box` in tool/cut_sheets.py) against the squares
the drawing covers.

THE CONVENTION. A file is stored at its own art resolution, not always 80 px
a square (tool/normalise_art.py; a long bench is 93 x 31 for two squares), so
the pixels say nothing by themselves: the squares come from
assets/art/sizes.json ("squares"), else from the sides' ratio. The view
(lib/widgets/case_grid.dart) fits a long drawing into a box (n - 0.1) squares
long and 0.95 deep, keeping its proportions, and a one-square drawing into
0.88 of its square: the shares below are what the PLAYER SEES, the drawn box
after that fit, as a share of the square's width and height. For a lying
drawing the width share is of its n squares together and the height share of
the one square it is deep; standing, the other way round. So a standing
drawing of 0.95 width fills its column edge to edge, and nobody seems able
to sit at it; 0.4 to 0.5 leaves the floor showing beside it, as the benches
were asked (docs/Art.md 12.54).

THE VERDICT. "wide" when a standing drawing is over 0.65 of its square's
width or a lying one over 0.65 deep (the cutter's old bound for the long
bench, docs/Art.md 12.51); "slim" otherwise. Among the wide ones the table
tells apart the furniture people SIT OR STAND AT (counters, tables, desks,
worktops, benches, bars: those are drawn again narrower, round 18) from the
objects that fill their squares by nature (a bed, a wardrobe, a bathtub, a
car, a bus, a boat, a hedge: left as they are). A one-square object blocks
its square whatever its width, so it gets no verdict but its shares.
"""

import argparse
import json
import sys
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ART = ROOT / "assets" / "art"
WIDE_BOUND = 0.65
LONG_ACROSS, LONG_DEEP, ONE_FIT = 0.1, 0.95, 0.88  # lib/widgets/case_grid.dart

# The long objects people sit or stand AT: a narrow drawing shows the floor
# beside them, where the person is. Those were asked narrower (round 18) or,
# the bar counter, bigger. Everything else fills by nature.
SAT_AT = {
    "bar_counter", "bank_teller_counter", "coffee_bar", "sales_counter", "display_case",
    "kitchen_worktop", "long_desk", "long_table", "pastry_case", "praline_counter",
    "reception_desk", "service_counter", "serving_counter", "shop_counter", "work_table",
    "wrapping_table", "tool_bench",
}
# Sat at too, but left as drawn, with the reason: for the owner to rule on.
LEFT = {
    "long_bench": "the view already squeezes it to 0.45 (drawnDepth, docs/Art.md 12.55; "
                  "no further bench sheets, TODO 249)",
    "park_bench": "one drawing, outdoors, its back on a wall or a path's edge",
    "pool_table": "stood at, but a table that is as wide as it is by nature",
    "seat_pair_table": "the train's two seats with a table between, by nature a square wide",
    "control_console": "the Engine's console, against its wall",
    "toy_counter": "its standing drawings are 0.59 and 0.63 already, over the bound lying only",
    "vanity_unit": "a bathroom's, against its wall",
}
# Against a wall by rule (APP-UX-016: a back on the wall) or a cupboard: a
# person is in front, not beside, and the drawing may fill its squares.
ON_WALL = {"blackboard", "bookcase", "larder_shelves", "wardrobe", "clothes_rack",
           "ski_rack", "drying_rack", "feed_bin", "trough", "piano", "window_seat",
           "two-seat_sofa", "long_sofa"}
# What the view squeezes a drawing to, whatever the file (lib/widgets/case_grid.dart).
DRAWN_DEPTH = {"long_bench": 0.45}


def squares_of(rel, w, h):
    """(across, down) squares a file covers, from sizes.json, else the ratio."""
    sizes = squares_of.sizes
    if sizes is None:
        try:
            sizes = json.loads((ART / "sizes.json").read_text(encoding="utf-8"))["files"]
        except (OSError, ValueError, KeyError):
            sizes = {}
        squares_of.sizes = sizes
    entry = sizes.get(rel)
    if entry and "squares" in entry:
        return tuple(entry["squares"])
    ratio = w / h
    return (max(1, round(ratio)), 1) if ratio >= 1 else (1, max(1, round(1 / ratio)))


squares_of.sizes = None


def drawn_box(im):
    """The box of what is drawn (alpha over 40), or None."""
    alpha = im.getchannel("A").point(lambda a: 255 if a > 40 else 0)
    return alpha.getbbox()


def measure_long(path, rel):
    """(w share, h share) as the player sees a long drawing, or None if empty."""
    from PIL import Image
    im = Image.open(path).convert("RGBA")
    box = drawn_box(im)
    if box is None:
        return None
    bw, bh = box[2] - box[0], box[3] - box[1]
    across, down = squares_of(rel, im.width, im.height)
    lying = across >= down
    n = across if lying else down
    long_px, short_px = (bw, bh) if lying else (bh, bw)
    scale = min((n - LONG_ACROSS) / long_px, LONG_DEEP / short_px)  # squares a px
    length, depth = long_px * scale / n, short_px * scale
    depth = min(depth, DRAWN_DEPTH.get(rel.split("/")[-1].rsplit("_", 1)[0], 1.0))
    return (length, depth) if lying else (depth, length)


def measure_one(path):
    from PIL import Image
    im = Image.open(path).convert("RGBA")
    box = drawn_box(im)
    if box is None:
        return None
    bw, bh = box[2] - box[0], box[3] - box[1]
    scale = ONE_FIT / max(bw, bh)
    return (bw * scale, bh * scale)


def way_of(stem):
    """(name, way) of a wide/ file stem: way is h1, h2, v1, v2, a corner, or None."""
    if "_" not in stem:
        return stem, None
    name, way = stem.rsplit("_", 1)
    if way in ("h1", "h2", "v1", "v2") or (len(way) == 3 and way[:2] in ("ne", "nw", "se", "sw")):
        return name, way
    return stem, None


def long_table():
    """[(name, {way: (w, h)})] for every long object of wide/."""
    rows = {}
    for path in sorted((ART / "wide").glob("*.png")):
        name, way = way_of(path.stem)
        if way is None or way[0] not in "hv":
            continue  # the bare copy of h1, or a corner
        shares = measure_long(path, f"wide/{path.name}")
        if shares is None:
            continue
        rows.setdefault(name, {})[way] = shares
    return sorted(rows.items())


def verdict(name, ways):
    deep = max([ways[w][1] for w in ("h1", "h2") if w in ways] or [0])
    wide = max([ways[w][0] for w in ("v1", "v2") if w in ways] or [0])
    if deep <= WIDE_BOUND and wide <= WIDE_BOUND:
        return "slim"
    what = []
    if wide > WIDE_BOUND:
        what.append(f"standing {wide:.2f} wide")
    if deep > WIDE_BOUND:
        what.append(f"lying {deep:.2f} deep")
    kind = ("sat at: narrower" if name in SAT_AT
            else f"sat at, left: {LEFT[name]}" if name in LEFT
            else "on a wall or a cupboard" if name in ON_WALL
            else "fills by nature")
    return "wide (" + ", ".join(what) + "); " + kind


def fmt(pair):
    return "-" if pair is None else f"{pair[0]:.2f} / {pair[1]:.2f}"


def report(out):
    lines = [f"# The drawings' share of their squares ({date.today().isoformat()})", "",
             "`py -3 tool/measure_widths.py`. Shares as the player sees them (the view's fit, "
             "lib/widgets/case_grid.dart): lying, the width over its squares together and "
             "the depth of one square; standing, the width of one square and the height over "
             f"its squares. Wide: a standing drawing over {WIDE_BOUND} of its square's width "
             f"or a lying one over {WIDE_BOUND} deep (docs/Art.md 12.61).", "",
             "## Long objects (assets/art/wide/)", "",
             "| name | lying w/h share (h1; h2) | standing w/h share (v1; v2) | verdict |",
             "|---|---|---|---|"]
    rows = long_table()
    narrower, left, by_nature, on_wall = [], [], [], []
    for name, ways in rows:
        v = verdict(name, ways)
        lying = "; ".join(fmt(ways.get(w)) for w in ("h1", "h2"))
        standing = "; ".join(fmt(ways.get(w)) for w in ("v1", "v2"))
        lines.append(f"| {name} | {lying} | {standing} | {v} |")
        if v.endswith("narrower"):
            narrower.append(name)
        elif "sat at, left" in v:
            left.append(name)
        elif v.endswith("cupboard"):
            on_wall.append(name)
        elif v.startswith("wide"):
            by_nature.append(name)
    lines += ["", f"Wide and sat at, asked narrower ({len(narrower)}): " + ", ".join(narrower) + ".",
              f"Wide and sat at, left for the owner ({len(left)}): " + ", ".join(left) + ".",
              f"Wide, on a wall or a cupboard ({len(on_wall)}): " + ", ".join(on_wall) + ".",
              f"Wide by nature ({len(by_nature)}): " + ", ".join(by_nature) + ".", "",
              "## One-square objects (assets/art/objects/)", "",
              "Each blocks its square whatever its width; the shares only.", "",
              "| name | w / h share |", "|---|---|"]
    ones = []
    for path in sorted((ART / "objects").glob("*.png")):
        shares = measure_one(path)
        if shares is not None:
            ones.append((path.stem, shares))
            lines.append(f"| {path.stem} | {fmt(shares)} |")
    full = [n for n, s in ones if s[0] > 0.85 and s[1] > 0.85]
    lines += ["", f"{len(ones)} one-square drawings; {len(full)} fill over 0.85 of the square "
              "both ways: " + ", ".join(full) + "."]
    text = "\n".join(lines) + "\n"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(text, encoding="utf-8")
    print(text)
    print(f"wrote {out}")
    return narrower


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--out", default=str(ROOT / "output" / f"widths_measure_{date.today().isoformat()}.md"))
    a = ap.parse_args(argv)
    report(Path(a.out))


if __name__ == "__main__":
    sys.exit(main())
