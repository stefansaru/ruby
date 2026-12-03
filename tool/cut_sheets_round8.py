"""The sheets of the round of 2026-12-03 afternoon (tool/sprite_prompts_round8.py,
docs/Art.md 12.28), cut by tool/cut_sheets.py through tool/cut_sheets_ruby.py,
which passes the cutter in as `c`. Kept apart because cut_sheets.py has a
line cap (test/architecture_test.dart).

  sprites/objects_train_1.png
                -> assets/art/objects/luggage_rack.png, _2, dining_table.png, _2
  sprites/things_ruby.png
                -> OVER assets/art/things/ruby.png (the one in use kept in
                   output/old/ruby_before.png), after things_2 has written it
  sprites/ui_tops.png
                -> assets/art/ui/top_christmas_snow.png, top_cat.png,
                   top_detective.png: strips, cropped to the drawing, 384 wide,
                   repeated whole by the game; top_detective_mark.png: a piece,
                   longer side 128
  (objects_long_64, the bunk berth and the facing seats, is a long sheet:
  cut_long_sheet in cut_sheets.py.)

A sheet that is not in sprites/ is skipped.
"""

import cut_sheets_extra as extra


def cut_train(c, keep_old):
    r = c.prompts.round6.round8
    if not (c.SPRITES / f"{r.ONE_SHEET}.png").exists():
        return 0
    files = r.one_files()
    return c.cut_objects(r.ONE_SHEET, files, *r.ONE_GRID)


def cut_ruby(c, keep_old):
    r = c.prompts.round6.round8
    if not (c.SPRITES / f"{r.RUBY_SHEET}.png").exists():
        return 0
    keep_old(c, c.ART / "things" / f"{r.RUBY_FILE}.png", r.RUBY_FILE)
    return c.cut_objects(r.RUBY_SHEET, [r.RUBY_FILE], 1, 1, folder="things")


def seam(tile):
    """How far the two ends of a strip differ (0 = they join), the mean
    difference of the first and the last column, 0-255."""
    import numpy as np
    a = np.asarray(tile.convert("RGBA")).astype(int)
    return float(np.abs(a[:, 0] - a[:, -1]).mean())


def trimmed(piece):
    """`piece` without the rows above and below the band that hold only
    stray specks (input/new17: specks at the cell's top and bottom made the
    box twice as tall as the band)."""
    import numpy as np
    alpha = np.asarray(piece.getchannel("A")) > 40
    drawn = alpha.mean(axis=1) > 0.005
    best, start = (0, 0), None  # the longest run of drawn rows: the band
    for y, on in enumerate(list(drawn) + [False]):
        if on and start is None:
            start = y
        elif not on and start is not None:
            best = max(best, (start, y), key=lambda r: r[1] - r[0])
            start = None
    return piece if best == (0, 0) else piece.crop((0, best[0], piece.width, best[1]))


def joined(piece):
    """`piece` cut at the column, in its last fifth, that is most like its
    first, so that copies laid end to end run on: a band of a regular
    pattern (tiles, a check) drawn across a cell rarely ends on a whole
    repeat (input/new17: the roof tiles showed a half tile at each join)."""
    import numpy as np
    a = np.asarray(piece.convert("RGBA")).astype(int)
    first = a[:, 0]
    w = a.shape[1]
    best = min(range(int(0.8 * w), w), key=lambda x: np.abs(a[:, x] - first).mean())
    return piece.crop((0, 0, best, piece.height))


def cut_tops(c, keep_old):
    from PIL import Image
    r = c.prompts.round6.round8
    im = c.load(r.TOPS_SHEET)
    if im is None:
        return 0
    c.must_be_cut_out(im, r.TOPS_SHEET)
    cols, rows = r.TOPS_GRID
    grid = c.even_cells(im, cols, rows)
    done = 0
    for i, (name, kind, _) in enumerate(r.TOPS):
        box = c.drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {r.TOPS_SHEET}: cell {i + 1} ({name}) is empty; NOT cut")
            continue
        piece = im.crop(box)
        if kind == "strip":
            piece = joined(trimmed(piece))
        long_side = 3 * c.TILE if kind == "strip" else c.TILE
        k = (long_side / piece.width if kind == "strip" else long_side / max(piece.size))
        tile = piece.resize((max(1, round(piece.width * k)), max(1, round(piece.height * k))),
                            Image.LANCZOS)
        if kind == "strip":
            ratio = tile.width / tile.height
            print(f"     {name}: {tile.width} x {tile.height} ({ratio:.1f} times as long as "
                  f"tall), its ends differ by {seam(tile):.0f} of 255 (look at it repeated)")
        extra.save_png(tile, c.ART / "ui" / f"{name}.png")
        done += 1
    return done


def cut_all(c, keep_old):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-03: train objects of one square": cut_train(c, keep_old),
            "2026-12-03: the ruby like the icon's": cut_ruby(c, keep_old),
            "2026-12-03: the tops of the bars": cut_tops(c, keep_old)}
