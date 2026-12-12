---
file: critters/spider.png
id: critter_spider
variant: v1
kind: spider
group: life
plan_id: C5
shows: "a small round cute cartoon spider, plum-brown, eight short legs, two big friendly eyes, front view"
matches_name: yes
canvas: 32x32
object_box: 30x22
size_at_64: 12x12            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "wall clinger (dangles on a code-drawn thread)"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [cats]
periods: []
places: [home_cat, flats]
areas: ["home_cat:Garage", "flats:Cellar"]
floors: ["under a top wall, indoors"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_spider_dangle_f0.png"
casts_shadow: yes
blank_top: no
contains: ["round body", "eight short legs", "two big eyes"]
contains_other_kinds: []
issues: ["no thread drawn: the view draws it"]
status: draft
review: ""
---

A small round cute cartoon spider, plum-brown, eight short legs, two big friendly eyes, front view. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
