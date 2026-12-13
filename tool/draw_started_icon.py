"""Draws assets/art/ui/mark_started.png (owner, 2026-12-13; APP-GAM-012):
the mark of a case left half done in the lists, an hourglass over a question
mark, 32 x 32 art pixels drawn 4 x 4 in the bar icons' ink and cream with
the sand in amber. Usage: py -3 tool/draw_started_icon.py <out.png>"""
import sys

from PIL import Image

K = (18, 4, 3, 255)        # the icons' ink
F = (246, 225, 182, 255)   # their cream
S = (214, 186, 140, 255)   # their shade
G = (196, 226, 236, 255)   # the glass
A = (226, 160, 58, 255)    # the sand
W = (120, 74, 40, 255)     # the wood of the frame
D = (84, 50, 26, 255)      # its shade
N = 32
px = [[None] * N for _ in range(N)]


def put(x, y, c):
    if 0 <= x < N and 0 <= y < N:
        px[y][x] = c


def rect(x0, y0, x1, y1, c):
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            put(x, y, c)


# The question mark behind, in the frame's wood with an ink rim: a hook and
# a dot, the hourglass standing over its stem.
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
            put(6 + dx, 1 + dy, {'K': K, 'F': W, 'S': D}[ch])

# The hourglass in front, at the lower right: two wooden bars and two glass
# bulbs, the sand gathering in the lower one.
X0, Y0 = 14, 11
rect(X0, Y0, X0 + 14, Y0 + 2, K)
rect(X0 + 1, Y0 + 1, X0 + 13, Y0 + 1, S)
rect(X0, Y0 + 17, X0 + 14, Y0 + 19, K)
rect(X0 + 1, Y0 + 18, X0 + 13, Y0 + 18, S)
# The bulbs, row by row: half-widths from the top bar to the bottom bar.
half = [6, 6, 5, 4, 3, 2, 1, 1, 2, 3, 4, 5, 6, 6]
mid = X0 + 7
for i, h in enumerate(half):
    y = Y0 + 3 + i
    put(mid - h - 1, y, K)
    put(mid + h + 1, y, K)
    for x in range(mid - h, mid + h + 1):
        put(x, y, G)
# The sand: a little left above, a heap below, a thread between.
for i, h in enumerate(half):
    y = Y0 + 3 + i
    if i in (4, 5):
        for x in range(mid - h + 1, mid + h):
            put(x, y, A)
    if i >= 10:
        heap = h - (13 - i) + 1 if i < 13 else h
        for x in range(mid - heap, mid + heap + 1):
            put(x, y, A)
for y in range(Y0 + 9, Y0 + 13):
    put(mid, y, A)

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
