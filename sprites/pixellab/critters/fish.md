---
file: critters/fish.png
id: critter_fish
variant: v1
kind: fish
group: life
plan_id: C12
shows: "a cute small blue-silver fish leaping with a curved body, facing right"
matches_name: yes
canvas: 32x32
object_box: 23x28
size_at_64: 21x15            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "swimmer (leap)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, history]
periods: []
places: [beach, camp, park, castle, pirate_cove, ancient_greece, stone_age, viking_farm]
areas: ["beach:Sea", "camp:Lake", "park:Pond", "castle:Moat", "pirate_cove:Lagoon", "ancient_greece:Sea", "stone_age:River", "viking_farm:Fjord"]
floors: [water]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_fish_swim_f0.png"
casts_shadow: yes
blank_top: no
contains: ["curved body", "tail fin", fins]
contains_other_kinds: []
issues: ["never in Cats mode (owner)", "drawn left-facing, mirrored to face right"]
status: draft
review: ""
---

A cute small blue-silver fish leaping with a curved body, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
