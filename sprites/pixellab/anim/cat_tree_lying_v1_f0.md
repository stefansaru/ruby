---
file: anim/cat_tree_lying_v1_f0.png
id: cat_tree_lying
variant: v1 (frame f0)
frame: 0
kind: cat tree
group: animation
plan_id: F33
shows: "a cat tree with sisal posts, green platforms, a barrel house and a hammock on a wide base"
matches_name: yes
canvas: 128x128
object_box: 116x103
squares: 2
orientation: lying
front_on: yes
modes: [cats]
periods: [today]
places: [home_cat, flats, catcafe]
areas: ["home_cat:Living Room", "home_cat:Garage", "flats:Living Room", "catcafe:Play Room"]
floors: [wood, concrete, carpet]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/cat_tree_lying_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [wooden base board, sisal posts, two green platforms, a beige top platform, barrel-shaped cat house, hammock, dangling toy]
contains_other_kinds: []
issues: ["the toy is tiny and the swing subtle; check it reads as a pom-pom, never a feather (the feather toy is a find)"]
status: draft
review: ""
---

The drawing raw/cat_tree_lying_v1.png animated in place: the hanging toy swings; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/cat_tree_lying_v1.gif.
