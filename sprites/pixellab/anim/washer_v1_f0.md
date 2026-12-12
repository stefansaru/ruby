---
file: anim/washer_v1_f0.png
id: washer
variant: v1 (frame f0)
frame: 0
kind: washer
group: animation
plan_id: F15
shows: a white front-loading washing machine with a round door
matches_name: yes
canvas: 64x64
object_box: 44x60
squares: 1
orientation: front
front_on: yes
modes: [cats]
periods: [today]
places: [flats]
areas: ["flats:Laundry"]
floors: [tile]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/washer_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [washer body, round door, control panel, drawer]
contains_other_kinds: []
issues: ["subtle: only a few pixels in the window change"]
status: draft
review: ""
---

The drawing raw/washer_v1.png animated in place: the clothes tumble behind the door glass; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/washer_v1.gif.
