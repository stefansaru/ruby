// Pictures of the evening list of 2026-12-03, at phone size, written only
// when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/play_1203 flutter test \
//       test/screens/evening_shots_test.dart
//
// The solved card of the last case of a level in each mode, with its
// "Generate another" (APP-GAM-018, problem 65) and in Cats its paw prints
// in the card (APP-UX-015, problem 63); the menu with "Vibration" next to
// "Sound" (APP-UX-018).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the evening list, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    Future<void> save(String name) async {
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    for (final mode in Mode.values) {
      Progress.setMode(mode);
      final pack = packsFor(mode)[Tier.easy.name]!;
      final index = pack.length - 1;
      final c = parseCase(pack[index]);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<String>('last-${mode.name}'),
            debugShowCheckedModeBanner: false,
            theme: themeFor(lookFor(mode, Art.loaded.value)),
            home: CaseScreen(pack: pack, index: index),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final session = tester
          .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
          .session;
      final last = c.people.length - 1;
      for (var p = 0; p < last; p++) {
        session.place(p, c.solution![p]);
      }
      final card = find.byKey(ValueKey<String>('person-${c.people[last].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      if (session.selected != last) {
        await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
        await tester.pump();
      }
      await tapSquare(tester, c, c.solution![last]);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byType(SolvedStamp));
      await tester.pumpAndSettle();
      await save('last_case_${mode.name}');
      if (mode == Mode.cat) {
        await tester.tap(find.byType(AppMenu));
        await tester.pumpAndSettle();
        expect(find.text(words.vibrationLabel), findsOneWidget);
        await save('menu_${mode.name}');
        await tester.tapAt(const Offset(5, 700));
        await tester.pumpAndSettle();
      }
    }
    Progress.setMode(Mode.detective);
  });
}
