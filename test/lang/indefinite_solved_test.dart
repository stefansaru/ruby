// The solved line and the hints say "a" for one of two (owner, 2026-12-13
// 11:18, input/solved_a_hatch.png: "... found the ring on [a] hatch ..."
// because there are more than one hatches"): as the statements do
// (GEN-074), in every language; the one of its kind keeps "the".
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/story.dart';

/// Two stools (squares 0 and 1), one round rug (square 2).
const String _home = '''
case test-a-stool
setting home
area K Kitchen
area G Garden
kind c sit stool
kind r sit round rug
kind t block small table
grid Home 4 4
Kc. Kc. Kr. G..
K.. K.. K.. G..
K.. Kt. K.. G..
K.. K.. K.. G..
person A Anna f
person B Ben m
person C Cora f
silent D Dan m
clue A is in K
''';

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final c = parseCase(_home);
  int kind(String name) => c.kinds.indexWhere((ObjectKind k) => k.name == name);
  final stool = kind('stool');
  final rug = kind('round rug');
  // Anna alone with Dan's thing in the Kitchen, Ben and Cora in the Garden.
  final onStool = <int>[4, 11, 15, 1];
  final onRug = <int>[4, 11, 15, 2];

  /// What each language says before the object for one of two on the
  /// solved line, and what it says for the one of its kind.
  const solved = <Language, (String, String)>{
    Language.enGb: ('on a stool', 'on the round rug'),
    Language.enUs: ('on a stool', 'on the round rug'),
    Language.de: ('auf einem Hocker', 'auf dem runden Teppich'),
    Language.fr: ('sur un tabouret', 'sur le tapis rond'),
    Language.es: ('sobre un taburete', 'sobre la alfombra redonda'),
    Language.it: ('su uno sgabello', 'sul tappeto rotondo'),
    Language.ptBr: ('em um banquinho', 'no tapete redondo'),
    Language.ptPt: ('num banquinho', 'no tapete redondo'),
    Language.ro: ('pe un taburet', 'pe covorul rotund'),
  };

  test(
    'GEN-074 the solved line says "a" for one of two, "the" for the one',
    () {
      expect(objectCount(c, stool), 2);
      expect(objectCount(c, rug), 1);
      for (final MapEntry(key: lang, value: (two, one)) in solved.entries) {
        final w = wordings[lang]!;
        final a = plain(w.solvedLine(c, onStool, Mode.detective));
        final the = plain(w.solvedLine(c, onRug, Mode.detective));
        expect(a, contains(two), reason: '$lang: $a');
        expect(the, contains(one), reason: '$lang: $the');
      }
      expect(
        plain(wordings[Language.enGb]!.solvedLine(c, onStool, Mode.detective)),
        'Anna found the ruby on a stool in the Kitchen.',
      );
    },
  );

  test('GEN-074 the hint "on is not beside" says "a" for one of two', () {
    final en = wordings[Language.enGb]!;
    expect(
      plain(en.hintOnNotBeside(c, 1, stool, Mode.detective)),
      startsWith('A stool stands on column 2, row 1'),
    );
    expect(
      plain(en.hintOnNotBeside(c, 2, rug, Mode.detective)),
      startsWith('The round rug stands on column 3, row 1'),
    );
    // What each language says of one of two stools in that hint.
    const two = <Language, String>{
      Language.fr: 'Un tabouret est sur la case',
      Language.de: 'steht ein Hocker.',
      Language.it: "c'è uno sgabello:",
      Language.ptBr: 'tem um banquinho:',
      Language.ptPt: 'tem um banquinho:',
      Language.ro: 'Un taburet se află',
      Language.es: 'tiene un taburete:',
    };
    for (final MapEntry(key: lang, value: words) in two.entries) {
      final line = plain(
        wordings[lang]!.hintOnNotBeside(c, 1, stool, Mode.detective),
      );
      expect(line, contains(words), reason: '$lang: $line');
    }
  });

  test('GEN-074 over the packs: a find on one of two never says "the"', () {
    final en = wordings[Language.enGb]!;
    var seen = 0;
    for (final pack in casePacks.values) {
      for (final text in pack) {
        final c = parseCase(text);
        final at = c.cells[c.solution![c.silent]];
        if (at.kind < 0 || objectCount(c, at.kind) < 2) continue;
        final name = en.name(NameKind.object, c.kinds[at.kind].name);
        final line = plain(en.solvedLine(c, c.solution!, Mode.detective));
        expect(line, isNot(contains(' the $name ')), reason: '${c.id}: $line');
        expect(
          RegExp(' (a|an|some) $name ').hasMatch(line),
          isTrue,
          reason: '${c.id}: $line',
        );
        seen++;
      }
    }
    expect(seen, greaterThan(10));
  });
}
