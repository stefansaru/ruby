---
file: raw/corner_desk_se_v1.png
id: corner_desk_se
variant: v1
kind: corner desk
group: object
shows: "an L-shaped dark desk with an old computer, keyboard, mug, book hutch, a small lamp, pinned notes, a blue plan, a pen pot and a round stool"
matches_name: yes
canvas: 128x128
object_box: 105x116
squares: corner
orientation: se
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [home, city, school, ship, hotel, ship_vintage, hotel_vintage, home_cat, flats, grandma, school_xmas]
areas: ["home:Bedroom", "city:Bank", "school:Classroom", "school:Library", "ship:Bridge", "ship:Cabin", "hotel:Suite", "ship_vintage:Bridge", "ship_vintage:Cabin", "hotel_vintage:Suite", "home_cat:Bedroom", "flats:Bedroom", "grandma:Bedroom", "school_xmas:Classroom", "school_xmas:Library"]
floors: [carpet, wood]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "no (surface kind; this is the dressed variant, a blank one exists)"
contains: [L-shaped desk, CRT computer and keyboard, mouse, mug, book hutch, small lamp, pinned notes, blue blueprint, pen pot, drawers, round stool]
contains_other_kinds: [stool, lamp (small lantern-like lamp on the hutch)]
issues: ["a round stool in front of the desk: another kind (8b fault 1)", "a small lit lamp on the hutch: a light source on a non-light object (8b fault 2)", props crowding the top (8b fault 3)]
status: draft
review: ""
prompt: "L-shaped wooden corner desk with a computer screen in the bend, an L of three squares: the top arm two squares wide and the left arm two squares tall, the bottom-right quarter empty"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A dark red-brown corner desk with a beige monitor and keyboard, a mug, a hutch of books with a little lamp on top, pinned notes on the left, a blue blueprint, a pen pot, drawers on the right and a black round stool standing in the empty quarter.
