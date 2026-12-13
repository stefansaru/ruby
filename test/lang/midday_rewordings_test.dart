// The three waiting translations of 2026-12-13 midday (owner, TODO.md
// "Owner 2026-12-13 midday"), asked of ChatGPT and Gemini and applied only
// where both agreed (docs/features/Translation.md): the Romanian count of
// the others of a sex or a look (since the owner's own words of 2026-12-13,
// a Romanian speaker: "Era în aceeași zonă cu încă o pisică."), and the Polish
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

  test('Romanian: the others of a sex or a look are said in the words '
      'of the owner, "Era în aceeași zonă cu încă ..." and "Nu mai era nicio altă '
      '..."; the cats counted are "motan" only when all are toms, never '
      '"pisică femelă" (owner, 2026-12-13)', () {
    final w = speak(Language.ro);
    final catLines = said(w, cats, Mode.cat, othersOfSome);
    final lines = <String>[
      ...catLines,
      ...said(w, christmas, Mode.christmas, othersOfSome),
    ];
    expect(catLines, isNotEmpty);
    for (final line in lines) {
      expect(
        line,
        anyOf(
          matches(
            RegExp(
              r'^Nu mai era (nicio altă|niciun alt) .* în zona (ei|sa)\.$',
            ),
          ),
          startsWith('Era în aceeași zonă cu încă '),
        ),
        reason: line,
      );
      expect(line, isNot(contains('împărțea')), reason: line);
      expect(line, isNot(contains('femel')), reason: line);
    }
    // The owner's own sentences, as the packs say them.
    expect(
      catLines,
      containsAll(<Matcher>[
        anyOf(
          equals('Nu mai era nicio altă pisică în zona ei.'),
          equals('Nu mai era nicio altă pisică în zona sa.'),
        ),
      ]),
    );
    expect(
      catLines.any(
        (l) =>
            l == 'Era în aceeași zonă cu încă o pisică.' ||
            l == 'Era în aceeași zonă cu încă un motan.',
      ),
      isTrue,
    );
    for (final l in catLines.where((l) => l.contains('motan'))) {
      expect(
        l,
        anyOf(
          'Era în aceeași zonă cu încă un motan.',
          matches(RegExp(r'^Era în aceeași zonă cu încă \d+ (de )?motani\.$')),
          'Nu mai era niciun alt motan în zona ei.',
          'Nu mai era niciun alt motan în zona sa.',
        ),
        reason: l,
      );
    }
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
