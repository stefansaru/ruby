---
file: critters/robin.png
id: critter_robin
variant: v1
kind: robin
group: life
plan_id: C19
shows: "a cute round robin with a red-orange breast and brown back, standing, facing right"
matches_name: yes
canvas: 32x32
object_box: 27x27
size_at_64: 18x18            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "flier (the sparrow rules)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [cabin, workshop, stable, village, wintertown, wintercity, ski, frozenlake, grandma, snowtrain, winterpark, school_xmas]
areas: ["cabin:Snowy Yard", "cabin:Porch", "workshop:Loading Bay", "stable:Paddock", "village:Square", "wintertown:Clock Square", "wintercity:Rooftop Garden", "ski:Sun Terrace", "frozenlake:Jetty", "grandma:Snowy Garden", "snowtrain:Garden", "winterpark:Snowy Lawn", "school_xmas:Snowy Yard"]
floors: [snow, paving, "fence tops"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_robin_hop_f0.png, anim/critter_robin_fly_f0.png"
casts_shadow: yes
blank_top: no
contains: ["red-orange breast", "brown back and wings", "thin legs"]
contains_other_kinds: []
issues: ["it faces left, not right as written above; the fly loop (anim/critter_robin_fly_f0.png) is mirrored to face right"]
status: draft
review: ""
---

A cute round robin with a red-orange breast and brown back, standing, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.

Note 2026-12-12: the drawing in fact faces left (beak on the left); found when the fly loop was remade.
