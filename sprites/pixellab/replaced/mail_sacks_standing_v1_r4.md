---
file: replaced/mail_sacks_standing_v1_r4.png
id: mail_sacks_standing
variant: v1
kind: mail sacks
group: object
shows: "a wheeled cage trolley of bars holding parcels and canvas mail bags, seen upright from the front"
matches_name: yes
canvas: 128x128
object_box: 76x113
squares: 2
orientation: standing
front_on: no
modes: [detective, christmas]
periods: [today]
places: [train, train_vintage, workshop, village, snowtrain]
areas: ["train:Baggage Van", "train:Parcels", "train_vintage:Baggage Van", "train_vintage:Parcels", "workshop:Mail Room", "village:Post Office", "snowtrain:Baggage Van", "snowtrain:Parcels"]
floors: [metal, wood]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [metal cage trolley, castors, parcels, canvas mail bags]
contains_other_kinds: [cardboard box (the parcels)]
issues: ["drawn as an upright cage seen from the front, not lying down the column (8b fault 4)", "drawn with bars/mesh although the notes say frame and shelves, no wire mesh", parcels read as the cardboard box kind]
status: replaced
review: ""
prompt: "roll cage of mail bags: a wheeled frame with shelves of parcels and canvas mail bags, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: drawn as an upright cage, parcels"
---

A tall black cage trolley on four castors with vertical bars and a mesh top, brown parcels and tied canvas mail bags inside. It stands up like a cabinet facing the viewer.
