"""fetch.py <name> <kind: tiles|obj> <id_or_base_url> [n]
tiles: downloads tile_0..15 from the storage base; obj: urls passed in a file.
Writes sprites/pixellab/borders/raw/<name>/<i>.png and a contact sheet <name>_sheet.png (4x, on grey, numbered)."""
import sys, os, urllib.request
from PIL import Image, ImageDraw

R = 'C:/Users/stefa/github/ruby/sprites/pixellab/borders/raw/'
name, kind, src = sys.argv[1], sys.argv[2], sys.argv[3]
out = R + name + '/'
os.makedirs(out, exist_ok=True)
if kind == 'tiles':
    urls = [f'{src}/tile_{i}.png' for i in range(16)]
else:
    urls = [l.strip() for l in open(src) if l.strip()]
ims = []
for i, u in enumerate(urls):
    p = out + f'{i}.png'
    if not os.path.exists(p):
        req = urllib.request.Request(u, headers={'User-Agent': 'Mozilla/5.0'})
        try:
            data = urllib.request.urlopen(req, timeout=60).read()
        except Exception as e:
            print('fail', i, e); continue
        open(p, 'wb').write(data)
    ims.append((i, Image.open(p).convert('RGBA')))
K = 3
w = max(im.width for _, im in ims); h = max(im.height for _, im in ims)
cols = 4
rows = (len(ims) + cols - 1) // cols
sheet = Image.new('RGBA', (cols * (w * K + 10) + 10, rows * (h * K + 24) + 10), (90, 90, 100, 255))
d = ImageDraw.Draw(sheet)
for n, (i, im) in enumerate(ims):
    x = 10 + (n % cols) * (w * K + 10); y = 10 + (n // cols) * (h * K + 24)
    # checker behind to show transparency
    for cy in range(0, h * K, 12):
        for cx in range(0, w * K, 12):
            if (cx // 12 + cy // 12) % 2:
                d.rectangle([x + cx, y + 14 + cy, x + min(cx + 11, w * K - 1), y + 14 + min(cy + 11, h * K - 1)], fill=(110, 110, 120, 255))
    sheet.alpha_composite(im.resize((im.width * K, im.height * K), Image.NEAREST), (x, y + 14))
    d.text((x, y), str(i), fill=(255, 255, 0, 255))
sheet.save(R + name + '_sheet.png')
print('ok', len(ims), R + name + '_sheet.png')
