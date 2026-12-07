// GEN-060 (amended 2026-12-07): nothing in the game is stolen, in any
// language. The owner's ruling on problems 109 and 110: Detective mode says
// "lost" and "found" where it said "stolen", "took" and "thief", "This
// shifts the game perspective over on a more positive side." The words are
// read the way a player reads them: through each language's wording, case
// by case, mode by mode.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/services/translation.dart' show shippedTellings;

/// The words of a theft, per language: whole words, in any case. A letter
/// on either side makes no match, so "envolé" (fr "Vanishing") is no
/// "volé". The lists are the words each language said until 2026-12-07,
/// and their near forms.
final Map<Language, RegExp> theftWords = <Language, RegExp>{
  for (final l in Language.values)
    l: _words(switch (l) {
      Language.enGb || Language.enUs => <String>[
        'stolen', 'steal', 'steals', 'stealing', 'stole', 'thief', 'thieves',
        'theft', 'took', 'robbed', 'robber', 'robbery', //
      ],
      Language.fr => <String>[
        'volé', 'volée', 'volés', 'volées', 'voler', 'voleur', 'voleurs',
        'voleuse', 'dérobé', 'dérobée', 'a pris', //
      ],
      // German (2026-12-07, owner: "please translate to German and
      // Italian"): never a theft from the start.
      Language.de => <String>[
        r'gestohlen\p{L}*', r'stehl\p{L}*', r'stahl\p{L}*', 'stiehlt',
        r'dieb\p{L}*', r'diebstahl\p{L}*', r'geklaut\p{L}*', r'klau\p{L}*',
        r'geraubt\p{L}*', r'raub\p{L}*', r'täter\p{L}*', 'hat genommen',
        'mitgenommen', //
      ],
      Language.pl => <String>[
        r'skradzion\p{L}*', 'skradziono', r'złodziej\p{L}*', r'ukradł\p{L}*',
        r'kradzież\p{L}*', r'zabrał\p{L}*', //
      ],
      Language.ptBr || Language.ptPt => <String>[
        'roubad[oa]s?', 'roubou', 'roubo', 'ladrão', 'ladra', 'ladrões',
        'pegou', 'levou', //
      ],
      Language.ro => <String>[
        r'furat\p{L}*', 'furt', r'hoț\p{L}*', r'hoaț\p{L}*', 'a luat', //
      ],
      Language.es => <String>[
        'robad[oa]s?', 'robó', 'robo', r'ladr[oó]n\p{L}*', 'se llevó', //
      ],
      // Italian (2026-12-07, owner: "please translate to German and
      // Italian"): never a theft from the start.
      Language.it => <String>[
        'rubat[oaie]', r'rub[ao]\p{L}*', 'rubare', r'ladr[oaie]\p{L}*',
        'rubò', 'furto', 'furti', r'derubat\p{L}*', 'ha preso',
        'ha portato via', //
      ],
    }),
};

RegExp _words(List<String> words) => RegExp(
  '(?<!\\p{L})(${words.join('|')})(?!\\p{L})',
  caseSensitive: false,
  unicode: true,
);

/// The theft words of [language] in [said], or an empty list.
List<String> theftIn(Language language, String said) => <String>[
  for (final m in theftWords[language]!.allMatches(said)) m.group(0)!,
];

void main() {
  tearDown(() => setLanguage(Language.enGb));

  void scan(Language l, List<String> found, String where, String said) {
    final words = theftIn(l, said);
    if (words.isNotEmpty) {
      found.add('${l.name} $where: ${words.join(', ')}: $said');
    }
  }

  test('GEN-060 the theft scan finds the words of every language and leaves '
      'their near words alone', () {
    expect(
      theftIn(Language.enGb, 'The stolen ruby. Ben took it.'),
      hasLength(2),
    );
    expect(theftIn(Language.enGb, 'The lost ruby. Ben found it.'), isEmpty);
    expect(theftIn(Language.fr, 'Le rubis volé.'), <String>['volé']);
    expect(theftIn(Language.fr, 'Le Rubis envolé.'), isEmpty);
    expect(theftIn(Language.pl, 'Skradziony rubin.'), hasLength(1));
    expect(theftIn(Language.pl, 'Zagubiony rubin.'), isEmpty);
    expect(theftIn(Language.ptBr, 'O rubi roubado.'), hasLength(1));
    expect(theftIn(Language.ro, 'Hoțul a luat rubinul furat.'), hasLength(3));
    expect(theftIn(Language.ro, 'Cel care a găsit rubinul pierdut.'), isEmpty);
    expect(
      theftIn(Language.es, 'El ladrón se llevó el rubí robado.'),
      hasLength(3),
    );
    expect(theftIn(Language.es, 'Quien encontró el rubí perdido.'), isEmpty);
    expect(
      theftIn(Language.de, 'Der Dieb hat den Rubin gestohlen und geklaut.'),
      hasLength(3),
    );
    expect(
      theftIn(Language.de, 'Wer hat den verlorenen Rubin gefunden?'),
      isEmpty,
    );
    expect(
      theftIn(Language.it, 'Il ladro ha preso il rubino rubato: un furto.'),
      hasLength(4),
    );
    expect(
      theftIn(Language.it, 'Chi ha trovato il rubino perso? Il rubinetto.'),
      isEmpty,
    );
  });

  test('GEN-060 no theft in any language: the catalogue of every sentence '
      'shape, How to play, the rules sheet, the glossary, the finds and the '
      'title words', () {
    final found = <String>[];
    for (final l in Language.values) {
      final w = wordingOf(l);
      for (final s in catalogue()) {
        scan(l, found, '${s.group} ${s.kind} ${s.form}', s.say(w));
      }
      for (final mode in Mode.values) {
        for (final line in w.howToPlay(mode)) {
          scan(l, found, 'howToPlay ${mode.name}', line);
        }
        for (final (line, _) in w.modeRules(mode)) {
          scan(l, found, 'modeRules ${mode.name}', line);
        }
        for (final term in glossary) {
          scan(l, found, 'glossary ${term.id}', w.termTitle(term.id));
          scan(
            l,
            found,
            'glossary ${term.id} ${mode.name}',
            w.termText(term.id, mode),
          );
        }
      }
      for (final f in <Find>[...detectiveFinds, ...catFinds]) {
        scan(l, found, 'find ${f.key}', w.name(NameKind.find, f.key));
      }
      for (final a in <String>{
        ...titleAdjectives,
        ...christmasTitleAdjectives,
        ...catTitleAdjectives,
      }) {
        if (!w.knows(NameKind.titleAdjective, a)) continue;
        scan(l, found, 'title word $a', w.name(NameKind.titleAdjective, a));
      }
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });

  test('GEN-060 no theft in any language: every shipped case and lesson, in '
      'every story it is told in: the card, the solved line, the title, the '
      'rules and the hint of the silent rule', () {
    final found = <String>[];
    // "Only one person found the ruby, so ..." (took until 2026-12-07).
    final silentStep = LogicStep(Technique.counting, clue: silentRule);
    for (final (c, mode) in shippedTellings()) {
      for (final l in Language.values) {
        final w = wordingOf(l);
        final where = '${c.id} ${mode.name}';
        scan(l, found, '$where card', w.silentLine(c, mode));
        scan(l, found, '$where solved', w.solvedLine(c, c.solution!, mode));
        scan(l, found, '$where title', w.caseTitle(c.id, c.title));
        scan(l, found, '$where name', w.pieceTitle(c, c.silent, mode));
        for (final rule in w.rules(c, mode)) {
          scan(l, found, '$where rule', rule);
        }
        scan(l, found, '$where hint', w.step(c, silentStep, mode, null));
      }
      if (found.length > 20) break;
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });

  test('GEN-060 no theft in any language: the lessons, every line in every '
      'telling', () {
    final found = <String>[];
    for (final l in Language.values) {
      setLanguage(l);
      for (final mode in Mode.values) {
        for (final lesson in lessonsFor(mode)) {
          final c = lessonCase(lesson, mode);
          final where = '${c.id} ${mode.name}';
          scan(l, found, where, lessonText(lesson.teaches, c, mode));
          for (final step in lesson.steps) {
            scan(l, found, where, lessonText(step.title, c, mode));
            scan(l, found, where, lessonText(step.text, c, mode));
          }
        }
      }
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });
}
