---
file: raw/lane_rope_standing_v1.png
id: lane_rope_standing
variant: v1
kind: lane rope
group: object
shows: "a vertical line of red and white floats on a rope, drawn on a strip of blue water"
matches_name: yes
canvas: 192x192
object_box: 22x141
squares: 3
orientation: standing
front_on: yes
modes: [detective]
periods: [today]
places: [hotel, hotel_vintage]
areas: ["hotel:Pool", "hotel_vintage:Pool"]
floors: [water]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: ["rope", "red floats", "white floats", "end hooks"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A swimming lane rope running down three squares: alternating red and white floats on a rope with hooks at each end, all drawn over a strip of blue water. It is small on its 192 canvas (68 by 168).

Fix round 7 (2026-12-12, minor list): the water patch under the floats erased (Pillow: only the blue pixels outside the floats' outlines); the board draws the water (8b fault 6). The old picture is replaced/lane_rope_standing_v1_r7.png.
