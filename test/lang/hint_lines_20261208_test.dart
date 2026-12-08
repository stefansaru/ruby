// The owner's rulings of 2026-12-08 on two hint lines (input/3, input/4):
// a wrong square whose reason is a chain says just "Wrong square." in every
// language (APP-GAM-015), and the crossing step reads "Wherever **Anna**
// goes, she shares a row or a column with ... So nobody else can be on
// those squares." (GEN-068).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wrong_square.dart';

import '../engine/fixtures.dart';

void main() {
  final c = parseCase(starterCase);
  final a = c.cells[5].index;
  final b = c.cells[14].index;
  LogicStep cross(int person, List<int> out) => LogicStep(
    Technique.intersection,
    person: person,
    removed: <(int, int)>[for (final x in out) (0, x)],
  );

  test('APP-GAM-015 a wrong square with no plain reason says just the head, '
      'in every language', () {
    const expected = <Language, String>{
      Language.enGb: 'Wrong square.',
      Language.enUs: 'Wrong square.',
      Language.ro: 'Căsuță greșită.',
      Language.de: 'Falsches Feld.',
      Language.fr: 'Mauvaise case.',
      Language.it: 'Casella sbagliata.',
      Language.es: 'Casilla equivocada.',
      Language.pl: 'Złe pole.',
      Language.ptBr: 'Quadrado errado.',
      Language.ptPt: 'Quadrado errado.',
    };
    expect(expected.keys.toSet(), Language.values.toSet());
    for (final e in expected.entries) {
      for (final mode in Mode.values) {
        expect(
          wordings[e.key]!.wrongSquare(c, 1, const WrongWhy.unsaid(), mode),
          e.value,
          reason: '${e.key.name} ${mode.name}',
        );
      }
    }
  });

  test("GEN-068 the crossing step: the owner's English and Romanian, with "
      'the pronoun by gender, "it" for the find', () {
    final en = wordings[Language.enGb]!;
    final ro = wordings[Language.ro]!;
    final sa = 'column ${c.cells[a].col + 1}, row ${c.cells[a].row + 1}';
    final sb = 'column ${c.cells[b].col + 1}, row ${c.cells[b].row + 1}';
    expect(
      en.step(c, cross(0, <int>[a, b]), Mode.detective, null),
      'Wherever **Anna** goes, she shares a row or a column with **$sa** '
      'and with **$sb**. So nobody else can be on those squares.',
    );
    expect(
      en.step(c, cross(1, <int>[a]), Mode.cat, null),
      'Wherever **Ben** goes, he shares a row or a column with **$sa**. So '
      'nobody else can be there.',
    );
    expect(
      en.step(c, cross(c.silent, <int>[a]), Mode.detective, null),
      startsWith('Wherever the **ruby** is, it shares a row or a column'),
    );
    final ra = 'coloana ${c.cells[a].col + 1}, rândul ${c.cells[a].row + 1}';
    final rb = 'coloana ${c.cells[b].col + 1}, rândul ${c.cells[b].row + 1}';
    expect(
      ro.step(c, cross(0, <int>[a, b]), Mode.cat, null),
      'Oriunde ar sta **Anna**, ar fi pe același rând sau pe aceeași coloană '
      'cu **$ra** și cu **$rb**. Deci nimeni altcineva nu poate sta acolo.',
    );
    expect(
      ro.step(c, cross(0, <int>[a]), Mode.detective, null),
      'Oriunde ar sta **Anna**, ar fi pe același rând sau pe aceeași coloană '
      'cu **$ra**. Deci nimeni altcineva nu poate sta acolo.',
    );
  });

  test('APP-UX-004 the card of an area is headed "Area: House" and its text '
      'says what an area is, in every language', () {
    const expected = <Language, (String, String)>{
      Language.enGb: ('Area: House', 'An area is a part of the grid'),
      Language.enUs: ('Area: House', 'An area is a part of the grid'),
      Language.ro: ('Zonă: Casă', 'O zonă este o parte a grilei'),
      Language.de: ('Bereich: Haus', 'Ein Bereich ist ein von dicken Wänden'),
      Language.fr: ('Zone : Maison', 'Une zone est une partie de la grille'),
      Language.it: ('Zona: Casa', 'Una zona è una parte della griglia'),
      Language.es: ('Zona: Casa', 'Una zona es una parte del tablero'),
      Language.pl: ('Obszar: Dom', 'Obszar to część planszy'),
      Language.ptBr: ('Área: Casa', 'Uma área é uma parte da grade'),
      Language.ptPt: ('Área: Casa', 'Uma área é uma parte da grelha'),
    };
    expect(expected.keys.toSet(), Language.values.toSet());
    for (final e in expected.entries) {
      final w = wordings[e.key]!;
      final house = w.name(NameKind.area, 'House', place: 'farm_cat');
      expect(w.areaCardTitle(house), e.value.$1, reason: e.key.name);
      for (final mode in Mode.values) {
        expect(
          w.termText('area', mode),
          startsWith(e.value.$2),
          reason: '${e.key.name} ${mode.name}',
        );
      }
    }
  });

  test('APP-UX-017 the find\'s rule line: German "der verlorene Gegenstand", '
      'Portuguese the plain verb (owner, 2026-12-08)', () {
    String findLine(Language l, Mode mode) => wordings[l]!
        .modeRules(mode)
        .map((r) => r.$1)
        .firstWhere((String s) => s.contains('mesma área'));
    expect(
      wordings[Language.de]!.modeRules(Mode.christmas).map((r) => r.$1),
      contains(
        'Die einzige Figur im selben Bereich wie der verlorene Gegenstand '
        'hat ihn gefunden.',
      ),
    );
    expect(
      findLine(Language.ptBr, Mode.detective),
      'A única pessoa na mesma área que o rubi o achou.',
    );
    expect(
      findLine(Language.ptPt, Mode.detective),
      'A única pessoa na mesma área que o rubi encontrou-o.',
    );
    expect(findLine(Language.ptBr, Mode.cat), endsWith(' o achou.'));
    expect(findLine(Language.ptPt, Mode.cat), endsWith(' encontrou-o.'));
    expect(
      findLine(Language.ptBr, Mode.christmas),
      'O único personagem na mesma área que a coisa perdida a achou.',
    );
    expect(
      findLine(Language.ptPt, Mode.christmas),
      'A única personagem na mesma área que a coisa perdida encontrou-a.',
    );
  });

  test('GEN-068 the crossing step is whole in every language, mode and '
      'piece, for one square and two', () {
    for (final language in Language.values) {
      final w = wordings[language]!;
      for (final mode in Mode.values) {
        for (final p in <int>[0, 1, c.silent]) {
          for (final out in <List<int>>[
            <int>[a],
            <int>[a, b],
          ]) {
            final line = w.step(c, cross(p, out), mode, null);
            final where = '${language.name} ${mode.name} $p ${out.length}';
            expect(line, endsWith('.'), reason: where);
            expect(line, isNot(contains('null')), reason: where);
            expect(line, isNot(contains('{')), reason: where);
            // The piece and every square, each in bold.
            expect(
              '**'.allMatches(line).length ~/ 2,
              greaterThanOrEqualTo(out.length + 1),
              reason: where,
            );
            // No longer the old "every square left for" sentence.
            expect(line.contains(':'), isFalse, reason: where);
          }
        }
      }
    }
  });
}
