---
file: anim/palm_v2_f0.png
id: palm
variant: v2 (frame f0)
frame: 0
kind: palm
group: animation
plan_id: F37
shows: "a palm tree with a curved trunk, green fronds and a small patch of sand at its foot"
matches_name: yes
canvas: 64x64
object_box: 54x62
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach]
areas: ["beach:Sand", "beach:Dunes"]
floors: [sand]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/palm_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [ringed trunk, fronds, sand patch]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/palm_v2.png animated in place: the fronds sway; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/palm_v2.gif.
