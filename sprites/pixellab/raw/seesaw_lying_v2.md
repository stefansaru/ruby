---
file: raw/seesaw_lying_v2.png
id: seesaw_lying
variant: v2
kind: seesaw
group: object
shows: "a coloured plastic seesaw: yellow seats, a blue and a red half, a green pivot and black tyres, plus a stray fragment at the bottom"
matches_name: yes
canvas: 128x128
object_box: 118x94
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
animated: "yes: 8 frames, anim/seesaw_lying_v2_f0.png, anim/seesaw_lying_v2_f1.png, anim/seesaw_lying_v2_f2.png, anim/seesaw_lying_v2_f3.png, anim/seesaw_lying_v2_f4.png, anim/seesaw_lying_v2_f5.png, anim/seesaw_lying_v2_f6.png, anim/seesaw_lying_v2_f7.png"
casts_shadow: yes
blank_top: no
contains: [yellow seats with handles, blue and red plank halves, green metal pivot, black tyres, fragment of another drawing]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): seesaw_lying (should perhaps animate seesaws with a simple animation. persons standing on seesaws should bob up and down together with the seesaw. ask me clarifications)"
prompt: "seesaw: a long plank on a central pivot with handles at both ends, lying across: its long front side facing the viewer, its length running left to right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A cheerful playground seesaw with yellow moulded seats and handles at the ends, the plank blue on the left and red on the right, on a green metal A-frame with black tyres under the ends. A dark handle from another drawing pokes up at the bottom edge.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): removed the fragment of another drawing (a dark handle) cut by the bottom edge (382 px).
