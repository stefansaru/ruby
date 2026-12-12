---
file: critters/pigeon.png
id: critter_pigeon
variant: v1
kind: pigeon
group: life
plan_id: C9
shows: "a cute grey pigeon with a shiny green-purple neck, standing, facing right"
matches_name: yes
canvas: 32x32
object_box: 27x29
size_at_64: 24x21            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "walker and flier"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, cats, christmas, history]
periods: []
places: [city, school, train, park, flowers, paris, flats, rooftops, village, wintertown, wintercity, snowtrain, ancient_rome, victorian, train_vintage]
areas: ["city:Square", "city:Street", "train:Platform 1", "train:Forecourt", "park:Path", "paris:Plaza", "paris:Boulevard", "rooftops:Roofs", "village:Market", "wintercity:Avenue"]
floors: [paving, cobble, gravel, path, stone]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_pigeon_walk_f0.png, anim/critter_pigeon_peck_f0.png, anim/critter_pigeon_takeoff_f0.png"
casts_shadow: yes
blank_top: no
contains: ["grey body", "iridescent neck", "pink feet"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A cute grey pigeon with a shiny green-purple neck, standing, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
