// The glossary on the screen: the page of all terms, and the linked words
// of a statement. Set RUBY_SHOTS to a folder to have pictures saved there.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

Future<void> realLetters(WidgetTester tester) async {
  final font = File('C:/Windows/Fonts/arial.ttf');
  if (!font.existsSync()) return;
  final loader = FontLoader('Roboto')
    ..addFont(
      Future<ByteData>.value(font.readAsBytesSync().buffer.asByteData()),
    );
  await tester.runAsync(loader.load);
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets(
    'APP-UX-004 the page of all terms draws every term in every story',
    (WidgetTester tester) async {
      await tester.runAsync(Art.load);
      final shots = Platform.environment['RUBY_SHOTS'];
      if (shots != null) await realLetters(tester);
      for (final mode in Mode.values) {
        // Tall enough to build every term at once.
        // Taller since 2026-12-09: a long object's drawing stands above
        // its words (R49).
        tester.view.physicalSize = const Size(1080, 90000);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        final key = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: key,
            child: MaterialApp(
              theme: ThemeData(fontFamily: 'Roboto'),
              home: GlossaryScreen(mode: mode),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        for (final term in glossary) {
          expect(
            find.byKey(ValueKey<String>('term-${term.id}')),
            findsOneWidget,
            reason: term.id,
          );
        }
        expect(
          find.byType(TermPictureView),
          findsNWidgets(glossary.where((Term t) => t.scene != null).length),
        );
        // Under the words, the objects of this story's places (2026-12-01).
        expect(find.text(objectsHeading), findsOneWidget);
        expect(
          find.byKey(
            ValueKey<String>(
              // The bed since 2026-12-11: the chair, near the top of the
              // list, gave way to the stool, built only when scrolled to.
              mode == Mode.christmas ? 'object-fireplace' : 'object-bed',
            ),
          ),
          findsOneWidget,
        );
        expect(find.byType(ObjectCard), findsAtLeast(10));
        if (shots != null && mode == Mode.detective) {
          await tester.runAsync(() async {
            final boundary =
                key.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            Directory(shots).createSync(recursive: true);
            File('$shots/glossary.png')
                .writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }
      }
    },
  );

  testWidgets('APP-UX-004 the objects of the glossary are those of the '
      "places of the story told: the cats' own in Cats, the Christmas ones "
      'in Christmas, the everyday ones in Detective (docs audit '
      '2026-12-03, item 8)', (WidgetTester tester) async {
    Set<String> names(List<SettingDef> places) => <String>{
      for (final s in places)
        for (final k in s.kinds) k.name,
    };
    final everyday = names(settings);
    final cats = names(catSettings);
    final christmas = names(christmasSettings);
    expect(names(placesOfMode(Mode.detective)), everyday);
    expect(names(placesOfMode(Mode.cat)), cats);
    expect(names(placesOfMode(Mode.christmas)), christmas);
    // Something only the cats' places have, and something only the
    // everyday places have.
    final catOnly = cats.difference(everyday).first;
    final everydayOnly = everyday.difference(cats).first;

    // Tall enough to build every term and every object at once.
    tester.view.physicalSize = const Size(400, 120000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final shots = Platform.environment['RUBY_SHOTS'];
    if (shots != null) {
      await tester.runAsync(Art.load);
      await realLetters(tester);
    }
    for (final mode in Mode.values) {
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: MaterialApp(
            theme: ThemeData(fontFamily: 'Roboto'),
            home: GlossaryScreen(mode: mode, key: ValueKey(mode)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      if (shots != null) {
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          Directory(shots).createSync(recursive: true);
          File('$shots/glossary_objects_${mode.name}.png')
              .writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }
      final own = names(placesOfMode(mode));
      expect(find.byType(ObjectCard), findsNWidgets(own.length));
      for (final name in <String>[catOnly, everydayOnly]) {
        expect(
          find.byKey(ValueKey<String>('object-$name')),
          own.contains(name) ? findsOneWidget : findsNothing,
          reason: '$mode $name',
        );
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('a tap on a linked word of a statement opens its term, and a '
      'tap beside it still selects the card', (WidgetTester tester) async {
    // The first very easy case with someone beside something whose name
    // the player reads as the data has it (not "hatch" for the deck hatch;
    // since 2026-12-05 a Pier has one).
    final pack = casePacks['tutorial']!;
    final index = pack.indexWhere((String text) {
      final c = parseCase(text);
      return c.clues.any(
        (Clue clue) =>
            clue is Is &&
            clue.test is BesideKind &&
            words.name(
                  NameKind.object,
                  c.kinds[(clue.test as BesideKind).kind].name,
                ) ==
                c.kinds[(clue.test as BesideKind).kind].name,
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
    final word = find.textRange.ofSubstring('beside').first;
    await tester.ensureVisible(
      find
          .byWidgetPredicate(
            (Widget w) =>
                w is RichText && w.text.toPlainText().contains('beside'),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tapOnText(word);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('term-beside')), findsOneWidget);
    expect(find.text('Beside'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // The object after "beside" is a link too, to a card of the object.
    await tester.tapAt(const Offset(180, 40));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('term-beside')), findsNothing);
    final c = parseCase(pack[index]);
    final beside =
        (c.clues.firstWhere(
              (Clue x) =>
                  x is Is &&
                  x.test is BesideKind &&
                  words.name(
                        NameKind.object,
                        c.kinds[(x.test as BesideKind).kind].name,
                      ) ==
                      c.kinds[(x.test as BesideKind).kind].name,
            ) as Is).test
            as BesideKind;
    final kind = c.kinds[beside.kind];
    await tester.tapOnText(find.textRange.ofSubstring(kind.name).first);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey<String>('object-${kind.name}')), findsOneWidget);
    // Opened from a case, the card says who can be on it in this mode
    // (owner, 2026-12-05, V4, "This mode only"; APP-UX-028), not the one
    // sentence of the glossary's card.
    for (final line in words.objectUseLines(c, beside.kind, Mode.detective)) {
      expect(find.text(line), findsOneWidget);
    }
    expect(
      find.text(
        kind.canOccupy
            ? objectSits(kind.name)
            : objectBlocks(
                kind.name,
                squares: objectSquareCounts(kind.name).first,
                most: objectSquareCounts(kind.name).last,
              ),
      ),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });

  test('an object word of a statement links to that object, and "in" to '
      'its term', () {
    final c = parseCase(
      casePacks['tutorial']!.firstWhere((String text) {
        final c = parseCase(text);
        // The first "in" statement of an area reads "in", not "on" (the
        // Deck, since the packs of 2026-12-11).
        final inArea = c.clues
            .where((Clue x) => x is Is && x.test is InArea)
            .firstOrNull;
        return c.clues.any((Clue x) => x is Is && x.test is OnKind) &&
            inArea != null &&
            linkedClue(
              c,
              inArea,
            ).any((ClueSpan s) => s.term == 'in' && s.text == 'in');
      }),
    );
    final on = c.clues.firstWhere((Clue x) => x is Is && x.test is OnKind);
    final kind = c.kinds[((on as Is).test as OnKind).kind];
    final link = linkedClue(c, on).singleWhere(
      (ClueSpan s) => s.term != null && s.term!.startsWith(objectLink),
    );
    // The link reads as the player reads the object ("rope" for the rope
    // coil) and opens it by its data name.
    expect(link.text, words.name(NameKind.object, kind.name));
    expect(objectOfLink(link.term!), (name: kind.name, sit: true));
    expect(objectOfLink('beside'), isNull);

    final inArea = c.clues.firstWhere((Clue x) => x is Is && x.test is InArea);
    final spans = linkedClue(c, inArea);
    expect(spans.singleWhere((ClueSpan s) => s.term == 'in').text, 'in');
    // An area's name opens its area (owner, 2026-12-07, problem 111:
    // "Everywhere tappable"; plain bold until then).
    expect(
      spans.where((ClueSpan s) => s.term != null).map((ClueSpan s) => s.term),
      <String>['in', areaLinkOf(((inArea as Is).test as InArea).areas.first)],
    );
  });
}
