---
file: critters/scarab.png
id: critter_scarab
variant: v1
kind: scarab
group: life
plan_id: C22
shows: "a cute dark blue-green beetle pushing a round ball of sand with its back legs (a live beetle, unlike any gold charm)"
matches_name: yes
canvas: 32x32
object_box: 30x28
size_at_64: 15x12 plus its ball            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "ground walker"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [history]
periods: []
places: [pyramid]
areas: ["pyramid:Desert", "pyramid:Building Site"]
floors: [sand]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_scarab_push_f0.png"
casts_shadow: yes
blank_top: no
contains: ["dark blue-green beetle", "ball of sand"]
contains_other_kinds: []
issues: ["the beetle faces left and walks backwards behind its ball: in motion the ball leads to the right", "owner: the scarab artefact changes, the critter stays"]
status: draft
review: ""
---

A cute dark blue-green beetle pushing a round ball of sand with its back legs (a live beetle, unlike any gold charm). Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
