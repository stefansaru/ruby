import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/list_filter.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/doors.dart';

final Finder _filterButton = find.byKey(
  const ValueKey<String>('filter-button'),
);
final Finder _dot = find.byKey(const ValueKey<String>('filter-dot'));
Finder _chip(BookOrigin o) =>
    find.byKey(ValueKey<String>('filter-book-${o.saved}'));

/// The rows of the Easy list built now, printed in a book or not.
({int printed, int other}) _rows(WidgetTester tester) {
  var printed = 0;
  var other = 0;
  for (final text in casePacks['easy']!) {
    final id = readHeader(text).id;
    if (find.byKey(ValueKey<String>(id)).evaluate().isEmpty) continue;
    if (BookCases.ofText(text) != null) {
      printed++;
    } else {
      other++;
    }
  }
  return (printed: printed, other: other);
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  // The Book field of a mode list (owner, 2026-12-13: "From the book",
  // "Not from the book", "Any", the default).
  group('APP-UX-040 the Book field of a mode list', () {
    test('APP-UX-040 a printed case passes "From the book", another "Not '
        'from the book", both "Any"; saved, read back and kept per mode', () {
      final h = readHeader(casePacks['easy']!.first);
      const yes = CaseFilter(origin: BookOrigin.printed);
      const no = CaseFilter(origin: BookOrigin.notPrinted);
      expect(CaseFilter.none.passes(h, printed: true), isTrue);
      expect(CaseFilter.none.passes(h), isTrue);
      expect(yes.passes(h, printed: true), isTrue);
      expect(yes.passes(h), isFalse);
      expect(no.passes(h), isTrue);
      expect(no.passes(h, printed: true), isFalse);
      expect(yes.isOn, isTrue);
      expect(no.isOn, isTrue);
      expect(CaseFilter.read(yes.save()), yes);
      expect(CaseFilter.read(no.save()), no);
      expect(CaseFilter.none.save().contains('book'), isFalse);
      expect(CaseFilter.read('book=maybe'), CaseFilter.none);
      final store = MemoryStore();
      Progress.init(store);
      ListFilters.setFilter(Mode.cat, no);
      Progress.init(store);
      expect(ListFilters.of(Mode.cat).value.origin, BookOrigin.notPrinted);
      expect(ListFilters.of(Mode.detective).value.origin, BookOrigin.any);
    });

    testWidgets('APP-UX-040 the three chips under "Hide grids": one chosen, '
        'Any first; each keeps its cases, the dot while not Any', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const DetectiveSudokuApp());
      await tester.pumpAndSettle();
      await openDoor(tester, Mode.detective);
      final before = _rows(tester);
      expect(before.printed + before.other, greaterThan(0));
      await tester.tap(_filterButton);
      await tester.pumpAndSettle();
      expect(find.text(words.filterBook), findsOneWidget);
      for (final o in BookOrigin.values) {
        expect(_chip(o), findsOneWidget, reason: o.name);
      }
      expect(find.text(words.filterAnyBook), findsOneWidget);
      expect(find.text(words.filterFromBook), findsOneWidget);
      expect(find.text(words.filterNotFromBook), findsOneWidget);
      // Below the "Hide grids" switch.
      expect(
        tester.getTopLeft(_chip(BookOrigin.any)).dy,
        greaterThan(
          tester
              .getTopLeft(find.byKey(const ValueKey<String>('hide-grids')))
              .dy,
        ),
      );
      // "Any" chosen: a tap on it changes nothing.
      await tester.tap(_chip(BookOrigin.any));
      await tester.pumpAndSettle();
      expect(ListFilters.of(Mode.detective).value, CaseFilter.none);

      Future<void> choose(BookOrigin o) async {
        await tester.tap(_chip(o));
        await tester.pumpAndSettle();
        expect(ListFilters.of(Mode.detective).value.origin, o);
      }

      await choose(BookOrigin.printed);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      final printed = _rows(tester);
      expect(printed.printed, greaterThan(0));
      expect(printed.other, 0);
      expect(_dot, findsOneWidget);

      await tester.tap(_filterButton);
      await tester.pumpAndSettle();
      await choose(BookOrigin.notPrinted);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      final other = _rows(tester);
      expect(other.other, greaterThan(0));
      expect(other.printed, 0);
      expect(_dot, findsOneWidget);

      await tester.tap(_filterButton);
      await tester.pumpAndSettle();
      await choose(BookOrigin.any);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(_rows(tester), before);
      expect(_dot, findsNothing);
    });

    testWidgets('APP-UX-040 Clear sets the Book field back to Any', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      ListFilters.setFilter(
        Mode.detective,
        const CaseFilter(origin: BookOrigin.notPrinted),
      );
      await tester.pumpWidget(const DetectiveSudokuApp());
      await tester.pumpAndSettle();
      await openDoor(tester, Mode.detective);
      expect(_dot, findsOneWidget);
      await tester.tap(_filterButton);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('filter-clear')));
      await tester.pumpAndSettle();
      expect(ListFilters.of(Mode.detective).value.origin, BookOrigin.any);
    });
  });
}
