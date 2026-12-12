---
file: anim/critter_robin_fly_f0.png
id: critter_robin
variant: fly (frame f0)
frame: 0
kind: robin
group: life
plan_id: C19
shows: "a cute round robin with a red-orange breast and brown back, standing, facing right; first frame of the fly loop"
matches_name: yes
canvas: 48x48
object_box: 27x27
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [cabin, workshop, stable, village, wintertown, wintercity, ski, frozenlake, grandma, snowtrain, winterpark, school_xmas]
areas: ["cabin:Snowy Yard", "cabin:Porch", "workshop:Loading Bay", "stable:Paddock", "village:Square", "wintertown:Clock Square", "wintercity:Rooftop Garden", "ski:Sun Terrace", "frozenlake:Jetty", "grandma:Snowy Garden", "snowtrain:Garden", "winterpark:Snowy Lawn", "school_xmas:Snowy Yard"]
floors: [snow, paving, "fence tops"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_robin_fly_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["red-orange breast", "brown back and wings", "thin legs"]
contains_other_kinds: []
issues: ["on a 48 canvas (padded)", "faces right, mirrored from critters/robin.png, which (with the hop frames) in fact faces left", "the far wing shows behind the near one at the top of the beat"]
status: draft
review: ""
---

The robin of critters/robin.png, animated in place: wings flap. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_robin_fly.gif.

Remade 2026-12-12 (owner: "side view all the way"): the padded robin mirrored to face right, then re-animated with "the robin flies to the right seen from the side, wings beating up and down; it never turns toward the viewer" (view side, direction east, seed 11; best of three tries: unmirrored it turned to the viewer, seed 29 lost its shape). Difference map: only the wings and body move (rows 10 to 37), the legs stay. The earlier frames and GIF are replaced/critter_robin_fly_f*_r5.png and replaced/critter_robin_fly_r5.gif.
