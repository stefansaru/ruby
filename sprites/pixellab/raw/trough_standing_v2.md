---
file: raw/trough_standing_v2.png
id: trough_standing
variant: v2
kind: trough
group: object
shows: "a wooden water trough with blue water and weeds round its foot, running down the column"
matches_name: yes
canvas: 128x128
object_box: 61x113
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [farm, farm_cat, stable]
areas: ["farm:Barn", "farm:Field", "farm:Yard", "farm_cat:Barn", "farm_cat:Field", "farm_cat:Yard", "stable:Stalls", "stable:Paddock"]
floors: [wood, soil, path, straw, snow]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [wooden trough, blue water, iron bands, weeds]
contains_other_kinds: []
issues: ["weeds round its foot (ground, 8b fault 6)"]
status: draft
review: ""
prompt: "farm water trough: a long low open box of thick wooden planks bound by two iron bands, straight on the ground, full of blue water with a lighter rim, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture; the water a long strip, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

The same trough as v1 with green weeds and leaves growing round its foot.
