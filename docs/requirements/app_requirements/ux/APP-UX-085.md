# APP-UX-085 — The Store's Review Card Once, After the Tenth Solved Case

**Tags:** UX, Store, Progression, Persistence
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Google Play's in-app review card (`in_app_review`) is asked for **once ever**, after the player's **tenth solved case**:

- **Counted over all modes** (`Progress.solves`, saved under `solves`): each first solve of a case of a list, of a book case (by its code) and of a case made on request. A lesson is not counted, nor a second solve of a case. Before the first count, the count is the ticks saved until then (cases of every mode and book cases), so a player of an older version is not counted from nothing.
- **When a solved case is left** (the case screen closes on a solved board), never on the win itself.
- **Only when the plugin says the phone can show it**; when it cannot, nothing is saved and the card is tried after a later solved case.
- **Once ever**: asking is saved (`review.asked`) before the card is asked for; the game never asks again, whatever the store decided (the store alone decides whether the card shows).
- **Never stops the game**: a plugin that fails is logged and play goes on.

## Why
Owner, 2026-12-19, on the testers' report: "Once, after the 10th solve". *Why on leaving the solved case* (the agent's choice, 2026-12-19): the solved board, its pulse and its card have had their moment; the review card comes between two cases, not over the win ("it must never interrupt the win moment harshly").

## Acceptance Criteria
- [x] Asked once at the tenth solved case, and never again (`test/screens/feedback_test.dart`)
- [x] Lessons and second solves not counted; a book case counted once (`test/screens/feedback_test.dart`)
- [x] Not asked while the phone cannot show it; asked after a later solve when it can (`test/screens/feedback_test.dart`)
- [x] A plugin that fails never stops the game (`test/screens/feedback_test.dart`)
- [x] The count starts from the ticks saved before it, and is kept (`test/screens/feedback_test.dart`)
- [ ] Seen on a phone with a Play build (the card shows only for an app installed from the Play Store)

## Implementation
`ReviewAsk` in `lib/services/review_ask.dart`; `Progress.solves`, `Progress.reviewAsked`, `Progress.setReviewAsked` and the count in `Progress.markSolved` (`lib/services/progress.dart`); the call in the case screen's `dispose` (`lib/screens/case_screen.dart`).

## Related Docs
- [features/Feedback.md](../../../features/Feedback.md)
- [Licences.md](../../../Licences.md) (in_app_review)
