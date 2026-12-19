# APP-UX-086 — The Tutorial First for a Player New to a Mode

**Tags:** UX, Lists, Modes, Tutorial, Persistence
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When a player new to a mode opens its door, its list opens on the **Tutorial** tab; afterwards on the tab last shown in that mode, as before (APP-UX-017, "Easy, then remember", which this amends). **New to a mode**: no tab of its list saved, no case of it solved, and no lesson solved in any mode (`Progress.isNewIn`). Per mode: a new player meets the Tutorial behind each door they open first. The door saves the Tutorial tab as the last shown before its list opens (`HomeScreen.open`); a saved tab no list has opens on Easy, as before. No new words.

## Why
Owner, 2026-12-19, on the testers' report: "Tutorial first for new players". *Per mode* (the agent's choice, 2026-12-19): each mode tells the lessons in its own telling (docs/features/Tutorial.md), and the tab is already saved per mode. *Why a solved case or lesson makes a player not new*: a player of an older version who never changed tab has no tab saved; having played, they keep opening on Easy, and one who solved a lesson anywhere has met the lessons.

## Acceptance Criteria
- [x] A list opens on Tutorial the first time in each mode, then on the tab last shown (`test/screens/doors_test.dart`)
- [x] A player is new to a mode until a tab of it is saved, a case of it is solved or a lesson is solved (`test/screens/feedback_test.dart`)
- [ ] Judged on a phone by the owner

## Implementation
`Progress.isNewIn` (`lib/services/progress.dart`); `HomeScreen.open` and `openingTab` (`lib/screens/home_screen.dart`). The test helper `openDoor` (`test/support/doors.dart`) saves Easy before a door is opened unless `asNewPlayer`, so the tests written before read the Easy tab as they did.

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — the doors and the tab a list opens on

## Related Docs
- [features/Feedback.md](../../../features/Feedback.md)
- [features/Tutorial.md](../../../features/Tutorial.md)
