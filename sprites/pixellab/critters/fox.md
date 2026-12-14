---
file: critters/fox.png
id: critter_fox
variant: v1
kind: fox
group: life
plan_id: C20
shows: "a cute orange fox with a white-tipped bushy tail, standing, facing right"
matches_name: yes
canvas: 48x48
object_box: 44x41
size_at_64: 42x27            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "ground walker (one pass)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [stable, ski, frozenlake]
areas: ["stable:Pine Wood", "stable:Paddock", "ski:Pine Forest", "frozenlake:Shore", "frozenlake:Pine Point"]
floors: [snow, forest, "ice edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_fox_trot_f0.png, anim/critter_fox_sniff_f0.png"
casts_shadow: yes
blank_top: no
contains: ["orange body", "white chest", "white-tipped tail", "dark legs"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A cute orange fox with a white-tipped bushy tail, standing, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
