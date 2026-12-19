# Screens: landscape, tablets, TV and other sizes

**Status: investigated 2026-11-25. The layout already adapts; a remote or keyboard cannot
play yet; nothing TV-specific is built.**

The owner asked how the game can be played in landscape, on a tablet or on Google TV, and
whether it ports to other screen sizes. This file records what was checked, what works
today, what does not, and what each target needs.

## How it was checked

- The case screen and the case list were rendered at the sizes below with the real fonts
  and looked at (`output/shots/`, not committed).
- `test/screens/edges_test.dart` already lays out a tutorial, a two-grid and a 9 by 9 case
  at 780x360, 700x760, 320x568 and 1024x768 and fails on any overflow or any square that
  cannot be tapped; `test/explore/fuzz_test.dart` taps at random at four sizes.
- The Android manifest, the iOS plist and the source were read for orientation locks,
  launcher entries and focus or key handling.
- **Run on a TV** (owner's BRAVIA 2015, Android 7.0, 1920x1080, 32-bit; release build
  installed and started over the network, keys sent as a remote would). See "On the
  BRAVIA" below.
- **Not done:** nothing was run on a tablet. A Chromecast HD (a Google TV, Android 14) is
  also on the network and was not touched.

## What works today

| Target | Size checked | State |
|---|---|---|
| Phone, portrait | 360x780, 320x568 | The designed layout: grid above (at most 58% of the height), cards below. |
| Phone, landscape | 780x360 | Works. The bar on the left (since 2026-12-07, below), the grid beside it, the cards on the right (`LayoutBuilder`, wider than tall). The grid shrinks to the height; nothing is clipped (fixed in the audit). Only about three cards fit beside it. |
| Tablet, landscape | 1280x800 | Works. Two grids sit side by side with room; a single grid leaves empty space below the cards. |
| Tablet, portrait | 800x1280 | Works. The grid is large; text stays phone-sized. |
| TV picture | 960x540 (a 1080p TV) | The layout fits and reads like the phone in landscape. **Cannot be operated**, see below. |
| Rotation | | Not locked on Android; iOS allows portrait and both landscapes (all four on iPad). The board survives rotation because it lives in the session, not the layout. |

Why it adapts without special code: the grid is drawn from its own size
(`GridGeometry`), the screen picks side-by-side or stacked from the space it is given, and
no size is fixed in pixels.

## In landscape the bar stands on the left (2026-12-07; APP-UX-033)

Owner, 2026-12-07: "when the app is switched to landscape, we should leave the top menu
on the left side (in the same position relative to the screen), just rotate the buttons
90 degrees, and remove the place-specific artwork at the top. This would help save
vertical space in landscape mode." Ruled the same day: always on the left, back arrow at
the top; the buttons upright, top to bottom in the portrait order; on every screen with
the bar; no art band above it.

- **The bar**: the same wood (`panel_bar` in the mode's colours, a tall nine-slice),
  56 pixels wide plus the phone's left inset, from the top of the screen to its bottom;
  its buttons clear of the status bar, the navigation bar and a notch. On a case and a
  lesson: back, start again, X, undo, hint, menu at equal distances, the zoom button
  coming into their middle (APP-UX-031); a tap between them shows the case's line, beside
  the bar. On the other screens: the back arrow at the top, the title, the menu at the
  bottom. On a phone too low for all of them they share the height and overlap a little
  (`barSpread`), never leaving the bar.
- **No art band**: no mode top and no place strip in landscape. *Why:* the owner's words;
  the band and the bar took 88 to 120 of a phone's 360 to 411 pixels.
- **Titles: written sideways along the bar, reading bottom to top, when they fit whole;
  otherwise none** (the owner left it to the agent; chosen by looking at
  `output/landscape/`, 2026-12-07). Every title of the pictures fits at 780x360 in
  English (UK) and German ("Ruby Detective Sudoku", "Katzen", "Glossar"), centred in the
  room between the buttons; a licence page with a long package name may show none. A case
  and a lesson have no title on the bar, as in portrait.
- **The tabs of a list** go across the top of the page beside the bar, on a strip of the
  same wood, under the phone's bar. *Why:* a row of words cannot stand upright in 56
  pixels.
- **The main page's doors stand one under the other and the page scrolls**, as upright,
  no wider than 600 pixels, in the middle (owner, 2026-12-08: the rules on the doors and
  "the whole page should be swipeable up and down"; APP-UX-017). *Why:* a door is as tall
  as its rules need, so it no longer has to share the low page with the others. (From
  2026-12-07 to 2026-12-08 side by side, `HomeScreen.row`: three doors one under the other
  in the page's height were 63 pixels tall at 780x360.)
- **The page keeps its state** when the phone turns (`BarScaffold` moves the page, it does
  not build it anew).
- **Portrait is unchanged.**

Where: `lib/widgets/side_bar.dart` (`BarScaffold`, `SideBar`, `SideTitle`), `PixelAppBar.side`
(`lib/widgets/ui_art.dart`), `CaseBar.side` and `BarButtons.axis`
(`lib/screens/case_bar.dart`). Tests: `test/screens/landscape_bar_test.dart`. Pictures:
`output/landscape/<language>_<size>/` (RUBY_SHOTS), on no phone.

## On the BRAVIA (2026-11-25)

- **It installs and runs** on a nine-year-old 32-bit Android 7 TV. The case list and a
  case draw correctly at 1080p; text is readable up close, small from a sofa.
- **The remote works for ordinary controls.** Down, down, OK opened a case from the list;
  on the case screen the D-pad reached the hint button and OK showed the hint, twice,
  down to "Adam was on C2" (the hint wording and the lettered columns of that day;
  both are gone, `docs/History.md`).
- **No square can be reached**, as predicted: the grid takes no focus. A case cannot be
  played with the remote.
- **There is no visible focus.** Nothing on screen shows which control the remote is on,
  so even the reachable controls are operated blind.
- **It is not on the TV's home screen**: it was started by command. Without the TV
  launcher entry a user cannot open it.
- The bottom row of the grid sits a few pixels from the screen edge; a TV that crops its
  picture would cut it.

So TV is feasible. What it needs is exactly the list below: a grid cursor, a visible
focus, the launcher entry and banner, larger type and safe margins.

## What does not work

1. **Nothing but a finger can play.** The grid is one painted surface that only hears
   taps. It has no focus, no cursor and no keys. A TV remote, a keyboard or a game pad
   can reach the buttons and the cards (they are ordinary controls) but never a square.
   This blocks Google TV outright and makes Chromebooks, desktop and web awkward.
2. **Google TV would not even list it.** The manifest has no TV launcher entry
   (`LEANBACK_LAUNCHER`), no TV banner image, and does not say a touchscreen is optional,
   so the Play Store hides it from TVs and it would not appear on the TV home screen.
3. **Text is sized for a hand, not a sofa.** On a tablet the statements are small beside a
   large grid; on a TV at three metres they are too small. Nothing scales type or spacing
   with the screen.
4. **Space is wasted on wide screens.** The case list is one full-width column of rows.
   With one grid in landscape the cards column is narrow and tall while half the screen is
   empty under it.
5. **No TV-safe margins.** Some TVs cut off the picture's edge (overscan); content should
   stay about 5% in from each side.
6. **Hover and right-click mean nothing** on desktop and web. Minor.

## What each target needs

### Landscape phones and tablets (small work, no new input)

- A type and spacing scale chosen from the shorter side of the screen (phone, tablet,
  TV), applied through the theme. *Why the shorter side:* it is what distinguishes a
  tablet from a phone on its side. **Built 2026-12-09** for the type (owner, R04 b;
  APP-ACC-002): `TypeScale` over every screen, 1 on a phone, 1.2 at 800, 1.4 from a
  shorter side of 1000 (`lib/theme/scale.dart`); not yet the spacing, nor the grid's
  own tags and numbers.
- Case list: two or three columns of cards on wide screens. **Built 2026-12-09** (owner,
  R23 a; APP-UX-017): tiles in two columns from 700 wide, three from 1100.
- Case screen, wide: let the cards use two columns when there is room; keep the grid at
  the height of the screen. Ruled 2026-12-09 (R04 b: upright from about 900 wide the grid
  the whole width and the cards in two columns; `twoCardColumns`); not built yet.
- A manual pass on a real tablet (ManualTestPlan), including split-screen and a foldable's
  inner display. Since Android 16, large screens ignore orientation locks, so supporting
  both is required there, not optional; the app already does.

### Keyboard, remote and game pad (the real work; unlocks TV, Chromebook, desktop, web)

- **A cursor on the grid.** The grid takes focus; arrow keys or the D-pad move a
  highlighted square; OK/Enter does what a tap does (`CaseSession.tap`, already in the
  engine, so no game logic moves). The cursor is view state, like the hint text.
- **Keys for the rest:** next and previous person, hint, restart, one more statement,
  close the message, back. On a remote: D-pad, OK, Back, and Play/Pause for the hint.
- **Focus order and a visible focus ring** on every control; the first focus on opening a
  case is the grid.
- **Tests:** drive a whole case with key events only, in the widget tests; add a planted
  bug for "a key does something a tap would not".
- The rule "the engine decides, the view draws" already holds, so this is a second way of
  sending the same taps, not a second game.

### Google TV (after the cursor exists)

- Manifest: the `LEANBACK_LAUNCHER` category, `android.software.leanback` and
  `android.hardware.touchscreen` both declared not required, a 320x180 banner image.
- A TV layout: landscape only, larger type, 5% safe margins, statements beside the grid,
  nothing that needs scrolling by touch.
- Play Console: opt in to the TV form factor; TV apps are reviewed against Google's TV
  quality list (full D-pad navigation, no touch-only features, banner, readable text).
- Saved progress (`shared_preferences`) works on TV as on phones. The purchase, when it is
  built, must work with a remote.
- Check that the oldest TV to support runs the app at all: old Android TVs are 32-bit and
  on old Android versions.
- **Is a logic puzzle with a page of text right for a TV?** It is a second-screen,
  shared-sofa use: one person with the remote, others reading. Worth a trial on the
  owner's TV before any polish. **(owner)**

### Other sizes

| Target | Needs |
|---|---|
| Foldables | Nothing beyond the tablet work; test the fold and the half-open posture. |
| Chromebooks | The keyboard work; they also run the Android build as is, with a mouse standing in for a finger. |
| iPad | The tablet work. The project has an iOS target; nothing has been built or run on iOS yet. |
| Web | The project has a web target; never built. Needs the keyboard work and a check of load size (the packs are source). |
| Windows, macOS, Linux | Not set up (`flutter create --platforms`); would need the keyboard work and a window-size minimum. |
| Watches, cars | Not suitable: the grid needs room and attention. |

## Recommended order

1. Type scale and the wide case list (helps every tablet and landscape phone).
2. The grid cursor and keys, with tests.
3. A trial on the owner's TV with a debug build; decide whether TV is a target.
4. Only then the TV manifest, banner and layout.

See TODO items 72 to 76.

## Enlarging the grid: pinch to zoom and pan (2026-12-01)

**What.** On the case screen the area that holds the grid (or both grids) can be enlarged
with two fingers, from its normal size up to four times, and moved with one finger while
it is enlarged. It is never smaller than its normal size. While it is enlarged a button
stands in the case's bar, before the lamp (tooltip "Show the whole grid"); a tap on it
glides back to the normal size.

**Why.** Owner, 2026-12-01: "implement the pinch to zoom and pan around, just in case on
smaller phones it can't be seen right". A 12 by 12 grid on a phone 320 wide has squares
of about 24 points; heads, objects and the names of the areas get tiny.

**How it behaves, and why each way** (all decided 2026-12-01):

- **At the normal size nothing changed.** The layout is the one from before, and a drag
  on the grid moves nothing. Reason: most cases on most phones need no zoom, and they
  must not pay for it.
- **Taps are untouched.** A tap places or lifts on the square seen under the finger, at
  any size and place, with no wait. A drag or a pinch never places or lifts anybody.
  Reason: placing people is the main move of the game.
- **No double tap.** A double-tap recogniser makes every single tap wait about 300 ms to
  see whether a second follows. Reason: the rule above; the button is the way back
  instead.
- **The button** is the way out for someone who does not know the gesture. It is in the
  case's bar, where it covers no square (2026-12-01, night). Until then it lay in the
  top left corner of the grid, over part of the first square once the margin became
  narrow (APP-UX-010). `ZoomView` still draws that corner button itself when its
  owner gives it no `onZoomed` (`lib/widgets/zoom_view.dart`); the case screen does.
- **Cut at the edges.** The enlarged grid is clipped to the room the grids have at the
  normal size, so it never covers the app bar or the cards, and it cannot be moved so far
  that an edge of the grid comes inside that room.
- **Two grids are one surface.** Both, with their names above them, are enlarged and
  moved together. Reason: one thing to learn, and a person can be carried in the eye
  from one grid to the other.
- **Back to the whole grid by itself** when the case is solved (the whole answer is
  seen), when another case opens, and when the phone is turned (what was in view is not
  a place in the new layout).
- **Locked in a walkthrough.** While a lesson's walkthrough is on screen the grid stays
  at its normal size: the steps light squares by measuring where they are. After the
  last step, or the X, a lesson can be enlarged like any case.
- **Nothing follows the zoom.** Choosing a card or asking for a hint does not move the
  grid. Reason: kept simple until a phone shows it is needed.
- **No words on screen about it.** No instruction is shown. Whether a one-time tip is
  needed is the owner's to judge on a phone.

**Where.** `lib/widgets/zoom_view.dart` (`ZoomView`, on Flutter's `InteractiveViewer`);
`lib/screens/case_screen.dart` wraps the row of grids in it, turns it off while a step is
on screen, shows the button in its bar while the grids are enlarged and calls `reset()`
when the case is solved. The tooltip is
`Wording.zoomResetButton`. Tests: `test/screens/zoom_test.dart`. Manual checks: MT-21.

**Not known yet (zoom).** It has been run by the tests only, on no phone: how the pinch feels,
whether four times is the right limit, and whether the button is found. A mouse wheel
over the grid also enlarges it (Chromebook, desktop); keys and a TV remote do not.

## The look: the game's own pixel art round the board (2026-12-01, night)

Every screen is drawn with the pixel art of `assets/art/ui/` (APP-UX-012; which file
where: docs/Art.md 12.10, "In the game"): paper behind it, a wooden bar at the top with
drawn icons, drawn tabs, cards and notes as nine-slice panels, pixel buttons, a framed
solved card with a stamp and a star burst. The Material widgets stay underneath (an
`AppBar`, a `TabBar`, `IconButton`s, a `PopupMenuButton`), so sizes, focus, tooltips and
semantics are Material's, and each drawing falls back to the Material look when its file
is missing.

- **Scale.** Panels and paper at a third of their pixels (one image pixel to one device
  pixel on a 3x phone), sampled by nearest pixel; icons at 20 to 32 points, smoothed when
  shrunk, as nearest pixel dropped lines of their outlines. Reason: chosen by looking at
  pictures of a 360 and a 320 point wide phone.
- **Touch.** Every icon button is at least 48 by 48; the "+" and the two close buttons,
  which were compact (40), are not any more.
- **Room.** While a case is solved its card may take 42% of the height instead of 30%:
  the framed card with its stamp and two buttons did not fit in French. (Since the evening of
  2026-12-01 it has one button, across the card.)
- **Light only.** There is no dark theme, and the paper stays in the phone's dark mode.
  Reason: no dark art exists, and the game never had a dark theme.

**Not known yet.** Seen in rendered pictures only (`output/shots/ui_art/`), on no phone:
the status bar over the wood, the feel of the pressed button, the burst's speed. Manual
checks: MT-27.

## The checklist and the drawings of the grid (2026-12-01, late)

- **Ticks among the placed.** A statement about everybody else ("She was the only person
  who was beside a chair.", "alone", "one other man", counts) is ticked as soon as it holds
  for the people on the grid, and the tick turns into a cross if someone placed later
  breaks it (GEN-036). Owner, on input/problem22.jpeg: "Tick this kind of checks
  considering only the characters placed on the grid. A tick can turn into a cross later".
  A relation ("in a row below Cora") stays an empty ring until the person it names is
  placed; a general statement until somebody it speaks of is; a cross is final while the
  people placed stay. The silent piece's line ("Exactly one person is in its area.") does the same.
- **Two drawings of a kind.** Objects drawn alike (same kind, a long one lying the same
  way) alternate between their two drawings within a room, and two that touch never share
  one (APP-UX-013). One-square objects use `objects/<name>_2.png` once it is cut; the
  glossary shows the first drawing. Owner: "two objects of the same kind side by side ...
  drawn in different variants so they read as two things". Manual check: MT-29.

## Pieces, crosses and the solved card (2026-12-01, evening)

Owner's reports `input/problem24`..`31`. The outlines of a placed piece, the badge of a
wrong one and the thin crosses of the player below were replaced on 2026-12-03: see "The
board round" further down.

- **Faces whole** (APP-UX-014): in the heads view a person, a cat, the cast and a thing to
  find are their own drawing, no disc and no ring. Placed, a thin green or red edge hugs
  the shape, white outside it; the silent piece keeps a gold edge (inside the green or
  red once placed); a head several people share has an edge of the person's colour.
  Owner: "Outline hugging the face". A thing to find has no white and no gold since
  2026-12-02 (problem 35, the necklace's "background looks nasty"): only the green or red.
- **No tick on a right piece; a cross on a wrong one** (APP-GAM-015). Owner: "We should
  not show the green ticks on the characters placed". The cross stays so that "wrong" is
  not told by red alone (APP-ACC-001; TODO 167).
- **Letters**: black discs on the cards, green or red once placed; the disc in the middle
  of its square and the ink of the letter in the middle of the disc (`lib/widgets/ink.dart`).
- **Crosses in the board's black** (`boardInk`, `lib/theme/palette.dart`), one colour with
  the walls and the area tabs, so that a theme for a mode (TODO 163) changes them
  together. Owner: "in the same colour as the border in case we change border colours".
- **The player's own crosses** (APP-GAM-017): since 2026-12-04 in **X mode**, turned on
  and off by the X button left of the undo arrow (owner: "an "X" mode that can be toggled
  on or off from the top menu, to the left of the Undo"). On, a tap on an empty square
  crosses it and a second takes the cross away, and a drag crosses every empty square it
  passes, or, when the first square had a cross, takes away every cross it passes; each
  cross changed makes the button wobble (owner: "when drawing exes, the active button
  wobbles so that it can be seen"; not with reduced motion); it stays on until turned
  off, and goes by itself when the case is solved. Off, a tap places. A placement on a
  cross takes the square; Start again clears them; a stroke or a tap is one step for
  Undo. From 2026-12-01 to 2026-12-04 a long press put the cross (docs/History.md).
- **A long press opens the object's card** (APP-UX-004, owner 2026-12-04: "when
  longpressing on any cell of the grid we should describe what the object in that cell
  is, if there is an object, if not then nothing should happen"): any object, one a person
  can be on or one that blocks; nothing on a square with no object.
- **Numbers at an even distance** (APP-UX-010): the ink of each number is as far from the
  grid's border under the grid and on its left, the only sides with numbers since 2026-12-13.
- **The solved card has one button across it**: "Next case", or "Generate another" for a
  case made on request; "Back to the list" went, the bar's back arrow does it.

Seen in pictures (`output/shots/view_round/`), on no phone. Manual checks: MT-31, MT-32.

## The play round on the emulator (2026-12-02)

Owner's rulings on `output/explore_emulator_2026-12-01/report.md`.

- **Tabs under the people** (APP-UX-008; the people went under the tabs on 2026-12-03,
  see "The board round"): the tabs with the area names are drawn over the doors and windows (since the night of 2026-12-10; the other way round from 2026-12-02 until then, APP-UX-008); every tab is 35% opaque (over an object only until the owner
  asked for all, 2026-12-02, problem 35), its white name edged all round; a name is never smaller
  than the grid's numbers, and is cut with an ellipsis only past its stretch of wall.
  Reason: the tabs hid a door, a vase and a head, and were too small to read on 10x10.
- **Row numbers once between two grids** (APP-UX-010): two grids of one shape stand edge
  to edge and the left one draws the row numbers on the joint. Reason: "1 1" (L10_01).
- **Doors and windows stay off the margin** (APP-UX-010): one on the outer wall is set in
  by half a wall and clipped at its edge. Reason: a window covered the row number 4.
- **An object is drawn on its own squares only**: a long or cornered object is clipped to
  its squares, so the empty quarter of a corner object can hold something else. Reason:
  a towel drawn over a corner bench (S15). No object of the game is meant to overhang
  its squares (2026-12-02); the diving board's plate is inside its own.
- **One line for a wrong square** (APP-GAM-015): "Wrong square: " and the hint's first
  reason.
- **A random case is ready at once** (APP-GAM-018): made ahead in the background.
- **A placed piece pulses** (APP-GAM-015, owner, 2026-12-03): twice on its square, then
  the list scrolls to the next person's card; once on a wrong square, and nothing
  scrolls. With reduced motion no pulse, and the list jumps to the next card. While a
  lesson's walkthrough leads the list is left to the step.
- **A lesson's step is a strip under the top bar** (APP-GAM-008, owner, 2026-12-03): the
  map and the cards scroll as one page under it, each step bringing what it lights into
  view; Previous, Next ("Your move", off, while it waits) and an X; once closed,
  "Resume tutorial" or "Start tutorial" the width of the screen at the bottom.
- **The list counts the same pieces in every story**: those who make a statement,
  never the find ("4 people", "4 cats", "4 characters" for one case). Reason: the list said
  "4 people" where the cats' said "3 cats", and counted a wallet as a person.
- **English (US) on an American phone is intended**: a fresh install takes the phone's
  language (`Language.forLocale`, `lib/main.dart`; owner, 2026-12-01), and "en-US" maps to
  English (US), with its flag and "Licenses". The emulator was set to en-US.

Seen in pictures (`output/shots/play_round/`, `test/screens/play_round_shots_test.dart`),
on no phone.

## The board round (2026-12-03, afternoon)

Owner's rulings on `input/problem46`..`51` and the tutorial audit's A3
(`output/round_1203/decisions.md`). Pictures: `output/shots/grid_1203/`
(`test/widgets/grid_shots_test.dart`), on no phone.

- **The order of the board** (APP-UX-008): floor tiles; a thin dark grey line between the
  squares (`gridLineColor`), seen on snow and ice too; the thick walls; the objects, over
  the lines and the walls; what a hint lights; crosses, people, finds and a hint's marks;
  the magnifying glass; the tabs with the area names; the doors and windows. Owner
  (problem 51): "floor tiles; a thin dark grey grid line over the tiles; the thick walls;
  objects (reeds etc.); then heads and X's". The tabs over the pieces, the find and the
  lit outlines: audit A3 (the find over "Hall" at the end of lesson 1).
- **No outlines on a placed piece** (APP-GAM-015, APP-UX-014): a head or a find is its
  drawing alone, right or wrong; a wrong one has a small red X in the bottom-right corner
  of its square. A letter keeps its disc, one neutral colour whether right or wrong ("Neutral disc + corner
  X"), with no white outline, and the same corner X when wrong. Every head
  is 90% of its square, on an object too. No ring round the selected piece. Owner
  (problem 47): "No outlines at all"; "90% of the square".
- **The glass on the solved board** (APP-GAM-016): the magnifying glass lies over the
  find, its lens ringing it and its handle away from the nearest edge or corner
  (`glassWay`), the whole glass inside the board (`glassCentre`). Owner (problem 46):
  "Lens over the find, handle inward". On a small grid the handle may lie over a
  neighbour's head (lesson 1: over Anna); the tabs stay over the glass.
- **The player's crosses are the game's** (APP-GAM-017): the same stroke, colour and size.
  Owner (problem 50): "The X's placed by long press look like the game's other X's".

## The look of each mode (2026-12-02; APP-UX-015)

The screens wear the look of the mode in use (docs/features/Modes.md, "The look of
each mode"): the paper, the ink of text, the accent of the number discs, and a few
still ornaments. Where they go, and why there:

- **The top bar**: a band of the same wood, 32 pixels, above the title and under the
  phone's own bar, only when the mode has a bar ornament drawn (Christmas: snow along
  its top, fairy lights repeated whole below it, a holly sprig at the left end; the cats:
  the peeking cat in the middle, when drawn). Reason: the bar is full of buttons and its
  top is under the clock; a band of its own covers neither (agent, 2026-12-02).
- **The top corners of the hint note** (and of the notices on the same panel) **and
  of the solved card**: a piece 30 pixels tall on each corner, rising 14 pixels above
  the card into room left for it, so that the part on the card stays in its border and
  never covers the first line or the close button.
- Never over the grid, a statement or a button; no touch, no screen-reader label, no
  movement (owner, 2026-12-01, Q5 and Q7). Pictures: `output/shots/themes/`.

## The play screen round (2026-12-02, owner's list)

- **Undo** (APP-GAM-005): an arrow in the case bar takes back the last action: a
  placement, a lift, a cross, a whole stroke of crosses, Start again. The history is the
  engine's (`CaseSession.undo`, `canUndo`); the arrow is faint and dead when there is
  nothing to take back, on a solved board and while a lesson's walkthrough leads.
  Owner: "should have an undo button for this kind of situation, or when adding
  different characters and you want to undo".
- **The case bar** (APP-UX-012): since 2026-12-04 no title, and back, start again, X,
  undo, hint, menu at equal distances (owner: "we should remove the title from the top
  menu, because it is already too crowded. the buttons should be distributed evenly at
  even distances"). The case's number and level ("Case 12 · Easy"; its title until
  2026-12-05, owner: "please remove the level titles", APP-UX-025), and under them
  "App code 482-913" on a case of a printed book, show under the bar
  for three seconds when the bar's top is tapped (the place art when drawn, the mode's top until then; owner: "Tap the place
  art"); not as a case opens (owner, 2026-12-04: "Only on tap"; APP-UX-022).
  From 2026-12-02 to 2026-12-04: `[back][start again]` title `[undo][hint][menu]` (owner:
  "reset button should be near the back button"). Start again clears at once, with no
  question (owner, 2026-12-02: "No question, Undo is enough").
- **Press and drag for crosses** (APP-GAM-017): above; since 2026-12-04 a drag in X mode.
- **Every tab see-through** (APP-UX-008): above.
- **No card cut under the solved card**: once the case is solved and its card has taken
  its room, a statement card cut by the top of the list is scrolled down whole into view
  (`_snapList`). Reason: in cat mode "She was in the Hall" sat half hidden under the
  solved card and looked covered by it (`output/shots/themes/cat_411_4_solved.png`).
  Only on solving: a list scrolled by the player is left where the player put it.
- **A thing without a halo** (APP-UX-014): above.

Seen in pictures (`output/shots/play_screen/`), on no phone. Manual check: MT-38.

## The main page and its three doors (2026-12-02; APP-UX-017)

Owner, 2026-12-02: "we should have the Detective / Cat / Christmas selection from the
main menu page. We should therefore not allow the user to change the mode"; "3 big
doors". The game opens on a main page instead of the case list:

- **The bar**: the game's name ("Ruby Detective Sudoku") and the menu, in the Detective
  look. The menu has no mode entry anywhere since that day (docs/features/Modes.md).
- **Three doors**, one under the other: Detective, Cats, Christmas. A door is a
  small screen of its mode: the card's dark edge round it, the bar's wood on top with the
  mode's ornaments on their band (snow and lights at Christmas, the peeking cat for the
  cats) and the mode's name in cream, then the mode's paper with the mode's board scene (APP-UX-017, 2026-12-14; a drawn door from 2026-12-12)
  (owner, 2026-12-12; five heads of its cast until then) and, under a thin line of the mode's ink, one rule of the mode, a 40-pixel head beside
  it (owner, 2026-12-10: "only one bullet, for perspective only"; every rule from
  2026-12-08, "the panels should contain the rules inline below the characters";
  APP-UX-017, APP-UX-028). The whole door, its rule too, is one button (a screen reader
  hears the mode's name, then the rule); pressed, it sinks two pixels, as
  the drawn button's face does. Reason for no drawing of its own: none is needed to ship;
  a drawn door can replace the kit later (TODO).
- **The page scrolls up and down** (owner, 2026-12-08: "the whole page should be
  swipeable up and down to see all the modes"): each door as tall as what it holds
  (329 pixels for Detective, 397 for Cats and 453 for Christmas at 412 by 915 in English,
  the rule lines set tight since the owner's "TIGHTER" of the same day, APP-UX-028), 28 pixels apart and 28 from the top and the foot of the page
  (`HomeScreen.doorGap`). On its side or on a tablet the doors are stacked the same way,
  no wider than 600 pixels, in the middle (`HomeScreen.doorWidth`); the bar stays on the
  left (APP-UX-033).
- **Each door's list** (`ModeListScreen`) is the case list of before for one mode: its
  name on the bar, the back arrow to the main page, the Tutorial tab and the levels,
  the random-case button under every level's tab (not the Tutorial tab, owner,
  2026-12-03), all in the mode's look.
- **The doors land and open** (owner, 2026-12-04, night; APP-UX-020): when the page first
  shows, each slides in from the left or the right (sides random, seeded once per launch),
  180 ms apart, 600 ms each with a small settle, all in by 960 ms, a soft `door_land` pop
  each; a tap finishes it and still opens the door it touched, which is touched where it
  lands from the first frame. A door opens into its list: the list grows out of the door's
  rectangle to the screen in 320 ms and shrinks back into it on Back (`DoorRoute`). The
  list's rows slide in from the right, 40 ms apart, all in by 400 ms, when it opens and
  on each change of tab (`SlideInRows`). With reduced motion all of it is simply there.
- **No hat in Detective** (owner, 2026-12-04, night: "Everywhere in Detective";
  APP-UX-015): the Detective door's bar has no band; a thin brass rule runs along the
  foot of its title instead.
- **A list opens on Easy, then on the tab last shown** in that mode (owner, 2026-12-03:
  "When entering a mode the easy tab should be selected by default. Currently it is
  Tutorial"; ruling "Easy, then remember"; APP-UX-017): saved per mode
  (`Progress.lastTab`, key `tab.<mode>`), Tutorial too when it was the last. Since
  2026-12-19 a player new to a mode starts on its Tutorial tab (owner, on the testers'
  report: "Tutorial first for new players"; APP-UX-086); from 2026-12-03 to then never
  Tutorial by default. Until 2026-12-03 a list opened on Tutorial, or on Very easy once
  every lesson was ticked.
- **Each door wears its mode's colours** (APP-UX-015; "C Deep mode colour" since
  2026-12-04): an oxblood, caramel-brown or pine title band (carmine, caramel or pine from
  2026-12-03); the detective's hat and glass (half as tall again as the band, owner,
  2026-12-04, problem 64) are gone since that night (above), and the cats' cat peeks over
  the roof's ridge ("the cat is still not on the roof"). Five heads per door since
  2026-12-04 (APP-UX-017).

Seen in pictures (`output/shots/doors/`, `test/screens/doors_test.dart` with
RUBY_SHOTS) at 360x780 and 411x914; the doors with their rules, scrolled to the top, the
middle and the foot, at 412x915 and 914x411 in English, German, Polish and Portuguese
(`output/home_rules/`, `test/screens/home_rules_test.dart`, 2026-12-08); on no phone.

## The book icon on a case of a printed book (2026-12-09; APP-UX-036)

When the case being played is one of a printed book (its text is a book case,
docs/features/BookCodes.md), a small book icon stands at the right end of the case bar's
drawn top, the band with the place's strip or the mode's top, over no button; in landscape
at the top of the side bar, the buttons centred in the room under it (APP-UX-033). It shows
whether the case was opened from a level list, from the Book door or by code (the screen
finds the book by the text, `BookCases.ofText`), and never on a case of no book or a
lesson. Owner, 2026-12-09 (TODO 285): "a book icon should appear at the top, in the area
with the rectangle containing the per-location design". A tap opens a small card on the
drawn paper, since 2026-12-13 two tables (owner: "present the information in tabular
form"): **Book** with an X at its right (Title, Volume, Edition, Case, App code) and
**App** (Mode, Difficulty, Case), then "Find out more on our website." and the underlined
address jini.solutions/ruby, which opens the site (url_launcher, as the About card's
link); no Page row, as the app records no page (docs/features/BookCodes.md). PROPOSED
English copy; the other languages agent drafts. The icon is one closed book drawn in the
bar icons' style (`ui/icon_book`, the agent's until the owner's art) on no disc (owner,
2026-12-13: "no circle around it"); the menu's bookshelf on a cream disc until then. While the bar has
no band (the art not loaded) the icon stands at the right end of the buttons' row, the
buttons sharing out the rest. `lib/screens/book_mark.dart`, `CaseBar.bookMark`;
`test/screens/book_mark_test.dart` lays it out with the art at 360x780, 412x915 and
915x412 and fails when it covers a button or leaves the bar; pictures with RUBY_SHOTS in
`output/shots/book_mark/`. Seen on no phone.

## A case's name, and "Book code" during a case (2026-12-11; APP-UX-039)

**No case title anywhere.** Owner, 2026-12-11, the phone review of the Detective redraw:
"In the Detective case 'The lost pocket watch in the cafe' please remove these titles, and
just use the Case number and the difficulty level and the App Code" (settled as everywhere
a case is named). A case is **"Case 26 · Easy"**, its number in its level's list and the
level, found by its id in every door's packs (`casePlace`), however it was opened; a book
case adds **"App code 482-913"**. Before that day a book case of a list showed its title
under the bar (its id, `book-detective-10-48`, names no level, and the bar fell back to
the title), and one opened by its code "Volume 1 · Case 48". Where it shows: under the
bar (two lines on a book case); a list's row keeps its number and line and adds the app
code under them on a book case; the Book door's card has the name in bold, the book's line
and the app code; the solved card names nothing. A lesson keeps its title (APP-UX-025). The
generator still writes a title into each case; nothing shows it (TODO: retire it, which
remakes every pack).

**"Book code" in a case's menu opens the book icon's card** (owner, 2026-12-11: "the same
window as when you click the book icon. In that window we should show the App code too.
We should have a button 'Play a grid from a book' which would ask you if you want to quit
the current game. If so, then navigate to the page where you input the book code"). The
card, from the menu or the icon alike: since 2026-12-13 the tables Book and App, the line,
the address (until then "Volume 1 · Edition 1 · Case 48"; "Case 26 · Easy"; "App code
482-913"; the sentence; the address); the button **"Play a grid from a book"**.
On a case of no book: the case's name as the title, "This case is not in a printed book.",
no code, no address, the same button. The button asks "Quit the current case?" (No / Yes;
not on a solved case); Yes goes to the Book door's page with the box ready, in the case's
place. From 2026-12-09 to 2026-12-11 the menu went to the page at once, asking "Leave this
case? The people you placed will be lost." only with someone placed. Elsewhere "Book code"
opens the page as before. `lib/screens/book_mark.dart`, `_bookCard` in the case screen;
`test/screens/case_names_test.dart`, `test/screens/book_screen_test.dart`. Seen on no
phone.

## Filters, "Hide grids" and the Recent door (2026-12-12; APP-UX-040 to APP-UX-042)

Owner, 2026-12-12 night, TODO "Filters and Recent". Each mode's list has a drawn funnel left
of the menu (`ui/icon_filter`, drawn by the agent in the icons' style until the owner's own),
a dot on it while a filter is on. It opens a sheet on the cards' paper: "Hide grids" (on by
default), Location and Size chips of the level on show (several at once), Clear. The level
tabs stay; the filter, one per mode and kept on the device, applies in every level tab, the
rows keeping their numbers; a level left empty says "No case matches this filter." with
Clear. "Hide grids" off: each row shows its board, 80 px, solved once solved (`CasePicture`,
also the Book page's map). The Book page has the same icon and sheet with Book, Edition,
Difficulty and Location; with a filter on and nothing typed it lists the printed cases it
lets through as its cards. The main page's first door is "Recent": the last 200 cases played
(opened, since 2026-12-13; before, a piece placed) in any mode, lessons left out, newest first, each with its name, mode and
place and its find once solved, opening the case in its mode. Two places of one name (the
detectives' and the cats' farm) are one chip. Seen on the emulator in English, Romanian and
Polish, upright and on its side (`output/scratch/more64/`); on no phone.
Since 2026-12-14 (owner): "Generate a random case" makes a case among the filter's places and
sizes of that level (GEN-105), and Recent's rows are cards as the Book page's, the board picture
always beside the name (112 px, from the picture cache), with the find once solved or the
hourglass of a case left half done; random cases are listed and open again from their kept
text (pictures `output/scratch/more90/`).
`lib/screens/filter_sheet.dart`, `lib/screens/recent_screen.dart`,
`lib/services/list_filter.dart`, `lib/services/recent.dart`;
`test/screens/filters_recent_test.dart`.
