---
file: tiles/roof_tiles_v1.png
id: roof_tiles
variant: v1
kind: floor tile
group: floor
shows: "a tile of orange terracotta roof tiles in rows"
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: "tile"
orientation: flat
front_on: yes
modes: ["detective", "cats", "christmas"]
periods: []
places: []
areas: []
floors: []
occupancy: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: ["rows of curved terracotta tiles"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---
Rows of curved orange-red clay roof tiles, seen from above.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/roof_tiles_v1_r6.png.
