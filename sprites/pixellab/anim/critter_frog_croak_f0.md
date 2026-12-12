---
file: anim/critter_frog_croak_f0.png
id: critter_frog
variant: croak (frame f0)
frame: 0
kind: frog
group: life
plan_id: C11
shows: "a cute green frog sitting with a pale belly and big eyes, front-facing three-quarter view; first frame of the croak loop"
matches_name: yes
canvas: 32x32
object_box: 27x24
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [forest, farm, farm_cat, camp, park, flowers, castle, pyramid, stone_age, monastery]
areas: ["forest:Stream", "forest:Lake", "farm:Pond", "camp:Lake shore", "park:Pond", "flowers:Canal Side", "castle:Moat", "pyramid:Riverbank", "stone_age:River", "monastery:Fishpond"]
floors: ["bank beside water"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_frog_croak_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["green body", "pale belly", "big eyes"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The frog of critters/frog.png, animated in place: throat puffs into a bubble. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_frog_croak.gif.
