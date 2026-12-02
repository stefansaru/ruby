import 'package:flutter/material.dart';

import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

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
