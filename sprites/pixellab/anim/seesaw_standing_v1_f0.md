---
file: anim/seesaw_standing_v1_f0.png
id: seesaw_standing
variant: v1   # frame 0
kind: seesaw
group: object
shows: "a wooden plank seesaw on a small pivot, a metal handle and a black tyre at each end, running up the picture, whole"
matches_name: yes
canvas: 128x140
object_box: 32x123
squares: "2"
orientation: standing
front_on: yes
modes: ["detective", "cats", "christmas"]
periods: ["today"]
places: ["park", "winterpark"]
areas: ["park:Playground", "winterpark:Playground"]
floors: ["sand", "snow"]
occupancy: sit
tall: no
emits_light: no
animated: "yes: frames in anim/: seesaw_standing_v1_f0.png, seesaw_standing_v1_f1.png, seesaw_standing_v1_f2.png, seesaw_standing_v1_f3.png, seesaw_standing_v1_f4.png, seesaw_standing_v1_f5.png, seesaw_standing_v1_f6.png, seesaw_standing_v1_f7.png"
casts_shadow: yes
blank_top: no
contains: [long wooden plank, pivot brackets, two metal handles, two black tyres]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

One straight wooden plank runs up the picture on a small pivot at its middle, with a curved metal handle and a black tyre under each end, as the lying v1 seesaw; the whole seesaw shows, with empty canvas above and below (padded to 128 x 140 so its tilt frames stay on the canvas). Its eight tilt frames in anim/ were made by script from this picture (output/scratch/more105/work/seesaw_frames.py: the rows spread or close round the pivot by seesaw_ends.json). Redrawn whole on 2026-12-17 (create_1_direction_object at 128, 2026-12-17, with the lying v1 drawing as style image (output/scratch/more105)). The cut draft is replaced/seesaw_standing_v1_2026-12-17cut.png.
