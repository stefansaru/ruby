// Problem 115 (owner, 2026-12-07): "Please sort the languages
// alphabetically (as they are represented in the english language) and
// make them sortable (like in amethyst to be able to drag and drop and
// reorder them". APP-L10N-002.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

/// The codes of the rows of the open list, top to bottom.
List<String> rows(WidgetTester tester) {
  final keys = <(double, String)>[];
  for (final l in Language.values) {
    final row = find.byKey(ValueKey<String>('language-${l.code}'));
    if (row.evaluate().isEmpty) continue;
    keys.add((tester.getTopLeft(row).dy, l.code));
  }
  keys.sort(((double, String) a, (double, String) b) => a.$1.compareTo(b.$1));
  return <String>[for (final k in keys) k.$2];
}

Future<void> open(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => showLanguages(context),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() => Progress.init(MemoryStore()));

  test('APP-L10N-002 the languages are listed alphabetically by their '
      'English name until the player moves one', () {
    Progress.init(MemoryStore());
    final names = <String>[
      for (final l in Progress.orderedLanguages) l.englishName,
    ];
    expect(names, <String>[...names]..sort());
    expect(Progress.orderedLanguages, availableLanguages);
    expect(Progress.orderedLanguages.first, Language.enGb);
    expect(Progress.orderedLanguages.last, Language.es);
  });

  test('APP-L10N-002 a saved order skips unknown and repeated codes and '
      'puts a language it does not name at the end', () {
    final order = Progress.orderOf('ro,xx,fr,ro,,klingon');
    expect(order.take(2), <Language>[Language.ro, Language.fr]);
    expect(order.toSet(), availableLanguages.toSet());
    expect(order.length, availableLanguages.length);
    // The rest in the default order.
    expect(order.skip(2), <Language>[
      for (final l in availableLanguages)
        if (l != Language.ro && l != Language.fr) l,
    ]);
    expect(Progress.orderOf(null), availableLanguages);
  });

  testWidgets('APP-L10N-002 a row dragged by its handle moves, and the order '
      'is saved and read back after a restart', (tester) async {
    final store = MemoryStore();
    Progress.init(store);
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await open(tester);
    final before = rows(tester);
    expect(before, <String>[for (final l in availableLanguages) l.code]);
    // Every handle is a 48 px target.
    final handle = find.byKey(const ValueKey<String>('language-handle-en-GB'));
    expect(tester.getSize(handle), const Size(48, 48));
    // English (UK) dragged down past three rows.
    final rowHeight = tester
        .getSize(find.byKey(const ValueKey<String>('language-en-GB')))
        .height;
    final drag = await tester.startGesture(tester.getCenter(handle));
    for (var i = 0; i < 10; i++) {
      await drag.moveBy(Offset(0, rowHeight * 3.5 / 10));
      await tester.pump(const Duration(milliseconds: 20));
    }
    await drag.up();
    await tester.pumpAndSettle();
    final after = rows(tester);
    // English (UK) went down three or four rows; the others kept their
    // order.
    expect(after.indexOf('en-GB'), inInclusiveRange(3, 4));
    expect(
      after.where((String c) => c != 'en-GB'),
      before.where((String c) => c != 'en-GB'),
    );
    expect(store.read('language_order'), after.join(','));
    // The dialog is still up, and the language is the same.
    expect(find.byKey(const ValueKey<String>('languages')), findsOneWidget);
    expect(Progress.language.value, Language.enGb);
    // Closed and the app started again: the same order.
    Navigator.of(tester.element(find.byKey(const ValueKey<String>('languages'))))
        .pop();
    await tester.pumpAndSettle();
    Progress.init(MemoryStore());
    expect(Progress.orderedLanguages, availableLanguages);
    Progress.init(store);
    await open(tester);
    expect(rows(tester), after);
  });

  testWidgets('APP-L10N-002 a tap on a row picks its language and closes '
      'the list; the tick follows', (tester) async {
    final store = MemoryStore();
    Progress.init(store);
    await open(tester);
    await tester.tap(find.byKey(const ValueKey<String>('language-ro')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('languages')), findsNothing);
    expect(Progress.language.value, Language.ro);
    expect(store.read('language'), 'ro');
    // The order is untouched by a pick.
    expect(store.read('language_order'), isNull);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const ValueKey<String>('language-ro')),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey<String>('language-en-GB')),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );
  });
}
