---
file: raw/skylight_standing_v1.png
id: skylight_standing
variant: v1
kind: skylight
group: object
shows: a pitched glazed ridge skylight set in a patch of terracotta roof tiles
matches_name: yes
canvas: 128x128
object_box: 110x106
squares: 2
orientation: standing
front_on: yes
modes: [cats]
periods: [today]
places: [rooftops]
areas: ["rooftops:Roofs"]
floors: [roof_tiles]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [glazed ridge skylight, wooden frame, terracotta roof tiles]
contains_other_kinds: []
issues: ["a whole patch of roof tiles drawn round it: ground under the object that the board's roof floor already draws (8b fault 6)", "a raised pitched lantern light, not flat, though skylight is a flat kind with no shadow", wider than tall (110x106) for a standing object (check 5)]
status: draft
review: ""
prompt: "roof skylight: a glass window frame set in roof tiles, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A long glazed skylight with a ridge down its middle and a wooden frame, set into a trapezoid patch of terracotta roof tiles that fills most of the canvas.
