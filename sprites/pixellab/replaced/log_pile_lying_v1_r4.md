---
file: replaced/log_pile_lying_v1_r4.png
id: log_pile_lying
variant: v1
kind: log pile
group: object
shows: a stack of cut logs seen at an angle with wood chips scattered around
matches_name: yes
canvas: 192x192
object_box: 162x112
squares: 3
orientation: lying
front_on: no
modes: [detective, cats, christmas]
periods: [today]
places: [forest, farm, camp, farm_cat, flats, cabin, workshop, stable, village, ski, frozenlake, winterpark]
areas: ["forest:Clearing", "forest:Pines", "forest:Path", "forest:Cave", "farm:Yard", "camp:Fire Ring", "camp:Tents", "camp:Woods", "farm_cat:Yard", "flats:Cellar", "cabin:Porch", "cabin:Snowy Yard", "workshop:Loading Bay", "stable:Sleigh Shed", "stable:Paddock", "stable:Pine Wood", "village:Snowy Lane", "ski:Pine Forest", "frozenlake:Fishing Hut", "frozenlake:Shore", "frozenlake:Island", "winterpark:Sledge Hill"]
floors: [grass, forest, path, rock, concrete, deck, snow, snowy_forest, wood]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [stacked logs, cut ends with rings, twigs, wood chips]
contains_other_kinds: []
issues: ["drawn at an angle: the log ends face the lower right in a corner view (8b fault 4)", wood chips and twigs scattered on the ground around it]
status: replaced
review: ""
prompt: "neat pile of cut firewood logs, round pale ends facing the viewer, lying across: its long front side facing the viewer, its length running left to right, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: corner view, chips round it"
---

A pyramid of brown logs with pale ringed ends turned toward the lower right, a few twigs and chips scattered on the ground around it. Not front-on.
