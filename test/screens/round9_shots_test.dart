// Pictures of the owner's rulings of 2026-12-09 on the case screen and the
// grid (N1, N2, N3, N5, N6, R05, R09, R20, R21, R45, R46, R48), written
// only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round9_ui flutter test test/screens/round9_shots_test.dart
//
// The owner's cases: christmas-normal-019 (input/8a, "Șelărie" in column 6,
// rows 5 and 6) and christmas-normal-020 (input/8b, "Lane" and "Post
// Office"), in English, Romanian and German, upright at 412x915 and 360x780
// and on its side at 915x412, 931x418 (2048x920 at 2.2) and 780x360.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

const List<Size> _sizes = <Size>[
  Size(412, 915),
  Size(360, 780),
  Size(915, 412),
  Size(931, 418),
  Size(780, 360),
];

String _tag(Size s) => '${s.width.round()}x${s.height.round()}';

Future<void> _open(WidgetTester tester, Widget screen, Mode mode) async {
  Progress.setMode(mode);
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        debugShowCheckedModeBanner: false,
        theme: themeFor(lookFor(mode, Art.loaded.value)),
        home: screen,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

void main() {
  testWidgets('pictures of the rulings of 2026-12-09, when RUBY_SHOTS is set', (
    tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    Progress.init(MemoryStore());
    final pack = packsFor(Mode.christmas)['normal']!;
    int at(String id) => pack.indexWhere((String s) => readHeader(s).id == id);
    for (final language in <Language>[
      Language.enGb,
      Language.ro,
      Language.de,
    ]) {
      speak(language);
      Progress.language.value = language;
      for (final size in _sizes) {
        tester.view.physicalSize = size * 2;
        tester.view.devicePixelRatio = 2;
        final name = '${language.code}_${_tag(size)}';
        for (final id in <String>[
          'christmas-normal-019',
          'christmas-normal-020',
        ]) {
          final i = at(id);
          await _open(tester, CaseScreen(pack: pack, index: i), Mode.christmas);
          final session = _grid(tester).session;
          final c = session.c;
          // Two on their squares, the third by a tap: the cards show their
          // squares, the tags dodge the heads.
          session
            ..place(0, c.solution![0])
            ..place(1, c.solution![1])
            ..select(2);
          await tapSquare(tester, c, c.solution![2]);
          await _save(tester, dir, '${name}_${id.substring(10)}_a_play');
          // A hint open (N1, R05).
          await tester.tap(find.byTooltip(words.hintButton));
          await _save(tester, dir, '${name}_${id.substring(10)}_b_hint');
          if (id.endsWith('019')) continue;
          await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
          await tester.pumpAndSettle();
          // X mode on (R20), letters (R21).
          Progress.heads.value = false;
          await setXMode(tester, on: true);
          await _save(tester, dir, '${name}_${id.substring(10)}_c_x_letters');
          await setXMode(tester, on: false);
          Progress.heads.value = true;
          // Solved (N2, R48).
          final last = c.people.length - 1;
          for (var p = 0; p < last; p++) {
            session.place(p, c.solution![p]);
          }
          session.select(last);
          await tapSquare(tester, c, c.solution![last]);
          await tester.pump(const Duration(seconds: 3));
          await _save(tester, dir, '${name}_${id.substring(10)}_d_solved');
        }
        // A lesson's step: the tags over the dim (R45).
        if (size.width < size.height) {
          await _open(
            tester,
            CaseScreen.lesson(lessons: lessonsFor(Mode.detective), index: 2),
            Mode.detective,
          );
          await _save(tester, dir, '${name}_lesson3');
          // Its steps that only read on, each a picture.
          final next = find.byKey(const ValueKey<String>('walkthrough-next'));
          for (var s = 2; s <= 10 && size.width == 412; s++) {
            final button = tester.widgetList<Widget>(next);
            if (button.isEmpty) break;
            await tester.tap(next, warnIfMissed: false);
            await tester.pumpAndSettle();
            await _save(tester, dir, '${name}_lesson3_s$s');
          }
        }
      }
    }
    // Long names that were cut or turned up a wall (the campaign's R27, F's
    // scan), and the owner's input/5: down their column now (N6).
    for (final language in <Language>[
      Language.enGb,
      Language.ro,
      Language.de,
    ]) {
      speak(language);
      Progress.language.value = language;
      tester.view.physicalSize = const Size(412, 915) * 2;
      tester.view.devicePixelRatio = 2;
      for (final (Mode mode, String tier, String id)
          in <(Mode, String, String)>[
            (Mode.christmas, 'normal', 'christmas-normal-033'),
            (Mode.christmas, 'normal', 'christmas-normal-078'),
            (Mode.detective, 'tutorial', 'tutorial-008'),
            (Mode.detective, 'tutorial', 'tutorial-024'),
            (Mode.cat, 'normal', 'cat-normal-003'),
          ]) {
        final own = packsFor(mode)[tier]!;
        final i = own.indexWhere((String s) => readHeader(s).id == id);
        await _open(tester, CaseScreen(pack: own, index: i), mode);
        await _save(tester, dir, '${language.code}_412x915_long_$id');
      }
    }
    await tester.pumpWidget(const SizedBox());
    dropTestWordings();
  });
}
