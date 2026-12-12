---
file: borders/ship_window.png
id: border_ship
variant: v1
kind: ship wall
group: wall
material: "riveted white steel bulkhead, brass porthole"
piece: window
seamless: yes
shows: "a window opening with a low sill; the opening above the sill is an empty (transparent) gap"
matches_name: yes
canvas: 64x39
cap_px: 6
wall_height_px: 39
front_on: yes
tool: create_tiles_pro f485eb9b-611a-4ca6-84f4-8193b92f0b91 (raw/ship/)
source: "tile 6, columns 20-43"
contains_other_kinds: []
issues: ["a porthole: the round glass cut out as a gap, a white glint pixel or two may remain"]
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The riveted white steel bulkhead, brass porthole wall class of docs/drafts/Borders.md, piece `window`. a window opening with a low sill; the opening above the sill is an empty (transparent) gap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
