// The words the gameplay audit of 2026-12-12 found wrong and the agent
// fixed (output/audit_2026-12-12/audit_report.md, the "to fix" entries of
// part C): grammar and forms, no new copy.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/en/en_statements.dart';
import 'package:ruby/engine/lang/pl/pl_grammar.dart';
import 'package:ruby/engine/lang/pl/pl_objects.dart';
import 'package:ruby/engine/lang/pt/pt_names.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

void main() {
  tearDown(() => setLanguage(Language.enGb));

  test('C-01 a hint names a thing mid-sentence in lower case: "If the crown '
      'were ..., so the crown cannot be there" (expert-094)', () {
    setLanguage(Language.enGb);
    final c = parseCase(
      casePacks['expert']!.firstWhere(
        (String t) => t.contains('case expert-094\n'),
      ),
    );
    final session = CaseSession(c);
    final texts = <String>[];
    for (var guard = 0; guard <= c.people.length; guard++) {
      final h = session.hint();
      if (h == null) break;
      texts.addAll(
        hintWalk(
          c,
          session.pos,
          h,
          mode: Mode.detective,
        ).steps.map((WalkStep s) => s.text.replaceAll('**', '')),
      );
      session.place(h.person, h.cell);
    }
    final ifs = texts.where((String t) => t.startsWith('If ')).toList();
    expect(ifs, isNotEmpty);
    for (final t in texts) {
      expect(t, isNot(matches(RegExp('(If|so) The '))), reason: t);
    }
  });

  test(
    'C-02 the card of "in" names "on" too in every language that says it',
    () {
      const want = <Language, String>{
        Language.enGb: 'In / on / at',
        Language.ro: 'În / pe / la',
        Language.fr: 'Dans / sur / à',
        Language.de: 'In / auf / an',
        Language.it: 'In / su / a',
      };
      want.forEach((Language l, String title) {
        setLanguage(l);
        expect(termOf('in').title, title, reason: l.name);
      });
    },
  );

  test('C-12, C-13, C-18, C-16, C-17 a plural object is "them", "they", '
      '"some" and "the steps\'" in English', () {
    setLanguage(Language.enGb);
    expect(enPlurals, containsAll(<String>['steps', 'stalagmites']));
    expect(enPlurals, containsAll(<String>['mail sacks', 'coffee sacks']));
    expect(objectBlocks('reeds'), startsWith('They fill their square'));
    expect(objectBlocks('crate'), startsWith('It fills its square'));
    expect(objectSits('steps', mode: Mode.cat), 'A cat can be on them.');
    expect(objectSits('stool'), 'Someone can be on it.');
    expect(
      objectCovers('steps', 2, mode: Mode.cat),
      allOf(startsWith('They cover'), contains("the steps' other square")),
    );
    expect(
      objectCovers('bed', 2),
      allOf(startsWith('It covers'), endsWith('not "beside" it.')),
    );
    expect(objectCovers('steps', 2), endsWith('not "beside" them.'));
    for (final kind in <String>['mail sacks', 'coffee sacks']) {
      final w = words as WordingBase;
      expect(
        w.objectUse(ObjectUse.standOn, Mode.detective, kind),
        'People can stand on them.',
      );
    }
  });

  test('C-51, C-52 Portuguese: "umas estalagmites", "nenhumas", "numas"', () {
    expect(um(('estalagmites', 'fp')), 'umas');
    expect(um(('degraus', 'mp')), 'uns');
    expect(nenhum(('estalagmites', 'fp')), 'nenhumas');
    expect(um(('mesa', 'f')), 'uma');
    expect(nenhum(('sofá', 'm')), 'nenhum');
  });

  test('C-23 Polish: every object has its locative, "na pralce", "na '
      'kiosku", "na posągu"', () {
    plObjects.forEach((String key, Thing o) {
      expect(o.loc, isNotNull, reason: key);
      expect(o.prep, isNotNull, reason: key);
    });
    expect(plObjects['washer']!.loc, 'pralce');
    expect(plObjects['kiosk']!.loc, 'kiosku');
    expect(plObjects['statue']!.loc, 'posągu');
    setLanguage(Language.pl);
    expect(objectSits('washer', mode: Mode.cat), contains('na pralce'));
  });
}
