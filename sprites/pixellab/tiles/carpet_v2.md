---
file: tiles/carpet_v2.png
id: tiles/carpet
variant: v2
kind: floor
group: floor
shows: "a plain red carpet texture"
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: yes
modes: [cats, christmas, detective]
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
contains: [red carpet weave]
contains_other_kinds: []
issues: []
status: draft
---

A flat tile of red carpet with a fine darker weave, filling the square. The three variants are nearly identical.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/carpet_v2_r6.png.
