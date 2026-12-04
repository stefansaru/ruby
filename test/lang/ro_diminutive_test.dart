// Romanian never says the bird in the diminutive (owner, 2026-12-04,
// input/problem74.jpeg: "don't use bird diminutive at all in Romanian,
// because this sounds vulgar"). The toy bird is "pasăre de jucărie"
// ("pasărea de jucărie"), in titles too; "păsării" (of the bird) and
// "păsări" (birds) are not diminutives.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/services/translation.dart' show nameKeys, shippedTellings;

import '../support/languages.dart';

/// "păsărică", "păsărea", "păsărele", "păsărel", "păsăruică", in any case,
/// with or without the marks over the a.
final RegExp birdDiminutive = RegExp(
  // A letter of Romanian does not end the word: "Pasarelă" (a gangway)
  // is not "păsărel".
  'p[ăa]s[ăa]r(ic|ea(?![a-zăâîșț])|ele|el(?![a-zăâîșț])|ui[cț])',
  caseSensitive: false,
  unicode: true,
);

/// True when [said] holds the diminutive.
bool hasDiminutive(String said) {
  for (final m in birdDiminutive.allMatches(said)) {
    // "pasărea" (the bird) is not "păsărea" (the little bird): the
    // diminutive has "ă" after the "p".
    final word = m.group(0)!.toLowerCase();
    if (word.startsWith('pas') && word.endsWith('ea')) continue;
    return true;
  }
  return false;
}

void main() {
  tearDown(dropTestWordings);

  test('the check finds the diminutive and leaves the bird alone', () {
    expect(hasDiminutive('Păsărica neobișnuită'), isTrue);
    expect(hasDiminutive('o păsărea'), isTrue);
    expect(hasDiminutive('niște păsărele'), isTrue);
    expect(hasDiminutive('pasarica'), isTrue);
    expect(hasDiminutive('pasărea de jucărie'), isFalse);
    expect(hasDiminutive('păsării de jucărie'), isFalse);
    expect(hasDiminutive('Scăldătoare de păsări'), isFalse);
    expect(hasDiminutive('Pasarela'), isFalse);
    expect(hasDiminutive('Pasarelă'), isFalse);
  });

  test('no Romanian file says the bird in the diminutive', () {
    final found = <String>[];
    for (final file in Directory('lib/engine/lang/ro').listSync()) {
      if (file is! File) continue;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (hasDiminutive(lines[i])) found.add('${file.path}:${i + 1}');
      }
    }
    expect(found, isEmpty);
  });

  test('nothing the Romanian wording says holds the diminutive: the '
      'catalogue, every name and every title of every pack', () {
    final w = speak(Language.ro);
    final found = <String>[
      for (final s in catalogue())
        if (hasDiminutive(s.say(w))) '${s.kind} ${s.form}: ${s.say(w)}',
      for (final (NameKind kind, String key) in nameKeys())
        for (final form in w.forms(kind, key).values)
          if (hasDiminutive(form)) '$kind $key: $form',
      for (final (c, _) in shippedTellings())
        if (hasDiminutive(w.caseTitle(c.id, c.title)))
          '${c.id}: ${w.caseTitle(c.id, c.title)}',
    ];
    expect(found, isEmpty, reason: found.take(20).join('\n'));
    expect(languagesToTest(), contains(Language.ro));
  });
}
