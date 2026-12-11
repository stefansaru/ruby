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
/// confusion; a new pair fails the test. The pairs of the bench, table,
/// counter, sofa, desk, rug, lamp, seat and rock left it on 2026-12-11, when
/// those nine were renamed (owner: "rename 'bench' to
/// 'somethingsomething_bench' e.g. 'garden_bench' in order to avoid having
/// vague objects"): the garden bench, small table, sales counter, two-seat
/// sofa, school desk, round rug, street lamp, train seat and small rock.
const Map<String, Set<String>> waitingForTheOwner = <String, Set<String>>{
  // Italian (2026-12-07, agent draft, TODO 142): the same one-thing-in-two-
  // sizes pairs as every language, nothing else.
  'it': <String>{'cat tree / tree', 'fallen tree / tree'},
  'en-GB': <String>{
    'apple tree / tree',
    'bed / cat bed',
    'bed / flower bed',
    'cat tree / tree',
    'fallen tree / tree',
    'log / log pile',
    'pine tree / tree',
  },
  'en-US': <String>{
    'apple tree / tree',
    'bed / cat bed',
    'bed / flower bed',
    'cat tree / tree',
    'chair / sunbed',
    'fallen tree / tree',
    'log / log pile',
    'pine tree / tree',
  },
  // German (agent draft, 2026-12-07): the size and shape pairs every
  // language has; German joins most others into one word ("Ecksofa",
  // "Esstisch", "Läufer"), so they are not alike.
  'de': <String>{'fallen tree / tree'},
  'fr': <String>{
    'basket / cat bed',
    'cat tree / tree',
    'fallen tree / tree',
    'sledge / toboggan',
    // The toy rack, the owner's word (2026-12-06, TODO 261: "Allow, as in Romanian").
    'drying rack / shelf',
  },
  'pl': <String>{
    'ball basket / bin',
    'crate / feed bin',
    'fallen tree / tree',
    // The toboggan "drewniane sanki" since 2026-12-06 (owner's ruling on
    // the name review: "tobogan" reads as a slide); the review keeps the
    // pair with this list, as French "luge en bois" and Spanish "trineo de
    // madera".
    'sledge / toboggan',
    'seesaw / swing',
    // The toy rack, the owner's word (2026-12-06, TODO 261: "Allow, as in Romanian").
    'drying rack / shelf',
  },
  'pt-BR': <String>{
    'beach grass / dune',
    'fallen tree / tree',
    'fence / hedge',
    'plant / vase',
    // The toboggan "trenó de madeira" since 2026-12-06 (owner's ruling on
    // the name review: "tobogã" is a slide in Brazil), as Spanish.
    'sleigh / toboggan',
  },
  'pt-PT': <String>{
    'beach grass / dune',
    'bin / crate',
    'fallen tree / tree',
    // As Brazil's (2026-12-06).
    'sleigh / toboggan',
  },
  'ro': <String>{
    'basket / bin',
    'bookshelf / shelf',
    'cat tree / tree',
    'crate / feed bin',
    'fallen tree / tree',
    'fence / hedge',
    'sleigh / toboggan',
    // The owner's own names, the overlap allowed (2026-12-06, TODO 261).
    'bank teller counter / service counter',
    'camp chair / chair',
    'drying rack / shelf',
  },
  'es': <String>{
    'beach grass / dune',
    'bed / cat bed',
    // 'cardboard box / crate' left on 2026-12-08: the crate is "cajón de
    // madera" (a tester's question, decided under the owner's permission).
    'cat tree / tree',
    'fallen tree / tree',
    'sledge / sleigh',
    'sleigh / toboggan',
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
