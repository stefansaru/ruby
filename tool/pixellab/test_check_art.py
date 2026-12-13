"""Tests of check_art.py on synthetic drawings (docs/ArtPipeline.md, stage 5).

Run:  py -3 -m pytest tool/pixellab/test_check_art.py
  or: py -3 tool/pixellab/test_check_art.py      (plain asserts, no pytest needed)
"""

import json
import os
import sys
import tempfile

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_art  # noqa: E402

OUTLINE = (40, 28, 24, 255)
WOOD = (176, 120, 70, 255)
WOOD_TOP = (205, 150, 95, 255)
GRASS = (90, 170, 70, 255)


def _box(draw, x0, y0, x1, y1):
    """A wooden box with a dark outline and a lighter top face."""
    draw.rectangle([x0, y0, x1, y1], fill=WOOD, outline=OUTLINE)
    draw.rectangle([x0 + 1, y0 + 1, x1 - 1, y0 + (y1 - y0) // 3], fill=WOOD_TOP)


def _save(folder, name, im):
    p = os.path.join(folder, name)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    im.save(p)
    return p


def _clean(size=64, box=(8, 12, 55, 58)):
    im = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    _box(ImageDraw.Draw(im), *box)
    return im


def _checks(rep, kind):
    return {it['check'] for it in rep[kind]}


def _run(fn):
    with tempfile.TemporaryDirectory() as d:
        fn(d)


# ------------------------------------------------------------------ tests
def test_clean_drawing_passes():
    def body(d):
        rep = check_art.check_image(_save(d, 'raw/crate_v1.png', _clean()))
        assert rep['ok'], rep
        assert not rep['warn'], rep
        assert rep['metrics']['bbox'] == [8, 12, 48, 47]
    _run(body)


def test_no_alpha_and_background_not_cut():
    def body(d):
        im = Image.new('RGB', (64, 64), (250, 250, 250))
        _box(ImageDraw.Draw(im), 8, 12, 55, 58)
        rep = check_art.check_image(_save(d, 'raw/crate_v1.png', im))
        assert not rep['ok']
        assert {'no_alpha', 'background'} <= _checks(rep, 'hard'), rep
    _run(body)


def test_opaque_background_in_rgba_is_caught():
    def body(d):
        im = Image.new('RGBA', (128, 128), (236, 236, 228, 255))
        _box(ImageDraw.Draw(im), 10, 40, 117, 100)
        rep = check_art.check_image(_save(d, 'raw/bench_lying_v1.png', im))
        assert 'background' in _checks(rep, 'hard'), rep
    _run(body)


def test_leftover_patch_in_corner_flood():
    def body(d):
        im = _clean(128, (20, 30, 107, 110))
        dr = ImageDraw.Draw(im)
        dr.rectangle([0, 0, 127, 22], fill=(200, 210, 220, 255))   # a sky band left
        rep = check_art.check_image(_save(d, 'raw/shed_lying_v1.png', im))
        assert 'background' in _checks(rep, 'hard'), rep
    _run(body)


def test_canvas_from_plan():
    def body(d):
        plan = {'crate': {'id': 'crate', 'group': 'object', 'canvas': 128,
                          'orientation': 'front'}}
        rep = check_art.check_image(_save(d, 'raw/crate_v2.png', _clean()), plan)
        assert 'canvas' in _checks(rep, 'hard'), rep
        assert rep['in_plan']
    _run(body)


def test_standing_too_wide_and_narrow_ok():
    def body(d):
        wide = _clean(128, (20, 4, 107, 124))           # 88 wide, standing
        rep = check_art.check_image(_save(d, 'raw/sofa_standing_v1.png', wide))
        assert 'too_wide' in _checks(rep, 'hard'), rep
        narrow = _clean(128, (34, 4, 93, 124))           # 60 wide
        rep = check_art.check_image(_save(d, 'raw/sofa_standing_v2.png', narrow))
        assert rep['ok'], rep
    _run(body)


def test_standing_drawn_lying_is_refused():
    def body(d):
        im = _clean(128, (40, 50, 90, 80))               # 51 x 31: wider than tall
        rep = check_art.check_image(_save(d, 'raw/bed_standing_v1.png', im))
        assert 'orientation' in _checks(rep, 'hard'), rep
    _run(body)


def test_lying_small_is_warned():
    def body(d):
        im = _clean(128, (40, 40, 90, 90))               # 51 of 128 wide
        rep = check_art.check_image(_save(d, 'raw/bed_lying_v1.png', im))
        assert rep['ok']
        assert 'small' in _checks(rep, 'warn'), rep
    _run(body)


def test_specks():
    def body(d):
        im = _clean()
        im.putpixel((1, 1), OUTLINE)
        im.putpixel((2, 1), OUTLINE)
        im.putpixel((61, 3), OUTLINE)
        rep = check_art.check_image(_save(d, 'raw/crate_v1.png', im))
        assert 'specks' in _checks(rep, 'warn'), rep
        assert rep['metrics']['specks'] == 2
    _run(body)


def test_halo():
    def body(d):
        im = _clean()
        dr = ImageDraw.Draw(im)
        for x in range(4, 60):
            for y in (8, 9, 10, 60, 61, 62):
                dr.point((x, y), fill=(255, 255, 255, 70))
        rep = check_art.check_image(_save(d, 'raw/crate_v1.png', im))
        assert 'halo' in _checks(rep, 'warn'), rep
    _run(body)


def test_hole_cut_by_the_remover():
    def body(d):
        im = _clean(128, (10, 20, 117, 110))
        ImageDraw.Draw(im).rectangle([40, 50, 80, 85], fill=(0, 0, 0, 0))
        rep = check_art.check_image(_save(d, 'raw/rug_lying_v1.png', im))
        assert 'holes' in _checks(rep, 'warn'), rep
        # glass is meant to be see-through
        rep = check_art.check_image(_save(d, 'raw/glass_case_lying_v1.png', im))
        assert 'holes' not in _checks(rep, 'warn'), rep
    _run(body)


def test_ground_patch():
    def body(d):
        im = Image.new('RGBA', (128, 128), (0, 0, 0, 0))
        dr = ImageDraw.Draw(im)
        dr.ellipse([6, 92, 121, 118], fill=GRASS)        # grass under it
        _box(dr, 20, 40, 107, 100)
        rep = check_art.check_image(_save(d, 'raw/park_bench_lying_v1.png', im))
        assert 'ground' in _checks(rep, 'warn'), rep
        clean = _clean(128, (20, 40, 107, 100))
        rep = check_art.check_image(_save(d, 'raw/park_bench_lying_v2.png', clean))
        assert 'ground' not in _checks(rep, 'warn'), rep
    _run(body)


def test_green_object_is_not_ground():
    def body(d):
        im = Image.new('RGBA', (64, 64), (0, 0, 0, 0))
        ImageDraw.Draw(im).rectangle([10, 10, 53, 58], fill=GRASS, outline=OUTLINE)
        rep = check_art.check_image(_save(d, 'raw/hedge_v1.png', im))
        assert 'ground' not in _checks(rep, 'warn'), rep
    _run(body)


def test_dark_and_floor_brightness():
    def body(d):
        im = Image.new('RGBA', (64, 64), (0, 0, 0, 0))
        ImageDraw.Draw(im).rectangle([8, 8, 56, 56], fill=(30, 25, 25, 255))
        rep = check_art.check_image(_save(d, 'raw/safe_v1.png', im))
        assert 'dark' in _checks(rep, 'warn'), rep
        tile = Image.new('RGB', (64, 64), (80, 70, 60))
        rep = check_art.check_image(_save(d, 'tiles/soil_v1.png', tile))
        assert rep['group'] == 'floor'
        assert 'floor_dark' in _checks(rep, 'hard'), rep
        light = Image.new('RGB', (64, 64), (190, 180, 160))
        rep = check_art.check_image(_save(d, 'tiles/sand_v1.png', light))
        assert rep['ok'], rep
    _run(body)


def test_wall_pieces_may_fill_their_canvas():
    def body(d):
        im = Image.new('RGBA', (64, 32), (180, 90, 70, 255))
        rep = check_art.check_image(_save(d, 'borders/brick_wall_row.png', im))
        assert rep['ok'], rep
    _run(body)


def test_odd_files_do_not_crash():
    def body(d):
        bad = os.path.join(d, 'raw/broken_v1.png')
        os.makedirs(os.path.dirname(bad), exist_ok=True)
        with open(bad, 'wb') as f:
            f.write(b'\x89PNG not really')
        empty = _save(d, 'raw/empty_v1.png', Image.new('RGBA', (64, 64), (0, 0, 0, 0)))
        pal = _save(d, 'raw/pal_v1.png', _clean().convert('P'))
        grey = _save(d, 'raw/grey_v1.png', Image.new('LA', (48, 48), (0, 0)))
        r1 = check_art.check_image(bad)
        assert 'unreadable' in _checks(r1, 'hard')
        assert 'empty' in _checks(check_art.check_image(empty), 'hard')
        check_art.check_image(pal)       # must not raise
        check_art.check_image(grey)
    _run(body)


def test_ids_and_variants():
    assert check_art.entry_id('bar_counter_lying_v1') == 'bar_counter_lying'
    assert check_art.entry_id('sofa_blank_v2') == 'sofa'
    assert check_art.entry_id('carpet_v1_r6') == 'carpet'
    assert check_art.entry_id('fountain_v1_f3') == 'fountain'
    assert check_art.entry_id('boat_lying_v1_2026-12-12b') == 'boat_lying'


def test_main_exit_code_and_json():
    def body(d):
        _save(d, 'raw/crate_v1.png', _clean())
        out = os.path.join(d, 'out', 'report.json')
        assert check_art.main([d, '--quiet', '--plan', '', '--json', out]) == 0
        with open(out, encoding='utf-8') as f:
            data = json.load(f)
        assert data['summary']['images'] == 1
        im = Image.new('RGB', (64, 64), (250, 250, 250))
        _save(d, 'raw/bad_v1.png', im)
        assert check_art.main([d, '--quiet', '--plan', '']) == 1
    _run(body)


if __name__ == '__main__':
    tests = [v for k, v in sorted(globals().items()) if k.startswith('test_') and callable(v)]
    for t in tests:
        t()
        print('ok', t.__name__)
    print(f'{len(tests)} tests passed')
