---
file: anim/critter_hedgehog_trundle_f0.png
id: critter_hedgehog
variant: trundle (frame f0)
frame: 0
kind: hedgehog
group: life
plan_id: C14
shows: "a cute round brown hedgehog with soft spikes and a pointed nose, facing right; first frame of the trundle loop"
matches_name: yes
canvas: 32x32
object_box: 30x26
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [home, home_cat, farm, farm_cat, castle, monastery]
areas: ["home:Garden", "farm:Orchard", "castle:Orchard", "monastery:Garden", "monastery:Orchard"]
floors: [grass, meadow]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_hedgehog_trundle_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["spiky brown back", "tan face", "pointed nose"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The hedgehog of critters/hedgehog.png, animated in place: legs step, body rocks. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_hedgehog_trundle.gif.
