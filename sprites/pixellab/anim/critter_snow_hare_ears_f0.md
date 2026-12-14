---
file: anim/critter_snow_hare_ears_f0.png
id: critter_snow_hare
variant: ears (frame f0)
frame: 0
kind: snow hare
group: life
plan_id: C15 (snow hare recolour)
shows: "the rabbit recoloured white as a snow hare, sitting, facing right; first frame of the ears loop"
matches_name: yes
canvas: 48x48
object_box: 36x43
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [cabin, stable, ski, frozenlake, winterpark]
areas: ["cabin:Snowy Yard", "stable:Pine Wood", "ski:Pine Forest", "frozenlake:Pine Point", "winterpark:Sledge Hill"]
floors: [snow, "ice edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_snow_hare_ears_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["white body", "long ears", "pink inner ears"]
contains_other_kinds: []
issues: ["recoloured from critter_rabbit_ears"]
status: draft
review: ""
---

The snow hare of critters/snow_hare.png, animated in place: ears twitch. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_snow_hare_ears.gif.
