---
file: critters/gecko.png
id: critter_gecko
variant: v1
kind: gecko
group: life
plan_id: C6
shows: "a cute green gecko with a long tail and round toes, seen from above-side, facing right"
matches_name: yes
canvas: 32x32
object_box: 30x28
size_at_64: 30x12            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "wall clinger"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [beach, pyramid, ancient_rome, ancient_greece]
areas: ["beach:Rocks", "beach:Dunes", "pyramid:Building Site", "pyramid:Passage", "ancient_rome:Atrium", "ancient_rome:Garden", "ancient_greece:Agora", "ancient_greece:Theatre"]
floors: [rock, sand, stone]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_gecko_dash_f0.png, anim/critter_gecko_headbob_f0.png"
casts_shadow: yes
blank_top: no
contains: ["green body", "long curled tail", "four legs"]
contains_other_kinds: []
issues: ["tail curled into a loop rather than straight"]
status: draft
review: ""
---

A cute green gecko with a long tail and round toes, seen from above-side, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
