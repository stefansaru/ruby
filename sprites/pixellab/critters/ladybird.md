---
file: critters/ladybird.png
id: critter_ladybird
variant: v1
kind: ladybird
group: life
plan_id: C3
shows: "a cute red ladybird with black spots and a black head, facing right"
matches_name: yes
canvas: 32x32
object_box: 25x20
size_at_64: 9x9            # docs/drafts/Critters.md size x 1.5 (owner), art px at 64 a square
path: "flier (short hops) and crawler"
squares: 1
orientation: "facing right (the game mirrors it for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [home, home_cat, city, school, hotel, museum, flowers, flats, catcafe, hotel_vintage]
areas: ["home:Garden", "city:Park", "school:Yard", "hotel:Garden", "museum:Garden", "flowers:Tulip Beds", "flowers:Greenhouse", "flats:Courtyard", "catcafe:Garden", "hotel_vintage:Garden"]
floors: [grass, "flower bed", path]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: anim/critter_ladybird_crawl_f0.png, anim/critter_ladybird_hop_f0.png"
casts_shadow: yes
blank_top: no
contains: ["red spotted shell", "black head", "tiny legs"]
contains_other_kinds: []
issues: ["drawn left-facing, mirrored to face right", "drawn much larger than its 9 px target: the view scales it down"]
status: draft
review: ""
---

A cute red ladybird with black spots and a black head, facing right. Drawn by PixelLab create_1_direction_object (2026-12-12) for the critters of docs/drafts/Critters.md; cosy and cartoonish, no ground or shadow drawn. Its places and areas are the plan's; the view picks them, never the solution.
