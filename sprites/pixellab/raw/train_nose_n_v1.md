---
file: raw/train_nose_n_v1.png
id: train_nose_n
variant: v1
kind: train nose
group: object
shows: "a long red modern locomotive seen from above running down the column, cab door at the bottom and windscreen at the top"
matches_name: yes
canvas: 128x128
object_box: 49x115
squares: 2
orientation: heading_n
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
contains: [red locomotive roof, vents, pantograph, windscreen, rear cab door]
contains_other_kinds: []
issues: ["wrong orientation: heading n should lie across two squares (128x64), this is a long vertical body (49x115)"]
status: draft
review: ""
prompt: "red modern locomotive front: a sloped nose with a big windscreen and two headlights, heading up, away from the viewer: the roof and the nose's top seen from behind and above, the cab end at the bottom"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
fix_round4: "disputed, kept: it runs up the picture like every other n and s nose (vintage, storybook, s); whether n must lie across 128x64 is the owner's call"
---

A red locomotive body seen from above, its sloped windscreen at the top end, roof vents and a folded pantograph along the middle and a cab end with a door at the bottom. Drawn down a column instead of across the engine's front line.
