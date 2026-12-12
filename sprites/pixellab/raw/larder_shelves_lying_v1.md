---
file: raw/larder_shelves_lying_v1.png
id: larder_shelves_lying
variant: v1
kind: larder shelves
group: object
shows: "wide wooden larder shelves of jars, crocks, sacks and hanging garlic and herbs"
matches_name: yes
canvas: 128x128
object_box: 105x94
squares: 2
orientation: lying
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin]
areas: ["cabin:Pantry"]
floors: [tile]
occupancy: block
backed: no
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [wooden shelving, jars of preserves, clay crocks, small sacks, hanging garlic and herbs]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "larder shelves: wooden shelves of jars, tins and sacks, lying across: its long front side facing the viewer, its length running left to right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A wide dark wood shelving unit with two bays: preserves in jars, round clay pots and small sacks on three shelves, bunches of garlic and herbs hanging at the top left. Front-on across two squares.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): filled the small enclosed specks of transparency between the jars with the surrounding shelf colour (168 px).
