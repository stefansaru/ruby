---
file: anim/critter_seagull_fly_f0.png
id: critter_seagull
variant: fly (frame f0)
frame: 0
kind: seagull
group: life
plan_id: C8
shows: "a cute white and grey seagull with a yellow beak, standing, facing right; first frame of the fly loop"
matches_name: yes
canvas: 48x48
object_box: 38x37
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [beach, ship, rooftops, pirate_cove, ancient_greece, viking_farm, ship_vintage]
areas: ["beach:Pier", "beach:Sand", "ship:Deck", "ship:Bow", "rooftops:Roofs", "pirate_cove:Deck", "pirate_cove:Jetty", "ancient_greece:Harbour", "viking_farm:Jetty", "ship_vintage:Deck"]
floors: [sand, deck, paving, rails]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_seagull_fly_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["white head and body", "grey wings", "yellow beak", "orange legs"]
contains_other_kinds: []
issues: ["one frame folds the wings oddly"]
status: draft
review: ""
---

The seagull of critters/seagull.png, animated in place: wings flap (frames drawn from critters/seagull_flying.png). 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_seagull_fly.gif.
