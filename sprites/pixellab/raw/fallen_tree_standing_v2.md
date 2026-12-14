---
file: raw/fallen_tree_standing_v2.png
id: fallen_tree_standing
variant: v2
kind: fallen tree
group: object
shows: "redrawn narrow: 64 px wide, 157 tall, down one column"
matches_name: yes
canvas: 192x192
object_box: 64x157
squares: 3
orientation: standing
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [forest, camp, stable, ski, frozenlake, winterpark]
areas: ["forest:Clearing", "forest:Pines", "forest:Path", "camp:Fire Ring", "camp:Tents", "camp:Woods", "stable:Pine Wood", "ski:Slope", "ski:Pine Forest", "frozenlake:Shore", "frozenlake:Pine Point", "winterpark:Sledge Hill"]
floors: [grass, forest, path, snowy_forest, snow]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [trunk, moss, branch stub, cut ring end]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "fallen tree trunk lying on the ground with bark, a broken branch and moss, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A fallen tree trunk seen from high above running down the column: bark with green moss, one broken branch stub on its right, the pale cut end with rings at the bottom and splintered branches at the top. No grass or leaves. Fix round 4 (2026-12-12): redrawn; the old picture is in replaced/.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 64 px wide and 157 tall (the old drawing (70 px wide, replaced/fallen_tree_standing_v2_r6.png) narrowed to 64 by taking out its 6 most repeated columns), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/fallen_tree_standing_v2_r6.png.
