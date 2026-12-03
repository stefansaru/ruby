# APP-GAM-018 — A Random Case Is Ready at Once

**Tags:** Gameplay, Performance, Generator
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-02)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
"Generate a random case" (under every tab of the list) and "Generate another" (on the solved card of a case made on request) open a case **at once most of the time**: while the player plays, the next case of each level is made ahead and kept.

- **Made ahead in the background**, off the screen's thread (an isolate, `RandomCases`), so that the game never stutters.
- **One at a time.** Never two cases are made at once. A request for a level that is not ready stops the case being made ahead, unless it is that very level, whose case the request then waits for; the making ahead goes on after it.
- **Low priority.** It starts two seconds after the app starts and after each case is taken, and stops while the app is in the background (the isolate is ended); it goes on when the app is back.
- **The story on show.** Only the levels of the list in use are made ahead: the levels of the mode on show (`tiersOf(mode)`; the cats' cases made by `RandomCases.catInBackground`), easiest first.
- **When none is ready** the button says that a case is being made, with its spinner and Cancel, as before (GEN-037); a cancel ends the case being made, whoever started it.
- **Memory only.** A case made ahead is not saved: it is lost when the app is closed.
- **The last case of a level** has no next case: its solved card offers **"Generate another"** instead of "Next case", exactly as a case made on request does, of the same level and in the story on screen, taking the case made ahead when there is one (owner, 2026-12-03, problem 65: "Instead of 'Next case' should be 'Generate another'"). In every level of every mode. The case opened is a case made on request, so its own card offers another again. *Why:* the end of a level was a dead end; the button that ends every case made on request is the natural way on.
- A case made ahead passes every check of a case made on request (GEN-037): it is made by the same function.

## Why
Owner, 2026-12-02: "RANDOM CASE WAIT (a 12x12 took ~50 s): keep one ready: while the player plays, make the next random case for each level in the background (isolate/compute so the UI never stutters; one at a time; low priority; stop when the app is paused), so 'Generate' is instant most of the time; when not ready, show a progress line. Persist? decide (probably memory only)."

Memory only (the agent's decision, 2026-12-02): most levels make a case in a second or two, so little is lost on a restart; a saved case could outlive a change of the generator or of the case format, and would need a check of its own on every start. The alternative, saving the case text in the store, was set aside for those reasons.

Only the story on show (the agent's decision): making twelve cases, half of them very hard, after every start costs a phone's battery for cases most players never ask for. Easiest first: they are ready within seconds, and the very hard one, the long wait, follows.

The "progress line" is the button's own line, "Making a case…" with a spinner, which was already there (GEN-037); no new words were needed.

"Low priority" cannot be a thread priority in Dart: an isolate runs at the priority of the app. It is met by doing one case at a time, waiting before each, and stopping in the background.

## Acceptance Criteria
- [x] Levels are made ahead one at a time, after a delay, and a ready one is taken at once and made again (`test/services/ready_cases_test.dart`, with a fake maker)
- [x] A request for another level stops the making ahead; a request for the level being made waits for that case and does not make a second (`test/services/ready_cases_test.dart`)
- [x] Nothing is made while the app is in the background; a cancelled request ends as before; a level that gives no case is not tried over and over (`test/services/ready_cases_test.dart`)
- [x] The button opens a ready case without the line that says one is being made, and shows that line when none is ready (`test/screens/ready_case_test.dart`)
- [x] The last case of every level of every mode offers "Generate another" of its level and story, and no "Next case"; the one before it still offers "Next case"; a case made ahead is taken at once (`test/screens/restart_test.dart`, 2026-12-03)
- [ ] The owner finds "Generate" instant on a phone after a minute of play, and the phone neither warm nor slow (TODO)

## Implementation
`ReadyCases` in `lib/services/ready_cases.dart` (`start`, `pause`, `resume`, `take`, `make`); `RandomCases` in `lib/services/random_case.dart` (one job at a time, cancelled between two seeds too); `main` in `lib/main.dart` starts it and passes the app's lifecycle (`AppLifecycleListener`); `_makeRandom` in `lib/screens/home_screen.dart` and `_another` in `lib/screens/case_screen.dart` take a ready case first; `_levelOrder` in `case_screen.dart` finds the level of the last case of a pack (`packsFor`, `tiersOf`).

## Related Tests
`test/services/ready_cases_test.dart`, `test/screens/ready_case_test.dart`, `test/screens/restart_test.dart` ("Generate another").

## Related Requirements
- [GEN-037](../../gen/GEN-037.md) — A case made on request is as sound as a shipped one
- [APP-QAL-004](../../app_requirements/qal/APP-QAL-004.md) — A Hint Arrives Quickly

## Related Docs
- [Performance.md](../../../Performance.md)
- [Levels.md](../../../Levels.md) (how long a very hard case takes)
