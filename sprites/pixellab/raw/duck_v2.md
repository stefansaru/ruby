---
file: raw/duck_v2.png
id: duck
variant: v2
kind: duck
group: object
shows: "a white duck with an orange bill floating on a small blue water ripple, facing left"
matches_name: yes
canvas: 64x64
object_box: 43x33
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal"]
floors: [water]
occupancy: block
backed: no
tall: no
emits_light: no
animated: "yes: 9 frames, anim/duck_v2_f0.png, anim/duck_v2_f1.png, anim/duck_v2_f2.png, anim/duck_v2_f3.png, anim/duck_v2_f4.png, anim/duck_v2_f5.png, anim/duck_v2_f6.png, anim/duck_v2_f7.png, anim/duck_v2_f8.png"
casts_shadow: yes
blank_top: no
contains: ["white duck", "orange bill"]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "white duck with an orange beak, swimming"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

The same white duck as v1 facing left with its neck raised, on a thin blue water ripple.

Fix round 7 (2026-12-12, minor list): the blue water ring under it erased (Pillow: only the blue pixels outside the duck's outline); the board draws the water (8b fault 6). The old picture is replaced/duck_v2_r7.png.
