---
file: raw/pool_table_standing_v2.png
id: pool_table_standing
variant: v2
kind: pool table
group: object
shows: "redrawn narrow: 64 px wide, 112 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 64x112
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
contains: [green felt, grey-brown wooden frame, net pockets, scattered balls, cue, cabriole legs]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "billiard table: green felt, wooden rails, six pockets, a few balls, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
fix_round4: "disputed, kept: reads as a pool table running down the column; the widening is the 3/4 view"
---

An older pool table with a greyish frame, net pockets, carved legs, a long cue across the felt and scattered coloured balls, drawn in perspective. Felt solid.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 64 px wide and 112 tall (1-direction object, 128 canvas, 71 px wide, narrowed to 64 by taking out its 7 most repeated columns), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/pool_table_standing_v2_r6.png.
