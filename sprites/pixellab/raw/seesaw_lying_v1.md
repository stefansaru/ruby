---
file: raw/seesaw_lying_v1.png
id: seesaw_lying
variant: v1
kind: seesaw
group: object
shows: "a wooden plank seesaw on a wooden A-frame pivot with handles and black tyres under each end, plus a stray fragment at the bottom"
matches_name: yes
canvas: 128x128
object_box: 118x93
squares: 2
orientation: lying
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
animated: "yes: 8 frames, anim/seesaw_lying_v1_f0.png, anim/seesaw_lying_v1_f1.png, anim/seesaw_lying_v1_f2.png, anim/seesaw_lying_v1_f3.png, anim/seesaw_lying_v1_f4.png, anim/seesaw_lying_v1_f5.png, anim/seesaw_lying_v1_f6.png, anim/seesaw_lying_v1_f7.png"
casts_shadow: yes
blank_top: no
contains: [wooden plank, A-frame pivot, two handles, two black tyres, fragment of another drawing]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): seesaw_lying (should perhaps animate seesaws with a simple animation. persons standing on seesaws should bob up and down together with the seesaw. ask me clarifications)"
prompt: "seesaw: a long plank on a central pivot with handles at both ends, lying across: its long front side facing the viewer, its length running left to right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A long wooden plank lying across two squares on a triangular wooden pivot, a black handle near each end and a half-buried black tyre under each end as a bumper. At the bottom centre the top of a round log from a neighbouring drawing is cut by the edge.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): removed the fragment of another drawing (a round log end) cut by the bottom edge (329 px).
