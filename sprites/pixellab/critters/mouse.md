---
file: critters/mouse.png
id: critter_mouse
variant: v1
kind: mouse
group: life
plan_id: C1
shows: "a cute grey-brown mouse with round pink ears and a thin pink tail, side view facing right"
matches_name: yes
canvas: 32x32
object_box: 29x26
size_at_64: 27x15            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "floor runner"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, christmas, history]
periods: []
places: [home, farm, train, ship, museum, cabin, workshop, stable, village, grandma, snowtrain, victorian, monastery, train_vintage, ship_vintage]
areas: ["home:Garage", "home:Hall", "farm:Barn", "train:Parcels", "train:Baggage Van", "ship:Hold", "museum:Hall", "museum:Dino Room", "cabin:Pantry", "workshop:Store Room", "workshop:Toy Bench", "stable:Hay Loft", "stable:Stalls", "village:Post Office", "grandma:Kitchen", "snowtrain:Parcels"]
floors: [wood, stone, straw, tile, earth, carpet]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_mouse_scurry_f0.png, anim/critter_mouse_sniff_f0.png"
casts_shadow: yes
blank_top: no
contains: ["mouse body", "pink ears", "pink tail", whiskers]
contains_other_kinds: []
issues: ["never in Cats mode (owner)"]
status: draft
review: ""
---

A cute grey-brown mouse with round pink ears and a thin pink tail, side view facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
