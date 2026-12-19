// A glossary word's example (owner, 2026-12-19; APP-UX-087): the
// language's label, the lightbulb, the sentence in the language's quotes.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/term_picture.dart';

void main() {
  testWidgets('APP-UX-087 an example reads "Example:", the lightbulb, then '
      'the sentence in quotes', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: ExampleLine('She was on the **stool**.')),
        ),
      ),
    );
    await tester.pump();
    final label = find.text('Example:');
    final bulb = find.byKey(ExampleLine.bulbKey);
    final sentence = find.byType(ClueText);
    expect(label, findsOneWidget);
    expect(sentence, findsOneWidget);
    expect(
      tester.widget<ClueText>(sentence).text,
      '“She was on the **stool**.”',
    );
    // Label, then bulb (or its fallback icon), then the sentence.
    final bulbOrIcon = bulb.evaluate().isNotEmpty
        ? bulb
        : find.byIcon(Icons.lightbulb_outline);
    expect(bulbOrIcon, findsOneWidget);
    expect(
      tester.getCenter(label).dx,
      lessThan(tester.getCenter(bulbOrIcon).dx),
    );
    expect(
      tester.getCenter(bulbOrIcon).dx,
      lessThan(tester.getTopLeft(sentence).dx + 1),
    );
  });

  test('APP-UX-087 every language has its label and its own quote marks', () {
    const expected = <String, (String, String)>{
      'en-GB': ('Example:', '“x”'),
      'en-US': ('Example:', '“x”'),
      'de': ('Beispiel:', '„x“'),
      'fr': ('Exemple :', '« x »'),
      'es': ('Ejemplo:', '«x»'),
      'it': ('Esempio:', '«x»'),
      'pl': ('Przykład:', '„x”'),
      'pt-BR': ('Exemplo:', '“x”'),
      'pt-PT': ('Exemplo:', '«x»'),
      'ro': ('Exemplu:', '„x”'),
    };
    for (final MapEntry(key: code, value: (label, quote)) in expected.entries) {
      final w = wordingOf(Language.values.firstWhere((l) => l.code == code));
      expect(w.exampleLabel, label, reason: code);
      expect(w.quoteExample('x'), quote, reason: code);
    }
    expect(expected.keys, unorderedEquals(Language.values.map((l) => l.code)));
  });
}
