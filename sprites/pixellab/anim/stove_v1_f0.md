---
file: anim/stove_v1_f0.png
id: stove
variant: v1 (frame f0)
kind: stove
group: object
shows: a black cast-iron box wood stove with a glass door showing a fire and a flue pipe rising to the top edge
matches_name: yes
canvas: 64x64
object_box: 34x63
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, wintercity, frozenlake]
areas: ["cabin:Kitchen", "wintercity:Coffee House", "frozenlake:Fishing Hut"]
floors: [tile, wood]
occupancy: block
tall: no
emits_light: yes
animated: "yes: 5 frames anim/stove_v1_f0..f4.png; flame flicker by palette swap (fireKinds)"
casts_shadow: yes
blank_top: no
contains: [stove body, glass door with fire, four short legs, flue pipe]
contains_other_kinds: []
issues: [the flue pipe touches the top edge of the canvas (may be cut)]
status: draft
review: ""
---

A square black cast-iron stove on four short legs, its glass door glowing with an orange fire, a straight black flue pipe rising from its top. The pipe runs to the very top row of the canvas, so its end may be cut.
