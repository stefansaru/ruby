"""The ruby round's sheets (2026-12-02; tool/sprite_prompts_ruby.py, docs/Art.md
12.24), cut by tool/cut_sheets.py, which imports this module and passes
itself in as `c` (load, cut_objects, cut_floors, save, ART, SPRITES, ROOT).
Kept apart because cut_sheets.py has a line cap (test/architecture_test.dart).

  sprites/things_2.png, things_3.png
                -> assets/art/things/<name>.png (ruby, crown, pocket_watch, painting,
                   gold_coin, diamond_ring, key, piggy_bank; necklace OVER the old
                   one; toy_bird, collar_bell, feather_toy, cat_treat_bag,
                   sardine_tin, sock, ruby_2), one drawing each, as the finds
  sprites/objects_cats_1.png, objects_cats_2.png
                -> assets/art/objects/<name>.png and <name>_2.png (scratching_post,
                   cat_bed, food_bowl, cardboard_box, chimney)
  sprites/objects_christmas_redraw.png
                -> OVER assets/art/objects/fir_tree.png, fir_tree_2.png,
                   workbench.png, sack.png
  sprites/floor_roof_tiles.png
                -> assets/art/floors/roof_tiles.png (if it passes the brightness
                   check, as floor_tile)
  sprites/icon_ruby.png
                -> the Android launcher icons, in place of sprites/icon.png
  sprites/feature_graphic_ruby.png
                -> cropped to 1024 x 500 OVER sprites/feature_graphic.png
  (objects_long_55 to _59 are long sheets: cut_long_sheet in cut_sheets.py.)

Every file replaced is first copied to output/old/<name>_before.png, once
(a second run does not overwrite the first copy). Every write is atomic
(tool/cut_sheets_extra.py). A sheet that is not in sprites/ is skipped.
"""

import cut_sheets_extra as extra
import cut_sheets_round8 as round8  # 2026-12-03 afternoon (docs/Art.md 12.28)
import cut_sheets_round9 as round9  # 2026-12-03 evening, the train's trolley (12.31)
import cut_sheets_round10 as round10  # 2026-12-04, the X icon and the place tops (12.43b)

LAUNCHER = "android/app/src/main/res/mipmap-{density}/ic_launcher.png"


def keep_old(c, path, name):
    """Copy `path` to output/old/<name>_before.png unless a copy exists."""
    keep = c.ROOT / "output" / "old" / f"{name}_before.png"
    if path.exists() and not keep.exists():
        keep.parent.mkdir(parents=True, exist_ok=True)
        keep.write_bytes(path.read_bytes())


def has(c, sheet):
    return (c.SPRITES / f"{sheet}.png").exists()


def cut_things(c):
    r = c.prompts.ruby
    done = 0
    for sheet in r.THINGS_SHEETS:
        if not has(c, sheet):
            continue
        files = r.thing_files(sheet)
        for name in files:
            keep_old(c, c.ART / "things" / f"{name}.png", name)  # the necklace
        done += c.cut_objects(sheet, files, 4, 2, folder="things")
    return done


def cut_one_square(c):
    r = c.prompts.ruby
    done = 0
    for sheet in r.ONE_SHEETS:
        if not has(c, sheet):
            continue
        files = r.one_files(sheet)
        for name in files:
            keep_old(c, c.ART / "objects" / f"{name}.png", name)  # the redraws
        done += c.cut_objects(sheet, files, *r.ONE_GRID[sheet])
    return done


def cut_floor(c):
    r = c.prompts.ruby
    if not has(c, r.FLOOR_SHEET):
        return 0
    return c.cut_floors(r.FLOOR_SHEET, [("roof_tiles", None)], 1, 1, alone=True)


def icon_source(c):
    """The icon to make the launcher icons from: the ruby one once it has
    come, else the one in use."""
    ruby = c.SPRITES / f"{c.prompts.ruby.ICON_SHEET}.png"
    return ruby if ruby.exists() else c.SPRITES / "icon.png"


def launcher_icons(c):
    """The Android launcher icons, written atomically; before the ruby icon
    first writes over them, the old ones are kept in output/old/. Since
    2026-12-04 the question mark and ruby (sprites/icon_question.png) is the
    app icon (APP-AST-005): tool/cut_icon.py makes every icon from it, and
    the older drawings are not used."""
    import cut_icon
    if cut_icon.SOURCE.exists():
        return cut_icon.make_all()
    from PIL import Image
    path = icon_source(c)
    if not path.exists():
        return 0
    im = Image.open(path).convert("RGB")
    for density, size in c.ICON_SIZES.items():
        target = c.ROOT / LAUNCHER.format(density=density)
        if path.name != "icon.png":
            keep_old(c, target, f"ic_launcher_{density}")
        extra.save_png(im.resize((size, size), Image.LANCZOS), target)
    return len(c.ICON_SIZES)


def cut_feature(c):
    """The store banner with a ruby: asked for at 16:9 (the image tool makes
    no 1024:500), cropped to that shape about its middle, and written over
    sprites/feature_graphic.png, the banner StoreListing_Draft.md names."""
    from PIL import Image
    r = c.prompts.ruby
    path = c.SPRITES / f"{r.FEATURE_SHEET}.png"
    if not path.exists():
        return 0
    im = Image.open(path).convert("RGB")
    w, h = r.FEATURE_SIZE
    if im.width / im.height < w / h:
        keep = round(im.width * h / w)
        top = (im.height - keep) // 2
        im = im.crop((0, top, im.width, top + keep))
    else:
        keep = round(im.height * w / h)
        left = (im.width - keep) // 2
        im = im.crop((left, 0, left + keep, im.height))
    target = c.SPRITES / "feature_graphic.png"
    keep_old(c, target, "feature_graphic")
    extra.save_png(im.resize((w, h), Image.LANCZOS), target)
    return 1


def cut_all(c):
    """name -> count, for the report of cut_sheets.main."""
    return {"ruby round: things to find": cut_things(c),
            "ruby round: cat things and the Christmas redraws": cut_one_square(c),
            "ruby round: roof tiles": cut_floor(c),
            "ruby round: store banner": cut_feature(c),
            # After the things: the ruby like the icon's goes over things_2's.
            **round8.cut_all(c, keep_old),
            **round9.cut_all(c),
            **round10.cut_all(c)}
