// Pictures of a hint step that cites a rule of a Christmas case lighting
// the rooms its line names (owner, 2026-12-06, TODO 250 d, "Hint lights the
// rooms"; GEN-071, docs/features/Hints.md rule 8): one line that says
// "only" (the open rooms lit) and one that lists the barred rooms. Written
// only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1206 flutter test test/screens/hint_rule_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/base.dart' show barredLine;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

/// The first case of the Christmas pack, on one grid, whose hint from the
/// empty board has a step citing a rule whose line names rooms, "only" or
/// not as [only] says: its index in the pack and the step's.
(int, int)? firstRuleStep({required bool only}) {
  for (var i = 0; i < christmasPackCases.length; i++) {
    final c = parseCase(christmasPackCases[i]);
    if (c.grids.length != 1 || c.barred.isEmpty) continue;
    final s = CaseSession(c);
    final hint = s.hint();
    if (hint == null) continue;
    final steps = hintWalk(c, s.pos, hint, mode: Mode.christmas).steps;
    for (var k = 0; k < steps.length; k++) {
      final index = steps[k].clue;
      if (index == null || barredOfIndex(index) < 0) continue;
      final line = barredLine(c, c.barred[barredOfIndex(index)]);
      if (line.areas.isNotEmpty && line.only == only) return (i, k);
    }
  }
  return null;
}

void main() {
  testWidgets('pictures of a hint step that cites a rule, when RUBY_SHOTS '
      'is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.christmas);
    addTearDown(() => Progress.setMode(Mode.detective));

    for (final only in <bool>[true, false]) {
      final found = firstRuleStep(only: only);
      expect(found, isNotNull, reason: 'only: $only');
      final (i, k) = found!;
      final c = parseCase(christmasPackCases[i]);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<String>(c.id),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: CaseScreen(pack: christmasPackCases, index: i),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      for (var n = 0; n < k; n++) {
        await tester.tap(find.byKey(const ValueKey<String>('hint-next')));
        await tester.pumpAndSettle();
      }
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final name = only ? 'hint_rule_only' : 'hint_rule_barred';
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
        File('$dir/$name.txt')
            .writeAsStringSync('step ${k + 1}\n${christmasPackCases[i]}');
      });
    }
  });
}
