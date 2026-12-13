// Pictures of the six boards of the owner's screenshots of the walls build
// (input/12-17.jpeg, 2026-12-13: the farm house 12 and 13, the train 14,
// the forest 15, the campsite 16, the beach 17), written only when
// RUBY_SHOTS names a folder: into its r2/, each named with RUBY_SHOTS_TAG
// (before or after), at the phone's size of a square. Unsolved, as the
// owner saw them; a still board (no motion).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

/// The cases of the screenshots, by id, with the picture's name.
const Map<String, String> screenshotCases = <String, String>{
  'easy-053': '12_13_farm',
  'easy-043': '14_train',
  'easy-039': '15_forest',
  'easy-033': '16_camp',
  'easy-134': '17_beach',
  // The owner's input/shore_sawtooth.png (2026-12-13): the park's pond.
  'easy-035': '18_pond',
  // The owner's input/train_inside.png (2026-12-13): a train across.
  'easy-055': '19_train_inside',
};

void main() {
  testWidgets('pictures of the six screenshot boards, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final tag = Platform.environment['RUBY_SHOTS_TAG'] ?? 'now';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1440, 1440);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    final texts = <String>[for (final p in casePacks.values) ...p];
    var shot = 0;
    for (final MapEntry(key: id, value: name) in screenshotCases.entries) {
      final c = parseCase(texts.firstWhere((t) => t.startsWith('case $id\n')));
      final s = CaseSession(c);
      final g = c.grids.first;
      final side = 120.0 * (g.rows > g.cols ? g.rows : g.cols) / 2 + 40;
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey<int>(shot++),
          theme: themeFor(),
          home: Scaffold(
            body: Center(
              child: RepaintBoundary(
                key: _boundary,
                child: ColoredBox(
                  color: const Color(0xFFF3E9D2),
                  child: SizedBox(
                    width: side,
                    height: side,
                    child: Center(
                      child: CaseGrid(
                        session: s,
                        gridIndex: 0,
                        onTapCell: (_) {},
                        mode: Mode.detective,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/r2/${name}_$tag.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
