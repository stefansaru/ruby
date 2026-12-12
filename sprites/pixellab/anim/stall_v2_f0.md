---
file: anim/stall_v2_f0.png
id: stall
variant: v2 (frame f0)
frame: 0
kind: stall
group: animation
plan_id: F17
shows: "a Christmas market stall with a red awning, garlands and goods"
matches_name: yes
canvas: 64x64
object_box: 58x55
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [village, wintertown]
areas: ["village:Market", "wintertown:Christmas Market"]
floors: [cobble]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/stall_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [red awning, wooden hut, green garlands with red bows, box of bottles, framed picture, mug]
contains_other_kinds: []
issues: ["first try shifted the whole stall by a pixel; retry moves only the awning edge"]
status: draft
review: ""
---

The drawing raw/stall_v2.png animated in place: the awning edge flutters; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/stall_v2.gif.
