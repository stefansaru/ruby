---
file: anim/duck_v2_f0.png
id: duck
variant: v2 (frame f0)
kind: duck
group: object
shows: "a white duck with an orange beak swimming, facing left, with blue ripple lines round it"
matches_name: yes
canvas: 64x64
object_box: 43x38
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal"]
floors: [water]
occupancy: block
tall: no
emits_light: no
animated: "yes: 9 frames, anim/duck_v2_f0.png .. duck_v2_f8.png"
casts_shadow: yes
blank_top: no
contains: [white body, orange beak, black eye, wing feathers, blue ripple lines]
contains_other_kinds: []
issues: ["blue water ripples drawn under and round it (fault 6, minor: the board draws the water) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
---

A white duck in side view facing left, orange beak, the folded wing shaded grey. Blue ripple lines are drawn round and under it on the water line. It sits in the middle of a 64 canvas.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: the ripples are the moving part of this swim-and-dive animation and hide the head under water in the dive frames; erasing them leaves those frames cut off flat at the water line. Keep them, or redraw the animation as a duck that swims without diving.
