---
file: anim/pig_v2_f0.png
id: pig
variant: v2 (frame f0)
frame: 0
kind: pig
group: animation
plan_id: F11
shows: a pink pig with brown mud patches standing side-on facing left
matches_name: yes
canvas: 64x64
object_box: 59x36
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [farm, farm_cat]
areas: ["farm:Barn", "farm:Yard", "farm_cat:Barn", "farm_cat:Yard"]
floors: [wood, path]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/pig_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [pink pig, mud patches, curly tail]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/pig_v2.png animated in place: the tail and an ear twitch; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/pig_v2.gif.
