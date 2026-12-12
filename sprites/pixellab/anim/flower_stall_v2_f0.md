---
file: anim/flower_stall_v2_f0.png
id: flower_stall
variant: v2 (frame f0)
frame: 0
kind: "flower stall"
group: animation
plan_id: F17/F28
shows: "a weathered flower cart under a blue striped awning with hanging baskets and potted flowers"
matches_name: yes
canvas: 64x64
object_box: 62x62
squares: 1
orientation: front
front_on: yes
modes: [cats]
periods: [today]
places: [flowers]
areas: ["flowers:Flower Rows", "flowers:Tulip Beds"]
floors: [cobble, soil]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/flower_stall_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["blue and white striped awning", "weathered wooden cart", "hanging baskets", "potted flowers", "spoked wheel"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/flower_stall_v2.png animated in place: the flowers nod and the awning flutters; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/flower_stall_v2.gif.
