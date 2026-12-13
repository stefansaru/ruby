"""The deck's edge against land: its plank without the piles (docs/Borders.md 3, rows 44,
48, 61, 67, 93, 109: "deck edge plank"; the piles only against water and ice, rows 36
and 71).

Owner, 2026-12-13 (input/pier_edges_2.png): the pier's rail "also runs along the pier's
edge against the sand (it should only edge the pier against water)". Made with Pillow
from `deck_edge_row.png` and `deck_edge_col.png` (no generation spent): the row's top
eleven rows (the plank, its piles below cut off) and the column's plank (columns 2 to
13, the piles' bulges either side cut off). Run before round_corners.py.

    py -3 tool/pixellab/deck_land_edge.py   writes assets/art/borders/deck_land_edge_*.png
"""

from __future__ import annotations

import os

from PIL import Image

DIR = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'art', 'borders')


def main() -> None:
    row = Image.open(os.path.join(DIR, 'deck_edge_row.png')).convert('RGBA')
    col = Image.open(os.path.join(DIR, 'deck_edge_col.png')).convert('RGBA')
    row.crop((0, 0, row.width, 11)).save(os.path.join(DIR, 'deck_land_edge_row.png'))
    col.crop((2, 0, 14, col.height)).save(os.path.join(DIR, 'deck_land_edge_col.png'))


if __name__ == '__main__':
    main()
