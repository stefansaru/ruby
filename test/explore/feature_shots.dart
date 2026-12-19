// Candidate boards for the Play feature graphic (owner, 2026-12-19: "show
// exactly an in-game map. Pick a nice one"): solved boards of several places,
// heads on, drawn by the game's own CaseGrid. Not a gate (no _test suffix).
// Run alone:
//   RUBY_SHOTS=<dir> flutter test test/explore/feature_shots.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import 'zorder_audit.dart' show sortsOf;

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(600, 600);

List<String> _pick() {
  final out = <String>[];
  for (final pack in <String>['normal', 'hard', 'cat', 'christmas']) {
    final texts = casePacks.entries
        .where((e) => e.key.contains(pack))
        .expand((e) => e.value)
        .toList();
    final seen = <String>{};
    for (final t in texts) {
      final setting = RegExp(r'\nsetting (\S+)\n').firstMatch(t)?.group(1);
      if (setting == null || seen.contains(setting)) continue;
      if (RegExp(r'\ngrid ').allMatches(t).length != 1) continue;
      if (!RegExp(r'\ngrid .* [67] [67]\n').hasMatch(t)) continue;
      if (Platform.environment['RUBY_CLEAN'] == null) seen.add(setting);
      out.add(t);
    }
  }
  return out;
}

void main() {
  testWidgets('feature graphic candidates', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    final only = Platform.environment['RUBY_ONLY']?.split(',');
    Directory(dir).createSync(recursive: true);
    for (final t in _pick()) {
      final c = parseCase(t);
      if (only != null && !only.contains(c.id)) continue;
      if (Platform.environment['RUBY_CLEAN'] != null) {
        final plan = BorderPlan.of(c, 0);
        if (c.solution!.any((at) => sortsOf(c, plan, at).isNotEmpty)) continue;
      }
      for (final scene in <bool>[true]) {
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
                      scene: scene,
                      numbers: false,
                      glass: c.solution![c.silent],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(seconds: 1));
        await tester.runAsync(() async {
          final b =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await b.toImage(pixelRatio: 2);
          final png = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/${c.id}_${scene ? 'scene' : 'game'}.png')
              .writeAsBytesSync(png!.buffer.asUint8List());
        });
      }
    }
  });
}
