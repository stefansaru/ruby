---
file: anim/critter_scarab_push_f0.png
id: critter_scarab
variant: push (frame f0)
frame: 0
kind: scarab
group: life
plan_id: C22
shows: "a cute dark blue-green beetle pushing a round ball of sand with its back legs (a live beetle, unlike any gold charm); first frame of the push loop"
matches_name: yes
canvas: 32x32
object_box: 30x28
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [pyramid]
areas: ["pyramid:Desert", "pyramid:Building Site"]
floors: [sand]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_scarab_push_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["dark blue-green beetle", "ball of sand"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The scarab of critters/scarab.png, animated in place: legs push, ball turns. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_scarab_push.gif.
