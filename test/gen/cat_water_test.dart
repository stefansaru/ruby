// GEN-081: in Cats mode no cat and no find stands on anything holding water
// (owner, 2026-12-08: a Cats case said "Cats can sit on every object." with
// a bathtub in the room; "anything holding water, not only the bathtub").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/story.dart';

void main() {
  group('GEN-081 nothing holding water holds a cat', () {
    test('GEN-081 every water kind stands in some place, and in a Cats place '
        'it blocks a cat and is no furniture top', () {
      final everywhere = <String>{
        for (final s in <SettingDef>[
          ...settings,
          ...christmasSettings,
          ...catSettings,
          ...moreSettings,
        ])
          for (final k in s.kinds) k.name,
      };
      // The engine keeps the same list (GEN-101), and the flag on the kind
      // reads it.
      expect(waterObjectKinds, waterKinds);
      for (final w in waterKinds) {
        expect(KindSpec('?', w, sit: false).holdsWater, isTrue, reason: w);
        expect(everywhere, contains(w), reason: w);
        expect(climbKinds, isNot(contains(w)), reason: w);
        if (catCanBeOn.containsKey(w)) {
          expect(catCanBeOn[w], isFalse, reason: w);
        }
      }
      var seen = 0;
      for (final place in catSettings) {
        for (final k in place.kinds.where((k) => waterKinds.contains(k.name))) {
          seen++;
          expect(catKind(k), (sit: false, climb: false), reason: k.name);
        }
      }
      // The bathtub, the fountain, the rock pool and the trough.
      expect(seen, greaterThanOrEqualTo(4));
      // A water kind that a table opened to cats would be refused.
      expect(
        () => catSits(const KindSpec('?', 'unheard of', sit: true)),
        throwsStateError,
      );
    });

    test('GEN-081 no Cats pack case puts a cat or the find on water, and its '
        'sitting line never names what holds water (GEN-101)', () {
      var water = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final wet = <int>{
          for (var k = 0; k < c.kinds.length; k++)
            if (waterKinds.contains(c.kinds[k].name)) k,
        };
        for (final k in wet) {
          expect(
            c.canBeOnKind(k),
            isFalse,
            reason: '${c.id} ${c.kinds[k].name}',
          );
        }
        for (final cell in c.solution!) {
          expect(wet, isNot(contains(c.cells[cell].kind)), reason: c.id);
        }
        final present = wet.where((int k) => objectCount(c, k) > 0);
        if (present.isEmpty) continue;
        water++;
        for (final k in catsNoSitKinds(c)) {
          expect(wet, isNot(contains(k)), reason: c.id);
        }
      }
      expect(water, greaterThan(0));
    });

    test('GEN-101 a Cats case with an object that holds water says the '
        'water rule once, in every language, and never a bath line of its '
        'own (owner, 2026-12-12, input/8)', () {
      var seen = 0;
      var dry = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final wet = c.cells.any((x) => holdsWater(c, x.kind));
        if (!wet) continue;
        seen++;
        if (!c.areas.any((a) => a.closed)) dry++;
        for (final language in Language.values) {
          final w = wordings[language]! as WordingBase;
          final where = '${c.id} ${language.name}';
          final lines = w.rules(c, Mode.cat).map(plainText).toList();
          expect(w.catsWaterSaid(c), isTrue, reason: where);
          expect(
            lines.where((String l) => l == w.catsWaterPlain(c)).length,
            1,
            reason: where,
          );
          final linked = w.catsWaterLine(c);
          expect(stripLinks(linked), w.catsWaterPlain(c), reason: where);
          expect(
            linksOf(linked).where((String l) => l.startsWith(waterLink)),
            hasLength(1),
            reason: where,
          );
        }
      }
      expect(seen, greaterThan(0));
      // ignore: avoid_print
      print('cases holding water: $seen, of which with no water area: $dry');
    });

    test('GEN-101 the word "water" lights every square the rule keeps a cat '
        'off: the pond, the ducks in it and the trough; never the raft; with '
        'no water area it opens the card of the object that holds water', () {
      final c = parseCase(
        'case cat-test-001\n'
        'title The Quiet Farm\n'
        'setting farm\n'
        'area P Pond\narea Y Yard\n'
        'kind d block duck\nkind r sit raft\nkind t block trough\n'
        'kind p block planter\n'
        'grid Farm 4 4\n'
        'P.. Pd. Pr. Y..\n'
        'P.. P.. P.. Yt.\n'
        'Y.. Y.. Y.. Yp.\n'
        'Y.. Y.. Y.. Y..\n'
        'closed P\n'
        'person A Anna f\nperson B Ben m\nsilent D Dan m\n'
        'clue A is row 3\n',
      );
      int at(int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
      final lit = areaSquares(c, '${waterLink}0');
      expect(lit, contains(at(1, 1)), reason: 'the water');
      expect(lit, contains(at(1, 2)), reason: 'the duck in it');
      expect(lit, contains(at(2, 4)), reason: 'the trough');
      expect(lit, isNot(contains(at(1, 3))), reason: 'a cat sits on the raft');
      expect(lit, isNot(contains(at(3, 4))), reason: 'the planter is dry');
      expect(lit, catWaterSquares(c));
      expect(cardOfLink(c, '${waterLink}0'), '${waterLink}0');
      // The card of the trough says why.
      final en = wordings[Language.enGb]! as WordingBase;
      final trough = c.kinds.indexWhere((k) => k.name == 'trough');
      expect(en.objectUseLines(c, trough, Mode.cat), <String>[
        "Cats don't get in: it holds water.",
      ]);
      for (final w in wordings.values) {
        expect(
          w.objectUseLines(c, trough, Mode.cat).single,
          isNot(
            (w as WordingBase).objectUse(ObjectUse.noCat, Mode.cat, 'trough'),
          ),
        );
      }
      // The planter is named by the sitting line, the duck and the trough
      // are not: the water rule covers them (GEN-102).
      expect(
        stripLinks(en.catsClimbLine(c)),
        'Cats can sit on every object except the planter.',
      );
      // No water area: the link names none, lights the trough and opens
      // its card.
      final yard = parseCase(
        'case cat-test-002\n'
        'title The Quiet Yard\n'
        'setting farm\n'
        'area Y Yard\narea B Barn\n'
        'kind t block trough\n'
        'grid Farm 3 3\n'
        'Y.. Yt. B..\nY.. Y.. B..\nY.. Y.. B..\n'
        'person A Anna f\nperson B Ben m\nsilent D Dan m\n'
        'clue A is row 3\n',
      );
      final line = en.catsWaterLine(yard);
      expect(line, "Cats don't go in the [[$waterLink|water]].");
      expect(areaSquares(yard, waterLink), <int>{
        yard.grids.first.cellAt[0][1],
      });
      expect(cardOfLink(yard, waterLink), 'obj:block:trough');
    });
  });
}
