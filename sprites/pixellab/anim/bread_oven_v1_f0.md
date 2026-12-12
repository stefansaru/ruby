---
file: anim/bread_oven_v1_f0.png
id: bread_oven
variant: v1   # frame 0
kind: bread oven
group: object
shows: "a domed red-brick bread oven with a fire burning in its arched mouth"
matches_name: yes
canvas: 64x64
object_box: 50x62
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
animated: yes   # 5 frames: anim/bread_oven_v1_f0.png, anim/bread_oven_v1_f1.png, anim/bread_oven_v1_f2.png, anim/bread_oven_v1_f3.png, anim/bread_oven_v1_f4.png; flame flickers (BoardLife fireKinds)
casts_shadow: yes
blank_top: no
contains: [brick dome, arched oven mouth, fire, square brick chimney, "lower arched wood store (empty, dark)"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A red-brick bread oven seen straight from the front: a rounded brick dome with a small square chimney on top, an arched opening in the middle with orange flames inside, and a second dark arch below it for wood. Brown bricks with dark mortar lines, a ledge across the middle. It fills its one square from the bottom edge up.
