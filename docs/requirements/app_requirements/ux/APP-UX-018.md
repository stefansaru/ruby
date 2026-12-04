# APP-UX-018 — The Phone Buzzes on Taps and Placements

**Tags:** UX, Haptics, Settings
**Status:** 🟡 Built and tested 2026-12-03; not yet felt on a phone
**Checked by tests:** yes (a test whose name starts with the id)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The phone answers the player's touch with a short buzz (owner, 2026-12-03, the evening list: "very light on taps, light on a correct placement, a stronger short one on a wrong placement (not long, more intense); 'Vibration' in the menu, on by default, next to Sound").

- **Three buzzes** (`Buzz` in `lib/services/haptics.dart`):
  - **tick**, very light: a tap. A person's card chosen, a piece lifted, a square that takes nobody, a long press that starts a stroke of crosses, every square a stroke crosses, the buttons that sound (hint, its Previous and Next, Start again, Undo, the lightbulb of a card, zoom, "Generate a random case" and "Generate another", the walkthrough's Previous, Next, X and "Resume tutorial"), the menu opened, closed, a choice in it, a language, a door of the main page.
  - **light**: a piece put on its own square, and the placement that solves the case.
  - **strong**, short and more intense: a piece put on a wrong square.
- **Which taps count:** each effect of APP-UX-011 that answers a touch names its buzz (`Sfx.buzz`), and `Sounds.play` gives it, so a touch buzzes exactly where it sounds. No buzz for what the player did not touch (the magnifying glass appearing, a case made in the background) nor for a second effect of the same touch (the placing under "right" or "wrong", the target found). Buttons that sound nothing (the solved card's "Next case" and "Back to the cases", the back arrow of the bar, a row of a list) do not buzz either: the agent's decision, 2026-12-03, so that one list says both what is heard and what is felt.
- Two buzzes asked for within 80 ms are one, the stronger.
- **The buzz comes whatever the sound**: with "Sound" off the phone still buzzes.
- **"Vibration"** is a checked entry of the three-dots menu right under "Sound", **on by default**, saved (key `vibration`) and restored as Sound is. Off: nothing is asked of the phone at all.
- **No package.** On Android, since 2026-12-04, the game's own channel `com.jinisolutions.ruby/vibration` (MainActivity.kt), as amethyst does: the view's haptic feedback with `FLAG_IGNORE_GLOBAL_SETTING`; the tick is `CLOCK_TICK`, the light one `KEYBOARD_TAP`, the strong one `LONG_PRESS` (short); the manifest asks for `VIBRATE`. Reason: the owner found no vibration on the phone (2026-12-04: "vibration doesn't work. Please see how we did in amethyst"); Flutter's `HapticFeedback`, used until then, obeys the phone's "touch feedback" setting, off on many phones. The game's "Vibration" switch is what decides now. On iOS: `HapticFeedback.selectionClick`, `lightImpact`, `heavyImpact` (`vibrate()` is the long alert buzz there).
- A buzz never holds the game up, and a buzzer that fails is nothing.
- **Its drawn icon says whether it is on**, as the Sound entry's does: `icon_vibration` (a phone with buzz lines) when on, `icon_vibration_off` (the phone struck through) when off; the tick says it too. Drawn and cut on 2026-12-04 (`input/new20`, sheet `ui_icons_3`, docs/Art.md 12.39); TODO 222: "a `UiArt.vibrationOff` name and the menu swapping it in when the switch is off, as the Sound entry does". Material's `vibration` and `mobile_off` icons stand in when the art is not loaded.

## Why
Owner, 2026-12-03 (evening list): the game should be felt as well as heard; a wrong square felt harder than a right one, and never a long buzz. Flutter's own calls give the three levels without a new package and its licence; their Android effects were chosen by what each constant is on Android 10 and later.

## Acceptance Criteria
- [x] The buzz of each effect; none for the effects that answer no touch of their own (`test/services/haptics_test.dart`)
- [x] On the case screen: a person chosen ticks, a wrong square is strong, a right one light, a lift ticks
- [x] With the sound off the buzz comes; with the vibration off nothing
- [x] "Vibration" in the menu right under "Sound", ticked at first, saved and restored
- [x] The platform calls: selection click, light impact, and Android's heavy click or iOS's heavy impact
- [ ] Felt on the owner's Pixel: the three levels told apart, the wrong one short (ManualTestPlan)
- [x] A drawn menu icon, `icon_vibration` when on and `icon_vibration_off` when off (2026-12-04)

## Implementation
`Buzz`, `Buzzer`, `PlatformBuzzer`, `Haptics` in `lib/services/haptics.dart`; `Sfx.buzz` and the call in `Sounds.play` (`lib/services/sounds.dart`); `Progress.vibration`; the entry in `lib/screens/app_menu.dart` (`Wording.vibrationLabel`, eight languages); `UiArt.vibration`, `UiArt.vibrationOff`.

## Related Tests
`test/services/haptics_test.dart`.

## Related Requirements
- [APP-UX-011](APP-UX-011.md) — Sound Effects, Dropped In
