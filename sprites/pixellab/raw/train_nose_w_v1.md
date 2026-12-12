---
file: raw/train_nose_w_v1.png
id: train_nose_w
variant: v1
kind: train nose
group: object
shows: "a red modern locomotive in side view heading left on a rail track, cut off at the right"
matches_name: yes
canvas: 128x128
object_box: 116x83
squares: 2
orientation: heading_w
front_on: no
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
issues: ["a rail track drawn under it (ground, 8b fault 6)", "side view of the whole train, the carriage cut off at the right", wider than tall (116x83) though the notes say e and w stand down a column (64x128)]
status: draft
review: ""
prompt: mirror of the e drawing
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A sleek red locomotive in profile heading left with a sloped windscreen, side windows, a door and grey bogies, standing on a straight rail. The body continues to the right and is cut. It is not the top-down view the board uses.
