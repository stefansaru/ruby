---
file: anim/clock_v1_f0.png
id: clock
variant: v1 (frame f0)
frame: 0
kind: clock
group: animation
plan_id: F7
shows: "a street clock: a round white face with black hands on a tall dark iron post"
matches_name: yes
canvas: 64x64
object_box: 22x62
squares: 1
orientation: front
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [train, train_vintage, wintertown, snowtrain]
areas: ["train:Ticket Hall", "train:Waiting Room", "train:Platform 1", "train:Platform 2", "train:Platform 3", "train_vintage:Ticket Hall", "train_vintage:Waiting Room", "train_vintage:Platform 1", "train_vintage:Platform 2", "train_vintage:Platform 3", "wintertown:Clock Square", "snowtrain:Ticket Hall", "snowtrain:Waiting Room", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3"]
floors: [stone, wood, snowy_path]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/clock_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [round white clock face, black hands, dark iron case with finial, tall fluted iron post, base]
contains_other_kinds: []
issues: ["the hands move by a pixel or two: subtle"]
status: draft
review: ""
---

The drawing raw/clock_v1.png animated in place: the hands move round the face; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/clock_v1.gif.
