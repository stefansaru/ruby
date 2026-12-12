---
file: raw/kiosk_v2.png
id: kiosk
variant: v2
kind: kiosk
group: object
shows: "a closed grey-blue kiosk with a blue and white striped awning, a small menu board and panelled front"
matches_name: yes
canvas: 64x64
object_box: 57x60
squares: 1
orientation: front
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [train, train_vintage, paris, snowtrain]
areas: ["train:Platform 1", "train:Platform 2", "train:Platform 3", "train_vintage:Platform 1", "train_vintage:Platform 2", "train_vintage:Platform 3", "paris:Kiosk Corner", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3"]
floors: [stone, path, snowy_path]
occupancy: block
backed: no
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [blue and white awning, grey-blue booth, small window, menu board, leaflet rack]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "small street kiosk booth with a striped awning, a serving window and magazines"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A grey-blue booth under a blue-and-white striped awning, a small dark window, a menu board and a leaflet rack on the front panels.
