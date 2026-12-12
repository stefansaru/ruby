---
file: raw/cow_v1.png
id: cow
variant: v1
kind: cow
group: object
shows: "a black and white Holstein cow standing side-on, facing left"
matches_name: yes
canvas: 64x64
object_box: 60x45
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [farm, farm_cat]
areas: ["farm:Barn", "farm:Field", "farm_cat:Barn", "farm_cat:Field"]
floors: [wood, soil]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [black and white cow, pink udder, horns]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: black and white dairy cow standing
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A black-and-white spotted dairy cow in profile, head to the left, small horns and a pink udder, standing on four legs. Fits its square, no ground.
