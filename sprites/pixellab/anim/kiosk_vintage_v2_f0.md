---
file: anim/kiosk_vintage_v2_f0.png
id: kiosk_vintage
variant: v2 (frame f0)
frame: 0
kind: kiosk
group: animation
plan_id: F27
shows: a green wooden newspaper kiosk with a round roof and a serving window
matches_name: yes
canvas: 64x64
object_box: 56x62
squares: "1"
orientation: front
front_on: yes
modes: ["detective"]
periods: ["vintage"]
places: ["train_vintage"]
areas: ["train:Platform 1", "train:Platform 2", "train:Platform 3", "train_vintage:Platform 1", "train_vintage:Platform 2", "train_vintage:Platform 3", "paris:Kiosk Corner", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3"]
floors: ["stone", "path", "snowy_path"]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/kiosk_vintage_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [green booth, round roof, counter opening, papers inside]
contains_other_kinds: []
issues: ["a few stray speckle pixels flicker on the walls"]
status: draft
review: ""
---

The drawing raw/kiosk_vintage_v2.png animated in place: the papers flutter; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/kiosk_vintage_v2.gif.
