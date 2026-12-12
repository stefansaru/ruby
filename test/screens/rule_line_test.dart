// A case's rules are plain sentences behind the game's lightbulb, with no
// "Rule:" before them in any language (owner, 2026-12-05, problem 86:
// "instead of 'Regula: Nicio pisica nu intra in apa' we should have simply
// 'Pisicile nu intra in apa', same goes for the other rules. We should have
// a lightbulb before the rule text, to the left of it"; APP-UX-027).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart' show floatOf;
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart' show holdsWater;
import 'package:ruby/engine/story.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/ui_art.dart';

/// The words that stood before every rule until 2026-12-05, in the eight
/// languages.
final RegExp oldPrefix = RegExp(r'^(Rule|Regulă|Regla|Règle|Zasada|Regra)\s*:');

void main() {
  tearDown(() => setLanguage(Language.enGb));

  test('APP-UX-027 GEN-070 GEN-071 every language says every rule of a case '
      'as a plain sentence, with no "Rule:" word before it; the cats\' water '
      'is "Cats don\'t go in the water." and in Romanian "Pisicile nu intră '
      'în apă."', () {
    final rules = <Saying>[
      for (final s in catalogue())
        if (s.group == 'case' && s.kind == 'the rules of a case') s,
    ];
    expect(rules.length, greaterThan(5));
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final s in rules) {
        for (final line in s.say(w).split('\n')) {
          expect(
            oldPrefix.hasMatch(line),
            isFalse,
            reason: '${language.name} ${s.form}: $line',
          );
        }
      }
    }
    final water = rules.singleWhere((Saying s) => s.form.contains('water'));
    // Its word for the water is a link to the water since 2026-12-07
    // (problem 111); the words are the approved ones. The last line: the
    // case's objects a cat cannot sit on come first (GEN-102, 2026-12-12).
    String waterLine(Language l) =>
        stripLinks(water.say(wordingOf(l))).split('\n').last;
    expect(waterLine(Language.enGb), "Cats don't go in the water.");
    expect(waterLine(Language.enUs), "Cats don't go in the water.");
    expect(waterLine(Language.ro), 'Pisicile nu intră în apă.');
    // The Christmas lines name the case's own areas since 2026-12-05
    // (owner, problem 102, "Shorter list").
    final christmas = rules.singleWhere(
      (Saying s) => s.form.contains('reindeer'),
    );
    final said = christmas.say(wordingOf(Language.enGb)).split('\n');
    expect(said.first, startsWith('Reindeer '));
    expect(said.last, contains(' go'));
  });

  testWidgets('APP-UX-027 GEN-070 the rule line of a Cats case is the '
      'lightbulb, on the left at the height of the first line, then the '
      'plain sentence', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.cat);
    addTearDown(() => Progress.setMode(Mode.detective));

    const pack = catPackCases;
    // Water with no boat or raft on it: the plain water line (a boat or a
    // raft adds to it since 2026-12-09, R16).
    final index = pack.indexWhere((String text) {
      final c = parseCase(text);
      return c.areas.any((AreaDef a) => a.closed) &&
          floatOf(c).isEmpty &&
          !c.cells.any((x) => holdsWater(c, x.kind));
    });
    expect(index, greaterThanOrEqualTo(0));
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();

    final lines = find.byType(RuleLine);
    expect(lines, findsWidgets);
    final water = find.byWidgetPredicate(
      (Widget w) =>
          w is RuleLine && stripLinks(w.text) == "Cats don't go in the water.",
    );
    expect(water, findsOneWidget);
    expect(find.textContaining('Rule:'), findsNothing);

    final bulb = find.descendant(of: water, matching: find.byType(UiIcon));
    expect(bulb, findsOneWidget);
    expect(tester.widget<UiIcon>(bulb).name, UiArt.hint);
    final words = find.descendant(of: water, matching: find.byType(ClueText));
    final bulbBox = tester.getRect(bulb);
    final wordsBox = tester.getRect(words.first);
    // On the left, small, and beside the first line of the words.
    expect(bulbBox.right, lessThanOrEqualTo(wordsBox.left));
    expect(bulbBox.height, lessThanOrEqualTo(20));
    expect(bulbBox.top, greaterThanOrEqualTo(wordsBox.top - 2));
    expect(bulbBox.top, lessThan(wordsBox.top + 12));
  });
}
