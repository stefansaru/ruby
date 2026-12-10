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
      for (final w in waterKinds) {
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
        'climbing line never says "every object" with water on the grid', () {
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
        final line = climbLine(c);
        if (line == null) continue;
        expect(line.$1, isNot(ClimbForm.every), reason: c.id);
        if (line.$1 == ClimbForm.except) {
          expect(present, contains(line.$2.single), reason: c.id);
        }
      }
      expect(water, greaterThan(0));
    });

    test('GEN-081 a Cats case with a bathtub says the bath line once, in '
        'every language: with a water area "not even the bathtub", without '
        'one "Cats don\'t go in the bathtub." (owner, 2026-12-09, B6), and '
        'its climbing line does not name the bath again', () {
      const bath = <Language, String>{
        Language.enGb: "Cats don't go in the water, not even the bathtub.",
        Language.enUs: "Cats don't go in the water, not even the bathtub.",
        Language.ro: 'Pisicile nu intră în apă, nici măcar în cadă.',
      };
      const bathOnly = <Language, String>{
        Language.enGb: "Cats don't go in the bathtub.",
        Language.enUs: "Cats don't go in the bathtub.",
        Language.ro: 'Pisicile nu intră în cadă.',
      };
      var seen = 0;
      var dry = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final water = c.areas.any((a) => a.closed);
        for (final language in Language.values) {
          final w = wordings[language]!;
          final lines = w.rules(c, Mode.cat).map(plainText).toList();
          final where = '${c.id} ${language.name}';
          final said = lines.where(
            (String l) =>
                l == w.catsWaterBathRule ||
                l == w.catsBathRule ||
                l == w.catsWaterRule,
          );
          if (!hasBath(c)) {
            expect(lines, isNot(contains(w.catsWaterBathRule)), reason: where);
            expect(lines, isNot(contains(w.catsBathRule)), reason: where);
            continue;
          }
          final line = water ? w.catsWaterBathRule : w.catsBathRule;
          expect(said, <String>[line], reason: where);
          final want = (water ? bath : bathOnly)[language];
          if (want != null) expect(line, want, reason: where);
          // The bath's word is a chip that opens the bath's card, as the
          // climbing line's objects are (owner, 2026-12-10, input/3, TODO
          // 304: "cadă" bold and tappable); the words read the same.
          final base = w as WordingBase;
          final linked = base.catsWaterLine(c);
          final bathLink = objectLinkOf(
            c.kinds.firstWhere((k) => k.name == bathKind),
          );
          expect(stripLinks(linked), line, reason: where);
          expect(linksOf(linked), contains(bathLink), reason: where);
          expect(
            linked,
            contains(link(bathLink, base.catsBathWord)),
            reason: where,
          );
          expect(line, contains(base.catsBathWord), reason: where);
          final climb = climbLine(c);
          if (climb != null) {
            expect(climb.$1, ClimbForm.list, reason: where);
            expect(
              climb.$2.map((int k) => c.kinds[k].name),
              isNot(contains('bathtub')),
              reason: where,
            );
          }
        }
        if (hasBath(c)) {
          seen++;
          if (!water && c.climb.isEmpty) dry++;
        }
      }
      expect(seen, greaterThan(0));
      // ignore: avoid_print
      print('bath cases: $seen, of which with no water and no climb: $dry');
    });
  });
}
