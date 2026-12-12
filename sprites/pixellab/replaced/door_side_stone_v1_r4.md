---
file: replaced/door_side_stone_v1_r4.png
id: door_side_stone
variant: v1
kind: wall door side (stone)
group: wall
shows: a stone door post with a wooden plank door drawn swung out in perspective
matches_name: yes
canvas: 64x64
object_box: 14x62
squares: 1
orientation: door_side
front_on: yes
modes: [detective]
periods: n/a
places: [museum]
areas: n/a
floors: n/a
occupancy: n/a
backed: n/a
tall: no
emits_light: no
animated: no
casts_shadow: n/a (wall piece)
blank_top: no
contains: [pale stone post, wooden plank door, handle]
contains_other_kinds: []
issues: ["the wooden leaf is drawn as a trapezoid swung out from the post, so it reads as a door ajar (8b fault 11)"]
status: replaced
review: ""
prompt: "tall arched wooden door, in a pale stone block wall with a carved cap: a closed door in a wall running from top to bottom, seen from above: a narrow strip with the door's top edge"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: door leaf drawn swung out (ajar)"
---

A pale stone jamb with a brown plank door hinged on it; the door leaf is drawn wider at the bottom, opening toward the viewer, so the door looks partly open rather than closed in a side wall.
