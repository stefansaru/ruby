---
file: anim/palm_v1_f0.png
id: palm
variant: v1 (frame f0)
frame: 0
kind: palm
group: animation
plan_id: F37
shows: a palm tree with a curved ringed trunk and a fan of green fronds
matches_name: yes
canvas: 64x64
object_box: 50x59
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
animated: "yes: 8 frames, anim/palm_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [ringed trunk, fronds]
contains_other_kinds: []
issues: ["first try barely moved; retry"]
status: draft
review: ""
---

The drawing raw/palm_v1.png animated in place: the fronds sway; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/palm_v1.gif.
