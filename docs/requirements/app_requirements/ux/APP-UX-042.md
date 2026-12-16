# APP-UX-042 — A "Recent" Door First on the Main Page: the Last 200 Cases Played in Any Mode

**Tags:** UX, Main page, Navigation, Progression, Persistence, Copy
**Status:** 🟡 Built, not judged on a phone (2026-12-12; rows as the Book page's cards 2026-12-14; the English PROPOSED, the other languages agent drafts)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The door.** The main page's **first** door, above Detective, is **"Recent"**, with the line "The cases you played last, in every mode.", in the main page's own look (the Detective look, as the Book door), with nothing drawn on it: its bar and its line, so the page grows by about 110 pixels and not by a whole door. It lands with the first door from the other side, without a pop of its own (APP-UX-020).

**What counts as played.** Since 2026-12-16 a case counts at the player's **first move** in it, a placement, a lift, a cross (or a stroke of crosses), Undo or Start again (owner, 2026-12-16, the player audit's F1, multiple choice: "Only after a move"): a case opened and left untouched, or a solved one opened only to look at it, is not listed, and the case played last (whose row shows the pulsing magnifying glass, APP-GAM-012) stays the one before. From 2026-12-13 to 2026-12-16 a case counted as soon as it was opened, and before that once a piece was placed (docs/History.md). Played again (a move), it moves to the top. Every case counts, from any door, from a level list, a random case and a book case opened from the Book page, but **not a lesson** (the Tutorial tab lists those).

**The page** (`RecentScreen`), titled "Recent", lists the **last 200** cases played, **newest first**, each row with its name ("Case 26 · Easy"; a random case its level alone, "Easy"; a book case opened from the Book page "Volume 1 · Detective · Case 48"), its **mode and place** ("Cats · Garden"), and the drawing of its find once **solved** (APP-UX-025). A tap opens the case **in its mode** (its ticks go there, APP-UX-017), with "Next case" through its level as from its list; a random case is opened again from the text kept for it; a book case as a book case, without changing the doors' mode (APP-UX-035). A case no pack holds any more (the packs made again without it) is left out. Before any case is played the page says "No case played yet."

**The rows as the Book page's cards** (since 2026-12-14, owner: "Recent's rows look like the book page's rows, with the small board picture"): each row is a card on the cards' paper (`UiArt.panelCard`, as `BookCaseCard`) with the case's **board picture** on its left at the Book page's size (`BookScreen.mapSize`, 112; `CasePicture`, drawn once and kept by the picture cache, `CasePictureCache`), the board drawn solved when the case is solved, as the lists draw it, and a case left half done drawn with the pieces placed so far (its kept board, APP-GAM-012; owner, 2026-12-16, audit F2: "show the kept board"; the bare board until then); beside it the name in bold over the mode and place; at its end, as the mode lists end a row (APP-UX-025, APP-GAM-012), the drawing of the find once solved, or the pulsing hourglass of a case left half done (a board kept). The picture is shown whatever "Hide grids" says: that switch belongs to the mode lists (APP-UX-040).

**Random cases** (confirmed 2026-12-14, owner: "random cases appear in Recent"): a case made on request is listed at its first move (since 2026-12-16; when opened until then), from the level button or from "Generate another", with its whole text kept (`RecentCase.text`) and its level, so that it is drawn and opened again from Recent as a random case of its level and mode; its board is kept as any case's (APP-GAM-012).

**Stored** on the device (`recent.cases`, JSON: mode, id, place, level, book code, a random case's text, solved); the 201st case played drops the oldest.

**The main page still fits.** Since 2026-12-12 there are five doors (Recent, Detective, Cats, Christmas, Book); the page scrolls as before (APP-UX-017). The History mode's door, later, will be the sixth.

## Why
Owner, 2026-12-12 night, TODO "Filters and Recent": "Also add a history / last played mode at the beginning before the detective mode, that shows you a list of the last played 200 games." Answers: the door is named "Recent" (History is the historical mode), first on the main page, the last 200 cases played in any mode, newest first.

Owner, 2026-12-13 morning, on the phone: "opening a map should push it to the last played queue": a case enters Recent when it is opened, not only after a piece is placed (this replaces the agent's choice of 2026-12-12, which kept a case only looked at out of the list; see docs/History.md).

Owner, 2026-12-16, on the player audit (output/audit_2026-12-16/report.md, F1: opening a case without a move took the magnifying glass off every row), multiple choice: "Only after a move": a case enters Recent, and becomes the case played last, only after its first move. This replaces the ruling of 2026-12-13 morning. F2, the same day: a half-done case's picture shows the pieces placed so far, on Recent and in the lists.

Owner, 2026-12-14 (TODO.md): "random cases appear in Recent, and Recent's rows look like the book page's rows, with the small board picture (the cached pictures)". The agent's choices: the picture always shows on Recent (the page is short and the owner asked for the board, unlike the long mode lists where "Hide grids" saves room); the solved and half-done marks are the lists' own, so a case reads the same wherever it is listed.

The agent's choices (2026-12-12): lessons are left out because they have their own tab and would fill the list for a new player; the door has no picture so that the main page stays short (five doors, a sixth to come); a random case keeps its text because no pack holds it.

## Acceptance Criteria
- [x] The Recent door first, above Detective; its page; the empty line (`test/screens/filters_recent_test.dart`)
- [x] A case counts at its first move, not when opened (2026-12-16; opened from 2026-12-13), a lesson not; opened and left without a move, nothing changes and the glass stays on the case played last (`test/screens/started_mark_test.dart`); newest first; played again on top, once; never more than 200; kept on the device (`test/screens/filters_recent_test.dart`)
- [x] A row's name, mode and place; a tap opens the case in its mode, in its level's pack; a random case opens again from its text (`test/screens/filters_recent_test.dart`)
- [x] The rows as the Book page's cards: the board at the Book page's size (solved when solved), the name, mode and place, the find once solved, the hourglass when left half done; a random case made with a filter on enters Recent and opens again from it (`test/screens/filters_recent_test.dart`, 2026-12-14; pictures `output/scratch/more90/`)
- [x] A half-done case's picture shows its pieces, on Recent and in the lists with grids shown, and follows a second visit (`test/screens/half_done_picture_test.dart`, 2026-12-16)
- [ ] Seen on the emulator after playing cases in several modes, in English, Romanian and Polish, upright and on its side (`output/scratch/more64/`)
- [ ] The English approved by the owner
- [ ] Judged on a phone

## Implementation
`RecentScreen` in `lib/screens/recent_screen.dart`; `_recentDoor` in `lib/screens/home_screen.dart`; `ModeDoor` without drawings in `lib/widgets/mode_door.dart`; `Recent`, `RecentCase` in `lib/services/recent.dart` (read by `Progress.init`), `Recent.note` called by the case's `BoardKeeper` (`lib/screens/board_keeper.dart`) at the first `keep` after a move (`CaseSession.moves`; 2026-12-16; when the case opened, after its first frame, from 2026-12-13), which also ticks the row solved; the picture of a half-done case from its kept board (`CasePicture.board`, `SavedBoards.read`; the lists rebuilt once a case is left with its board changed, `SavedBoards.left`); the row's card `_Row.build` and `caseRowEnd` (the lists' row end, `lib/screens/home_screen.dart`), 2026-12-14; `findInPacks` in `lib/services/packs.dart`; the words `recentDoorLabel`, `recentDoorLine`, `recentEmpty`, `recentLine`.

## Related Tests
`test/screens/filters_recent_test.dart`, `test/screens/started_mark_test.dart`, `test/screens/half_done_picture_test.dart`, `test/engine/saved_board_test.dart` (the moves counted).

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — the doors of the main page
- [APP-UX-035](APP-UX-035.md) — the Book door
- [APP-UX-040](APP-UX-040.md) — the mode lists' filter
