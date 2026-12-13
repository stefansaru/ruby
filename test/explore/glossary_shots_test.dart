// Pictures of glossary object cards (opened with no case), written only when
// RUBY_SHOTS names a folder: the kinds whose old drawings left the game on
// 2026-12-13 (owner, input/partB_choices.txt) and those redrawn that day.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

const List<String> kinds = <String>[
  'bed',
  'piano',
  'plank bridge',
  'till counter',
  'canteen counter',
  'bank teller counter',
  'long desk',
  'vanity unit',
  'tool bench',
  'display case',
  'luggage rack',
  'cargo pallet',
  'cargo net',
  'bookcase',
  'long sofa',
  'mail sacks',
];

void main() {
  testWidgets('pictures of glossary object cards, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 1500);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    var shot = 0;
    for (final name in kinds) {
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
                    width: 340,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: ObjectCard(name: name, sit: false),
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
        File('$dir/glossary_${name.replaceAll(' ', '_')}.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
