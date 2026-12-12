---
file: anim/swing_v2_f0.png
id: swing
variant: v2 (frame f0)
frame: 0
kind: swing
group: animation
plan_id: F3
shows: "a dark weathered A-frame swing with a plank seat on two ropes"
matches_name: yes
canvas: 64x64
object_box: 56x58
squares: 1
orientation: front
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [park, winterpark]
areas: ["park:Playground", "winterpark:Playground"]
floors: [sand, snow]
occupancy: sit
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/swing_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [A-frame, top beam, two ropes, plank seat]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/swing_v2.png animated in place: the seat sways on its ropes; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/swing_v2.gif.
