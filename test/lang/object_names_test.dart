// GEN-069: no two object names one could take for the other (owner,
// 2026-12-04, problems 73 and 77: "I think bookshelf and bookcase are
// ambiguous"; in Romanian the rose bush was "trandafir" and the plain bush
// "tufiș", and "the cat was beside a bush" was read as either). Within a
// language, two kinds of one place never have the same name, and neither
// name holds the other's words in a row ("bush" in "rose bush").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/lang/lang.dart';

import '../support/languages.dart';

/// The words of [name] as a player reads them: lower case, split on
/// spaces, hyphens and apostrophes ("l'étagère", "Oiseau-jouet").
List<String> wordsOf(String name) => name
    .toLowerCase()
    .split(RegExp(r"[\s\-'’]+"))
    .where((String w) => w.isNotEmpty)
    .toList();

/// True when the words of [inner] stand, in a row, among the words of
/// [outer]: "bush" in "rose bush", not "estante" in "estantería".
bool holds(List<String> outer, List<String> inner) {
  if (inner.isEmpty || inner.length > outer.length) return false;
  for (var i = 0; i + inner.length <= outer.length; i++) {
    var all = true;
    for (var j = 0; j < inner.length; j++) {
      if (outer[i + j] != inner[j]) {
        all = false;
        break;
      }
    }
    if (all) return true;
  }
  return false;
}

/// The pairs of objects of one place whose names in [w] are alike: the
/// same ("a = b"), or one inside the other ("a / b"), by their keys in
/// order.
Set<String> alikePairs(Wording w, List<SettingDef> places) {
  final found = <String>{};
  for (final place in places) {
    final keys = <String>{
      for (final k in place.kinds) k.name,
      for (final k in place.awaited) k.name,
    }.toList()..sort();
    for (var i = 0; i < keys.length; i++) {
      for (var j = i + 1; j < keys.length; j++) {
        final a = wordsOf(w.name(NameKind.object, keys[i]));
        final b = wordsOf(w.name(NameKind.object, keys[j]));
        if (holds(a, b) || holds(b, a)) {
          final same = a.join(' ') == b.join(' ');
          found.add('${keys[i]} ${same ? '=' : '/'} ${keys[j]}');
        }
      }
    }
  }
  return found;
}

/// Pairs found on 2026-12-04 that the owner has not ruled on: listed for
/// the owner, not renamed (most are one thing in two sizes or shapes,
/// "table" and "long table"; the ruling of 2026-12-04 renamed only the
/// bookshelf, the bookcase and the bush). A pair leaves this list when its
/// names change (the test then says so) or when the owner rules it is no
/// confusion; a new pair fails the test.
const Map<String, Set<String>> waitingForTheOwner = <String, Set<String>>{
  // Italian (2026-12-07, agent draft, TODO 142): the same one-thing-in-two-
  // sizes pairs as every language, nothing else.
  'it': <String>{
    'bench / corner bench',
    'bench / long bench',
    'cat tree / tree',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'seat / seat pair table',
    'table / work table',
  },
  'en-GB': <String>{
    'apple tree / tree',
    'bar counter / counter',
    'bed / cat bed',
    'bed / flower bed',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'big rock / rock',
    'cat tree / tree',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'counter / service counter',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'log / log pile',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pine tree / tree',
    'pool table / table',
    'rock / rock pool',
    'seat / seat pair table',
    'seat pair table / table',
    'table / work table',
  },
  'en-US': <String>{
    'apple tree / tree',
    'bar counter / counter',
    'bed / cat bed',
    'bed / flower bed',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'big rock / rock',
    'cat tree / tree',
    'chair / sunbed',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'counter / service counter',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'log / log pile',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pine tree / tree',
    'pool table / table',
    'seat / seat pair table',
    'seat pair table / table',
    'table / work table',
  },
  // German (agent draft, 2026-12-07): the size and shape pairs every
  // language has; German joins most others into one word ("Ecksofa",
  // "Esstisch", "Läufer"), so they are not alike.
  'de': <String>{
    'bench / long bench',
    'fallen tree / tree',
    'long sofa / sofa',
    'long table / table',
    'seat / seat pair table',
    'seat pair table / table',
  },
  'fr': <String>{
    'bar counter / counter',
    'basket / cat bed',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'big rock / rock',
    'cat tree / tree',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'seat / seat pair table',
    'sledge / toboggan',
    'table / work table',
    // The toy rack, the owner's word (2026-12-06, TODO 261: "Allow, as in Romanian").
    'drying rack / shelf',
    // R34 (2026-12-09): the shop counter is the "comptoir-caisse", as the
    // campaign proposed, so that it is no longer the crate's "caisse"; it
    // is one more counter beside the "comptoir" (open for the owner).
    'counter / shop counter',
  },
  'pl': <String>{
    'ball basket / bin',
    'bar counter / counter',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'corner counter / counter',
    'corner desk / desk',
    'crate / feed bin',
    'dining table / table',
    'fallen tree / tree',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pool table / table',
    'seat / seat pair table',
    // The toboggan "drewniane sanki" since 2026-12-06 (owner's ruling on
    // the name review: "tobogan" reads as a slide); the review keeps the
    // pair with this list, as French "luge en bois" and Spanish "trineo de
    // madera".
    'sledge / toboggan',
    'seesaw / swing',
    'table / tool bench',
    'table / work table',
    'table / workbench',
    // The toy rack, the owner's word (2026-12-06, TODO 261: "Allow, as in Romanian").
    'drying rack / shelf',
  },
  'pt-BR': <String>{
    'bar counter / counter',
    'beach grass / dune',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    // "barranco de neve" and "torre para gatos" since 2026-12-06 (ChatGPT +
    // Gemini (second opinion)): no longer alike "banco" and "árvore".
    'bench / window seat',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'fence / hedge',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'plant / vase',
    'pool table / table',
    // The toboggan "trenó de madeira" since 2026-12-06 (owner's ruling on
    // the name review: "tobogã" is a slide in Brazil), as Spanish.
    'sleigh / toboggan',
    'table / work table',
  },
  'pt-PT': <String>{
    'bar counter / counter',
    'beach grass / dune',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    // As Brazil's (2026-12-06, ChatGPT + Gemini (second opinion)).
    'bench / window seat',
    'bin / crate',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pool table / table',
    // As Brazil's (2026-12-06).
    'sleigh / toboggan',
    'table / work table',
  },
  'ro': <String>{
    'bar counter / counter',
    'basket / bin',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'big rock / rock',
    'bookshelf / shelf',
    'cat tree / tree',
    'corner counter / counter',
    'corner desk / desk',
    'crate / feed bin',
    'dining table / table',
    'fallen tree / tree',
    'fence / hedge',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pool table / table',
    'seat / seat pair table',
    'sleigh / toboggan',
    'table / work table',
    // The owner's own names, the overlap allowed (2026-12-06, TODO 261).
    'bank teller counter / bench',
    'bank teller counter / service counter',
    'camp chair / chair',
    'drying rack / shelf',
  },
  'es': <String>{
    'beach grass / dune',
    'bed / cat bed',
    'bench / corner bench',
    'bench / long bench',
    // The park bench, placed on 2026-12-11 (owner, by multiple choice): one
    // more bench, as the long bench.
    'bench / park bench',
    'bench / window seat',
    'big rock / rock',
    // 'cardboard box / crate' left on 2026-12-08: the crate is "cajón de
    // madera" (a tester's question, decided under the owner's permission).
    'cat tree / tree',
    'corner counter / counter',
    'corner desk / desk',
    'corner sofa / sofa',
    'dining table / table',
    'driver seat / seat',
    'fallen tree / tree',
    'long rug / rug',
    'long sofa / sofa',
    'long table / table',
    'pool table / table',
    'seat / seat pair table',
    'sledge / sleigh',
    'sleigh / toboggan',
    'table / work table',
    // The toy rack, the owner's word (2026-12-06, TODO 261: "Allow, as in Romanian").
    'drying rack / shelf',
  },
};

void main() {
  tearDown(dropTestWordings);

  test('GEN-069 the check sees a name inside another, word by word', () {
    expect(holds(wordsOf('rose bush'), wordsOf('bush')), isTrue);
    expect(holds(wordsOf('small bookshelf'), wordsOf('bookcase')), isFalse);
    expect(holds(wordsOf('estantería pequeña'), wordsOf('estante')), isFalse);
    expect(holds(wordsOf('Pasăre de jucărie'), wordsOf('pasăre')), isTrue);
  });

  test('GEN-069 the renamed pairs of problems 73 and 77 are apart in every '
      'language', () {
    for (final language in languagesToTest()) {
      final w = speak(language);
      for (final (String a, String b) in <(String, String)>[
        ('bookshelf', 'bookcase'),
        ('bush', 'rose bush'),
      ]) {
        final x = wordsOf(w.name(NameKind.object, a));
        final y = wordsOf(w.name(NameKind.object, b));
        expect(x, isNot(y), reason: '${language.code} $a $b');
        expect(
          holds(x, y) || holds(y, x),
          isFalse,
          reason: '${language.code}: "$x" and "$y"',
        );
      }
    }
  });

  for (final language in languagesToTest()) {
    test('GEN-069 [${language.code}] no two objects of one place have names '
        'one could take for the other', () {
      final w = speak(language);
      final found = alikePairs(w, allSettings);
      final waiting = waitingForTheOwner[language.code] ?? const <String>{};
      String said(String pair) => pair
          .split(RegExp(' [=/] '))
          .map((String k) => '"${w.name(NameKind.object, k)}"')
          .join(' and ');
      final fresh = found.difference(waiting).toList()..sort();
      expect(
        fresh,
        isEmpty,
        reason:
            '${language.code}: alike names in one place:\n'
            '${fresh.map((String p) => '$p: ${said(p)}').join('\n')}',
      );
      // A pair the owner was waiting on that is no longer alike leaves the
      // list.
      expect(
        waiting.difference(found),
        isEmpty,
        reason: '${language.code}: no longer alike',
      );
    });
  }
}
