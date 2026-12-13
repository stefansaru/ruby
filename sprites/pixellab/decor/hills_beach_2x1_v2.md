---
file: decor/hills_beach_2x1_v2.png
id: hills_beach_2x1
variant: v2
kind: decor hill
group: decor
shows: "a low mound of the sand floor's own colours with toy bucket, toy spade, seashells"
matches_name: yes
canvas: 128x128
object_box: 120x36
squares: "2 across, 1 down"
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach]
areas: ["beach:Dunes"]
floors: [sand]
occupancy: n/a (decor)
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [sand mound, toy bucket, toy spade, seashells]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-13 11:08 (input/decor_beachgrass.png, TODO.md); PixelLab create_1_direction_object on 2026-12-13, candidate r13/beach_2x1_c1.png, sand recoloured by tool/pixellab/sand_tones.py --soft"
---

Decor, not a clue object: a low mound of beach sand with small beach things that are no kind of the beach (never beach grass, a ball, a towel, a swim ring or a rock), in the sand floor's own colours, its outline softened into the floor, laid by code (board_decor.dart). What it shows is listed in `decorShows` and checked against the place's kinds (test/widgets/decor_hills_test.dart). Replaces the mounds with beach grass tufts of 2026-12-12 (replaced/hills_sand_*_r13).
