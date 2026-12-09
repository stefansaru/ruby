// The owner's ruling of 2026-12-01, in every language: the cats are counted
// as cats, males and females, and the Christmas cast as characters (friends until 2026-12-08), boys and
// girls; no story but the detective's calls anyone a man, a woman or a
// person. And with the cats, where the hidden mouse may be among those
// counted ("exactly 2 were in the Kitchen"), they are not called cats: a
// mouse is counted by the rules and is no cat (docs/features/Modes.md).
//
// Each language's words for a man, a woman and a person (and for a cat)
// are listed here, beside the test, by whoever writes the language. A
// pronoun that only looks like one of them is left out of its pattern:
// the French "Personne n'était ..." is "nobody".
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';

import '../support/languages.dart';

/// The words of the detective's story, which the other stories never say.
final Map<String, RegExp> peopleWords = <String, RegExp>{
  'en': RegExp(r'\b(man|men|woman|women|person|people)\b'),
  'fr': RegExp(
    r'\b(hommes?|femmes?|personnes|(une|la|seule|cette|autre) personne)\b',
    caseSensitive: false,
  ),
  'es': RegExp(r'\b(hombres?|mujer|mujeres|personas?)\b', caseSensitive: false),
  // German (2026-12-07). Not "Frau Weihnachtsmann", Mrs Claus's name.
  'de': RegExp(
    r'(?<!\p{L})(mann|männer|männern|frau(?! weihnachtsmann)|frauen|person|'
    r'personen)(?!\p{L})',
    caseSensitive: false,
    unicode: true,
  ),
  // Italian (2026-12-07).
  'it': RegExp(r'\b(uomo|uomini|donn[ae]|person[ae])\b', caseSensitive: false),
  'pt': RegExp(
    r'\b(homem|homens|mulher|mulheres|pessoas?)\b',
    caseSensitive: false,
  ),
  'ro': RegExp('(bărbat|femei|persoan)', caseSensitive: false),
  // Not "osobno" (separately).
  'pl': RegExp(
    r'(mężczy|kobiet|\bosob(a|y|ę|ą|ie|om|ami|ach)?\b|\bosób\b)',
    caseSensitive: false,
  ),
};

/// The word for a cat, which a statement that may count the mouse never
/// says of those it counts.
final Map<String, RegExp> catWords = <String, RegExp>{
  'en': RegExp(r'\bcats?\b'),
  'fr': RegExp(r'\bchats?\b', caseSensitive: false),
  'es': RegExp(r'\bgatos?\b', caseSensitive: false),
  'de': RegExp(r'\bkatzen?\b', caseSensitive: false),
  'it': RegExp(r'\bgatt[oi]\b', caseSensitive: false),
  'pt': RegExp(r'\bgatos?\b', caseSensitive: false),
  'ro': RegExp(r'\bpisic', caseSensitive: false),
  'pl': RegExp(r'\bkot(a|y|ów|em|u|ie)?\b', caseSensitive: false),
};

/// True when [clue] counts anyone, so that a mouse in the silent place
/// may be among those it counts. A look or a sex never counts it
/// (`Selector.matches`, GEN-059): "other cat with glasses" is right.
///
/// More is not among them since 2026-12-08 (owner, the en-US book review):
/// "Count the cats and the mouse. The total in ..." names the cats and the
/// mouse apart, so the mouse is counted as itself, not as a cat. Nor a
/// count of nought since 2026-12-09 (owner, R29): "No cat was on a towel,
/// and the sardine tin wasn't there either." names the mouse apart too.
bool countsAnyone(Clue clue) => switch (clue) {
  Count(:final int count, :final CellTest test)
      when count == 0 && test is! Not =>
    false,
  Count() || AllOthers() => true,
  Others(:final Selector who) ||
  Group(:final Selector who) => who.gender == null && who.trait == null,
  Negated(:final Clue inner) => countsAnyone(inner),
  _ => false,
};

void main() {
  tearDown(dropTestWordings);

  for (final language in <Language>{Language.enGb, ...languagesToTest()}) {
    final code = language.code;
    final people = peopleWords[language.languageCode]!;
    final cat = catWords[language.languageCode]!;

    test('[$code] the cats and the Christmas cast are never men, women or '
        'people, and anyone counted with the mouse is no cat', () {
      final w = speak(language);
      var read = 0;
      void check(String line, String where) {
        final plain = plainText(line);
        expect(people.hasMatch(plain), isFalse, reason: '$where: "$plain"');
        read++;
      }

      final everyday = <CaseDef>[
        for (final pack in casePacks.values) ...pack.map(parseCase),
      ];
      final christmas = christmasPackCases.map(parseCase).toList();
      for (final (List<CaseDef> cases, Mode mode) in <(List<CaseDef>, Mode)>[
        (everyday, Mode.cat),
        (christmas, Mode.christmas),
      ]) {
        for (final c in cases) {
          final mouse = mode == Mode.cat && findOf(c, mode).named;
          for (final clue in <Clue>[...c.clues, ...c.extras]) {
            final line = w.clue(c, clue, mode);
            final where = '$code ${c.id} ${mode.name}';
            check(line, where);
            if (mouse && countsAnyone(clue)) {
              expect(
                cat.hasMatch(plainText(line)),
                isFalse,
                reason: '$where counts the mouse as a cat: "$line"',
              );
            }
          }
          for (final rule in w.rules(c, mode)) {
            check(rule, '$code ${c.id} ${mode.name} rule');
          }
          check(w.silentLine(c, mode), '$code ${c.id} card');
          check(w.solvedLine(c, c.solution!, mode), '$code ${c.id} solved');
          check(
            w.packLine(c.setting, '5x5', c.people.length, mode),
            '$code ${c.id} list',
          );
        }
      }
      for (final mode in <Mode>[Mode.cat, Mode.christmas]) {
        for (final term in glossary) {
          check(w.termText(term.id, mode), '$code glossary ${term.id}');
        }
        for (final lesson in lessons) {
          if (mode == Mode.christmas && !lesson.atChristmas) continue;
          final c = lessonCase(lesson, mode);
          final where = '$code ${c.id} ${mode.name}';
          check(lessonText(lesson.teaches, c, mode), '$where teaches');
          for (final step in lesson.steps) {
            check(lessonText(step.title, c, mode), '$where "${step.title}"');
            check(lessonText(step.text, c, mode), '$where "${step.title}"');
          }
        }
        check(w.howToPlay(mode).join(' '), '$code how to play');
      }
      expect(read, greaterThan(10000));
    });
  }
}
