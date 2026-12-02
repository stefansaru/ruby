// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): the
// fallbacks and the rarely used forms of the eight languages that the
// catalogue-driven tests do not reach. The words asserted are what the
// languages say today; they are pinned, not proposed.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/es/es.dart';
import 'package:ruby/engine/lang/fr/fr.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/pl/pl.dart';
import 'package:ruby/engine/lang/pl/pl_grammar.dart';
import 'package:ruby/engine/lang/ro/ro.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';

void main() {
  // Lesson 1: Anna (f) and Ben (m).
  final c = parseCase(lessons.first.text);
  final anna = c.people[0];
  final ben = c.people[1];

  test('a name a language does not know is said by its English key, in '
      'every form of every kind', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final kind in NameKind.values) {
        final forms = w.forms(kind, 'Zzq');
        expect(forms, isNotEmpty, reason: '${language.code} $kind');
        for (final said in forms.values) {
          expect(said, contains('Zzq'), reason: '${language.code} $kind');
        }
      }
    }
  });

  test('French: a title of words it does not know stays English', () {
    expect(const WordingFr().titleFrom('Zzq', 'Yyq'), 'The Zzq Yyq');
  });

  test('the forms of a lesson person: French agrees with her or him', () {
    final fr = wordingOf(Language.fr) as WordingBase;
    final forms = <String?, (String, String)>{
      null: ('Anna', 'Ben'),
      'de': ("d'Anna", 'de Ben'),
      'que': ("qu'Anna", 'que Ben'),
      'e': ('e', ''),
      'il': ('elle', 'il'),
      'Il': ('Elle', 'Il'),
      'le': ('la', 'le'),
      'lui': ('elle', 'lui'),
      'seul': ('seule', 'seul'),
      'leSeul': ('la seule', 'le seul'),
      // A form French does not have is the name.
      'qq': ('Anna', 'Ben'),
    };
    forms.forEach((String? form, (String, String) said) {
      expect(fr.personForm(anna, form), said.$1, reason: '$form');
      expect(fr.personForm(ben, form), said.$2, reason: '$form');
    });
  });

  test('the forms of a lesson person: Polish declines the name', () {
    final pl = wordingOf(Language.pl) as WordingBase;
    final forms = <String?, (String, String)>{
      null: ('Anna', 'Ben'),
      'gen': ('Anny', 'Bena'),
      'dat': ('Annie', 'Benowi'),
      'acc': ('Annę', 'Bena'),
      'ins': ('Anną', 'Benem'),
      'loc': ('Annie', 'Benie'),
      'qq': ('Anna', 'Ben'),
    };
    forms.forEach((String? form, (String, String) said) {
      expect(pl.personForm(anna, form), said.$1, reason: '$form');
      expect(pl.personForm(ben, form), said.$2, reason: '$form');
    });
  });

  test('the forms of a lesson person: Romanian marks a form it does not '
      'have, so the lesson check sees it', () {
    final ro = wordingOf(Language.ro) as WordingBase;
    expect(ro.personForm(anna, 'gen'), 'Annei');
    expect(ro.personForm(ben, 'gen'), 'lui Ben');
    expect(ro.personForm(ben, 'dat'), '{?dat}');
  });

  test('the silent piece of a lesson in every form French and Spanish give '
      'it, in each story', () {
    String? say(Language l, String? form, Mode mode) {
      final lc = lessonCase(lessonsFor(mode).first, mode);
      return wordingOf(l).lessonWord('V', form, lc, mode);
    }

    final fr = <String?, List<String>>{
      // The ruby (2026-12-02; a victim until then), the mouse, a present.
      null: <String>['le rubis', 'la souris', 'le cadeau'],
      'de': <String>['du rubis', 'de la souris', 'du cadeau'],
      'a': <String>['au rubis', 'à la souris', 'au cadeau'],
      'e': <String>['', 'e', ''],
      'il': <String>['il', 'elle', 'il'],
      'Il': <String>['Il', 'Elle', 'Il'],
      'le': <String>['le', 'la', 'le'],
    };
    fr.forEach((String? form, List<String> said) {
      for (var m = 0; m < Mode.values.length; m++) {
        expect(
          say(Language.fr, form, Mode.values[m]),
          said[m],
          reason: '$form',
        );
      }
    });
    expect(say(Language.fr, 'qq', Mode.detective), isNull);
    expect(
      <String?>[for (final mode in Mode.values) say(Language.es, 'a', mode)],
      <String>['al rubí', 'al ratón', 'al regalo'],
    );
    expect(
      <String?>[for (final mode in Mode.values) say(Language.ptBr, 'a', mode)],
      <String>['ao rubi', 'ao ratinho', 'ao presente'],
    );
  });

  test('a thing a language has no word for keeps its English name', () {
    const odd = Find('zz', 'odd thing', 'lost', 'found');
    expect(const WordingFr().findEntry(odd).noun.word, 'odd thing');
    expect(const WordingEs().findWords(odd).noun.word, 'zz');
    expect(const WordingPl().findNoun(odd).nom, 'odd thing');
    expect(const WordingRo().thingOf(odd).noun.sg, 'zz');
  });

  test('Polish "z" or "ze" before sz and rz looks at the letter after', () {
    expect(zPrep('szklanka'), 'ze');
    expect(zPrep('szalik'), 'z');
    expect(zPrep('rzeka'), 'z');
  });

  test('a capital goes after the marks and the link in front of a '
      'sentence', () {
    expect(const WordingEs().cap('**no** estaba'), '**No** estaba');
    expect(
      const WordingEs().cap('[[general|no]] estaba'),
      '[[general|No]] estaba',
    );
    // A link that is never closed is left as it is.
    expect(const WordingEs().cap('[[no'), '[[no');
    expect(
      const WordingRo().upFirst('[[general|nu]] era'),
      '[[general|Nu]] era',
    );
  });
}
