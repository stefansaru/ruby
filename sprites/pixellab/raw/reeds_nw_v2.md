---
file: raw/reeds_nw_v2.png
id: reeds_nw
variant: v2
kind: reeds
group: object
shows: three clumps of reeds and bulrushes with water ripples at the base
matches_name: yes
canvas: 128x128
object_box: 107x105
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
contains: [green reeds, bulrush heads, water ripples]
contains_other_kinds: []
issues: ["water drawn under it: ripple lines at the base (8b fault 6)", "the L/corner shape is weak: three separate clumps"]
status: draft
review: ""
prompt: mirror (left to right) of reeds_ne
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

Three separate reed clumps of rising height from left to right with bulrush heads, each standing in a ring of blue water ripples.
