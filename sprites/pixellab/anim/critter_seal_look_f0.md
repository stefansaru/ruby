---
file: anim/critter_seal_look_f0.png
id: critter_seal
variant: look (frame f0)
frame: 0
kind: seal
group: life
plan_id: C21
shows: "a cute round grey seal with whiskers and big dark eyes, head and shoulders up, facing right; first frame of the look loop"
matches_name: yes
canvas: 48x48
object_box: 44x35
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [christmas, history]
periods: []
places: [frozenlake, viking_farm]
areas: ["frozenlake:Open Ice", "viking_farm:Fjord"]
floors: ["ice hole", water]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 8 frames, anim/critter_seal_look_f0.png .. f7.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["grey body", whiskers, flippers]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The seal of critters/seal.png, animated in place: head turns, blinks, whiskers twitch. 8 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_seal_look.gif.
