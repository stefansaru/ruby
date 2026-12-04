"""The app icon (APP-AST-005; owner, 2026-12-04: "there is the new app icon to
use, similar to the icon of amethyst with a questionmark, easier to see if it's
small"), made from sprites/icon_question.png (a cream question mark over a red
ruby, on a transparent ground) the way the sibling project amethyst has its
icon (flutter_launcher_icons there, written here without the package):

  android/app/src/main/res/mipmap-<density>/ic_launcher.png
        the legacy icon (Android 7 and older), transparent, 48 dp
  android/app/src/main/res/drawable-<density>/ic_launcher_foreground.png
        the adaptive icon's foreground, 108 dp drawn 16% inset (as amethyst's
        mipmap-anydpi-v26/ic_launcher.xml), the drawing inside the 66 dp
        circle every launcher mask keeps whole
  android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml, values/colors.xml
        the adaptive icon: a WHITE background (amethyst's, since its commit
        "white launcher-icon background") under that foreground
  ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png
        every size its Contents.json names, flattened onto white, no alpha
        (the App Store refuses an icon with alpha; amethyst's remove_alpha_ios)
  web/icons/Icon-192.png, Icon-512.png (transparent), Icon-maskable-192.png,
  Icon-maskable-512.png (white, inside the maskable safe circle), web/favicon.png
  sprites/store_icon.png
        the Play Store icon, 512 x 512, on white, opaque

Every write is atomic (tool/cut_sheets_extra.py). Run: py -3 tool/cut_icon.py
[--preview DIR] (the preview writes the icon at 48 and 192 px, square and in a
circle mask, into DIR and nothing else).
"""
import json
import sys
from pathlib import Path

from PIL import Image, ImageDraw

import cut_sheets_extra as extra

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "sprites" / "icon_question.png"
RES = ROOT / "android" / "app" / "src" / "main" / "res"
IOS = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
WEB = ROOT / "web"
STORE = ROOT / "sprites" / "store_icon.png"

WHITE = (255, 255, 255, 255)
BACKGROUND = "#FFFFFF"
# Pixels per dp at each Android density.
DENSITY = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
INSET = 0.16  # of each side, as amethyst's adaptive icon
# The adaptive icon is 108 dp; launchers keep at least a circle of 66 dp
# across its middle whole. 32 dp of radius leaves a dp to spare.
ADAPTIVE_DP, SAFE_RADIUS_DP = 108, 32
# Share of the side the drawing's height takes where nothing masks it: the
# legacy icon and the web icons; and on white, under the iOS and Play masks
# (rounded squares that cut only the corners).
FREE_HEIGHT, MASKED_HEIGHT = 0.88, 0.80
MASKABLE_RADIUS = 0.38  # of the side: inside the maskable safe circle (0.4)

ANYDPI = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
  <background android:drawable="@color/ic_launcher_background"/>
  <foreground>
      <inset
          android:drawable="@drawable/ic_launcher_foreground"
          android:inset="16%" />
  </foreground>
</adaptive-icon>
"""
# "paper" is the launch screen's colour (APP-UX-021, 2026-12-04: the game's
# paper, #EBDFC7); this file is written whole, so it must carry it too (a cut
# that dropped it broke the release build on 2026-12-04).
COLORS = f"""<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">{BACKGROUND}</color>
    <color name="paper">#EBDFC7</color>
</resources>
"""


def drawing():
    """The question mark and the ruby, cropped to what is drawn."""
    im = Image.open(SOURCE).convert("RGBA")
    box = im.getchannel("A").point(lambda a: 255 if a > 40 else 0).getbbox()
    return im.crop(box)


def scaled(piece, scale):
    """`piece` resized by `scale`, smoothing on premultiplied colours so the
    dark outline does not bleed a halo into the transparent ground."""
    size = (max(1, round(piece.width * scale)), max(1, round(piece.height * scale)))
    return piece.convert("RGBa").resize(size, Image.LANCZOS).convert("RGBA")


def reach(piece):
    """The farthest drawn pixel from the middle of `piece`, in its pixels."""
    a = piece.getchannel("A").load()
    cx, cy = piece.width / 2, piece.height / 2
    far = 0.0
    for y in range(piece.height):
        for x in range(piece.width):
            if a[x, y] > 40:
                far = max(far, ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5)
    return far


def placed(piece, side, scale, ground=None):
    small = scaled(piece, scale)
    tile = Image.new("RGBA", (side, side), ground or (0, 0, 0, 0))
    tile.alpha_composite(small, ((side - small.width) // 2, (side - small.height) // 2))
    return tile


def by_height(piece, side, share, ground=None):
    return placed(piece, side, share * side / piece.height, ground)


def by_reach(piece, side, radius, far, ground=None):
    """Scaled so that no drawn pixel lies farther than `radius` (pixels of
    the tile) from its middle."""
    return placed(piece, side, radius / far, ground)


def save(image, path):
    extra.save_png(image, path)


def save_text(text, path):
    extra.replace_file(path, lambda tmp: tmp.write_text(text, encoding="utf-8"))


def android(piece, far):
    for density, k in DENSITY.items():
        save(by_height(piece, round(48 * k), FREE_HEIGHT),
             RES / f"mipmap-{density}" / "ic_launcher.png")
        # The foreground PNG is drawn into the middle (1 - 2 * INSET) of the
        # 108 dp icon, so a dp there is side / (108 * (1 - 2 * INSET)) pixels.
        side = round(ADAPTIVE_DP * k)
        per_dp = side / (ADAPTIVE_DP * (1 - 2 * INSET))
        save(by_reach(piece, side, SAFE_RADIUS_DP * per_dp, far),
             RES / f"drawable-{density}" / "ic_launcher_foreground.png")
    save_text(ANYDPI, RES / "mipmap-anydpi-v26" / "ic_launcher.xml")
    save_text(COLORS, RES / "values" / "colors.xml")
    return 2 * len(DENSITY) + 2


def ios(piece):
    contents = json.loads((IOS / "Contents.json").read_text(encoding="utf-8"))
    done = 0
    for entry in contents["images"]:
        name = entry.get("filename")
        if not name:
            continue
        side = round(float(entry["size"].split("x")[0]) * int(entry["scale"][:-1]))
        save(by_height(piece, side, MASKED_HEIGHT, WHITE).convert("RGB"), IOS / name)
        done += 1
    return done


def web(piece, far):
    for side in (192, 512):
        save(by_height(piece, side, FREE_HEIGHT), WEB / "icons" / f"Icon-{side}.png")
        save(by_reach(piece, side, MASKABLE_RADIUS * side, far, WHITE),
             WEB / "icons" / f"Icon-maskable-{side}.png")
    save(by_height(piece, 16, 0.94), WEB / "favicon.png")
    return 5


def store(piece):
    save(by_height(piece, 512, MASKED_HEIGHT, WHITE).convert("RGB"), STORE)
    return 1


def preview(piece, far, out):
    """The icon as a phone shows it: the adaptive icon (white, foreground)
    masked to a circle and to a rounded square, and the legacy one, at 48
    and 192 px, each with the 66 dp safe circle drawn on a copy."""
    out.mkdir(parents=True, exist_ok=True)
    big = 432
    per_dp = big / ADAPTIVE_DP
    fg = by_reach(piece, round(big * (1 - 2 * INSET)), SAFE_RADIUS_DP * per_dp, far)
    full = Image.new("RGBA", (big, big), WHITE)
    full.alpha_composite(fg, ((big - fg.width) // 2, (big - fg.height) // 2))
    # The launcher shows the middle 72 dp of the 108.
    edge = round(18 * per_dp)
    shown = full.crop((edge, edge, big - edge, big - edge))
    sheet = Image.new("RGB", (16 + 4 * (192 + 16) + 3 * (48 + 16), 2 * (192 + 16) + 16),
                      (70, 90, 120))
    x = 16
    for shape in ("circle", "squircle", "legacy", "safe"):
        icon = shown.copy()
        mask = Image.new("L", icon.size, 0)
        d = ImageDraw.Draw(mask)
        if shape == "circle" or shape == "safe":
            d.ellipse((0, 0, icon.width - 1, icon.height - 1), fill=255)
        elif shape == "squircle":
            d.rounded_rectangle((0, 0, icon.width - 1, icon.height - 1),
                                radius=icon.width // 4, fill=255)
        else:
            icon = by_height(piece, icon.width, FREE_HEIGHT)
            mask = icon.getchannel("A")
        if shape == "safe":
            ring = ImageDraw.Draw(icon)
            r = 33 * per_dp
            c = icon.width / 2
            ring.ellipse((c - r, c - r, c + r, c + r), outline=(0, 160, 255, 255), width=2)
        icon.putalpha(mask)
        for side, y in ((192, 16), (48, 192 + 32)):
            small = icon.resize((side, side), Image.LANCZOS)
            sheet.paste(small, (x, y), small)
            if side == 48 and shape != "safe":
                sheet.paste(small, (16 + 4 * (192 + 16) + ["circle", "squircle",
                                    "legacy"].index(shape) * 64, 16), small)
        x += 192 + 16
    sheet.save(out / "icon_preview.png")
    return out / "icon_preview.png"


def make_all():
    if not SOURCE.exists():
        return 0
    piece = drawing()
    far = reach(piece)
    return android(piece, far) + ios(piece) + web(piece, far) + store(piece)


if __name__ == "__main__":
    if "--preview" in sys.argv:
        p = drawing()
        print(preview(p, reach(p), Path(sys.argv[sys.argv.index("--preview") + 1])))
    else:
        print(make_all(), "files written")
