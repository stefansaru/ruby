---
file: raw/wrapping_table_lying_v1.png
id: wrapping_table_lying
variant: v1
kind: wrapping table
group: object
shows: "a long wooden wrapping bench with blue paper unrolled, a red ribbon spool and red scissors"
matches_name: yes
canvas: 128x128
object_box: 127x73
squares: 2
orientation: lying
front_on: yes
modes: [christmas]
periods: [today]
places: [workshop]
areas: ["workshop:Wrapping Room"]
floors: [festive_carpet]
occupancy: block
backed: no
tall: no
emits_light: no
animated: "yes: 8 frames, anim/wrapping_table_lying_v1_f0.png .. f7.png (PixMiniMax, 2026-12-13): the scissors snip, the ribbon end moves"
casts_shadow: yes
blank_top: no
contains: [wooden bench, paper roll, wrapping paper, ribbon spool, scissors]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-13 (input/tall_choices.txt): Regenerate, rising at most about a quarter square; redrawn in round r9"
prompt: "r9, 2026-12-13: create_object_pro_flash (one direction, high top-down), drawn low and front-on to rise at most about 16 art px; the prompt is in tool/pixellab/prompts.json notes and output/progress"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A long panelled wooden bench with a light top: a roll of blue patterned paper unrolled across its left half, a spool of red ribbon and a pair of red scissors at the right. Animated: the scissors snip and the ribbon end moves (anim/ f0 to f7).
