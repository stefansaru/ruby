---
file: anim/duck_v1_f0.png
id: duck
variant: v1 (frame f0)
kind: duck
group: object
shows: "a white duck with an orange beak swimming, facing right, on a thin blue ripple"
matches_name: yes
canvas: 64x64
object_box: 43x34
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
animated: "yes: 9 frames, anim/duck_v1_f0.png .. duck_v1_f8.png"
casts_shadow: yes
blank_top: no
contains: [white body, orange beak, black eye, wing feathers, blue water ripple under it]
contains_other_kinds: []
issues: ["a band of blue water drawn under the body (fault 6, minor: the board draws the water) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
---

A plump white duck in side view, facing right, with an orange beak and a small black eye; grey shading marks the folded wing. A thin band of blue water is drawn under its body. It sits in the middle of a 64 canvas with room around it.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: the ripples are the moving part of this swim-and-dive animation and hide the head under water in the dive frames; erasing them leaves those frames cut off flat at the water line. Keep them, or redraw the animation as a duck that swims without diving.
