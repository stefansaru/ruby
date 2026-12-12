---
file: critters/dragonfly.png
id: critter_dragonfly
variant: v1
kind: dragonfly
group: life
plan_id: C13
shows: "a cute blue dragonfly with a long thin body and four clear pale wings, seen from above"
matches_name: yes
canvas: 32x32
object_box: 30x24
size_at_64: 24x18            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "flier over water"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [forest, farm, farm_cat, camp, hotel, park, flowers, stone_age, hotel_vintage]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "hotel:Pool", "park:Pond", "park:Stream", "flowers:Canal", "stone_age:River", "hotel_vintage:Pool"]
floors: ["over water"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_dragonfly_wings_f0.png"
casts_shadow: yes
blank_top: no
contains: ["long blue body", "four pale wings"]
contains_other_kinds: []
issues: ["seen from above, not from the side: mirroring changes nothing"]
status: draft
review: ""
---

A cute blue dragonfly with a long thin body and four clear pale wings, seen from above. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
