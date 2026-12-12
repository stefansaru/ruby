---
file: anim/life_duck_v1_f0.png
id: life_duck
variant: v1
kind: "life"
group: life
shows: "white duck with an orange bill swimming on a small blue water ripple"
matches_name: yes
canvas: 32x32
object_box: 22x19
squares: n/a
orientation: front
front_on: n/a
modes: [detective, cats]
periods: []
places: []
areas: []
floors: []
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 5 frames in anim/ (life_duck_v1_f0.png to life_duck_v1_f4.png)"
casts_shadow: yes
blank_top: no
contains: ["white duck", "orange bill", "blue water ripple under it"]
contains_other_kinds: []
issues: ["an adult duck rather than the duckling the prompt names (disputed and kept, fix round 7, 2026-12-12: it reads as a small duck at board size; the kind is the duck that lives on the board)"]
status: draft
review: ""
---

A white duck seen from the side, facing left, with an orange bill and black eye, sitting on a flat oval of blue water ripples. First of five frames (f0-f4) of the board-life duck that swims on water squares.

Fix round 7 (2026-12-12, minor list): the blue water patch under the duck erased in every frame (f0 to f4, Pillow: only the blue pixels outside its outline; the old frames are replaced/life_duck_v1_f<n>_r7.png); the board draws the water (8b fault 6). Duckling and shared-f0 points disputed (see issues). The old picture is replaced/life_duck_v1_f0_r7.png.
