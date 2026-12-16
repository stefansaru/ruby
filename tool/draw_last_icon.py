"""Draws assets/art/ui/mark_last.png (owner, 2026-12-16; APP-GAM-012): the
mark of the case last played, left half done, in the lists: a magnifying
glass over a question mark, 32 x 32 art pixels drawn 4 x 4 in the bar icons'
ink and the question mark of `mark_started` (tool/draw_started_icon.py), the
glass in the board magnifier's brass and wood. Drawn by the agent until the
owner's own exists. Usage: py -3 tool/draw_last_icon.py <out.png>"""
import sys

from PIL import Image

K = (18, 4, 3, 255)        # the icons' ink
B = (222, 168, 52, 255)    # the brass of the ring
H = (250, 216, 120, 255)   # its light
R = (164, 112, 30, 255)    # its shade
G = (214, 236, 242, 255)   # the glass
L = (255, 255, 255, 255)   # a glint on it
W = (120, 74, 40, 255)     # the wood (the question mark, the handle)
D = (84, 50, 26, 255)      # its shade
N = 32
px = [[None] * N for _ in range(N)]


def put(x, y, c):
    if 0 <= x < N and 0 <= y < N:
        px[y][x] = c


# The question mark behind, as in mark_started.
QUESTION = [
    '..KKKKKKKK..',
    '.KFFFFFFFFK.',
    'KFFFSSSSFFFK',
    'KFFK....KFFK',
    'KKK.....KFFK',
    '........KFFK',
    '.......KFFSK',
    '......KFFSK.',
    '.....KFFSK..',
    '....KFFSK...',
    '....KFFK....',
    '....KFFK....',
    '....KKKK....',
    '............',
    '....KKKK....',
    '....KFFK....',
    '....KFSK....',
    '....KKKK....',
]
for dy, row in enumerate(QUESTION):
    for dx, ch in enumerate(row):
        if ch != '.':
            put(4 + dx, 1 + dy, {'K': K, 'F': W, 'S': D}[ch])

# The magnifying glass in front, at the lower right: a brass ring round a
# pale glass, lit at its top left, and a wooden handle down to the corner.
CX, CY = 18.5, 17.5
for y in range(N):
    for x in range(N):
        d = ((x - CX) ** 2 + (y - CY) ** 2) ** 0.5
        if d <= 5.0:
            put(x, y, G)
        elif d <= 7.2:
            # Light at the top left, shade at the bottom right.
            side = (x - CX) + (y - CY)
            put(x, y, H if side < -4 else R if side > 4 else B)
        elif d <= 8.2:
            put(x, y, K)
# A glint on the glass.
for x, y in ((15, 15), (16, 14), (15, 16), (17, 14)):
    put(x, y, L)
# The handle, two pixels wide with its shade, from the ring to the corner.
for i in range(6):
    x, y = 24 + i, 24 + i
    if px[y][x] is None or px[y][x] == K:
        put(x, y, W)
    put(x + 1, y, W)
    put(x, y + 1, D)
    put(x + 1, y + 1, D)

# An ink rim round the whole, as every icon.
grow = [(x, y) for y in range(N) for x in range(N) if px[y][x] is None and any(
    0 <= x + dx < N and 0 <= y + dy < N and px[y + dy][x + dx] not in (None, K)
    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))]
for x, y in grow:
    px[y][x] = K

img = Image.new('RGBA', (N, N), (0, 0, 0, 0))
for y in range(N):
    for x in range(N):
        if px[y][x]:
            img.putpixel((x, y), px[y][x])
img.resize((N * 4, N * 4), Image.NEAREST).save(sys.argv[1])
