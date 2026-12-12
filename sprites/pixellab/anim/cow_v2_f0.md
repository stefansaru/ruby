---
file: anim/cow_v2_f0.png
id: cow
variant: v2 (frame f0)
frame: 0
kind: cow
group: animation
plan_id: F10
shows: "a black and white Holstein cow grazing with its head down, facing left"
matches_name: yes
canvas: 64x64
object_box: 60x43
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [farm, farm_cat]
areas: ["farm:Barn", "farm:Field", "farm_cat:Barn", "farm_cat:Field"]
floors: [wood, soil]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/cow_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [black and white cow, pink udder]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/cow_v2.png animated in place: the tail swishes, an ear flicks; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/cow_v2.gif.
