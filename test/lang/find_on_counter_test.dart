// The found object lies ON a counter where staff stand, never "behind" it
// (owner, 2026-12-13, input/solved_on_counter.png: the solved line said
// "Dan found the painting behind the checkout counter in the Cafe"):
// "behind" stays only for a person on such a counter's square (GEN-099).
// Every language, over every pack case whose find lies on one.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';

String plain(String s) => stripLinks(s).replaceAll('**', '');

/// The word each language uses for "behind" a staff counter.
final Map<Language, RegExp> _behind = <Language, RegExp>{
  Language.enGb: RegExp(r'\bbehind\b'),
  Language.enUs: RegExp(r'\bbehind\b'),
  Language.de: RegExp(r'\bhinter'),
  Language.fr: RegExp('derrière'),
  Language.es: RegExp('detrás'),
  Language.it: RegExp(r'\bdietro\b'),
  Language.ptBr: RegExp(r'\batrás\b'),
  Language.ptPt: RegExp(r'\batrás\b'),
  Language.ro: RegExp('în spatele'),
  Language.pl: RegExp(r'\bza\b'),
};

void main() {
  test('GEN-099 the solved line puts the find on a staff counter, never '
      'behind it, in every language', () {
    var seen = 0;
    for (final (mode, pack) in <(Mode, List<String>)>[
      for (final p in casePacks.values) (Mode.detective, p),
      (Mode.christmas, christmasPackCases),
      (Mode.cat, catPackCases),
    ]) {
      for (final text in pack) {
        if (!text.contains(' behind ')) continue;
        final c = parseCase(text);
        final pos = c.solution;
        if (pos == null) continue;
        final at = c.cells[pos[c.silent]];
        if (at.kind < 0 || !c.kinds[at.kind].behind) continue;
        seen++;
        for (final MapEntry(key: lang, value: behind) in _behind.entries) {
          final line = plain(wordings[lang]!.solvedLine(c, pos, mode));
          expect(
            behind.hasMatch(line),
            isFalse,
            reason: '$lang ${c.id}: $line',
          );
        }
        final en = plain(wordings[Language.enGb]!.solvedLine(c, pos, mode));
        expect(en, contains(' on '), reason: en);
      }
    }
    expect(seen, greaterThan(0));
  });
}
