---
file: tiles/deck_v1.png
id: deck
variant: v1
kind: "floor: deck"
group: floor
shows: dark brown horizontal deck planks with nail heads and seams
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: n/a
modes: [cats, christmas, detective]
periods: n/a
places: [beach, cabin, flats, frozenlake, ship, ship_vintage, ski]
areas: n/a
floors: n/a
occupancy: n/a
backed: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [brown planks, nail heads, seams]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "ship deck of honey-brown planks with dark caulk lines, flat ground texture seen straight from above, fills the whole tile, no border, no objects"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A tile of darker brown planks laid left to right in staggered lengths with black seams and small nail heads.

Lightened round 6 (2026-12-12): every pixel raised by one curve (HSV: value v^(1/(1+2t)), saturation x(1-0.45t), hue kept; t chosen per tile so the mean brightness is 125, over the APP-AST-004 floor of 115 in test/widgets/art_test.dart). Texture order and seams unchanged (a per-pixel map). The old tile is replaced/deck_v1_r6.png.
