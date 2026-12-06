"""One pixel size across the game's art (owner, 2026-12-04, problem 65).

The drawings came from the owner's sheets at many pixel sizes: on a phone
the first-class facing seats (`wide/seat_pair_table*`) show pixels about
twice as large as the stove, the racks or the bunk beside them. This tool
measures every drawing and redraws it on one grid of art pixels: the
coarse pixel of the facing seats, one thirty-fourth of a square on the
grid (`GRID` below). Faces are kept finer (owner: "All but faces finer"):
one sixty-fourth of a square (`FACE`).

A drawing keeps its file size in pixels (128 per square, the UI's sizes):
the code draws each one whole into a rectangle, and the panels' nine-slice
insets (`ui/panels.json`) are counted in its pixels. Only its content is
redrawn: shrunk to its target grid and blown up again without smoothing.

The model is pushy's `tool/prepare_sprites.py` (`pixelate`): a shrink on
premultiplied RGBA (no dark fringes from transparent pixels), then a hard
alpha threshold. Lanczos rather than pushy's box average: chosen by looking
at the stove, the luggage rack and the necklace (2026-12-04), it keeps
small bright details (a kettle, a bead) that a box average greys out. Added here: each averaged colour is snapped
to the drawing's own palette (no muddy in-between colours); a block that
is half the drawing's dark ink or more stays dark (the shelves of a rack);
and the silhouette gets one art pixel of the drawing's outline colour, as
the facing seats have, since the source's thin outline is lost in the
shrink (only on the grid's drawings: faces keep theirs at their finer grid,
and the edge of a screen drawing may be a seam where it is repeated).

    python tool/pixel_pass.py measure [--src assets/art] [--csv out.csv]
    python tool/pixel_pass.py run --src assets/art --dst output/pixel_try/art
    python tool/pixel_pass.py check [--src assets/art]

`measure` estimates each drawing's pixel size now (in source pixels, and
as art pixels per square on screen); `run` writes the redrawn copy (every
file, the JSON files copied as they are); `check` reports each drawing
that is not made of flat blocks on its grid. Run `run` once on the
originals: a second pass on its own output draws a second outline.
"""

import argparse
import csv
import math
import shutil
import sys
from pathlib import Path

import numpy as np
from PIL import Image

import hand_fixed  # the owner's hand fixes, never written over (2026-12-05)

ROOT = Path(__file__).resolve().parent.parent

# Art pixels per square of the grid: the facing seats' pixel (measured
# 2026-12-04: a block of 4 source pixels in the upright drawing,
# `wide/seat_pair_table_v1`, drawn at 0.95 of a square per 128 pixels:
# 34 to a square on screen; the coarsest drawings measured, the lane rope
# and the bunk berth, are the same).
GRID = 34
# Faces: twice as fine (owner, 2026-12-04: "All but faces finer", 1.5-2x).
FACE = 64
# The size of an art pixel on the screens' own drawings, in logical
# pixels: the grid's on a square of 40 (the brief's typical phone square).
UI_PIXEL = 40 / GRID

# Where a drawing is drawn, as the share of a square that 128 of its
# pixels cover (lib/widgets/case_grid.dart, piece.dart, 2026-12-04):
OBJECT = 0.88        # rect.deflate(cell * 0.06)
BAR = 0.66           # a door or a window: cell * 0.66
FLOOR = 1.0          # one tile per square (denseFloors is empty)
HEAD = 0.9           # headShare: a drawn piece is 90% of the square
THING = 0.9 * 0.92   # a thing to find: 92% of the piece's tile
FIGURE = HEAD / 0.6  # a head cut from a whole figure: 0.6 of its box


def wide_shares(w, h):
    """(across, down) share of a square per 128 pixels of a wide drawing."""
    sx, sy = w / 128, h / 128
    if sx == sy:               # a corner object: cell * 1.94 over two
        return 0.97, 0.97
    if sx > sy:                # lying across n squares: (n - 0.1) by 0.95
        return (sx - 0.1) / sx, 0.95
    return 0.95, (sy - 0.1) / sy


def ui_scale(name, w, h):
    """Logical pixels per source pixel of a screen drawing, or None."""
    if "/" in name:
        return 1 / 4           # an ornament of the bar: barOrnamentScale
    if name.startswith(("icon_", "mark_")):
        return 28 / 128        # UiIcon at 20-32, mostly 24-28
    if name.startswith("panel_") or name == "paper":
        return 1 / 3           # UiArt.panelScale, paperScale
    if name == "top_detective_mark":
        return None            # sized by its ink: see target()
    if name.startswith("top_"):
        return 32 / 104        # the band of 32 over top_detective's 104
    if name.startswith("stamp_"):
        return 0.5             # 256 x 128 drawn 128 x 64
    if name.startswith("burst_"):
        return 64 * 1.8 / 128
    if name == "ribbon":
        return 38 / 128
    return None


def target(rel, w, h):
    """The native grid (tw, th) of the drawing at [rel] ('objects/stove.png')
    and its group, or None for a drawing left alone."""
    folder, name = rel.split("/")[0], Path(rel).stem
    if folder == "ui" and name == "magnifier":
        # 256 for two squares: an object's grid.
        return round(w / 128 * GRID), round(h / 128 * GRID), "ui-glass"
    if rel == "ui/top_detective_mark.png":
        # Its ink stands 1.5 bands of 32 tall (markRect, ModeLook.markHeight).
        return _by_ink(rel, w, h, 1.5 * 32)
    if folder == "ui":
        if rel.startswith("ui/ornaments/"):
            name = "ornaments/" + name
            if name.endswith("/paper"):
                name = "paper"
        s = ui_scale(name, w, h)
        if s is None:
            return None
        n = s / UI_PIXEL
        return max(1, round(w * n)), max(1, round(h * n)), "ui"
    share = {
        "floors": (FLOOR, FLOOR, GRID, "floor"),
        "things": (THING, THING, GRID, "thing"),
        "people_heads": (HEAD, HEAD, FACE, "face"),
        "cats_heads": (HEAD, HEAD, FACE, "face"),
        "christmas_heads": (HEAD, HEAD, FACE, "face"),
        "overlays": (HEAD, HEAD, FACE, "face"),
        "people": (FIGURE, FIGURE, FACE, "figure"),
        "cats": (FIGURE, FIGURE, FACE, "figure"),
    }.get(folder)
    if folder == "christmas":
        share = (THING, THING, GRID, "thing") if name.startswith("lost_") \
            else (HEAD, HEAD, FACE, "face")
    if folder == "objects":
        bar = name.split("_")[0] in ("door", "window")
        share = (BAR, BAR, GRID, "bar") if bar else (OBJECT, OBJECT, GRID, "object")
    if folder == "wide":
        ax, ay = wide_shares(w, h)
        share = (ax, ay, GRID, "wide")
    if share is None:
        return None
    ax, ay, per, group = share
    return max(1, round(w / 128 * ax * per)), max(1, round(h / 128 * ay * per)), group


_ART = ROOT / "assets" / "art"


def _by_ink(rel, w, h, logical_height, src=None):
    """The grid of a screen drawing whose opaque part is drawn
    [logical_height] tall."""
    im = Image.open((src or _ART) / rel)
    box = im.getchannel("A").getbbox() if im.mode == "RGBA" else None
    ink = (box[3] - box[1]) if box else h
    n = logical_height / ink / UI_PIXEL
    return max(1, round(w * n)), max(1, round(h * n)), "ui"


# --------------------------------------------------------------------------
# Measure


def _edge_profile(a, axis):
    if axis == 1:
        a = a.transpose(1, 0, 2)
    rgb = a[:, :, :3] * (a[:, :, 3:4] > 128)
    return np.abs(np.diff(rgb, axis=1)).sum(2).sum(0).astype(np.float64)


def block_size(im):
    """The drawing's pixel, in source pixels, and how sure (0..1): the
    period of the strength of its colour edges across and down. A drawing
    cut from a sheet keeps its sheet's pixel grid, so its edges fall on
    multiples of one period; detail that repeats (shelves, planks) can win
    instead, which is why the sureness is given."""
    a = np.asarray(im.convert("RGBA"), dtype=np.int32)
    periods = np.arange(1.5, 6.01, 0.05)
    total = np.zeros(len(periods))
    for axis in (0, 1):
        p = _edge_profile(a, axis)
        p = p - p.mean()
        idx = np.arange(len(p))
        norm = math.sqrt((p ** 2).sum() * len(p)) + 1e-9
        total += np.array([abs((p * np.exp(-2j * np.pi * idx / t)).sum()) / norm for t in periods])
    i = int(np.argmax(total))
    return float(periods[i]), float(total[i] / 2)


def screen_pixels(rel, w, h, block):
    """Art pixels per square on screen now (grid drawings), or the logical
    size of one art pixel (screen drawings)."""
    t = target(rel, w, h)
    if t is None:
        return None
    tw, _, group = t
    if group == "ui":
        name = Path(rel).stem
        if name == "top_detective_mark":
            return block * (tw / w) * UI_PIXEL / 1  # its art pixel now
        if rel.startswith("ui/ornaments/") and name != "paper":
            name = "ornaments/" + name
        return block * ui_scale(name, w, h)           # logical pixels per art pixel
    # Native pixels per square of the target, times its grid's ratio.
    per = GRID if group not in ("face", "figure") else FACE
    covered = tw / per             # squares the drawing spans across
    return (w / block) / covered


# --------------------------------------------------------------------------
# Pixelate


def _palette(rgba, opaque, colours=48):
    px = rgba[opaque][:, :3]
    if len(px) == 0:
        return np.zeros((1, 3))
    im = Image.fromarray(px.reshape(1, -1, 3).astype(np.uint8), "RGB")
    q = im.quantize(colours, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    pal = np.array(q.getpalette()[: 3 * colours], dtype=np.float64).reshape(-1, 3)
    used = np.unique(np.asarray(q))
    return pal[used]


def pixelate(im, tw, th, alpha_threshold=128, snap=True, dark_share=0.5, outline=True, resample=Image.LANCZOS):
    """[im] redrawn on a grid of tw x th art pixels, at its own size."""
    im = im.convert("RGBA")
    w, h = im.size
    src = np.asarray(im, dtype=np.float64)
    opaque_src = src[:, :, 3] >= alpha_threshold
    small = np.asarray(
        im.convert("RGBa").resize((tw, th), resample).convert("RGBA"), dtype=np.float64
    ).copy()
    if dark_share:
        # The outline: the darkest opaque pixels. A block that is a good
        # part outline takes the outline's colour, not a brown average.
        lum = src[:, :, :3] @ np.array([0.3, 0.59, 0.11])
        if opaque_src.sum() > 20:
            cut = min(60.0, np.percentile(lum[opaque_src], 10) + 10)
            dark = (lum <= cut) & opaque_src
            share = np.asarray(
                Image.fromarray((dark * 255).astype(np.uint8), "L").resize((tw, th), Image.BOX),
                dtype=np.float64) / 255
            darkest = np.zeros((th, tw, 3))
            dsum = np.asarray(Image.fromarray(np.where(dark[:, :, None], src[:, :, :3], 0).astype(np.uint8), "RGB")
                              .resize((tw, th), Image.BOX), dtype=np.float64)
            with np.errstate(invalid="ignore", divide="ignore"):
                darkest = np.where(share[:, :, None] > 0, dsum / share[:, :, None], 0)
            take = share >= dark_share
            small[take, :3] = darkest[take]
            small[take, 3] = 255
    opaque = small[:, :, 3] >= alpha_threshold
    if snap:
        pal = _palette(src, opaque_src)
        flat = small[:, :, :3].reshape(-1, 3)
        d = ((flat[:, None, :] - pal[None, :, :]) ** 2).sum(2)
        small[:, :, :3] = pal[d.argmin(1)].reshape(th, tw, 3)
    if outline:
        ink = _outline_colour(src, opaque_src)
        if ink is not None:
            # One art pixel of outline round the silhouette, inside it, as
            # the facing seats have: the source's thin outline is less
            # than an art pixel and is lost in the average.
            # Only where the drawing is thicker than the outline: a part
            # one or two art pixels thin (a pole, a spoke, a rib) keeps
            # its colour instead of turning all outline.
            pad = np.pad(opaque, 1, constant_values=False)
            inner = opaque & pad[:-2, 1:-1] & pad[2:, 1:-1] & pad[1:-1, :-2] & pad[1:-1, 2:]
            edge = opaque & ~inner
            near = np.pad(inner, 1, constant_values=False)
            touches = np.zeros_like(inner)
            for dy in (0, 1, 2):
                for dx in (0, 1, 2):
                    touches |= near[dy:dy + th, dx:dx + tw]
            small[edge & touches, :3] = ink
    small[:, :, 3] = np.where(opaque, 255, 0)
    small[~opaque, :3] = 0
    out = Image.fromarray(small.astype(np.uint8), "RGBA")
    return out.resize((w, h), Image.NEAREST)


def _outline_colour(src, opaque):
    """The colour of the drawing's outline, or None when it has none: the
    median of its opaque pixels that touch a transparent one, when dark."""
    if opaque.all() or opaque.sum() < 20:
        return None
    pad = np.pad(opaque, 1, constant_values=False)
    edge = opaque & ~(pad[:-2, 1:-1] & pad[2:, 1:-1] & pad[1:-1, :-2] & pad[1:-1, 2:])
    colour = np.median(src[edge][:, :3], axis=0)
    if colour @ np.array([0.3, 0.59, 0.11]) > 90:
        return None
    return colour


def process(path, rel, snap=True):
    im = Image.open(path)
    mode = im.mode
    t = target(rel, *im.size)
    if t is None:
        return None, None
    tw, th, group = t
    # Only the drawings on the grid get an outline: faces keep theirs at
    # their finer grid, and a screen drawing's edge may be a seam where it
    # is repeated (the cats' roof tiles, 2026-12-04).
    out = pixelate(im, tw, th, snap=snap, outline=group in ("object", "wide", "thing", "bar"))
    if mode == "RGB":
        out = out.convert("RGB")
    return out, (tw, th, group)


# --------------------------------------------------------------------------
# Commands


def files(src):
    return sorted(p for p in src.rglob("*") if p.is_file())


def cmd_measure(args):
    rows = []
    for p in files(args.src):
        if p.suffix != ".png":
            continue
        rel = p.relative_to(args.src).as_posix()
        im = Image.open(p)
        t = target(rel, *im.size)
        block, sure = block_size(im)
        sp = screen_pixels(rel, *im.size, block)
        rows.append((rel, im.size[0], im.size[1], t[2] if t else "-", round(block, 2),
                     round(sure, 2), None if sp is None else round(sp, 1),
                     "" if t is None else f"{t[0]}x{t[1]}"))
    if args.csv:
        with open(args.csv, "w", newline="") as f:
            wr = csv.writer(f)
            wr.writerow(["file", "w", "h", "group", "block_src_px", "sure", "art_px_per_square_or_logical_px", "target_grid"])
            wr.writerows(rows)
    groups = {}
    for r in rows:
        groups.setdefault(r[3], []).append(r)
    print(f"{'group':10} {'n':>4} {'block (src px) median':>22} {'screen median':>14} {'coarsest file':40}")
    for g, rs in sorted(groups.items()):
        sure = [r for r in rs if r[5] >= 0.25] or rs
        bl = np.median([r[4] for r in sure])
        sc = [r[6] for r in sure if r[6] is not None]
        coarse = max(sure, key=lambda r: r[4])
        print(f"{g:10} {len(rs):>4} {bl:>22.2f} {np.median(sc) if sc else float('nan'):>14.1f} "
              f"{coarse[0]} ({coarse[4]}, sure {coarse[5]})")


def cmd_run(args):
    n = 0
    for p in files(args.src):
        rel = p.relative_to(args.src).as_posix()
        dst = args.dst / rel
        if hand_fixed.skip_note(dst):  # problem 96, 2026-12-05
            continue
        dst.parent.mkdir(parents=True, exist_ok=True)
        if p.suffix == ".png":
            out, t = process(p, rel, snap=not args.no_snap)
            if out is not None:
                out.save(dst, optimize=True)
                n += 1
                continue
        shutil.copy2(p, dst)
    print(f"{n} drawings redrawn into {args.dst}")


def on_grid(im, tw, th):
    """True when [im] is made of tw x th flat blocks: sampled at the middle
    of each block and blown up again, it is itself. (Redrawing it is not
    the test: a second pass would draw a second outline inside the first.)"""
    a = im.convert("RGBA")
    back = a.resize((tw, th), Image.NEAREST).resize(a.size, Image.NEAREST)
    return np.array_equal(np.asarray(a), np.asarray(back))


def cmd_check(args):
    bad = []
    for p in files(args.src):
        if p.suffix != ".png":
            continue
        rel = p.relative_to(args.src).as_posix()
        im = Image.open(p)
        t = target(rel, *im.size)
        if t is not None and not on_grid(im, t[0], t[1]):
            bad.append(rel)
    for rel in bad:
        print(f"off its grid: {rel}")
    print(f"{len(bad)} drawings off their grid")
    return 1 if bad else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    m = sub.add_parser("measure")
    m.add_argument("--src", type=Path, default=ROOT / "assets" / "art")
    m.add_argument("--csv", type=Path)
    r = sub.add_parser("run")
    r.add_argument("--src", type=Path, default=ROOT / "assets" / "art")
    r.add_argument("--dst", type=Path, required=True)
    r.add_argument("--no-snap", action="store_true")
    c = sub.add_parser("check")
    c.add_argument("--src", type=Path, default=ROOT / "assets" / "art")
    args = ap.parse_args()
    return {"measure": cmd_measure, "run": cmd_run, "check": cmd_check}[args.cmd](args) or 0


if __name__ == "__main__":
    sys.exit(main())
