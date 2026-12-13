// Pictures of the final bravo round (owner, 2026-12-13: heads in depth
// order capped at a quarter, the swimmers, the pier's corners, the bush line
// between two grass areas), written only when RUBY_SHOTS names a folder:
// each board solved into <folder>/<name>_<RUBY_SHOTS_TAG>.png, a still
// board, and with RUBY_SHOTS_T at those seconds of a living board;
// RUBY_SHOTS_ONLY names some of them.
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
const Map<String, String> bravoBoards = <String, String>{
  'normal-181': 'house',
  'tutorial-007': 'street_lamp',
  'cat-easy-019': 'beach_pier',
  'tutorial-009': 'lake_swimmer',
  'tutorial-011': 'pond_swimmers',
  'easy-057': 'campsite',
  'test-pier-neck': 'pier_neck',
  'test-cafe-window': 'cafe_window',
};

/// The owner's beach Café (input/cafe_window_lizard.png, generated on the
/// phone): a window in the Café's top wall over the Sea.
const String cafeWindow = '''
case test-cafe-window
setting beach
area R Rocks
area D Dunes
area A Sea
area C Cafe
kind x sit big rock
kind q sit swim ring
kind o block long table
kind c sit stool
kind y sit dune
kind i sit picnic blanket
grid Beach 5 5
R.. R.. D.. D.. D..
R.. Rx1 D.. D.. D..
A.. Rx1 D.. Dy. D..
A.. Aq. Co2 D.. Di3
A.. Cc. Co2 C.. Di3
open Beach 5 2 N window
person A Adam m
person B Bea f
silent V Viola f
clue A is in D
clue B is in A
solution A=1:1:3 V=1:2:4 B=1:3:1
''';

/// The owner's second pier (input/pier_edges_2.png, a case generated on the
/// phone, in no pack): a one-square neck up into the Hills, a step over the
/// Sea, rebuilt square by square.
const String pierNeck = '''
case test-pier-neck
setting beach
area R Rocks
area D Dunes
area S Sand
area P Pier
area A Sea
kind x sit big rock
kind y sit dune
kind i sit picnic blanket
kind 3 sit deckchair
kind s sit surfboard
grid Beach 6 6
Rx1 Rx1 R.. R.. S.. S..
D.. D.. D.. S.. S.. S..
Dy. D.. P.. Si2 Si2 S..
P.. P3. P3. P.. A.. A..
P.. P.. As3 As3 A.. A..
P.. P.. A.. A.. A.. A..
person A Adam m
person B Ben m
person C Carl m
silent V Viola f
clue A is on i
clue B is on 3
clue C is beside s
solution A=1:3:4 B=1:4:2 C=1:6:3 V=1:2:5
''';

void main() {
  testWidgets('pictures of the bravo round, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final tag = Platform.environment['RUBY_SHOTS_TAG'] ?? 'now';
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
      (Mode.detective, pierNeck),
      (Mode.detective, cafeWindow),
    ];
    (Mode, CaseDef) find(String id) {
      final (mode, text) = all.firstWhere((e) => e.$2.startsWith('case $id\n'));
      return (mode, parseCase(text));
    }

    var shot = 0;
    Future<void> save(String path, CaseDef c, Mode mode, {double? t}) async {
      Progress.setMode(mode);
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      final rows = c.grids[0].rows;
      final cols = c.grids[0].cols;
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
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(path)
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    // RUBY_SHOTS_ONLY: only these pictures' names (comma separated).
    final only = Platform.environment['RUBY_SHOTS_ONLY']?.split(',');
    for (final MapEntry(key: id, value: name) in bravoBoards.entries) {
      if (only != null && !only.contains(name)) continue;
      final (mode, c) = find(id);
      await save('$dir/${name}_$tag.png', c, mode);
      for (final t in (Platform.environment['RUBY_SHOTS_T'] ?? '').split(',')) {
        final seconds = double.tryParse(t);
        if (seconds == null) continue;
        await save('$dir/${name}_t${t}_$tag.png', c, mode, t: seconds);
      }
    }
  });
}
