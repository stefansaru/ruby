// Pictures of the rulings of 2026-12-04, afternoon, written only when
// RUBY_SHOTS names a folder; meant to be looked at:
// - spotlight_1204/: an object's card over a case, its objects seen
//   through the grey with no border (owner, problem 72; APP-UX-004);
// - glass_1204/: the glass of a solved board over the feather toy and over
//   a wide find, at points of the pulse (owner, problem 75; APP-GAM-016).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cases_cat.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/clue_text.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

Future<void> _put(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pumpAndSettle();
  await tapSquare(tester, c, cell);
}

void main() {
  testWidgets('pictures of the spotlight and the glass, when RUBY_SHOTS is '
      'set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(411, 914) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    var shown = 0;
    Future<void> show(Widget home) async {
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<int>(shown++),
            theme: themeFor(),
            home: home,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    // The spotlight: a long object and a one-square one, cats and detective.
    for (final (String name, Mode mode, List<String> pack)
        in <(String, Mode, List<String>)>[
          ('cat', Mode.cat, catPacks['normal']!),
          ('detective', Mode.detective, casePacks['normal']!),
        ]) {
      Progress.setMode(mode);
      final text = pack.first;
      final c = parseCase(text);
      await show(CaseScreen(pack: <String>[text], index: 0));
      final ids = <String>{
        for (final x in c.cells)
          if (x.kind >= 0) objectLinkOf(c.kinds[x.kind]),
      };
      for (final (int i, String id) in ids.take(2).indexed) {
        final words = tester
            .widgetList<ClueText>(find.byType(ClueText))
            .where((ClueText t) => t.onTerm != null);
        words.first.onTerm!(id);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 120));
        await _save(tester, '$dir/spotlight_1204', '${name}_${i}_rising');
        await tester.pumpAndSettle();
        await _save(tester, '$dir/spotlight_1204', '${name}_$i');
        Navigator.of(tester.element(find.byType(BottomSheet))).pop();
        await tester.pumpAndSettle();
      }
    }

    // The glass over a tall find (the feather toy) and wide ones.
    for (final (String name, Mode mode, List<String> pack, String title)
        in <(String, Mode, List<String>, String)>[
          ('feather', Mode.cat, catCases, 'Feather Toy'),
          ('fish', Mode.cat, catCases, ' Fish '),
          (
            'key',
            Mode.detective,
            casePacks.values.expand((p) => p).toList(),
            ' Key ',
          ),
        ]) {
      Progress.setMode(mode);
      final text = pack.firstWhere((String t) {
        if (!t.contains(title)) return false;
        final c = parseCase(t);
        return c.grids.length == 1 && c.grids.first.cols <= 6;
      });
      final c = parseCase(text);
      await show(CaseScreen(pack: <String>[text], index: 0));
      for (var p = 0; p < c.people.length; p++) {
        if (p != c.silent) {
          await _put(tester, c, p, c.solution![p]);
          await tester.pumpAndSettle();
        }
      }
      await _put(tester, c, c.silent, c.solution![c.silent]);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await _save(tester, '$dir/glass_1204', '${name}_0_arriving');
      // Arrived; then a quarter, the top and three quarters of a pulse.
      await tester.pump(const Duration(milliseconds: 1000));
      for (final (int i, int ms) in <(int, int)>[
        (1, 0),
        (2, 400),
        (3, 400),
        (4, 400),
      ]) {
        await tester.pump(Duration(milliseconds: ms));
        await _save(tester, '$dir/glass_1204', '${name}_$i');
      }
      await tester.pumpWidget(const SizedBox());
    }
    Progress.setMode(Mode.detective);
    Art.loaded.value = null;
  });
}
