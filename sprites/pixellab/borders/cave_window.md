---
file: borders/cave_window.png
id: border_cave
variant: v1
kind: cave wall
group: wall
material: "rough cave rock"
piece: window
seamless: yes
shows: "a window opening with a low sill; the opening above the sill is an empty (transparent) gap"
matches_name: yes
canvas: 64x40
cap_px: 7
wall_height_px: 40
front_on: yes
tool: create_tiles_pro d3221f0b-1681-4ddf-a3e7-f74e221335e5 (raw/cave/)
source: "tile 6, columns 20-43"
contains_other_kinds: []
issues: ["an arched opening in the rock with a rock step for a sill"]
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough cave rock wall class of docs/drafts/Borders.md, piece `window`. a window opening with a low sill; the opening above the sill is an empty (transparent) gap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
