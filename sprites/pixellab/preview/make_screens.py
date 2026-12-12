"""Finish the screen pieces and draw preview/screens.png.

Run from the repo root: python sprites/pixellab/preview/make_screens.py

Each raw PixelLab picture (sprites/pixellab/screens/raw/<id>_v<n>.png, made by
create_image_pixflux from today's file as init image, opaque) is cut to today's size and
given today's alpha channel, so its transparent margins and corners are exactly today's
and the nine-slice insets of panels.json still hold. The finished drop-in copies go to
sprites/pixellab/screens/<id>_v<n>.png. paper_v<n>.png is already made seamless by
surroundings/make_seamless.py. The preview puts today's piece beside each new one, on a
grey ground, at 2x, and under it a 3 x 2 tiling of the paper.
"""
import os

from PIL import Image, ImageDraw

ROOT = os.getcwd()
UI = os.path.join(ROOT, 'assets/art/ui')
SCR = os.path.join(ROOT, 'sprites/pixellab/screens')
RAW = os.path.join(SCR, 'raw')
OUT = os.path.join(ROOT, 'sprites/pixellab/preview/screens.png')

IDS = ['panel_bar', 'panel_button', 'panel_button_pressed', 'panel_card', 'panel_card_done',
       'panel_card_selected', 'panel_hint', 'panel_solved', 'panel_tab', 'panel_tab_selected',
       'door_detective', 'door_cats', 'door_christmas', 'top_cat', 'top_christmas_snow']


def finish(pid, v):
    raw = os.path.join(RAW, f'{pid}_v{v}.png')
    if not os.path.exists(raw):
        return None
    old = Image.open(os.path.join(UI, pid + '.png')).convert('RGBA')
    new = Image.open(raw).convert('RGBA').crop((0, 0, old.width, old.height))
    new.putalpha(old.getchannel('A'))
    new.save(os.path.join(SCR, f'{pid}_v{v}.png'))
    return new


def x2(im):
    return im.resize((im.width * 2, im.height * 2), Image.NEAREST)


rows = []
for pid in IDS:
    old = Image.open(os.path.join(UI, pid + '.png')).convert('RGBA')
    news = [n for n in (finish(pid, 1), finish(pid, 2)) if n is not None]
    rows.append((pid, [old] + news))

paper_old = Image.open(os.path.join(UI, 'paper.png')).convert('RGBA')
papers = [paper_old] + [Image.open(os.path.join(SCR, f'paper_v{v}.png')).convert('RGBA')
                        for v in (1, 2) if os.path.exists(os.path.join(SCR, f'paper_v{v}.png'))]

GAP = 16
blocks = []
for pid, ims in rows:
    w = sum(x2(i).width + GAP for i in ims)
    h = max(x2(i).height for i in ims) + 20
    b = Image.new('RGB', (w, h), (170, 170, 170))
    d = ImageDraw.Draw(b)
    d.text((2, 2), f'{pid}: today | v1 (init strength 180) | v2 (strength 110)', fill=(20, 20, 20))
    x = 0
    for i in ims:
        j = x2(i)
        b.paste(j, (x, 18), j)
        x += j.width + GAP
    blocks.append(b)
# paper: 3 x 2 tiles of each, at 1x (so the repeat shows)
pb = []
for p in papers:
    t = Image.new('RGB', (p.width * 3, p.height * 2))
    for a in range(3):
        for c in range(2):
            t.paste(p, (a * p.width, c * p.height))
    pb.append(t)
w = sum(t.width + GAP for t in pb)
b = Image.new('RGB', (w, pb[0].height + 20), (170, 170, 170))
ImageDraw.Draw(b).text((2, 2), 'paper (tiled 3 x 2, at 1x): today | v1 | v2', fill=(20, 20, 20))
x = 0
for t in pb:
    b.paste(t, (x, 18))
    x += t.width + GAP
blocks.append(b)

# two columns
half = (len(blocks) + 1) // 2
cols = [blocks[:half], blocks[half:]]
cw = [max(b.width for b in c) for c in cols]
ch = [sum(b.height + 8 for b in c) for c in cols]
sheet = Image.new('RGB', (cw[0] + cw[1] + 24, max(ch)), (120, 120, 120))
x = 0
for k, c in enumerate(cols):
    y = 0
    for b in c:
        sheet.paste(b, (x, y))
        y += b.height + 8
    x += cw[k] + 24
sheet.save(OUT)
print(OUT, sheet.size)
