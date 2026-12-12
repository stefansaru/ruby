---
file: raw/flower_bed_nw_v2.png
id: flower_bed_nw
variant: v2
kind: flower bed
group: object
shows: "an L-shaped stone-edged flower bed of red, yellow and purple flowers with a watering can and a small sign"
matches_name: yes
canvas: 128x128
object_box: 106x108
squares: corner
orientation: nw
front_on: yes
modes: [detective, cats]
periods: [today]
places: [home, city, school, hotel, park, museum, hotel_vintage, home_cat, flowers, paris, flats, catcafe]
areas: ["home:Garden", "city:Square", "city:Park", "school:Yard", "hotel:Garden", "park:Lawn", "park:Path", "park:Rose Garden", "museum:Garden", "hotel_vintage:Garden", "home_cat:Garden", "flowers:Flower Rows", "flowers:Greenhouse", "flowers:Tulip Beds", "flowers:Tea Garden", "paris:Kiosk Corner", "paris:Plaza", "flats:Courtyard", "catcafe:Garden"]
floors: [grass, stone, path, meadow, cobble, tile, soil]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["stone and wood edged bed in an L", "red, yellow and purple flowers"]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: mirror (left to right) of flower_bed_ne
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A pale stone-edged raised bed in the same L with red, yellow and purple flowers, trailing foliage over the edge, a grey watering can at the left and a small wooden sign among the flowers.

Fix round 7 (2026-12-12, minor list): edited with edit_image_pro_flash ("remove the watering can and the small sign; fill their places with flowers and leaves like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. The old picture is replaced/flower_bed_nw_v2_r7.png.
