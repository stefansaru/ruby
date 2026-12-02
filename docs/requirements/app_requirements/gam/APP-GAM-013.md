# APP-GAM-013 — Three Tellings: Detective, Cats and a Mouse, Christmas

**Tags:** Gameplay, Copy
**Status:** 🟡 Built; copy proposed, art outstanding (written 2026-11-26)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The menu offers three modes. Detective and cat mode tell the same tier cases: in cat mode the silent piece is a hidden mouse and the cat in its area found it. Christmas mode shows its own pack in place of the tiers: something is lost (a present, a star, a sleigh bell, a toy drum; ten things, GEN-042) and one of a fixed cast of twelve found it. No telling uses a word of another: no "murderer" in cat or Christmas mode. A Christmas case is always told as Christmas, and no other case ever is.

Since 2026-12-02 the mode is chosen by the three doors of the main page and nowhere else, and is not saved (owner; APP-UX-017): the menu offers no mode, and the criteria below about choosing the mode in the menu and saving it describe how it was until that day.

## Why
Owner rulings of 2026-11-26: the kitten story becomes cats finding a mouse ("found", so nothing happens to the mouse), and a Christmas mode with its own storyline and art is added, always in the menu.

## Acceptance Criteria
- [x] Cat mode says "The hidden mouse" and "found the mouse"
- [x] Christmas mode lists 100 cases of its own under four level tabs (Tutorial, Easy, Normal, Hard), each with a random-case button, and tells each case by what it lost (levels and button: owner, 2026-11-26)
- [x] The mode is saved
- [ ] The owner approves the copy
- [x] Cat and Christmas tokens are drawn (2026-11-26)
- [x] The mode can be changed from the case list and from inside a case, where the open case is told again at once; a lesson offers no modes (2026-12-01)
- [ ] The heads of the cats and of the Christmas cast are drawn as heads (TODO 111; today cut out of the whole figure)

## Implementation
`Mode` and the mode-dependent sentences in `lib/engine/wording.dart`; `CaseDef.lost`; the Christmas places and cast in `lib/data/christmas.dart`; `christmasCampaign` in `lib/gen/gen_campaign.dart`; the menu in `lib/screens/app_menu.dart` (one widget for both screens since 2026-12-01) and the Christmas list in `lib/screens/home_screen.dart`.

## Related Tests
`test/data/christmas_test.dart`, `test/screens/play_test.dart`, `test/engine/edges_test.dart` (GEN-042).

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
