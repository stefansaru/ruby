---
file: raw/lantern_v1.png
id: lantern
variant: v1
kind: lantern
group: object
shows: "a black lantern with a candle inside on a black post"
matches_name: yes
canvas: 64x64
object_box: 20x61
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, stable, village, wintertown, wintercity, ski, frozenlake, snowtrain, winterpark]
areas: ["cabin:Porch", "cabin:Snowy Yard", "stable:Paddock", "village:Market", "village:Square", "village:Snowy Lane", "wintertown:Christmas Market", "wintertown:Clock Square", "wintercity:Bus Stop", "wintercity:Avenue", "ski:Ski Lift", "ski:Sun Terrace", "ski:Summit", "frozenlake:Jetty", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3", "snowtrain:Forecourt", "winterpark:Snowy Path"]
floors: [deck, snow, cobble, stone, snowy_path]
occupancy: block
tall: no
emits_light: yes
animated: yes   # 5 frames: anim/lantern_v1_f0.png, anim/lantern_v1_f1.png, anim/lantern_v1_f2.png, anim/lantern_v1_f3.png, anim/lantern_v1_f4.png; flame flickers (BoardLife fireKinds)
casts_shadow: yes
blank_top: no
contains: [black lantern, candle glow, black post]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): lantern -> not OK: v1, v2 (not the lantern kind on the pole)"
---

A black metal lantern with glass panes and a lit candle inside, on top of a plain black post: the lantern-on-a-post form the owner asked for.
