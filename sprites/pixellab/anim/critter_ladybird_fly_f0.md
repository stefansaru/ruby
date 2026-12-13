---
file: anim/critter_ladybird_fly_f0.png
id: critter_ladybird
variant: fly (frame f0)
frame: 0
kind: ladybird
group: life
plan_id: C3
shows: "a cute red ladybird with black spots and a black head, facing right; first frame of the fly loop, at rest: covers closed, no wings"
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
animated: "yes: 8 frames, anim/critter_ladybird_fly_f0.png .. f7.png, a loop at 170 ms: at rest, covers open, five wing beats lifted off, landing (tool/draw_ladybird_flight.py)"
casts_shadow: yes
blank_top: no
contains: ["red spotted shell", "black head", "tiny legs"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The ladybird's flight, drawn by tool/draw_ladybird_flight.py on 2026-12-13 from the resting frame of the PixelLab hop (replaced/critter_ladybird_hop_f0_r1.png): the red wing covers lift once (turned 28 degrees back on their hinge by the head) and stay open and still in frames 1 to 7, the same pixels in each; the thin clear hind wings beat under and behind them (up, down, up, down, up), and she lifts 3 art pixels off. At rest (frame 0) the covers are closed and no wing shows. Owner, 2026-12-13: "The ladybug animation is inaccurate. She is flapping her red wing covers rather than her wings" (the PixMiniMax hop lifted and dropped the covers in each frame).
