"""Contact sheets of the border pictures (test/widgets/border_shots_test.dart).

Reads <folder>/borders/*_old.png and *_new.png and writes, into <folder>:
pairs/<name>.png (the old board and the new side by side, full size) and
sheet_<mode>.png (every pair of the mode, small, labelled), and sheet.png (all).
Run: python tool/pixellab/border_sheet.py output/scratch/more68
"""
import glob
import os
import sys

from PIL import Image, ImageDraw

BG = (243, 233, 210)
INK = (60, 48, 36)


def pair(folder, name):
    a = Image.open(os.path.join(folder, 'borders', name + '_old.png')).convert('RGB')
    b = Image.open(os.path.join(folder, 'borders', name + '_new.png')).convert('RGB')
    im = Image.new('RGB', (a.width + b.width + 16, max(a.height, b.height) + 28), BG)
    d = ImageDraw.Draw(im)
    d.text((4, 4), name + '   (left: before, right: with the borders)', fill=INK)
    im.paste(a, (0, 28))
    im.paste(b, (a.width + 16, 28))
    return im


def sheet(images, names, width=6, cell=520):
    rows = (len(images) + width - 1) // width
    out = Image.new('RGB', (width * cell, rows * (cell // 2 + 24)), BG)
    d = ImageDraw.Draw(out)
    for i, (im, name) in enumerate(zip(images, names)):
        scale = min((cell - 8) / im.width, (cell // 2 - 4) / im.height)
        small = im.resize((int(im.width * scale), int(im.height * scale)), Image.LANCZOS)
        x, y = (i % width) * cell, (i // width) * (cell // 2 + 24)
        out.paste(small, (x + 4, y + 20))
        d.text((x + 4, y + 4), name[:70], fill=INK)
    return out


def main():
    folder = sys.argv[1]
    names = sorted({os.path.basename(f)[:-8] for f in glob.glob(os.path.join(folder, 'borders', '*_old.png'))})
    os.makedirs(os.path.join(folder, 'pairs'), exist_ok=True)
    by_mode = {}
    for n in names:
        im = pair(folder, n)
        im.save(os.path.join(folder, 'pairs', n + '.png'))
        by_mode.setdefault(n.split('_')[0], []).append((im, n))
    every = []
    for mode, items in sorted(by_mode.items()):
        sheet([i for i, _ in items], [n for _, n in items]).save(os.path.join(folder, f'sheet_{mode}.png'))
        every += items
    sheet([i for i, _ in every], [n for _, n in every], width=8, cell=400).save(os.path.join(folder, 'sheet.png'))
    print(len(names), 'pairs')


if __name__ == '__main__':
    main()
