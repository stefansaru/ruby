"""The automatic checker of PixelLab drawings (stage 5 of docs/ArtPipeline.md).

Owner, 2026-12-13: "write the art pipeline ... the checker (size, standing width,
transparency, leftover background, ground under objects, stray pixels)". It looks at
every PNG it is given (files or folders) and reports per image, as text and as JSON,
what a machine can see of the faults of docs/ArtSpecPixelLab.md 8b and the checks of
its section 9. It fixes nothing and never changes a file.

Hard checks (any one fails the image, and the run exits 1):
  unreadable    the file does not open as an image
  no_alpha      an object, head, look, find or top with no alpha channel (a floor
                tile is opaque by design and is exempt)
  canvas        the canvas is not the size its prompts.json entry (or its folder or
                name) asks for: 64, 128 or 192 for objects, 48 finds, 32 tops
  empty         nothing drawn (no pixel at alpha 128 or more)
  too_wide      a standing drawing (name has _standing, or its entry says so) whose
                drawn width is over one column: 64 + 4 art pixels (install_art.py's
                tolerance; owner 2026-12-12: "redraw the 45 standing objects narrow
                enough for one column")
  orientation   a standing drawing (canvas over one square) wider than tall by more
                than 10% (ArtSpecPixelLab 8b fault 4, check 5)
  background    background left behind: most of the canvas border opaque, or a
                flood fill of one near-uniform colour from the corners covering a
                large part of the canvas (the cutter missed it)
  floor_dark    a floor tile whose mean brightness (Rec. 601 luma) is 115 or less
                (APP-AST-004: a pawn must read on it)

Warnings (reported, not failing; the triage of stage 7 decides):
  edge          the drawing touches the top edge of the canvas (cut off?)
  orientation   a lying drawing taller than wide (a tall back may be meant)
  small         a lying drawing of two or three squares under 70% of its width
                (the bus and the coffee bar, 2026-12-12)
  halo          semi-transparent pixels round the drawing (glass kinds exempt)
  specks        small islands of pixels away from the main body
  holes         an enclosed transparent area over 5% of the drawing
                (ArtSpecPixelLab 8b fault 5, whose 3% flagged every handle; glass, nets, rails and frames exempt)
  ground        grass-, water- or sand-like colour under the object: a quarter of
                its bottom quarter or more, across most of its width, in colours its
                upper part does not use (fault 6)
  dark / light  the drawn pixels very dark (under 50: owner 2026-12-06, "as light as
                the rest", docs/Art.md 12.56; looks exempt) or very light overall
  palette       more distinct colours than a PixelLab drawing of max_colors 20
                usually has (resampled or blurred?)

Usage:
    py -3 tool/pixellab/check_art.py sprites/pixellab/raw [more files or folders]
        [--plan tool/pixellab/prompts.json] [--json out.json] [--sample 200]
        [--seed 1] [--only-flagged] [--quiet]

Pillow only. The thresholds below were calibrated on 200 drawings of
sprites/pixellab/raw on 2026-12-13 (docs/ArtPipeline.md, stage 5).
"""

from __future__ import annotations

import argparse
import colorsys
import json
import os
import random
import re
import sys
from collections import deque

try:
    from PIL import Image
except ImportError:  # pragma: no cover
    sys.stderr.write('check_art.py needs Pillow: py -3 -m pip install pillow\n')
    raise

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DEFAULT_PLAN = os.path.join(ROOT, 'tool', 'pixellab', 'prompts.json')

# ---- thresholds (calibrated 2026-12-13; see docs/ArtPipeline.md stage 5) ----
OPAQUE = 128                 # alpha at or over this counts as drawn
COLUMN = 64                  # art pixels a square
WIDTH_TOLERANCE = 4          # install_art.py: "more than 4 art pixels over"
ORIENT_SLACK = 1.10          # long side must win by more than 10% to be refused
LYING_FILL = 0.70            # a lying drawing of 2-3 squares fills at least this of its width
BORDER_FAIL = 0.50           # opaque fraction of the outer ring that fails
FLOOD_TOL = 10               # max channel difference in the background flood fill
FLOOD_FAIL = 0.12            # canvas fraction a corner flood may cover before failing
HALO_WARN = 0.03             # semi-transparent pixels / drawn pixels
SPECK_MAX = 12               # an island this small or smaller ...
SPECK_GAP = 2                # ... and this far (px) from the main body is a speck
HOLE_WARN = 0.05             # largest enclosed hole / drawn area (handles of 3-4% were all meant)
GROUND_ROWS = 3              # at least this many rows in the bottom band (a quarter of the drawing)
GROUND_FRAC = 0.25           # grass/water/sand pixels the object does not use above, of the band
GROUND_SPAN = 0.60           # ... spread across this much of the drawing's width
GROUND_EDGE = 0.30           # columns whose lowest two pixels are ground colour (not an outline)
DARK_WARN = 50               # mean luma of drawn pixels (owner 2026-12-06, docs/Art.md 12.56:
                             # "as light as the rest", no near-black). PixelLab's bold outline
                             # pulls the mean down: raw/ objects' median 87, 5th percentile 52
LIGHT_WARN = 215
PALETTE_WARN = 48            # distinct colours of drawn pixels
FLOOR_MIN_LUMA = 115         # APP-AST-004

# Kinds whose see-through parts are meant (ArtSpecPixelLab 4: glass at ~45%;
# 8b fault 5: glass, nets, rails, gaps).
SEE_THROUGH_WORDS = (
    'glass', 'window', 'skylight', 'greenhouse', 'aquarium', 'net', 'rail',
    'fence', 'gate', 'ladder', 'frame', 'rack', 'hoop', 'swing', 'arch',
    'trellis', 'wheel', 'cage', 'ring', 'bicycle', 'seesaw', 'ski_lift',
    'pastry_case', 'display', 'cabinet', 'teller', 'bridge', 'chair', 'stool',
    'bench', 'easel', 'loom', 'washing_line', 'clothes', 'barrier', 'goal',
    'lamp', 'lantern', 'tent', 'umbrella', 'tree', 'palm', 'bamboo', 'reeds',
    'bush', 'plant', 'spinning',
    # furniture on legs or open frames: the floor shows between the legs and
    # through open shelves (calibration 2026-12-13: every such hole was meant)
    'table', 'trolley', 'shelf', 'shelves', 'sledge', 'desk', 'stand', 'trestle',
    'cart', 'wagon', 'pallet', 'diving_board', 'bed', 'sofa', 'counter', 'tractor',
    'train', 'pram', 'stroller', 'scooter', 'sleigh', 'seat',
    # rings and loops by nature (finds)
    'collar', 'wreath', 'necklace', 'watch', 'key', 'skeleton', 'stall',
    'toboggan', 'bracelet', 'scissors', 'horseshoe', 'glasses',
)

# ... except the drawings whose holes were the cutter's faults (ArtSpecPixelLab 8b
# fault 5: a rug, a bus, a pool table's felt, a suitcase, a trunk)
NOT_SEE_THROUGH_WORDS = ('rug', 'bus', 'pool_table', 'suitcase', 'trunk')

VARIANT_RE = re.compile(r'(_blank)?_v\d+(_f\d+)?$')
FRAME_RE = re.compile(r'_f\d+$')


# ------------------------------------------------------------------ the plan
def load_plan(path):
    """prompts.json entries by id; {} when the file is missing or odd."""
    if not path or not os.path.exists(path):
        return {}
    try:
        with open(path, encoding='utf-8') as f:
            data = json.load(f)
    except (OSError, ValueError):
        return {}
    entries = data.get('entries', data) if isinstance(data, dict) else data
    out = {}
    if isinstance(entries, list):
        for e in entries:
            if isinstance(e, dict) and isinstance(e.get('id'), str):
                out[e['id']] = e
    return out


def entry_id(stem):
    """bar_counter_lying_v1 -> bar_counter_lying; sofa_blank_v2 -> sofa;
    carpet_v1_r6 -> carpet (replaced/ copies carry _r<n> or a date)."""
    s = re.sub(r'_r\d+$|_\d{4}-\d{2}-\d{2}[a-z]?$', '', stem)
    s = VARIANT_RE.sub('', s)
    return FRAME_RE.sub('', s)


# folders whose drawings are not board objects (sprites/pixellab/<folder>/)
FOLDER_GROUPS = {'tiles': 'floor', 'floors': 'floor', 'banners': 'banner', 'screens': 'screen',
                 'surroundings': 'screen', 'borders': 'wall', 'critters': 'critter'}


def classify(path, plan, size=None):
    """What the drawing is, from its folder, its entry and its name."""
    stem = os.path.splitext(os.path.basename(path))[0]
    eid = entry_id(stem)
    parts = [p.lower() for p in re.split(r'[\\/]', os.path.dirname(path))]
    group = next((g for f, g in FOLDER_GROUPS.items() if f in parts), None)
    e = plan.get(eid) or {}
    if group == 'floor':
        e = plan.get('floor_' + eid) or e
    if group is None and size and size[0] >= 3 * size[1]:
        group = 'banner'            # a wide scene strip, wherever it lies
    if group is None and not e and plan.get('floor_' + eid) and size == (64, 64):
        e = plan['floor_' + eid]    # a floor tile outside tiles/ (replaced/)
    if group is None:
        group = e.get('group')
    if group is None:
        group = 'floor' if stem.startswith('floor_') else (
            'top' if stem.startswith('top_') else 'object')
    if group != e.get('group', group) and group in ('banner', 'screen', 'critter'):
        e = {}                      # a banner named like a place is not that entry
    orientation = e.get('orientation') or ''
    if not orientation:
        if '_standing' in stem:
            orientation = 'standing'
        elif '_lying' in stem:
            orientation = 'lying'
    canvas = e.get('canvas')
    if group == 'floor':
        canvas = canvas or 64
    expected = None
    if isinstance(canvas, int):
        expected = (canvas, canvas)
    allowed = None
    if expected is None and group in ('object', 'top', 'find', 'critter',
                                      'head_person', 'look_person'):
        allowed = {32, 48, 64, 128, 192}
    see_through = (any(w in eid for w in SEE_THROUGH_WORDS) or bool(
        re.search(r'glass|net\b|rail', (e.get('description') or '').lower()))) and \
        not any(w in eid for w in NOT_SEE_THROUGH_WORDS)
    return {
        'id': eid, 'in_plan': bool(e), 'group': group,
        'orientation': orientation, 'expected': expected, 'allowed': allowed,
        'see_through': see_through, 'kind': e.get('kind'),
    }


# ------------------------------------------------------------------ helpers
def luma(r, g, b):
    return 0.299 * r + 0.587 * g + 0.114 * b


def components(mask, w, h):
    """8-connected components of True cells: list of (size, minx, miny, maxx, maxy)."""
    seen = bytearray(w * h)
    comps = []
    for start in range(w * h):
        if not mask[start] or seen[start]:
            continue
        seen[start] = 1
        q = [start]
        size = 0
        x0 = y0 = 10 ** 9
        x1 = y1 = -1
        while q:
            i = q.pop()
            size += 1
            x, y = i % w, i // w
            if x < x0: x0 = x
            if x > x1: x1 = x
            if y < y0: y0 = y
            if y > y1: y1 = y
            for dy in (-1, 0, 1):
                ny = y + dy
                if ny < 0 or ny >= h:
                    continue
                for dx in (-1, 0, 1):
                    nx = x + dx
                    if 0 <= nx < w:
                        j = ny * w + nx
                        if mask[j] and not seen[j]:
                            seen[j] = 1
                            q.append(j)
        comps.append((size, x0, y0, x1, y1))
    return comps


def box_gap(a, b):
    """Chebyshev gap in px between two boxes (minx, miny, maxx, maxy)."""
    dx = max(0, a[0] - b[2] - 1, b[0] - a[2] - 1)
    dy = max(0, a[1] - b[3] - 1, b[1] - a[3] - 1)
    return max(dx, dy)


def is_groundish(r, g, b):
    """Grass, water or sand: the floors PixelLab likes to draw under things."""
    h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
    h *= 360
    if s < 0.18 or v < 0.2:
        return False
    if 65 <= h <= 165:              # grass, foliage
        return True
    if 175 <= h <= 235 and s >= 0.35:   # water
        return True
    if 38 <= h <= 58 and v > 0.6 and s < 0.6:   # pale sand
        return True
    return False


# ------------------------------------------------------------------ the check
def check_image(path, plan=None):
    """One image's report: {file, ok, hard: [...], warn: [...], metrics: {...}}."""
    plan = plan or {}
    rep = {'file': path.replace('\\', '/'), 'id': entry_id(os.path.splitext(
           os.path.basename(path))[0]), 'group': None, 'in_plan': False, 'ok': True,
           'hard': [], 'warn': [], 'metrics': {}}

    def hard(code, msg):
        rep['hard'].append({'check': code, 'msg': msg})
        rep['ok'] = False

    def warn(code, msg):
        rep['warn'].append({'check': code, 'msg': msg})

    try:
        with Image.open(path) as im0:
            im0.load()
            mode = im0.mode
            has_alpha = mode in ('RGBA', 'LA', 'PA') or (
                mode == 'P' and 'transparency' in im0.info) or (
                mode in ('RGB', 'L') and 'transparency' in im0.info)
            im = im0.convert('RGBA')
    except Exception as ex:  # noqa: BLE001 - any odd file is a report, not a crash
        hard('unreadable', f'{type(ex).__name__}: {ex}')
        return rep
    info = classify(path, plan, im.size)
    rep.update(id=info['id'], group=info['group'], in_plan=info['in_plan'])

    w, h = im.size
    m = rep['metrics']
    m['canvas'] = f'{w}x{h}'
    m['mode'] = mode
    if w == 0 or h == 0 or w * h > 4096 * 4096:
        hard('canvas', f'unusable canvas {w}x{h}')
        return rep

    group = info['group']
    if info['expected'] and (w, h) != info['expected']:
        hard('canvas', f'canvas {w}x{h}, expected {info["expected"][0]}x{info["expected"][1]}')
    elif info['allowed'] and not (w == h and w in info['allowed']):
        warn('canvas', f'canvas {w}x{h} is none of 32/48/64/128/192 square')

    px = list(im.getdata())
    n = w * h

    # floors: opaque tiles, judged on brightness only
    if group == 'floor':
        mean = sum(luma(r, g, b) for r, g, b, _ in px) / n
        m['mean_luma'] = round(mean, 1)
        if mean <= FLOOR_MIN_LUMA:
            hard('floor_dark', f'mean brightness {mean:.0f} <= {FLOOR_MIN_LUMA} (APP-AST-004)')
        return rep

    if not has_alpha and group not in ('banner', 'screen'):
        hard('no_alpha', f'mode {mode}: no alpha channel, the background was never cut')

    alpha = [p[3] for p in px]
    drawn = [a >= OPAQUE for a in alpha]
    count = sum(drawn)
    m['drawn_px'] = count
    if count == 0:
        hard('empty', 'nothing drawn')
        return rep

    xs = [i % w for i in range(n) if drawn[i]]
    ys = [i // w for i in range(n) if drawn[i]]
    x0, x1, y0, y1 = min(xs), max(xs), min(ys), max(ys)
    bw, bh = x1 - x0 + 1, y1 - y0 + 1
    m['bbox'] = [x0, y0, bw, bh]

    # banners and screens are whole scenes: only the size and the readability
    if group in ('banner', 'screen'):
        return rep
    # wall and border pieces fill their canvas edge to edge by design (they tile)
    fills_canvas = group == 'wall'

    # leftover background: the outer ring, then a flood from the corners
    ring = [i for i in range(w)] + [(h - 1) * w + i for i in range(w)] + \
           [y * w for y in range(1, h - 1)] + [y * w + w - 1 for y in range(1, h - 1)]
    ring_frac = sum(drawn[i] for i in ring) / len(ring)
    m['border_opaque'] = round(ring_frac, 3)
    flood_frac = 0.0
    seeds = [0, w - 1, (h - 1) * w, n - 1]
    covered = bytearray(n)
    for s in seeds:
        if not drawn[s] or covered[s]:
            continue
        sr, sg, sb, _ = px[s]
        q = deque([s])
        covered[s] = 1
        while q:
            i = q.popleft()
            x, y = i % w, i // w
            for nx, ny in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                if 0 <= nx < w and 0 <= ny < h:
                    j = ny * w + nx
                    if not covered[j] and drawn[j]:
                        r, g, b, _ = px[j]
                        if abs(r - sr) <= FLOOD_TOL and abs(g - sg) <= FLOOD_TOL \
                                and abs(b - sb) <= FLOOD_TOL:
                            covered[j] = 1
                            q.append(j)
    flood_frac = sum(covered) / n
    m['corner_flood'] = round(flood_frac, 3)
    if fills_canvas:
        pass
    elif ring_frac >= BORDER_FAIL or flood_frac >= FLOOD_FAIL:
        hard('background', f'background not cut: border {ring_frac:.0%} opaque, '
                           f'corner flood {flood_frac:.0%} of the canvas')
    else:
        # a lying drawing filling its width touches left and right by design;
        # touching the top or the bottom edge is what cuts a drawing off
        m['edge_sides'] = [n_ for n_, t in (('left', x0 == 0), ('top', y0 == 0),
                                           ('right', x1 == w - 1), ('bottom', y1 == h - 1)) if t]
        # (the bottom edge is where PixelLab stands many drawings: not warned)
        if 'top' in m['edge_sides'] and group == 'object':
            warn('edge', 'touches the top edge of the canvas (cut off?)')

    # orientation and standing width
    o = info['orientation']
    if group == 'object' and o == 'standing':
        if bw > COLUMN + WIDTH_TOLERANCE:
            hard('too_wide', f'standing, drawn {bw} wide > {COLUMN}+{WIDTH_TOLERANCE}')
        if bw > bh * ORIENT_SLACK and h > COLUMN:
            hard('orientation', f'standing but {bw}x{bh}: wider than tall')
    elif group == 'object' and o == 'lying':
        # a lying drawing may stand tall (a mirror, a wardrobe's top): warn only
        if bh > bw * ORIENT_SLACK:
            warn('orientation', f'lying but {bw}x{bh}: taller than wide')
        if w > COLUMN and bw < LYING_FILL * w:
            warn('small', f'lying, drawn {bw} of {w} wide: does not fill its squares')

    # halo: semi-transparent pixels
    semi = sum(1 for a in alpha if 0 < a < 255)
    m['semi_px'] = semi
    if semi and not info['see_through'] and semi / count > HALO_WARN:
        warn('halo', f'{semi} semi-transparent pixels ({semi / count:.1%} of the drawing)')

    # specks: small islands away from the main body
    comps = components(drawn, w, h)
    comps.sort(reverse=True)
    main = comps[0]
    specks = [c for c in comps[1:]
              if c[0] <= SPECK_MAX and box_gap(c[1:], main[1:]) >= SPECK_GAP]
    m['islands'] = len(comps)
    m['specks'] = len(specks)
    if specks:
        warn('specks', f'{len(specks)} stray speck(s), {sum(c[0] for c in specks)} px, '
                       f'e.g. at {specks[0][1]},{specks[0][2]}')

    # holes: transparent areas not reached from the border
    if not info['see_through']:
        outside = bytearray(n)
        q = deque(i for i in ring if not drawn[i])
        for i in q:
            outside[i] = 1
        while q:
            i = q.popleft()
            x, y = i % w, i // w
            for nx, ny in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                if 0 <= nx < w and 0 <= ny < h:
                    j = ny * w + nx
                    if not outside[j] and not drawn[j]:
                        outside[j] = 1
                        q.append(j)
        hole_mask = [not drawn[i] and not outside[i] for i in range(n)]
        holes = components(hole_mask, w, h)
        biggest = max((c[0] for c in holes), default=0)
        m['largest_hole'] = biggest
        if biggest and biggest / count > HOLE_WARN:
            warn('holes', f'enclosed transparent area of {biggest} px '
                          f'({biggest / count:.1%} of the drawing)')

    # ground: a patch of floor colour under the object (grass under a bench,
    # banks and water under a bridge): in the bottom quarter of the drawing,
    # pixels of grass, water or sand colour that the object's upper part does
    # not use, spread across most of its width
    if group == 'object' and bh >= 12:
        own = {px[y * w + x][:3] for y in range(y0, y0 + int(bh * 0.6))
               for x in range(x0, x1 + 1) if drawn[y * w + x]}
        band_top = y1 - max(GROUND_ROWS, bh // 4) + 1
        total = 0
        gxs = set()
        gcount = 0
        for y in range(band_top, y1 + 1):
            for x in range(x0, x1 + 1):
                i = y * w + x
                if not drawn[i]:
                    continue
                total += 1
                r, g, b, _ = px[i]
                if (r, g, b) not in own and is_groundish(r, g, b):
                    gcount += 1
                    gxs.add(x)
        gfrac = gcount / max(1, total)
        span = (max(gxs) - min(gxs) + 1) / bw if gxs else 0.0
        # a drawn object ends in its dark outline; ground drawn under it ends in
        # grass, water or sand: look at each column's lowest two drawn pixels
        cols_seen = cols_ground = 0
        for x in range(x0, x1 + 1):
            low = [y for y in range(y1, y0 - 1, -1) if drawn[y * w + x]][:2]
            if not low:
                continue
            cols_seen += 1
            if any(px[y * w + x][:3] not in own and is_groundish(*px[y * w + x][:3])
                   for y in low):
                cols_ground += 1
        edge = cols_ground / max(1, cols_seen)
        m['ground_band'] = round(gfrac, 2)
        m['ground_span'] = round(span, 2)
        m['ground_edge'] = round(edge, 2)
        if gfrac >= GROUND_FRAC and span >= GROUND_SPAN and edge >= GROUND_EDGE:
            warn('ground', f'floor colour under the object: {gfrac:.0%} of its bottom '
                           f'quarter is grass/water/sand, across {span:.0%} of its width')

    # overall light and palette
    cols = [px[i][:3] for i in range(n) if drawn[i]]
    mean = sum(luma(*c) for c in cols) / count
    m['mean_luma'] = round(mean, 1)
    if mean < DARK_WARN and not group.startswith('look'):
        warn('dark', f'very dark overall (mean brightness {mean:.0f})')
    elif mean > LIGHT_WARN:
        warn('light', f'very light overall (mean brightness {mean:.0f})')
    pal = len(set(cols))
    m['palette'] = pal
    if pal > PALETTE_WARN:
        warn('palette', f'{pal} colours (resampled or blurred?)')
    return rep


# ------------------------------------------------------------------ the run
def collect(paths):
    out = []
    for p in paths:
        if os.path.isdir(p):
            for dirpath, _dirs, files in os.walk(p):
                for f in sorted(files):
                    if f.lower().endswith('.png'):
                        out.append(os.path.join(dirpath, f))
        elif os.path.isfile(p):
            out.append(p)
        else:
            sys.stderr.write(f'not found: {p}\n')
    return sorted(set(out))


def run(paths, plan_path=DEFAULT_PLAN, sample=None, seed=1):
    plan = load_plan(plan_path)
    files = collect(paths)
    if sample and sample < len(files):
        files = sorted(random.Random(seed).sample(files, sample))
    reports = [check_image(f, plan) for f in files]
    summary = {'images': len(reports),
               'failed': sum(1 for r in reports if not r['ok']),
               'warned': sum(1 for r in reports if r['ok'] and r['warn']),
               'by_check': {}}
    for r in reports:
        for kind, items in (('hard', r['hard']), ('warn', r['warn'])):
            for it in items:
                key = f'{kind}:{it["check"]}'
                summary['by_check'][key] = summary['by_check'].get(key, 0) + 1
    return {'summary': summary, 'images': reports}


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('paths', nargs='+', help='PNG files or folders')
    ap.add_argument('--plan', default=DEFAULT_PLAN, help='prompts.json (default: tool/pixellab/prompts.json)')
    ap.add_argument('--json', help='write the full report here')
    ap.add_argument('--sample', type=int, help='check a random sample of this many')
    ap.add_argument('--seed', type=int, default=1)
    ap.add_argument('--only-flagged', action='store_true', help='print only images with a finding')
    ap.add_argument('--quiet', action='store_true', help='print the summary only')
    a = ap.parse_args(argv)
    result = run(a.paths, a.plan, a.sample, a.seed)
    if not a.quiet:
        for r in result['images']:
            if a.only_flagged and r['ok'] and not r['warn']:
                continue
            tag = 'FAIL' if not r['ok'] else ('warn' if r['warn'] else 'ok  ')
            print(f'{tag} {r["file"]}')
            for it in r['hard']:
                print(f'     HARD {it["check"]}: {it["msg"]}')
            for it in r['warn']:
                print(f'     warn {it["check"]}: {it["msg"]}')
    s = result['summary']
    print(f'{s["images"]} images, {s["failed"]} failed, {s["warned"]} with warnings only')
    for k, v in sorted(s['by_check'].items()):
        print(f'  {k}: {v}')
    if a.json:
        os.makedirs(os.path.dirname(os.path.abspath(a.json)), exist_ok=True)
        with open(a.json, 'w', encoding='utf-8') as f:
            json.dump(result, f, indent=1)
    return 1 if s['failed'] else 0


if __name__ == '__main__':
    sys.exit(main())
