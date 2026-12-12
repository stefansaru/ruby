---
file: anim/critter_koi_swim_f0.png
id: critter_koi
variant: swim (frame f0)
frame: 0
kind: koi
group: life
plan_id: C12 (koi recolour)
shows: "the leaping fish recoloured orange as a koi, facing right; first frame of the swim loop"
matches_name: yes
canvas: 32x32
object_box: 23x28
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [monastery]
areas: ["monastery:Fishpond"]
floors: [water]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 8 frames, anim/critter_koi_swim_f0.png .. f7.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["orange curved body", "tail fin"]
contains_other_kinds: []
issues: ["recoloured from critter_fish_swim"]
status: draft
review: ""
---

The koi of critters/koi.png, animated in place: body bends head to tail, tail flicks. 8 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_koi_swim.gif.
