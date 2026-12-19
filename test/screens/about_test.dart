// The About card of the three-dots menu (owner, 2026-12-05; APP-UX-023):
// the game's name, the version and build as the app reports them, the
// studio's line and a link that opens jini.solutions in the browser.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-023 "About" is the last entry of the menu and opens a '
      'card with the name, the version and build read from the app, the '
      'studio and its link, which opens the browser, and the Sapphire sprite '
      'pack and its link', (tester) async {
    final opened = <Uri>[];
    final readBefore = readVersion;
    final openBefore = openLink;
    addTearDown(() {
      readVersion = readBefore;
      openLink = openBefore;
    });
    readVersion = () async => ('1.0.0', '12');
    openLink = (Uri uri) async {
      opened.add(uri);
      return true;
    };
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    // The last entry, under Licences.
    final about = tester.getRect(find.text(words.aboutLabel));
    expect(
      about.top,
      greaterThan(tester.getRect(find.text(words.licensesLabel)).top),
    );
    await tester.tap(find.text(words.aboutLabel));
    await tester.pumpAndSettle();
    final card = find.byKey(const ValueKey<String>('about-card'));
    expect(card, findsOneWidget);
    Finder inCard(String text) =>
        find.descendant(of: card, matching: find.text(text));
    expect(inCard(words.appTitle), findsOneWidget);
    expect(inCard('Version 1.0.0 (build 12)'), findsOneWidget);
    expect(
      inCard(
        'Jini Solutions is a small independent app studio in Bucharest, '
        'Romania.',
      ),
      findsOneWidget,
    );
    expect(inCard('jini.solutions'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('about-link')));
    await tester.pump();
    expect(opened, <Uri>[Uri.parse('https://jini.solutions')]);
    // The Sapphire sprite pack (owner, 2026-12-19): its line and its link.
    expect(
      inCard('All the sprites used by the app are available for sale.'),
      findsOneWidget,
    );
    expect(inCard('Sapphire sprite pack'), findsOneWidget);
    await tester.ensureVisible(
      find.byKey(const ValueKey<String>('about-sprites')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('about-sprites')));
    await tester.pump();
    expect(opened.last, spritePack);
    expect(
      spritePack.toString(),
      'https://everythinglowercase.itch.io/sapphire-sprite-pack',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey<String>('about-close')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('about-close')));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-023 the version is read from the app: the version and build '
      'the platform reports', () async {
    PackageInfo.setMockInitialValues(
      appName: 'ruby',
      packageName: 'solutions.jini.ruby',
      version: '2.3.4',
      buildNumber: '56',
      buildSignature: '',
    );
    expect(await readVersion(), ('2.3.4', '56'));
  });
}
