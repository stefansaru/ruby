---
file: raw/footbridge_lying_v2.png
id: footbridge_lying
variant: v2
kind: footbridge
group: object
shows: "a wooden footbridge with plank deck, posts and rope swags between rails, touching the left edge"
matches_name: yes
canvas: 192x192
object_box: 191x100
squares: 3
orientation: lying
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers, stable, frozenlake, winterpark]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal", "stable:Frozen Pond", "frozenlake:Open Ice", "winterpark:Frozen Pond"]
floors: [water, ice]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [plank deck, posts, rails, rope swags]
contains_other_kinds: []
issues: [touches the left edge of the canvas (cut at the edge), "gaps between rails are open (by nature, about 10%)"]
status: draft
review: ""
prompt: "wooden footbridge: planks with a handrail on both sides, lying across: its long front side facing the viewer, its length running left to right, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A wider plank bridge with mossy planks, posts, top rails and sagging ropes between them on both sides, filling the canvas width and touching its left edge.
