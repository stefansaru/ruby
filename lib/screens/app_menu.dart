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
import 'licences_screen.dart';

/// The three-dots menu, the same on the main page, a list and in a case:
/// heads or letters, the numbers round the grid, the sound, the vibration,
/// the language, the glossary, the licences, About. No mode: the mode is
/// chosen by the doors of the main page only (owner, 2026-12-02;
/// APP-UX-017). No rules: they stand on the doors since 2026-12-08
/// (owner; APP-UX-028).
class AppMenu extends StatelessWidget {
  const AppMenu({this.story, this.enabled = true, this.leaveFirst, super.key});

  /// The story on screen, when it is not simply the one of the door in
  /// use: the glossary is told in it.
  final Mode? story;

  final bool enabled;

  /// A case on screen: "Book code" leaves it for the Book door's page, and
  /// asks this first (true: leave). Null elsewhere: the page comes on top.
  final Future<bool> Function()? leaveFirst;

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
      return PopupMenuButton<String>(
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
              final ask = leaveFirst;
              if (ask == null) {
                BookScreen.open(context, focus: true);
              } else {
                ask().then((bool leave) {
                  if (leave && context.mounted) {
                    BookScreen.open(context, focus: true, replace: true);
                  }
                });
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
            value: 'heads',
            checked: heads,
            child: _Choice(
              const UiIcon(
                UiArt.heads,
                fallback: Icons.face,
                size: size,
                fallbackSize: 22,
              ),
              words.headsLabel,
            ),
          ),
          CheckedPopupMenuItem<String>(
            value: 'letters',
            checked: !heads,
            child: _Choice(
              UiIcon(
                UiArt.letters,
                fallback: null,
                size: size,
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
            value: 'numbers',
            checked: Progress.gridNumbers.value,
            child: _Choice(
              const UiIcon(
                UiArt.gridNumbers,
                fallback: Icons.tag,
                size: size,
                fallbackSize: 22,
              ),
              words.gridNumbersLabel,
            ),
          ),
          // The sound effects (owner, 2026-12-01). The drawn icon says
          // whether it is on; the tick says it too.
          CheckedPopupMenuItem<String>(
            value: 'sound',
            checked: Progress.sound.value,
            child: _Choice(
              UiIcon(
                Progress.sound.value ? UiArt.soundOn : UiArt.soundOff,
                fallback: Icons.volume_up,
                size: size,
                fallbackSize: 22,
              ),
              words.soundLabel,
            ),
          ),
          // The phone's buzz on taps and placements, next to the sound
          // (owner, 2026-12-03; APP-UX-018). The drawn icon says whether it
          // is on, as the sound's does (2026-12-04).
          CheckedPopupMenuItem<String>(
            value: 'vibration',
            checked: Progress.vibration.value,
            child: _Choice(
              UiIcon(
                Progress.vibration.value ? UiArt.vibration : UiArt.vibrationOff,
                fallback: Progress.vibration.value
                    ? Icons.vibration
                    : Icons.mobile_off,
                size: size,
                fallbackSize: 22,
              ),
              words.vibrationLabel,
            ),
          ),
          const PopupMenuDivider(),
          // A case of a printed book by its code (APP-UX-035).
          PopupMenuItem<String>(
            value: 'book',
            child: _Choice(
              const _Drawing('objects/bookshelf', size: size),
              words.bookCodeMenu,
            ),
          ),
          // The flag of the language in use stands beside the word, so
          // that someone who cannot read the word still finds the entry;
          // with the art, after the drawn globe.
          PopupMenuItem<String>(
            value: 'language',
            child: _Choice(
              UiIcon(
                UiArt.language,
                fallback: null,
                size: size,
                fallbackWidget: _flag(),
              ),
              words.languageLabel,
              after: hasUi(UiArt.language) ? _flag() : null,
            ),
          ),
          // No rules here since 2026-12-08: they stand on the doors of the
          // main page (owner; APP-UX-017, APP-UX-028).
          PopupMenuItem<String>(
            value: 'glossary',
            child: hasUi(UiArt.glossary)
                ? _Choice(
                    const UiIcon(UiArt.glossary, fallback: null, size: size),
                    words.glossaryLabel,
                  )
                : Text(words.glossaryLabel),
          ),
          PopupMenuItem<String>(
            value: 'licenses',
            child: hasUi(UiArt.licences)
                ? _Choice(
                    const UiIcon(UiArt.licences, fallback: null, size: size),
                    words.licensesLabel,
                  )
                : Text(words.licensesLabel),
          ),
          // Last (owner, 2026-12-05: "an about button inside the settings
          // three dots menu"; APP-UX-023).
          PopupMenuItem<String>(
            value: 'about',
            child: _Choice(
              const UiIcon(
                UiArt.about,
                fallback: Icons.info_outline,
                size: size,
                fallbackSize: 22,
              ),
              words.aboutLabel,
            ),
          ),
        ],
      );
    },
  );
}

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

/// A drawing of the game's art as a menu entry's picture: the Book code's
/// bookshelf until the owner's own icon exists (APP-UX-035). Nothing is
/// drawn while the art is not loaded.
class _Drawing extends StatelessWidget {
  const _Drawing(this.name, {required this.size});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = Art.loaded.value?.drawing(name);
    return SizedBox.square(
      dimension: size,
      child: image == null
          ? null
          : RawImage(image: image, filterQuality: UiArt.iconFilter),
    );
  }
}
