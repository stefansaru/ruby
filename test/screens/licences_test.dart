// The game's own licences page (owner, 2026-12-05; APP-UX-024): the thanks,
// a search with the ticks Title (on), Content and Case sensitive (off),
// "Nothing found.", no game name and no "Powered by Flutter".
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/licences_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

final List<LicenseEntry> _entries = <LicenseEntry>[
  const LicenseEntryWithLineBreaks(<String>[
    'flutter_soloud',
  ], 'MIT License\n\nPermission is hereby granted, free of charge.'),
  const LicenseEntryWithLineBreaks(<String>[
    'VT323 (font)',
  ], 'SIL OPEN FONT LICENSE Version 1.1'),
  const LicenseEntryWithLineBreaks(<String>[
    'shared_preferences',
    'shared_preferences_android',
  ], 'Copyright 2013 The Flutter Authors. BSD-style licence.'),
  const LicenseEntryWithLineBreaks(<String>[
    'flutter_soloud',
  ], 'A second notice of the same package.'),
];

Licence _one(String name, String text) =>
    Licence(name, <List<LicenseParagraph>>[
      <LicenseParagraph>[LicenseParagraph(text, 0)],
    ]);

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-024 the search: every licence while the box is empty; Title '
      'searches the names, Content the texts, both either, neither nothing; '
      'capitals count only when Case sensitive is ticked', () {
    final l = _one('Shared_Preferences', 'BSD licence by The Flutter Authors');
    bool m(
      String q, {
      bool title = true,
      bool content = false,
      bool caseSensitive = false,
    }) => licenceMatches(
      l,
      q,
      title: title,
      content: content,
      caseSensitive: caseSensitive,
    );
    expect(m(''), isTrue);
    expect(m('', title: false), isTrue);
    expect(m('prefer'), isTrue);
    expect(m('flutter'), isFalse);
    expect(m('flutter', content: true), isTrue);
    expect(m('flutter', title: false, content: true), isTrue);
    expect(m('prefer', title: false, content: true), isFalse);
    expect(m('prefer', title: false), isFalse);
    expect(m('Prefer', caseSensitive: true), isTrue);
    expect(m('prefer', caseSensitive: true), isFalse);
    expect(m('flutter', content: true, caseSensitive: true), isFalse);
    expect(m('Flutter', content: true, caseSensitive: true), isTrue);
  });

  test('APP-UX-024 one row per package, in the order of the names, an entry '
      'of several packages in each, two of one package together', () {
    final all = licencesOf(_entries);
    expect(
      <String>[for (final l in all) l.name],
      <String>[
        'flutter_soloud',
        'shared_preferences',
        'shared_preferences_android',
        'VT323 (font)',
      ],
    );
    expect(all.first.texts, hasLength(2));
    expect(all.first.text, contains('A second notice'));
  });

  testWidgets('APP-UX-024 the page: the thanks, no game name, no "Powered by '
      'Flutter"; Title ticked, the others not; typing filters; "Nothing '
      'found."; a row opens its text', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: LicencesScreen(
          source: () => Stream<LicenseEntry>.fromIterable(_entries),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text(
        'This game stands on the shoulders of open-source software. We '
        'thank everyone who builds and maintains it.',
      ),
      findsOneWidget,
    );
    expect(find.text(words.appTitle), findsNothing);
    expect(find.textContaining('Powered by'), findsNothing);
    expect(find.text('Search licences'), findsOneWidget);
    bool ticked(String key) => tester
        .widget<Checkbox>(
          find.descendant(
            of: find.byKey(ValueKey<String>(key)),
            matching: find.byType(Checkbox),
          ),
        )
        .value!;
    expect(ticked('licences-title'), isTrue);
    expect(ticked('licences-content'), isFalse);
    expect(ticked('licences-case'), isFalse);
    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Content'), findsOneWidget);
    expect(find.text('Case sensitive'), findsOneWidget);
    Finder row(String name) => find.byKey(ValueKey<String>('licence-$name'));
    expect(row('flutter_soloud'), findsOneWidget);
    expect(row('VT323 (font)'), findsOneWidget);

    final box = find.byKey(const ValueKey<String>('licences-search'));
    await tester.enterText(box, 'shared');
    await tester.pump();
    expect(row('shared_preferences'), findsOneWidget);
    expect(row('shared_preferences_android'), findsOneWidget);
    expect(row('flutter_soloud'), findsNothing);

    // A word of a licence text: nothing by the names alone...
    await tester.enterText(box, 'open font');
    await tester.pump();
    expect(find.text('Nothing found.'), findsOneWidget);
    // ...found once Content is ticked.
    await tester.tap(find.byKey(const ValueKey<String>('licences-content')));
    await tester.pump();
    expect(find.text('Nothing found.'), findsNothing);
    expect(row('VT323 (font)'), findsOneWidget);
    // Case sensitive: the text says "OPEN FONT".
    await tester.tap(find.byKey(const ValueKey<String>('licences-case')));
    await tester.pump();
    expect(find.text('Nothing found.'), findsOneWidget);
    await tester.enterText(box, 'OPEN FONT');
    await tester.pump();
    expect(row('VT323 (font)'), findsOneWidget);

    // The clear button empties the box: every row again.
    await tester.tap(find.byKey(const ValueKey<String>('licences-clear')));
    await tester.pump();
    expect(row('flutter_soloud'), findsOneWidget);
    expect(row('shared_preferences'), findsOneWidget);

    await tester.tap(row('flutter_soloud'));
    await tester.pumpAndSettle();
    expect(find.byType(LicenceTextScreen), findsOneWidget);
    expect(find.textContaining('Permission is hereby granted'), findsOneWidget);
    expect(find.text('A second notice of the same package.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
