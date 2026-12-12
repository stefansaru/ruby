---
file: borders/ship_outer_corner.png
id: border_ship
variant: v1
kind: ship wall
group: wall
material: "riveted white steel bulkhead, brass porthole"
piece: outer_corner
seamless: no
shows: "a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col"
matches_name: yes
canvas: 64x64
cap_px: 6
wall_height_px: 39
front_on: yes
tool: create_tiles_pro f485eb9b-611a-4ca6-84f4-8193b92f0b91 (raw/ship/)
source: "tile 12 made periodic (seam ratio was 105.92)"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The riveted white steel bulkhead, brass porthole wall class of docs/drafts/Borders.md, piece `outer_corner`. a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
