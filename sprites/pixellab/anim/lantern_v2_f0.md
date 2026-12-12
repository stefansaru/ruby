---
file: anim/lantern_v2_f0.png
id: lantern
variant: v2
frame: 0
kind: lantern
group: object
shows: one brass hurricane hand lantern with a ring handle and a lit candle inside a glass chimney
matches_name: no
canvas: 64x64
object_box: 25x56
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, stable, village, wintertown, wintercity, ski, frozenlake, snowtrain, winterpark]
areas: ["cabin:Porch", "cabin:Snowy Yard", "stable:Paddock", "village:Market", "village:Square", "village:Snowy Lane", "wintertown:Christmas Market", "wintertown:Clock Square", "wintercity:Bus Stop", "wintercity:Avenue", "ski:Ski Lift", "ski:Sun Terrace", "ski:Summit", "frozenlake:Jetty", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3", "snowtrain:Forecourt", "winterpark:Snowy Path"]
floors: [deck, snow, cobble, stone, snowy_path]
occupancy: block
backed: no
tall: no
emits_light: yes
animated: "yes: 5 frames, anim/lantern_v2_f0.png, anim/lantern_v2_f1.png, anim/lantern_v2_f2.png, anim/lantern_v2_f3.png, anim/lantern_v2_f4.png"
casts_shadow: yes
blank_top: no
contains: [brass hurricane lantern, ring handle, glass chimney, candle]
contains_other_kinds: []
issues: ["wrong kind/form: a hand (hurricane) lantern, not the lantern on a lamp post the game uses (8b fault 8)", "glass drawn see-through: enclosed transparent areas about 12% of the drawing (glass is allowed)"]
status: draft
review: "owner 2026-12-12 (review 2): lantern -> not OK: v1, v2 (not the lantern kind on the pole)"
prompt: metal lantern with a warm candle glow behind glass and a ring handle
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A single narrow brass hurricane lantern with a ring handle, a clear glass chimney and a small lit candle inside, on a round brass base. It is a carry lantern, not a lamp-post lantern, and it is narrow (25 px wide) in its square. First of five glow frames.
