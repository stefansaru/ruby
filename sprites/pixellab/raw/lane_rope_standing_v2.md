---
file: raw/lane_rope_standing_v2.png
id: lane_rope_standing
variant: v2
kind: lane rope
group: object
shows: a vertical line of red and white floats on a narrow strip of teal water
matches_name: yes
canvas: 192x192
object_box: 14x145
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
contains: ["rope", "red floats", "white floats"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A narrower lane rope of alternating red and white floats running down a strip of teal water, 44 by 152 on its 192 canvas.

Fix round 7 (2026-12-12, minor list): the water strip under the floats erased (Pillow: only the blue pixels outside the floats' outlines); the board draws the water (8b fault 6). The old picture is replaced/lane_rope_standing_v2_r7.png.
