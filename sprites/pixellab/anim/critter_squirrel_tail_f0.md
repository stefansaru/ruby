---
file: anim/critter_squirrel_tail_f0.png
id: critter_squirrel
variant: tail (frame f0)
frame: 0
kind: squirrel
group: life
plan_id: C10
shows: "a cute orange-brown squirrel with a big bushy tail, on four legs, facing right; first frame of the tail loop"
matches_name: yes
canvas: 48x48
object_box: 44x40
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, christmas, history]
periods: []
places: [forest, camp, park, wintertown, winterpark, stone_age]
areas: ["forest:Pines", "forest:Clearing", "camp:Woods", "park:Lawn", "park:Rose Garden", "wintertown:Snowy Park", "winterpark:Snowy Lawn", "stone_age:Woods"]
floors: [grass, meadow, forest, snow]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_squirrel_tail_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["orange body", "bushy tail", "cream belly"]
contains_other_kinds: []
issues: ["an extra animation"]
status: draft
review: ""
---

The squirrel of critters/squirrel.png, animated in place: tail flicks, ears twitch. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_squirrel_tail.gif.
