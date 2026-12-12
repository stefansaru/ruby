---
file: anim/critter_bat_stretch_f0.png
id: critter_bat
variant: stretch (frame f0)
frame: 0
kind: bat
group: life
plan_id: C17
shows: "a cute small brown bat hanging upside down with its wings wrapped round it, front view; first frame of the stretch loop"
matches_name: yes
canvas: 32x32
object_box: 20x31
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, history]
periods: []
places: [forest, pirate_cove, stone_age]
areas: ["forest:Cave", "pirate_cove:Grotto", "stone_age:Cave"]
floors: ["under the top wall of a cave"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_bat_stretch_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["wrapped wings", "feet at the top", "face at the bottom"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The bat of critters/bat.png, animated in place: one wing opens and wraps back. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_bat_stretch.gif.
