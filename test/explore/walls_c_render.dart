// Before/after pictures of the walls round of 2026-12-18 (top walls above
// their line, objects in front of side walls, tops rising over the top
// wall). Not a gate (no _test suffix). Run alone:
//   RUBY_SHEETS=<dir> flutter test test/explore/walls_c_render.dart
import 'dart:io';
import 'dart:typed_data';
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
  testWidgets('walls C pictures', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHEETS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Directory(dir).createSync(recursive: true);
    for (final id in <String>[
      'book-detective-01-09',
      'normal-106',
      'tutorial-145',
      'cat-easy-112',
    ]) {
      final (mode, c) = _case(id);
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length - 1; p++) {
        s.place(p, c.solution![p]);
      }
      await _save(tester, '$dir/$id.png', s, mode);
    }
  });
}

Future<void> _save(
  WidgetTester tester,
  String? path,
  CaseSession s,
  Mode mode, {
  List<ByteData>? bytes,
}) async {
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
    final image = await b.toImage(pixelRatio: bytes == null ? 3 : 1);
    if (bytes != null) {
      bytes.add((await image.toByteData())!);
      return;
    }
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path!).writeAsBytesSync(png!.buffer.asUint8List());
  });
}
