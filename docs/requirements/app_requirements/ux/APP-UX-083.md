# APP-UX-083 — Rating and Feedback: a Page With the Studio's Address, an Email With the Ticked Details, and Rate the Game

**Tags:** UX, Menu, Studio, Copy
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The three-dots menu has **Rating and feedback** under Glossary (with Share the game, APP-UX-084, under it). It opens a page on the game's paper under its bar (APP-UX-012), as the licences page (APP-UX-024):

- **The words**: "Did you find a problem? Do you have a suggestion or feedback for us? Please send us an email at:" and, under them, **hello@jini.solutions** in large type, selectable, with **Copy the address** (the page then says "Address copied.").
- **"Include in the email:"** and three ticks, **on at first**: **App version** (`package_info_plus`: "1.0.0 (12)"), **Phone model** (`device_info_plus`: maker, model, Android version and SDK), **Language used** (the game's language, its own name and code: "Română (ro)").
- **Write an email** opens the phone's email app with a `mailto:` link to hello@jini.solutions, the subject "Ruby Detective Sudoku feedback" and, after three empty lines and `---`, one line per ticked detail, its tick's label first ("App version: 1.0.0 (12)"); an unticked detail has no line. Spaces are `%20`. When no email app opens the page says "No email app opened. You can copy the address above."
- **Rate the game** opens the game's page in the Play Store app (`market://details?id=com.jinisolutions.ruby`), or on the web when there is none (`https://play.google.com/store/apps/details?id=com.jinisolutions.ruby`).
- Every word comes from the wording, in all ten languages; the address and the links are not words.

## Why
Owner, 2026-12-19, on the testers' report (`input/ruby_feedback.pdf`): "Rate the game (menu)"; "The "rate" should be "Rating and feedback" and should open a new window, which should have the email address hello@jini.solutions, and similar guidance as in amethyst, but put it simply e.g. "Did you find a problem? Do you have a suggestion or feedback for us? Please send us an email at hello@jini.solutions" followed by checkboxes to include in email app version, phone model, language used, that would appear pre-filled in the email." *The agent's choices* (2026-12-19): the copy button and the note when no email app opens, so a phone without one still reaches the studio; the details in the player's language with the language's code, readable by the studio in any of the ten; Rate the game on the same page, as the owner's "rate" became this page.

## Acceptance Criteria
- [x] The menu shows "Rating and feedback" between Glossary and Licences (`test/screens/feedback_test.dart`)
- [x] The page shows the words and the address; the three ticks are on; Write an email opens a mailto with the subject and every detail (`test/screens/feedback_test.dart`)
- [x] An unticked detail is left out; none ticked, no details (`test/screens/feedback_test.dart`)
- [x] Without an email app the page says so; the address is copied (`test/screens/feedback_test.dart`)
- [x] Rate the game opens the Store app, else the web page (`test/screens/feedback_test.dart`)
- [x] Its words in all ten languages (`test/lang/`)
- [ ] The copy approved by the owner; the nine drafts read by native speakers (TODO 142)
- [ ] Drawn icon for the menu line
- [ ] Judged on a phone by the owner

## Implementation
`FeedbackScreen`, `feedbackMail`, `openStorePage`, `readPhoneModel`, `feedbackAddress`, `storeApp`, `storeWeb` in `lib/screens/feedback_screen.dart`; the entry in `lib/screens/app_menu.dart`; `feedbackLabel`, `feedbackAsk`, `feedbackInclude`, `feedbackAppVersion`, `feedbackPhoneModel`, `feedbackLanguage`, `feedbackWrite`, `feedbackSubject`, `feedbackCopy`, `feedbackCopied`, `feedbackNoEmail`, `rateLabel` in each language; the `mailto` and `market` queries in `android/app/src/main/AndroidManifest.xml`.

## Related Requirements
- [APP-UX-084](APP-UX-084.md) — Share the game, the line under it
- [APP-UX-085](APP-UX-085.md) — the store's review card
- [APP-UX-023](APP-UX-023.md) — About, the same studio

## Related Docs
- [features/Feedback.md](../../../features/Feedback.md)
- [Licences.md](../../../Licences.md) (device_info_plus, url_launcher)
