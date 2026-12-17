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
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/grid_headroom.dart';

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
    mockChinThroughFace = Platform.environment['RUBY_MOCK_CHIN'] == '1';
    mockNoBottomWall = Platform.environment['RUBY_MOCK_NOBOTTOM'] == '1';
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
      // `christmas-<level>:<n>` and `cat-<level>:<n>` name a case of those
      // packs by its place in the level's list, as the case list shows it.
      // `lesson:<n>` names the tutorial's lesson n (from 1), as the
      // detective tells it.
      final c = tier == 'lesson'
          ? lessonCase(lessons[int.parse(n) - 1], Mode.detective)
          : tier == 'id'
          ? <CaseDef>[
              for (final pack in <List<String>>[
                ...casePacks.values,
                christmasPackCases,
                catPackCases,
              ])
                for (final text in pack)
                  if (text.contains('case $n\n')) parseCase(text),
            ].first
          : tier.startsWith('christmas-')
          ? parseCase(christmasPacks[tier.substring(10)]![int.parse(n) - 1])
          : tier.startsWith('cat-')
          ? parseCase(catPacks[tier.substring(4)]![int.parse(n) - 1])
          : parseCase(casePacks[tier]![int.parse(n) - 1]);
      final mode = tier.startsWith('christmas') || c.id.contains('christmas')
          ? Mode.christmas
          : tier.startsWith('cat') || c.id.contains('cat-')
          ? Mode.cat
          : Mode.detective;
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
      // RUBY_SWAP=<row>:<col>:<row>:<col> (from 1): the two people
      // standing there in the solution swap squares, both then wrong (the
      // X of a wrong piece, the emulator audit of 2026-12-12).
      final swap = (Platform.environment['RUBY_SWAP'] ?? '')
          .split(':')
          .where((String v) => v.isNotEmpty)
          .map(int.parse)
          .toList();
      final at = <int>[...c.solution!];
      if (swap.length == 4) {
        int square(int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
        final a = at.indexOf(square(swap[0], swap[1]));
        final b = at.indexOf(square(swap[2], swap[3]));
        if (a >= 0 && b >= 0) {
          final keep = at[a];
          at[a] = at[b];
          at[b] = keep;
        } else if (a >= 0) {
          // Nobody there: the first moves to it alone.
          at[a] = square(swap[2], swap[3]);
        }
      }
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, at[p]);
      }
      for (var g = 0; g < c.grids.length; g++) {
        // RUBY_GIF=<frames>: that many moments 0.1 s apart instead of the
        // still and the alive picture, from RUBY_T0 (else the first visit
        // of a creature, else 10 s), for the GIFs.
        final gif = int.tryParse(Platform.environment['RUBY_GIF'] ?? '');
        final visits = LifePlan.of(c, g, WeatherPlan.of(c, mode), mode).visits;
        // The first critter on a square nobody stands on, settled in.
        // A critter on an object first (a bird on its perch), else on any
        // square nobody stands on.
        final free = <double>[
          for (final (spot, from, _) in visits)
            if (!at.contains(spot.square) && c.cells[spot.square].kind >= 0)
              from,
          for (final (spot, from, _) in visits)
            if (!at.contains(spot.square)) from,
        ];
        final t0 =
            double.tryParse(Platform.environment['RUBY_T0'] ?? '') ??
            (visits.isEmpty
                ? 10.0
                : visits.map((v) => v.$2).reduce(math.min) - 0.3);
        // The alive picture: RUBY_T, else a moment into the first critter's
        // visit on a free square (critters come every 20 to 40 s since
        // 2026-12-12), else 3 s.
        final alive =
            double.tryParse(Platform.environment['RUBY_T'] ?? '') ??
            (free.isEmpty ? 3.0 : free.first + 1.8);
        final times = gif == null
            ? <double?>[null, alive]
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
                        child: GridHeadroom(
                          grid: c.grids[g],
                          share: headroomOf(c, Art.loaded.value),
                          child: Center(
                            child: CaseGrid(
                              session: s,
                              gridIndex: g,
                              onTapCell: (_) {},
                              mode: mode,
                              life: t == null ? null : ValueNotifier<double>(t),
                            ),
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
            // RUBY_RATIO=<n>: the picture's pixels to a logical one (3: one
            // a device pixel of the view, to judge a train's bob).
            final ratio =
                double.tryParse(Platform.environment['RUBY_RATIO'] ?? '') ??
                (gif == null ? 2.0 : 1.0);
            final image = await b.toImage(pixelRatio: ratio);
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
