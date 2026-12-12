---
file: anim/diving_board_lying_v1_f0.png
id: diving_board_lying
variant: v1 (frame f0)
frame: 0
kind: diving board
group: animation
plan_id: F26
shows: a white diving board with a blue tip on a steel base plate with ladder rails at the left
matches_name: yes
canvas: 128x128
object_box: 105x53
squares: 2
orientation: lying
front_on: yes
modes: [detective]
periods: [today]
places: [hotel, hotel_vintage]
areas: ["hotel:Pool", "hotel_vintage:Pool"]
floors: [water]
occupancy: sit
tall: no
emits_light: no
animated: "yes: 8 frames, anim/diving_board_lying_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [steel base plate, ladder rails, white board, blue tip]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/diving_board_lying_v1.png animated in place: the board end springs in a small bounce; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/diving_board_lying_v1.gif.
