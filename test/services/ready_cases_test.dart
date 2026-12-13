// A case made on request is ready at once most of the time (owner,
// 2026-12-02; APP-GAM-018): made ahead one at a time, with a fake maker.
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart' show casePacks;
import 'package:ruby/engine/case_text.dart' show readHeader;
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/services/list_filter.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';

/// A maker that hands out a completer per case, so a test says when each
/// one is done, and counts how many are being made at once.
class FakeMaker {
  final List<(Tier, Mode, Completer<String>)> asked =
      <(Tier, Mode, Completer<String>)>[];
  int running = 0;
  int most = 0;

  Future<String> make(Tier tier, {required Mode mode}) {
    final done = Completer<String>();
    asked.add((tier, mode, done));
    running++;
    if (running > most) most = running;
    return done.future.whenComplete(() => running--);
  }

  /// Gives up the newest unfinished case, as `RandomCases.cancel` does.
  void stop() {
    for (final (_, _, done) in asked.reversed) {
      if (!done.isCompleted) {
        done.completeError(StateError(RandomCases.givenUp));
        return;
      }
    }
  }

  void finish(int i) => asked[i].$3.complete('case ${asked[i].$1.name}');
}

void main() {
  late FakeMaker fake;
  setUp(() {
    ReadyCases.reset();
    fake = FakeMaker();
    ReadyCases.maker = fake.make;
    ReadyCases.stopper = fake.stop;
    ReadyCases.delay = const Duration(seconds: 1);
    ReadyCases.wanted = () => <(Tier, Mode)>[
      (Tier.easy, Mode.detective),
      (Tier.huge, Mode.detective),
    ];
  });
  tearDown(ReadyCases.reset);

  testWidgets(
    'APP-GAM-018 the levels are made ahead one at a time and taken at '
    'once',
    (tester) async {
      {
        ReadyCases.start();
        // Nothing before the delay: the start of the app is left alone.
        await tester.pump(const Duration(milliseconds: 900));
        expect(fake.asked, isEmpty);
        await tester.pump(const Duration(milliseconds: 200));
        expect(fake.asked.map((a) => a.$1), <Tier>[Tier.easy]);
        expect(ReadyCases.making, (Tier.easy, Mode.detective));
        // The second waits for the first.
        await tester.pump(const Duration(seconds: 30));
        expect(fake.asked, hasLength(1));
        fake.finish(0);
        await tester.pump();
        expect(ReadyCases.isReady(Tier.easy, mode: Mode.detective), isTrue);
        await tester.pump(const Duration(seconds: 2));
        expect(fake.asked.map((a) => a.$1), <Tier>[Tier.easy, Tier.huge]);
        fake.finish(1);
        await tester.pump();
        // Taken at once, and made again after it.
        expect(ReadyCases.take(Tier.huge, mode: Mode.detective), 'case huge');
        expect(ReadyCases.take(Tier.huge, mode: Mode.detective), isNull);
        expect(ReadyCases.isReady(Tier.easy, mode: Mode.christmas), isFalse);
        await tester.pump(const Duration(seconds: 2));
        expect(fake.asked, hasLength(3));
        expect(fake.asked.last.$1, Tier.huge);
        expect(fake.most, 1);
        ReadyCases.reset();
      }
    },
  );

  testWidgets('APP-GAM-018 a request that is not ready stops the making ahead, '
      'or waits for it when it is the level asked for', (tester) async {
    {
      ReadyCases.start();
      await tester.pump(const Duration(seconds: 2));
      // Easy is being made ahead; huge is asked for: easy gives way.
      String? got;
      ReadyCases.make(Tier.huge, mode: Mode.detective).then((t) => got = t);
      await tester.pump();
      expect(fake.asked.map((a) => a.$1), <Tier>[Tier.easy, Tier.huge]);
      expect(fake.asked[0].$3.isCompleted, isTrue, reason: 'given up');
      expect(fake.most, 1);
      // Nothing is made ahead while the request runs.
      await tester.pump(const Duration(seconds: 10));
      expect(fake.asked, hasLength(2));
      fake.finish(1);
      await tester.pump();
      expect(got, 'case huge');
      expect(ReadyCases.isReady(Tier.huge, mode: Mode.detective), isFalse);
      // Then the making ahead goes on: easy again.
      await tester.pump(const Duration(seconds: 2));
      expect(fake.asked.last.$1, Tier.easy);
      // Easy asked for while it is being made ahead: the same case, made
      // once, and not kept as well.
      String? easy;
      ReadyCases.make(Tier.easy, mode: Mode.detective).then((t) => easy = t);
      await tester.pump();
      expect(fake.asked, hasLength(3));
      fake.finish(2);
      await tester.pump();
      expect(easy, 'case easy');
      expect(ReadyCases.isReady(Tier.easy, mode: Mode.detective), isFalse);
      expect(fake.most, 1);
      ReadyCases.reset();
    }
  });

  testWidgets('APP-GAM-018 nothing is made while the app is in the background, '
      'and a cancelled request ends as before', (tester) async {
    {
      ReadyCases.start();
      await tester.pump(const Duration(seconds: 2));
      expect(fake.asked, hasLength(1));
      ReadyCases.pause();
      await tester.pump();
      expect(fake.asked[0].$3.isCompleted, isTrue, reason: 'ended');
      await tester.pump(const Duration(minutes: 5));
      expect(fake.asked, hasLength(1));
      ReadyCases.resume();
      await tester.pump(const Duration(seconds: 2));
      expect(fake.asked, hasLength(2));
      expect(fake.asked.last.$1, Tier.easy);
      // A request for huge, cancelled by the player.
      Object? error;
      ReadyCases.make(Tier.huge, mode: Mode.detective).then(
        (_) {},
        onError: (Object e) {
          error = e;
        },
      );
      await tester.pump();
      fake.stop();
      await tester.pump();
      expect(error, isA<StateError>());
      expect((error! as StateError).message, RandomCases.givenUp);
      // A level that gives no case is not tried again and again.
      await tester.pump(const Duration(seconds: 2));
      final before = fake.asked.length;
      fake.asked.last.$3.completeError(StateError('no case'));
      await tester.pump(const Duration(seconds: 5));
      expect(fake.asked.length, lessThanOrEqualTo(before + 1));
      ReadyCases.reset();
    }
  });

  testWidgets('APP-UX-017 APP-GAM-018 a case made ahead belongs to its mode, '
      'and only the levels of the door in use are made ahead', (tester) async {
    ReadyCases.wanted = () => <(Tier, Mode)>[(Tier.easy, Mode.cat)];
    ReadyCases.start();
    await tester.pump(const Duration(seconds: 2));
    expect(fake.asked.single.$2, Mode.cat);
    fake.finish(0);
    await tester.pump();
    expect(ReadyCases.isReady(Tier.easy, mode: Mode.cat), isTrue);
    // Not behind the Detective door, though both tell everyday cases.
    expect(ReadyCases.isReady(Tier.easy, mode: Mode.detective), isFalse);
    expect(ReadyCases.take(Tier.easy, mode: Mode.detective), isNull);
    expect(ReadyCases.take(Tier.easy, mode: Mode.cat), 'case easy');
    ReadyCases.reset();

    // The levels wanted are those of the door in use, each of its mode.
    Progress.init(MemoryStore());
    for (final mode in Mode.values) {
      Progress.setMode(mode);
      expect(ReadyCases.wanted(), <(Tier, Mode)>[
        for (final tier in tiersOf(mode)) (tier, mode),
      ], reason: mode.name);
    }
    Progress.init(MemoryStore());
  });

  testWidgets('GEN-105 APP-GAM-018 with a filter of places or sizes a case '
      'made ahead is taken only when it passes, and one made now is asked '
      'among them', (tester) async {
    final pack = casePacks['easy']!;
    final a = pack.first;
    final placeA = readHeader(a).setting;
    final b = pack.firstWhere((t) => readHeader(t).setting != placeA);
    final placeB = readHeader(b).setting;
    var filter = CaseFilter.none;
    ReadyCases.filterOf = (_) => filter;
    final askedAmong = <(Set<String>, Set<String>)>[];
    ReadyCases.filteredMaker =
        (
          Tier tier, {
          required Mode mode,
          required Set<String> places,
          required Set<String> sizes,
        }) async {
          askedAmong.add((places, sizes));
          return b;
        };
    ReadyCases.wanted = () => <(Tier, Mode)>[(Tier.easy, Mode.detective)];
    ReadyCases.start();
    await tester.pump(const Duration(seconds: 2));
    fake.asked.single.$3.complete(a);
    await tester.pump();
    expect(ReadyCases.isReady(Tier.easy, mode: Mode.detective), isTrue);
    // Another place chosen: the ready case stays, and the one made now is
    // asked among the filter's place (its Book field no matter).
    filter = CaseFilter(places: {placeB}, origin: BookOrigin.printed);
    expect(ReadyCases.take(Tier.easy, mode: Mode.detective), isNull);
    expect(ReadyCases.isReady(Tier.easy, mode: Mode.detective), isTrue);
    expect(await ReadyCases.make(Tier.easy, mode: Mode.detective), b);
    expect(askedAmong.single.$1, {placeB});
    expect(askedAmong.single.$2, isEmpty);
    expect(fake.asked, hasLength(1), reason: 'not the plain maker');
    // Its own place chosen: taken.
    filter = CaseFilter(places: {placeA});
    expect(ReadyCases.take(Tier.easy, mode: Mode.detective), a);
    ReadyCases.reset();
  });
}
