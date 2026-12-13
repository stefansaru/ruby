# Describing every generated image (owner, 2026-12-12)

*Why:* the owner found a tabletop item named "salt and pepper" that shows coffee cups, and a
pedal boat filed as a raft: "Each generated image should have a .md file beside it describing in
detail what it contains", with metadata "like compatible places, times, whether it has issues,
what other objects it contains, etc... stuff that we can use, whether it's animated, whether it
emits light, whether it casts a shadow or not".

Each image `<name>.png` under `sprites/pixellab/` (raw/, tiles/, anim/ first frames, corners/,
banners/, screens/, surroundings/) gets `<name>.md` beside it: a YAML front matter, then a
description. Facts come from three places, and the front matter says which: **data** (the game's
data and code), **prompt** (tool/pixellab/prompts.json) and **seen** (looking at the picture).

```markdown
---
file: raw/bar_counter_lying_v1.png
id: bar_counter_lying            # prompts.json entry (or the folder's stem)
variant: v1                      # v1, v2, blank_v1 ...
kind: bar counter                # the game's kind name ("data"), or banner/screen/floor/...
group: object                    # object, head, look, find, top, wall, floor, life, banner, screen, surrounding
shows: a long wooden bar counter with a brass foot rail   # seen: what it really is, in one line
matches_name: yes                # seen: does the picture show what the name says? yes/no
canvas: 128x128                  # seen
object_box: 116x80               # seen: the drawn object's width x height in px
squares: 2                       # data: 1, 2, 3, corner
orientation: lying               # data/seen: lying, standing, front, ne/se/nw/sw, n/s/e/w
front_on: yes                    # seen: front face parallel to the bottom edge, no angle, no trapezoid
modes: [detective, christmas]    # data
periods: [today]                 # data: today, vintage, storybook
places: [city, hotel]            # data: the places that lay this kind
areas: [city:Bar, hotel:Bar]     # data
floors: [wood]                   # data: the floors it stands on
occupancy: behind                # data: sit / behind / block (case text), or n/a
tall: no                         # data: in risingKinds (rises into the square above)
emits_light: no                  # data: in lightKinds / fireKinds
animated: no                     # data+files: frames in anim/ (name them) or a kind in BoardLife's moving kinds
casts_shadow: yes                # data: no for flatKinds (rugs, mats...) and floors; yes otherwise
blank_top: no                    # data: one of the 17 surface kinds of lib/data/table_tops.dart, and is this the blank variant
contains: [counter, brass foot rail, beer taps]          # seen: every visible part
contains_other_kinds: []         # seen: any OTHER kind of the game's objects inside it (stool, crate, cat, candle...): must be empty
perch_points: []                 # data/seen: [[x, y], ...] art pixels where a perching critter may land (a crown, a rail, a bench's back); [] for none (docs/ArtPipeline.md L21, owner 2026-12-13)
floating: no                     # data: lies on water and bobs (L23)
era_date: ""                     # data, History only: e.g. "England c. 1300" (prompts_history.json)
period_ok: n/a                   # seen, History only: yes / no / doubt, against the entry's period_note (ArtPipeline "History")
issues: []                       # seen: holes, stray transparency, angle, wrong count, props, ground under it, cut off, ...; check_art.py findings as "check: <code>"
status: draft                    # draft / ok (owner) / not ok (owner) / replaced
review: "owner 2026-12-12: remove all stools"   # owner's notes from the review pages, if any
---

Two to five sentences: what the picture shows, part by part, colours and materials, how it sits
on its squares, anything a player could mistake it for.
```

Rules:
- This is stage 6 of docs/ArtPipeline.md: run `tool/pixellab/check_art.py` first and copy its
  findings for the image into `issues` as `check: <code> <message>`, so the .md is the one record.
- `contains_other_kinds` uses the game's own kind names (the list in tool/pixellab/prompts.json
  and lib/data/*.dart); anything there is a fault (docs/ArtSpecPixelLab.md 8b, fault 1).
- `matches_name: no` is a fault: say what it shows instead.
- Each describer also writes `sprites/pixellab/describe_report_<part>.json`: a list of
  `{file, matches_name, contains_other_kinds, issues}` for every image with a fault, so they can
  be fixed.
