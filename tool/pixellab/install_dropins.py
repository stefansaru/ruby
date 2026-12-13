"""Put the PixelLab drop-ins of 2026-12-12 into assets/art.

Owner, 2026-12-12: "not all the animations and graphics seems to be in";
ruled: the scene animations as the game's drawn frames, the place banners,
the screen panels, buttons, tabs and paper, the mode doors and tops, and the
critters (docs/Art.md 14). This tool does the files; the code that plays
them is in lib/widgets/board_life.dart and board_objects.dart.

- Drawn frames: for every entry of prompts.json with frames in
  sprites/pixellab/anim/<id>_v<n>_f0..fN.png, its still (corners/ or raw/)
  and frames are laid together on the grid of 64 a square as
  install_art.py lays a drawing (one canvas cut round all of them, so the
  still and the frames stand alike) and written to the entry's target and
  `<target>_f1`... (frame f0 is `_f1`). A mirror entry drawn after all
  (reeds, flower bed: nw and sw) goes to its way's own names
  (`wide/reeds_nw1`). Skipped as install_art.py skips (not what its name
  says, holds another kind, owner not ok, too wide or too tall): today's
  drawing is kept, still.
- The water's frames: anim/water_anim_v2_f0..f8 to floors/water_f1..f9
  (tile-safe 64 x 64; the view plays them in place of the painted waves).
- The critters: critters/<name>.png to life/<name>.png (the still) and
  anim/critter_<name>_<motion>_f<n>.png to life/<name>_<motion>_f<n+1>.png,
  each on its own canvas (32 or 48), as drawn.
- The place banners: banners/x2/<place>_v1.png to ui/place_tops/<place>.png
  (768 wide), place_tops.json given their heights.
- The screens: screens/<id>_v1.png to ui/<id>.png (panels, buttons, tabs,
  paper, the mode doors and tops), each at today's size; panels.json kept
  (the insets are checked against the new frames and printed).

Every file it writes goes into assets/art/sizes.json; a report goes to
output/pixellab_dropins.json.

    py -3 tool/pixellab/install_dropins.py [--dry-run] [--only wide/a_h1,...]

`--only` as in install_art.py: only the files of the drawings named.
"""

import json
import os
import re
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import install_art as ia  # noqa: E402

ROOT = ia.ROOT
SPRITES = ia.SPRITES
ART = ia.ART
UI = os.path.join(ART, 'ui')
DAY = '2026-12-12'

# The screens taken from another variant than v1, and why: the button's v1
# face is a shade too light for its cream label (2.98:1 of the 3:1 the
# large labels need, ui_art_test, APP-UX-012); v2 keeps 3.11:1, and the
# pressed button goes with it.
SCREEN_VARIANT = {'panel_button': 'v2', 'panel_button_pressed': 'v2'}


def anim_stems():
    """The stems with frames in anim/ (`swing_v1`, `critter_crab_claws`)."""
    out = set()
    for f in os.listdir(os.path.join(SPRITES, 'anim')):
        m = re.match(r'(.+)_f\d+\.png$', f)
        if m:
            out.add(m.group(1))
    return out


def main(argv):
    dry = '--dry-run' in argv
    only = ia.only_of(argv)
    prompts = json.load(open(os.path.join(ROOT, 'tool', 'pixellab', 'prompts.json'),
                             encoding='utf-8'))
    entries = {e['id']: e for e in prompts['entries']}
    sizes_path = os.path.join(ART, 'sizes.json')
    sizes = json.load(open(sizes_path, encoding='utf-8'))
    files = sizes['files']
    stems = anim_stems()
    written, kept, removed = {}, [], []

    def record(key, image, src, note, **more):
        if not ia.allowed(only, key):
            return
        written[key] = src
        if dry:
            return
        path = os.path.join(ART, key)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        image.save(path, optimize=True)
        entry = {
            'how': more.pop('how', 'pixellab64'),
            'size': list(image.size),
            'source': src,
            'status': ia.front_matter(os.path.join(SPRITES, src)).get('status', 'draft'),
            'note': note,
        }
        entry.update(more)
        files[key] = entry

    def drop_frames(target):
        if not ia.allowed(only, target):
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

    frames_note = (f'PixelLab, with its drawn frames, laid on the grid of 64 a square by '
                   f'tool/pixellab/install_dropins.py on {DAY} (docs/Art.md 14)')

    # 1a. The scene animations: a still and its frames per variant.
    for e in prompts['entries']:
        if e['group'] not in ('object', 'top'):
            continue
        own = [s for s in (f"{e['id']}_v{n}" for n in range(1, 9)) if s in stems]
        if not own:
            continue
        targets = [ia.renamed(t) for t in (e.get('target_files') or [])]
        if not targets and e.get('make') == 'mirror':
            # Its way's own names, after the drawing it mirrors.
            src = entries[e['mirror_of']]
            targets = [ia.renamed(t).replace(f"_{src['orientation']}",
                                             f"_{e['orientation']}")
                       for t in (src.get('target_files') or [])]
        if not targets:
            kept.append((e['id'], 'no target'))
            continue
        across, down = ia.squares_of(e)
        kind = e.get('kind', '')
        flat = kind in ia.FLAT or kind.startswith('plank bridge')
        # Every still in order, framed or not, so each target gets the
        # drawing install_art.py gives it; only the framed ones are laid
        # here (2026-12-13, r9: the lantern's v1 lost its frames, and its
        # v2 was being laid as objects/lantern).
        pictures = []
        for stem in (f"{e['id']}_v{n}" for n in range(1, 9)):
            p = ia.source(stem)
            if p is None:
                if stem in stems:
                    kept.append((stem, 'no still'))
                continue
            why = ia.unusable(p)
            # The coffees (top_narrow_salt_pepper): "these are no longer salt
            # and pepper" (owner, review 2): its name changes, not its use.
            if why and not stem.startswith('top_narrow_salt_pepper'):
                kept.append((stem, why))
                continue
            pictures.append((stem, p))
        for target, (stem, p) in zip(targets, pictures):
            if stem not in stems:
                continue
            rel = os.path.relpath(p, SPRITES).replace('\\', '/')
            image = Image.open(p).convert('RGBA')
            frames = ia.frames_of(stem)
            if e['group'] == 'top':
                laid = []
                for im in [image] + frames:
                    canvas = Image.new('RGBA', (ia.GRID, ia.GRID), (0, 0, 0, 0))
                    canvas.paste(im, ((ia.GRID - im.width) // 2, (ia.GRID - im.height) // 2))
                    laid.append(canvas)
                rise = 0
            else:
                laid, rise = ia.lay([image] + frames, across, down, flat)
                if laid is None:
                    kept.append((target, rise))
                    continue
            drop_frames(target)
            more = {'per_square': ia.GRID, 'squares': [across, down], 'rise': rise}
            record(target + '.png', laid[0], rel, frames_note, **dict(more))
            for k, f in enumerate(laid[1:], start=1):
                record(f'{target}_f{k}.png', f, f'anim/{stem}_f{k - 1}.png',
                       frames_note, **dict(more))
            first = re.sub(r'_(h|ne)1$', '', target)
            if first != target and os.path.exists(os.path.join(ART, first + '.png')):
                record(first + '.png', laid[0], rel, frames_note, **dict(more))

    # 1a'. The water's frames (tile-safe, 64 x 64).
    water = ia.frames_of('water_anim_v2')
    if water:
        drop_frames('floors/water')
        for k, f in enumerate(water, start=1):
            record(f'floors/water_f{k}.png', f, f'anim/water_anim_v2_f{k - 1}.png',
                   f'PixelLab, a frame of the water, tile-safe, played in place of the '
                   f'painted waves (install_dropins.py, {DAY}; docs/features/BoardLife.md 14)',
                   per_square=ia.GRID, squares=[1, 1], rise=0)

    # 2a. The critters.
    for f in sorted(os.listdir(os.path.join(SPRITES, 'critters'))):
        if not f.endswith('.png'):
            continue
        name = f[:-4]
        p = os.path.join(SPRITES, 'critters', f)
        why = ia.unusable(p)
        if why:
            kept.append(('critters/' + name, why))
            continue
        im = Image.open(p).convert('RGBA')
        record(f'life/{name}.png', im, f'critters/{f}',
               f'PixelLab critter, as drawn (install_dropins.py, {DAY}; '
               f'docs/features/BoardLife.md 14)', how='pixellab_critter')
    for stem in sorted(s for s in stems if s.startswith('critter_')):
        frames = ia.frames_of(stem)
        name = stem[len('critter_'):]
        for k, im in enumerate(frames, start=1):
            record(f'life/{name}_f{k}.png', im, f'anim/{stem}_f{k - 1}.png',
                   f'PixelLab critter frame, as drawn (install_dropins.py, {DAY})',
                   how='pixellab_critter')

    # 1b. The place banners, the 2x copies (768 wide).
    tops_json = os.path.join(UI, 'place_tops', 'place_tops.json')
    table = json.load(open(tops_json, encoding='utf-8'))
    for place in sorted(table):
        p = os.path.join(SPRITES, 'banners', 'x2', f'{place}_v1.png')
        if not os.path.exists(p):
            kept.append(('place_tops/' + place, 'no banner'))
            continue
        why = ia.unusable(os.path.join(SPRITES, 'banners', f'{place}_v1.png'))
        if why:
            kept.append(('place_tops/' + place, why))
            continue
        im = Image.open(p).convert('RGBA')
        if im.width != 768:
            kept.append(('place_tops/' + place, f'{im.width} wide, not 768'))
            continue
        table[place] = {'width': im.width, 'height': im.height}
        record(f'ui/place_tops/{place}.png', im, f'banners/x2/{place}_v1.png',
               f'PixelLab banner, its 2x copy (install_dropins.py, {DAY})',
               how='pixellab_ui', group='ui')
    if not dry and only is None:
        with open(tops_json, 'w', encoding='utf-8', newline='\n') as fh:
            json.dump(table, fh, indent=2)
            fh.write('\n')

    # 1c, 1d. The screens, the doors and the mode tops.
    panels = json.load(open(os.path.join(UI, 'panels.json'), encoding='utf-8'))
    checks = {}
    for f in sorted(os.listdir(os.path.join(SPRITES, 'screens'))):
        m = re.match(r'(.+)_(v\d+)\.png$', f)
        if not m or m.group(2) != SCREEN_VARIANT.get(m.group(1), 'v1'):
            continue
        name = m.group(1)
        p = os.path.join(SPRITES, 'screens', f)
        old = os.path.join(UI, name + '.png')
        why = ia.unusable(p)
        if why or not os.path.exists(old):
            kept.append(('ui/' + name, why or 'no such drawing in the game'))
            continue
        im = Image.open(p)
        im = im.convert('RGBA') if 'A' in im.getbands() else im.convert('RGB')
        was = Image.open(old)
        if im.size != was.size:
            kept.append(('ui/' + name, f'{im.size} is not today\'s {was.size}'))
            continue
        if name in panels and 'left' in panels[name]:
            checks[name] = frame_check(im, panels[name])
        record(f'ui/{name}.png', im, f'screens/{f}',
               f'PixelLab screen drawing at today\'s size (install_dropins.py, {DAY})',
               how='pixellab_ui', group='ui')

    report = {'written': written, 'kept': kept, 'removed': removed, 'insets': checks}
    os.makedirs(os.path.join(ROOT, 'output'), exist_ok=True)
    json.dump(report, open(os.path.join(ROOT, 'output', 'pixellab_dropins.json'), 'w'),
              indent=1)
    if not dry:
        with open(sizes_path, 'w', encoding='utf-8', newline='\n') as fh:
            json.dump(sizes, fh, indent=1, sort_keys=True)
            fh.write('\n')
    print(f'written {len(written)}, kept {len(kept)}, old frames removed {len(removed)}')
    for k in kept:
        print('  kept', k)
    for k, v in checks.items():
        print('  insets', k, v)


def frame_check(im, insets):
    """How thick the new panel's frame is on each side, at its middle (the
    first pixel from the edge whose colour is within 24 of the face's), and
    whether panels.json's inset covers it."""
    rgba = im.convert('RGBA')
    w, h = rgba.size
    face = rgba.getpixel((w // 2, h // 2))

    def near(px):
        return px[3] > 200 and sum(abs(px[i] - face[i]) for i in range(3)) <= 24

    def run(points):
        for n, xy in enumerate(points):
            if near(rgba.getpixel(xy)):
                return n
        return None

    sides = {
        'left': run([(x, h // 2) for x in range(w // 2)]),
        'right': run([(w - 1 - x, h // 2) for x in range(w // 2)]),
        'top': run([(w // 2, y) for y in range(h // 2)]),
        'bottom': run([(w // 2, h - 1 - y) for y in range(h // 2)]),
    }
    return {s: (v, insets[s], 'ok' if v is not None and v <= insets[s] else 'CHECK')
            for s, v in sides.items()}


if __name__ == '__main__':
    main(sys.argv[1:])
