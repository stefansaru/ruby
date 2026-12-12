---
file: borders/ship_door_closed.png
id: border_ship
variant: v1
kind: ship wall
group: wall
material: "riveted white steel bulkhead, brass porthole"
piece: door_closed
seamless: yes
shows: "a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row"
matches_name: yes
canvas: 64x39
cap_px: 6
wall_height_px: 39
front_on: yes
tool: create_tiles_pro f485eb9b-611a-4ca6-84f4-8193b92f0b91 (raw/ship/)
source: "tile 4, columns 19-44"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The riveted white steel bulkhead, brass porthole wall class of docs/drafts/Borders.md, piece `door_closed`. a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
