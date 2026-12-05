// No case titles (owner, 2026-12-05; APP-UX-025): a row of a level's list
// is its number and its line, and once solved the drawing of the find of
// its case, in the story of its door.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-025 the find of a row is the find of its case, read from its '
      'header, in every mode', () {
    for (final mode in Mode.values) {
      for (final pack in packsFor(mode).values) {
        for (final text in pack.take(12)) {
          final head = readHeader(text);
          final c = parseCase(text);
          expect(head.lost, c.lost, reason: c.id);
          expect(
            findFor(head.id, head.lost, mode).key,
            findOf(c, mode).key,
            reason: '${mode.name} ${c.id}',
          );
        }
      }
    }
  });

  test('APP-UX-025 every find has its drawing, the one the row shows', () {
    final finds = <(Find, Mode)>[
      for (final f in detectiveFinds) (f, Mode.detective),
      for (final f in catFinds) (f, Mode.cat),
      for (final t in lostThings) (lostFind(t), Mode.christmas),
    ];
    for (final (find, mode) in finds) {
      final name = findDrawing(find, mode);
      expect(
        File('assets/art/$name.png').existsSync(),
        isTrue,
        reason: '${mode.name} ${find.key}: $name',
      );
    }
    expect(findDrawing(catFinds.first, Mode.cat), 'cats/victim');
    expect(findDrawing(catFinds[7], Mode.cat), 'things/cat_treat_bag');
    expect(
      findDrawing(lostFind('candy_cane'), Mode.christmas),
      'christmas/lost_candy_cane',
    );
    // A lesson told at Christmas without a lost thing keeps the ruby.
    expect(findDrawing(detectiveFinds.first, Mode.christmas), 'things/ruby');
  });

  for (final mode in Mode.values) {
    testWidgets('APP-UX-025 with the art loaded, a solved row of the '
        '${mode.name} list shows the drawing of its find and no title; an '
        'unsolved one nothing at its end', (tester) async {
      await tester.runAsync(Art.load);
      tester.view.physicalSize = const Size(411, 914);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Progress.setMode(mode);
      final pack = packsFor(mode)['easy']!;
      final solved = readHeader(pack[1]);
      Progress.markSolved(solved.id);
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(),
          home: ModeListScreen(mode: mode),
        ),
      );
      await tester.pumpAndSettle();
      final name = findDrawing(findFor(solved.id, solved.lost, mode), mode);
      expect(
        find.descendant(
          of: find.byKey(ValueKey<String>(solved.id)),
          matching: find.byKey(ValueKey<String>('found-$name')),
        ),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.check_circle), findsNothing);
      final first = readHeader(pack[0]);
      expect(
        tester
            .widget<ListTile>(find.byKey(ValueKey<String>(first.id)))
            .trailing,
        isNull,
      );
      for (final text in pack.take(3)) {
        final h = readHeader(text);
        expect(find.text(words.caseTitle(h.id, h.title)), findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
