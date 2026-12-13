---
file: raw/train_seat_station_v2.png
id: train_seat_station
variant: v2
kind: train seat
group: object
shows: "a short wooden station bench, dark brown slats, a middle armrest, dark green iron ends, front view, empty"
matches_name: yes
canvas: 64x64
squares: 1
orientation: front
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [train, train_vintage, snowtrain]
areas: ["train:Waiting Room", "train_vintage:Waiting Room", "snowtrain:Waiting Room"]
area_style: station
floors: [wood]
occupancy: sit
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A short wooden station bench, dark brown slats, a middle armrest, dark green iron ends, front view, empty. The area drawing of the train seat (station), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: "The Chair in the station room should look like a station area specific chair" (owner, 2026-12-13 13:39, input/station_chair.png): it was the carriage seat. Made 2026-12-14 (more89), create_1_direction_object, size 64, max_colors 20, top-down, the obj64 prefix of plan.json; check_art.py passes.
