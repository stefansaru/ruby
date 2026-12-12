---
file: anim/wrapping_table_standing_v2_f0.png
id: wrapping_table_standing
variant: v2 (frame f0)
frame: 0
kind: wrapping table
group: animation
plan_id: F40
shows: "a wooden wrapping table down the column with a gift, paper unrolled along it, ribbon, scissors and tape"
matches_name: yes
canvas: 128x128
object_box: 83x114
squares: "2"
orientation: standing
front_on: yes
modes: ["christmas"]
periods: ["today"]
places: ["workshop"]
areas: ["workshop:Wrapping Room"]
floors: ["festive_carpet"]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/wrapping_table_standing_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [wooden table, gift, wrapping paper, ribbon spool, scissors, tape]
contains_other_kinds: []
issues: ["the motion is faint (1-5% of pixels)"]
status: draft
review: ""
---

The drawing raw/wrapping_table_standing_v2.png animated in place: a ribbon end curls; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/wrapping_table_standing_v2.gif.
