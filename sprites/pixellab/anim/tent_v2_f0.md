---
file: anim/tent_v2_f0.png
id: tent
variant: v2 (frame f0)
frame: 0
kind: tent
group: animation
plan_id: F5
shows: a darker orange tent with an awning over a square doorway
matches_name: yes
canvas: 64x64
object_box: 62x57
squares: 1
orientation: front
front_on: yes
modes: [detective]
periods: [today]
places: [camp]
areas: ["camp:Tents"]
floors: [grass]
occupancy: sit
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/tent_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [orange tent, awning, doorway, pegs]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/tent_v2.png animated in place: the door flaps stir; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/tent_v2.gif.
