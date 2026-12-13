// The robustness pass of stage 5 (2026-12-13,
// docs/process/ArchitectureReview_2026-12-13.md): what the game reads back
// from the device or its bundle may be missing, damaged or slow, and none
// of it may stop the game. Each test names the path it holds.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart' as app;
import 'package:ruby/screens/board_keeper.dart';
import 'package:ruby/screens/home_screen.dart' show lessonsTab, openingTab;
import 'package:ruby/screens/splash_screen.dart';
import 'package:ruby/services/list_filter.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/recent.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A bundle of [files] (path to bytes) with their list; a path whose
/// bytes are null never answers.
class _Bundle extends CachingAssetBundle {
  _Bundle(this.files, {this.listAnswers = true});

  final Map<String, List<int>?> files;

  /// False: the list of assets never comes.
  final bool listAnswers;

  @override
  Future<ByteData> load(String key) {
    if (key == 'AssetManifest.bin') {
      if (!listAnswers) return Completer<ByteData>().future;
      return Future<ByteData>.value(
        const StandardMessageCodec().encodeMessage(<Object?, Object?>{
          for (final a in files.keys)
            a: <Object?>[
              <Object?, Object?>{'asset': a},
            ],
        }),
      );
    }
    final bytes = files[key];
    if (bytes == null) return Completer<ByteData>().future;
    return Future<ByteData>.value(
      ByteData.sublistView(Uint8List.fromList(bytes)),
    );
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  group('the device store', () {
    test(
      'APP-GAM-012 a key that holds no text reads as nothing kept',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          'language': 3,
          'solved.detective': true,
          'boards': <String>['a', 'b'],
          'sound': 'off',
        });
        final store = await PrefsStore.open();
        expect(store.read('language'), isNull);
        expect(store.read('solved.detective'), isNull);
        expect(store.read('boards'), isNull);
        expect(store.read('sound'), 'off');
        // The whole start reads through it without a throw.
        Progress.init(store);
        expect(Progress.language.value, Language.enGb);
        expect(Progress.sound.value, isFalse);
        expect(SavedBoards.kept, isEmpty);
      },
    );

    test(
      'a store that never opens gives one in memory after the wait',
      () async {
        final store = await app.openStore(
          open: () => Completer<KeyValueStore>().future,
          most: const Duration(milliseconds: 20),
        );
        expect(store, isA<MemoryStore>());
        expect(app.storeWait, const Duration(seconds: 5));
      },
    );

    test('APP-UX-042 APP-GAM-012 every saved key damaged: the game starts '
        'from nothing', () {
      final store = MemoryStore();
      const junk = <String, String>{
        'language': 'zz-ZZ',
        'language_order': ',,,xx,,',
        'solved': ',,',
        'solved.lessons': ',,,',
        'solved.detective': ',,lesson-99,',
        'solved.books': ',',
        'book.recent': ',,,,,,,,,',
        'tokens': '\u0000',
        'filter.detective': '==;;=;places',
        'filter.book': 'books=x,y;editions=-;tiers=;places',
        'recent.cases': '[1, "two", {"m": "nobody"}, {"m": "cat", "id": 3}]',
        'boards': ',,,cat:nothing,,',
        'board.cat:nothing': '1|x|y',
        'extras.easy-001': '-4,x,999999999999999999999',
        'tab.detective': 'no such tab',
      };
      for (final MapEntry(:key, :value) in junk.entries) {
        store.write(key, value);
      }
      Progress.init(store);
      expect(Progress.language.value, Language.enGb);
      expect(Recent.cases.value, isEmpty);
      expect(ListFilters.of(Mode.detective).value, CaseFilter.none);
      expect(ListFilters.book.value.books, isEmpty);
      expect(Progress.extrasShown('easy-001', 3), <int>[0, 0, 0]);
      expect(Progress.bookRecent.value, isEmpty);
    });

    test('APP-GAM-012 a kept board that cannot be read is forgotten and the '
        'case opens empty', () {
      final text = casePacks['easy']!.first;
      final c = parseCase(text);
      final keeper = BoardKeeper.of(c.id, Mode.detective, null, text);
      for (final junk in <String>[
        '',
        '|||',
        '1|${keeper.print}|',
        '1|${keeper.print}|1,2;;0',
        '1|${keeper.print}|${List<int>.filled(c.people.length, 99999).join(',')};;0',
        '1|${keeper.print}|${List<int>.filled(c.people.length, -1).join(',')};;-5',
      ]) {
        SavedBoards.write(keeper.key, junk);
        final session = CaseSession(c);
        expect(keeper.resume(session), isFalse, reason: junk);
        expect(session.empty, isTrue, reason: junk);
        expect(SavedBoards.read(keeper.key), isNull, reason: junk);
      }
    });
  });

  test('APP-UX-017 a mode with no level opens on its only tab; a saved tab '
      'no list has any more opens on Easy', () {
    expect(openingTab(Mode.cat, const <Tier>[]), 0);
    Progress.setLastTab(Mode.cat, 'huge');
    expect(openingTab(Mode.cat, const <Tier>[]), 0);
    expect(openingTab(Mode.cat, const <Tier>[Tier.tutorial, Tier.easy]), 2);
    Progress.setLastTab(Mode.cat, lessonsTab);
    expect(openingTab(Mode.cat, const <Tier>[Tier.easy]), 0);
  });

  group('the bundle', () {
    test('APP-UX-021 a list of assets that never comes is no splash', () async {
      final started = DateTime.now();
      final has = await hasSplash(
        _Bundle(const <String, List<int>?>{}, listAnswers: false),
        const Duration(milliseconds: 20),
      );
      expect(has, isFalse);
      expect(DateTime.now().difference(started), lessThan(splashListWait));
    });

    testWidgets('APP-UX-012 a drawing that cannot be decoded, or a list of '
        'panels that cannot be read, is left out alone; the rest loads', (
      tester,
    ) async {
      addTearDown(() => Art.loaded.value = null);
      final good = File('assets/art/objects/anchor_winch.png')
          .readAsBytesSync();
      await tester.runAsync(
        () => Art.load(
          _Bundle(<String, List<int>?>{
            'assets/art/objects/anchor_winch.png': good,
            'assets/art/objects/broken.png': <int>[1, 2, 3, 4, 5],
            'assets/art/ui/panels.json': 'not json'.codeUnits,
          }),
        ),
      );
      final art = Art.loaded.value;
      expect(art, isNotNull);
      expect(art!.drawing('objects/anchor_winch'), isNotNull);
      expect(art.drawing('objects/broken'), isNull);
      expect(art.count, 1);
      expect(Art.loading.value, isFalse);
    });
  });
}
