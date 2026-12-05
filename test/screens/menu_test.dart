// The fonts, the "Grid numbers" switch and the Licences entry of the menu
// (owner, 2026-12-01). The fonts are fixed: there is no font to choose
// (APP-UX-009); the licences of what ships with the game can be read
// (docs/Licences.md).
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/licences_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';

import '../support/doors.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-009 every face of the game is declared with its file and '
      'its licence', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(gameFaces, hasLength(4));
    for (final family in gameFaces) {
      expect(pubspec, contains('- family: $family'), reason: family);
    }
    for (final font in RegExp(
      r'asset: (assets/fonts/\S+)',
    ).allMatches(pubspec)) {
      expect(File(font.group(1)!).existsSync(), isTrue, reason: font.group(1));
    }
    // One licence file per font file, each registered for the page.
    expect(
      Directory('assets/fonts').listSync().length,
      fontLicenceFiles.length,
    );
    for (final (_, file) in fontLicenceFiles) {
      expect(File(file).existsSync(), isTrue, reason: file);
    }
    expect(pubspec, contains('- assets/licenses/'));
  });

  testWidgets('APP-UX-009 the four font licences are handed to the licence '
      'page', (tester) async {
    final entries = (await tester.runAsync(() => fontLicences().toList()))!;
    expect(entries, hasLength(4));
    expect(
      <String>[for (final e in entries) e.packages.single],
      <String>[
        'VT323 (font)',
        'Jersey 15 (font)',
        'Tiny5 (font)',
        'Geist Pixel (font)',
      ],
    );
    for (final entry in entries) {
      final text = entry.paragraphs
          .map((LicenseParagraph p) => p.text)
          .join('\n');
      expect(text, contains('Copyright'), reason: entry.packages.single);
      expect(
        text,
        contains('SIL Open Font License, Version 1.1'),
        reason: entry.packages.single,
      );
      expect(text, contains('SIL OPEN FONT LICENSE'));
    }
  });

  testWidgets('APP-UX-009 the game is set in VT323 with Jersey 15 for what '
      'is bold, no style keeps a weight, and the menu offers no font', (
    tester,
  ) async {
    // Whatever an older build saved as the chosen font is not read.
    final store = MemoryStore();
    await store.write('font', 'Jersey 15');
    Progress.init(store);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(AppMenu)));
    final t = theme.textTheme;
    for (final body in <TextStyle?>[t.bodyLarge, t.bodyMedium, t.bodySmall]) {
      expect(body!.fontFamily, textFace);
      expect(body.fontWeight, FontWeight.normal);
    }
    for (final bold in <TextStyle?>[
      t.displayLarge, t.displayMedium, t.displaySmall, //
      t.headlineLarge, t.headlineMedium, t.headlineSmall,
      t.titleLarge, t.titleMedium, t.titleSmall,
      t.labelLarge, t.labelMedium, t.labelSmall,
    ]) {
      expect(bold!.fontFamily, boldFace);
      expect(bold.fontWeight, FontWeight.normal);
    }
    // A pixel face is drawn small for its size: text is set larger than
    // Material's 14.
    expect(t.bodyMedium!.fontSize, closeTo(14 * textFactor, 0.01));
    // Bold is the same style in the other face, a little smaller so that
    // it sits on the same line.
    final made = boldOf(t.bodyMedium);
    expect(made.fontFamily, boldFace);
    expect(made.fontWeight, FontWeight.normal);
    expect(made.fontSize, closeTo(14 * textFactor * boldRatio, 0.01));

    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(find.text('Font'), findsNothing);
    expect(find.text('Grid numbers'), findsOneWidget);
    expect(find.text('Licences'), findsOneWidget);
  });

  testWidgets('"Licences" opens the licence page, from the list and from '
      'a case; American English spells it "Licenses"', (tester) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(find.text('Licenses'), findsNothing);
    await tester.tap(find.text('Licences'));
    // Not pumpAndSettle: the page shows a progress bar while it gathers
    // the licences, which never settles in a test.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    // The game's own page since 2026-12-05 (APP-UX-024): not Flutter's,
    // without the game's name and "Powered by Flutter".
    expect(find.byType(LicensePage), findsNothing);
    expect(find.byType(LicencesScreen), findsOneWidget);
    expect(find.text(words.licencesThanks), findsOneWidget);
    expect(find.text('Powered by Flutter'), findsNothing);
    expect(find.text(words.appTitle), findsNothing);
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // Inside a case the same menu has the same entry.
    await tester.tap(find.text('Very easy'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(ListTile).first);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(AppMenu));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Grid numbers'), findsOneWidget);
    expect(find.text('Licences'), findsOneWidget);
  });
}
