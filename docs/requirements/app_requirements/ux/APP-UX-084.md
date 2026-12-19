# APP-UX-084 — Share the Game: the Phone's Share Sheet With One Sentence and the Store's Link

**Tags:** UX, Menu, Copy
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The three-dots menu has **Share the game** under Rating and feedback (APP-UX-083). It opens the phone's share sheet (`share_plus`) with one sentence, **"Ruby Detective Sudoku, a logic puzzle with a small mystery inside."**, and on the next line the game's Play Store page, `https://play.google.com/store/apps/details?id=com.jinisolutions.ruby`. The sentence is said in the language in use. Nothing else in the game asks to share: no prompt after a level.

## Why
Owner, 2026-12-19, on the testers' report: "Share the game (menu)"; the sentence chosen and approved the same day ("Plain"). *Why the web link* (the agent's choice): it opens on any phone or computer the message reaches; the Store app's own link would not.

## Acceptance Criteria
- [x] The menu shows "Share the game" under "Rating and feedback" and above Licences (`test/screens/feedback_test.dart`)
- [x] It shares the sentence and the link (`test/screens/feedback_test.dart`)
- [x] The sentence in all ten languages (`test/lang/`)
- [ ] The nine drafts read by native speakers (TODO 142)
- [ ] Judged on a phone by the owner

## Implementation
`shareTheGame`, `shareText` in `lib/screens/feedback_screen.dart`; the entry in `lib/screens/app_menu.dart`; `shareLabel`, `shareMessage` in each language.

## Related Docs
- [features/Feedback.md](../../../features/Feedback.md)
- [Licences.md](../../../Licences.md) (share_plus)
