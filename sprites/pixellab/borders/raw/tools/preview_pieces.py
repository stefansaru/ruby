"""preview/borders_pieces.png: every class's pieces in a row (2x), and seam_walls.png: each wall row 4 long."""
import os, json
import numpy as np
from PIL import Image, ImageDraw, ImageFont

OUT = 'C:/Users/stefa/github/ruby/sprites/pixellab/borders/'
PREV = 'C:/Users/stefa/github/ruby/sprites/pixellab/preview/'
WALLS = ['house', 'brick', 'stone', 'log', 'plank', 'glass', 'car', 'ship', 'cave', 'castle']
WP = ['wall_row', 'cap_col', 'outer_corner', 'inner_corner', 't_join', 'end', 'door_closed', 'window']
STRIPS = list(json.load(open('strips_report.json')).keys())
SP = ['row', 'col', 'corner', 'end']
K = 2
try:
    F = ImageFont.truetype('C:/Users/stefa/github/ruby/assets/fonts/' + sorted(os.listdir('C:/Users/stefa/github/ruby/assets/fonts/'))[0], 14)
except Exception:
    F = None


def checker(w, h):
    im = Image.new('RGBA', (w, h), (196, 186, 160, 255))
    d = ImageDraw.Draw(im)
    for y in range(0, h, 16):
        for x in range(0, w, 16):
            if (x // 16 + y // 16) % 2:
                d.rectangle([x, y, x + 15, y + 15], fill=(178, 168, 142, 255))
    return im


def sheet(classes, pieces, path, label_w=150):
    cell = 64 * K + 12
    rows = [c for c in classes if os.path.exists(f'{OUT}{c}_{pieces[0]}.png')]
    W = label_w + len(pieces) * cell + 10
    H = 30 + len(rows) * cell
    im = Image.new('RGBA', (W, H), (60, 52, 46, 255))
    d = ImageDraw.Draw(im)
    for j, p in enumerate(pieces):
        d.text((label_w + j * cell, 8), p, fill=(240, 230, 210, 255), font=F)
    for i, c in enumerate(rows):
        y = 30 + i * cell
        d.text((8, y + 50), c, fill=(240, 230, 210, 255), font=F)
        for j, p in enumerate(pieces):
            x = label_w + j * cell
            im.alpha_composite(checker(64 * K, 64 * K), (x, y))
            f = f'{OUT}{c}_{p}.png'
            if os.path.exists(f):
                a = Image.open(f).convert('RGBA')
                a = a.resize((a.width * K, a.height * K), Image.NEAREST)
                if a.width > 64 * K or a.height > 64 * K:
                    a = a.crop((0, 0, min(a.width, 64 * K), min(a.height, 64 * K)))
                im.alpha_composite(a, (x, y))
    im.save(path)
    return im


a = sheet(WALLS, WP, 'pieces_walls.png')
b = sheet(STRIPS, SP, 'pieces_strips.png', label_w=170)
# one picture: walls on top, strips below in two columns of rows
half = (len(STRIPS) + 1) // 2
b1 = sheet(STRIPS[:half], SP, 'ps1.png', 170)
b2 = sheet(STRIPS[half:], SP, 'ps2.png', 170)
W = max(a.width, b1.width + b2.width)
H = a.height + max(b1.height, b2.height)
full = Image.new('RGBA', (W, H), (60, 52, 46, 255))
full.alpha_composite(a, (0, 0)); full.alpha_composite(b1, (0, a.height)); full.alpha_composite(b2, (b1.width, a.height))
os.makedirs(PREV, exist_ok=True)
full.save(PREV + 'borders_pieces.png')

# seam check: each wall row and cap 4 long
rows = [c for c in WALLS if os.path.exists(f'{OUT}{c}_wall_row.png')]
im = Image.new('RGBA', (64 * 4 * K + 40 + 12 * 4 * K * len(rows), len(rows) * 50 * K), (60, 52, 46, 255))
for i, c in enumerate(rows):
    r = np.array(Image.open(f'{OUT}{c}_wall_row.png'))
    t = Image.fromarray(np.concatenate([r] * 4, 1)); t = t.resize((t.width * K, t.height * K), Image.NEAREST)
    im.alpha_composite(t, (10, 10 + i * 50 * K))
x = 64 * 4 * K + 30
for c in rows:
    r = np.array(Image.open(f'{OUT}{c}_cap_col.png'))
    t = Image.fromarray(np.concatenate([r] * 4, 0)); t = t.resize((t.width * K, t.height * K), Image.NEAREST)
    t = t.crop((0, 0, t.width, min(t.height, im.height - 20)))
    im.alpha_composite(t, (x, 10)); x += t.width + 10
im.save('seam_walls.png')
print('ok')
