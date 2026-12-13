"""Lay the decor hills, the redrawn rowing boat and the redrawn dune into assets/art.

Owner, 2026-12-12 (input/9.jpeg, 11.jpeg; TODO.md): "9: Hills: decor hills
drawn on the floor (not clue objects) in three sizes, 1 square, 2 across, 2
down ... no cactus on a beach"; "11: redraw the rowboat: it reads as 2x2; the
oars close to its sides, within its two squares."

The decor hills (sprites/pixellab/decor/hills_<ground>_<across>x<down>_v<n>.png)
go to assets/art/decor/hills_<ground>_<across>x<down>_<n>.png: cut round what
they show and centred on a canvas of 64 art pixels a square, so they lie inside
their squares (board_decor.dart lays them). The boat and the dune are laid as
tool/pixellab/install_art.py lays every object (its `lay`), on their own
targets only, so no other drawing is touched.

    py -3 tool/pixellab/install_hills.py
"""

import glob
import json
import os
import re
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import install_art  # noqa: E402

ROOT = install_art.ROOT
SPRITES = install_art.SPRITES
ART = install_art.ART
GRID = install_art.GRID
NOTE = ('PixelLab, laid on the grid of 64 a square by '
        'tool/pixellab/install_hills.py on 2026-12-12, again on 2026-12-13 '
        '(docs/Art.md 13)')

# The redrawn objects: (source stem, target, squares across, down, flat).
# The boat left this list on 2026-12-13: it is a protected drawing now
# (docs/ArtPipeline.md 9, oars inside its two squares) and its drafts are
# gone. The dune's drafts are the redraw of 2026-12-13 (owner, input/dune.png:
# a low dune in the sand floor's colours, a driftwood trunk and a sand fence;
# tool/pixellab/sand_tones.py).
OBJECTS = [
    ('dune_v1', 'objects/dune', 1, 1, False),
    ('dune_v2', 'objects/dune_2', 1, 1, False),
]


def main():
    sizes_path = os.path.join(ART, 'sizes.json')
    sizes = json.load(open(sizes_path, encoding='utf-8'))
    files = sizes['files']

    def record(key, image, across, down, rise, src):
        files[key] = {
            'how': 'pixellab64',
            'per_square': GRID,
            'size': list(image.size),
            'squares': [across, down],
            'rise': rise,
            'source': src,
            'status': 'draft',
            'note': NOTE,
        }

    for stem, target, across, down, flat in OBJECTS:
        src = f'raw/{stem}.png'
        image = Image.open(os.path.join(SPRITES, src)).convert('RGBA')
        laid, rise = install_art.lay([image], across, down, flat)
        if laid is None:
            raise SystemExit(f'{stem}: {rise}')
        key = target + '.png'
        laid[0].save(os.path.join(ART, key), optimize=True)
        record(key, laid[0], across, down, rise, src)
        print('laid', key, laid[0].size, 'rise', rise)

    os.makedirs(os.path.join(ART, 'decor'), exist_ok=True)
    name = re.compile(r'hills_(\w+)_(\d)x(\d)_v(\d+)\.png$')
    for path in sorted(glob.glob(os.path.join(SPRITES, 'decor', 'hills_*.png'))):
        m = name.search(path)
        if m is None:
            continue
        ground, across, down, n = m.group(1), int(m.group(2)), int(m.group(3)), m.group(4)
        # No decor on the Sledge Hill (owner, 2026-12-13: its snow mounds
        # could read as the "snow pile" kind); the drafts stay.
        if ground == 'snow':
            continue
        image = Image.open(path).convert('RGBA')
        piece = image.crop(image.getchannel('A').getbbox())
        w, h = GRID * across, GRID * down
        if piece.width > w or piece.height > h:
            raise SystemExit(f'{path}: {piece.size} over {w} x {h}')
        canvas = Image.new('RGBA', (w, h), (0, 0, 0, 0))
        canvas.paste(piece, ((w - piece.width) // 2, (h - piece.height) // 2))
        key = f'decor/hills_{ground}_{across}x{down}_{n}.png'
        canvas.save(os.path.join(ART, key), optimize=True)
        record(key, canvas, across, down, 0,
               os.path.relpath(path, SPRITES).replace('\\', '/'))
        print('laid', key, piece.size)

    with open(sizes_path, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(sizes, f, indent=1, sort_keys=True)
        f.write('\n')


if __name__ == '__main__':
    main()
