---
file: anim/critter_ladybird_hop_f0.png
id: critter_ladybird
variant: hop (frame f0)
frame: 0
kind: ladybird
group: life
plan_id: C3
shows: "a cute red ladybird with black spots and a black head, facing right; first frame of the hop loop"
matches_name: yes
canvas: 48x48
object_box: 25x20
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, history]
periods: []
places: [home, home_cat, city, school, hotel, museum, flowers, flats, catcafe, hotel_vintage]
areas: ["home:Garden", "city:Park", "school:Yard", "hotel:Garden", "museum:Garden", "flowers:Tulip Beds", "flowers:Greenhouse", "flats:Courtyard", "catcafe:Garden", "hotel_vintage:Garden"]
floors: [grass, "flower bed", path]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_ladybird_hop_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["red spotted shell", "black head", "tiny legs"]
contains_other_kinds: []
issues: ["on a 48 canvas (padded) so the hop fits", "the shell grows a little in the hop frames (retried once)"]
status: draft
review: ""
---

The ladybird of critters/ladybird.png, animated in place: shell opens, wings buzz, a small hop. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_ladybird_hop.gif.
