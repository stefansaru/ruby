# Tabletop tops: pictures moved to the id they show (2026-12-12, free fixes)

*Why:* one PixelLab call matched the tops' pictures to the wrong names (fix_free.json). Each
picture was looked at and moved to the top id whose prompt (tool/pixellab/prompts.json, the
`top` entries) it shows. Both variants kept; every moved file's .md says where it came from.

## Moved (old file -> new file)

| old | shows | new |
|---|---|---|
| raw/top_narrow_mug_v1 | upright smartphone | raw/top_narrow_phone_v1 |
| raw/top_narrow_mug_v2 | tilted smartphone | raw/top_narrow_phone_v2 |
| raw/top_narrow_phone_v1 | leafy plant in a terracotta pot | raw/top_narrow_plant_v1 |
| raw/top_narrow_phone_v2 | potted cactus with a pink flower | raw/top_narrow_plant_v2 |
| raw/top_narrow_vase_v1 | plate with fork and knife | raw/top_plates_set_v1 |
| raw/top_narrow_vase_v2 | blue and white plate, crossed pattern | raw/top_plates_set_v2 |
| raw/top_plates_set_v1 | blue bud vase with one tulip | raw/top_narrow_vase_v1 |
| raw/top_plates_set_v2 | two glass bud vases | raw/top_narrow_vase_v2 |
| raw/top_papers_v1 | card terminal with receipt | raw/top_pos_device_v1 |
| raw/top_papers_v2 | card terminal, blue screen | raw/top_pos_device_v2 |
| raw/top_pos_device_v1 | parchment and quill | raw/top_papers_v1 |
| raw/top_pos_device_v2 | sheet of paper and pen | raw/top_papers_v2 |

## Unused (match no id)

| old | shows | now |
|---|---|---|
| raw/top_narrow_plant_v1 | glass salt and pepper shakers | unused/salt_pepper_v1 |
| raw/top_narrow_plant_v2 | red and blue round shakers | unused/salt_pepper_v2 |

No id wants salt and pepper: top_narrow_salt_pepper is to become "coffees" (owner 2026-12-12:
"these are no longer salt and pepper").

## Kept on purpose

- raw/top_narrow_salt_pepper_v1/v2: the coffee cups and mugs stay under this id; the code renames
  it later.
- raw/top_chess_board_v1/v2: the playing cards and the board game box are deliberate (the owner
  replaced the tiny chess set); the id keeps its old name.

## Missing (need a new drawing)

- **top_narrow_mug** (red mug): no picture of its own after the shuffle. (The coffee v2 shows a
  red mug beside a white one, but it stays under top_narrow_salt_pepper.)
