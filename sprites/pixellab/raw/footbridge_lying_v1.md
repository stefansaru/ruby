---
file: raw/footbridge_lying_v1.png
id: footbridge_lying
variant: v1
kind: footbridge
group: object
shows: a wooden footbridge of upright planks with a post-and-rail railing along both sides
matches_name: yes
canvas: 192x192
object_box: 175x114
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
contains: [plank deck, posts, rails on both sides, support blocks]
contains_other_kinds: []
issues: ["gaps between rails and posts are open (by nature, about 6%) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
review: ""
prompt: "wooden footbridge: planks with a handrail on both sides, lying across: its long front side facing the viewer, its length running left to right, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A plank footbridge lying across three squares, its deck of planks running front to back, square posts with two rails on the far and near sides and two short support blocks under it. No water or banks drawn.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: the gaps between rails and posts are open by nature (8b fault 5 allows rails and gaps).
