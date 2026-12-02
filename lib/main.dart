import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_localizations/flutter_localizations.dart';

import 'engine/wording.dart';
import 'screens/home_screen.dart';
import 'services/progress.dart';
import 'services/ready_cases.dart';
import 'services/sounds.dart';
import 'services/store.dart';
import 'theme/faces.dart';
import 'theme/mode_look.dart';
import 'widgets/art.dart';
import 'widgets/ui_art.dart';

/// A playable draft: pick a case, place everyone, find the culprit.
/// No purchase yet (see TODO.md).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // A fresh install speaks the phone's language when the game has it, and
  // American English otherwise (owner, 2026-12-01).
  final phone = PlatformDispatcher.instance.locale;
  Progress.init(
    await openStore(),
    fallback: Progress.startLanguage(
      Language.forLocale(phone.languageCode, phone.countryCode),
    ),
  );
  // Not awaited: the first screen has no art, and a case drawn before the
  // art arrives shows placeholder shapes until it does.
  Art.load().ignore();
  // Which sound effects have a file: none plays until this has looked.
  Sounds.load().ignore();
  LicenseRegistry.addLicense(fontLicences);
  // The next case of each level is made ahead while the player plays,
  // and not while the app is in the background (owner, 2026-12-02;
  // APP-GAM-018).
  ReadyCases.start();
  // The binding keeps the listener for the life of the app.
  AppLifecycleListener(onPause: ReadyCases.pause, onResume: ReadyCases.resume);
  runApp(const DetectiveSudokuApp());
}

/// The fonts that ship with the game and the file of each one's licence.
/// All four are under the SIL Open Font License 1.1, which asks to be
/// shown with them (docs/Licences.md).
const List<(String, String)> fontLicenceFiles = <(String, String)>[
  ('VT323 (font)', 'assets/licenses/VT323-OFL.txt'),
  ('Jersey 15 (font)', 'assets/licenses/Jersey15-OFL.txt'),
  ('Tiny5 (font)', 'assets/licenses/Tiny5-OFL.txt'),
  ('Geist Pixel (font)', 'assets/licenses/GeistPixel-OFL.txt'),
];

/// The licences of the fonts, for Flutter's licence page: the menu entry
/// "Licences" shows them with every package the game is built on.
Stream<LicenseEntry> fontLicences() async* {
  for (final (name, file) in fontLicenceFiles) {
    yield LicenseEntryWithLineBreaks(<String>[
      name,
    ], await rootBundle.loadString(file));
  }
}

/// The device's store, or one in memory when the device refuses: the game
/// must start even if nothing can be saved.
Future<KeyValueStore> openStore({
  Future<KeyValueStore> Function() open = PrefsStore.open,
}) async {
  try {
    return await open();
  } on Object catch (e) {
    debugPrint('progress will not be saved: $e');
    return MemoryStore();
  }
}

/// The locale Flutter's own words (the Back tooltip, a dialog's buttons)
/// are asked for in [language].
Locale localeOf(Language language) =>
    Locale(language.languageCode, language.countryCode);

/// The look of the game. The fonts are fixed (owner, 2026-12-01;
/// APP-UX-009): text in VT323, and everything Material sets as a title, a
/// headline or a label (card titles, the bar, dialog titles, tabs,
/// buttons) in the bold face, Jersey 15, at normal weight ([boldOf]). No
/// style keeps a weight of its own: neither face has a second weight, and
/// a weight asked of them is smeared on by the engine.
///
/// The sizes come from the theme's typography: the text theme of a bare
/// `ThemeData` has none yet (Material fills them in under the app), and
/// scaling a size that is not there fails an assertion in a debug build
/// and does nothing in a release build (found by the test of 2026-12-01).
///
/// [look] is the look of the mode in use (APP-UX-015): the theme carries
/// it for every widget that draws the kit, and in Christmas and cat mode
/// its ink is the colour of text. The detective's look is the theme as it
/// was before the looks.
ThemeData themeFor([ModeLook look = ModeLook.detective]) {
  final theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B2335)),
    fontFamily: textFace,
    extensions: <ThemeExtension<dynamic>>[look],
  );
  final sizes = theme.typography.englishLike;
  TextTheme faces(TextTheme given) {
    final t = sizes
        .merge(given)
        .apply(fontSizeFactor: textFactor, fontFamily: textFace);
    // VT323 gives a space the full width of a letter; drawn a little
    // closer, a line holds more words and still reads as words.
    TextStyle? plain(TextStyle? s) => s?.copyWith(
      fontWeight: FontWeight.normal,
      wordSpacing: -(s.fontSize ?? 14) * textWordGap,
    );
    TextStyle? bold(TextStyle? s) => s == null ? null : boldOf(s);
    return TextTheme(
      displayLarge: bold(t.displayLarge),
      displayMedium: bold(t.displayMedium),
      displaySmall: bold(t.displaySmall),
      headlineLarge: bold(t.headlineLarge),
      headlineMedium: bold(t.headlineMedium),
      headlineSmall: bold(t.headlineSmall),
      titleLarge: bold(t.titleLarge),
      titleMedium: bold(t.titleMedium),
      titleSmall: bold(t.titleSmall),
      bodyLarge: plain(t.bodyLarge),
      bodyMedium: plain(t.bodyMedium),
      bodySmall: plain(t.bodySmall),
      labelLarge: bold(t.labelLarge),
      labelMedium: bold(t.labelMedium),
      labelSmall: bold(t.labelSmall),
    );
  }

  final faced = theme.copyWith(
    textTheme: faces(theme.textTheme),
    primaryTextTheme: faces(theme.primaryTextTheme),
    // The back arrow of every bar, the licence page's too, is the drawn
    // one when there is one (APP-UX-012); the button round it, with its
    // tooltip in the language in use, stays Flutter's.
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (_) =>
          UiIcon(UiArt.back, fallback: Icons.adaptive.arrow_back, size: 28),
    ),
  );
  // In Christmas and cat mode the mode's ink is the colour of the text.
  return look.plain ? faced : withLook(faced, look);
}

class DetectiveSudokuApp extends StatelessWidget {
  const DetectiveSudokuApp({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // The theme follows the mode, and the art once it has loaded: the
    // look of a mode knows which of its ornaments are drawn.
    listenable: Listenable.merge(<Listenable>[
      Progress.language,
      Progress.mode,
      Art.loaded,
    ]),
    builder: (context, _) => MaterialApp(
      onGenerateTitle: (_) => words.appTitle,
      // Material's own words follow the language chosen in the game, not
      // the phone's: no screen mixes two languages (APP-L10N-002).
      locale: localeOf(Progress.language.value),
      supportedLocales: <Locale>[for (final l in Language.values) localeOf(l)],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: themeFor(lookFor(Progress.mode.value, Art.loaded.value)),
      home: const HomeScreen(),
    ),
  );
}
