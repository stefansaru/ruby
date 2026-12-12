---
file: anim/umbrella_v1_f0.png
id: umbrella
variant: v1 (frame f0)
frame: 0
kind: umbrella
group: animation
plan_id: F6
shows: "a red and white striped beach umbrella on a pole, with a patch of sand at its foot"
matches_name: yes
canvas: 64x64
object_box: 52x57
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach, flowers, paris]
areas: ["beach:Sand", "flowers:Tea Garden", "paris:Terrace"]
floors: [sand, grass, stone]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/umbrella_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [red and white striped canopy, dark pole, sand patch]
contains_other_kinds: []
issues: ["the whole canopy turns a little rather than only the rim flutters (both tries)"]
status: draft
review: ""
---

The drawing raw/umbrella_v1.png animated in place: the canopy edge flutters; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/umbrella_v1.gif.
