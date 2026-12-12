---
file: raw/reeds_nw_v1.png
id: reeds_nw
variant: v1
kind: reeds
group: object
shows: "a clump of reeds and bulrushes, taller at the right, with water ripples at the base"
matches_name: yes
canvas: 128x128
object_box: 112x109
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
contains: ["green reeds", "brown bulrush heads"]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: mirror (left to right) of reeds_ne
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

Green reed blades with brown bulrush heads, a taller mass on the right and lower clumps on the left so that the top-left is emptier, with pale blue water ripples and bubbles drawn round the foot.

Fix round 7 (2026-12-12, minor list): the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). The old picture is replaced/reeds_nw_v1_r7.png.
