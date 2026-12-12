---
file: raw/reception_desk_standing_v2.png
id: reception_desk_standing
variant: v2
kind: reception desk
group: object
shows: "a reception desk running down with papers, books, monitor, keyboard and bell"
matches_name: yes
canvas: 128x128
object_box: 57x117
squares: 2
orientation: standing
front_on: yes
modes: [detective, christmas]
periods: [today]
places: [hotel, hotel_vintage, wintertown]
areas: ["hotel:Lobby", "hotel_vintage:Lobby", "wintertown:Town Hall"]
floors: [stone, wood]
occupancy: behind
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "yes (kind has a blank variant; this is the filled one)"
contains: [wood top, drawer cabinets, papers, books, monitor, keyboard, mouse, bell, blue book]
contains_other_kinds: []
issues: ["props on the top (fault 3)", "papers touch the top edge of the canvas"]
  - "a desk lamp on it (a light on a non-light, the reading lamp kind; faults 1 and 2)"
  - "props crowd the top (fault 3)"
  - "lamp and papers touch the top edge of the canvas"
status: draft
---

A reception desk running down with papers, books, monitor, keyboard and bell. Seen parts: wood top, drawer cabinets, papers, books, monitor, keyboard, mouse, bell, blue book.

Fix round 4 (2026-12-12, edit list): the desk lamp removed (inpaint_image_pro_flash); the rest of the drawing kept as it was. The old picture is replaced/reception_desk_standing_v2_r4.png.
