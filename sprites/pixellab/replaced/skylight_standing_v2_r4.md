---
file: replaced/skylight_standing_v2_r4.png
id: skylight_standing
variant: v2
kind: skylight
group: object
shows: an arched dormer window in a patch of mossy grey slate roof
matches_name: no
canvas: 128x128
object_box: 110x102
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
contains: [arched dormer window, slate roof patch, moss]
contains_other_kinds: []
issues: ["shows an arched dormer window standing up from the roof, not a flat skylight; reads as the window kind", a patch of slate roof drawn round it (8b fault 6), wider than tall (110x102) for a standing object (check 5)]
status: replaced
review: ""
prompt: "roof skylight: a glass window frame set in roof tiles, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: a dormer window, not a flat skylight"
---

A small arched dormer with a curved roof and a dark many-paned window, rising from a square patch of mossy grey slates. A player would read it as a window in a roof, not a skylight lying flat.
