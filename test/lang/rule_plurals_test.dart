// A rule line that names a kind of object says it in the plural when the
// case has two or more objects of that kind, each counted once however many
// squares it covers (owner, 2026-12-07, problem 127: "Should use plural if
// more than one, i.e 'potted plants'"): the cats' climbing line (GEN-073)
// and the line of a Christmas rule (GEN-071), in every language.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/de/de_names.dart';
import 'package:ruby/engine/lang/en/en_statements.dart';
import 'package:ruby/engine/lang/es/es_names.dart';
import 'package:ruby/engine/lang/fr/fr_names.dart';
import 'package:ruby/engine/lang/it/it_names.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/pl/pl_grammar.dart';
import 'package:ruby/engine/lang/pl/pl_objects.dart';
import 'package:ruby/engine/lang/pl/pl_plurals.dart';
import 'package:ruby/engine/lang/pt/pt_names.dart';
import 'package:ruby/engine/lang/pt/pt_names_pt.dart';
import 'package:ruby/engine/lang/ro/ro_names.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';

/// A Cats case at home with [plants] potted plants, the one kind closed
/// to a cat, so the line is "... every object except the potted plant(s).".
String home(int plants) =>
    'case cat-test-001\n'
    'title The Quiet Kitchen\n'
    'setting home\n'
    'area K Kitchen\narea G Garden\n'
    'kind c sit stool\nkind t block small table\nkind p block plant\n'
    'grid Home 4 4\n'
    'Kc. Kt. K.. G..\n'
    'K.. K.. K.. G..\n'
    'Kp. K.. ${plants > 1 ? 'Kp.' : 'K..'} G..\n'
    'K.. K.. K.. G..\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent D Dan m\n'
    'climb t\n'
    'clue A is on c\n';

/// A small Christmas case in the Cabin with [sleighs] sleighs in the yard,
/// the reindeer kept to the yard and off the sleigh.
String cabin(int sleighs) =>
    'case christmas-tutorial-001\n'
    'title The Missing Present in the Snowy Yard\n'
    'setting cabin\nlost present\n'
    'area A Parlour\narea B Snowy Yard\narea C Kitchen\n'
    'kind f block fireplace\nkind s sit sleigh\nkind l block lantern\n'
    'kind j block kitchen worktop\n'
    'grid Cabin 4 4\n'
    'B.. A.. A.. C..\n${sleighs > 1 ? 'Bs.' : 'Bl.'} B.. Af. C..\n'
    'Bs. Bl. C.. C..\nC.. C.. Cj1 Cj1\n'
    'person B Blitzen m\nperson J Juniper f\nperson M Mrs_Claus f\n'
    'silent ? Present m\n'
    'barred animals B A C off s\n'
    'clue B is row 2\nclue J is in A\nclue M is beside j\n';

/// The words a rule line of [lang] may write for object [key], in the
/// plural when [plural]: the language's own tables, read directly, so
/// the test does not ask the code it checks.
Set<String> forms(Language lang, String key, {required bool plural}) {
  final w = wordings[lang]!;
  switch (lang) {
    case Language.enGb || Language.enUs:
      final one = w.name(NameKind.object, key);
      return <String>{if (plural) enPlural(one) else one};
    case Language.de:
      final n = (plural ? dePlurals[key] : null) ?? deObjects[key]!;
      return <String>{n.words(DeCase.dat, DeDet.def)};
    case Language.es:
      return <String>{
        ((plural ? esPlurals[key] : null) ?? esObjects[key]!).word,
      };
    case Language.fr:
      return <String>{
        ((plural ? frPlurals[key] : null) ?? frObjects[key]!).word,
      };
    case Language.it:
      return <String>{
        ((plural ? itPlurals[key] : null) ?? itObjects[key]!).word,
      };
    case Language.pl:
      final t = (plural ? plPlurals[key] : null) ?? plObjects[key]!;
      return <String>{t.nom, t.gen, t.acc, ?t.loc};
    case Language.ptBr:
      return <String>{((plural ? brPlurals[key] : null) ?? brObjects[key]!).$1};
    case Language.ptPt:
      final mine = ptObjects.containsKey(key);
      final many = !plural ? null : (mine ? ptPlurals[key] : brPlurals[key]);
      return <String>{(many ?? ptObjects[key] ?? brObjects[key]!).$1};
    case Language.ro:
      final n = (plural ? roPlurals[key] : null) ?? roObjects[key]!;
      return <String>{n.sg, n.def};
  }
}

/// [s] as plain words: no marks, the typographic spaces and apostrophe
/// of French and Polish made plain.
String plain(String s) =>
    plainText(s).replaceAll(' ', ' ').replaceAll(' ', ' ').replaceAll('’', "'");

/// The kinds a rule line can name in a shipped place: every object a cat
/// cannot simply sit on in a place of Cats mode (a furniture top, or one
/// closed to cats), and every seat or vehicle of a Christmas place but the
/// ground-like ones (GEN-071, GEN-073).
Set<String> nameable() => <String>{
  for (final s in catSettings)
    for (final k in s.kinds)
      if (!catKind(k).sit) k.name,
  for (final s in christmasSettings)
    for (final k in s.kinds)
      if (k.sit && (k.vehicle || !reindeerGround.contains(k.name))) k.name,
};

void main() {
  final en = wordings[Language.enGb]!;
  final ro = wordings[Language.ro]!;

  test('GEN-102 GEN-073 the cats line names two potted plants in the '
      'plural, '
      'one in the singular', () {
    final two = parseCase(home(2));
    final one = parseCase(home(1));
    expect(
      plain(en.catsClimbLine(two)),
      'Cats can sit on every object except the potted plants.',
    );
    expect(
      plain(en.catsClimbLine(one)),
      'Cats can sit on every object except the potted plant.',
    );
    expect(
      plain(ro.catsClimbLine(two)),
      'Pisicile pot sta pe orice obiect, în afară de plantele în ghivece.',
    );
    expect(
      plain(ro.catsClimbLine(one)),
      'Pisicile pot sta pe orice obiect, în afară de planta în ghiveci.',
    );
  });

  test('GEN-071 the reindeer line names two sleighs in the plural, '
      'one in the singular', () {
    final two = parseCase(cabin(2));
    final one = parseCase(cabin(1));
    String line(Language l, CaseDef c) =>
        plain(wordings[l]!.barredRule(c, c.barred.single, Mode.christmas));
    expect(
      line(Language.enGb, two),
      'Reindeer stay only in the Yard, never on the sleighs.',
    );
    expect(
      line(Language.enGb, one),
      'Reindeer stay only in the Yard, never on the sleigh.',
    );
    expect(
      line(Language.ro, two),
      'Renii stau doar în curte, niciodată pe sănii.',
    );
    expect(
      line(Language.ro, one),
      'Renii stau doar în curte, niciodată pe sanie.',
    );
  });

  test('GEN-071 GEN-073 every kind a rule line can name has a plural in '
      'every language', () {
    final missing = <String>[];
    for (final key in nameable()) {
      for (final lang in Language.values) {
        final one = forms(lang, key, plural: false);
        final many = forms(lang, key, plural: true);
        // A noun said only in the plural, or a mass noun the table keeps
        // singular, is the same in both; anything else must change.
        final keeps = switch (lang) {
          Language.enGb || Language.enUs =>
            enPlurals.contains(wordings[lang]!.name(NameKind.object, key)) ||
                enIrregularPlurals.containsKey(
                  wordings[lang]!.name(NameKind.object, key),
                ),
          Language.de => deObjects[key]!.plural || dePlurals.containsKey(key),
          Language.es => esObjects[key]!.plural || esPlurals.containsKey(key),
          Language.fr => frObjects[key]!.plural || frPlurals.containsKey(key),
          Language.it => itObjects[key]!.plural || itPlurals.containsKey(key),
          Language.pl =>
            plObjects[key]!.g == G.pn || plPlurals.containsKey(key),
          Language.ptBr =>
            brObjects[key]!.$2.endsWith('p') || brPlurals.containsKey(key),
          Language.ptPt =>
            ptObjects.containsKey(key)
                ? ptObjects[key]!.$2.endsWith('p') || ptPlurals.containsKey(key)
                : brObjects[key]!.$2.endsWith('p') ||
                      brPlurals.containsKey(key),
          Language.ro => roObjects[key]!.plural || roPlurals.containsKey(key),
        };
        if (!keeps && one.intersection(many).length == one.length) {
          missing.add('${lang.name} $key');
        }
      }
    }
    expect(missing, isEmpty);
  });

  test('GEN-071 GEN-073 every pack case, every language: a kind with two '
      'or more objects is plural in its rule line, one is singular', () {
    final all = <String>[
      for (final pack in casePacks.values) ...pack,
      ...catPackCases,
      ...christmasPackCases,
    ];
    var plurals = 0;
    var singulars = 0;
    final wrong = <String>[];
    for (final text in all) {
      final c = parseCase(text);
      final lines = <(Language, String, List<int>)>[];
      // The cats' sitting line, of the Cats pack only (GEN-102).
      final climb = catPackCases.contains(text)
          ? catsNoSitKinds(c)
          : const <int>[];
      for (final lang in Language.values) {
        final w = wordings[lang]!;
        if (climb.isNotEmpty) lines.add((lang, w.catsClimbLine(c), climb));
        for (final b in c.barred) {
          final kinds = barredLine(c, b).kinds;
          if (kinds.isEmpty) continue;
          lines.add((lang, w.barredRule(c, b, Mode.christmas), kinds));
        }
      }
      for (final (lang, said, kinds) in lines) {
        final words = plain(said);
        for (final k in kinds) {
          final several = objectCount(c, k) > 1;
          several ? plurals++ : singulars++;
          final want = forms(lang, c.kinds[k].name, plural: several);
          if (!want.any(words.contains)) {
            wrong.add('${c.id} ${lang.name} ${c.kinds[k].name}: $words');
          }
        }
      }
    }
    expect(wrong, isEmpty);
    expect(plurals, greaterThan(0));
    expect(singulars, greaterThan(0));
  });
}
