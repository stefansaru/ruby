"""Measure the tile pitch of every floor in assets/art/floors/ and say which
are coarse (owner, 2026-12-10, night, TODO 333: "The baggage car/engine car
floors have too big squares. Those kind of tiles should be finer like in the
restaurant for instance."; docs/Art.md 12.60).

Each floor is one 80 x 80 square that repeats edge to edge. For each file the
script estimates how many times the pattern repeats across a square (along a
row) and down it (along a column), in two ways, and prints both:

- autocorrelation: the mean luminance of each column (each row) is a profile
  of 80 values; the profile is compared with itself shifted round by 2 to 40
  pixels, and the smallest shift that is a local peak of the match with at
  least 0.4 of the profile's own match is the pitch; repeats = 80 / pitch;
- seams: the columns (rows) whose mean luminance lies at least one standard
  deviation under the profile's mean are the dark joints between tiles or
  plates; dark lines within 6 pixels of each other are one seam (a joint
  drawn with its shadow and its highlight, a rivet beside a seam); the count
  of seams is the count of tiles across (down).

The repeat count taken for the verdict is the larger of the two on each axis:
a half-square symmetry gives a false low peak more often than noise gives a
false seam once the seams are clustered.

A floor is "coarse" when it is a tiled or planked material (tiles, plates,
flags, slabs, boards: TILED below) and the smaller of its two repeat counts is
3 or less; "fine" when it is such a material with more repeats; "textureless"
when the material has no pitch to measure (grass, snow, water, sand, soil,
carpet, loose straw, bare rock, a path).

The areas that use each floor come from lib/data/floors.dart (floorOfArea and
placeFloorOfArea), lib/data/christmas.dart (christmasFloorOfArea),
lib/data/cats.dart (catFloorOfArea) and lib/data/more_settings.dart
(moreFloorOfArea), read as text.

    py -3 tool/measure_floors.py                      all floors, the table
                                                      to output/floors_measure_<date>.md
    py -3 tool/measure_floors.py --out some/file.md   the table there
    py -3 tool/measure_floors.py a.png b.png          those files only, printed

Needs Pillow and numpy. No Flutter, no Dart: the view never reads this.
"""

import argparse
import re
import sys
from datetime import date
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
FLOORS_DIR = ROOT / "assets" / "art" / "floors"

# The materials with a pitch: tiles, plates, flags, slabs, boards.
TILED = {"tile", "metal", "stone", "concrete", "cobble", "deck", "wood", "roof_tiles"}

# Where the area -> floor maps live, by map name.
MAPS = [
    ("floorOfArea", ROOT / "lib" / "data" / "floors.dart"),
    ("placeFloorOfArea", ROOT / "lib" / "data" / "floors.dart"),
    ("christmasFloorOfArea", ROOT / "lib" / "data" / "christmas.dart"),
    ("catFloorOfArea", ROOT / "lib" / "data" / "cats.dart"),
    ("moreFloorOfArea", ROOT / "lib" / "data" / "more_settings.dart"),
]

MIN_SHIFT, MAX_SHIFT = 2, 40
PEAK = 0.4         # a pitch peak is at least this much of the profile's own match
SEAM_GAP = 6       # dark lines this close are one seam


def luminance(path):
    im = Image.open(path).convert("RGB")
    a = np.asarray(im).astype(float)
    return 0.299 * a[:, :, 0] + 0.587 * a[:, :, 1] + 0.114 * a[:, :, 2]


def pitch_by_autocorrelation(profile):
    """The smallest circular shift at a local peak of the autocorrelation of
    at least PEAK, over shifts MIN_SHIFT..MAX_SHIFT; None when there is none
    or the profile is flat."""
    p = profile - profile.mean()
    if p.std() < 0.5:
        return None
    n = len(p)
    top = min(MAX_SHIFT, n // 2)
    r = [float(np.dot(p, np.roll(p, s)) / np.dot(p, p)) for s in range(0, top + 2)]
    for s in range(MIN_SHIFT, top + 1):
        if r[s] >= PEAK and r[s] >= r[s - 1] and r[s] >= r[s + 1]:
            return s
    return None


def seams(profile):
    """How many dark seam lines the profile holds: dark lines within SEAM_GAP
    of each other (round the wrap too) are one seam."""
    dark = profile <= profile.mean() - profile.std()
    idx = [int(i) for i in np.flatnonzero(dark)]
    if not idx or len(idx) == len(profile):
        return 0
    n = len(profile)
    groups = 1
    for a, b in zip(idx, idx[1:]):
        if b - a > SEAM_GAP:
            groups += 1
    if groups > 1 and (idx[0] + n - idx[-1]) <= SEAM_GAP:
        groups -= 1
    return groups


def measure(path):
    """-> dict with across/down by both methods and the repeats chosen."""
    lum = luminance(path)
    cols = lum.mean(axis=0)
    rows = lum.mean(axis=1)
    w, h = lum.shape[1], lum.shape[0]
    pa, pd = pitch_by_autocorrelation(cols), pitch_by_autocorrelation(rows)
    sa, sd = seams(cols), seams(rows)
    return {
        "size": f"{w} x {h}",
        "ac_across": round(w / pa, 1) if pa else None,
        "ac_down": round(h / pd, 1) if pd else None,
        "seam_across": sa,
        "seam_down": sd,
    }


def repeats(m):
    """The repeat count per axis: the larger of the two measures."""
    return [max(round(m["ac_across"] or 0), m["seam_across"]),
            max(round(m["ac_down"] or 0), m["seam_down"])]


def verdict(name, m):
    if name not in TILED:
        return "textureless"
    r = [x for x in repeats(m) if x]
    if r and min(r) <= 3:
        return "coarse"
    return "fine"


def read_areas():
    """floor -> sorted list of areas (a place's own floor as "Area (place)")."""
    areas = {}
    for name, path in MAPS:
        text = path.read_text(encoding="utf-8")
        m = re.search(r"\b" + name + r"\s*=[^{]*\{(.*?)\n\s*\};", text, re.S)
        if not m:
            sys.exit(f"{path.name}: no map {name}")
        body = m.group(1)
        if name == "placeFloorOfArea":
            for place, inner in re.findall(r"'(\w+)':\s*<String, String>\{(.*?)\}", body, re.S):
                for area, floor in re.findall(r"'([^']+)':\s*'([^']+)'", inner):
                    areas.setdefault(floor, set()).add(f"{area} ({place})")
        else:
            for area, floor in re.findall(r"'([^']+)':\s*'([^']+)'", body):
                areas.setdefault(floor, set()).add(area)
    return {k: sorted(v) for k, v in areas.items()}


def fmt(x):
    return "-" if x is None else str(x)


def table(files, areas):
    lines = ["| file | areas using it | repeats across (autocorr / seams) | "
             "repeats down (autocorr / seams) | verdict |",
             "|---|---|---|---|---|"]
    rows = []
    for f in files:
        name = f.stem
        m = measure(f)
        v = verdict(name, m)
        rows.append((name, v, m))
        used = ", ".join(areas.get(name, [])) or "(no area)"
        lines.append(f"| {name}.png | {used} | {fmt(m['ac_across'])} / {m['seam_across']} | "
                     f"{fmt(m['ac_down'])} / {m['seam_down']} | {v} |")
    return "\n".join(lines), rows


def main(argv=None):
    a = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    a.add_argument("files", nargs="*", help="PNG files to measure (default: every floor)")
    a.add_argument("--out", help="where to write the Markdown table")
    args = a.parse_args(argv)
    files = [Path(f) for f in args.files] or sorted(FLOORS_DIR.glob("*.png"))
    areas = read_areas()
    text, rows = table(files, areas)
    print(text)
    coarse = [n for n, v, _ in rows if v == "coarse"]
    print(f"\ncoarse: {', '.join(coarse) or 'none'}")
    if args.out or not args.files:
        out = Path(args.out) if args.out else ROOT / "output" / f"floors_measure_{date.today()}.md"
        out.parent.mkdir(parents=True, exist_ok=True)
        head = (f"# The floors' tile pitch, measured {date.today()}\n\n"
                "By `py -3 tool/measure_floors.py` (docs/Art.md 12.60, TODO 333). Repeats per "
                "80 x 80 square by autocorrelation of the column (row) luminance profile and by "
                "counting dark seam lines; coarse = a tiled or planked material with 3 repeats "
                "or fewer.\n\n")
        out.write_text(head + text + f"\n\nCoarse: {', '.join(coarse) or 'none'}.\n",
                       encoding="utf-8")
        print(f"wrote {out}")


if __name__ == "__main__":
    main()
