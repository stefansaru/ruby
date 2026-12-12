---
file: tiles/forest_v1.png
id: forest
variant: v1
kind: "ground tile"
group: floor
shows: "dense dark green foliage with brown leaf litter seen from above"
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
contains: ["dark green foliage clumps", "dark earth", "brown and orange leaves"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A forest floor or canopy texture: dark green leafy clumps over dark earth scattered with brown, orange and red leaves.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/forest_v1_r6.png.
