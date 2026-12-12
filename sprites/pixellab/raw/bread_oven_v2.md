---
file: raw/bread_oven_v2.png
id: bread_oven
variant: v2
kind: bread oven
group: object
shows: "a stone bread oven with a chimney, a fire in its arch and stacked firewood underneath"
matches_name: yes
canvas: 64x64
object_box: 48x62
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
animated: "yes: frames in anim/: bread_oven_v2_f0.png, bread_oven_v2_f1.png, bread_oven_v2_f2.png, bread_oven_v2_f3.png, bread_oven_v2_f4.png; flame flicker by code (fireKinds)"
casts_shadow: yes
blank_top: no
contains: ["grey stone dome", "chimney", "arched fire opening with flames", "stone base", "stack of firewood logs in the lower opening"]
contains_other_kinds: []
issues: ["the firewood under the oven is its built-in log store, not a separate log pile (disputed and kept, fix round 4, 2026-12-12)"]
status: draft
review: ""
---
A grey fieldstone oven with a domed top and chimney, a fire glowing in its arched mouth. Under it, the base holds a stacked store of cut logs, which reads as a log pile. Emits light; animated flame frames exist.
