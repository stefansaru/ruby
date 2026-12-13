// Pictures of the final walls round (owner, 2026-12-13: one wall per
// boundary, corners closed, no wall shadows, the front wall whole, the tabs
// off the heads), written only when RUBY_SHOTS names a folder: the named
// boards into <folder>/<name>_<RUBY_SHOTS_TAG>.png (everyone placed but the last, a still board),
// and with RUBY_SHOTS_SHEET set the largest case of every place of the three
// modes, placed so, into <folder>/sheet/ for a contact sheet; with
// RUBY_SHOTS_T the RUBY_SHOTS_EXTRA boards at those seconds of a living board.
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

/// The boards drawn before and after, by id, with the picture's name.
const Map<String, String> wallBoards = <String, String>{
  'cat-tutorial-001': 'house_garage',
  'easy-053': 'farm',
  'easy-043': 'train',
  'easy-055': 'train_inside',
  'cat-tutorial-011': 'tab_reading_nook',
  'cat-tutorial-003': 'tab_playground',
  'tutorial-007': 'tab_platform1',
  'christmas-tutorial-010': 'tab_platform2',
};

void main() {
  testWidgets('pictures of the final walls round, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final tag = Platform.environment['RUBY_SHOTS_TAG'] ?? 'now';
    final sheet = Platform.environment['RUBY_SHOTS_SHEET'] != null;
    final extra = Platform.environment['RUBY_SHOTS_EXTRA'];
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1600, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    final all = <(Mode, String)>[
      for (final t in <String>[for (final p in casePacks.values) ...p])
        (Mode.detective, t),
      for (final t in catPackCases) (Mode.cat, t),
      for (final t in christmasPackCases) (Mode.christmas, t),
    ];
    (Mode, CaseDef) find(String id) {
      final (mode, text) = all.firstWhere((e) => e.$2.startsWith('case $id\n'));
      return (mode, parseCase(text));
    }

    var shot = 0;
    Future<void> save(
      String path,
      CaseDef c,
      Mode mode,
      int grid, {
      bool everyone = false,
      double? t,
    }) async {
      Progress.setMode(mode);
      final s = CaseSession(c);
      // Everyone but the last placed: the heads on the board, but not the
      // crosses and the glass of a solved one, which hide the walls. The
      // tabs' boards solved, as the audit saw them.
      for (var p = 0; p < c.people.length - (everyone ? 0 : 1); p++) {
        s.place(p, c.solution![p]);
      }
      final rows = c.grids[grid].rows;
      final cols = c.grids[grid].cols;
      final side = 76.0 * (rows > cols ? rows : cols) + 40;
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
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(path)
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    final boards = <String, String>{
      ...wallBoards,
      if (extra != null)
        for (final id in extra.split(',')) id: id,
    };
    for (final MapEntry(key: id, value: name) in boards.entries) {
      final (mode, c) = find(id);
      await save(
        '$dir/${name}_$tag.png',
        c,
        mode,
        0,
        everyone: name.startsWith('tab_'),
      );
    }
    // RUBY_SHOTS_T: the extra boards again on a living board at these
    // seconds (the foam breathing, the shore drifting).
    for (final t in (Platform.environment['RUBY_SHOTS_T'] ?? '').split(',')) {
      final seconds = double.tryParse(t);
      if (seconds == null || extra == null) continue;
      for (final id in extra.split(',')) {
        final (mode, c) = find(id);
        await save('$dir/${id}_t${t}_$tag.png', c, mode, 0, t: seconds);
      }
    }
    if (!sheet) return;
    final byPlace = <String, (Mode, CaseDef)>{};
    for (final (mode, text) in all) {
      final c = parseCase(text);
      final key = '${mode.name}_${c.setting}';
      final had = byPlace[key];
      if (had == null || c.cells.length > had.$2.cells.length) {
        byPlace[key] = (mode, c);
      }
    }
    for (final MapEntry(key: key, value: (mode, c)) in byPlace.entries) {
      await save('$dir/sheet/${key}_${c.id}.png', c, mode, 0);
    }
  });
}
