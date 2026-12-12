---
file: anim/critter_spider_dangle_f0.png
id: critter_spider
variant: dangle (frame f0)
frame: 0
kind: spider
group: life
plan_id: C5
shows: "a small round cute cartoon spider, plum-brown, eight short legs, two big friendly eyes, front view; first frame of the dangle loop"
matches_name: yes
canvas: 32x32
object_box: 30x22
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [cats]
periods: []
places: [home_cat, flats]
areas: ["home_cat:Garage", "flats:Cellar"]
floors: ["under a top wall, indoors"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_spider_dangle_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["round body", "eight short legs", "two big eyes"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The spider of critters/spider.png, animated in place: legs wiggle, eyes blink. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_spider_dangle.gif.
