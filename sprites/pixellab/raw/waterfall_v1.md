---
file: raw/waterfall_v1.png
id: waterfall
variant: v1
kind: waterfall
group: object
shows: "a waterfall pouring over mossy rocks into a foaming pool, cut at the left edge"
matches_name: yes
canvas: 64x64
object_box: 61x60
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
animated: "yes: 9 frames, anim/waterfall_v1_f0.png, anim/waterfall_v1_f1.png, anim/waterfall_v1_f2.png, anim/waterfall_v1_f3.png, anim/waterfall_v1_f4.png, anim/waterfall_v1_f5.png, anim/waterfall_v1_f6.png, anim/waterfall_v1_f7.png, anim/waterfall_v1_f8.png"
casts_shadow: yes
blank_top: no
contains: [falling water, mossy rocks, foam pool]
contains_other_kinds: []
issues: [cut at the left edge of the canvas]
status: draft
review: ""
prompt: "small waterfall: water pouring over a mossy rock ledge into a foaming pool"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

White-blue water pouring from upper left over grey mossy rocks into a small foaming pool, the rocks running into the left edge.
