# APP-AST-004 — Floors Are Light, the Find Lies Down, Tokens Leave Room for the Letter

**Tags:** Assets, Art
**Status:** 🟡 Met by stopgaps in the cutter; new sheets asked for (written 2026-11-26)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every floor tile has a mean brightness of at least 115 of 255. The find's figure lies on the floor with nothing floating above it (the game has no victim since 2026-12-02, GEN-059; the figure's file keeps its old name, `assets/art/people/victim.png`, docs audit 2026-12-03). Every token that gets a letter has a plain round spot on its chest, in the same place on every token, where the game writes it.

**Since 2026-12-01 the last sentence holds for the printed books only.** On the screen a person is a head or a letter, never a pawn with a letter (APP-UX-008), so the screen no longer writes on a token; the books still do (drawn by `tool/make_book.py`; `letterSpot` was removed from `lib/widgets/art.dart` on the night of 2026-12-01). The token sheets are still cut, and until the head sheets are drawn (TODO 111) the heads are cut out of them.

## Why
Owner, after the first build with art (2026-11-26): the Pines floor (brightness 72) hid the pawns and the log on it while the Lake (129) and the Clearing (144) were fine; a standing victim under stars did not read as the victim; the letter belongs on the pawn.

## Acceptance Criteria
- [x] No floor file under 115 (forest, soil, metal and carpet are lightened by the cutter)
- [x] The find's figure (`people/victim.png`) is wider than tall (the cutter lays the standing pawn down and drops its stars)
- [ ] New terrain, people and cats sheets drawn to the new prompts replace the stopgaps

## Implementation
`MIN_FLOOR_LIGHT`, `lifted` and `laid_down` in `tool/cut_sheets.py`; the prompts in `tool/write_sprite_prompts.py` ask for light floors. Since 2026-11-26 (owner) the prompt asks for a victim that stands like the other pawns and for no medallion; the cutter lays the victim down.

## Related Tests
`test/widgets/art_test.dart` (floor brightness, the find lies on the floor).

## Related Docs
- [Art.md](../../../Art.md) sections 2 and 5
