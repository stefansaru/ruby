---
file: raw/duck_v1.png
id: duck
variant: v1
kind: duck
group: object
shows: "a white duck with an orange bill floating on a small blue water ripple, facing right"
matches_name: yes
canvas: 64x64
object_box: 43x34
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
animated: "yes: 9 frames, anim/duck_v1_f0.png, anim/duck_v1_f1.png, anim/duck_v1_f2.png, anim/duck_v1_f3.png, anim/duck_v1_f4.png, anim/duck_v1_f5.png, anim/duck_v1_f6.png, anim/duck_v1_f7.png, anim/duck_v1_f8.png"
casts_shadow: yes
blank_top: no
contains: [white duck, orange bill, blue water ripple]
contains_other_kinds: []
issues: ["water drawn under it: a blue ripple ring (8b fault 6)"]
status: draft
review: ""
prompt: "white duck with an orange beak, swimming"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A plump white duck side-on, head to the right with an orange bill, sitting on a thin ring of blue water. Small in its square.
