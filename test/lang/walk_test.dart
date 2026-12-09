// APP-L10N-002, checked by machine: no screen mixes two languages.
//
// The walk of test/support/walk.dart is taken
// - in the tests' marked language: every text on every screen must carry
//   the mark, so every text comes from the wording;
// - in every real language (and in the one RUBY_LANG names): nothing may
//   read exactly as it does in English, but for what the language lists
//   as the same on purpose (`Wording.sameAsEnglish`).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/doors.dart';
import '../support/languages.dart';
import '../support/marked_wording.dart';
import '../support/walk.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  testWidgets(
    'APP-L10N-002 every text of every screen comes from the wording: in the '
    'marked language all of them carry the mark',
    (tester) async {
      useTestWording(const MarkedWording());
      Progress.language.value = activeLanguage;
      final seen = await walkApp(tester);
      expect(seen.texts.length, greaterThan(25));
      expect(seen.all.length, greaterThan(150));
      final names = <String>{for (final l in Language.values) l.ownName};
      seen.texts.forEach((String where, Set<String> texts) {
        for (final text in texts) {
          if (text.trim().isEmpty || languageFree(text)) continue;
          if (seen.material.contains(text) || names.contains(text)) continue;
          expect(text, startsWith(mark), reason: 'on "$where"');
        }
      });
      // The walk did reach what it set out to see.
      for (final part in <String>[
        'menu',
        'languages',
        'glossary',
        'lesson, step 1',
        'lesson, hint',
        'lesson, solved',
        'case, misplaced',
        'case, hint of a wrong placement',
        'Christmas case, solved',
      ]) {
        expect(seen.texts[part], isNotEmpty, reason: part);
      }
    },
  );

  Seen? inEnglish;
  for (final language in languagesToTest()) {
    if (language == Language.enGb) continue;
    testWidgets(
      'APP-L10N-002 [${language.code}] the walk through the app shows no text '
      'that reads as in English',
      (tester) async {
        inEnglish ??= await walkApp(tester);
        await tester.pumpWidget(const SizedBox());
        Progress.init(MemoryStore());
        final w = speak(language);
        Progress.language.value = language;
        final seen = await walkApp(tester);
        // Another flavour of English is English: the walk only has to end.
        if (isEnglish(language)) return;
        final exempt = <String>{
          ...w.sameAsEnglish,
          ...seen.material,
          ...inEnglish!.material,
          for (final l in Language.values) l.ownName,
          for (final m in christmasCast) m.name,
          // The game's name is a name (a working one, TODO 49), on the bar
          // of the main page since 2026-12-02 (APP-UX-017).
          w.appTitle,
        };
        seen.texts.forEach((String where, Set<String> texts) {
          final english = inEnglish!.texts[where] ?? const <String>{};
          for (final text in texts) {
            if (text.trim().isEmpty || languageFree(text)) continue;
            if (exempt.contains(text)) continue;
            // A person's name alone on a card.
            if (RegExp(r'^\p{Lu}\p{Ll}+$', unicode: true).hasMatch(text)) {
              continue;
            }
            // A list row without its count (2026-12-09, R25: the count is
            // dropped when the line does not fit, as it never does in the
            // test's wide letters): a place's name the same as in English
            // ("Hotel") and its size.
            final place = text.replaceFirst(RegExp(r'\s+·\s+[\dx +]+$'), '');
            if (place != text &&
                (exempt.contains(place) ||
                    RegExp(
                      r'^\p{Lu}\p{Ll}+$',
                      unicode: true,
                    ).hasMatch(place))) {
              continue;
            }
            expect(
              english.contains(text),
              isFalse,
              reason: '${language.code}, on "$where": "$text" is English',
            );
          }
        });
      },
    );
  }

  testWidgets('the menu lists the languages on offer, each with its flag '
      'and its own name, and choosing one changes every text at once', (
    tester,
  ) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    expect(find.text('Tutorial'), findsOneWidget);
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    for (final l in Language.values) {
      final tile = find.byKey(ValueKey<String>('language-${l.code}'));
      expect(
        tile,
        availableLanguages.contains(l) ? findsOneWidget : findsNothing,
      );
      if (!availableLanguages.contains(l)) continue;
      expect(
        find.descendant(of: tile, matching: find.text(l.ownName)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: tile, matching: find.text(l.flag)),
        findsOneWidget,
      );
      // The tick is on the language in use.
      expect(
        find.descendant(of: tile, matching: find.byIcon(Icons.check)),
        l == Language.enGb ? findsOneWidget : findsNothing,
      );
    }
    await tester.tap(find.byKey(const ValueKey<String>('language-en-US')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('languages')), findsNothing);
    expect(Progress.language.value, Language.enUs);
    expect(activeLanguage, Language.enUs);
    // Flutter's own words follow: the app is now in that locale.
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.locale, const Locale('en', 'US'));
    // A case opened now speaks American: its restart button says so.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Start over'), findsOneWidget);
    // And the language can be changed from inside a case.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('language-en-GB')));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Start again'), findsOneWidget);
    expect(find.byTooltip('Start over'), findsNothing);
  });
}
