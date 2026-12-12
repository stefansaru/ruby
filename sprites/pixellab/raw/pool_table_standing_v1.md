---
file: raw/pool_table_standing_v1.png
id: pool_table_standing
variant: v1
kind: pool table
group: object
shows: "redrawn narrow: 64 px wide, 113 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 64x113
squares: 2
orientation: standing
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [hotel, hotel_vintage, workshop]
areas: ["hotel:Bar", "hotel_vintage:Bar", "workshop:Break Room"]
floors: [wood, festive_carpet]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [green felt, wooden frame, pockets, racked balls, loose balls, cue, legs]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "billiard table: green felt, wooden rails, six pockets, a few balls, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
fix_round4: "disputed, kept: reads as a pool table running down the column; the widening is the 3/4 view"
---

A pool table with dark wood rails and six pockets, green felt, a triangle of racked balls, a few loose balls and a cue on the felt, its far end narrower than its near end. No holes in the felt.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 64 px wide and 113 tall (1-direction object, 128 canvas, 67 px wide, narrowed to 64 by taking out its 3 most repeated columns), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/pool_table_standing_v1_r6.png.
