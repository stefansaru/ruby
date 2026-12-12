---
file: raw/fir_tree_v2.png
id: fir_tree
variant: v2
kind: fir tree
group: object
shows: "a decorated Christmas fir tree with tinsel, baubles and a gold star, wrapped presents at its foot"
matches_name: yes
canvas: 64x64
object_box: 40x62
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, workshop, village, wintertown, wintercity, grandma, snowtrain, school_xmas]
areas: ["cabin:Parlour", "cabin:Hall", "workshop:Break Room", "village:Square", "wintertown:Town Hall", "wintertown:Clock Square", "wintertown:Carol Hall", "wintercity:Department Store", "wintercity:Rooftop Garden", "grandma:Living Room", "snowtrain:Buffet", "snowtrain:Waiting Room", "school_xmas:Classroom", "school_xmas:Hall"]
floors: [festive_carpet, wood, stone, snow, tile]
occupancy: block
backed: no
tall: yes
emits_light: yes
animated: no
casts_shadow: yes
blank_top: no
contains: [fir tree, gold star, baubles, tinsel garland, wrapped presents]
contains_other_kinds: ["lost present (find): presents at its foot"]
issues: ["wrapped presents at its foot can be read as the Christmas find \"lost present\""]
status: draft
review: ""
prompt: "Christmas tree: a cone fir with red and gold baubles, lights and a star on top"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A fuller decorated fir with a silver tinsel garland, coloured baubles and a gold star, a group of red, green and gold wrapped presents around its base.
