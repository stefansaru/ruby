// The card of an object in the glossary (APP-UX-004): how many squares it
// covers, when it comes in two sizes too, and that only an object somebody
// can be on says that someone on one of its squares is "on" it, not
// "beside" the square next to it (the owner's words of 2026-12-01).
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/en/en_statements.dart' show enPlurals;
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart' show inObjectKinds;
import 'package:ruby/engine/wording.dart' show objectBlocks;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

void main() {
  setUp(() => setLanguage(Language.enGb));

  test('what the card says of an object of several squares', () {
    expect(
      words.objectCovers('two-seat sofa', 2),
      // Shorter since 2026-12-09 (owner, R41).
      'It covers 2 squares. Someone on one of its squares is "on" the two-seat sofa, '
      'not "beside" it.',
    );
    expect(
      words.objectCovers('two-seat sofa', 2, most: 3),
      'It covers 2 or 3 squares. Someone on one of its squares is "on" the '
      'two-seat sofa, not "beside" it.',
    );
    // One size given twice is one size.
    expect(
      words.objectCovers('two-seat sofa', 3, most: 3),
      startsWith('It covers 3 squares.'),
    );
    // Nobody can be on an object that blocks: the card does not say so.
    expect(
      words.objectCovers('two-seat sofa', 3, sit: false),
      'It covers 3 squares.',
    );
    expect(
      words.objectCovers('two-seat sofa', 2, most: 3, sit: false),
      'It covers 2 or 3 squares.',
    );
  });

  // Owner, 2026-12-04 (input/problem76.jpeg): "should write there
  // "occupies both" in case of two, no need to write twice".
  test('an object that blocks says its size in its one sentence', () {
    expect(
      words.objectBlocks('small table'),
      'It fills its square: nobody can be there.',
    );
    expect(
      words.objectBlocks('bookcase', squares: 2),
      'It fills both its squares: nobody can be there.',
    );
    expect(
      words.objectBlocks('fence', squares: 3),
      'It fills all 3 of its squares: nobody can be there.',
    );
    expect(
      words.objectBlocks('hedge', squares: 2, most: 3),
      'It fills all its squares (2 or 3): nobody can be there.',
    );
    expect(
      words.objectBlocks('hedge', squares: 3, most: 3),
      'It fills all 3 of its squares: nobody can be there.',
    );
  });

  testWidgets(
    'APP-UX-004 the card of every long object of every place says its sizes, '
    'and "is on it" only when somebody can be and it is not a vehicle',
    (tester) async {
      // By what they are: every kind that covers more than one square.
      final long = <String, bool>{
        for (final setting in <SettingDef>[...settings, ...christmasSettings])
          for (final kind in setting.kinds)
            if (objectSquares(kind.name) > 1) kind.name: kind.sit,
      };
      expect(long.length, greaterThan(5));
      expect(long.values.toSet(), <bool>{true, false});
      var twoSizes = 0;
      for (final MapEntry<String, bool>(key: name, value: sit)
          in long.entries) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ObjectCard(name: name, sit: sit),
            ),
          ),
        );
        final sizes = objectSquareCounts(name);
        if (sizes.length > 1) twoSizes++;
        // One that blocks says its size once, in its one sentence (owner,
        // 2026-12-04, problem 76).
        // "They cover" for a plural name (the gameplay audit of
        // 2026-12-12, C-12).
        final plural = enPlurals.contains(name);
        final covers = plural ? 'They cover' : 'It covers';
        final its = plural ? 'their' : 'its';
        final said = !sit
            ? objectBlocks(name, squares: sizes.first, most: sizes.last)
            : sizes.length > 1
            ? '$covers ${sizes.first} or ${sizes.last} squares.'
            : '$covers ${sizes.single} squares.';
        expect(find.textContaining(said), findsOneWidget, reason: name);
        expect(
          find.textContaining(covers),
          sit ? findsOneWidget : findsNothing,
          reason: name,
        );
        // People are "in" a vehicle, not "on" it (owner, 2026-12-05;
        // GEN-078): a vehicle's card says its size alone.
        // One is "in" the bathtub (owner, 2026-12-07, problem 118).
        final into = inObjectKinds.contains(name);
        expect(
          find.textContaining('Someone on one of $its squares is "on" the '),
          sit && !vehicleKinds.contains(name) && !into
              ? findsOneWidget
              : findsNothing,
          reason: name,
        );
        expect(
          find.textContaining('Someone in one of $its squares is "in" the '),
          sit && into ? findsOneWidget : findsNothing,
          reason: name,
        );
      }
      expect(twoSizes, greaterThan(0), reason: 'a hedge is 2 or 3 squares');
    },
  );

  // Owner, 2026-12-02 (input/problem34): "when pressing over the name of an
  // object, e.g. pig and there are two kinds of pigs depicted on the grid,
  // both pig images should appear".
  testWidgets('APP-UX-004 the card of an object shows every drawing of it the '
      'grid shows, each once; without a case, both drawings', (tester) async {
    final images = await tester.runAsync(
      () async => <ui.Image>[
        await createTestImage(width: 4, height: 3),
        await createTestImage(width: 4, height: 3),
      ],
    );
    final art = Art(<String, ui.Image>{
      'objects/pig': images![0],
      'objects/pig_2': images[1],
    });
    addTearDown(() => Art.loaded.value = null);
    // Two pigs in one yard: the second takes the second drawing.
    final two = parseCase('''
case pigs
title Pigs
setting farm
area Y Yard
kind g block pig
grid Farm 4 4
Yg. Y.. Y.. Y..
Y.. Y.. Y.. Y..
Y.. Y.. Yg. Y..
Y.. Y.. Y.. Y..
person A Anna f
person B Ben m
person C Cora f
victim V Vera f
''');
    final one = parseCase('''
case pig
title Pig
setting farm
area Y Yard
kind g block pig
grid Farm 4 4
Yg. Y.. Y.. Y..
Y.. Y.. Y.. Y..
Y.. Y.. Y.. Y..
Y.. Y.. Y.. Y..
person A Anna f
person B Ben m
person C Cora f
victim V Vera f
''');
    final shown = drawingsOfObject(art, 'pig', two);
    expect(shown.map((ShownDrawing d) => d.image), images);
    expect(drawingsOfObject(art, 'pig', one), hasLength(1));
    expect(drawingsOfObject(art, 'pig').map((d) => d.image), images);
    // A kind with one drawing shows it once, whatever the grid.
    final plain = Art(<String, ui.Image>{'objects/pig': images[0]});
    expect(drawingsOfObject(plain, 'pig', two), hasLength(1));
    expect(drawingsOfObject(null, 'pig', two), isEmpty);

    Art.loaded.value = art;
    for (final (CaseDef? c, int count) in <(CaseDef?, int)>[
      (two, 2),
      (one, 1),
      (null, 2),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ObjectCard(name: 'pig', sit: false, c: c),
          ),
        ),
      );
      for (var i = 0; i < 3; i++) {
        expect(
          find.byKey(ValueKey<String>('object-pig-drawing-$i')),
          i < count ? findsOneWidget : findsNothing,
          reason: '${c?.id} drawing $i',
        );
      }
      expect(find.text('Pig'), findsOneWidget);
    }
  });
}
