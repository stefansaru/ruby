// "C Deep mode colour" (owner, 2026-12-04, problem 64; APP-UX-015) on the
// main page, a list and a case in every mode at 360x780 under a phone bar
// of 24 pixels: every screen builds, the detective's band holds the hat
// on a stripe with no plaid. Pictures are written when RUBY_SHOTS names a
// folder:
//
//   RUBY_SHOTS=output/shots/design_1204/final flutter test test/screens/design_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String? dir, String name) async {
  if (dir == null) return;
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

/// The first case of one small grid of the Easy pack of [mode].
(List<String>, int) _case(Mode mode) {
  final pack = packsFor(mode)['easy']!;
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    if (c.grids.length == 1 && c.grids.first.cols <= 6) return (pack, i);
  }
  return (pack, 0);
}

void main() {
  testWidgets('APP-UX-015 "C Deep mode colour" builds the main page, a list '
      'and a case in every mode, the hat on a stripe and no plaid; pictures '
      'with RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir != null) await loadGameFonts(tester);
    // No "debug" ribbon in the pictures.
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    tester.view.physicalSize = const Size(360, 780) * 3;
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 24 * 3);
    tester.view.viewPadding = const FakeViewPadding(top: 24 * 3);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    Progress.init(MemoryStore());
    await tester.pumpWidget(
      RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await _save(tester, dir, 'home');
    final art = Art.loaded.value;
    for (final mode in HomeScreen.doors) {
      Progress.setMode(mode);
      final look = lookFor(mode, art);
      if (mode == Mode.detective) {
        expect(topOf(art, look), isNull, reason: 'no plaid');
        // No hat, no stripe, no band (owner, 2026-12-04, night:
        // "Everywhere in Detective").
        expect(look.stripe, isNull);
        expect(look.band, 0, reason: 'no hat');
      }
      Future<void> show(Widget home, String name) async {
        await tester.pumpWidget(
          RepaintBoundary(
            key: _boundary,
            child: MaterialApp(
              key: ValueKey<String>('${mode.name}-$name'),
              debugShowCheckedModeBanner: false,
              theme: themeFor(look),
              home: home,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$mode $name');
      }

      await show(ModeListScreen(mode: mode), 'list');
      await tester.tap(find.text(words.tierLabel(Tier.easy)).first);
      await tester.pumpAndSettle();
      await _save(tester, dir, '${mode.name}_list');
      final (pack, index) = _case(mode);
      await show(CaseScreen(pack: pack, index: index), 'case');
      await _save(tester, dir, '${mode.name}_case');
    }
    await tester.pumpWidget(const SizedBox());
  });
}
