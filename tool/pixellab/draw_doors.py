"""The closed doors of the walls, one kind per place (docs/Borders.md 9, round 4).

Owner, 2026-12-13, on the mockups of output/scratch/more71/doors.png: "Doors B": an open
door is a plain gap, a closed door a full-width door in its opening, "a door kind per
place (house panel, shop glass, barn plank, castle arched oak, train sliding, ship
hatch...)". Drawn with Pillow (no generation spent), front-on, at the board's 64 art
pixels a square: each door is 56 x 24 (the opening of a door, 4 to 60 of a square's 64,
and the face of an outer wall under its cap, 24 of the wall's 29). The board draws a
door standing on the wall's foot and cuts what is taller than the wall's face (an
inner wall's face is 14). No black line: every outline is the door's own darkest step.

    py -3 tool/pixellab/draw_doors.py          writes assets/art/borders/door_<kind>.png

Kinds: panel (plaster houses), shop (brick: shops, cafes, schools, hotels), oak (the
stations' stone halls), plank (log cabins), barn (plank barns and kiosks), glass (the
greenhouse), hatch (ships), cave (a cave's rough door), castle (arched oak), sliding
(train cars).
"""

from __future__ import annotations

import os

from PIL import Image, ImageDraw

W, H = 56, 24
OUT = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'art', 'borders')


def rgb(h: str) -> tuple[int, int, int, int]:
    h = h.lstrip('#')
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16), 255)


def new() -> tuple[Image.Image, ImageDraw.ImageDraw]:
    im = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    return im, ImageDraw.Draw(im)


def box(d: ImageDraw.ImageDraw, x0, y0, x1, y1, fill, edge=None):
    """A rectangle from (x0, y0) to (x1, y1) inclusive, its edge one step darker."""
    d.rectangle([x0, y0, x1, y1], fill=rgb(fill))
    if edge:
        d.rectangle([x0, y0, x1, y1], outline=rgb(edge))


def leaf_panels(d, x0, x1, wood, dark, light, knob_at=None, knob='#D8B048'):
    """One panelled leaf from x0 to x1: two recessed panels, a knob."""
    box(d, x0, 0, x1, H - 1, wood, dark)
    # Two panels, upper and lower, each a light top-left and a dark bottom-right.
    for (py0, py1) in ((3, 10), (13, H - 4)):
        d.rectangle([x0 + 3, py0, x1 - 3, py1], fill=rgb(dark))
        d.rectangle([x0 + 4, py0 + 1, x1 - 3, py1], fill=rgb(light))
        d.rectangle([x0 + 4, py0 + 1, x1 - 4, py1 - 1], fill=rgb(wood))
    if knob_at is not None:
        d.rectangle([knob_at, 11, knob_at + 1, 12], fill=rgb(knob))


def panel() -> Image.Image:
    im, d = new()
    wood, dark, light = '#93602F', '#5C3A1A', '#B57C44'
    leaf_panels(d, 0, 27, wood, dark, light, knob_at=24)
    leaf_panels(d, 28, 55, wood, dark, light, knob_at=30)
    return im


def shop() -> Image.Image:
    im, d = new()
    frame, edge, glass, shine = '#E6E2D8', '#8E8A80', '#8FC4D8', '#D2EEF6'
    for x0, x1 in ((0, 27), (28, 55)):
        box(d, x0, 0, x1, H - 1, frame, edge)
        d.rectangle([x0 + 3, 2, x1 - 3, H - 5], fill=rgb(glass))
        d.rectangle([x0 + 3, 2, x1 - 3, 2], fill=rgb('#6E9CB0'))
        # A diagonal shine.
        for k in range(6):
            d.point((x0 + 6 + k, 4 + k), fill=rgb(shine))
            d.point((x0 + 7 + k, 4 + k), fill=rgb(shine))
        d.rectangle([x0 + 3, H - 4, x1 - 3, H - 2], fill=rgb('#B8B4AA'))
    # Push bars by the meeting stiles.
    d.rectangle([22, 10, 25, 11], fill=rgb('#7E7A72'))
    d.rectangle([30, 10, 33, 11], fill=rgb('#7E7A72'))
    return im


def oak() -> Image.Image:
    im, d = new()
    wood, dark, light = '#2F5A3C', '#1E3A28', '#467A55'
    for x0, x1, k in ((0, 27, 24), (28, 55, 30)):
        box(d, x0, 0, x1, H - 1, wood, dark)
        d.rectangle([x0 + 3, 2, x1 - 3, 8], fill=rgb('#8FC4D8'))
        d.rectangle([x0 + 3, 2, x1 - 3, 2], fill=rgb('#5E8EA4'))
        d.line([(x0 + 3 + (x1 - x0 - 6) // 2, 2), (x0 + 3 + (x1 - x0 - 6) // 2, 8)], fill=rgb(light))
        d.rectangle([x0 + 3, 11, x1 - 3, H - 4], fill=rgb(dark))
        d.rectangle([x0 + 4, 12, x1 - 4, H - 5], fill=rgb(light))
        d.rectangle([x0 + 5, 13, x1 - 4, H - 5], fill=rgb(wood))
        d.rectangle([k, 10, k + 1, 11], fill=rgb('#D8B048'))
    return im


def plank() -> Image.Image:
    im, d = new()
    woods = ('#8A5A30', '#7C5029', '#946437')
    dark = '#4E3018'
    for i, x in enumerate(range(0, W, 7)):
        d.rectangle([x, 0, min(x + 6, W - 1), H - 1], fill=rgb(woods[i % 3]))
        d.line([(x, 0), (x, H - 1)], fill=rgb(dark))
    d.rectangle([0, 0, W - 1, H - 1], outline=rgb(dark))
    # Ledges and a brace.
    d.rectangle([1, 4, W - 2, 6], fill=rgb('#6A4222'))
    d.rectangle([1, H - 7, W - 2, H - 5], fill=rgb('#6A4222'))
    d.line([(3, H - 7), (W - 4, 6)], fill=rgb('#6A4222'), width=3)
    # Iron hinges and a latch.
    for y in (4, H - 7):
        d.rectangle([1, y + 1, 9, y + 1], fill=rgb('#3E3A36'))
    d.rectangle([W - 6, 11, W - 4, 13], fill=rgb('#3E3A36'))
    return im


def barn() -> Image.Image:
    im, d = new()
    plank_c, seam, frame, frame_dark = '#8C7A66', '#6A5A4A', '#E2DACB', '#A89E8E'
    for x0, x1 in ((0, 27), (28, 55)):
        d.rectangle([x0, 0, x1, H - 1], fill=rgb(plank_c))
        for x in range(x0 + 4, x1, 5):
            d.line([(x, 0), (x, H - 1)], fill=rgb(seam))
        d.rectangle([x0, 0, x1, H - 1], outline=rgb(frame_dark))
        d.rectangle([x0 + 1, 1, x1 - 1, H - 2], outline=rgb(frame))
        d.line([(x0 + 2, 2), (x1 - 2, H - 3)], fill=rgb(frame), width=2)
        d.line([(x1 - 2, 2), (x0 + 2, H - 3)], fill=rgb(frame), width=2)
    return im


def glass() -> Image.Image:
    im, d = new()
    frame, edge, pane = '#F4F4EE', '#A8AEA6', '#C6E8EE'
    for x0, x1 in ((0, 27), (28, 55)):
        box(d, x0, 0, x1, H - 1, frame, edge)
        mid = (x0 + x1) // 2
        for (a, b) in ((x0 + 2, mid - 1), (mid + 1, x1 - 2)):
            for (c, e) in ((2, 10), (12, H - 3)):
                d.rectangle([a, c, b, e], fill=rgb(pane))
                d.point((a + 1, c + 1), fill=rgb('#FFFFFF'))
    return im


def hatch() -> Image.Image:
    im, d = new()
    steel, dark, light, rivet = '#98A2A8', '#5E686E', '#C6CED2', '#6E787E'
    d.rounded_rectangle([2, 0, W - 3, H - 1], radius=5, fill=rgb(steel), outline=rgb(dark))
    d.rounded_rectangle([5, 2, W - 6, H - 3], radius=4, outline=rgb(light))
    for x in range(6, W - 6, 6):
        d.point((x, 1), fill=rgb(rivet))
        d.point((x, H - 2), fill=rgb(rivet))
    # The wheel in the middle.
    cx, cy = W // 2, H // 2
    d.ellipse([cx - 6, cy - 6, cx + 6, cy + 6], outline=rgb(dark), width=2)
    d.line([(cx - 6, cy), (cx + 6, cy)], fill=rgb(dark))
    d.line([(cx, cy - 6), (cx, cy + 6)], fill=rgb(dark))
    d.rectangle([cx - 1, cy - 1, cx + 1, cy + 1], fill=rgb('#4A5258'))
    # The dogs (clamps) at the sides.
    for x in (6, W - 9):
        d.rectangle([x, cy - 2, x + 2, cy + 2], fill=rgb(dark))
    return im


def arched(wood, dark, band, stud, surround=None) -> Image.Image:
    im, d = new()
    if surround:
        d.rectangle([0, 6, W - 1, H - 1], fill=rgb(surround[0]))
        d.pieslice([0, 0, W - 1, 22], 180, 360, fill=rgb(surround[0]))
        for x in range(0, W, 7):
            d.line([(x, 8), (x, H - 1)], fill=rgb(surround[1]))
        inset = 4
    else:
        inset = 0
    x0, x1 = inset, W - 1 - inset
    d.rectangle([x0, 8, x1, H - 1], fill=rgb(wood))
    d.pieslice([x0, inset, x1, 16 + inset], 180, 360, fill=rgb(wood))
    for x in range(x0 + 5, x1, 6):
        d.line([(x, 2 + inset), (x, H - 1)], fill=rgb(dark))
    for y in (10, H - 5):
        d.rectangle([x0, y, x1, y + 1], fill=rgb(band))
        for x in range(x0 + 3, x1, 6):
            d.point((x, y), fill=rgb(stud))
    d.arc([x0, inset, x1, 16 + inset], 180, 360, fill=rgb(dark))
    d.line([(x0, 8), (x0, H - 1)], fill=rgb(dark))
    d.line([(x1, 8), (x1, H - 1)], fill=rgb(dark))
    d.rectangle([W // 2 + 4, 14, W // 2 + 5, 16], fill=rgb('#C8A048'))
    return im


def cave() -> Image.Image:
    return arched('#6C4828', '#45301A', '#4A4642', '#7A7670')


def castle() -> Image.Image:
    return arched('#7A4E28', '#4E3018', '#3E3A36', '#8A8680', surround=('#8E8A80', '#6E6A62'))


def sliding() -> Image.Image:
    im, d = new()
    body, dark, light, win = '#C4C8CC', '#7E848A', '#E2E6E8', '#4C78A8'
    for x0, x1 in ((0, 27), (28, 55)):
        box(d, x0, 0, x1, H - 1, body, dark)
        d.line([(x0 + 1, 1), (x1 - 1, 1)], fill=rgb(light))
        d.rectangle([x0 + 4, 3, x1 - 4, 10], fill=rgb(win))
        d.rectangle([x0 + 4, 3, x1 - 4, 3], fill=rgb('#2E5480'))
        d.point((x0 + 6, 5), fill=rgb('#A8C8E8'))
        d.point((x0 + 7, 5), fill=rgb('#A8C8E8'))
    # The rubber seal where the leaves meet, and the step plate.
    d.line([(27, 0), (27, H - 1)], fill=rgb('#3E4246'))
    d.line([(28, 0), (28, H - 1)], fill=rgb('#3E4246'))
    d.rectangle([0, H - 3, W - 1, H - 1], fill=rgb('#9EA4AA'))
    return im


KINDS = {
    'panel': panel,
    'shop': shop,
    'oak': oak,
    'plank': plank,
    'barn': barn,
    'glass': glass,
    'hatch': hatch,
    'cave': cave,
    'castle': castle,
    'sliding': sliding,
}


def main() -> None:
    os.makedirs(OUT, exist_ok=True)
    for name, draw in KINDS.items():
        im = draw()
        assert im.size == (W, H)
        im.save(os.path.join(OUT, f'door_{name}.png'))
        print(f'door_{name}.png')


if __name__ == '__main__':
    main()
