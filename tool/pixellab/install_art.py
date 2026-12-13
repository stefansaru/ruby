"""Put the PixelLab drawings into assets/art at 64 art pixels a square.

Owner, 2026-12-12: "put the new PixelLab art into the game, so I can see it on
the phone" (docs/Art.md section 13). For every entry of prompts.json it takes
its v1, v2... from sprites/pixellab/corners/ first, else raw/, and writes them
to the entry's target_files (a blank-top variant `<id>_blank_v<n>` to the
target's `_blank` name), plus the seamless floors from tiles/<floor>_v1.png.

Each object drawing is re-laid on the game's grid of 64 art pixels a square
(docs/ArtSpecPixelLab.md 2; the view's `artGridOf`, board_objects.dart): the
canvas is 64 per square wide, the object centred across it, standing 2 art
pixels above its squares' bottom (today's grid-32 drawings stand 1 above), and
the canvas grows upwards by what rises above the squares (at most one square).
Flat and floating kinds keep PixelLab's centring in their squares. Heads, looks,
finds and floors are copied as they are (a floor too dark for a pawn,
APP-AST-004, is kept); a top (32 x 32) is set in a canvas of
one square, 64 x 64, centred.

Skipped, today's drawing kept: a picture whose .md says it is not what its name
says, holds another kind of the game, or the owner marked not ok; an object
wider than its squares (more than 4 art pixels over) or rising more than a
square; walls, doors, windows, banners, screens, surroundings, critters and
board life (their code is not ready).

Writes every file it lays into assets/art/sizes.json ("how": "pixellab64",
"per_square": 64) and a report to output/pixellab_install.json.

    py -3 tool/pixellab/install_art.py [--dry-run] [--only wide/a_h1,objects/b]

`--only` lays only the drawings named (their frames, and the first drawing
`wide/<name>` with an `_h1` or `_ne1`, go with them) and leaves every other
file as it is: a redraw round touches its own targets and never the
protected ones (docs/ArtPipeline.md 9; round r9, 2026-12-13).
"""

import json
import os
import re
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SPRITES = os.path.join(ROOT, 'sprites', 'pixellab')
ART = os.path.join(ROOT, 'assets', 'art')
GRID = 64
FOOT = 2  # art pixels between the object's foot and its squares' bottom

# Renamed in the game on 2026-12-12 (main, "Counter names Set A"); prompts.json
# and sprites/pixellab keep the old ids.
RENAMES = {
    'corner_counter': 'kitchen_corner_counter',
    'sales_counter': 'till_counter',
    'service_counter': 'service_desk',
    'serving_counter': 'canteen_counter',
    # Owner, 2026-12-12 (review 2): "these are no longer salt and pepper";
    # the top is the coffees (install_dropins.py).
    'narrow_salt_pepper': 'narrow_coffees',
}

# The kinds drawn flat on the floor or floating (board_life.dart flatKinds,
# floatKinds): kept centred in their squares as PixelLab drew them.
FLAT = {
    'round rug', 'long rug', 'mat', 'picnic blanket', 'towel', 'air mattress',
    'ice hole', 'plank bridge', 'lane rope', 'skylight', 'rock pool',
    'cargo net', 'footbridge', 'rowing boat', 'pedal boat', 'raft', 'canoe',
    'duck', 'buoy', 'lily pad', 'swim ring', 'kayak', 'boat',
}

# The one-square kinds whose drawn frames go in with them (BoardLife.md,
# "drawn frames"): the flames, the fountain, the waterfall.
FRAMED = {'fireplace', 'campfire', 'candle', 'lantern', 'stove', 'bread_oven',
          'fountain', 'waterfall'}

# Kinds whose code is not ready for the new drawings: the window seat is
# laid onto its wall by its measured window band (facing.dart windowBands,
# windowSeatShift), drawn at 80 a square; its window is a wall piece.
SKIP_KINDS = {'window seat'}

GROUPS = {'object', 'head_person', 'head_cat', 'head_mouse', 'head_christmas',
          'look_person', 'look_cat', 'find', 'top', 'floor'}


def only_of(argv):
    """The targets named after `--only` (comma separated), with the first
    drawing of each `_h1`/`_ne1`; None to lay everything."""
    if '--only' not in argv:
        return None
    names = set()
    for t in argv[argv.index('--only') + 1].split(','):
        t = t.strip().removesuffix('.png')
        if t:
            names.add(t)
            names.add(re.sub(r'_(h|ne)1$', '', t))
    return names


def allowed(only, key):
    """Whether file [key] (`wide/bed_h1_f2.png`) is laid under [only]."""
    if only is None:
        return True
    return re.sub(r'_f\d+$', '', key.removesuffix('.png')) in only


def renamed(target):
    folder, _, name = target.rpartition('/')
    for old, new in RENAMES.items():
        if name == old or name.startswith(old + '_'):
            return f'{folder}/{new}{name[len(old):]}'
    return target


def front_matter(png):
    md = png[:-4] + '.md'
    if not os.path.exists(md):
        return {}
    text = open(md, encoding='utf-8').read()
    parts = text.split('---')
    if len(parts) < 3:
        return {}
    out = {}
    for line in parts[1].splitlines():
        if ':' in line and not line.startswith((' ', '-')):
            k, v = line.split(':', 1)
            out[k.strip()] = v.strip()
    return out


def unusable(png):
    """Why the picture may not go in, or None."""
    d = front_matter(png)
    if d.get('matches_name') == 'no':
        return 'not what its name says: ' + d.get('shows', '')
    others = d.get('contains_other_kinds', '[]')
    if others not in ('[]', '', '""'):
        return 'holds another kind: ' + others
    if d.get('status', '').strip('"') == 'not ok':
        return 'owner: not ok ' + d.get('review', '')
    return None


def source(stem):
    for folder in ('corners', 'raw'):
        p = os.path.join(SPRITES, folder, stem + '.png')
        if os.path.exists(p):
            return p
    return None


def squares_of(entry):
    shape, way = entry.get('shape'), entry.get('orientation')
    if shape == 'two':
        return (2, 1) if way in ('lying', 'heading_n', 'heading_s') else (1, 2)
    if shape == 'three':
        return (3, 1) if way == 'lying' else (1, 3)
    if shape == 'corner':
        return (2, 2)
    return (1, 1)


def lay(images, across, down, flat):
    """The drawings [images] (one picture and its frames) on the grid: one
    canvas for all, cut round the union of what they show. Returns (the new
    images, rise) or (None, why)."""
    box = None
    for im in images:
        b = im.getchannel('A').getbbox()
        if b is None:
            continue
        box = b if box is None else (min(box[0], b[0]), min(box[1], b[1]),
                                     max(box[2], b[2]), max(box[3], b[3]))
    if box is None:
        return None, 'empty picture'
    bw, bh = box[2] - box[0], box[3] - box[1]
    w, base = GRID * across, GRID * down
    if bw > w + 4:
        return None, f'wider than its squares ({bw} > {w})'
    if flat and bh <= base:
        h, top = base, (base - bh) // 2
    else:
        h = max(base, bh + FOOT)
        top = h - FOOT - bh
    rise = h - base
    if rise > GRID:
        return None, f'rises more than a square ({rise})'
    left = (w - bw) // 2
    out = []
    for im in images:
        canvas = Image.new('RGBA', (w, h), (0, 0, 0, 0))
        piece = im.crop(box)
        if bw > w:  # a few pixels over: cut evenly both sides
            cut = (bw - w) // 2
            piece = piece.crop((cut, 0, cut + w, bh))
            canvas.paste(piece, (0, top))
        else:
            canvas.paste(piece, (left, top))
        out.append(canvas)
    return out, rise


def frames_of(stem):
    out = []
    for n in range(0, 32):
        p = os.path.join(SPRITES, 'anim', f'{stem}_f{n}.png')
        if not os.path.exists(p):
            break
        out.append(Image.open(p).convert('RGBA'))
    return out


def main(argv):
    dry = '--dry-run' in argv
    only = only_of(argv)
    prompts = json.load(open(os.path.join(ROOT, 'tool', 'pixellab', 'prompts.json'),
                             encoding='utf-8'))
    entries = {e['id']: e for e in prompts['entries']}
    sizes_path = os.path.join(ART, 'sizes.json')
    sizes = json.load(open(sizes_path, encoding='utf-8'))
    files = sizes['files']
    written, kept, removed = {}, [], []

    def write(target, image, entry, rise, across, down, src):
        key = target + '.png'
        if not allowed(only, key):
            return
        written[key] = src
        if dry:
            return
        path = os.path.join(ART, key)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        image.save(path, optimize=True)
        files[key] = {
            'how': 'pixellab64',
            'per_square': GRID,
            'size': list(image.size),
            'squares': [across, down],
            'rise': rise,
            'source': src,
            'status': front_matter(os.path.join(SPRITES, src)).get('status', 'draft'),
            'note': 'PixelLab, laid on the grid of 64 a square by '
                    'tool/pixellab/install_art.py on 2026-12-12 (docs/Art.md 13)',
        }

    def drop_frames(target):
        """A replaced drawing's old frames go with it: they would show the
        old drawing between the new one's stills."""
        if not allowed(only, target):
            return
        n = 1
        while True:
            key = f'{target}_f{n}.png'
            path = os.path.join(ART, key)
            if not os.path.exists(path):
                break
            removed.append(key)
            if not dry:
                os.remove(path)
                files.pop(key, None)
            n += 1

    for e in prompts['entries']:
        if e['group'] not in GROUPS or e.get('kind') in SKIP_KINDS:
            continue
        # A mirror entry drawn after all (its own v1 exists) is taken as
        # drawn: its light still falls from the upper left.
        mirror = e.get('make') == 'mirror' and source(e['id'] + '_v1') is None
        src_entry = entries[e['mirror_of']] if mirror else e
        targets = [renamed(t) for t in (e.get('target_files') or [])]
        if mirror and not targets:
            continue
        if e['group'] == 'floor':
            floor = e['id'][len('floor_'):]
            p = os.path.join(SPRITES, 'tiles', floor + '_v1.png')
            if not os.path.exists(p):
                kept.append((targets[0], 'no tile drawn'))
                continue
            why = unusable(p)
            tile = Image.open(p).convert('RGBA')
            # APP-AST-004: no floor too dark to see a pawn on (mean
            # brightness over 115; art_test).
            pixels = list(tile.convert('RGB').getdata())
            light = sum(0.299 * r + 0.587 * g + 0.114 * b
                        for r, g, b in pixels) / len(pixels)
            if not why and light <= 115:
                why = f'too dark for a pawn (APP-AST-004: {light:.0f} <= 115)'
            if why:
                kept.append((targets[0], why))
                continue
            write(targets[0], tile, e, 0, 1, 1,
                  f'tiles/{floor}_v1.png')
            continue
        across, down = squares_of(e)
        kind = e.get('kind', '')
        flat = kind in FLAT or kind.startswith('plank bridge')
        # The pictures there are, in order (a missing v1 moves the rest up).
        pictures = []
        n = 1
        while len(pictures) < len(targets) and n <= 8:
            stem = f"{src_entry['id']}_v{n}"
            p = source(stem)
            n += 1
            if p is None:
                continue
            why = unusable(p)
            if why:
                kept.append((f'{src_entry["id"]}_v{n - 1}', why))
                continue
            pictures.append((stem, p))
        for target, (stem, p) in zip(targets, pictures):
            rel = os.path.relpath(p, SPRITES).replace('\\', '/')
            image = Image.open(p).convert('RGBA')
            if mirror:
                image = image.transpose(Image.FLIP_LEFT_RIGHT)
            if e['group'] == 'object':
                name = target.rsplit('/', 1)[1]
                base = re.sub(r'_\d+$', '', name)
                frames = []
                if base in FRAMED and target.startswith('objects/'):
                    frames = frames_of(stem)
                laid, rise = lay([image] + frames, across, down, flat)
                if laid is None:
                    kept.append((target, rise))
                    continue
                write(target, laid[0], e, rise, across, down, rel)
                if base in FRAMED and target.startswith('objects/'):
                    drop_frames(target)
                    for k, f in enumerate(laid[1:], start=1):
                        write(f'{target}_f{k}', f, e, rise, across, down,
                              f'anim/{stem}_f{k - 1}.png')
                # The first drawing of a long or cornered kind (what the
                # glossary shows and the view turns where a way has none).
                first = re.sub(r'_(h|ne)1$', '', target)
                if first != target and os.path.exists(os.path.join(ART, first + '.png')):
                    write(first, laid[0], e, rise, across, down, rel)
                # Its blank-top variant, laid the same way.
                blank = source(stem.replace(f"{src_entry['id']}_",
                                            f"{src_entry['id']}_blank_"))
                if blank and os.path.exists(os.path.join(ART, target + '_blank.png')):
                    why = unusable(blank)
                    b = Image.open(blank).convert('RGBA')
                    if mirror:
                        b = b.transpose(Image.FLIP_LEFT_RIGHT)
                    laid_b, rise_b = lay([b], across, down, flat)
                    if why or laid_b is None:
                        kept.append((target + '_blank', why or rise_b))
                    else:
                        write(target + '_blank', laid_b[0], e, rise_b, across, down,
                              os.path.relpath(blank, SPRITES).replace('\\', '/'))
            elif e['group'] == 'top':
                canvas = Image.new('RGBA', (GRID, GRID), (0, 0, 0, 0))
                canvas.paste(image, ((GRID - image.width) // 2, (GRID - image.height) // 2))
                write(target, canvas, e, 0, 1, 1, rel)
            else:
                write(target, image, e, 0, 1, 1, rel)
        for target in targets[len(pictures):]:
            kept.append((target, 'no usable picture'))

    report = {'written': written, 'kept': kept, 'removed': removed}
    os.makedirs(os.path.join(ROOT, 'output'), exist_ok=True)
    json.dump(report, open(os.path.join(ROOT, 'output', 'pixellab_install.json'), 'w'),
              indent=1)
    if not dry:
        sizes['about'] += (' Since 2026-12-12 the PixelLab drawings are "how": '
                           '"pixellab64": 64 art pixels a square, "rise" above their '
                           'squares up to one square (docs/Art.md 13, '
                           'tool/pixellab/install_art.py).') \
            if 'pixellab64' not in sizes['about'] else ''
        with open(sizes_path, 'w', encoding='utf-8', newline='\n') as f:
            json.dump(sizes, f, indent=1, sort_keys=True)
            f.write('\n')
    print(f'written {len(written)}, kept {len(kept)}, old frames removed {len(removed)}')
    for k in kept:
        print('  kept', k)


if __name__ == '__main__':
    main(sys.argv[1:])
