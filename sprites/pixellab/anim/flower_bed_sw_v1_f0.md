---
file: anim/flower_bed_sw_v1_f0.png
id: flower_bed_sw
variant: v1 (frame f0)
frame: 0
kind: flower bed
group: animation
plan_id: F28
shows: "a wooden-edged L flower bed of soil with red, yellow and purple flowers, a trowel and a mushroom, the bottom-left quarter empty"
matches_name: yes
canvas: 128x128
object_box: 101x111
squares: corner
orientation: sw
front_on: yes
modes: [detective, cats]
periods: [today]
places: [home, city, school, hotel, park, museum, hotel_vintage, home_cat, flowers, paris, flats, catcafe]
areas: ["home:Garden", "city:Square", "city:Park", "school:Yard", "hotel:Garden", "park:Lawn", "park:Path", "park:Rose Garden", "museum:Garden", "hotel_vintage:Garden", "home_cat:Garden", "flowers:Flower Rows", "flowers:Greenhouse", "flowers:Tulip Beds", "flowers:Tea Garden", "paris:Kiosk Corner", "paris:Plaza", "flats:Courtyard", "catcafe:Garden"]
floors: [grass, stone, path, meadow, cobble, tile, soil]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/flower_bed_sw_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [L-shaped wooden edging, soil, flowers, seedlings, garden trowel, mushroom]
contains_other_kinds: []
issues: ["mirrored from anim/flower_bed_se_v1"]
status: draft
review: ""
---

The drawing raw/flower_bed_sw_v1.png animated in place: the flower heads nod; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/flower_bed_sw_v1.gif.
