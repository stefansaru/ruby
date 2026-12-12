---
file: anim/critter_parrot_fly_f0.png
id: critter_parrot
variant: fly (frame f0)
frame: 0
kind: parrot
group: life
plan_id: C24
shows: "a cute green parrot with a red head, yellow beak and long tail, standing, facing right; first frame of the fly loop"
matches_name: yes
canvas: 48x48
object_box: 39x44
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [pirate_cove]
areas: ["pirate_cove:Deck", "pirate_cove:Jungle"]
floors: ["a perch", deck]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_parrot_fly_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["green body", "red head", "yellow beak", "long tail"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The parrot of critters/parrot.png, animated in place: wings flap (frames drawn from critters/parrot_flying.png). 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_parrot_fly.gif.
