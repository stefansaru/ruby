---
file: anim/life_duck_v2_f0.png
id: life_duck
variant: v2
kind: "life"
group: life
shows: "white duck with an orange bill swimming on a small blue water ripple (same drawing as v1)"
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
animated: "yes: 9 frames in anim/ (life_duck_v2_f0.png to life_duck_v2_f8.png)"
casts_shadow: yes
blank_top: no
contains: ["white duck", "orange bill", "blue water ripple under it"]
contains_other_kinds: []
issues: ["an adult duck rather than the duckling the prompt names (disputed and kept, fix round 7, 2026-12-12: it reads as a small duck at board size; the kind is the duck that lives on the board)", "f0 is the same picture as v1 f0 (disputed and kept, fix round 7, 2026-12-12: only the first frame is shared; f1 to f8 are its own swim cycle)"]
status: draft
review: ""
---

The same white side-on duck facing left on a blue ripple as v1; this set has nine frames (f0-f8) instead of five.

Fix round 7 (2026-12-12, minor list): the blue water patch under the duck erased in every frame (f0 to f8, Pillow: only the blue pixels outside its outline; the old frames are replaced/life_duck_v2_f<n>_r7.png); the board draws the water (8b fault 6). Duckling and shared-f0 points disputed (see issues). The old picture is replaced/life_duck_v2_f0_r7.png.
