// The three waiting translations of 2026-12-13 midday (owner, TODO.md
// "Owner 2026-12-13 midday"), asked of ChatGPT and Gemini and applied only
// where both agreed (docs/features/Translation.md): the Romanian count of
// the others of a sex or a look, "Își împărțea zona cu ...", and the Polish
// Christmas males and females, "postać męska" and "postać żeńska". The
// Spanish "exactamente 1 más" stays: the two did not agree.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';

import '../support/languages.dart';

/// Every statement of [cases] told in [mode] by [w] that [pick] keeps.
List<String> said(
  Wording w,
  List<CaseDef> cases,
  Mode mode,
  bool Function(Clue) pick,
) => <String>[
  for (final c in cases)
    for (final clue in <Clue>[...c.clues, ...c.extras])
      if (pick(clue)) plainText(w.clue(c, clue, mode)),
];

bool othersOfSome(Clue clue) =>
    clue is Others && (clue.who.gender != null || clue.who.trait != null);

bool aboutASex(Clue clue) => switch (clue) {
  Others(:final Selector who) ||
  Group(:final Selector who) => who.gender != null,
  Negated(:final Clue inner) => aboutASex(inner),
  _ => false,
};

void main() {
  tearDown(dropTestWordings);
  final cats = catPackCases.map(parseCase).toList();
  final christmas = christmasPackCases.map(parseCase).toList();

  test('Romanian: the others of a sex or a look are said with "își '
      'împărțea zona cu", never "nu mai era" (2026-12-13)', () {
    final w = speak(Language.ro);
    final lines = <String>[
      ...said(w, cats, Mode.cat, othersOfSome),
      ...said(w, christmas, Mode.christmas, othersOfSome),
    ];
    expect(lines, isNotEmpty);
    for (final line in lines) {
      expect(
        line,
        anyOf(
          startsWith('Nu își împărțea zona cu '),
          startsWith('Își împărțea zona cu exact '),
        ),
        reason: line,
      );
      expect(line, isNot(contains('mai era')), reason: line);
    }
    expect(lines, contains('Nu își împărțea zona cu nicio pisică femelă.'));
  });

  test('Polish: the Christmas males and females are "postać męska" and '
      '"postać żeńska", never "pan" or "pani" (2026-12-13)', () {
    final w = speak(Language.pl);
    final lines = said(w, christmas, Mode.christmas, aboutASex);
    expect(lines, isNotEmpty);
    final pan = RegExp(r'\b(pan|pani|pana|panią|panowie|panie|panów|pań)\b');
    for (final line in lines) {
      expect(pan.hasMatch(line), isFalse, reason: line);
      expect(
        line,
        matches(RegExp('postac(i|ie)? (męsk|żeńsk)|postać (męsk|żeńsk)')),
        reason: line,
      );
    }
    expect(
      lines.any((l) => l.startsWith('Każda postać męska ')) ||
          lines.any((l) => l.startsWith('Każda postać żeńska ')),
      isTrue,
    );
  });
}
