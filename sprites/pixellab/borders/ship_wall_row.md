---
file: borders/ship_wall_row.png
id: border_ship
variant: v1
kind: ship wall
group: wall
material: "riveted white steel bulkhead, brass porthole"
piece: wall_row
seamless: yes
shows: "wall along a row, drawn solid (the view makes the face see-through); its top 6 px are the cap"
matches_name: yes
canvas: 64x39
cap_px: 6
wall_height_px: 39
front_on: yes
tool: create_tiles_pro f485eb9b-611a-4ca6-84f4-8193b92f0b91 (raw/ship/)
source: "tile 12 made periodic (seam ratio was 105.92)"
contains_other_kinds: []
issues: ["the tile had bevelled corners; made periodic from its middle (32 px repeat)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The riveted white steel bulkhead, brass porthole wall class of docs/drafts/Borders.md, piece `wall_row`. wall along a row, drawn solid (the view makes the face see-through); its top 6 px are the cap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
