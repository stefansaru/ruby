# Rating, feedback, sharing and the review card

Written 2026-12-19, from the owner's rulings on the testers' report
(`input/ruby_feedback.pdf`). Requirements: APP-UX-083 (Rating and feedback), APP-UX-084
(Share the game), APP-UX-085 (the store's review card), APP-UX-086 (the Tutorial first for
a new player). Built 2026-12-19; nothing of it seen on a phone yet.

## What the owner asked

- "Tutorial first for new players", "Rate the game (menu)", "Share the game (menu)".
- "The "rate" should be "Rating and feedback" and should open a new window, which should
  have the email address hello@jini.solutions, and similar guidance as in amethyst, but put
  it simply e.g. "Did you find a problem? Do you have a suggestion or feedback for us?
  Please send us an email at hello@jini.solutions" followed by checkboxes to include in
  email app version, phone model, language used, that would appear pre-filled in the
  email."
- The review card: "Once, after the 10th solve". No prompt after a level.
- The share sentence, approved 2026-12-19 ("Plain"): "Ruby Detective Sudoku, a logic
  puzzle with a small mystery inside." followed by the Play link.

## The menu

Two lines under Glossary, above Licences: **Rating and feedback** and **Share the game**,
with Material's star and share icons until drawn ones exist. The menu now has twelve rows;
on a phone on its side (`denseMenu`) a row is 30 pixels high since 2026-12-19 (34 before),
so that About still ends inside a 412-high screen (APP-UX-017). *Why there:* they are
about the game as a whole, like the licences and About, not settings of play.

## Rating and feedback (`lib/screens/feedback_screen.dart`)

A page on the game's paper under its bar, as the licences page: on a card, the words
("Did you find a problem? Do you have a suggestion or feedback for us? Please send us an
email at:"), the address `hello@jini.solutions` in large type (selectable) and "Copy the
address"; then "Include in the email:" and three ticks, all on at first: **App version**
(`package_info_plus`, "1.0.0 (12)"), **Phone model** (`device_info_plus`: maker, model,
Android version and SDK, "Google Pixel 8 (Android 15, SDK 35)"), **Language used** (the
game's language from the menu, its own name and code, "Română (ro)"); **Write an email**,
which opens the email app (`url_launcher`, a `mailto:` link) with the subject "Ruby
Detective Sudoku feedback" (in the player's language) and, under three empty lines for the
player's words and a `---`, a line per ticked detail ("App version: 1.0.0 (12)"); an
unticked detail has no line. Under a line, **Rate the game**, which opens the game's page
in the Play Store app (`market://details?id=com.jinisolutions.ruby`) or, without it, on the
web (`https://play.google.com/store/apps/details?id=com.jinisolutions.ruby`).

When no email app opens, the page says "No email app opened. You can copy the address
above." *Why the address as text and a copy button:* the owner wanted the address on the
page; a phone without an email app still lets the player write from elsewhere.

*Why the details in the player's language:* the labels are the ticks' own words; the
language line carries its code, so the studio reads any of the ten. *Why `%20` and not
`+`* for a space: some email apps show the `+` of a query as a plus (as amethyst builds
its link, `Uri.encodeComponent`). The Android manifest names the `mailto` (SENDTO) and
`market` (VIEW) intents, which Android 11 and later hide from an app that does not.

## Share the game

The menu line opens the phone's share sheet (`share_plus`) with the approved sentence and
the store's web link on the next line. Nothing else asks to share.

## The review card (`lib/services/review_ask.dart`)

Google's in-app review card (`in_app_review`) is asked for **once ever**, after the
player's **tenth solved case**, counted over all modes (`Progress.solves`, key `solves`):
each first solve of a case of a list, a book case or a case made on request; a lesson or a
second solve of a case is not counted. A player who solved cases before the count existed
starts from the ticks saved until then. It is asked for **when the player leaves a solved
case** (the case screen's `dispose`), never on the win itself, and only when the plugin
says the phone can show it; once asked (key `review.asked`), never again, whatever the
store decided (the store alone decides whether the card shows, and how often). A plugin
that fails is logged and the game goes on; the card is tried again after a later solve.
*Why on leaving* (the agent's choice, 2026-12-19): the solved board, its pulse and its
card have had their moment; the review card then comes between two cases, not over the
win.

## The Tutorial first for a new player (APP-UX-086)

A door opened by a player new to its mode opens its list on the **Tutorial** tab; then on
the tab last shown, as before (APP-UX-017). New to a mode: no tab of its list saved, no
case of it solved and no lesson solved in any mode (`Progress.isNewIn`). Per mode, since
each mode tells the lessons its own way (docs/features/Tutorial.md); a player who has
solved a lesson anywhere is not sent back to them. *Why the solves count too:* a player of
an older version who never changed tab has no tab saved; with cases solved they are not
new, and keep opening on Easy.

## What is open

- The copy is proposed (but the share sentence, approved); the nine other languages are
  agent drafts that no native speaker has read (TODO 142).
- Drawn icons for the two menu lines.
- Whether the Play In-App Review library asks for a notice in the app (docs/Licences.md).
- Judged on a phone by the owner.
