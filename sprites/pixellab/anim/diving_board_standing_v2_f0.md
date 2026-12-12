---
file: anim/diving_board_standing_v2_f0.png
id: diving_board_standing
variant: v2 (frame f0)
frame: 0
kind: diving board
group: animation
plan_id: F26
shows: "a cream diving board on a dark red metal stand with a spring, base at the top"
matches_name: yes
canvas: 128x128
object_box: 38x111
squares: 2
orientation: standing
front_on: yes
modes: [detective]
periods: [today]
places: [hotel, hotel_vintage]
areas: ["hotel:Pool", "hotel_vintage:Pool"]
floors: [water]
occupancy: sit
tall: no
emits_light: no
animated: "yes: 8 frames, anim/diving_board_standing_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [dark red metal stand, coil spring, hand rails, cream board, red and yellow stripe at the tip]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/diving_board_standing_v2.png animated in place: the board end springs in a small bounce; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/diving_board_standing_v2.gif.
