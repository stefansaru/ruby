---
file: anim/lantern_v2_f0.png
id: lantern
variant: v2 (frame f0)
frame: 0
kind: lantern
group: animation
plan_id: flame
shows: "a green Victorian lantern on a slim green lamp post"
matches_name: yes
canvas: 64x64
object_box: 20x62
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
animated: "yes: 4 frames, anim/lantern_v2_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [green lantern, warm glow, green post, round foot]
contains_other_kinds: []
issues: ["remade from the redrawn lantern on a pole; the old hand-lantern frames are in replaced/"]
status: draft
review: ""
---

The drawing raw/lantern_v2.png animated in place: the flame flickers and the glow pulses; the object itself stays still. 4 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/lantern_v2.gif.
