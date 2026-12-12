"""preview/borders_board.png: a 6x6 board like more54/B_town_r2, assembled from the new border pieces
over today's floors: top walls see-through over the floor of the area behind (R4), bottom walls a
solid lip, open doors as gaps, closed doors drawn, nothing on the board's outer edge (R6)."""
import numpy as np
from PIL import Image, ImageDraw, ImageFont

R = 'C:/Users/stefa/github/ruby/'
TILES = R + 'sprites/pixellab/tiles/'
RAW = R + 'sprites/pixellab/raw/'
B = R + 'sprites/pixellab/borders/'
S = 64
N = 6
FACE_ALPHA = 0.5
LIP = 18

# area per square
AREA = [
    ['street'] * 6,
    ['shop', 'shop', 'kitchen', 'kitchen', 'cabin', 'cabin'],
    ['shop', 'shop', 'kitchen', 'kitchen', 'cabin', 'cabin'],
    ['shop', 'shop', 'living', 'living', 'cabin', 'cabin'],
    ['garden', 'garden', 'garden', 'lawn', 'lawn', 'lawn'],
    ['garden', 'garden', 'garden', 'lawn', 'lawn', 'lawn'],
]
FLOOR = {'street': 'cobble_v1', 'shop': 'wood_v2', 'kitchen': 'carpet_v1', 'living': 'wood_v1',
         'cabin': 'wood_v3', 'garden': 'grass_v1', 'lawn': 'grass_v2'}
MAT = {'shop': 'brick', 'kitchen': 'house', 'living': 'house', 'cabin': 'log'}
BUILDING = {'shop': 'shop', 'kitchen': 'house', 'living': 'house', 'cabin': 'cabin'}
LABEL = {'street': 'Street', 'shop': 'Shop', 'kitchen': 'Kitchen', 'living': 'Living Room',
         'cabin': 'Cabin', 'garden': 'Garden', 'lawn': 'Lawn'}


def img(p):
    return Image.open(p).convert('RGBA')


def piece(cls, name):
    return img(f'{B}{cls}_{name}.png')


board = Image.new('RGBA', (S * N, S * N))
for r in range(N):
    for c in range(N):
        board.alpha_composite(img(TILES + FLOOR[AREA[r][c]] + '.png'), (c * S, r * S))


def sprite(name, w):
    im = img(RAW + name); im = im.crop(im.getbbox())
    h = round(im.height * w / im.width)
    return im.resize((w, h), Image.NEAREST)


def put(name, r, c, w, span=1):
    sp = sprite(name, w)
    x = c * S + (S * span - sp.width) // 2
    y = r * S + S - 6 - sp.height
    board.alpha_composite(sp, (x, y))


# objects first: the walls are drawn over them (R3)
put('display_case_lying_v1.png', 2, 0, 110, 2)
put('barrel_v1.png', 3, 1, 40)
put('dining_table_v1.png', 2, 3, 56)
put('armchair_v1.png', 3, 2, 50)
put('bed_standing_v1.png', 2, 5, 56)
put('log_pile_lying_v1.png', 3, 4, 56)
put('flower_bush_v1.png', 4, 4, 50)
put('bush_v1.png', 5, 0, 52)
put('park_bench_lying_v1.png', 5, 4, 110, 2)


def seethrough(im, alpha):
    a = np.array(im).astype(float)
    a[..., 3] *= alpha
    return Image.fromarray(a.astype(np.uint8))


# what each horizontal edge (between row r-1 and r, column c) carries: (piece) for the room below
# 'row' wall, 'door' closed door, 'window', 'gap' open door. Rooms in rows 1-3.
TOP = {  # edges above a room: (r, c): piece
    (1, 0): 'gap', (1, 1): 'window', (1, 2): 'row', (1, 3): 'window', (1, 4): 'door', (1, 5): 'window',
    (3, 2): 'gap', (3, 3): 'row',      # kitchen / living room: inner wall, face in the living room
}
BOTTOM = {  # edges below a room (lip inside the room)
    (3, 0): 'door', (3, 1): 'row', (3, 2): 'row', (3, 3): 'gap', (3, 4): 'gap', (3, 5): 'row',
}
PIECE = {'row': 'wall_row', 'door': 'door_closed', 'window': 'window'}

# 1) top walls: under the face the floor of the area behind (R4), the face see-through, the cap solid
for (r, c), what in TOP.items():
    room = AREA[r][c]; mat = MAT[room]
    if what == 'gap':
        continue
    w = piece(mat, PIECE[what])
    cap = int(open(f'{B}{mat}_wall_row.md').read().split('cap_px: ')[1].split()[0])
    behind = img(TILES + FLOOR[AREA[r - 1][c]] + '.png').crop((0, 0, S, w.height))
    x, y = c * S, r * S
    board.alpha_composite(behind, (x, y))
    face = w.crop((0, cap, S, w.height))
    board.alpha_composite(seethrough(face, FACE_ALPHA), (x, y + cap))
    board.alpha_composite(w.crop((0, 0, S, cap)), (x, y))
    if what in ('door', 'window'):   # the door and the window frame stand solid in the see-through face
        plain = np.array(piece(mat, 'wall_row')).astype(int)
        wa = np.array(w)
        m = (np.abs(wa.astype(int) - plain).sum(axis=2) > 40) & (wa[..., 3] > 0)
        solid = wa.copy(); solid[~m] = 0
        board.alpha_composite(Image.fromarray(solid), (x, y))

# 2) bottom lips: solid, LIP px inside the room
for (r, c), what in BOTTOM.items():
    if what == 'gap':
        continue
    mat = MAT[AREA[r][c]]
    w = piece(mat, PIECE[what])
    cap = int(open(f'{B}{mat}_wall_row.md').read().split('cap_px: ')[1].split()[0])
    if what == 'door':
        lip = w.crop((0, w.height - LIP, S, w.height))           # the door's lower part, shut, in the lip
        lip.alpha_composite(w.crop((0, 0, S, cap)), (0, 0))
    else:
        lip = Image.new('RGBA', (S, LIP))
        lip.alpha_composite(w.crop((0, w.height - (LIP - cap), S, w.height)), (0, cap))
        lip.alpha_composite(w.crop((0, 0, S, cap)), (0, 0))
    board.alpha_composite(lip, (c * S, (r + 1) * S - LIP))

# 3) side caps on vertical lines between two rooms of different buildings: split, half each side
for r in range(1, 4):
    for c in range(1, N):
        a, b = AREA[r][c - 1], AREA[r][c]
        if a == b or a not in MAT or b not in MAT:
            continue
        x = c * S
        for side, room in (('l', a), ('r', b)):
            cp = piece(MAT[room], 'cap_col')
            half = max(3, cp.width // 2 + 1)
            part = cp.crop((0, 0, half, S)) if side == 'l' else cp.crop((cp.width - half, 0, cp.width, S))
            board.alpha_composite(part, (x - half if side == 'l' else x, r * S))

# 4) a strip on the line between the two lawns (same ground: a low dry-stone wall, Q3 option c)
col = img(B + 'low_stone_wall_col.png')
end = img(B + 'low_stone_wall_end.png')
x = 3 * S - col.width // 2
for r in (4, 5):
    board.alpha_composite(col, (x, r * S))

# 2x, numbers and labels
K = 2
M = 40
big = board.resize((S * N * K, S * N * K), Image.NEAREST)
out = Image.new('RGBA', (S * N * K + 2 * M, S * N * K + 2 * M + 30), (242, 233, 214, 255))
out.alpha_composite(big, (M, M + 30))
d = ImageDraw.Draw(out)
try:
    f = ImageFont.truetype(R + 'assets/fonts/' + __import__('os').listdir(R + 'assets/fonts/')[0], 15)
except Exception:
    f = None
d.text((M, 8), 'borders from the PixelLab pieces (brick shop, plaster house, log cabin; a dry-stone wall between the lawns)',
       fill=(52, 40, 34, 255), font=f)
seen = set()
for r in range(N):
    for c in range(N):
        a = AREA[r][c]
        if a in seen:
            continue
        seen.add(a)
        x, y = M + c * S * K + 8, M + 30 + r * S * K + (6 if r != 1 else 84) + (0 if a not in ('living',) else 70)
        t = LABEL[a]
        bb = d.textbbox((x, y), t, font=f)
        d.rectangle([bb[0] - 4, bb[1] - 3, bb[2] + 4, bb[3] + 3], fill=(52, 40, 34, 235))
        d.text((x, y), t, fill=(250, 244, 228, 255), font=f)
for i in range(N):
    d.text((M // 2 - 4, M + 30 + i * S * K + S * K // 2 - 8), str(i + 1), fill=(52, 40, 34, 255), font=f)
    d.text((M + i * S * K + S * K // 2 - 4, M + 30 + S * N * K + 10), str(i + 1), fill=(52, 40, 34, 255), font=f)
out.save(R + 'sprites/pixellab/preview/borders_board.png')
print('ok')
