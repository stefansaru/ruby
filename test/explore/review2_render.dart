// Pictures of the cases the owner named in the second phone review of
// 2026-12-11 (TODO.md), written when RUBY_SHOTS names a folder. Run alone:
//   RUBY_SHOTS=... flutter test test/explore/review2_render.dart
// Not a gate (no _test suffix).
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
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('review 2 pictures', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final want =
        (Platform.environment['RUBY_CASES'] ??
                'easy:26,easy:70,easy:108,easy:98,easy:94,normal:138,normal:143')
            .split(',');
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(2160, 2160);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.detective);
    var shot = 0;
    final notes = StringBuffer();
    for (final w in want) {
      final [tier, n] = w.split(':');
      final c = parseCase(casePacks[tier]![int.parse(n) - 1]);
      notes.writeln('== $tier ${n.padLeft(3, '0')} ${c.id} ${c.setting}');
      for (var g = 0; g < c.grids.length; g++) {
        notes.writeln('grid $g ${c.grids[g].name}');
      }
      for (final a in c.areas) {
        notes.writeln('  area ${a.name}');
      }
      for (final k in c.kinds) {
        notes.writeln('  kind ${k.name}');
      }
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      for (var g = 0; g < c.grids.length; g++) {
        for (final t in <double?>[null, 3.0]) {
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
                        width: 700,
                        height: 700,
                        child: Center(
                          child: CaseGrid(
                            session: s,
                            gridIndex: g,
                            onTapCell: (_) {},
                            mode: Mode.detective,
                            life: t == null ? null : ValueNotifier<double>(t),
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
            final b =
                _boundary.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await b.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            File('$dir/${tier}_${n}_g${g}_${t == null ? 'still' : 'alive'}.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }
      }
    }
    File('$dir/notes.txt').writeAsStringSync(notes.toString());
  });
}
