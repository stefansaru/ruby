// Pictures of three hint walks step by step (hint order round, 2026-12-02,
// GEN-052), at phone size, written only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/hint_order flutter test \
//       test/screens/hint_order_shots_test.dart
//
// The boards the campaign sweep printed: normal-082 "The Secret Suite"
// from the empty board, normal-046 with the first three of the card
// order placed, and hard-006 with the first four of the solver's order
// (as the sweep put them; the people's names change when the packs are
// made again).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of three hint walks, when RUBY_SHOTS is set', (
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
    Progress.setMode(Mode.detective);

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

    for (final (tier, id, bySolver, k) in <(String, String, bool, int)>[
      ('normal', 'normal-082', true, 0),
      ('normal', 'normal-046', false, 3),
      ('hard', 'hard-006', true, 4),
    ]) {
      final pack = casePacks[tier]!;
      final index = pack.indexWhere((String t) => parseCase(t).id == id);
      final c = parseCase(pack[index]);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<String>(id),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: CaseScreen(pack: pack, index: index),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final order = bySolver
          ? <int>[
              for (final s in solveLogic(c).steps)
                if (s.technique == Technique.single) s.person!,
            ]
          : <int>[
              for (var q = 0; q < c.people.length; q++)
                if (q != c.silent) q,
            ];
      for (final p in order.take(k)) {
        final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
        await tester.ensureVisible(card);
        await tester.pumpAndSettle();
        await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
        await tester.pump();
        await tapSquare(tester, c, c.solution![p]);
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      var step = 1;
      while (true) {
        await save('${id}_step_${step.toString().padLeft(2, '0')}');
        final next = find.byKey(const ValueKey<String>('hint-next'));
        if (next.evaluate().isEmpty) break;
        await tester.tap(next);
        await tester.pumpAndSettle();
        step++;
      }
    }
  });
}
