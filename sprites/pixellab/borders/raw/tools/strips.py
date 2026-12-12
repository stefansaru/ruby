"""Cut the strip pieces from the PixelLab candidates: row and column made periodic (seamless), corner and end cropped."""
import json
import numpy as np
from common import *

# name: (label, row, col, corner, end, note) ; each source is (batch, frame)
STRIPS = {
    'picket_fence': ('white picket fence', ('s1', 0), ('s1', 1), ('s1', 2), ('s1', 3)),
    'post_rail_fence': ('post-and-rail fence', ('s1', 4), ('s1', 5), ('s1', 6), ('s1', 7)),
    'hedge': ('trimmed hedge', ('s1', 8), ('s1', 9), ('s1', 10), ('s1', 11)),
    'low_stone_wall': ('low dry-stone wall', ('s7', 8), ('s7', 9), ('s7', 10), ('s7', 11)),
    'bush_line': ('bush line (forest edge)', ('s2', 0), ('s2', 1), ('s2', 2), ('s2', 3)),
    'snowy_bush_line': ('snowy bush line', ('s2', 4), ('s2', 5), ('s2', 6), ('s2', 7)),
    'kerb': ('granite kerb', ('s2', 8), ('s2', 9), ('s2', 10), ('s2', 11)),
    'snow_kerb': ('kerb of packed snow', ('s2', 12), ('s2', 13), ('s2', 14), ('s2', 15)),
    'deck_edge': ('deck edge plank with piles', ('s3', 0), ('s3', 1), ('s3', 2), ('s3', 3)),
    'wood_railing': ('wooden porch railing', ('s3', 4), ('s3', 5), ('s3', 6), ('s3', 7)),
    'iron_railing': ('iron balcony railing', ('s3', 8), ('s3', 9), ('s3', 10), ('s3', 11)),
    'ship_rail': ("ship's rail", ('s3', 12), ('s3', 13), ('s3', 14), ('s3', 15)),
    'rink_boards': ('rink boards', ('s4', 0), ('s4', 1), ('s4', 2), ('s4', 3)),
    'snow_fence': ('slatted snow fence', ('s4', 4), ('s4', 5), ('s4', 6), ('s4', 7)),
    'sand_fence': ('slatted sand fence', ('s4', 8), ('s4', 9), ('s4', 10), ('s4', 11)),
    'rope_posts': ('rope on posts', ('s4', 12), ('s4', 13), ('s4', 14), ('s4', 15)),
    'rope_pegs': ('rope on pegs', ('s5', 0), ('s5', 1), ('s5', 2), ('s5', 3)),
    'float_line': ('float line', ('s5', 4), ('s5', 5), ('s5', 6), ('s5', 7)),
    'marker_poles': ('snow marker poles', ('s5', 8), ('s5', 9), ('s5', 10), ('s5', 11)),
    'bollards': ('bollards', ('s5', 12), ('s5', 13), ('s5', 14), ('s5', 15)),
    'gutter': ('roof edge gutter', ('s6', 0), ('s6', 1), ('s6', 2), ('s6', 3)),
    'brick_yard_wall': ('low brick yard wall', ('s6', 4), ('s6', 5), ('s6', 6), ('s6', 7)),
    'platform_edge': ('platform edge with yellow line', ('s6', 8), ('s6', 9), ('s6', 10), ('s6', 11)),
    'station_railing': ('station railing', ('s6', 12), ('s6', 13), ('s6', 14), ('s6', 15)),
    'quay_edge': ('quay coping', ('s7', 0), ('s7', 1), ('s7', 2), ('s7', 3)),
    'sett_band': ('sett band with planters', ('s7', 4), ('s7', 5), ('s7', 6), ('s7', 7)),
}
OVERRIDE = json.load(open('strip_override.json')) if __import__('os').path.exists('strip_override.json') else {}

report = {}
for name, (label, r, c, k, e) in STRIPS.items():
    o = OVERRIDE.get(name, {})
    r = tuple(o.get('row', r)); c = tuple(o.get('col', c)); k = tuple(o.get('corner', k)); e = tuple(o.get('end', e))
    rec = {'label': label}
    # row
    a = crop_rows(load(*r))
    row, sc = periodic(a)
    save(row, f'{OUT}{name}_row.png')
    rec['row'] = {'src': f'{r[0]}/{r[1]}', 'size': f'{row.shape[1]}x{row.shape[0]}', 'seam': round(wrap_score(row), 1), 'fit': round(sc, 1)}
    # column: drop bleed, transpose, periodic, transpose back
    b = drop_left_stubs(load(*c))
    ys, xs = np.nonzero(b[..., 3]); b = b[:, xs.min():xs.max() + 1]
    t, sc = periodic(np.transpose(b, (1, 0, 2)))
    col = np.transpose(t, (1, 0, 2))
    save(col, f'{OUT}{name}_col.png')
    rec['col'] = {'src': f'{c[0]}/{c[1]}', 'size': f'{col.shape[1]}x{col.shape[0]}', 'seam': round(wrap_score(t), 1), 'fit': round(sc, 1)}
    for piece, src in (('corner', k), ('end', e)):
        d = crop(drop_left_stubs(load(*src)))
        save(d, f'{OUT}{name}_{piece}.png')
        rec[piece] = {'src': f'{src[0]}/{src[1]}', 'size': f'{d.shape[1]}x{d.shape[0]}'}
    report[name] = rec
    print(name, rec['row'], rec['col'])
json.dump(report, open('strips_report.json', 'w'), indent=1)
