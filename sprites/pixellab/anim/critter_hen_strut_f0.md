---
file: anim/critter_hen_strut_f0.png
id: critter_hen
variant: strut (frame f0)
frame: 0
kind: hen
group: life
plan_id: C16
shows: "a cute round brown hen with a red comb, standing, facing right; first frame of the strut loop"
matches_name: yes
canvas: 48x48
object_box: 36x43
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [farm, farm_cat, castle, viking_farm]
areas: ["farm:Yard", "castle:Courtyard", "viking_farm:Yard"]
floors: [earth, straw, cobble, gravel]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_hen_strut_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["brown body", "red comb and wattle", "yellow beak", "yellow legs"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The hen of critters/hen.png, animated in place: legs step, head bobs. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_hen_strut.gif.
