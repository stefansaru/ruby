---
file: raw/reeds_nw_v2.png
id: reeds_nw
variant: v2
kind: reeds
group: object
shows: three clumps of reeds and bulrushes with water ripples at the base
matches_name: yes
canvas: 128x128
object_box: 107x100
squares: corner
orientation: nw
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers, stable, frozenlake, winterpark]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal", "stable:Frozen Pond", "frozenlake:Open Ice", "winterpark:Frozen Pond"]
floors: [water, ice]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["green reeds", "bulrush heads"]
contains_other_kinds: []
issues: ["the L/corner shape is weak: three separate clumps (disputed and kept, fix round 7, 2026-12-12: the right clump rises to the top and the left ones stay low, so the top-left quarter is empty)"]
status: draft
review: ""
prompt: mirror (left to right) of reeds_ne
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

Three separate reed clumps of rising height from left to right with bulrush heads, each standing in a ring of blue water ripples.

Fix round 7 (2026-12-12, minor list): the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). The corner shape is disputed (see issues). The old picture is replaced/reeds_nw_v2_r7.png.
