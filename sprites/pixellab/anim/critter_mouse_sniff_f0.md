---
file: anim/critter_mouse_sniff_f0.png
id: critter_mouse
variant: sniff (frame f0)
frame: 0
kind: mouse
group: life
plan_id: C1
shows: "a cute grey-brown mouse with round pink ears and a thin pink tail, side view facing right; first frame of the sniff loop"
matches_name: yes
canvas: 32x32
object_box: 29x26
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, christmas, history]
periods: []
places: [home, farm, train, ship, museum, cabin, workshop, stable, village, grandma, snowtrain, victorian, monastery, train_vintage, ship_vintage]
areas: ["home:Garage", "home:Hall", "farm:Barn", "train:Parcels", "train:Baggage Van", "ship:Hold", "museum:Hall", "museum:Dino Room", "cabin:Pantry", "workshop:Store Room", "workshop:Toy Bench", "stable:Hay Loft", "stable:Stalls", "village:Post Office", "grandma:Kitchen", "snowtrain:Parcels"]
floors: [wood, stone, straw, tile, earth, carpet]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_mouse_sniff_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["mouse body", "pink ears", "pink tail", whiskers]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The mouse of critters/mouse.png, animated in place: nose and whiskers twitch, head lifts. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_mouse_sniff.gif.
