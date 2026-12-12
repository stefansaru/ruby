---
file: anim/critter_kitchen_beetle_scuttle_f0.png
id: critter_kitchen_beetle
variant: scuttle (frame f0)
frame: 0
kind: kitchen beetle
group: life
plan_id: C2
shows: "a small round shiny brown cartoon beetle with short legs and two curled antennae (the kitchen cockroach as a cartoon beetle), facing right; first frame of the scuttle loop"
matches_name: yes
canvas: 32x32
object_box: 28x23
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective]
periods: []
places: [home]
areas: ["home:Kitchen"]
floors: [tile, wood]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_kitchen_beetle_scuttle_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["round brown shell", "six short legs", "two curled antennae"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The kitchen beetle of critters/kitchen_beetle.png, animated in place: six legs walk, antennae bob. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_kitchen_beetle_scuttle.gif.
