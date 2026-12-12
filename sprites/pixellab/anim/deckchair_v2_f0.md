---
file: anim/deckchair_v2_f0.png
id: deckchair
variant: v2 (frame f0)
frame: 0
kind: deckchair
group: animation
plan_id: F39
shows: "a folding deckchair with navy and white striped canvas on a dark wooden frame, from the front"
matches_name: yes
canvas: 64x64
object_box: 40x60
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach, ship, ship_vintage]
areas: ["beach:Sand", "beach:Pier", "ship:Deck", "ship:Bow", "ship_vintage:Deck", "ship_vintage:Bow"]
floors: [sand, deck]
occupancy: sit
tall: no
emits_light: no
animated: "yes: 8 frames, anim/deckchair_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [wooden frame, striped canvas sling]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/deckchair_v2.png animated in place: the canvas ripples; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/deckchair_v2.gif.
