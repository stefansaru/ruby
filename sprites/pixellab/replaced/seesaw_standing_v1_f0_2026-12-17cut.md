---
file: anim/seesaw_standing_v1_f0.png
id: seesaw_standing
variant: v1
frame: 0
kind: seesaw
group: object
shows: "a seesaw made of a rough tree log running top to bottom, two stump seats on a pivot, vines round it"
matches_name: yes
canvas: 128x128
object_box: 51x121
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
animated: "yes: 8 frames, anim/seesaw_standing_v1_f0.png, anim/seesaw_standing_v1_f1.png, anim/seesaw_standing_v1_f2.png, anim/seesaw_standing_v1_f3.png, anim/seesaw_standing_v1_f4.png, anim/seesaw_standing_v1_f5.png, anim/seesaw_standing_v1_f6.png, anim/seesaw_standing_v1_f7.png"
casts_shadow: yes
blank_top: no
contains: [log plank, two short log stumps at the pivot, iron handle, vines, cut log end at the bottom]
contains_other_kinds: []
issues: [cut at the top edge of the canvas (the far end of the log touches it), reads more as a lying tree log or a totem than a playground seesaw]
status: draft
review: "owner 2026-12-12 (review 2): seesaw_standing -> not OK: v2 (please make the seesaw in the same style as seesaw_lying v2, with colored plastic; should perhaps animate seesaws with a simple animation. persons standing on seesaws should bob up and down together with the seesaw. ask me clarifications)"
prompt: "seesaw: a long plank on a central pivot with handles at both ends, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A long brown log lies from the top of the picture to the bottom with its cut end facing the viewer, two short stumps on either side at the middle as the pivot, a metal handle and green vines wound round it. It works as a rustic seesaw seen down a column but could be taken for a fallen tree. First of eight frames of the plank rocking.
