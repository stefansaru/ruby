import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_localizations/flutter_localizations.dart';

import 'engine/wording.dart';
import 'screens/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/loading_cover.dart';
import 'screens/splash_screen.dart';
import 'services/progress.dart';
import 'services/ready_cases.dart';
import 'services/sounds.dart';
import 'services/store.dart';
import 'theme/scale.dart';
import 'widgets/art.dart';
import 'widgets/board_life.dart';
import 'widgets/ui_art.dart';

export 'screens/app_theme.dart' show themeFor;

/// A playable draft: pick a case, place everyone, find who found it.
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
  // The binding keeps the listener for the life of the app. The sound's
  // output runs while the game is on screen and stops when it is hidden
  // (docs/Sound.md section 7).
  AppLifecycleListener(
    onPause: ReadyCases.pause,
    onResume: ReadyCases.resume,
    onHide: Sounds.hide,
    onShow: Sounds.show,
  );
  // The title animation when its file is there, not with the phone's
  // reduced motion (APP-UX-021); without it the phone's launch screen,
  // paper and icon, stays until the art has loaded, so the page never
  // shows its bar before its wood.
  final still =
      PlatformDispatcher.instance.accessibilityFeatures.disableAnimations;
  // The board comes alive in the app (docs/ArtStyle.md 11); off in the
  // tests, which never run this.
  BoardLife.allowed.value = true;
  SplashScreen.showing.value = !still && await hasSplash();
  if (!SplashScreen.showing.value) holdFirstFrame(Art.loading);
  runApp(const DetectiveSudokuApp());
}

/// The most the first frame waits for the art (APP-UX-021).
const Duration firstFrameWait = Duration(seconds: 4);

/// Holds the app's first frame while [busy] is true, [most] at most: the
/// phone's launch screen stays meanwhile. [defer] and [allow] are the
/// binding's (a test counts them).
void holdFirstFrame(
  ValueListenable<bool> busy, {
  Duration most = firstFrameWait,
  void Function()? defer,
  void Function()? allow,
}) {
  if (!busy.value) return;
  (defer ?? WidgetsBinding.instance.deferFirstFrame)();
  var held = true;
  Timer? cap;
  void check() {
    if (!held || (busy.value && cap!.isActive)) return;
    held = false;
    cap?.cancel();
    (allow ?? WidgetsBinding.instance.allowFirstFrame)();
  }

  cap = Timer(most, check);
  busy.addListener(check);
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

/// The most [openStore] waits for the device's store before the game
/// starts with one in memory (2026-12-13, stage 5): the launch screen must
/// never stay for ever on a store that does not answer.
const Duration storeWait = Duration(seconds: 5);

/// The device's store, or one in memory when the device refuses or does
/// not answer within [most]: the game must start even if nothing can be
/// saved.
Future<KeyValueStore> openStore({
  Future<KeyValueStore> Function() open = PrefsStore.open,
  Duration most = storeWait,
}) async {
  try {
    return await open().timeout(most);
  } on Object catch (e) {
    debugPrint('progress will not be saved: $e');
    return MemoryStore();
  }
}

/// The locale Flutter's own words (the Back tooltip, a dialog's buttons)
/// are asked for in [language].
Locale localeOf(Language language) =>
    Locale(language.languageCode, language.countryCode);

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
      // The splash, when there is one, over every screen (APP-UX-021),
      // and under it "Loading…" while the drawings load on a first start
      // (owner, 2026-12-13 evening); the type of a tablet larger, by its
      // shorter side (owner, 2026-12-09, R04 b; APP-ACC-002).
      builder: (context, child) => TypeScale(
        child: SplashOverlay(child: LoadingCover(child: child!)),
      ),
    ),
  );
}
