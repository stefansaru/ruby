// The cards of "area" and "grid" (owner, 2026-12-02, looking at the two-grid
// case "The Lost Axe"), opened from the words of a case, and the card of an
// object with every drawing its grid shows (input/problem34). Set
// RUBY_SHOTS to a folder to have pictures of the cards saved there.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/term_picture.dart';

import 'glossary_test.dart' show realLetters;

Future<void> _shot(WidgetTester tester, GlobalKey key, String name) async {
  final shots = Platform.environment['RUBY_SHOTS'];
  if (shots == null) return;
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory(shots).createSync(recursive: true);
    File('$shots/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// The first shipped case whose grid shows [kind] in two drawings.
(List<String>, int)? _twoDrawings(Art art, String kind) {
  for (final pack in casePacks.values) {
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (!objectsOf(c)
          .any((g) => c.kinds[c.cells[g.first].kind].name == kind)) {
        continue;
      }
      if (drawingsOfObject(art, kind, c).length == 2) return (pack, i);
    }
  }
  return null;
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-004 the cards of area and grid, and an object with two '
      'drawings on its grid, drawn at phone width', (tester) async {
    await tester.runAsync(Art.load);
    if (Platform.environment['RUBY_SHOTS'] != null) await realLetters(tester);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final art = Art.loaded.value!;
    final found = _twoDrawings(art, 'pig');
    expect(found, isNotNull, reason: 'some case has two pigs drawn apart');
    final c = parseCase(found!.$1[found.$2]);
    for (final (String name, Widget card) in <(String, Widget)>[
      ('card_area', TermCard(termOf('area'))),
      ('card_grid', TermCard(termOf('grid'))),
      ('card_pig_${c.id}', ObjectCard(name: 'pig', sit: false, c: c)),
      ('card_pig_glossary', const ObjectCard(name: 'pig', sit: false)),
    ]) {
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: MaterialApp(
            theme: ThemeData(fontFamily: 'Roboto'),
            home: Scaffold(
              body: Padding(padding: const EdgeInsets.all(20), child: card),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await _shot(tester, key, name);
    }
    expect(
      find.byKey(const ValueKey<String>('object-pig-drawing-1')),
      findsOneWidget,
    );
  });

  testWidgets('APP-UX-004 a tap on "area" in a statement opens the card of an '
      'area', (tester) async {
    // The first normal case where someone was alone in her area, and no
    // statement says "same area" (another card).
    final pack = casePacks['normal']!;
    final index = pack.indexWhere((String text) {
      final c = parseCase(text);
      return c.clues.any((Clue clue) => clue is Alone) &&
          !c.clues.any(
            (Clue clue) =>
                clue is Rel &&
                (clue.kind == RelKind.sameArea ||
                    clue.kind == RelKind.notSameArea),
          );
    });
    expect(index, greaterThanOrEqualTo(0));
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();
    final alone = find.byWidgetPredicate(
      // "alone" and "in" are links, each padded inside its shade
      // (problem 117).
      (Widget w) =>
          w is RichText &&
          RegExp(r'alone\s+in').hasMatch(w.text.toPlainText()),
    );
    await tester.ensureVisible(alone.first);
    await tester.pumpAndSettle();
    // The "area" of that statement, not the first "area" of the list,
    // which may be off the screen (2026-12-05: the packs made again put
    // another statement with the word first).
    final word = find.textRange
        .ofSubstring(
          'area',
          descendentOf: find.ancestor(
            of: alone.first,
            matching: find.byType(ClueText),
          ),
        )
        .first;
    await tester.tapOnText(word);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('term-area')), findsOneWidget);
    expect(find.text('Area'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('the words of the find and of a hint keep their links; the plain '
      'forms have none', () {
    final pack = casePacks['easy']!;
    for (final text in pack.take(30)) {
      final c = parseCase(text);
      for (final mode in Mode.values) {
        if (mode == Mode.christmas) continue;
        final spans = linkedSilent(c, mode);
        expect(
          spans.map((ClueSpan s) => s.text).join(),
          describeSilent(c, mode).replaceAll('**', ''),
        );
        expect(describeSilent(c, mode), isNot(contains('[[')));
      }
    }
  });
}
