"""The engines' noses two squares wide (owner, 2026-12-13, 14.jpeg: "Please use 2-wide engines").

The noses heading up and down the board (`wide/train_nose_n`, `_s`, in today's look, the
vintage and the storybook) were 49 art pixels wide on a 128 x 117 canvas: a narrow
body over one square of the engine's two (docs/Art.md 17, the drafts' own issue: "heading
n should lie across two squares (128x64)"). Redrawn by PixelLab create_1_direction_object
(128, three calls, 30 generations; drafts in sprites/pixellab/raw/train_nose_wide_*), then
here with Pillow: the chosen candidate scaled by nearest neighbour to 118 art pixels wide
(the car's shell is 122), its front end cut to 128 x 64, the nose's own line; the other
heading is the same drawing turned half round (the storybook's heading up is today's, its
candidate being the engine's face with a wreath that would hang upside down).

    py -3 tool/pixellab/wide_noses.py
"""

from __future__ import annotations

import json
import os

from PIL import Image

ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
RAW = os.path.join(ROOT, 'sprites', 'pixellab', 'raw')
# The look, its candidate, and where its front is in the drawing.
CHOSEN = (
    ('', 'today_c3', 'bottom'),
    ('vintage/', 'vintage_c2', 'top'),
    ('storybook/', 'storybook_c1', 'bottom'),
)
WIDE = 118


def main() -> None:
    for look, name, front in CHOSEN:
        im = Image.open(os.path.join(RAW, f'train_nose_wide_{name}.png')).convert('RGBA')
        im = im.crop(im.getbbox())
        scale = WIDE / im.width
        im = im.resize((WIDE, round(im.height * scale)), Image.NEAREST)
        part = im.crop((0, im.height - 64, WIDE, im.height)) if front == 'bottom' else im.crop((0, 0, WIDE, 64))
        out = Image.new('RGBA', (128, 64), (0, 0, 0, 0))
        out.paste(part, ((128 - WIDE) // 2, 0))
        heading_down = out if front == 'bottom' else out.rotate(180)
        heading_up = heading_down.rotate(180)
        d = os.path.join(ROOT, 'assets', 'art', look, 'wide')
        if look == 'storybook/':
            # Its candidate is the engine's face (a lamp over a wreath): turned
            # half round for heading up, the wreath would hang upside down. Heading
            # up it takes today's red nose, which its red matches.
            heading_up = Image.open(os.path.join(ROOT, 'assets', 'art', 'wide', 'train_nose_n.png'))
        heading_up.save(os.path.join(d, 'train_nose_n.png'))
        heading_down.save(os.path.join(d, 'train_nose_s.png'))
        sizes_path = os.path.join(ROOT, 'assets', 'art', 'sizes.json')
        with open(sizes_path, encoding='utf-8') as f:
            sizes = json.load(f)
        for way in ('n', 's'):
            sizes['files'][f'{look}wide/train_nose_{way}.png'] = {
                'how': 'pixellab64',
                'note': 'PixelLab, two squares wide, cut by tool/pixellab/wide_noses.py on '
                '2026-12-13 (docs/Borders.md 9: "Please use 2-wide engines")',
                'per_square': 64,
                'rise': 0,
                'size': [128, 64],
                'source': f'raw/train_nose_wide_{name}.png',
                'squares': [2, 1],
                'status': 'draft',
            }
        with open(sizes_path, 'w', encoding='utf-8', newline='\n') as f:
            json.dump(sizes, f, indent=1, ensure_ascii=False)
            f.write('\n')
        print(look or 'today', 'done')


if __name__ == '__main__':
    main()
