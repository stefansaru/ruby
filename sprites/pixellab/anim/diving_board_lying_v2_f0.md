---
file: anim/diving_board_lying_v2_f0.png
id: diving_board_lying
variant: v2 (frame f0)
frame: 0
kind: diving board
group: animation
plan_id: F26
shows: "a cream diving board on a dark base with brass ladder rails and a spring, the board reaching right"
matches_name: yes
canvas: 128x128
object_box: 107x58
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
animated: "yes: 8 frames, anim/diving_board_lying_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [dark base, brass ladder rails, spring, cream board]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/diving_board_lying_v2.png animated in place: the board end springs in a small bounce; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/diving_board_lying_v2.gif.
