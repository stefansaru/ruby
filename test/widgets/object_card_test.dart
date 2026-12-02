// The card of an object in the glossary (APP-UX-004): how many squares it
// covers, when it comes in two sizes too, and that only an object somebody
// can be on says that someone on one of its squares is "on" it, not
// "beside" the square next to it (the owner's words of 2026-12-01).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/widgets/term_picture.dart';

void main() {
  setUp(() => setLanguage(Language.enGb));

  test('what the card says of an object of several squares', () {
    expect(
      words.objectCovers('sofa', 2),
      'It covers 2 squares. If someone is standing on one of the squares, it '
      'is considered "on" the sofa, not "beside" the adjacent sofa square.',
    );
    expect(
      words.objectCovers('sofa', 2, most: 3),
      'It covers 2 or 3 squares. If someone is standing on one of the '
      'squares, it is considered "on" the sofa, not "beside" the adjacent '
      'sofa square.',
    );
    // One size given twice is one size.
    expect(
      words.objectCovers('sofa', 3, most: 3),
      startsWith('It covers 3 squares.'),
    );
    // Nobody can be on an object that blocks: the card does not say so.
    expect(words.objectCovers('sofa', 3, sit: false), 'It covers 3 squares.');
    expect(
      words.objectCovers('sofa', 2, most: 3, sit: false),
      'It covers 2 or 3 squares.',
    );
  });

  testWidgets(
    'APP-UX-004 the card of every long object of every place says its sizes, '
    'and "is on it" only when somebody can be',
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
        final said = sizes.length > 1
            ? 'It covers ${sizes.first} or ${sizes.last} squares.'
            : 'It covers ${sizes.single} squares.';
        expect(find.textContaining(said), findsOneWidget, reason: name);
        expect(
          find.textContaining('is considered "on" the '),
          sit ? findsOneWidget : findsNothing,
          reason: name,
        );
      }
      expect(twoSizes, greaterThan(0), reason: 'a hedge is 2 or 3 squares');
    },
  );
}
