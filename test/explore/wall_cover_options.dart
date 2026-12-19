// The man in front of the Park café's door (hard-011, row 4 column 3) under
// each way a wall in front may cover a head (owner, 2026-12-19: "That man
// should be shown behind the door ... give me options"). Not a gate (no
// _test suffix). Run alone:
//   RUBY_SHOTS=<dir> flutter test test/explore/wall_cover_options.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(560, 560);

void main() {
  testWidgets('wall cover options', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final id = Platform.environment['RUBY_CASE'] ?? 'hard-011';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Directory(dir).createSync(recursive: true);
    final text = casePacks.values
        .expand((p) => p)
        .firstWhere(
          (t) => t.startsWith('\ncase $id\n') || t.contains('case $id\n'),
        );
    final c = parseCase(text);
    for (final cover in WallCover.values) {
      wallCover = cover;
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: RepaintBoundary(
                key: _boundary,
                child: SizedBox.fromSize(
                  size: _box,
                  child: CaseGrid(
                    key: UniqueKey(),
                    session: s,
                    gridIndex: 0,
                    onTapCell: (_) {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(() async {
        final b =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await b.toImage(pixelRatio: 2);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/${c.id}_${cover.name}.png')
            .writeAsBytesSync(png!.buffer.asUint8List());
      });
    }
    wallCover = WallCover.quarter;
  });
}
