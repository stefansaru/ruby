---
file: replaced/steps_standing_v1_r4.png
id: steps_standing
variant: v1
kind: steps
group: object
shows: "a short flight of mossy stone steps with side walls, drawn at an angle"
matches_name: yes
canvas: 192x192
object_box: 141x116
squares: 3
orientation: standing
front_on: no
modes: [cats]
periods: [today]
places: [flats, rooftops]
areas: ["flats:Stairwell", "rooftops:Balcony", "rooftops:Alley", "rooftops:Roofs"]
floors: [stone, metal, cobble, roof_tiles]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [stone steps, side walls, moss, weeds, pebbles]
contains_other_kinds: []
issues: [drawn at an angle in a corner view (8b fault 4), wider than tall (141x116) for a standing object (check 5), weeds and pebbles round its foot]
status: replaced
review: ""
prompt: "short flight of stone steps, standing down a column: the steps rising toward the top, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: corner view, weeds and pebbles"
---

Five stone steps between two low side walls, turned diagonally so they climb toward the upper left, with moss and weeds.
