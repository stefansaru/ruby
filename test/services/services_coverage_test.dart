// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): what
// the translator's review files are made of (lib/services/translation.dart,
// written out by tool/write_review.dart), the sound list read from the real
// asset bundle, and a case made in a second isolate as the app makes one.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/translation.dart';

/// A bundle with nothing in it that can be read.
class _Unreadable extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      throw StateError('no bundle: $key');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the review files of a translation', () {
    test('the English source says it is the source; a translation pairs '
        'each line with its English', () {
      final gb = reviewPrompt(Language.enGb);
      expect(gb, startsWith('# Translation review: English (UK) (en-GB)'));
      expect(gb, contains('THIS FILE IS THE ENGLISH SOURCE ITSELF'));
      expect(gb, isNot(contains('\n  en-GB: ')));
      expect(gb, isNot(contains('## 0. Forms most worth a native eye')));

      final fr = reviewPrompt(Language.fr);
      expect(fr, contains('## 0. Forms most worth a native eye'));
      expect(fr, contains('## 1. The words of the screens'));
      expect(fr, contains('## 2. Names'));
      // English lines with their French under them (names stand alone
      // with their forms, so the two counts differ).
      final ens = RegExp(r'^- (?:\([^)]*\) )?EN: ', multiLine: true);
      final frs = RegExp('^  fr: ', multiLine: true);
      expect(ens.allMatches(fr).length, greaterThan(100));
      expect(frs.allMatches(fr).length, greaterThan(100));
    });

    test('Polish and Romanian are also asked about names in other cases', () {
      const heading = 'Names in another case than the nominative';
      expect(worthANativeEye(Language.pl, each: 1), contains(heading));
      expect(worthANativeEye(Language.ro, each: 1), contains(heading));
      expect(worthANativeEye(Language.es, each: 1), isNot(contains(heading)));
    });

    test('a room said one way everywhere is reported as such', () {
      final shared = sharedAreaNames();
      expect(shared, isNotEmpty);
      expect(shared.keys.toList(), (shared.keys.toList()..sort()));
      for (final places in shared.values) {
        expect(places.length, greaterThan(1));
      }
      // English says every room the same in every place.
      expect(
        worthANativeEye(Language.enUs, each: 1),
        contains('None: one word in every place.'),
      );
    });

    test('the second file has every statement form, headed by story', () {
      final forms = reviewForms(Language.es);
      expect(
        forms,
        startsWith('# Every form of every statement: Spanish (es)'),
      );
      expect(forms, contains('## Told as: detective, a victim'));
      expect(
        RegExp('^  es: ', multiLine: true).allMatches(forms).length,
        greaterThan(50),
      );
    });

    test('the two variants list only what differs, and count it', () {
      final us = englishDifferences();
      expect(us, contains('# English (US) beside English (UK)'));
      expect(us, contains('The sentence frames are the same in both.'));
      final usCount = int.parse(
        RegExp(r'(\d+) differences in all\.').firstMatch(us)!.group(1)!,
      );
      expect(usCount, greaterThan(0));
      expect(RegExp('^  US: ', multiLine: true).allMatches(us).length, usCount);

      final pt = portugueseDifferences();
      expect(pt, contains('## Statements'));
      final ptCount = int.parse(
        RegExp(r'(\d+) differences in all\.').firstMatch(pt)!.group(1)!,
      );
      expect(RegExp('^  PT: ', multiLine: true).allMatches(pt).length, ptCount);

      // A language compared with itself has no difference anywhere.
      final same = variantDifferences(
        Language.enGb,
        Language.enGb,
        title: 'T',
        intro: 'I',
        a: 'X',
        b: 'Y',
        statements: true,
      );
      expect(same, contains('0 differences in all.'));
      expect(
        'No difference.'.allMatches(same).length,
        NameKind.values.length + 4,
      );
    });

    test('the lesson template has every English line once, waiting', () {
      final t = lessonTemplate('xxLessons');
      expect(
        t,
        contains('const Map<String, String> xxLessons = <String, String>{'),
      );
      final unique = <String>{for (final l in lessonLines()) l.english};
      expect("      '',".allMatches(t).length, unique.length);
      expect(t.trimRight(), endsWith('};'));
    });

    test('examples are real statements of real cases, a few of each kind', () {
      final byKind = examplesByKind(each: 2);
      expect(byKind, isNotEmpty);
      for (final MapEntry(key: kind, value: list) in byKind.entries) {
        expect(list.length, inInclusiveRange(1, 2), reason: kind);
        for (final e in list) {
          expect(<Object>[...e.c.clues, ...e.c.extras], contains(e.clue));
        }
      }
    });
  });

  test('APP-UX-011 the sounds are read from the real asset list: only '
      'files of effects count', () async {
    Sounds.reset();
    await Sounds.load(from: rootBundle);
    final shipped = <String>{
      for (final f in Directory('assets/sounds').listSync().whereType<File>())
        f.uri.pathSegments.last,
    }..remove('README.txt');
    expect(Sounds.available.length, shipped.length);
    Sounds.reset();
  });

  test('APP-UX-011 an asset list that cannot be read means silence, not '
      'an error', () async {
    Sounds.reset();
    await Sounds.load(from: _Unreadable());
    expect(Sounds.available, isEmpty);
    Sounds.play(Sfx.place);
    Sounds.reset();
  });

  group('a case made in the background', () {
    test('GEN-037 is a sound case of the tier asked for', () async {
      final text = await RandomCases.inBackground(Tier.tutorial);
      expect(checkShipped(text, Tier.tutorial), isNull);
      expect(parseCase(text).solution, isNotNull);
    });

    test(
      'given up before its isolate has started ends with "given up"',
      () async {
        final wait = RandomCases.christmasInBackground(Tier.tutorial);
        RandomCases.cancel();
        await expectLater(
          wait,
          throwsA(
            isA<StateError>().having(
              (StateError e) => e.message,
              'message',
              RandomCases.givenUp,
            ),
          ),
        );
      },
    );
  });
}
