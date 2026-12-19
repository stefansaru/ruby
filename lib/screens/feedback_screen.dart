/// The page of ratings and feedback, and the sharing of the game, opened
/// from the three-dots menu (owner, 2026-12-19, on the testers' report;
/// APP-UX-083, APP-UX-084; docs/features/Feedback.md).
///
/// The owner's words: "should open a new window, which should have the
/// email address hello@jini.solutions, and similar guidance as in
/// amethyst, but put it simply e.g. "Did you find a problem? Do you have
/// a suggestion or feedback for us? Please send us an email at
/// hello@jini.solutions" followed by checkboxes to include in email app
/// version, phone model, language used, that would appear pre-filled in
/// the email." On the game's paper and bar, as the licences page: the
/// words, the address (which can be copied, for a phone with no email
/// app), three ticks, on at first, "Write an email" and "Rate the game".
library;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../engine/wording.dart' show words;
import '../services/progress.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';
import 'about_card.dart' show openLink, readVersion;

/// The studio's address for feedback. An address, not a word: the same in
/// every language.
const String feedbackAddress = 'hello@jini.solutions';

/// The game's id on the Play Store (android/app/build.gradle.kts).
const String storeId = 'com.jinisolutions.ruby';

/// The game's page on the Play Store: the Store app's own link first, the
/// web page when the phone has no Store app.
final Uri storeApp = Uri.parse('market://details?id=$storeId');
final Uri storeWeb = Uri.parse(
  'https://play.google.com/store/apps/details?id=$storeId',
);

/// The phone's maker, model and system ("Google Pixel 8 (Android 15, SDK
/// 35)"), as `device_info_plus` reads them. Tests put their own in its
/// place.
Future<String> Function() readPhoneModel = () async {
  final info = DeviceInfoPlugin();
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      final a = await info.androidInfo;
      return '${a.manufacturer} ${a.model} '
          '(Android ${a.version.release}, SDK ${a.version.sdkInt})';
    case TargetPlatform.iOS:
      final i = await info.iosInfo;
      return '${i.utsname.machine} (${i.systemName} ${i.systemVersion})';
    default:
      return defaultTargetPlatform.name;
  }
};

/// Opens the phone's share sheet with the text given. Tests put their own in its
/// place.
Future<void> Function(String text) shareText = (String text) async {
  await SharePlus.instance.share(ShareParams(text: text));
};

/// "Share the game" (owner, 2026-12-19; APP-UX-084): the share sheet with
/// the one sentence and the store's web link under it.
Future<void> shareTheGame() async {
  try {
    await shareText('${words.shareMessage}\n$storeWeb');
  } on Object catch (e) {
    debugPrint('no share sheet: $e');
  }
}

/// The email the page opens: to [feedbackAddress], with its subject, and
/// in its body, under room for the player's own words, a line for each
/// detail given; a detail left null (its tick off, or not read) has no
/// line. Encoded with `%20` for a space, which every email app reads
/// (the `+` of a query is shown as a plus by some).
Uri feedbackMail({String? version, String? phone, String? language}) {
  final details = <String>[
    if (version != null) '${words.feedbackAppVersion}: $version',
    if (phone != null) '${words.feedbackPhoneModel}: $phone',
    if (language != null) '${words.feedbackLanguage}: $language',
  ];
  final body = details.isEmpty ? '' : '\n\n\n---\n${details.join('\n')}';
  return Uri.parse(
    'mailto:$feedbackAddress'
    '?subject=${Uri.encodeComponent(words.feedbackSubject)}'
    '&body=${Uri.encodeComponent(body)}',
  );
}

/// Opens the game's page in the Play Store, or on the web without it.
Future<void> openStorePage() async {
  try {
    if (await openLink(storeApp)) return;
  } on Object catch (e) {
    debugPrint('no store app: $e');
  }
  try {
    await openLink(storeWeb);
  } on Object catch (e) {
    debugPrint('no browser: $e');
  }
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => FeedbackScreenState();
}

class FeedbackScreenState extends State<FeedbackScreen> {
  bool version = true;
  bool phone = true;
  bool language = true;

  /// Null until read; empty when it could not be.
  String? versionText;
  String? phoneText;

  @override
  void initState() {
    super.initState();
    readVersion()
        .then(((String, String) v) {
          if (mounted) setState(() => versionText = '${v.$1} (${v.$2})');
        })
        .catchError((Object _) {
          if (mounted) setState(() => versionText = '');
        });
    readPhoneModel()
        .then((String p) {
          if (mounted) setState(() => phoneText = p);
        })
        .catchError((Object _) {
          if (mounted) setState(() => phoneText = '');
        });
  }

  /// The language the game speaks: its own name and its code, "Română
  /// (ro)", so that the studio can read it whatever it is.
  static String get languageText {
    final l = Progress.language.value;
    return '${l.ownName} (${l.code})';
  }

  /// The email as the ticks say.
  Uri get mail {
    String? given(bool on, String? text) =>
        on && text != null && text.isNotEmpty ? text : null;
    return feedbackMail(
      version: given(version, versionText),
      phone: given(phone, phoneText),
      language: language ? languageText : null,
    );
  }

  void _note(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _write() async {
    Sounds.play(Sfx.tap);
    var opened = false;
    try {
      opened = await openLink(mail);
    } on Object catch (e) {
      debugPrint('no email app: $e');
    }
    if (!opened && mounted) _note(words.feedbackNoEmail);
  }

  Future<void> _copy() async {
    Sounds.play(Sfx.tap);
    await Clipboard.setData(const ClipboardData(text: feedbackAddress));
    if (mounted) _note(words.feedbackCopied);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Progress.language,
    builder: (context, _) {
      final theme = Theme.of(context);
      final look = ModeLook.of(context);
      final text = theme.textTheme.bodyLarge?.copyWith(color: look.ink);
      return PaperBackground(
        child: BarScaffold(
          bar: PixelAppBar(look: look, title: Text(words.feedbackLabel)),
          body: SingleChildScrollView(
            key: const ValueKey<String>('feedback-page'),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                NineSlice(
                  UiArt.panelCard,
                  extra: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                  fallback: (context, child) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: child,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(words.feedbackAsk, style: text),
                      const SizedBox(height: 8),
                      SelectableText(
                        feedbackAddress,
                        key: const ValueKey<String>('feedback-address'),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: look.ink,
                        ),
                      ),
                      Center(
                        child: TextButton.icon(
                          key: const ValueKey<String>('feedback-copy'),
                          onPressed: _copy,
                          icon: Icon(Icons.copy, color: look.ink, size: 20),
                          label: Text(words.feedbackCopy, style: text),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(words.feedbackInclude, style: text),
                _Tick(
                  key: const ValueKey<String>('feedback-version'),
                  label: words.feedbackAppVersion,
                  value: version,
                  onChanged: (bool v) => setState(() => version = v),
                ),
                _Tick(
                  key: const ValueKey<String>('feedback-phone'),
                  label: words.feedbackPhoneModel,
                  value: phone,
                  onChanged: (bool v) => setState(() => phone = v),
                ),
                _Tick(
                  key: const ValueKey<String>('feedback-language'),
                  label: words.feedbackLanguage,
                  value: language,
                  onChanged: (bool v) => setState(() => language = v),
                ),
                const SizedBox(height: 12),
                Center(
                  child: PixelButton(
                    key: const ValueKey<String>('feedback-write'),
                    onPressed: _write,
                    label: words.feedbackWrite,
                  ),
                ),
                const SizedBox(height: 28),
                Divider(height: 8, thickness: 2, color: look.ink),
                const SizedBox(height: 20),
                Center(
                  child: PixelButton(
                    key: const ValueKey<String>('feedback-rate'),
                    tonal: true,
                    onPressed: () {
                      Sounds.play(Sfx.tap);
                      openStorePage();
                    },
                    label: words.rateLabel,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// A tick and its word, the whole row tappable, as the licences page's.
class _Tick extends StatelessWidget {
  const _Tick({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = ModeLook.of(context).ink;
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        children: <Widget>[
          Checkbox(
            value: value,
            activeColor: ink,
            checkColor: UiArt.cream,
            side: BorderSide(color: ink, width: 2),
            onChanged: (bool? v) => onChanged(v ?? false),
          ),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: ink),
            ),
          ),
        ],
      ),
    );
  }
}
