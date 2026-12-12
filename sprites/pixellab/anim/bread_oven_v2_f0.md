---
file: anim/bread_oven_v2_f0.png
id: bread_oven
variant: v2   # frame 0
kind: bread oven
group: object
shows: "a domed stone-and-brick bread oven with a fire, logs stacked in its base"
matches_name: yes
canvas: 64x64
object_box: 48x62
squares: 1
orientation: front
front_on: yes
modes: [cats, christmas]
periods: [today]
places: [paris, village]
areas: ["paris:Bakery", "village:Bakery"]
floors: [tile]
occupancy: block
tall: no
emits_light: yes
animated: yes   # 5 frames: anim/bread_oven_v2_f0.png, anim/bread_oven_v2_f1.png, anim/bread_oven_v2_f2.png, anim/bread_oven_v2_f3.png, anim/bread_oven_v2_f4.png; flame flickers (BoardLife fireKinds)
casts_shadow: yes
blank_top: no
contains: [stone dome, brick arch, fire, stone chimney, stone base, stacked firewood]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A rounder oven of grey-brown stone with a brick arch framing the fire, a stone chimney on top and a pale stone base whose open bay holds stacked logs. Flames glow orange in the mouth. Front-on, one square; a little lighter and greyer than v1.
