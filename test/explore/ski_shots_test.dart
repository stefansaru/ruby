// Pictures of the ski resort (GEN-103), written only when RUBY_SHOTS names a
// folder: small and large Ski Slope cases, solved, still and alive.
// (From board_life_shots_test.dart.) Pictures of the board as the style guide draws it (owner, 2026-12-11;
// docs/ArtStyle.md 9 to 11; docs/features/BoardLife.md), written only when
// RUBY_SHOTS names a folder (into its board_life/): pack cases with their
// shadows, the reflections on ice and water, a creature at a plant, rain
// and snow, each still and alive.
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
  testWidgets('pictures of the ski resort, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 1080);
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
                    width: 360,
                    height: 360,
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

    CaseSession solved(CaseDef c) {
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      return s;
    }

    final ski = <CaseDef>[
      for (final text in christmasPackCases)
        if (text.contains('\nsetting ski\n')) parseCase(text),
    ];
    final bySize = <int, CaseDef>{};
    for (final c in ski) {
      bySize.putIfAbsent(
        c.grids.first.rows * 100 + c.grids.first.cols,
        () => c,
      );
    }
    for (final c in bySize.values) {
      final s = solved(c);
      await save('${c.id}_still', s, Mode.christmas, null);
      for (final t in <double>[1.3, 2.6]) {
        await save('${c.id}_t$t', s, Mode.christmas, t);
      }
    }
  });
}
