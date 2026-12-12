---
file: anim/campfire_v2_f0.png
id: campfire
variant: v2
frame: 0
kind: campfire
group: object
shows: a campfire of split logs in a wide ring of grey stones with orange flames
matches_name: yes
canvas: 64x64
object_box: 62x59
squares: 1
orientation: front
front_on: yes
modes: [detective]
periods: [today]
places: [forest, camp]
areas: ["forest:Cave", "camp:Fire Ring"]
floors: [rock, path]
occupancy: block
backed: no
tall: no
emits_light: yes
animated: "yes: 5 frames, anim/campfire_v2_f0.png, anim/campfire_v2_f1.png, anim/campfire_v2_f2.png, anim/campfire_v2_f3.png, anim/campfire_v2_f4.png"
casts_shadow: yes
blank_top: no
contains: [ring of grey stones, split logs, orange flames, embers]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): campfire (make sure these are animated)"
prompt: "campfire: crossed logs ringed with stones, orange flames"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A wider, flatter stone ring than v1 with a pile of split logs and glowing embers, flames rising from the middle. First of five flame frames. Reads clearly as a campfire.
