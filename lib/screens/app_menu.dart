import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../services/progress.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/term_picture.dart';
import '../widgets/ui_art.dart';
import 'about_card.dart';
import 'book_screen.dart';
import 'feedback_screen.dart';
import 'licences_screen.dart';

/// The three-dots menu, the same on the main page, a list and in a case:
/// heads or letters, the numbers round the grid, the sound, the vibration,
/// the language, the glossary, the licences, About. No mode: the mode is
/// chosen by the doors of the main page only (owner, 2026-12-02;
/// APP-UX-017). No rules: they stand on the doors since 2026-12-08
/// (owner; APP-UX-028).
class AppMenu extends StatelessWidget {
  const AppMenu({this.story, this.enabled = true, this.onBookCode, super.key});

  /// The story on screen, when it is not simply the one of the door in
  /// use: the glossary is told in it.
  final Mode? story;

  final bool enabled;

  /// A case on screen: "Book code" opens the card of the book icon, with
  /// the case's app code and "Play a grid from a book" (owner, 2026-12-11;
  /// APP-UX-039). Null elsewhere: the Book door's page comes on top. From
  /// 2026-12-09 until then it left the case for the page, asking first.
  final VoidCallback? onBookCode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[
      Progress.mode,
      Progress.heads,
      Progress.gridNumbers,
      Progress.sound,
      Progress.vibration,
      Progress.language,
      Art.loaded,
    ]),
    builder: (context, _) {
      final mode = story ?? Progress.mode.value;
      final heads = Progress.heads.value;
      // On paper with a dark edge when the art is there (APP-UX-012).
      final drawn = hasPanel(UiArt.panelCard);
      const size = 28.0;
      // Denser rows on a phone on its side (owner, 2026-12-09, R22 a): at
      // 882x344 Language, Glossary, Licences and About were below the
      // fold, a sliver of Language showing, with nothing to say the
      // menu scrolls. 34 pixels a row and a smaller icon: every row in
      // sight at 915x412, and still more than the 32 pixels a finger
      // needs on a row that spans the menu's width.
      final dense = denseMenu(MediaQuery.sizeOf(context));
      final row = dense ? 22.0 : size;
      // 30 since 2026-12-19, when Rating and feedback and Share the game
      // came (APP-UX-083, APP-UX-084): twelve rows of 34 ran past a
      // 412-high screen; at 30 About still ends inside it.
      final rowHeight = dense ? 30.0 : kMinInteractiveDimension;
      final button = PopupMenuButton<String>(
        menuPadding: dense ? const EdgeInsets.symmetric(vertical: 2) : null,
        tooltip: words.menuLabel,
        enabled: enabled,
        icon: UiIcon(UiArt.menu, fallback: Icons.adaptive.more, size: size),
        color: drawn ? UiArt.card : null,
        shape: drawn
            ? RoundedRectangleBorder(
                side: BorderSide(color: ModeLook.of(context).ink, width: 2),
                borderRadius: const BorderRadius.all(Radius.circular(3)),
              )
            : null,
        onOpened: () => Sounds.play(Sfx.menuOpen),
        onCanceled: () => Sounds.play(Sfx.menuClose),
        onSelected: (choice) {
          switch (choice) {
            // The Book door's page, the box ready (APP-UX-035).
            case 'book':
              final card = onBookCode;
              if (card == null) {
                BookScreen.open(context, focus: true);
              } else {
                card();
              }
            case 'glossary':
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => GlossaryScreen(
                    mode: mode,
                    numbers: Progress.gridNumbers.value,
                  ),
                ),
              );
            case 'language':
              showLanguages(context);
            case 'numbers':
              final on = !Progress.gridNumbers.value;
              Progress.setGridNumbers(value: on);
              Sounds.play(on ? Sfx.toggleOn : Sfx.toggleOff);
            case 'sound':
              // Heard when it comes on; going off it is already silent.
              final on = !Progress.sound.value;
              if (!on) Sounds.play(Sfx.toggleOff);
              Progress.setSound(value: on);
              if (on) Sounds.play(Sfx.toggleOn);
            case 'vibration':
              // Felt when it comes on (the toggle's own tick); going off,
              // nothing more buzzes.
              Progress.setVibration(value: !Progress.vibration.value);
              Sounds.play(
                Progress.vibration.value ? Sfx.toggleOn : Sfx.toggleOff,
              );
            // The page of ratings and feedback, and the share sheet (owner,
            // 2026-12-19, on the testers' report; APP-UX-083, APP-UX-084).
            case 'feedback':
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FeedbackScreen()),
              );
            case 'share':
              shareTheGame();
            case 'licenses':
              // The game's own page, with a search (owner, 2026-12-05;
              // APP-UX-024): Flutter's page headed the list with the
              // game's name and "Powered by Flutter".
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const LicencesScreen()),
              );
            case 'about':
              showAbout(context);
            case 'heads':
              Progress.setHeads(value: true);
              Sounds.play(Sfx.toggleOn);
            case 'letters':
              Progress.setHeads(value: false);
              Sounds.play(Sfx.toggleOff);
          }
        },
        itemBuilder: (context) => <PopupMenuEntry<String>>[
          CheckedPopupMenuItem<String>(
            height: rowHeight,
            value: 'heads',
            checked: heads,
            child: _Choice(
              UiIcon(
                UiArt.heads,
                fallback: Icons.face,
                size: row,
                fallbackSize: 22,
              ),
              words.headsLabel,
            ),
          ),
          CheckedPopupMenuItem<String>(
            height: rowHeight,
            value: 'letters',
            checked: !heads,
            child: _Choice(
              UiIcon(
                UiArt.letters,
                fallback: null,
                size: row,
                fallbackWidget: CircleAvatar(
                  radius: 11,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Text(
                    'A',
                    style: TextStyle(
                      fontFamily: gridFace,
                      fontSize: 12,
                      height: 1,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              words.lettersLabel,
            ),
          ),
          // The numbers of the columns and rows round the grid (owner,
          // 2026-12-01).
          CheckedPopupMenuItem<String>(
            height: rowHeight,
            value: 'numbers',
            checked: Progress.gridNumbers.value,
            child: _Choice(
              UiIcon(
                UiArt.gridNumbers,
                fallback: Icons.tag,
                size: row,
                fallbackSize: 22,
              ),
              words.gridNumbersLabel,
            ),
          ),
          // The sound effects (owner, 2026-12-01). The drawn icon says
          // whether it is on; the tick says it too.
          CheckedPopupMenuItem<String>(
            height: rowHeight,
            value: 'sound',
            checked: Progress.sound.value,
            child: _Choice(
              UiIcon(
                Progress.sound.value ? UiArt.soundOn : UiArt.soundOff,
                fallback: Icons.volume_up,
                size: row,
                fallbackSize: 22,
              ),
              words.soundLabel,
            ),
          ),
          // The phone's buzz on taps and placements, next to the sound
          // (owner, 2026-12-03; APP-UX-018). The drawn icon says whether it
          // is on, as the sound's does (2026-12-04).
          CheckedPopupMenuItem<String>(
            height: rowHeight,
            value: 'vibration',
            checked: Progress.vibration.value,
            child: _Choice(
              UiIcon(
                Progress.vibration.value ? UiArt.vibration : UiArt.vibrationOff,
                fallback: Progress.vibration.value
                    ? Icons.vibration
                    : Icons.mobile_off,
                size: row,
                fallbackSize: 22,
              ),
              words.vibrationLabel,
            ),
          ),
          PopupMenuDivider(height: dense ? 6 : 16),
          // A case of a printed book by its code (APP-UX-035).
          PopupMenuItem<String>(
            value: 'book',
            height: rowHeight,
            child: _Choice(
              UiIcon(UiArt.book, fallback: Icons.menu_book, size: row),
              words.bookCodeMenu,
            ),
          ),
          // The flag of the language in use stands beside the word, so
          // that someone who cannot read the word still finds the entry;
          // with the art, after the drawn globe.
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'language',
            child: _Choice(
              UiIcon(
                UiArt.language,
                fallback: null,
                size: row,
                fallbackWidget: _flag(),
              ),
              words.languageLabel,
              after: hasUi(UiArt.language) ? _flag() : null,
            ),
          ),
          // No rules here since 2026-12-08: they stand on the doors of the
          // main page (owner; APP-UX-017, APP-UX-028).
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'glossary',
            child: hasUi(UiArt.glossary)
                ? _Choice(
                    UiIcon(UiArt.glossary, fallback: null, size: row),
                    words.glossaryLabel,
                  )
                : Text(words.glossaryLabel),
          ),
          // Under the glossary, above the licences (owner, 2026-12-19;
          // APP-UX-083, APP-UX-084): Material's icons until drawn ones
          // exist.
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'feedback',
            child: _Choice(
              Icon(Icons.star_outline, size: dense ? 22 : 24),
              words.feedbackLabel,
            ),
          ),
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'share',
            child: _Choice(
              Icon(Icons.share_outlined, size: dense ? 22 : 24),
              words.shareLabel,
            ),
          ),
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'licenses',
            child: hasUi(UiArt.licences)
                ? _Choice(
                    UiIcon(UiArt.licences, fallback: null, size: row),
                    words.licensesLabel,
                  )
                : Text(words.licensesLabel),
          ),
          // Last (owner, 2026-12-05: "an about button inside the settings
          // three dots menu"; APP-UX-023).
          PopupMenuItem<String>(
            height: rowHeight,
            value: 'about',
            child: _Choice(
              UiIcon(
                UiArt.about,
                fallback: Icons.info_outline,
                size: row,
                fallbackSize: 22,
              ),
              words.aboutLabel,
            ),
          ),
        ],
      );
      // The rows with a tick are Material's list rows: dense on its side,
      // no taller than the others. Set on the Theme, which the menu's route
      // carries (2026-12-09: a ListTileTheme round the button never reached
      // the menu, the ticked rows stayed 48 pixels, and with the Book code
      // row the menu ran 28 pixels past a 412-high screen).
      if (!dense) return button;
      final theme = Theme.of(context);
      return Theme(
        data: theme.copyWith(
          listTileTheme: theme.listTileTheme.copyWith(
            dense: true,
            minVerticalPadding: 0,
            minTileHeight: rowHeight,
            visualDensity: const VisualDensity(vertical: -4),
          ),
        ),
        child: button,
      );
    },
  );
}

/// Whether the menu on a screen of [size] has its dense rows (R22 a): a
/// phone on its side, less than 500 pixels high.
bool denseMenu(Size size) => size.height < 500;

/// The list of languages: flag and name, the one in use ticked. Only the
/// languages that are complete are offered (APP-L10N-002). Choosing one
/// switches the whole game at once.
///
/// In the player's order (owner, 2026-12-07, problem 115: "sort the
/// languages alphabetically ... and make them sortable (like in amethyst)"):
/// alphabetical by English name at first, then as the player drags them.
/// The handle at the end of a row drags it at once; a long press anywhere
/// on the row drags it too; a tap picks the language and closes the list.
/// The order is saved on every drop ([Progress.setLanguageOrder]).
Future<void> showLanguages(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) => const _Languages(),
);

class _Languages extends StatefulWidget {
  const _Languages();

  @override
  State<_Languages> createState() => _LanguagesState();
}

class _LanguagesState extends State<_Languages> {
  late final List<Language> _order = List<Language>.of(
    Progress.orderedLanguages,
  );

  /// The row of the language in use.
  final GlobalKey _inUse = GlobalKey(debugLabel: 'language-in-use');

  @override
  void initState() {
    super.initState();
    // The list opens scrolled to the language in use, in the middle of
    // the card where it can be (owner, 2026-12-09, R22 a): at 915x412 the
    // list showed 5 of its 10 rows and the language in use was below
    // them, with nothing to say the list scrolls.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = _inUse.currentContext;
      if (!mounted || row == null) return;
      Scrollable.ensureVisible(row, alignment: 0.5);
    });
  }

  // ReorderableListView.onReorderItem gives the index after the dragged row
  // is taken out, so no "newIndex -= 1".
  void _drop(int from, int to) {
    setState(() => _order.insert(to, _order.removeAt(from)));
    Progress.setLanguageOrder(_order);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final drawn = hasPanel(UiArt.panelCard);
    final ink = drawn ? ModeLook.of(context).ink : theme.colorScheme.onSurface;
    final list = ReorderableListView(
      key: const ValueKey<String>('language-list'),
      // As tall as its rows, inside the card's own scroll: every row is
      // built, as in the Column of before, even on a short screen where the
      // last ones wait below the fold. Ten rows of 56 fit a phone's dialog.
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      onReorderItem: _drop,
      // The row being dragged lifts off the paper, on paper of its own.
      proxyDecorator: (Widget child, int index, Animation<double> lift) =>
          Material(
            color: drawn ? UiArt.card : theme.colorScheme.surface,
            elevation: 4,
            child: child,
          ),
      children: <Widget>[
        for (var i = 0; i < _order.length; i++)
          ReorderableDelayedDragStartListener(
            key: ValueKey<String>('language-${_order[i].code}'),
            index: i,
            child: ListTile(
              key: _order[i] == Progress.language.value ? _inUse : null,
              // Tight at the sides so the longest name ("Português
              // (Portugal)") keeps to one line on a narrow phone beside the
              // tick and the handle.
              contentPadding: const EdgeInsets.only(left: 12),
              horizontalTitleGap: 10,
              leading: Text(
                _order[i].flag,
                style: const TextStyle(fontSize: 26, height: 1.1),
              ),
              // Each language under its own name: someone looking for
              // theirs reads it, whatever the game speaks at that moment.
              title: Text(_order[i].ownName),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (_order[i] == Progress.language.value)
                    const UiIcon(UiArt.markMet, fallback: Icons.check, size: 24)
                  else
                    const SizedBox(width: 24),
                  // The handle: a 48 by 48 target. No
                  // tooltip until the owner gives its words; the list's
                  // own "move up / down" actions are Flutter's, in the
                  // language in use.
                  ReorderableDragStartListener(
                    key: ValueKey<String>('language-handle-${_order[i].code}'),
                    index: i,
                    child: _Handle(ink),
                  ),
                ],
              ),
              onTap: () {
                Progress.setLanguage(_order[i]);
                Sounds.play(Sfx.languageSwitch);
                Navigator.of(context).pop();
              },
            ),
          ),
      ],
    );
    final body = SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: DefaultTextStyle(
              style: theme.textTheme.headlineSmall!.copyWith(color: ink),
              child: Text(words.languageLabel),
            ),
          ),
          list,
        ],
      ),
    );
    // On a card of the art when there is one (APP-UX-012), else a plain
    // Material dialog.
    if (!drawn) {
      return Dialog(
        key: const ValueKey<String>('languages'),
        child: Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 8),
          child: body,
        ),
      );
    }
    return Dialog(
      key: const ValueKey<String>('languages'),
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      child: NineSlice(
        UiArt.panelCard,
        extra: const EdgeInsets.fromLTRB(4, 12, 4, 6),
        child: body,
      ),
    );
  }
}

/// The drag handle of a row of the list of languages: three square bars in
/// the ink of the mode, on a 48 by 48 target. The kit has no drawn handle,
/// and Material's rounded icon would be the one soft shape on the pixel
/// card (2026-12-07, problem 115).
class _Handle extends StatelessWidget {
  const _Handle(this.ink);

  final Color ink;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 48,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (var i = 0; i < 3; i++)
            Container(
              width: 18,
              height: 3,
              margin: EdgeInsets.only(top: i == 0 ? 0 : 3),
              color: ink,
            ),
        ],
      ),
    ),
  );
}

/// The flag of the language in use, as the menu shows it.
Widget _flag() => Text(
  Progress.language.value.flag,
  style: const TextStyle(fontSize: 18, height: 1.1),
);

class _Choice extends StatelessWidget {
  const _Choice(this.picture, this.label, {this.after});

  final Widget picture;
  final String label;

  /// Shown after the label (the flag beside "Language").
  final Widget? after;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      picture,
      const SizedBox(width: 10),
      // A long word in a narrow menu wraps; it never runs out of the row.
      Flexible(child: Text(label)),
      if (after != null) ...<Widget>[const SizedBox(width: 8), after!],
    ],
  );
}
