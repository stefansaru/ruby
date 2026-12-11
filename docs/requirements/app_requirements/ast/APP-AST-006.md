# APP-AST-006 — The Art Comes in Periods: a Folder per Period over the Shared Drawings

**Tags:** Assets, Art, Grid
**Status:** 🟡 Built, no period drawing yet (written 2026-12-11)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every place has ONE fixed period (`lib/data/periods.dart`, `placePeriods`, `periodOf`): **Today** (the 2010s and 2020s: every Detective and Cats place, and the places of `more_settings.dart`), **Storybook** (timeless: the Christmas places) or **Vintage** (about 1900 to 1970: an archive of old drawings for historic places to come; no place has it yet). An id that is no place's (a glossary picture) is Today.

The drawings of a period live in a folder of their own, `assets/art/<period>/<folder>/` (`objects/`, `wide/`, `floors/`, `tops/`), under the shared name: `assets/art/vintage/objects/car.png` stands in for `assets/art/objects/car.png`. A board, the drawings on an object's card and the books' maps look first in the folder of their case's period and then in the shared folder (`Art.inPeriod`). What no period changes is drawn once, in the shared folders.

A kind keeps one name in every period: only its picture follows the period. The period is the view's: the generator never reads it, so a period drawing changes no pack.

## Why
Owner, 2026-12-11, by multiple choice (TODO.md, "Modern objects, a period for the game"): the everyday places are to look of today ("Today, cosy"), Christmas stays a timeless storybook, and the old drawings are kept as an archive for historic levels; asked how to hold them, the owner chose a folder per period, the shared drawings kept once, one period per place. A separate data file and not a field of `SettingDef`, so that the places' data and the packs are untouched.

## Acceptance Criteria
- [x] Every place of `allSettings` has a period, the Christmas places Storybook and the others Today (`test/widgets/period_art_test.dart`)
- [x] A drawing in `<period>/objects/` wins for a place of that period and not for another; without one the shared drawing serves (`test/widgets/period_art_test.dart`)
- [x] The board draws its place's period's drawing, and the object's card shows the same (`test/widgets/period_art_test.dart`)
- [x] Every period folder is listed in `pubspec.yaml` (`test/widgets/period_art_test.dart`)
- [x] The packs are byte-identical (`dart run tool/generate_cases.dart --dry-run`, 2026-12-11)
- [ ] A first round of period drawings (Today's redraws, TODO.md) seen on the owner's phone

## Implementation
`lib/data/periods.dart`; `Art.inPeriod`, and the optional period of `Art.object`, `Art.objectName`, `Art.wide`, `Art.long`, `Art.top` (`Art.floor` and `Art.plankBridge` take it from the place) in `lib/widgets/art.dart`; `CaseGrid` (`lib/widgets/case_grid.dart`) and `drawingsOfObject` (`lib/widgets/term_picture.dart`) pass their case's period; the books draw their maps with `CaseGrid`. `pubspec.yaml` lists the twelve folders.

## Related Tests
`test/widgets/period_art_test.dart`.

## Related Docs
- [Art.md](../../../Art.md) section 12.65
