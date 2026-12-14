---
file: critters/snow_hare.png
id: critter_snow_hare
variant: v1
kind: snow hare
group: life
plan_id: C15 (snow hare recolour)
shows: "the rabbit recoloured white as a snow hare, sitting, facing right"
matches_name: yes
canvas: 48x48
object_box: 36x43
size_at_64: 24x27            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "ground walker (hops)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [cabin, stable, ski, frozenlake, winterpark]
areas: ["cabin:Snowy Yard", "stable:Pine Wood", "ski:Pine Forest", "frozenlake:Pine Point", "winterpark:Sledge Hill"]
floors: [snow, "ice edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_snow_hare_hop_f0.png, anim/critter_snow_hare_ears_f0.png"
casts_shadow: yes
blank_top: no
contains: ["white body", "long ears", "pink inner ears"]
contains_other_kinds: []
issues: ["recoloured by code from critters/rabbit.png"]
status: draft
review: ""
---

The rabbit recoloured white as a snow hare, sitting, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
