// Pictures of case texts written by hand, for the owner's choices (2026-12-19,
// the waterfall's places: a case of the packs with its waterfall moved). An
// empty board, at twice the size. Not a gate (no _test suffix). Run alone:
//   RUBY_SHEETS=<dir> RUBY_TEXTS=<file of cases, apart by a line ====>
//   flutter test test/explore/case_text_render.dart
// Each picture is named after the case's id.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(480, 480);
const double _pad = 70;

void main() {
  testWidgets('case text pictures', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHEETS'];
    final texts = Platform.environment['RUBY_TEXTS'];
    if (dir == null || texts == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Directory(dir).createSync(recursive: true);
    for (final t in File(
      texts,
    ).readAsStringSync().replaceAll('\r', '').split('\n====\n')) {
      final c = parseCase(t.trim());
      await _save(tester, '$dir/${c.id}.png', CaseSession(c), Mode.detective);
    }
  });
}

Future<void> _save(
  WidgetTester tester,
  String path,
  CaseSession s,
  Mode mode,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFF4EAD6),
        body: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: _boundary,
            child: Container(
              color: const Color(0xFFF4EAD6),
              padding: const EdgeInsets.only(top: _pad),
              child: SizedBox.fromSize(
                size: _box,
                child: CaseGrid(
                  key: UniqueKey(),
                  session: s,
                  gridIndex: 0,
                  mode: mode,
                  onTapCell: (_) {},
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
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage(pixelRatio: 2);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path).writeAsBytesSync(png!.buffer.asUint8List());
  });
}
