---
file: tiles/rock_v1.png
id: rock
variant: v1
kind: "floor: rock"
group: floor
shows: grey cracked rock slabs with dark crevices
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: n/a
modes: [cats, detective]
periods: n/a
places: [beach, forest]
areas: n/a
floors: n/a
occupancy: n/a
backed: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [grey rock, cracks]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "grey rock ground with cracks, flat ground texture seen straight from above, fills the whole tile, no border, no objects"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A tile of mid-grey rock broken into irregular slabs by dark cracks, light on the top faces.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/rock_v1_r6.png.
