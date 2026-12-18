// Pictures of the joins of walls across and walls down the board (owner,
// 2026-12-18, on output/scratch/more116/side_walls_explained.png: "could
// you please check if the walls can be connected?"). An empty board, at
// twice the size. Not a gate (no _test suffix). Run alone:
//   RUBY_SHEETS=<dir> RUBY_CASES=id,id flutter test test/explore/walls_join_render.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(480, 480);
const double _pad = 70;

(Mode, CaseDef) _case(String id) {
  for (final (mode, texts) in <(Mode, List<String>)>[
    (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
    (Mode.cat, catPackCases),
    (Mode.christmas, christmasPackCases),
  ]) {
    for (final t in texts) {
      if (t.startsWith('case $id\n')) return (mode, parseCase(t));
    }
  }
  throw StateError(id);
}

void main() {
  testWidgets('walls join pictures', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHEETS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Directory(dir).createSync(recursive: true);
    final ids = (Platform.environment['RUBY_CASES'] ?? 'cat-easy-112').split(
      ',',
    );
    for (final id in ids) {
      final (mode, c) = _case(id);
      await _save(tester, '$dir/$id.png', CaseSession(c), mode);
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
