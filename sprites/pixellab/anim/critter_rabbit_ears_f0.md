---
file: anim/critter_rabbit_ears_f0.png
id: critter_rabbit
variant: ears (frame f0)
frame: 0
kind: rabbit
group: life
plan_id: C15
shows: "a cute brown rabbit with long ears and a white fluffy tail, sitting, facing right; first frame of the ears loop"
matches_name: yes
canvas: 48x48
object_box: 36x43
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [farm, farm_cat, stone_age]
areas: ["farm:Field", "farm:Orchard", "stone_age:Meadow"]
floors: [grass, meadow, forest]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_rabbit_ears_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["brown body", "long ears", "white tail"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The rabbit of critters/rabbit.png, animated in place: ears twitch, nose wiggles. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_rabbit_ears.gif.
