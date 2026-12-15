// The mockup of the side walls' question (owner, 2026-12-13, not decided):
// a real board drawn with a wall down the board under the objects of its
// row (A, until 2026-12-15) and over them (B, `sideWallsInFront`, built since), written only
// when RUBY_SHOTS names a folder: <folder>/side_walls_A.png, _B.png.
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
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('the side walls mockup, when RUBY_SHOTS is set', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final id = Platform.environment['RUBY_SHOTS_ONLY'] ?? 'cat-tutorial-001';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1440, 1440);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    addTearDown(() => sideWallsInFront = true);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.cat);
    final c = parseCase(
      catPackCases.firstWhere((t) => t.startsWith('case $id\n')),
    );
    var shot = 0;
    for (final option in <String>['A', 'B']) {
      sideWallsInFront = option == 'B';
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
                    width: 520,
                    height: 520,
                    child: Center(
                      child: CaseGrid(
                        session: CaseSession(c),
                        gridIndex: 0,
                        onTapCell: (_) {},
                        mode: Mode.cat,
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
        File('$dir/side_walls_$option.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
