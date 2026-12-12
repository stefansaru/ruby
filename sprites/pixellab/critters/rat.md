---
file: critters/rat.png
id: critter_rat
variant: v1
kind: rat
group: life
plan_id: C25
shows: "a cute grey rat with big pink ears, pink nose and a long pink tail, sitting up, facing right"
matches_name: yes
canvas: 32x32
object_box: 30x31
size_at_64: 30x15            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "floor runner"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [history]
periods: []
places: [castle, ancient_rome, pirate_cove, viking_farm]
areas: ["castle:Stables", "ancient_rome:Bakery", "pirate_cove:Hold", "viking_farm:Barn"]
floors: [straw, wood, stone, earth]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_rat_scurry_f0.png, anim/critter_rat_sniff_f0.png"
casts_shadow: yes
blank_top: no
contains: ["grey body", "pink ears", "long pink tail"]
contains_other_kinds: []
issues: ["sits up rather than runs: the scurry frames move little", "never in Cats mode"]
status: draft
review: ""
---

A cute grey rat with big pink ears, pink nose and a long pink tail, sitting up, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
