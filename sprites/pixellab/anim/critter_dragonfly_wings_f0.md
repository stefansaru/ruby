---
file: anim/critter_dragonfly_wings_f0.png
id: critter_dragonfly
variant: wings (frame f0)
frame: 0
kind: dragonfly
group: life
plan_id: C13
shows: "a cute blue dragonfly with a long thin body and four clear pale wings, seen from above; first frame of the wings loop"
matches_name: yes
canvas: 32x32
object_box: 30x24
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [forest, farm, farm_cat, camp, hotel, park, flowers, stone_age, hotel_vintage]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "hotel:Pool", "park:Pond", "park:Stream", "flowers:Canal", "stone_age:River", "hotel_vintage:Pool"]
floors: ["over water"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_dragonfly_wings_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["long blue body", "four pale wings"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The dragonfly of critters/dragonfly.png, animated in place: wings beat. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_dragonfly_wings.gif.
