---
file: raw/bread_oven_v1.png
id: bread_oven
variant: v1
kind: bread oven
group: object
shows: "a domed red brick bread oven with a chimney and a fire burning in its arch"
matches_name: yes
canvas: 64x64
object_box: 50x62
squares: "1"
orientation: front
front_on: yes
modes: ["cats", "christmas"]
periods: ["today"]
places: ["paris", "village"]
areas: ["paris:Bakery", "village:Bakery"]
floors: ["tile"]
occupancy: block
tall: no
emits_light: yes
animated: "yes: frames in anim/: bread_oven_v1_f0.png, bread_oven_v1_f1.png, bread_oven_v1_f2.png, bread_oven_v1_f3.png, bread_oven_v1_f4.png; flame flicker by code (fireKinds)"
casts_shadow: yes
blank_top: no
contains: ["red brick dome", "chimney", "arched fire opening with flames", "lower arch (empty, dark)"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---
A red brick oven with a rounded top and a square chimney; a fire burns in the upper arch and a dark empty arch sits below on the brick base. It emits light; the flame plays in its anim frames.
