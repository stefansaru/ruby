---
file: anim/critter_rat_scurry_f0.png
id: critter_rat
variant: scurry (frame f0)
frame: 0
kind: rat
group: life
plan_id: C25
shows: "a cute grey rat with big pink ears, pink nose and a long pink tail, sitting up, facing right; first frame of the scurry loop"
matches_name: yes
canvas: 32x32
object_box: 30x31
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [castle, ancient_rome, pirate_cove, viking_farm]
areas: ["castle:Stables", "ancient_rome:Bakery", "pirate_cove:Hold", "viking_farm:Barn"]
floors: [straw, wood, stone, earth]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_rat_scurry_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["grey body", "pink ears", "long pink tail"]
contains_other_kinds: []
issues: ["the rat stays sitting up: reads more as fidgeting than running"]
status: draft
review: ""
---

The rat of critters/rat.png, animated in place: tail sways, legs shift. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_rat_scurry.gif.
