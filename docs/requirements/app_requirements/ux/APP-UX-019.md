# APP-UX-019 — One Pixel Size on the Grid: the Tiny Face on the Art's Pixel, Drawn Crisp

**Tags:** UX, Look, Art, Fonts
**Status:** 🟡 Built, not judged on a phone (written 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/widgets/pixel_size_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The numbers round the grid and the names of the areas are written so that **one pixel of the Tiny face is one art pixel** of the grid's drawings, and the drawings are **drawn crisp**.

- **The art pixel**: a 34th of a square (`artPixelsPerSquare`), the pixel of the coarsest drawings, the first-class facing seats (`wide/seat_pair_table_v1`: blocks of 4 of their 128 pixels, drawn at 0.95 of a square), measured on 2026-12-04 by `tool/pixel_pass.py measure`. The other drawings are finer: objects about 59 to a square, floors 71, finds 66, faces 69 (median of each group).
- **The Tiny face** (Tiny5, APP-UX-009) has pixels of an eighth of its size (`tinyPixelsPerEm`): its capitals are 640 units of an em of 1024, five pixels. So it is set at **8/34 = 0.235 of a square** (`tinyShare`).
- **The margin numbers** (APP-UX-010): 0.235 of a square, about a third larger than before (0.18 on a 6x6 to 8x8 grid), **never less than 8.2** logical pixels (`GridGeometry.leastNumber`, what the 10-pixel margin held before). On grids of ten and more on a phone the least size is what sets them: they keep the size they had and are not on the art's pixel there (`numberSizeOf`).
- **The margin** grows to hold them: 0.255 of a square round a grid of one-digit numbers, 0.31 round a grid of ten and more (`GridGeometry.edgeOf`), never under 10 logical pixels (`minMargin`). (0.22 until 2026-12-04.) A number's ink, five pixels tall and as wide as its digits, with a pixel of air each side, fits beside half the wall.
- **The area names** (APP-UX-008): the numbers' size (`tabFontOf`), 0.235 of a square, about 38% larger than the sixth of a square of before. More names are set narrower or cut on a stretch of one square (of the English names about half are longer than a square now, a tenth before).
- **Stored at its own resolution** (since 2026-12-05, `tool/normalise_art.py`, docs/Art.md 12.44): the drawings of the grid, the faces, figures, finds and looks are files of their own pixel, not 128 a square: 80 a square for most, 16 to 59 for the coarse ones on their own grid, 128 for the ball baskets. The painters draw each whole into its square, so nothing else changes. Owner, 2026-12-04: "decrease sprite size", "Yes, at the end, as tried"; 2026-12-05: "yes, run the normalise now". `assets/art` 31.0 MB to 7.2 MB.
- **Crisp**: the drawings of the grid (floors, objects, finds, the glass), the pieces and their looks, and the screens' icons are drawn with the nearest pixel (`artFilter`, `UiArt.iconFilter`: `FilterQuality.none`), as the panels already were (`UiArt.panelFilter`). Smoothed (medium) until 2026-12-04. The glossary's pictures too (`term_picture.dart`; owner, 2026-12-04 evening: "Crisp too"). The statements' text is unchanged.

## Why
Owner, 2026-12-04, problem 65 (`input/problem65.jpeg`, a train case on the phone: the facing seats drawn with much bigger pixels than the racks, the bunk and the stove, the Tiny face with yet another): "The objects and UI elements are pixelated differently, can we choose the lowest resolution one, e.g. the first class facing chairs and then pixelate all the others to match the resolution? ... match the resolution of the images, with the pixel size of the font and of the numbers in the row and column margins (which we can increase slightly in size) as well as the area names ... backup all artefacts ... a lowering of their resolution pass, similar to what we did for github/pushy". Rulings that day: scope "All but faces finer"; text "As needed, area names bigger" (margin numbers about +20-30%, area names about +50%, statement text unchanged; one Tiny pixel = one art pixel).

**The art pass was tried and not applied** (owner, 2026-12-04, after the pictures `output/pixel_try/compare_train.png`, `compare_busy.png` and `look/most_changed.png`: "Don't apply"). `tool/pixel_pass.py` redraws every drawing on the grid of 34 art pixels to a square (faces 64), from pushy's `prepare_sprites.py`; its trial is `output/pixel_try/art/`. At 34 to a square the drawings of many small parts turned to mush (the dining counter, the tables laid with dishes, the dinosaur skeletons, the ball basket, the drum kit, the necklace's beads), the floors lost their rivets and grain. The tool and the trial stay for later; `assets/art` is as it was.

**The names at +38%, not +50%**: the owner's ruling of the same day, "+38%, on the pixel grid": +50% would be 0.255 of a square, off the art's pixel. **The least size of the numbers** on grids of ten and more is the agent's (2026-12-04): at 0.235 of a square they would have been smaller there than before, and the owner asked for them larger. **Crisp**: the owner's ruling of the same day, "Yes, crisp". The icons had been smoothed since 2026-12-01 because the nearest pixel could drop a line of an outline at 24 to 32 pixels; in the pictures of 2026-12-04 (`output/pixel_try/crisp_*.png`, 411x914 at 2.625) no line is lost, the blocks are hard edged, and a 12x12 grid shows no uneven blocks worse than the smoothing's blur.

## Acceptance Criteria
- [x] The Tiny face at 8/34 of a square: one of its pixels is a 34th of a square (`test/widgets/pixel_size_test.dart`)
- [x] Numbers and names never smaller than before and never under 8.2; on the pixel above it; a third larger on a 6x6 grid (`test/widgets/pixel_size_test.dart`, `test/widgets/tabs_test.dart`)
- [x] Every number fits its margin with a pixel of air, on grids of 4 to 12 at 336, 387 and 700 wide (`test/widgets/pixel_size_test.dart`, `test/screens/numbers_test.dart`)
- [x] The grid, the pieces and the icons are drawn with the nearest pixel; no `FilterQuality.medium` in their painters (`test/widgets/pixel_size_test.dart`)
- [x] Seen in pictures: a train case, a beach case, a Christmas case and a 12x12 grid at 411x914 (`output/pixel_try/crisp_*.png`, 2026-12-04)
- [x] Every drawing of the grid stored as whole squares of one pixel size, 16 to 128 a square (`test/widgets/art_test.dart`, 2026-12-05)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)
