---
file: anim/critter_fish_swim_f0.png
id: critter_fish
variant: swim (frame f0)
frame: 0
kind: fish
group: life
plan_id: C12
shows: "a cute small blue-silver fish leaping with a curved body, facing right; first frame of the swim loop"
matches_name: yes
canvas: 32x32
object_box: 23x28
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, history]
periods: []
places: [beach, camp, park, castle, pirate_cove, ancient_greece, stone_age, viking_farm]
areas: ["beach:Sea", "camp:Lake", "park:Pond", "castle:Moat", "pirate_cove:Lagoon", "ancient_greece:Sea", "stone_age:River", "viking_farm:Fjord"]
floors: [water]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 8 frames, anim/critter_fish_swim_f0.png .. f7.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["curved body", "tail fin", fins]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The fish of critters/fish.png, animated in place: body bends head to tail, tail flicks. 8 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_fish_swim.gif.
