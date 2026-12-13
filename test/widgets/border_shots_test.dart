// Pictures of the borders (docs/Borders.md), written only when RUBY_SHOTS
// names a folder (into its borders/): for every place of the three modes'
// packs, its smallest and its largest case, solved, each grid drawn with
// the old dark line (`_old`) and with the borders (`_new`). A contact sheet
// is made from them by tool/pixellab/border_sheet.py.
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
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

/// The smallest and the largest case of each place of [texts].
List<CaseDef> picks(List<String> texts) {
  final byPlace = <String, List<CaseDef>>{};
  for (final t in texts) {
    final c = parseCase(t);
    (byPlace[c.setting] ??= <CaseDef>[]).add(c);
  }
  int size(CaseDef c) => c.cells.length;
  return <CaseDef>[
    for (final cases in byPlace.values) ...<CaseDef>{
      cases.reduce((a, b) => size(a) <= size(b) ? a : b),
      cases.reduce((a, b) => size(a) >= size(b) ? a : b),
    },
  ];
}

void main() {
  testWidgets('pictures of the borders, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final only = Platform.environment['RUBY_SHOTS_ONLY'];
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1440, 1440);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    addTearDown(() => drawnBorders = true);
    Progress.init(MemoryStore());

    var shot = 0;
    Future<void> save(String name, CaseSession s, Mode mode, int grid) async {
      Progress.setMode(mode);
      final rows = s.c.grids[grid].rows;
      final cols = s.c.grids[grid].cols;
      final side = 64.0 * (rows > cols ? rows : cols) / 2 + 40;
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
                    width: side,
                    height: side,
                    child: Center(
                      child: CaseGrid(
                        session: s,
                        gridIndex: grid,
                        onTapCell: (_) {},
                        mode: mode,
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
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/borders/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    CaseSession solved(CaseDef c) {
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      return s;
    }

    final modes = <(Mode, List<String>)>[
      (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
      (Mode.cat, catPackCases),
      (Mode.christmas, christmasPackCases),
    ];
    for (final (mode, texts) in modes) {
      for (final c in picks(texts)) {
        if (only != null && !c.id.contains(only)) continue;
        for (var grid = 0; grid < c.grids.length; grid++) {
          final name = '${mode.name}_${c.setting}_${c.id}_g$grid';
          drawnBorders = false;
          await save('${name}_old', solved(c), mode, grid);
          drawnBorders = true;
          await save('${name}_new', solved(c), mode, grid);
        }
      }
    }
  });
}
