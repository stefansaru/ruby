import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../services/progress.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/term_picture.dart';
import '../widgets/ui_art.dart';

/// The three-dots menu, the same on the case list and in a case: the
/// story, heads or letters, the numbers round the grid, the language, the
/// glossary, the licences.
class AppMenu extends StatelessWidget {
  const AppMenu({
    this.modes = Mode.values,
    this.story,
    this.enabled = true,
    super.key,
  });

  /// The stories that can be chosen here; the others are greyed. All of
  /// them on the case list.
  /// Inside a case only the ones that case can be told in (2026-12-01:
  /// the menu offered Christmas over an everyday case, and only its tick
  /// moved): detective and cat for an everyday case, none for a Christmas
  /// case or a lesson.
  final List<Mode> modes;

  /// The story on screen, when it is not simply the chosen one: it gets
  /// the tick, and the glossary is told in it.
  final Mode? story;

  final bool enabled;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[
      Progress.mode,
      Progress.heads,
      Progress.gridNumbers,
      Progress.sound,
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
            case 'licenses':
              showLicensePage(
                context: context,
                applicationName: words.appTitle,
              );
            case 'heads':
              Progress.setHeads(value: true);
              Sounds.play(Sfx.toggleOn);
            case 'letters':
              Progress.setHeads(value: false);
              Sounds.play(Sfx.toggleOff);
            default:
              final chosen = Mode.values.byName(choice);
              Progress.setMode(chosen);
              Sounds.play(effectOfMode(chosen));
          }
        },
        itemBuilder: (context) => <PopupMenuEntry<String>>[
          // A story that cannot be chosen here is shown greyed, not
          // hidden (owner, 2026-12-01).
          for (final m in Mode.values)
            CheckedPopupMenuItem<String>(
              value: m.name,
              checked: mode == m,
              enabled: modes.contains(m),
              child: Text(words.modeLabel(m)),
            ),
          const PopupMenuDivider(),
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
          const PopupMenuDivider(),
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
        ],
      );
    },
  );
}

/// The list of languages: flag and name, the one in use ticked. Only the
/// languages that are complete are offered (APP-L10N-002). Choosing one
/// switches the whole game at once.
Future<void> showLanguages(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) {
    final rows = <Widget>[
      for (final language in availableLanguages)
        ListTile(
          key: ValueKey<String>('language-${language.code}'),
          leading: Text(
            language.flag,
            style: const TextStyle(fontSize: 26, height: 1.1),
          ),
          // Each language under its own name: someone looking for theirs
          // reads it, whatever the game speaks at that moment.
          title: Text(language.ownName),
          trailing: language == Progress.language.value
              ? const UiIcon(UiArt.markMet, fallback: Icons.check, size: 24)
              : null,
          onTap: () {
            Progress.setLanguage(language);
            Sounds.play(Sfx.languageSwitch);
            Navigator.of(context).pop();
          },
        ),
    ];
    final title = Text(words.languageLabel);
    // On a card of the art when there is one (APP-UX-012), else the
    // Material dialog of before.
    if (!hasPanel(UiArt.panelCard)) {
      return SimpleDialog(
        key: const ValueKey<String>('languages'),
        title: title,
        children: rows,
      );
    }
    final theme = Theme.of(context);
    return Dialog(
      key: const ValueKey<String>('languages'),
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      child: NineSlice(
        UiArt.panelCard,
        extra: const EdgeInsets.fromLTRB(4, 12, 4, 6),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: DefaultTextStyle(
                  style: theme.textTheme.headlineSmall!.copyWith(
                    color: ModeLook.of(context).ink,
                  ),
                  child: title,
                ),
              ),
              ...rows,
            ],
          ),
        ),
      ),
    );
  },
);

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
