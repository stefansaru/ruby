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

A sheet that is not in sprites/ is skipped. New files only: nothing in use is
written over.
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


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"2026-12-03 evening: the serving trolley": cut_train(c),
            "2026-12-03 evening: the vibration and undo icons": cut_icons(c)}
