---
file: anim/critter_pigeon_peck_f0.png
id: critter_pigeon
variant: peck (frame f0)
frame: 0
kind: pigeon
group: life
plan_id: C9
shows: "a cute grey pigeon with a shiny green-purple neck, standing, facing right; first frame of the peck loop"
matches_name: yes
canvas: 32x32
object_box: 27x29
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats, christmas, history]
periods: []
places: [city, school, train, park, flowers, paris, flats, rooftops, village, wintertown, wintercity, snowtrain, ancient_rome, victorian, train_vintage]
areas: ["city:Square", "city:Street", "train:Platform 1", "train:Forecourt", "park:Path", "paris:Plaza", "paris:Boulevard", "rooftops:Roofs", "village:Market", "wintercity:Avenue"]
floors: [paving, cobble, gravel, path, stone]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_pigeon_peck_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["grey body", "iridescent neck", "pink feet"]
contains_other_kinds: []
issues: ["retried once; the rise back to standing is the jump from the last frame to the first"]
status: draft
review: ""
---

The pigeon of critters/pigeon.png, animated in place: head dips to the ground. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_pigeon_peck.gif.
