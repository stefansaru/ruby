---
file: critters/seal.png
id: critter_seal
variant: v1
kind: seal
group: life
plan_id: C21
shows: "a cute round grey seal with whiskers and big dark eyes, head and shoulders up, facing right"
matches_name: yes
canvas: 48x48
object_box: 44x35
size_at_64: 30x24            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "swimmer (ice hole)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [christmas, history]
periods: []
places: [frozenlake, viking_farm]
areas: ["frozenlake:Open Ice", "viking_farm:Fjord"]
floors: ["ice hole", water]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_seal_look_f0.png"
casts_shadow: yes
blank_top: no
contains: ["grey body", whiskers, flippers]
contains_other_kinds: []
issues: ["drawn whole, lying: the view must clip it at the water line for an ice hole"]
status: draft
review: ""
---

A cute round grey seal with whiskers and big dark eyes, head and shoulders up, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
