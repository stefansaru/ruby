// Pictures of the cases the owner named in the second phone review of
// 2026-12-11 (TODO.md), written when RUBY_SHOTS names a folder. Run alone:
//   RUBY_SHOTS=... flutter test test/explore/review2_render.dart
// Not a gate (no _test suffix).
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart' show CaseDef;
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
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
      // `id:<case id>` names a case by its id, in any pack.
      final c = tier == 'id'
          ? <CaseDef>[
              for (final pack in casePacks.values)
                for (final text in pack)
                  if (text.contains('case $n\n')) parseCase(text),
            ].first
          : parseCase(casePacks[tier]![int.parse(n) - 1]);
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
        // RUBY_GIF=<frames>: that many moments 0.1 s apart instead of the
        // still and the alive picture, from RUBY_T0 (else the first visit
        // of a creature, else 10 s), for the GIFs.
        final gif = int.tryParse(Platform.environment['RUBY_GIF'] ?? '');
        final visits = LifePlan.of(
          c,
          g,
          WeatherPlan.of(c, Mode.detective),
        ).visits;
        final t0 =
            double.tryParse(Platform.environment['RUBY_T0'] ?? '') ??
            (visits.isEmpty
                ? 10.0
                : visits.map((v) => v.$2).reduce(math.min) - 0.3);
        final times = gif == null
            ? <double?>[null, 3.0]
            : <double?>[for (var n = 0; n < gif; n++) t0 + n * 0.1];
        for (var k = 0; k < times.length; k++) {
          final t = times[k];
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
            final image = await b.toImage(pixelRatio: gif == null ? 2 : 1);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            final name = gif != null
                ? 'f${k.toString().padLeft(3, '0')}'
                : t == null
                ? 'still'
                : 'alive';
            File('$dir/${tier}_${n}_g${g}_$name.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }
      }
    }
    File('$dir/notes.txt').writeAsStringSync(notes.toString());
  });
}
