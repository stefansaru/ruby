---
file: anim/critter_snake_slither_f0.png
id: critter_snake
variant: slither (frame f0)
frame: 0
kind: snake
group: life
plan_id: C23
shows: "a friendly cute green cartoon snake in an S curve with its head raised, facing right; first frame of the slither loop"
matches_name: yes
canvas: 48x48
object_box: 43x40
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [pirate_cove]
areas: ["pirate_cove:Jungle"]
floors: ["jungle floor"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 8 frames, anim/critter_snake_slither_f0.png .. f7.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["green body", "pale belly", "big friendly eyes"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The snake of critters/snake.png, animated in place: a wave runs along the body. 8 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_snake_slither.gif.
