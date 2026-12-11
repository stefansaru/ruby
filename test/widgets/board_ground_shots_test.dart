// Pictures of the ground of the board (owner, 2026-12-11, the phone review
// of the Detective redraw; docs/features/BoardLife.md, section 9), written
// only when RUBY_SHOTS names a folder: the pond of Easy 26 with its waves,
// a train swaying, a few places with their painted floors, the waterfall of
// Easy 86, the Cafe of Easy 132 and a cafe counter with their tops. Each at
// a few moments, for the before and after pictures and the GIFs.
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
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the ground of the board, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1200, 1200);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    var shot = 0;
    Future<void> save(String name, CaseSession s, Mode mode, double? t) async {
      Progress.setMode(mode);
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
                    width: 380,
                    height: 380,
                    child: Center(
                      child: CaseGrid(
                        session: s,
                        gridIndex: 0,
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
      );
      await tester.pump();
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    final all = <(CaseDef, Mode)>[
      for (final text in <String>[for (final p in casePacks.values) ...p])
        (parseCase(text), Mode.detective),
      for (final text in christmasPackCases) (parseCase(text), Mode.christmas),
      for (final text in catPackCases) (parseCase(text), Mode.cat),
    ];
    (CaseDef, Mode)? byId(String id) {
      for (final x in all) {
        if (x.$1.id == id) return x;
      }
      return null;
    }

    (CaseDef, Mode)? first(bool Function(CaseDef c) test, [Mode? mode]) {
      for (final x in all) {
        if ((mode == null || x.$2 == mode) && test(x.$1)) return x;
      }
      return null;
    }

    bool lists(CaseDef c, String area, String kind) => c.cells.any(
      (Cell x) =>
          x.kind >= 0 &&
          c.kinds[x.kind].name == kind &&
          c.areas[x.area].name == area,
    );

    final picks = <String, (CaseDef, Mode)?>{
      'pond_easy-026': byId('easy-026'),
      'waterfall_easy-086': byId('easy-086'),
      'museum_cafe_easy-132': byId('easy-132'),
      'train': first((c) => c.setting == 'train' && c.cells.length >= 36),
      'steam_train': first((c) => c.setting == 'train_vintage'),
      'home': first((c) => c.setting == 'home' && c.cells.length >= 36),
      'beach': first((c) => c.setting == 'beach' && c.cells.length >= 36),
      'farm': first((c) => c.setting == 'farm' && c.cells.length >= 36),
      'cafe_counter': first((c) => lists(c, 'Cafe', 'sales counter')),
      'christmas': first((c) => c.cells.length >= 36, Mode.christmas),
    };
    for (final MapEntry(key: name, value: picked) in picks.entries) {
      if (picked == null) continue;
      final (c, mode) = picked;
      final s = CaseSession(c);
      await save('${name}_still', s, mode, null);
      final moving =
          name.startsWith('pond') ||
          name.contains('train') ||
          name.startsWith('waterfall');
      if (!moving) continue;
      // Frames for a GIF: 4 s at 10 a second (the train's sway is 4 s).
      for (var n = 0; n < 40; n++) {
        await save(
          '${name}_t${n.toString().padLeft(2, '0')}',
          s,
          mode,
          10 + n * 0.1,
        );
      }
    }
  });
}
