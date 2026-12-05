// Pictures of the rulings of 2026-12-05, written only when RUBY_SHOTS names
// a folder (into <folder>/round_1205/); meant to be looked at, at 411x914:
// - about.png: the About card (APP-UX-023);
// - licences*.png: the licences page, whole and with a search (APP-UX-024);
// - list_<mode>.png: a level's list with solved and unsolved rows, no
//   titles, the finds of the solved ones (APP-UX-025);
// - case_bar_line.png: the bar tapped, "Case 12 · Easy" (APP-UX-022).
//
//   RUBY_SHOTS=output flutter test test/screens/shots_1205_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/licences_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('pictures of About, the licences, the lists and the case bar, '
      'when RUBY_SHOTS is set', (WidgetTester tester) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    final dir = '$root/round_1205';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(411, 914) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    final readBefore = readVersion;
    addTearDown(() => readVersion = readBefore);
    readVersion = () async => ('1.0.0', '1');

    var shown = 0;
    Future<void> show(Widget home) async {
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<int>(shown++),
            theme: themeFor(),
            home: home,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    // The About card over the main page.
    Progress.setMode(Mode.detective);
    await show(const HomeScreen());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await _save(tester, dir, 'menu');
    await tester.tap(find.text(words.aboutLabel));
    await tester.pumpAndSettle();
    await _save(tester, dir, 'about');

    // The licences: the fonts' and a few packages' as the registry has them.
    final entries = <LicenseEntry>[
      ...(await tester.runAsync(() => fontLicences().toList()))!,
      const LicenseEntryWithLineBreaks(<String>[
        'audioplayers',
      ], 'MIT License\n\nCopyright (c) 2017 Luan Nico'),
      const LicenseEntryWithLineBreaks(<String>[
        'package_info_plus',
      ], 'Copyright 2017 The Chromium Authors. BSD 3-Clause.'),
      const LicenseEntryWithLineBreaks(<String>[
        'shared_preferences',
      ], 'Copyright 2013 The Flutter Authors. BSD 3-Clause.'),
      const LicenseEntryWithLineBreaks(<String>[
        'url_launcher',
      ], 'Copyright 2013 The Flutter Authors. BSD 3-Clause.'),
      const LicenseEntryWithLineBreaks(<String>[
        'video_player',
      ], 'Copyright 2013 The Flutter Authors. BSD 3-Clause.'),
    ];
    await show(
      LicencesScreen(source: () => Stream<LicenseEntry>.fromIterable(entries)),
    );
    await _save(tester, dir, 'licences');
    await tester.enterText(
      find.byKey(const ValueKey<String>('licences-search')),
      'flutter',
    );
    await tester.tap(find.byKey(const ValueKey<String>('licences-content')));
    await tester.pumpAndSettle();
    await _save(tester, dir, 'licences_search');
    await tester.enterText(
      find.byKey(const ValueKey<String>('licences-search')),
      'zebra',
    );
    await tester.pumpAndSettle();
    await _save(tester, dir, 'licences_nothing');
    FocusManager.instance.primaryFocus?.unfocus();

    // A level's list in each mode: cases 1, 2, 4 and 5 solved.
    for (final mode in Mode.values) {
      Progress.setMode(mode);
      final pack = packsFor(mode)['easy']!;
      for (final i in <int>[0, 1, 3, 4, 6]) {
        Progress.markSolved(readHeader(pack[i]).id);
      }
      await show(ModeListScreen(mode: mode));
      await _save(tester, dir, 'list_${mode.name}');
    }

    // The case bar tapped: "Case 12 · Easy".
    Progress.setMode(Mode.detective);
    final easy = packsFor(Mode.detective)['easy']!;
    await show(CaseScreen(pack: easy, index: 11));
    final top = tester.getRect(
      find.byKey(const ValueKey<String>('case-bar-top')),
    );
    await tester.tapAt(Offset(top.center.dx, top.top + 4));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await _save(tester, dir, 'case_bar_line');
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
