---
file: critters/frog.png
id: critter_frog
variant: v1
kind: frog
group: life
plan_id: C11
shows: "a cute green frog sitting with a pale belly and big eyes, front-facing three-quarter view"
matches_name: yes
canvas: 32x32
object_box: 27x24
size_at_64: 18x15            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "swimmer (bank)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [forest, farm, farm_cat, camp, park, flowers, castle, pyramid, stone_age, monastery]
areas: ["forest:Stream", "forest:Lake", "farm:Pond", "camp:Lake shore", "park:Pond", "flowers:Canal Side", "castle:Moat", "pyramid:Riverbank", "stone_age:River", "monastery:Fishpond"]
floors: ["bank beside water"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_frog_croak_f0.png, anim/critter_frog_hop_f0.png"
casts_shadow: yes
blank_top: no
contains: ["green body", "pale belly", "big eyes"]
contains_other_kinds: []
issues: ["faces the viewer more than right"]
status: draft
review: ""
---

A cute green frog sitting with a pale belly and big eyes, front-facing three-quarter view. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
