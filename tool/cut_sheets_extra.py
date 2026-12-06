"""Parts of tool/cut_sheets.py kept apart because that file has a line cap
(test/architecture_test.dart: 2000 lines). cut_sheets.py imports this module
and passes itself in as `c` wherever a function needs its shared pieces
(load, drawing_box, even_cells, save, ART, TILE).

- Atomic writes (2026-12-02): every file the cutter writes under assets/ is
  written to a temporary file beside it and then renamed over the old one, so
  that a test or a running app that reads the assets never sees a half-written
  file (other agents run flutter tests that read assets while the cutter runs).
- The ornaments of cat mode and Christmas mode (docs/Art.md 12.16), with the
  cells that are not cut (`NOT_CUT` of tool/sprite_prompts_ornaments.py) and
  a sheet of second tries whose grid is not 4 x 2 (`GRID`), and an
  ornaments.json that is merged, not replaced, so that a second-try sheet adds
  its pieces to those of the first sheet.
"""

import json
import os

import hand_fixed  # the owner's hand fixes, never written over (2026-12-05)
import normalise_art  # the drawing at its own resolution (2026-12-05)


def replace_file(path, write):
    """Call write(temporary path), then rename the temporary file over
    `path` in one step."""
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(f".{path.stem}.tmp{os.getpid()}{path.suffix}")
    try:
        write(tmp)
        os.replace(tmp, path)
    finally:
        if tmp.exists():
            tmp.unlink()


# Files the owner corrected by hand after they were cut: a cut never writes
# over them (2026-12-03: the owner cleared white specks from wide/reeds.png,
# then from all eight corner drawings; reeds.png is the base file, the same
# bytes as reeds_ne1.png). To cut one again from its sheet, take it out of
# this set.
# The owner's hand edits (2026-12-03): the reeds' white removed, and the
# white patch at the foot of the standing fallen tree (2026-12-04).
HAND_EDITED = {"assets/art/wide/reeds.png", "assets/art/wide/fallen_tree_v1.png"} | {
    f"assets/art/wide/reeds_{way}{n}.png" for way in ("ne", "nw", "se", "sw") for n in (1, 2)}


def save_png(image, path):
    if any(path.as_posix().endswith(name) for name in HAND_EDITED):
        print(f"     {path.name}: kept as it is (edited by hand, HAND_EDITED)")
        return
    # The owner's later hand fixes (problem 96, 2026-12-05): the list
    # assets/art/hand_fixed.txt, kept by tool/hand_fixed.py.
    if hand_fixed.skip_note(path):
        return
    # Every drawing of the board, the faces, the finds and the looks at its
    # own resolution (owner, 2026-12-04 "decrease sprite size", run on
    # assets/art 2026-12-05; tool/normalise_art.py): down to 80 art pixels a
    # square when finer, on its own grid when coarser, so that a later cut
    # does not bring a 128-a-square file back. The screens' drawings (ui/)
    # and files outside assets/art come back as they are.
    image = normalise_art.on_save(image, path, normalise_art.SIZES)
    if normalise_art.handles(path):
        replace_file(path, lambda tmp: tmp.write_bytes(normalise_art.png_bytes(image)))
        return
    replace_file(path, lambda tmp: image.save(tmp, format="PNG", optimize=True))


def note_source(piece, scale):
    """Where a piece of a sheet is shrunk into its tile: its art pixel is
    measured there for normalise_art.on_save."""
    normalise_art.note_source(piece, scale)


def write_text(path, text):
    replace_file(path, lambda tmp: tmp.write_text(text, encoding="utf-8"))


def cut_ornaments(sheet, c):
    """The ornaments of a mode (docs/Art.md 12.16) to ui/ornaments/<mode>/,
    with ornaments.json: a piece cropped, longer side TILE, not centred (a
    corner piece keeps its corner); a strip cropped, longer side 3 TILE, its
    ends a quarter of its width each as nine-slice insets; the paper as
    ui/paper.png is cut. A cell in NOT_CUT is skipped (looked at and
    refused); an empty cell (None) is skipped."""
    from PIL import Image
    o = c.prompts.ornaments
    im = c.load(sheet)
    if im is None:
        return 0
    c.must_be_cut_out(im, sheet)
    folder = f"ui/ornaments/{o.MODES[sheet]}"
    cols, rows = o.GRID.get(sheet, (4, 2))
    grid = c.even_cells(im, cols, rows)
    table, done = {}, 0
    for i, cell in enumerate(o.ORNAMENTS[sheet]):
        if cell is None:
            continue
        name, kind, _ = cell
        why_not = o.NOT_CUT.get((sheet, name))
        if why_not:
            print(f"     {sheet}, {name}: NOT cut: {why_not}")
            continue
        box = c.drawing_box(im, grid[i // cols][i % cols])
        if box is None:
            print(f"     {sheet}: cell {i + 1} ({name}) is empty; NOT cut")
            continue
        piece = im.crop(box)
        if kind == "paper":
            inset = round(0.06 * min(piece.size))
            piece = piece.crop((inset, inset, piece.width - inset, piece.height - inset))
            tile = piece.resize((c.TILE, c.TILE), Image.LANCZOS).convert("RGB")
            table[name] = dict(width=c.TILE, height=c.TILE, tile=True)
        else:
            k = (3 * c.TILE if kind == "strip" else c.TILE) / max(piece.size)
            tile = piece.resize((max(1, round(piece.width * k)),
                                 max(1, round(piece.height * k))), Image.LANCZOS)
            table[name] = dict(width=tile.width, height=tile.height)
            if kind == "strip":
                table[name].update(left=tile.width // 4, right=tile.width // 4, top=0,
                                   bottom=0)
        c.save(tile, folder, name)
        done += 1
    path = c.ART / folder / "ornaments.json"
    old = json.loads(path.read_text(encoding="utf-8")) if path.exists() else {}
    write_text(path, json.dumps({**old, **table}, indent=1) + "\n")
    return done
