// Before and after the campfire became a light (owner, 2026-12-18,
// "Everywhere"): three solved boards with a campfire, two of the Camp and
// one of the Forest's Cave. Not a gate (no _test suffix). The first run
// (RUBY_TAG=before) keeps the case texts in <dir>/cases.txt; the second
// (RUBY_TAG=after) draws the same texts again. Run alone:
//   RUBY_SHOTS=<dir> RUBY_TAG=before flutter test test/explore/campfire_shots.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(480, 480);
const String _cut = '\n=====\n';

List<String> _pick() {
  final all = <String>[for (final p in casePacks.values) ...p];
  bool cave(String t) {
    final c = parseCase(t);
    return c.cells.any(
      (Cell x) =>
          x.kind >= 0 &&
          c.kinds[x.kind].name == 'campfire' &&
          c.areas[x.area].name == 'Cave',
    );
  }

  final camps = all
      .where((t) => t.contains('\nsetting camp\n') && t.contains('campfire'))
      .toList();
  return <String>[
    camps.first,
    camps.lastWhere((t) => parseCase(t).people.length >= 8),
    all.firstWhere((t) => t.contains('\nsetting forest\n') && cave(t)),
  ];
}

void main() {
  testWidgets('campfire shots', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    final tag = Platform.environment['RUBY_TAG'] ?? 'after';
    if (dir == null) return;
    await tester.runAsync(Art.load);
    Directory(dir).createSync(recursive: true);
    final file = File('$dir/cases.txt');
    final texts = tag == 'before' || !file.existsSync()
        ? _pick()
        : file.readAsStringSync().split(_cut);
    if (tag == 'before') file.writeAsStringSync(texts.join(_cut));
    for (final t in texts) {
      final c = parseCase(t);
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
      await tester.pump();
      await tester.runAsync(() async {
        final b =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await b.toImage(pixelRatio: 2);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/${c.id}_$tag.png')
            .writeAsBytesSync(png!.buffer.asUint8List());
      });
    }
  });
}
