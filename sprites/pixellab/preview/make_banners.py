"""Preview sheet: today's place top above its two new PixelLab banners (shown at 2x).

Run from the repo root: python sprites/pixellab/preview/make_banners.py
Writes sprites/pixellab/preview/banners.png and the 2x drop-in copies
sprites/pixellab/banners/x2/<id>_v<n>.png (768 wide, nearest neighbour).
"""
import json
import os

from PIL import Image, ImageDraw

ROOT = os.getcwd()
TOPS = os.path.join(ROOT, 'assets/art/ui/place_tops')
NEW = os.path.join(ROOT, 'sprites/pixellab/banners')
X2 = os.path.join(NEW, 'x2')
OUT = os.path.join(ROOT, 'sprites/pixellab/preview/banners.png')

os.makedirs(X2, exist_ok=True)
ids = sorted(json.load(open(os.path.join(TOPS, 'place_tops.json'))))
W = 768
cols = 2
rows_per_col = (len(ids) + cols - 1) // cols
blocks = []
for pid in ids:
    old = Image.open(os.path.join(TOPS, pid + '.png')).convert('RGBA')
    news = []
    for v in (1, 2):
        p = os.path.join(NEW, f'{pid}_v{v}.png')
        if os.path.exists(p):
            im = Image.open(p).convert('RGBA')
            im = im.resize((im.width * 2, im.height * 2), Image.NEAREST)
            im.save(os.path.join(X2, f'{pid}_v{v}.png'))
            news.append(im)
    h = 18 + old.height + sum(n.height + 4 for n in news) + 14
    b = Image.new('RGB', (W, h), (238, 228, 205))
    d = ImageDraw.Draw(b)
    d.text((4, 3), f'{pid}: today {old.width}x{old.height} / new v1, v2 (384 wide, at 2x)',
           fill=(60, 40, 30))
    y = 18
    b.paste(old, (0, y), old)
    y += old.height + 4
    for n in news:
        b.paste(n, (0, y), n)
        y += n.height + 4
    blocks.append(b)

colh = []
for c in range(cols):
    colh.append(sum(b.height for b in blocks[c * rows_per_col:(c + 1) * rows_per_col]))
sheet = Image.new('RGB', (W * cols + 16 * (cols - 1), max(colh)), (90, 70, 60))
for c in range(cols):
    y = 0
    for b in blocks[c * rows_per_col:(c + 1) * rows_per_col]:
        sheet.paste(b, (c * (W + 16), y))
        y += b.height
sheet.save(OUT)
print(OUT, sheet.size)
