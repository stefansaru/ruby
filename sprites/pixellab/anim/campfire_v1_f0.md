---
file: anim/campfire_v1_f0.png
id: campfire
variant: v1
frame: 0
kind: campfire
group: object
shows: a campfire of crossed logs in a ring of grey stones with tall orange flames
matches_name: yes
canvas: 64x64
object_box: 56x62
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
animated: "yes: 5 frames, anim/campfire_v1_f0.png, anim/campfire_v1_f1.png, anim/campfire_v1_f2.png, anim/campfire_v1_f3.png, anim/campfire_v1_f4.png"
casts_shadow: yes
blank_top: no
contains: [ring of grey stones, crossed logs, orange and yellow flames, sparks]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): campfire (make sure these are animated)"
prompt: "campfire: crossed logs ringed with stones, orange flames"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A round ring of about ten grey stones seen from the front and above, two or three brown logs crossed inside it and a tall orange-yellow flame with a few sparks. First of five flame frames. Nothing stands under it; it fills most of its square.
