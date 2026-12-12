---
file: raw/train_nose_w_v1.png
id: train_nose_w
variant: v1
kind: train nose
group: object
shows: "a red modern electric locomotive nose seen from the front and above, its roof running down one column to the windscreen and headlights at the bottom (mirror of the e drawing)"
matches_name: yes
canvas: 128x128
object_box: 42x92
squares: 2
orientation: heading_w
front_on: yes
modes: [detective]
periods: [today]
places: [train]
areas: ["train:Engine", "train_vintage:Engine", "snowtrain:Engine"]
floors: [metal]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [red locomotive, windscreen, side door, bogies and wheels, rail track]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: mirror of the e drawing
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A sleek red locomotive in profile heading left with a sloped windscreen, side windows, a door and grey bogies, standing on a straight rail. The body continues to the right and is cut. It is not the top-down view the board uses.

Fix round 7 (2026-12-12, minor list): made again as the mirror of the new raw/train_nose_e_v1.png (the w drawing is the mirror of the e drawing, prompts.json). The old picture is replaced/train_nose_w_v1_r7.png.
