---
file: raw/waterfall_v2.png
id: waterfall
variant: v2
kind: waterfall
group: object
shows: "a wide waterfall falling into a round pool between mossy rocks, filling the canvas"
matches_name: yes
canvas: 64x64
object_box: 63x62
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [forest, park]
areas: ["forest:Lake", "park:Pond"]
floors: [water]
occupancy: block
backed: no
tall: yes
emits_light: no
animated: "yes: 9 frames, anim/waterfall_v2_f0.png, anim/waterfall_v2_f1.png, anim/waterfall_v2_f2.png, anim/waterfall_v2_f3.png, anim/waterfall_v2_f4.png, anim/waterfall_v2_f5.png, anim/waterfall_v2_f6.png, anim/waterfall_v2_f7.png, anim/waterfall_v2_f8.png"
casts_shadow: yes
blank_top: no
contains: [falling water, mossy rocks, pool]
contains_other_kinds: []
issues: [fills the canvas and touches the right and bottom edges (cut)]
status: draft
review: ""
prompt: "small waterfall: water pouring over a mossy rock ledge into a foaming pool"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A broad fall of water between mossy rocks dropping into a round blue pool, the whole picture almost square to the canvas and cut at the right and bottom.
