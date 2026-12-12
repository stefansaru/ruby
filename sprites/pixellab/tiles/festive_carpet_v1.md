---
file: tiles/festive_carpet_v1.png
id: festive_carpet
variant: v1
kind: floor
group: floor
shows: deep red carpet with small gold and green motifs
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, frozenlake, grandma, wintercity, workshop]
areas: []
floors: []
occupancy: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [red carpet, gold motifs, green motifs]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A full tile of deep red carpet with a scattered small pattern of gold crosses and green leaves.

Data from the prompts.json entry `floor_festive_carpet`.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/festive_carpet_v1_r6.png.
