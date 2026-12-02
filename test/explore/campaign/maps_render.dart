// The campaign of 2026-12-02 (TODO 172), part B: every case's map drawn
// to a PNG, the empty board and the solved one, for agents to look at.
// Run only when RUBY_CAMPAIGN is set; each maps_shard_N_test.dart draws
// one share of the cases so that `flutter test` runs them side by side.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../../support/fonts.dart';

/// Every case with its folder name and the story it is played in.
List<(String, String, Mode)> campaignCases() => <(String, String, Mode)>[
  for (final e in casePacks.entries)
    for (final t in e.value) (e.key, t, Mode.detective),
  for (final t in christmasPackCases) ('christmas', t, Mode.christmas),
  for (final l in lessons) ('lessons', l.text, Mode.detective),
];

const int shards = 6;

void renderShard(int shard) {
  testWidgets('campaign maps, shard $shard of $shards, when RUBY_CAMPAIGN '
      'is set', (WidgetTester tester) async {
    final root = Platform.environment['RUBY_CAMPAIGN'];
    if (root == null) return;
    final out = '$root/maps';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(360, 900) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    final watch = Stopwatch()..start();
    final all = campaignCases();
    var n = 0;
    final key = GlobalKey();
    // A trial run draws only the first few of the share.
    final limit =
        int.tryParse(Platform.environment['RUBY_CAMPAIGN_LIMIT'] ?? '') ??
        all.length;
    for (var i = shard; i < all.length && n < 2 * limit; i += shards) {
      final (tier, text, mode) = all[i];
      // RUBY_CAMPAIGN_ONLY=lessons draws one folder again.
      final only = Platform.environment['RUBY_CAMPAIGN_ONLY'];
      if (only != null && only != tier) continue;
      final c = parseCase(text);
      Progress.setMode(mode);
      for (final solved in <bool>[false, true]) {
        final s = CaseSession(c);
        if (solved) {
          for (var p = 0; p < c.people.length; p++) {
            s.place(p, c.solution![p]);
          }
        }
        final share =
            c.grids.length == 2 &&
            c.grids[0].rows == c.grids[1].rows &&
            c.grids[0].cols == c.grids[1].cols;
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey<String>('${c.id}-$solved'),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: Scaffold(
              body: Align(
                alignment: Alignment.topCenter,
                child: RepaintBoundary(
                  key: key,
                  child: Builder(
                    builder: (context) => ColoredBox(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: SizedBox(
                          width: 344,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              for (var g = 0; g < c.grids.length; g++)
                                Expanded(
                                  child: Align(
                                    alignment: !share
                                        ? Alignment.topCenter
                                        : (g == 0
                                              ? Alignment.topRight
                                              : Alignment.topLeft),
                                    heightFactor: 1,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        if (c.grids.length > 1)
                                          Text(
                                            words.name(
                                              NameKind.grid,
                                              c.grids[g].label,
                                            ),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge,
                                          ),
                                        SizedBox(
                                          height: 600,
                                          child: Align(
                                            alignment: Alignment.topCenter,
                                            child: CaseGrid(
                                              session: s,
                                              gridIndex: g,
                                              onTapCell: (int _) {},
                                              mode: mode,
                                              joined: !share
                                                  ? null
                                                  : (g == 0
                                                        ? Side.east
                                                        : Side.west),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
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
        await tester.pump(const Duration(milliseconds: 20));
        // The grid is as tall as its width allows; the 600 box below it is
        // cut off by measuring what the grid itself takes.
        final grids = find.byType(CaseGrid);
        var bottom = 0.0;
        for (final e in grids.evaluate()) {
          final r = e.renderObject! as RenderBox;
          final at = r.localToGlobal(Offset(0, r.size.height));
          if (at.dy > bottom) bottom = at.dy;
        }
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 2);
          final top = boundary.localToGlobal(Offset.zero).dy;
          final h = ((bottom - top + 8) * 2).ceil().clamp(1, image.height);
          final recorder = ui.PictureRecorder();
          ui.Canvas(recorder).drawImage(image, Offset.zero, ui.Paint());
          final cut = await recorder.endRecording().toImage(image.width, h);
          final bytes = await cut.toByteData(format: ui.ImageByteFormat.png);
          File('$out/$tier/${c.id}${solved ? '_solved' : ''}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
        n++;
      }
    }
    File('$root/maps_shard_$shard.txt')
        .writeAsStringSync('$n pictures in ${watch.elapsed}\n');
    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  }, timeout: const Timeout(Duration(hours: 2)));
}
