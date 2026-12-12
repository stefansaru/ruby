"""Write the .md beside every border piece (tool/pixellab/DESCRIBE.md front matter, border fields)."""
import json, os
import numpy as np
from PIL import Image
from common import OUT, wrap_score

walls = json.load(open('walls_report.json'))
strips = json.load(open('strips_report.json'))
CALLS = {
    'house': 'aaaebf99-24ba-47d3-a7cb-bff159d0c131', 'brick': 'b6e6c5fc-17cb-4039-9c12-a37a5eb72bdd',
    'stone': '4656736c-7a74-46ce-bd03-96afbf609690', 'log': '8f2ab4be-682a-4256-8cde-4267919d01f3',
    'plank': '48fbb328-c592-4cf5-884e-42c61d96733f', 'glass': 'd934ef17-c661-4396-92bf-44e46afa8878',
    'car': '4dc7b45c-2f49-4c6a-bf04-71866b6845e4', 'ship': 'f485eb9b-611a-4ca6-84f4-8193b92f0b91',
    'cave': 'd3221f0b-1681-4ddf-a3e7-f74e221335e5', 'castle': '19a8f9f1-b62e-4d32-9afe-9f3ed57672b2',
}
RAWDIR = {'house': 'plaster'}
BATCH = {'s1': 'fa54794c-7ae5-4085-87c1-3d70f5f263d0', 's2': '74cfeb45-c606-4f70-ae20-a3428a02ee10',
         's3': 'e9a9dbd2-151c-454f-98a6-5d5552f6118f', 's4': '8318692b-6b2f-486f-bb83-ed86656447b3',
         's5': '7291fc28-a484-47fd-aace-1c2e740cdce6', 's6': '973438ad-8ad9-40a7-811f-0ac23d341bb5',
         's7': 'f21f3070-58d0-47b8-a411-3455ba0413fd'}
WALL_TEXT = {
    'wall_row': ('wall along a row, drawn solid (the view makes the face see-through); its top {cap} px are the cap', 'yes'),
    'cap_col': ("the wall's cap along a column, seen from above: the row's top band turned a quarter (lit edge left)", 'yes'),
    'outer_corner': ("a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col", 'no'),
    'inner_corner': ('a cap coming down from above meets the top of a wall running right; assembled by code', 'no'),
    't_join': ('a wall along the row with a cap leaving it downward in the middle; assembled by code', 'no'),
    'end': ('the wall stopping on the right, its end face shaded (code-darkened last 5 px)', 'no'),
    'door_closed': ('a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row', 'yes'),
    'window': ('a window opening with a low sill; the opening above the sill is an empty (transparent) gap', 'yes'),
    'window_shuttered': ('a window with its two wooden shutters closed, in the wall', 'yes'),
}
WALL_ISSUES = {
    ('glass', 'window'): ['open casement shutters drawn either side of the gap'],
    ('glass', 'door_closed'): [],
    ('ship', 'window'): ['a porthole: the round glass cut out as a gap, a white glint pixel or two may remain'],
    ('ship', 'wall_row'): ['the tile had bevelled corners; made periodic from its middle (32 px repeat)'],
    ('castle', 'window'): ['the opening is about 14 px wide, not as narrow as asked; the shuttered variant is window_shuttered'],
    ('cave', 'window'): ['an arched opening in the rock with a rock step for a sill'],
    ('car', 'door_closed'): ['a hinged-looking panel door with a glass pane; reads as the sliding door only by context'],
    ('log', 'cap_col'): ['the turned band shows log grain running down the column'],
}
SEAM_NOTE = 'checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png)'


def fm(d):
    lines = ['---']
    for k, v in d.items():
        if isinstance(v, list):
            lines.append(f'{k}: [' + ', '.join(json.dumps(x) for x in v) + ']')
        else:
            lines.append(f'{k}: {v}')
    lines.append('---')
    return '\n'.join(lines)


def size(p):
    im = Image.open(p); return im.width, im.height


n = 0
for cls, rep in walls.items():
    pieces = list(WALL_TEXT) if cls == 'castle' else [p for p in WALL_TEXT if p != 'window_shuttered']
    for p in pieces:
        f = f'{OUT}{cls}_{p}.png'
        if not os.path.exists(f):
            continue
        w, h = size(f)
        text, seam = WALL_TEXT[p]
        issues = list(WALL_ISSUES.get((cls, p), []))
        if p in ('door_closed', 'window', 'window_shuttered') and cls in ('stone', 'plank', 'house'):
            pass
        src = rep['row'] if p in ('wall_row', 'cap_col', 'outer_corner', 'inner_corner', 't_join', 'end') else rep.get(p, '')
        d = {
            'file': f'borders/{cls}_{p}.png', 'id': f'border_{cls}', 'variant': 'v1', 'kind': f'{cls} wall',
            'group': 'wall', 'material': json.dumps(rep['label']), 'piece': p, 'seamless': seam,
            'shows': json.dumps(text.format(cap=rep['cap'])), 'matches_name': 'yes',
            'canvas': f'{w}x{h}', 'cap_px': rep['cap'], 'wall_height_px': rep['height'],
            'front_on': 'yes', 'tool': f'create_tiles_pro {CALLS[cls]} (raw/{RAWDIR.get(cls, cls)}/)',
            'source': json.dumps(src), 'contains_other_kinds': [], 'issues': issues, 'status': 'draft',
            'sources': json.dumps('prompt: material; seen: shows, issues; code: assembly and seams'),
        }
        body = (f'\nThe {rep["label"]} wall class of docs/drafts/Borders.md, piece `{p}`. {text.format(cap=rep["cap"])}. '
                f'Light from the upper left, no dark outline (segmentation mode). Seams {SEAM_NOTE}.\n')
        open(f[:-4] + '.md', 'w', encoding='utf-8').write(fm(d) + '\n' + body); n += 1

STRIP_TEXT = {'row': ('the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)', 'yes'),
              'col': ('the strip along a column, seen from above, made to repeat every 64 px', 'yes'),
              'corner': ('a corner where a run going right meets a run going down, as drawn', 'no'),
              'end': ('an end post or end piece with a short run going right, as drawn', 'no')}
STRIP_ISSUES = {
    ('wood_railing', 'row'): ['the 16 px repeat keeps balusters only: no post in the run (posts in corner and end)'],
    ('iron_railing', 'row'): ['the 16 px repeat keeps bars only: no finial post in the run'],
    ('brick_yard_wall', 'col'): ['shows the brick face, not the coping seen from above'],
    ('gutter', 'row'): ['a whole band of roof tiles above the gutter, 49 px tall'],
    ('platform_edge', 'corner'): ['a white filled inner square was removed by code'],
    ('rope_pegs', 'col'): ['the rope is a faint 1 px line between the pegs'],
    ('hedge', 'row'): ['a 32 px repeat is visible along the top'],
    ('sand_fence', 'row'): ['uneven slats, the repeat is busy'],
    ('sand_fence', 'col'): ['wobbly line of slat tops'],
    ('marker_poles', 'col'): ['cord barely visible from above'],
    ('float_line', 'row'): ['floats only 6 px tall; the rope between them is hardly visible'],
    ('sett_band', 'corner'): ['the planter sits on the corner, as asked'],
    ('rink_boards', 'col'): ['a thin white strip with a blue rail'],
}
for name, rep in strips.items():
    for p in ('row', 'col', 'corner', 'end'):
        f = f'{OUT}{name}_{p}.png'
        w, h = size(f)
        text, seam = STRIP_TEXT[p]
        issues = list(STRIP_ISSUES.get((name, p), []))
        if p == 'row' and h > 16:
            issues.append(f'rises {h} px, over the 16 px a low wall may stand (Borders.md 1)')
        b, i = rep[p]['src'].split('/')
        d = {
            'file': f'borders/{name}_{p}.png', 'id': f'border_{name}', 'variant': 'v1', 'kind': json.dumps(rep['label']),
            'group': 'strip', 'material': json.dumps(rep['label']), 'piece': p, 'seamless': seam,
            'shows': json.dumps(text), 'matches_name': 'yes', 'canvas': f'{w}x{h}', 'front_on': 'yes',
            'tool': f'create_1_direction_object {BATCH[b]} frame {i} (raw/{b}/{i}.png)',
            'contains_other_kinds': [], 'issues': issues, 'status': 'draft',
            'sources': json.dumps('prompt: material; seen: shows, issues; code: crop and seams'),
        }
        body = (f'\nThe {rep["label"]} strip of docs/drafts/Borders.md 5.2, piece `{p}`: {text}. '
                f'Transparent background, bold dark outline, light from the upper left.'
                + (f' Seams {SEAM_NOTE}.' if seam == 'yes' else '') + '\n')
        open(f[:-4] + '.md', 'w', encoding='utf-8').write(fm(d) + '\n' + body); n += 1
print(n, 'md files')
