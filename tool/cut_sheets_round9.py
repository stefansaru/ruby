"""The train's second sheets (2026-12-03 evening; tool/sprite_prompts_round9.py,
docs/Art.md 12.31), cut by tool/cut_sheets.py through tool/cut_sheets_ruby.py,
which passes the cutter in as `c`. Kept apart because cut_sheets.py has a
line cap (test/architecture_test.dart).

  sprites/objects_train_2.png
                -> assets/art/objects/serving_trolley.png, serving_trolley_2.png
  (objects_long_66, the stacked trunks, the mail sacks and the bar counter,
  is a long sheet: cut_long_sheet in cut_sheets.py, to wide/trunk_stack_h1
  ... _v2, wide/mail_sacks_..., wide/bar_counter_... and the base file from
  h1.)
  sprites/ui_icons_3.png (2026-12-03 evening, docs/Art.md 12.32)
                -> assets/art/ui/icon_vibration.png, icon_vibration_off.png,
                   icon_undo.png

  sprites/objects_train_3.png (2026-12-04, docs/Art.md 12.34)
                -> assets/art/objects/control_desk.png, _2, _3, driver_seat.png, _2

  sprites/objects_variants_1_fine.png, _7_fine, _6_fine, things_2_fine.png
                (2026-12-04, drawn again at finer pixels: FINE_ONE of
                tool/sprite_prompts_round9.py; output/lowres_1204/list.md)
                -> OVER the files each lists, the old ones kept in output/old/
  (objects_long_fine_1 to _3 are long sheets: cut_long_sheet in cut_sheets.py.)

  sprites/objects_simple_1.png, objects_long_simple_1 to _4.png (2026-12-04,
                the crowded drawings drawn again simpler: section 8 of
                tool/sprite_prompts_round9.py; output/crowded_1204/list.md)
                -> OVER the files each lists, the old ones kept in output/old/
                   (cut_simple; the long ones lent to cut_long_sheet)

  sprites/objects_long_simple_3_2.png (2026-12-04, input/new21: variant 2 of the
                corner counter asked again) -> cut_simple, like the others
  sprites/objects_long_fine_5.png (2026-12-04, input/new21: the standing seats
                and berths asked a third time) -> cut_third, the sheet lent to
                cut_long_sheet (section 10 of tool/sprite_prompts_round9.py)

  sprites/objects_deck.png (2026-12-04, input/new23, docs/Art.md 12.42 and
                12.43) -> assets/art/objects/rope_coil.png, _2,
                anchor_winch.png, _2 (cut_deck)

A sheet that is not in sprites/ is skipped. New files only: nothing in use is
written over, except by the finer redraws, which are asked to replace.
"""


def cut_train(c):
    r = c.prompts.round6.round9
    if not (c.SPRITES / f"{r.ONE_SHEET}.png").exists():
        return 0
    # Two drawings side by side on a 16:9 sheet: split evenly, as the ball
    # basket's 2 x 1 sheet is (12.20).
    return c.cut_objects(r.ONE_SHEET, r.one_files(), *r.ONE_GRID, even=True)


def cut_icons(c):
    """ui_icons_3 -> ui/icon_vibration.png, icon_vibration_off.png,
    icon_undo.png, 128 x 128, each fitted in its tile like the icons of
    ui_icons_1 and _2 (cut_sheets.main); the fourth cell is empty and
    skipped. `even`: the phone's long straight sides must not pass for grid
    lines (tried on a made-up sheet, 2026-12-03)."""
    r = c.prompts.round6.round9
    if not (c.SPRITES / f"{r.ICONS_SHEET}.png").exists():
        return 0
    cols, rows = r.ICONS_GRID
    names = r.icon_files() + [None] * (cols * rows - len(r.ICONS))
    return c.cut_objects(r.ICONS_SHEET, names, cols, rows, folder="ui", even=True)


def cut_engine(c):
    """objects_train_3 (owner, 2026-12-04, problem 66) -> objects/control_desk.png,
    _2, _3 and objects/driver_seat.png, _2; 3 x 2 cells, the sixth empty and
    skipped. `even`, as the trolley's sheet: a console's long straight edges
    must not pass for grid lines. New files only."""
    r = c.prompts.round6.round9
    if not (c.SPRITES / f"{r.ENGINE_SHEET}.png").exists():
        return 0
    cols, rows = r.ENGINE_GRID
    names = r.engine_files() + [None] * (cols * rows - len(r.ENGINE))
    return c.cut_objects(r.ENGINE_SHEET, names, cols, rows, even=True)


def keep_before_fine(c, path):
    """Copy `path` to output/old/<folder>_<name>_before_fine.png unless a copy
    exists: the drawing in use before its finer redraw (owner, 2026-12-04)."""
    keep = c.ROOT / "output" / "old" / f"{path.parent.name}_{path.stem}_before_fine.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def cut_fine(c):
    """The one-square sheets drawn again at finer pixels (owner, 2026-12-04: "All
    seven sheets"; tool/sprite_prompts_round9.py section 7, FINE_ONE;
    output/lowres_1204/list.md) -> OVER exactly the files they list, each old
    file first kept in output/old/. One sheet may hold two folders
    (things_2_fine: things/ and christmas/): one cut per folder, the other
    folder's cells skipped. The four long ones (FINE_LONG) are LONG_SHEETS
    with `retry` and `replace`, cut by cut_long_sheet."""
    r = c.prompts.round6.round9
    done = 0
    for sheet, (_, _, (cols, rows), _) in r.FINE_ONE.items():
        if not (c.SPRITES / f"{sheet}.png").exists():
            continue
        if sheet in r.FINE_REFUSED:
            # Looked at and refused (input/new20, docs/Art.md 12.39): the files
            # in use stay; the second try is another sheet.
            print(f"     {sheet}: NOT cut: {r.FINE_REFUSED[sheet]}")
            continue
        cells = r.fine_files(sheet)
        for folder in dict.fromkeys(f for f, _ in cells):
            names = [stem if f == folder else None for f, stem in cells]
            for stem in filter(None, names):
                keep_before_fine(c, c.ART / folder / f"{stem}.png")
            names += [None] * (cols * rows - len(names))
            done += c.cut_objects(sheet, names, cols, rows, folder=folder)
    return done


# Cells of objects_simple_1 the owner chose to keep as they are (the market
# stall may be busy on purpose): put the file stem here and its cell is not cut.
SIMPLE_KEEP = set()


def keep_before_simple(c, path):
    """Copy `path` to output/old/<folder>_<name>_before_simple.png unless a
    copy exists: the drawing in use before its simpler redraw (owner,
    2026-12-04, "too crowded")."""
    keep = c.ROOT / "output" / "old" / f"{path.parent.name}_{path.stem}_before_simple.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def cut_simple(c):
    """The crowded drawings drawn again simpler (owner, 2026-12-04: "some of the
    objects e.g. counters with things on it are way too detailed";
    tool/sprite_prompts_round9.py section 8; output/crowded_1204/list.md)
    -> OVER exactly the files they list, each old file first kept in
    output/old/. objects_simple_1: 4 x 3 one-square cells, the last empty,
    `even` (the ball baskets' wire passed for grid lines, 2026-12-02). The
    long sheets are not in LONG_SHEETS (so that the old files are kept before
    anything is cut): they are lent to cut_long_sheet here, one at a time."""
    r = c.prompts.round6.round9
    done = 0
    if (c.SPRITES / f"{r.SIMPLE_ONE_SHEET}.png").exists():
        names = [None if n in SIMPLE_KEEP else n for n in r.simple_files()]
        for stem in filter(None, names):
            keep_before_simple(c, c.ART / "objects" / f"{stem}.png")
        done += c.cut_objects(r.SIMPLE_ONE_SHEET, names, *r.SIMPLE_ONE_GRID, even=True)
    for sheet, (_, _, cells) in r.SIMPLE_LONG.items():
        if not (c.SPRITES / f"{sheet}.png").exists():
            continue
        for name, way in cells:
            stem = c.prompts.long_file(name, way)
            keep_before_simple(c, c.ART / "wide" / f"{stem}.png")
            if way in ("h1", "ne1"):
                keep_before_simple(c, c.ART / "wide" / f"{name.replace(' ', '_')}.png")
        with r.lent_long(c.prompts, sheet, looks=False):
            done += c.cut_long_sheet(sheet)
    return done


def cut_third(c):
    """objects_long_fine_5 (input/new21, 2026-12-04: the standing seats and
    berths asked again) -> OVER wide/seat_pair_table_v2.png and
    wide/bunk_berth_v1.png, _v2.png. Not in LONG_SHEETS (its berth has a look
    of its own for the prompt): lent to cut_long_sheet for the one cut. The
    files it replaces were kept in output/old/ by the cut of input/new20."""
    r = c.prompts.round6.round9
    if not (c.SPRITES / f"{r.LONG_THIRD_SHEET}.png").exists():
        return 0
    with r.lent_third(c.prompts):
        return c.cut_long_sheet(r.LONG_THIRD_SHEET)


def cut_deck(c):
    """objects_deck (owner, 2026-12-04, problem 79: "No boat; add deck things";
    docs/Art.md 12.42) -> objects/rope_coil.png, _2 and objects/anchor_winch.png,
    _2; 2 x 2 cells. `even`, as the Engine's sheet: the winch's straight side
    frames must not pass for grid lines. New files only."""
    r = c.prompts.round6.round9.round10
    if not (c.SPRITES / f"{r.DECK_SHEET}.png").exists():
        return 0
    return c.cut_objects(r.DECK_SHEET, r.deck_files(), *r.DECK_GRID, even=True)


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-03 evening: the serving trolley": cut_train(c),
            "2026-12-03 evening: the vibration and undo icons": cut_icons(c),
            "2026-12-04: the Engine's control desk and driver's seat": cut_engine(c),
            "2026-12-04: drawn again at finer pixels": cut_fine(c),
            "2026-12-04: drawn again simpler": cut_simple(c),
            "2026-12-04: the standing seats and berths, third try": cut_third(c),
            "2026-12-04: the Ship's deck things": cut_deck(c)}
