---
file: anim/critter_gecko_dash_f0.png
id: critter_gecko
variant: dash (frame f0)
frame: 0
kind: gecko
group: life
plan_id: C6
shows: "a cute green gecko with a long tail and round toes, seen from above-side, facing right; first frame of the dash loop"
matches_name: yes
canvas: 32x32
object_box: 30x28
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [beach, pyramid, ancient_rome, ancient_greece]
areas: ["beach:Rocks", "beach:Dunes", "pyramid:Building Site", "pyramid:Passage", "ancient_rome:Atrium", "ancient_rome:Garden", "ancient_greece:Agora", "ancient_greece:Theatre"]
floors: [rock, sand, stone]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_gecko_dash_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["green body", "long curled tail", "four legs"]
contains_other_kinds: []
issues: ["tail and body change shape strongly between frames"]
status: draft
review: ""
---

The gecko of critters/gecko.png, animated in place: legs scurry, body and tail wiggle. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_gecko_dash.gif.
