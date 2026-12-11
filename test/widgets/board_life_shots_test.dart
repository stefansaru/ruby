// Pictures of the board as the style guide draws it (owner, 2026-12-11;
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
import 'package:ruby/data/christmas.dart' show floorOf;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the living board, when RUBY_SHOTS is set', (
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
        File('$dir/board_life/$name.png')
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

    final all = <(CaseDef, Mode)>[
      for (final text in <String>[for (final p in casePacks.values) ...p])
        (parseCase(text), Mode.detective),
      for (final text in christmasPackCases) (parseCase(text), Mode.christmas),
      for (final text in catPackCases) (parseCase(text), Mode.cat),
    ].where((x) => x.$1.grids.length == 1).toList();
    bool has(CaseDef c, String floor) =>
        c.areas.any((AreaDef a) => floorOf(a.name, c.setting) == floor);
    bool floats(CaseDef c) => c.cells.any(
      (Cell x) => x.kind >= 0 && floatKinds.contains(c.kinds[x.kind].name),
    );

    (CaseDef, Mode)? pick(bool Function((CaseDef, Mode) x) test) {
      for (final x in all) {
        if (test(x)) return x;
      }
      return null;
    }

    final picks = <String, (CaseDef, Mode)?>{
      'home': pick((x) => x.$1.setting == 'home' && x.$1.cells.length > 40),
      'ice': pick((x) => has(x.$1, 'ice')),
      'water': pick((x) => has(x.$1, 'water') && floats(x.$1)),
      'rain': pick(
        (x) =>
            x.$2 != Mode.christmas &&
            WeatherPlan.of(x.$1, x.$2).kind == Weather.rain,
      ),
      'snow': pick(
        (x) =>
            x.$2 == Mode.christmas &&
            openSquares(x.$1, 0).length > 4 &&
            WeatherPlan.of(x.$1, x.$2).kind == Weather.snow,
      ),
      'life': pick((x) => !LifePlan.of(x.$1, 0).isEmpty),
    };
    // The creatures on a board nobody stands on yet (none comes to a
    // square with a head).
    if (picks['life'] case (final CaseDef c, final Mode mode)) {
      final life = LifePlan.of(c, 0);
      for (var n = 0; n < 4 && n < life.visits.length; n++) {
        final t = life.visits[n].$2 + 2;
        await save('life_${n}_${c.id}', CaseSession(c), mode, t);
      }
    }
    for (final MapEntry(key: name, value: picked) in picks.entries) {
      if (picked == null) continue;
      final (c, mode) = picked;
      final plan = WeatherPlan.of(c, mode);
      final life = LifePlan.of(c, 0);
      var t = 5.0;
      if (plan.kind != Weather.none) t = plan.spells.first.$1 + 9;
      if (name == 'life' && !life.isEmpty) t = life.visits.first.$2 + 2;
      final s = solved(c);
      await save('${name}_still_${c.id}', s, mode, null);
      await save('${name}_alive_${c.id}', s, mode, t);
    }
  });
}
