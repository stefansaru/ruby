// The lists' filter and "Hide grids" (APP-UX-040), the Book page's filter
// (APP-UX-041) and the Recent door (APP-UX-042): owner, 2026-12-12,
// "Filters and Recent".
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/book_screen.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/filter_sheet.dart';
import 'package:ruby/screens/home_screen.dart' show sortedSizes;
import 'package:ruby/screens/recent_screen.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/list_filter.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/recent.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/case_picture.dart';
import 'package:ruby/widgets/case_picture_cache.dart';

import '../support/doors.dart';
import '../support/taps.dart';

void tallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

final Finder filterButton = find.byKey(const ValueKey<String>('filter-button'));
final Finder dot = find.byKey(const ValueKey<String>('filter-dot'));
final Finder noMatch = find.byKey(const ValueKey<String>('filter-no-match'));
Finder chip(String field, String key) =>
    find.byKey(ValueKey<String>('filter-$field-$key'));

/// The app on the Easy list of [mode].
Future<void> openList(WidgetTester tester, Mode mode) async {
  tallPhone(tester);
  await tester.pumpWidget(const DetectiveSudokuApp());
  await tester.pumpAndSettle();
  await openDoor(tester, mode);
}

/// The ids of the rows of the level list on show.
Set<String> rowIds(WidgetTester tester, List<String> pack) {
  final ids = <String>{for (final h in headersOf(pack)) h.id};
  return <String>{
    for (final w in tester.widgetList(find.byType(ListTile)))
      if (w.key case ValueKey<String>(:final value) when ids.contains(value))
        value,
    for (final id in ids)
      if (find.byKey(ValueKey<String>(id)).evaluate().isNotEmpty) id,
  };
}

/// The keys of the Recent page's rows, top first.
List<String> recentKeys(WidgetTester tester) => <String>[
  for (final e
      in find
          .byWidgetPredicate(
            (w) =>
                w.key is ValueKey<String> &&
                RegExp('^recent-(detective|cat|christmas)-')
                    .hasMatch((w.key! as ValueKey<String>).value),
          )
          .evaluate())
    (e.widget.key! as ValueKey<String>).value,
];

/// A RecentCase for case [i] of [mode]'s Easy pack.
RecentCase easy(Mode mode, int i) {
  final h = headersOf(packsFor(mode)['easy']!)[i];
  return RecentCase(mode: mode, id: h.id, place: h.setting, tier: Tier.easy);
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  group('APP-UX-040 the filter of a mode list', () {
    test('APP-UX-040 APP-UX-041 two filters of the same choices are one, '
        'whatever the order they were chosen in; a store that cannot save '
        'loses the choice, not the game', () async {
      const a = CaseFilter(
        places: <String>{'park', 'home'},
        sizes: <String>{'7x7', '6x6'},
      );
      const b = CaseFilter(
        places: <String>{'home', 'park'},
        sizes: <String>{'6x6', '7x7'},
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);
      expect(<CaseFilter>{a, b}, hasLength(1));
      const x = BookFilter(
        books: <int>{2, 1},
        editions: <int>{1},
        tiers: <String>{'hard', 'easy'},
        places: <String>{'home'},
      );
      const y = BookFilter(
        books: <int>{1, 2},
        editions: <int>{1},
        tiers: <String>{'easy', 'hard'},
        places: <String>{'home'},
      );
      expect(x, y);
      expect(<BookFilter>{x, y}, hasLength(1));
      expect(x == x.copyWith(editions: const <int>{2}), isFalse);
      ListFilters.init(_NoSave());
      ListFilters.setFilter(Mode.cat, a);
      ListFilters.setHideGrids(value: false);
      await Future<void>.delayed(Duration.zero);
      expect(ListFilters.of(Mode.cat).value, a, reason: 'kept in memory');
      expect(ListFilters.hideGrids.value, isFalse);
      Progress.init(MemoryStore());
    });

    test('APP-UX-040 a filter passes a case only when every field allows it, '
        'and is saved and read back', () {
      final h = headersOf(casePacks['easy']!).first;
      final size = CaseFilter.sizeOf(h);
      expect(CaseFilter.none.isOn, isFalse);
      expect(CaseFilter.none.passes(h), isTrue);
      expect(CaseFilter(places: <String>{h.setting}).passes(h), isTrue);
      expect(const CaseFilter(places: <String>{'nowhere'}).passes(h), isFalse);
      expect(CaseFilter(sizes: <String>{size}).passes(h), isTrue);
      expect(
        CaseFilter(
          places: <String>{h.setting},
          sizes: const <String>{'1x1'},
        ).passes(h),
        isFalse,
      );
      final f = CaseFilter(
        places: <String>{h.setting, 'park'},
        sizes: const <String>{'6x6', '7x7'},
      );
      expect(CaseFilter.read(f.save()), f);
      expect(CaseFilter.read(null), CaseFilter.none);
      expect(CaseFilter.read('garbage;;=x'), CaseFilter.none);
      const b = BookFilter(
        books: <int>{1, 3},
        editions: <int>{1},
        tiers: <String>{'easy'},
        places: <String>{'park'},
      );
      expect(BookFilter.read(b.save()), b);
      expect(
        b.passes(volume: 3, edition: 1, tier: 'easy', place: 'park'),
        isTrue,
      );
      expect(
        b.passes(volume: 2, edition: 1, tier: 'easy', place: 'park'),
        isFalse,
      );
      expect(
        sortedSizes(<String>['10x10', '6x6 + 6x6', '6x6', '4x4']),
        <String>['4x4', '6x6', '6x6 + 6x6', '10x10'],
      );
    });

    test('APP-UX-040 APP-UX-041 two places of one name are one chip, which '
        'chooses and lets go of both', () {
      final chips = placeChoices(<String>['farm', 'farm_cat', 'park']);
      expect(chips.map((c) => c.label), <String>['Farm', 'Park']);
      expect(chips.first.key, 'farm|farm_cat');
      var chosen = togglePlaces(<String>{}, chips.first.key);
      expect(chosen, <String>{'farm', 'farm_cat'});
      expect(chosenPlaces(chips, chosen), <String>{'farm|farm_cat'});
      expect(chosenPlaces(chips, <String>{'farm'}), isEmpty);
      chosen = togglePlaces(chosen, chips.first.key);
      expect(chosen, isEmpty);
    });

    test('APP-UX-040 each mode keeps its own filter and "Hide grids" on the '
        'device, read again at the next start', () {
      final store = MemoryStore();
      Progress.init(store);
      expect(ListFilters.hideGrids.value, isTrue, reason: 'on by default');
      ListFilters.setFilter(Mode.cat, const CaseFilter(sizes: <String>{'5x5'}));
      ListFilters.setHideGrids(value: false);
      Progress.init(store);
      expect(ListFilters.of(Mode.cat).value.sizes, <String>{'5x5'});
      expect(ListFilters.of(Mode.detective).value, CaseFilter.none);
      expect(ListFilters.hideGrids.value, isFalse);
      Progress.init(MemoryStore());
      expect(ListFilters.of(Mode.cat).value, CaseFilter.none);
      expect(ListFilters.hideGrids.value, isTrue);
    });

    testWidgets('APP-UX-040 the sheet offers the places and sizes as '
        'chips; a chip filters the list, the dot shows, Clear undoes it', (
      tester,
    ) async {
      await openList(tester, Mode.detective);
      final pack = casePacks['easy']!;
      expect(filterButton, findsOneWidget);
      expect(dot, findsNothing);
      await tester.tap(filterButton);
      await tester.pumpAndSettle();
      expect(find.text(words.filterLocation), findsOneWidget);
      expect(find.text(words.filterSize), findsOneWidget);
      expect(find.text(words.hideGrids), findsOneWidget);
      final headers = headersOf(pack);
      final places = <String>{for (final h in headers) h.setting};
      final sizes = <String>{for (final h in headers) CaseFilter.sizeOf(h)};
      for (final p in places) {
        expect(chip('place', p), findsOneWidget, reason: p);
      }
      for (final s in sizes) {
        expect(chip('size', s), findsOneWidget, reason: s);
      }
      // Two places chosen: multi-select.
      final two = places.take(2).toList();
      for (final p in two) {
        await tester.ensureVisible(chip('place', p));
        await tester.tap(chip('place', p));
        await tester.pumpAndSettle();
      }
      expect(ListFilters.of(Mode.detective).value.places, two.toSet());
      // Closed: the list holds only those places, with their numbers.
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(dot, findsOneWidget);
      final shown = <String>{
        for (final h in headers)
          if (two.contains(h.setting)) h.id,
      };
      final first = headers.indexWhere((h) => two.contains(h.setting));
      expect(find.byKey(ValueKey<String>(headers[first].id)), findsOneWidget);
      for (final h in headers.take(8)) {
        if (!shown.contains(h.id)) {
          expect(find.byKey(ValueKey<String>(h.id)), findsNothing);
        }
      }
      expect(find.text('${first + 1}'), findsWidgets);
      // The other modes are not filtered.
      expect(ListFilters.of(Mode.cat).value, CaseFilter.none);
      // Clear in the sheet.
      await tester.tap(filterButton);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('filter-clear')));
      await tester.pumpAndSettle();
      expect(ListFilters.of(Mode.detective).value, CaseFilter.none);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(dot, findsNothing);
      expect(find.byKey(ValueKey<String>(headers.first.id)), findsOneWidget);
    });

    testWidgets('APP-UX-040 a filter that leaves a level empty says so, with '
        'a Clear that brings the cases back', (tester) async {
      ListFilters.setFilter(
        Mode.christmas,
        const CaseFilter(sizes: <String>{'99x99'}),
      );
      await openList(tester, Mode.christmas);
      expect(dot, findsOneWidget);
      expect(noMatch, findsOneWidget);
      expect(find.text(words.filterNoMatch), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey<String>('filter-no-match-clear')),
      );
      await tester.pumpAndSettle();
      expect(noMatch, findsNothing);
      expect(dot, findsNothing);
      final first = headersOf(christmasPacks['easy']!).first.id;
      expect(find.byKey(ValueKey<String>(first)), findsOneWidget);
    });

    testWidgets('APP-UX-040 "Hide grids" is on by default; off, each row shows '
        'its board, a solved case solved, and the choice is kept', (
      tester,
    ) async {
      final pack = catPacks['easy']!;
      final solvedId = headersOf(pack).first.id;
      Progress.setMode(Mode.cat);
      Progress.markSolved(solvedId);
      await openList(tester, Mode.cat);
      expect(find.byType(CasePicture), findsNothing);
      await tester.tap(filterButton);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('hide-grids')));
      await tester.pumpAndSettle();
      expect(ListFilters.hideGrids.value, isFalse);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(find.byType(CasePicture), findsWidgets);
      final first = tester.widget<CasePicture>(
        find.byKey(ValueKey<String>('row-picture-$solvedId')),
      );
      expect(first.solved, isTrue);
      final second = tester.widget<CasePicture>(
        find.byKey(ValueKey<String>('row-picture-${headersOf(pack)[1].id}')),
      );
      expect(second.solved, isFalse);
      // The solved board is drawn solved into the picture cache, and no
      // row builds a live board (owner, 2026-12-13: "laggy").
      expect(
        CasePictureCache.instance.keys.any(
          (k) =>
              k.slot.text == pack.first &&
              switch (k.look) {
                (true, _, _, _, _, _) => true,
                _ => false,
              },
        ),
        isTrue,
      );
      expect(find.byType(CaseGrid), findsNothing);
      // The rows do not overflow at 360 wide.
      expect(tester.takeException(), isNull);
    });

    testWidgets('APP-UX-040 rows with their boards fit a small phone', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(720, 1280);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      ListFilters.setHideGrids(value: false);
      await tester.pumpWidget(const DetectiveSudokuApp());
      await tester.pumpAndSettle();
      await openDoor(tester, Mode.christmas);
      expect(find.byType(CasePicture), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });

  group('APP-UX-041 the Book page filter', () {
    testWidgets('APP-UX-041 the sheet offers book, edition, difficulty and '
        'location; a choice lists the printed cases it lets through', (
      tester,
    ) async {
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: BookScreen()));
      await tester.pumpAndSettle();
      expect(dot, findsNothing);
      await tester.tap(filterButton);
      await tester.pumpAndSettle();
      for (final t in <String>[
        words.filterBook,
        words.filterEdition,
        words.filterDifficulty,
        words.filterLocation,
      ]) {
        expect(find.text(t), findsOneWidget, reason: t);
      }
      expect(find.text(words.hideGrids), findsNothing);
      expect(find.text(words.bookFilterName(2, Mode.cat)), findsOneWidget);
      await tester.tap(chip('book', '2'));
      await tester.pumpAndSettle();
      await tester.tap(chip('tier', 'easy'));
      await tester.pumpAndSettle();
      expect(ListFilters.book.value.books, <int>{2});
      expect(ListFilters.book.value.tiers, <String>{'easy'});
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(dot, findsOneWidget);
      final want = BookCases.printed
          .where((p) => p.book.volume == 2 && p.tier == 'easy')
          .toList();
      expect(want, isNotEmpty);
      expect(
        find.byKey(ValueKey<String>('book-card-${want.first.book.code}')),
        findsOneWidget,
      );
      for (final card in tester.widgetList<BookCaseCard>(
        find.byType(BookCaseCard),
      )) {
        expect(card.book.volume, 2);
        expect(card.book.mode, Mode.cat);
      }
      // Remembered.
      final saved = ListFilters.book.value;
      expect(BookFilter.read(saved.save()), saved);
    });

    testWidgets('APP-UX-041 a filter that lets nothing through says so; Clear '
        'brings back the whole list (owner, 2026-12-13: every case until a '
        'filter is set)', (tester) async {
      ListFilters.setBookFilter(
        const BookFilter(books: <int>{1}, places: <String>{'nowhere'}),
      );
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: BookScreen()));
      await tester.pumpAndSettle();
      expect(noMatch, findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey<String>('filter-no-match-clear')),
      );
      await tester.pumpAndSettle();
      expect(ListFilters.book.value, BookFilter.none);
      expect(noMatch, findsNothing);
      // No filter, nothing typed: every printed case, the first on show.
      expect(find.byType(BookCaseCard), findsWidgets);
      final list = tester.widget<ListView>(
        find.byKey(const ValueKey<String>('book-scroll')),
      );
      expect(
        (list.childrenDelegate as SliverChildBuilderDelegate).childCount,
        1 + BookCases.printed.length,
      );
    });
  });

  group('APP-UX-042 the Recent door', () {
    test('APP-UX-042 the newest first, a case played again moves to the top, '
        'never more than 200, kept on the device', () {
      final store = MemoryStore();
      Progress.init(store);
      final pack = packsFor(Mode.detective)['easy']!;
      expect(pack.length, greaterThanOrEqualTo(200));
      for (var i = 0; i < 205; i++) {
        Recent.played(easy(Mode.detective, i % pack.length));
      }
      expect(Recent.cases.value.length, Recent.cap);
      expect(Recent.cap, 200);
      expect(
        Recent.cases.value.first.id,
        easy(Mode.detective, 204 % pack.length).id,
      );
      // Played again: on top, once.
      Recent.played(easy(Mode.detective, 100));
      expect(Recent.cases.value.first.id, easy(Mode.detective, 100).id);
      expect(
        Recent.cases.value.where((c) => c.id == easy(Mode.detective, 100).id),
        hasLength(1),
      );
      // The same id in another mode is another case.
      Recent.played(easy(Mode.cat, 0));
      Recent.solved(easy(Mode.cat, 0));
      expect(Recent.cases.value.first.solved, isTrue);
      // Solved stays solved when played again.
      Recent.played(easy(Mode.cat, 0));
      expect(Recent.cases.value.first.solved, isTrue);
      Progress.init(store);
      expect(Recent.cases.value.length, 200);
      expect(Recent.cases.value.first.mode, Mode.cat);
      expect(Recent.cases.value[1].id, easy(Mode.detective, 100).id);
      store.write('recent.cases', 'not json');
      Progress.init(store);
      expect(Recent.cases.value, isEmpty);
    });

    testWidgets('APP-UX-042 the Recent door stands first, above Detective; '
        'empty, its page says so', (tester) async {
      tallPhone(tester);
      await tester.pumpWidget(const DetectiveSudokuApp());
      await tester.pumpAndSettle();
      final recent = find.byKey(const ValueKey<String>('door-recent'));
      expect(recent, findsOneWidget);
      expect(
        tester.getRect(recent).bottom,
        lessThan(tester.getRect(door(Mode.detective)).top),
      );
      expect(find.text(words.recentDoorLabel), findsOneWidget);
      expect(find.text(words.recentDoorLine), findsOneWidget);
      await tester.tap(recent);
      await tester.pumpAndSettle();
      expect(find.byType(RecentScreen), findsOneWidget);
      expect(find.text(words.recentEmpty), findsOneWidget);
    });

    testWidgets('APP-UX-042 a case counts at its first move, not when '
        'opened (owner, 2026-12-16, audit F1); its row says its name, mode '
        'and place, newest first, and opens it in its mode; a lesson is not '
        'listed', (tester) async {
      tallPhone(tester);
      Future<void> playOne(Mode mode, List<String> pack, int index) async {
        Progress.setMode(mode);
        final before = Recent.cases.value.length;
        await tester.pumpWidget(
          MaterialApp(
            // A new screen for each case, not the last one's state.
            key: ValueKey<String>('${mode.name}-$index'),
            home: CaseScreen(pack: pack, index: index),
          ),
        );
        await tester.pumpAndSettle();
        final c = parseCase(pack[index]);
        // Opened alone, no piece placed: not listed.
        expect(Recent.cases.value.length, before);
        final free = c.cells.firstWhere((Cell x) => c.canOccupy(x.index));
        await tapSquare(tester, c, free.index);
        await tester.pumpAndSettle();
        // One piece placed: listed, first.
        expect(Recent.cases.value.length, before + 1);
        expect(Recent.cases.value.first.id, c.id);
        expect(Recent.cases.value.first.mode, mode);
      }

      await playOne(Mode.detective, casePacks['easy']!, 3);
      await playOne(Mode.cat, catPacks['hard']!, 1);
      await playOne(Mode.christmas, christmasPacks['easy']!, 0);
      expect(
        <Mode>[for (final c in Recent.cases.value) c.mode],
        <Mode>[Mode.christmas, Mode.cat, Mode.detective],
      );
      // A lesson opened is not listed.
      Progress.setMode(Mode.detective);
      await tester.pumpWidget(
        MaterialApp(
          key: const ValueKey<String>('lesson'),
          home: CaseScreen.lesson(
            lessons: lessonsFor(Mode.detective),
            index: 0,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(Recent.cases.value.length, 3);
      await tester.pumpWidget(const MaterialApp(home: RecentScreen()));
      // No pumpAndSettle: the case played last, half done, has its
      // pulsing mark.
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      final cat = Recent.cases.value[1];
      final keys = recentKeys(tester);
      expect(keys, hasLength(3));
      expect(keys.first, startsWith('recent-christmas-'));
      expect(keys.last, startsWith('recent-detective-'));
      expect(find.text(words.caseLine(2, Tier.hard)), findsOneWidget);
      expect(find.text(words.recentLine(Mode.cat, cat.place)), findsOneWidget);
      Progress.setMode(Mode.detective);
      await tester.tap(find.text(words.caseLine(2, Tier.hard)));
      await tester.pumpAndSettle();
      expect(find.byType(CaseScreen), findsOneWidget);
      expect(Progress.mode.value, Mode.cat);
      final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
      expect(screen.pack, same(catPacks['hard']));
      expect(screen.index, 1);
    });

    testWidgets('APP-UX-042 a random case keeps its text and opens again from '
        'the Recent page', (tester) async {
      final text = casePacks['easy']!.first.replaceFirst(
        RegExp(r'case \S+'),
        'case ${randomIdPrefix}easy-1',
      );
      final c = parseCase(text);
      Recent.note(c, text, Mode.detective, tier: Tier.easy);
      expect(Recent.cases.value.single.text, text);
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: RecentScreen()));
      await tester.pumpAndSettle();
      expect(find.text(words.caseLine(null, Tier.easy)), findsOneWidget);
      await tester.tap(find.text(words.caseLine(null, Tier.easy)));
      await tester.pumpAndSettle();
      final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
      expect(screen.pack.single, text);
      expect(screen.random?.tier, Tier.easy);
    });

    testWidgets('APP-UX-042 a book case is listed by its card line and opens '
        'as a book case; a case no pack holds any more is left out; a solved '
        'row ends with its mark; each row has its board, whatever "Hide '
        'grids" says (2026-12-14)', (tester) async {
      final book = BookCases.printed.first.book;
      final bookCase = parseCase(book.text);
      Recent.played(
        RecentCase(
          mode: book.mode,
          id: bookCase.id,
          place: bookCase.setting,
          book: book.code,
        ),
      );
      // Gone: a pack made again without it.
      Recent.played(
        const RecentCase(mode: Mode.detective, id: 'easy-gone', place: 'home'),
      );
      final solved = easy(Mode.cat, 2);
      Recent.played(solved);
      Recent.solved(solved);
      expect(Recent.cases.value, hasLength(3));
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: RecentScreen()));
      await tester.pumpAndSettle();
      expect(recentKeys(tester), hasLength(2), reason: 'gone left out');
      expect(find.text(book.cardLine), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('recent-solved')),
        findsOneWidget,
        reason: 'only the solved cat case',
      );
      expect(ListFilters.hideGrids.value, isTrue);
      expect(find.byType(CasePicture), findsNWidgets(2));
      await tester.tap(find.text(book.cardLine));
      await tester.pumpAndSettle();
      final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
      expect(screen.book?.code, book.code);
      expect(screen.pack.single, book.text);
    });

    testWidgets("APP-UX-042 the rows look like the Book page's cards: the "
        'board, the name, mode and place, the find once solved, the '
        'hourglass when left half done (owner, 2026-12-14)', (tester) async {
      final solved = easy(Mode.cat, 2);
      final started = easy(Mode.detective, 4);
      final fresh = easy(Mode.christmas, 1);
      Recent.played(solved);
      Recent.solved(solved);
      Recent.played(started);
      SavedBoards.write(
        SavedBoards.keyOf(mode: started.mode, id: started.id),
        'board',
      );
      Recent.played(fresh);
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: RecentScreen()));
      // The hourglass pulses for ever: frames, not a settle.
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(recentKeys(tester), hasLength(3));
      expect(find.byType(CasePicture), findsNWidgets(3));
      final size = tester.getSize(
        find.byKey(ValueKey<String>('recent-picture-${fresh.id}')),
      );
      expect(size.width, BookScreen.mapSize);
      expect(
        tester
            .widget<CasePicture>(
              find.byKey(ValueKey<String>('recent-picture-${solved.id}')),
            )
            .solved,
        isTrue,
        reason: 'a solved case drawn solved, as in the lists',
      );
      Finder inRow(RecentCase c, String key) => find.descendant(
        of: find.byKey(ValueKey<String>('recent-${c.mode.name}-${c.id}')),
        matching: find.byKey(ValueKey<String>(key)),
      );
      expect(inRow(solved, 'recent-solved'), findsOneWidget);
      expect(inRow(started, 'recent-started'), findsOneWidget);
      expect(inRow(started, 'recent-solved'), findsNothing);
      expect(inRow(fresh, 'recent-started'), findsNothing);
      expect(inRow(fresh, 'recent-solved'), findsNothing);
      expect(
        find.text(words.recentLine(Mode.christmas, fresh.place)),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('APP-UX-040 APP-UX-042 GEN-105 with a filter set, "Generate a '
        'random case" asks for its places and sizes; the case made enters '
        'Recent and opens again from it', (tester) async {
      final pack = casePacks['easy']!;
      final base = pack.firstWhere((t) => readHeader(t).sizes.single == (5, 5));
      final place = readHeader(base).setting;
      final text = base.replaceFirst(
        RegExp(r'case \S+'),
        'case ${randomIdPrefix}easy-77',
      );
      final asked = <(Set<String>, Set<String>)>[];
      ReadyCases.reset();
      addTearDown(ReadyCases.reset);
      ReadyCases.filteredMaker =
          (
            Tier tier, {
            required Mode mode,
            required Set<String> places,
            required Set<String> sizes,
          }) async {
            asked.add((places, sizes));
            return text;
          };
      ReadyCases.maker = (Tier tier, {required Mode mode}) async =>
          fail('the plain maker is not asked while a filter is on');
      ListFilters.setFilter(
        Mode.detective,
        CaseFilter(places: {place}, sizes: const {'5x5'}),
      );
      addTearDown(() => ListFilters.setFilter(Mode.detective, CaseFilter.none));
      await openList(tester, Mode.detective);
      await tester.tap(find.byKey(const ValueKey<String>('random-easy')));
      await tester.pumpAndSettle();
      expect(asked.single.$1, {place});
      expect(asked.single.$2, {'5x5'});
      expect(find.byType(CaseScreen), findsOneWidget);
      expect(Recent.cases.value, isEmpty, reason: 'no move yet');
      final made = parseCase(text);
      final free = made.cells.firstWhere((Cell x) => made.canOccupy(x.index));
      await tapSquare(tester, made, free.index);
      await tester.pump(const Duration(seconds: 2));
      expect(Recent.cases.value.first.id, '${randomIdPrefix}easy-77');
      expect(Recent.cases.value.first.text, text);
      expect(Recent.cases.value.first.tier, Tier.easy);
      // Opened again from the Recent page, as a random case of its level.
      await tester.pumpWidget(
        const MaterialApp(
          key: ValueKey<String>('recent'),
          home: RecentScreen(),
        ),
      );
      // The half-done case's mark pulses: no pumpAndSettle.
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(CasePicture), findsOneWidget);
      await tester.tap(find.text(words.caseLine(null, Tier.easy)));
      await tester.pumpAndSettle();
      final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
      expect(screen.pack.single, text);
      expect(screen.random?.tier, Tier.easy);
      expect(screen.random?.mode, Mode.detective);
    });

    testWidgets('APP-UX-042 a kept random case whose text no longer reads as '
        'a case is left out, and the page opens (stage 5, 2026-12-13)', (
      tester,
    ) async {
      final text = casePacks['easy']!.first.replaceFirst(
        RegExp(r'case \S+'),
        'case ${randomIdPrefix}easy-1',
      );
      Recent.note(parseCase(text), text, Mode.detective, tier: Tier.easy);
      final store = MemoryStore();
      // A text from an older format, or a damaged store, and one cut
      // short: neither may stop the page.
      final kept = <Object?>[
        <String, Object?>{
          'm': 'detective',
          'id': '${randomIdPrefix}easy-2',
          'p': 'home',
          't': 'easy',
          'x': 'case ${randomIdPrefix}easy-2\nsetting home\ngrid nonsense',
        },
        <String, Object?>{
          'm': 'detective',
          'id': '${randomIdPrefix}easy-3',
          'p': 'home',
          't': 'normal',
          'x': text.substring(0, text.length ~/ 2),
        },
        Recent.cases.value.single.toJson(),
      ];
      await store.write('recent.cases', jsonEncode(kept));
      Progress.init(store);
      expect(Recent.cases.value, hasLength(3));
      tallPhone(tester);
      await tester.pumpWidget(const MaterialApp(home: RecentScreen()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(words.caseLine(null, Tier.easy)), findsOneWidget);
      expect(find.text(words.caseLine(null, Tier.normal)), findsNothing);
      expect(find.byType(CasePicture), findsOneWidget);
    });
  });
}

class _NoSave implements KeyValueStore {
  @override
  String? read(String key) => null;

  @override
  Future<void> write(String key, String value) =>
      Future<void>.error(StateError('disk full'));

  @override
  Future<void> remove(String key) =>
      Future<void>.error(StateError('disk full'));
}
