// The owner's problems of 2026-12-07: 116 (a rule line names no object
// that lies wholly in the areas it bars; GEN-071, "Drop objects outside
// the area"), 118 (one is IN the bathtub, in every mode; GEN-002, GEN-070,
// GEN-078, "Everyone, every mode") and 119 (Romanian "pe sanie"; GEN-078).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart' show objectLinkOf;
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';

/// The Cabin of `case_rule_lines_test.dart`, the sleigh in the Parlour (A)
/// and not in the Snowy Yard (B).
String cabin(String barred) =>
    'case christmas-tutorial-001\n'
    'title The Missing Present in the Snowy Yard\n'
    'setting cabin\nlost present\n'
    'area A Parlour\narea B Snowy Yard\narea C Kitchen\n'
    'kind f block fireplace\nkind s sit sleigh\nkind l block lantern\n'
    'kind j block kitchen worktop\n'
    'grid Cabin 4 4\n'
    'B.. As. A.. C..\nBl. B.. Af. C..\nB.. Bl. C.. C..\nC.. C.. Cj1 Cj1\n'
    'person B Blitzen m\nperson J Juniper f\nperson M Mrs_Claus f\n'
    'silent ? Present m\n'
    '$barred\n'
    'clue B is row 2\nclue J is in A\nclue M is beside j\n';

/// A bathroom with its bathtub, a sleigh outside.
const String _bath = '''
case test-bath
title The Quiet Bathroom
setting home
lost present
area K Bathroom
area G Garden
kind z sit bathtub
kind s sit sleigh
kind c sit stool
grid Home 4 4
Kz1 Kz1 Kc. G..
K.. K.. K.. G..
K.. K.. K.. Gs.
K.. K.. K.. G..
person A Anna f
person B Ben m
person C Cora f
silent ? Present m
clue A is on z
''';

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final en = wordings[Language.enGb]!;
  final ro = wordings[Language.ro]!;

  group('GEN-071 problem 116: no object the areas already bar', () {
    test('GEN-071 the sleigh wholly in a barred area is not named', () {
      // The Parlour and the Kitchen barred, the sleigh in the Parlour.
      final only = parseCase(cabin('barred animals B A C off s'));
      expect(
        stripLinks(en.barredRule(only, only.barred.single, Mode.christmas)),
        'Reindeer stay only in the Yard.',
      );
      expect(
        stripLinks(ro.barredRule(only, only.barred.single, Mode.christmas)),
        'Renii stau doar în curte.',
      );
      final few = parseCase(cabin('barred animals B A off s'));
      expect(
        stripLinks(en.barredRule(few, few.barred.single, Mode.christmas)),
        // Owner, 2026-12-12 (the gameplay audit C-21): "never go".
        'Reindeer never go in the Parlour.',
      );
      // Open area: the sleigh is named, "pe sanie" (problem 119).
      final open = parseCase(cabin('barred animals B C off s'));
      expect(
        stripLinks(en.barredRule(open, open.barred.single, Mode.christmas)),
        'Reindeer never go in the Kitchen or on the sleigh.',
      );
      expect(
        stripLinks(ro.barredRule(open, open.barred.single, Mode.christmas)),
        // Its own verb for the object (owner, 2026-12-08, Romanian row 24).
        'Renii nu intră în bucătărie și nu stau niciodată pe sanie.',
      );
      for (final w in wordings.values) {
        final link = '[[${objectLinkOf(only.kinds[1])}|';
        expect(
          w.barredRule(only, only.barred.single, Mode.christmas),
          isNot(contains(link)),
          reason: w.language.name,
        );
        expect(
          w.barredRule(open, open.barred.single, Mode.christmas),
          contains(link),
          reason: w.language.name,
        );
      }
    });

    test('GEN-071 every Christmas case of the pack and the books, in every '
        'language: an object of the rule is named exactly when one of its '
        'squares is open to the rule', () {
      var dropped = 0;
      var named = 0;
      for (final text in christmasPackCases) {
        final c = parseCase(text);
        for (final b in c.barred) {
          final lines = <String>[
            for (final w in wordings.values) w.barredRule(c, b, Mode.christmas),
          ];
          for (final k in b.kinds) {
            final squares = c.cells.where((Cell x) => x.kind == k).toList();
            if (squares.isEmpty) continue;
            final open = squares.any((Cell x) => !b.areas.contains(x.area));
            final link = '[[${objectLinkOf(c.kinds[k])}|';
            for (final l in lines) {
              expect(l.contains(link), open, reason: '${c.id} $l');
            }
            open ? named++ : dropped++;
          }
        }
      }
      expect(named, greaterThan(0));
      expect(dropped, greaterThan(0));
    });
  });

  group('GEN-002 problem 118: one can be in the bathtub', () {
    test('GEN-002 GEN-081 the bathtub holds a person and a character, never '
        'a cat (owner, 2026-12-08)', () {
      final kinds = <KindSpec>[
        for (final s in <SettingDef>[
          ...settings,
          ...christmasSettings,
          ...catPlaces,
        ])
          for (final k in s.kinds)
            if (k.name == 'bathtub') k,
      ];
      expect(kinds, isNotEmpty);
      for (final k in kinds) {
        expect(k.sit, isTrue);
      }
      expect(catCanBeOn['bathtub'], isFalse);
      // The packs: every case of people or characters with a bathtub has it
      // as a seat; every Cats case blocks it.
      var seen = 0;
      for (final text in <String>[
        ...christmasPackCases,
        for (final tier in casePacks.values) ...tier,
      ]) {
        if (!text.contains(' bathtub\n')) continue;
        seen++;
        expect(text, contains(' sit bathtub\n'));
        expect(text, isNot(contains(' block bathtub')));
      }
      expect(seen, greaterThan(0));
      var cats = 0;
      for (final text in catPackCases) {
        if (!text.contains(' bathtub\n')) continue;
        cats++;
        expect(text, contains(' block bathtub\n'));
      }
      expect(cats, greaterThan(0));
    });

    test('GEN-078 the statement and the card say "in the bathtub" in every '
        'language', () {
      final c = parseCase(_bath);
      const anna = 0;
      final bath = c.kinds.indexWhere((ObjectKind k) => k.name == 'bathtub');
      final expected = <Language, String>{
        Language.enGb: 'She was in the bathtub.',
        Language.enUs: 'She was in the bathtub.',
        Language.ro: 'Era în cadă.',
        Language.fr: 'Elle était dans la baignoire.',
        Language.de: 'Sie war in der Badewanne.',
        Language.it: 'Era nella vasca.',
        Language.es: 'Estaba en la bañera.',
        Language.pl: 'Była w wannie.', // "w" tied to its noun
        Language.ptBr: 'Ela estava na banheira.',
        Language.ptPt: 'Ela estava na banheira.',
      };
      for (final mode in Mode.values) {
        for (final e in expected.entries) {
          final w = wordings[e.key]!;
          final said = plain(w.clue(c, Is(anna, OnKind(bath)), mode));
          if (mode == Mode.detective) {
            expect(said, e.value, reason: e.key.name);
          }
          expect(
            w.objectUseLines(c, bath, mode),
            isNotEmpty,
            reason: '${e.key.name} $mode',
          );
        }
      }
      expect(en.objectUseLines(c, bath, Mode.detective), <String>[
        'People can be in it.',
      ]);
      expect(ro.objectUseLines(c, bath, Mode.detective), <String>[
        'Oamenii pot fi în ea.',
      ]);
      expect(
        plain(en.clue(c, Is(anna, OnKind(bath)), Mode.cat)),
        'She was in the bathtub.',
      );
    });
  });

  group('GEN-078 problem 119: Romanian "pe sanie"', () {
    test('GEN-078 a person and a character are "pe" the sleigh in Romanian, '
        '"in" it in English', () {
      final c = parseCase(_bath);
      const anna = 0;
      final sleigh = c.kinds.indexWhere((ObjectKind k) => k.name == 'sleigh');
      for (final mode in Mode.values) {
        expect(
          plain(ro.clue(c, Is(anna, OnKind(sleigh)), mode)),
          'Era pe sanie.',
          reason: mode.name,
        );
      }
      expect(
        plain(ro.clue(c, Is(anna, Not(OnKind(sleigh))), Mode.christmas)),
        startsWith('Nu era pe'),
      );
      expect(
        plain(en.clue(c, Is(anna, OnKind(sleigh)), Mode.christmas)),
        'She was in the sleigh.',
      );
      expect(
        ro.objectUseLines(c, sleigh, Mode.christmas).first,
        'Personajele pot fi pe ea.',
      );
    });
  });
}
