"""Draws assets/art/ui/icon_book.png (owner, 2026-12-13; APP-UX-036): one
closed book in the bar icons' style, 32 x 32 art pixels drawn 4 x 4 in the
filter icon's three colours. Usage: py -3 tool/draw_book_icon.py <out.png>"""
import sys
from PIL import Image

K = (18, 4, 3, 255)
F = (246, 225, 182, 255)
S = (214, 186, 140, 255)
N = 32
px = [[None] * N for _ in range(N)]


def rect(x0, y0, x1, y1, fill, line=K):
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            edge = x in (x0, x1) or y in (y0, y1)
            px[y][x] = line if edge else fill


def hline(x0, x1, y, c=K):
    for x in range(x0, x1 + 1):
        px[y][x] = c


def vline(x, y0, y1, c=K):
    for y in range(y0, y1 + 1):
        px[y][x] = c


# The pages, behind the cover: seen at the right and at the bottom.
rect(9, 5, 26, 29, F)
vline(25, 6, 27, S)
vline(23, 27, 28, S)
hline(10, 24, 28, S)
hline(10, 22, 27, F)
# The cover in front.
rect(5, 2, 23, 27, F)
# Its spine at the left, shaded, with two bands.
for y in range(3, 27):
    px[y][6] = S
    px[y][7] = S
vline(8, 3, 26)
hline(6, 7, 6)
hline(6, 7, 23)
# The shade under the cover's right edge.
vline(22, 3, 26, S)
hline(9, 22, 26, S)
# The label on the cover, two lines of title.
rect(11, 7, 19, 13, F)
hline(13, 17, 9)
hline(13, 16, 11)

# A second pixel of outline round the whole silhouette, so the book reads
# as boldly as the bar's other icons at 28 logical pixels.
grow = [(x, y) for y in range(N) for x in range(N) if px[y][x] is None and any(
    0 <= x + dx < N and 0 <= y + dy < N and px[y + dy][x + dx] is not None
    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))]
for x, y in grow:
    px[y][x] = K

img = Image.new('RGBA', (N, N), (0, 0, 0, 0))
for y in range(N):
    for x in range(N):
        if px[y][x]:
            img.putpixel((x, y), px[y][x])
img.resize((N * 4, N * 4), Image.NEAREST).save(sys.argv[1])
