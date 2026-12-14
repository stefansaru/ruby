"""Stretches every straight two- and three-square drawing over its squares.

  py -3 tool/pixellab/fill_footprints.py [--dry-run] [--sheet DIR] [--only NAME...]

The owner, 2026-12-14 00:22 (input/kitchen_L_offset.png): "every object's
drawing must visibly cover exactly the squares it blocks" (no free-looking
floor on a blocked square); 01:17 (input/snowbank_small.png): the lying snow
bank "should be bigger, I get the impression characters can be there".

For each drawing of `assets/art/wide/` on the grid of 64 a square (sizes.json
"per_square": 64) that lies across two or three squares (`_h`) or stands down
two or three (`_v`), the opaque content is measured against its footprint
(the canvas less its rise). Where it falls short, the content is stretched
(nearest neighbour, so the pixels stay the palette's) until:

- lying: its ends reach to END art pixels of the canvas's ends, and its top to
  TOP art pixels below the footprint's top (a drawing that rises above its
  squares already covers their top); its foot stays where it was;
- standing: its top end reaches to END pixels of the canvas's top, its foot
  stays; a floating drawing (its foot off the canvas's bottom) reaches END
  pixels from both ends;
- each axis by at most MAX_STRETCH (a drawing that would need more is listed
  as still short: a redraw or another variant, decided by eye).

Only an axis that is short by more than TOLERANCE is touched, so a drawing
that already covers its squares stays byte for byte. A drawing's frames
(`_f1`...) move with it: the box is the union of the still and its frames.
The width of a standing drawing is left as drawn (one column, L9).

`test/widgets/footprint_art_test.dart` holds the same tolerances. Kinds left
out, with their reasons, are in KEEP. Deterministic.
"""

import json
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ART = Path("assets/art")
END = 3  # art pixels left free at a drawing's ends
TOP = 2  # art pixels left free under the footprint's top
TOLERANCE = 6  # what may stay free before a drawing is stretched
MAX_STRETCH = 1.6
# Kinds stretched further: shapeless heaps read the same at any height
# (the snow bank, owner 2026-12-14 01:17).
STRETCH_MORE = {
    "snow_bank": 2.2,
    "haystack": 2.0,
    "log_pile": 1.8,
    # Its slats only grow longer (the standing v2 redrawn in round r11).
    "park_bench": 2.0,
    "tractor": 1.7,
}
# Thin by nature: a lying one is stretched along only; its depth is the
# thing's own (a board, a rope with floats), and stretched it would read as
# another thing (the surfboard drew as a fat oval at 1.6, 2026-12-14).
THIN = {
    "park_bench": "a slim seat, centred (R26-8)",
    "surfboard": "a board lying flat: thin by nature, reaches its ends",
    "lane_rope": "a rope with floats on the water: thin, spans its squares",
}
OPAQUE = 128
# Left as drawn, with the reason.
KEEP = {
    # raft_art_test: the four log rafts, byte for byte (owner, input/6.jpeg).
    "raft": "protected, raft_art_test",
    # Laid against its window's wall by its own rule (APP-UX-016).
    "window_seat": "laid on its wall",
}


def kind_of(name, kinds):
    """The kind of [name] among [kinds] (a style's drawing, `_station_h1`,
    is its kind's)."""
    stem = re.sub(r"_(h|v)\d(_blank)?$", "", name)
    for k in sorted(kinds, key=len, reverse=True):
        if stem == k or stem.startswith(k + "_"):
            return k
    return stem


def straight(sizes):
    """Each straight drawing on the grid of 64: name -> (across, down)."""
    out = {}
    for key, e in sizes.items():
        if not key.startswith("wide/") or re.search(r"_f\d+\.png$", key):
            continue
        if e.get("per_square") != 64:
            continue
        sq = tuple(e["squares"])
        if sorted(sq) not in ([1, 2], [1, 3]):
            continue
        out[key[len("wide/"):-len(".png")]] = sq
    return out


def frames_of(name):
    return sorted(
        (ART / "wide").glob(f"{name}_f*.png"),
        key=lambda p: int(re.search(r"_f(\d+)$", p.stem).group(1)),
    )


def box_of(images, threshold):
    box = None
    for im in images:
        b = im.getchannel("A").point(lambda v: 255 if v >= threshold else 0).getbbox()
        if b is None:
            continue
        box = b if box is None else (
            min(box[0], b[0]), min(box[1], b[1]), max(box[2], b[2]), max(box[3], b[3]))
    return box


def plan(im, frames, across, down, kind):
    """The target box of the content, or None when it covers its squares."""
    w, h = im.size
    rise = h - 64 * down
    box = box_of([im] + frames, 1)
    seen = box_of([im] + frames, OPAQUE)
    if box is None or seen is None:
        return None, None
    l, t, r, b = box
    ol, ot, or_, ob = seen
    cap = STRETCH_MORE.get(kind, MAX_STRETCH)
    nl, nt, nr, nb = l, t, r, b
    short = []
    if across > 1:  # lying
        if ol > TOLERANCE or w - or_ > TOLERANCE:
            want = w - 2 * END
            got = min(want, round((r - l) * cap))
            nl = (w - got) // 2
            nr = nl + got
            if got < want and (w - got) // 2 > TOLERANCE:
                short.append(f"ends {(w - got) // 2}")
        if ot - rise > TOLERANCE and kind not in THIN:
            want = b - (rise + TOP)
            got = min(want, round((b - t) * cap))
            nt = b - got
            if nt - rise > TOLERANCE:
                short.append(f"top {nt - rise}")
    else:  # standing
        floating = h - ob > TOLERANCE
        if ot > TOLERANCE or floating:
            if floating:
                want = h - 2 * END
                got = min(want, round((b - t) * cap))
                nt = (h - got) // 2
                nb = nt + got
            else:
                want = b - END
                got = min(want, round((b - t) * cap))
                nt = b - got
            if nt > TOLERANCE:
                short.append(f"top {nt}")
    if (nl, nt, nr, nb) == (l, t, r, b):
        return None, short
    return ((l, t, r, b), (nl, nt, nr, nb)), short


def apply(im, src, dst):
    crop = im.crop(src)
    out = Image.new("RGBA", im.size, (0, 0, 0, 0))
    out.paste(crop.resize((dst[2] - dst[0], dst[3] - dst[1]), Image.NEAREST), dst[:2])
    return out


def floor_under(w, h, rise, across, down, scale):
    """A light checker floor with the footprint's squares outlined."""
    pad = 64
    im = Image.new("RGBA", ((w) * scale, (h + pad) * scale), (205, 198, 182, 255))
    d = ImageDraw.Draw(im)
    top = (pad + rise) * scale
    for i in range(across):
        for j in range(down):
            x0 = i * 64 * scale
            y0 = top + j * 64 * scale
            c = (226, 219, 200, 255) if (i + j) % 2 == 0 else (214, 206, 186, 255)
            d.rectangle([x0, y0, x0 + 64 * scale - 1, y0 + 64 * scale - 1], fill=c)
    d.rectangle([0, top, w * scale - 1, top + 64 * down * scale - 1], outline=(200, 30, 30, 255),
                width=2)
    return im, pad


def tile(im, across, down, scale=2):
    w, h = im.size
    rise = h - 64 * down
    bg, pad = floor_under(w, h, rise, across, down, scale)
    big = im.resize((w * scale, h * scale), Image.NEAREST)
    bg.alpha_composite(big, (0, pad * scale))
    return bg


def sheet(pairs, path, title):
    """pairs: (name, before, after, across, down). Two tiles a row each."""
    tiles = []
    for name, before, after, across, down in pairs:
        a = tile(before, across, down)
        b = tile(after, across, down)
        cw = a.width + b.width + 30
        ch = max(a.height, b.height) + 18
        t = Image.new("RGBA", (cw, ch), (255, 255, 255, 255))
        t.alpha_composite(a, (0, 18))
        t.alpha_composite(b, (a.width + 30, 18))
        ImageDraw.Draw(t).text((2, 2), name, fill=(0, 0, 0, 255))
        tiles.append(t)
    if not tiles:
        return
    cols = 4
    colw = max(t.width for t in tiles) + 16
    rows = []
    for i in range(0, len(tiles), cols):
        rows.append(tiles[i:i + cols])
    height = sum(max(t.height for t in r) + 12 for r in rows) + 24
    out = Image.new("RGB", (colw * cols, height), (255, 255, 255))
    ImageDraw.Draw(out).text((4, 4), title, fill=(0, 0, 0))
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
    only = None
    if "--only" in args:
        only = set(args[args.index("--only") + 1:])
    sizes = json.load(open(ART / "sizes.json"))["files"]
    changed, still_short, pairs = [], [], []
    for name, (across, down) in sorted(straight(sizes).items()):
        kind = kind_of(name, set(KEEP) | set(STRETCH_MORE) | set(THIN))
        if kind in KEEP or (only and name not in only and kind not in only):
            continue
        path = ART / "wide" / f"{name}.png"
        if not path.exists():
            continue
        im = Image.open(path).convert("RGBA")
        frame_paths = frames_of(name)
        frames = [Image.open(p).convert("RGBA") for p in frame_paths]
        move, short = plan(im, frames, across, down, kind)
        if short:
            still_short.append(f"{name}: {', '.join(short)}")
        if move is None:
            continue
        src, dst = move
        after = apply(im, src, dst)
        changed.append(f"{name}: {src} -> {dst}")
        pairs.append((name, im, after, across, down))
        if not dry:
            after.save(path)
            for p, f in zip(frame_paths, frames):
                apply(f, src, dst).save(p)
    if sheet_dir:
        for i in range(0, len(pairs), 24):
            sheet(pairs[i:i + 24], sheet_dir / f"footprints_{i // 24 + 1:02d}.png",
                  "before (left) and after (right), footprint outlined in red, the square above"
                  " for the rise")
    print(f"{len(changed)} stretched{' (dry run)' if dry else ''}")
    for c in changed:
        print("  " + c)
    print(f"{len(still_short)} still short (by eye: a redraw or another variant)")
    for s in still_short:
        print("  " + s)


if __name__ == "__main__":
    main()
