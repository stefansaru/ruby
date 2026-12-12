---
file: anim/critter_crab_scuttle_f0.png
id: critter_crab
variant: scuttle (frame f0)
frame: 0
kind: crab
group: life
plan_id: C7
shows: "a cute orange-red crab with two raised claws and eyes on stalks, front view; first frame of the scuttle loop"
matches_name: yes
canvas: 32x32
object_box: 30x26
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [beach, pirate_cove]
areas: ["beach:Sand", "beach:Rocks", "pirate_cove:Beach"]
floors: [sand, rock]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_crab_scuttle_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["round shell", "two claws", "eye stalks", "six legs"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The crab of critters/crab.png, animated in place: legs walk sideways. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_crab_scuttle.gif.
