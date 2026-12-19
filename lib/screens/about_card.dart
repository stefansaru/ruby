/// The About card, opened from the three-dots menu (owner, 2026-12-05;
/// APP-UX-023).
///
/// The owner's words: "please add an about button inside the settings
/// three dots menu, provide a link to jini.solutions, and state Jini
/// Solutions is a small independent app studio in Bucharest, Romania."
/// Ruled "Card + link + version": a paper card in the game's style with
/// the game's name, its version and build as the app reports them, the
/// line on the studio and the studio's address, which opens in the
/// browser. Since 2026-12-19 (owner) also the line on the Sapphire sprite
/// pack and its itch.io link.
library;

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../engine/wording.dart' show words;
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

/// The studio's site. An address, not a word: it reads the same in every
/// language.
final Uri studioSite = Uri.parse('https://jini.solutions');

/// The Sapphire sprite pack on itch.io, where the game's sprites are sold
/// (owner, 2026-12-19). Its name, [spritePackName], is the link's text: a
/// name, not a word, the same in every language.
final Uri spritePack = Uri.parse(
  'https://everythinglowercase.itch.io/sapphire-sprite-pack',
);
const String spritePackName = 'Sapphire sprite pack';

/// The version and the build of the app ("1.0.0", "12"), as the phone's
/// package manager reports them (pubspec.yaml `version: 1.0.0+12`). Tests
/// put their own in its place.
Future<(String, String)> Function() readVersion = () async {
  final info = await PackageInfo.fromPlatform();
  return (info.version, info.buildNumber);
};

/// Opens `uri` in the browser, outside the game. Tests put their own in
/// its place.
Future<bool> Function(Uri uri) openLink = (Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// Shows the About card over the screen.
Future<void> showAbout(BuildContext context) =>
    showDialog<void>(context: context, builder: (context) => const AboutCard());

/// The card itself: on the drawn paper card when the art is there (as the
/// list of languages is, APP-UX-012), else a plain dialog.
class AboutCard extends StatefulWidget {
  const AboutCard({super.key});

  @override
  State<AboutCard> createState() => _AboutCardState();
}

class _AboutCardState extends State<AboutCard> {
  /// Null until the app has said it.
  (String, String)? version;

  @override
  void initState() {
    super.initState();
    readVersion().then((v) {
      if (mounted) setState(() => version = v);
    });
  }

  /// An underlined address that opens [uri] in the browser.
  Widget _link(ThemeData theme, String key, String text, Uri uri) => InkWell(
    key: ValueKey<String>(key),
    onTap: () {
      Sounds.play(Sfx.tap);
      openLink(uri);
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: theme.textTheme.titleLarge?.copyWith(
          color: const Color(0xFF1F5FA8),
          decoration: TextDecoration.underline,
          decorationColor: const Color(0xFF1F5FA8),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final v = version;
    final body = Column(
      key: const ValueKey<String>('about-card'),
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          words.aboutLabel,
          style: theme.textTheme.titleMedium?.copyWith(color: ink),
        ),
        const SizedBox(height: 6),
        Text(
          words.appTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(color: ink),
        ),
        const SizedBox(height: 4),
        // Its room is kept while the version is read, so the card does
        // not jump.
        Text(
          v == null ? '' : words.aboutVersion(v.$1, v.$2),
          key: const ValueKey<String>('about-version'),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(color: ink),
        ),
        const SizedBox(height: 14),
        Text(
          words.aboutStudio,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(color: ink),
        ),
        const SizedBox(height: 10),
        _link(theme, 'about-link', studioSite.host, studioSite),
        const SizedBox(height: 10),
        Text(
          words.aboutSprites,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(color: ink),
        ),
        const SizedBox(height: 4),
        _link(theme, 'about-sprites', spritePackName, spritePack),
        const SizedBox(height: 10),
        PixelButton(
          key: const ValueKey<String>('about-close'),
          onPressed: () => Navigator.of(context).pop(),
          label: words.closeButton,
        ),
      ],
    );
    if (!hasPanel(UiArt.panelCard)) {
      return Dialog(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: body,
        ),
      );
    }
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      child: NineSlice(
        UiArt.panelCard,
        extra: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: SingleChildScrollView(child: body),
      ),
    );
  }
}
