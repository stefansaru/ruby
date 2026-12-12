---
file: anim/stall_v1_f0.png
id: stall
variant: v1 (frame f0)
frame: 0
kind: stall
group: animation
plan_id: F17
shows: "a Christmas market stall with a red and white striped awning and goods on its counter"
matches_name: yes
canvas: 64x64
object_box: 58x58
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
animated: "yes: 8 frames, anim/stall_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [red and white striped awning, wooden hut, counter, small fir tree, wrapped present, gingerbread, mugs, ornaments]
contains_other_kinds: []
issues: ["very subtle (2% of pixels)"]
status: draft
review: ""
---

The drawing raw/stall_v1.png animated in place: the awning edge flutters; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/stall_v1.gif.
