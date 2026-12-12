---
file: anim/lantern_v1_f0.png
id: lantern
variant: v1
frame: 0
kind: lantern
group: object
shows: "two separate hand lanterns with ring handles and candles behind glass, not a lantern on a post"
matches_name: no
canvas: 64x64
object_box: 55x58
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
animated: "yes: 5 frames, anim/lantern_v1_f0.png, anim/lantern_v1_f1.png, anim/lantern_v1_f2.png, anim/lantern_v1_f3.png, anim/lantern_v1_f4.png"
casts_shadow: yes
blank_top: no
contains: [two hand lanterns, ring handles, candles behind glass]
contains_other_kinds: []
issues: ["wrong count: two lanterns side by side in one square", "wrong kind/form: hand lanterns with ring handles; the game's lantern is a lantern on a lamp post (8b fault 8)"]
status: draft
review: "owner 2026-12-12 (review 2): lantern -> not OK: v1, v2 (not the lantern kind on the pole)"
prompt: metal lantern with a warm candle glow behind glass and a ring handle
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

Two separate carry lanterns side by side: a dark iron one on the left and a taller brass one on the right, each with a ring handle on top and a lit candle behind glass. The game's lantern kind stands on a post, so these read as hand lanterns (or as table tops), and there are two of them. First of five glow frames.
