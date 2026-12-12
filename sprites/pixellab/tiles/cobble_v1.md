---
file: tiles/cobble_v1.png
id: cobble
variant: v1
kind: "ground tile"
group: floor
shows: "grey rounded cobblestones"
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: n/a
modes: []
periods: []
places: []
areas: []
floors: []
occupancy: n/a
tall: n/a
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: ["grey cobbles", "dark joints"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

Rounded grey cobblestones in rough rows with dark joints, filling the tile.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/cobble_v1_r6.png.
