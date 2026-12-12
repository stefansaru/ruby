---
file: anim/seesaw_standing_v2_f0.png
id: seesaw_standing
variant: v2
frame: 0
kind: seesaw
group: object
shows: "an industrial seesaw: a dark wooden plank with riveted iron fittings, a black fulcrum box and iron seats, running top to bottom"
matches_name: yes
canvas: 128x128
object_box: 44x124
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [park, winterpark]
areas: ["park:Playground", "winterpark:Playground"]
floors: [sand, snow]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: "yes: 8 frames, anim/seesaw_standing_v2_f0.png, anim/seesaw_standing_v2_f1.png, anim/seesaw_standing_v2_f2.png, anim/seesaw_standing_v2_f3.png, anim/seesaw_standing_v2_f4.png, anim/seesaw_standing_v2_f5.png, anim/seesaw_standing_v2_f6.png, anim/seesaw_standing_v2_f7.png"
casts_shadow: yes
blank_top: no
contains: [wooden plank, riveted iron seats at both ends, black iron fulcrum box, handles]
contains_other_kinds: []
issues: [cut at the top edge of the canvas, dark wood and iron instead of the coloured plastic of seesaw_lying v2 the owner asked for (review 2)]
status: draft
review: "owner 2026-12-12 (review 2): seesaw_standing -> not OK: v2 (please make the seesaw in the same style as seesaw_lying v2, with colored plastic; should perhaps animate seesaws with a simple animation. persons standing on seesaws should bob up and down together with the seesaw. ask me clarifications)"
prompt: "seesaw: a long plank on a central pivot with handles at both ends, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A dark plank running down the column with heavy riveted iron seats at the far and near ends and a black iron box at the pivot. Front-on and straight, but grim and mechanical, not the cheerful plastic seesaw of the lying v2. First of eight rocking frames.
