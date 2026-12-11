// Problem 123 (owner, 2026-12-07): an area's tab is the room's whole name,
// never the word of what it holds or what is done there. "Let's use 'camera
// de somn' because it makes more sense than 'somn'"; the same day, every tab
// cut that way, in every language (docs/features/Translation.md).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';

/// The cat café's Nap Room and Play Room, Anna in the one, Ben in the other.
const String _cafe = '''
case test-nap
title The Quiet Nap
setting catcafe
area N Nap Room
area P Play Room
kind b sit cat bed
grid Cafe 3 3
Nb. N.. P..
N.. N.. P..
N.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
clue A is in N
clue B is in P
''';

String _plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final c = parseCase(_cafe);
  final ro = wordings[Language.ro]!;
  final es = wordings[Language.es]!;

  test('the Romanian tab of the Nap Room is "Cameră de somn", indefinite '
      'like "Bucătărie", and the statement still says "în camera de somn"', () {
    expect(ro.name(NameKind.area, 'Nap Room'), 'Cameră de somn');
    expect(ro.name(NameKind.area, 'Play Room'), 'Cameră de joacă');
    expect(ro.name(NameKind.area, 'Reading Nook'), 'Colț de lectură');
    expect(ro.name(NameKind.area, 'Kitchen'), 'Bucătărie');
    expect(_plain(ro.clue(c, c.clues[0], Mode.cat)), 'Era în camera de somn.');
    expect(_plain(ro.clue(c, c.clues[1], Mode.cat)), 'Era în camera de joacă.');
    // The whole name is the link to the area, as the tab says it.
    expect(
      ro.clue(c, c.clues[0], Mode.cat),
      contains('**[[area:0|camera de somn]]**'),
    );
  });

  test('the cat café\'s Cafe Room is "în cafenea" in Romanian, not "în '
      'sala de cafenea" (owner, 2026-12-07, problem 126)', () {
    final cafe = parseCase(
      _cafe
          .replaceFirst('area N Nap Room', 'area N Cafe Room')
          .replaceFirst('kind b sit cat bed', 'kind b sit stool'),
    );
    expect(ro.name(NameKind.area, 'Cafe Room'), 'Cafenea');
    expect(_plain(ro.clue(cafe, cafe.clues[0], Mode.cat)), 'Era în cafenea.');
    expect(
      ro.clue(cafe, cafe.clues[0], Mode.cat),
      contains('**[[area:0|cafenea]]**'),
    );
  });

  test('the Spanish tabs say the room: "Sala de siesta", "Sala de juegos"', () {
    expect(es.name(NameKind.area, 'Nap Room'), 'Sala de siesta');
    expect(es.name(NameKind.area, 'Play Room'), 'Sala de juegos');
    expect(
      _plain(es.clue(c, c.clues[0], Mode.cat)),
      contains('Sala de siesta'),
    );
  });

  test('no language names a room by the word of what is done or kept '
      'there alone', () {
    // The tabs of the shipped places that were cut so until 2026-12-07.
    const cut = <(Language, String, String)>[
      (Language.ro, 'Nap Room', 'Somn'),
      (Language.ro, 'Play Room', 'Joacă'),
      (Language.ro, 'Reading Nook', 'Lectură'),
      (Language.ro, 'Dino Room', 'Dinozauri'),
      (Language.ro, 'Gift Shop', 'Suveniruri'),
      (Language.ro, 'Toy Shop', 'Jucării'),
      (Language.ro, 'Carol Hall', 'Colinde'),
      (Language.ro, 'Break Room', 'Odihnă'),
      (Language.ro, 'Mail Room', 'Scrisori'),
      (Language.ro, 'Wrapping Room', 'Împachetare'),
      (Language.ro, 'Tulip Beds', 'Lalele'),
      (Language.es, 'Nap Room', 'Siesta'),
      (Language.es, 'Play Room', 'Juegos'),
      (Language.es, 'Playground', 'Juegos'),
      (Language.es, 'Reading Nook', 'Lectura'),
      (Language.es, 'Dino Room', 'Dinosaurios'),
      (Language.es, 'Carol Hall', 'Villancicos'),
      (Language.es, 'Break Room', 'Descanso'),
      (Language.es, 'Wrapping Room', 'Envoltorios'),
      (Language.es, 'Mail Room', 'Correo'),
      (Language.es, 'Tack Room', 'Monturas'),
      (Language.fr, 'Wrapping Room', 'Emballage'),
      (Language.fr, 'Mail Room', 'Courrier'),
      (Language.it, 'Fire Ring', 'Cerchio'),
      (Language.it, 'Mail Room', 'Posta'),
      (Language.ptBr, 'Wrapping Room', 'Embrulhos'),
      (Language.ptBr, 'Toy Bench', 'Montagem'),
      (Language.ptPt, 'Wrapping Room', 'Embrulhos'),
      (Language.ptPt, 'Toy Bench', 'Montagem'),
    ];
    for (final (language, key, old) in cut) {
      final tab = wordings[language]!.name(NameKind.area, key);
      expect(tab, isNot(old), reason: '${language.code} $key');
    }
  });
}
