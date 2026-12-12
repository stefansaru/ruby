---
file: raw/fallen_tree_standing_v1.png
id: fallen_tree_standing
variant: v1
kind: fallen tree
group: object
shows: "a broken tree trunk with moss, a branch and a cut end at the bottom, running down the column"
matches_name: yes
canvas: 192x192
object_box: 82x165
squares: 3
orientation: standing
front_on: no
modes: [detective, christmas]
periods: [today]
places: [forest, camp, stable, ski, frozenlake, winterpark]
areas: ["forest:Clearing", "forest:Pines", "forest:Path", "camp:Fire Ring", "camp:Tents", "camp:Woods", "stable:Pine Wood", "ski:Slope", "ski:Pine Forest", "frozenlake:Shore", "frozenlake:Island", "winterpark:Sledge Hill"]
floors: [grass, forest, path, snowy_forest, snow]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [tree trunk, cut end with rings, broken top, side branch, moss, leaves]
contains_other_kinds: []
issues: ["ambiguous: the trunk with its jagged top and ring end can read as an upright broken trunk (a tower) rather than a log lying down the column (8b fault 4)"]
status: draft
review: ""
prompt: "fallen tree trunk lying on the ground with bark, a broken branch and moss, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
fix_round4: "kept: one new try drew the same 3/4 log (ring end at the bottom); v2 replaced only for its grass"
---

A thick brown trunk from the top of the picture to the bottom, its ringed cut end facing the viewer at the bottom, a broken jagged top, one short branch and patches of green moss and leaves. Meant to lie along three squares, but the shading makes it look like a standing stump.
