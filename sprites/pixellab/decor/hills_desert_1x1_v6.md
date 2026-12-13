---
file: decor/hills_desert_1x1_v6.png
id: hills_desert_1x1
variant: v6
kind: decor hill
group: decor
shows: "a low mound of the sand floor's own colours with tumbleweed, wind ripples"
matches_name: yes
canvas: 64x64
object_box: 62x39
squares: "1 across, 1 down"
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [desert]
areas: ["desert:High Dunes"]
floors: [sand]
occupancy: n/a (decor)
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [sand mound, tumbleweed, wind ripples]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-13 11:08 (input/decor_beachgrass.png, TODO.md); PixelLab create_1_direction_object on 2026-12-13, candidate r13/desert_1x1_c9.png, sand recoloured by tool/pixellab/sand_tones.py --soft"
---

Decor, not a clue object: a low mound of desert sand with dry desert things (never a cactus, a palm, a rock, nor anything of a beach), in the sand floor's own colours, its outline softened into the floor, laid by code (board_decor.dart). What it shows is listed in `decorShows` and checked against the place's kinds (test/widgets/decor_hills_test.dart). Replaces the mounds with beach grass tufts of 2026-12-12 (replaced/hills_sand_*_r13).
