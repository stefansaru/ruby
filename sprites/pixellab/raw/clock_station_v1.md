---
file: raw/clock_station_v1.png
id: clock_station
variant: v1
kind: clock
group: object
shows: "a tall dark oak longcase regulator clock, a round white face with black hands, a brass pendulum behind a glass door"
matches_name: yes
canvas: 64x64
squares: 1
orientation: front
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [train, train_vintage, snowtrain]
areas: ["train:Ticket Hall", "train:Waiting Room", "train_vintage:Ticket Hall", "train_vintage:Waiting Room", "snowtrain:Ticket Hall", "snowtrain:Waiting Room"]
area_style: station
floors: [stone, wood]
occupancy: block
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A tall dark oak longcase regulator clock, a round white face with black hands, a brass pendulum behind a glass door. The area drawing of the clock (station), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: it was a street post clock, also indoors in the station (area_fit.md row 1); the owner, 2026-12-16: draw the seven clearest misfits as area variants. Made
2026-12-16 (output/scratch/more99), create_1_direction_object, size 64, max_colors 20, top-down, the obj64 prefix of plan.json (PixelLab, 10 generations a call); check_art.py passes.
