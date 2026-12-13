---
file: raw/pylon_v2.png
id: pylon
variant: v2
kind: pylon
group: object
shows: a dark green steel ski lift pylon shaped like a T: a pole on a grey concrete foot, a cross-arm at the top with a pulley wheel under each end
matches_name: yes
canvas: 64x74
object_box: 44x72
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [ski]
areas: ["ski:Piste", "ski:Summit", "ski:Car Park"]
floors: [piste, snow, snowy_asphalt]
occupancy: block
backed: no
tall: "yes: rises 10 art pixels into the square above"
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [green steel pole, cross-arm, two pulley wheels, concrete foot, a small yellow sign]
contains_other_kinds: []
issues: ["hand cut from candidate 0 of create_1_direction_object at 128 (2026-12-13): 12 bar-only columns taken out each side so the wheels sit 15 art pixels from the middle, 34 pole rows taken out so it stands one square and 10 pixels tall; check: canvas 64x74 is the laid canvas (by design), edge: the arm at the top (by design)"]
mirror: raw/pylon_v1.png
status: draft
prompt: ski lift pylon, T-shaped, two pulley wheels, no cable
sources: "data: kind, squares, modes, places, areas, floors, occupancy (lib/data/christmas.dart, GEN-103); seen: shows, matches_name, canvas, object_box, contains, issues (the agent, 2026-12-13)"
---

One pylon of the ski lift of concept C (GEN-103). The board draws the two cables by code from wheel to wheel of consecutive pylons (cable at 17 art pixels from the drawing's top, 15 either side of its middle). The mirror of v1, kept as the second variant.
